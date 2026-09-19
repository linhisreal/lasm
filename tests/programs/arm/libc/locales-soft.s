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
	.file	"locales.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#188
	sub	sp, sp, #188
	.pad	#1024
	sub	sp, sp, #1024
	add	lr, sp, #1024
	movw	r9, #54919
	movw	r10, #37749
	add	r11, lr, #56
	movt	r9, #16690
	movt	r10, #58392
	mov	r5, #0
	b	.LBB0_3
.LBB0_1:                                @   in Loop: Header=BB0_3 Depth=1
	ldr	r0, .LCPI0_41
.LPC0_41:
	add	r0, pc, r0
	bl	printf
	ldr	r5, [sp, #48]                   @ 4-byte Reload
	movw	r9, #54919
	movw	r10, #37749
	movt	r9, #16690
	movt	r10, #58392
.LBB0_2:                                @   in Loop: Header=BB0_3 Depth=1
	add	r5, r5, #1
	cmp	r5, #13
	beq	.LBB0_25
.LBB0_3:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_5 Depth 2
                                        @     Child Loop BB0_7 Depth 2
                                        @     Child Loop BB0_9 Depth 2
                                        @     Child Loop BB0_13 Depth 2
                                        @       Child Loop BB0_15 Depth 3
                                        @     Child Loop BB0_21 Depth 2
	ldr	r0, .LCPI0_0
.LPC0_0:
	add	r0, pc, r0
	ldr	r1, [r0, r5, lsl #2]
	mov	r0, #6
	bl	setlocale
	mov	r4, r0
	cmp	r0, #0
	mov	r1, r0
	ldr	r0, .LCPI0_1
.LPC0_1:
	add	r0, pc, r0
	moveq	r1, r0
	ldr	r0, .LCPI0_2
.LPC0_2:
	add	r0, pc, r0
	bl	printf
	cmp	r4, #0
	beq	.LBB0_2
@ %bb.4:                                @   in Loop: Header=BB0_3 Depth=1
	mov	r0, r11
	mov	r1, #0
	mov	r2, #40
	str	r5, [sp, #48]                   @ 4-byte Spill
	mov	r6, #0
	bl	memset
	movw	r0, #0
	movw	r5, #18944
	movt	r0, #16376
	movt	r5, #16531
	str	r0, [sp, #12]
	movw	r0, #0
	movt	r0, #16336
	str	r6, [sp, #68]
	str	r6, [sp, #60]
	mov	r2, #0
	str	r6, [sp, #56]
	mov	r3, r5
	str	r6, [sp]
	stmib	sp, {r5, r6}
	str	r6, [sp, #16]
	str	r0, [sp, #20]
	ldr	r0, .LCPI0_3
.LPC0_3:
	add	r0, pc, r0
	bl	printf
	movw	r4, #54919
	mvn	r0, #0
	movt	r4, #18
	str	r0, [sp, #8]
	str	r4, [sp]
	movw	r2, #10617
	str	r4, [sp, #4]
	mov	r1, r4
	str	r0, [sp, #12]
	movt	r2, #65517
	ldr	r0, .LCPI0_4
	mov	r3, r4
.LPC0_4:
	add	r0, pc, r0
	bl	printf
	movw	r0, #54919
	str	r6, [sp, #32]
	movt	r0, #49458
	str	r9, [sp, #36]
	str	r0, [sp, #12]
	movw	r0, #35904
	movt	r0, #30901
	str	r10, [sp]
	str	r0, [sp, #16]
	movw	r0, #44829
	movt	r0, #17429
	stmib	sp, {r9, r10}
	mov	r2, r10
	str	r0, [sp, #20]
	movw	r0, #18432
	movt	r0, #16531
	str	r6, [sp, #24]
	str	r0, [sp, #28]
	mov	r3, r9
	ldr	r0, .LCPI0_5
.LPC0_5:
	add	r0, pc, r0
	bl	printf
	movw	r0, #0
	str	r6, [sp, #8]
	movt	r0, #16388
	str	r4, [sp]
	str	r0, [sp, #12]
	add	r7, sp, #76
	ldr	r2, .LCPI0_6
	mov	r1, #200
	mov	r0, r7
	mov	r3, r4
.LPC0_6:
	add	r2, pc, r2
	mov	r10, r9
	mov	r9, r7
	bl	swprintf
	ldr	r0, .LCPI0_7
	mov	r1, r7
.LPC0_7:
	add	r0, pc, r0
	bl	printf
	movw	r0, #58912
	str	r6, [sp]
	movt	r0, #16573
	add	r4, sp, #880
	str	r0, [sp, #4]
	movw	r2, #52145
	ldr	r1, .LCPI0_8
	mov	r0, r4
	movt	r2, #116
.LPC0_8:
	add	r1, pc, r1
	bl	sprintf
	ldr	r1, .LCPI0_9
	add	r8, sp, #68
	add	r3, sp, #56
	mov	r0, r4
.LPC0_9:
	add	r1, pc, r1
	mov	r2, r8
	bl	sscanf
	mov	r1, r0
	ldr	r0, .LCPI0_10
.LPC0_10:
	add	r0, pc, r0
	bl	printf
	ldr	r2, [sp, #56]
	ldr	r3, [sp, #60]
	ldr	r1, [sp, #68]
	ldr	r0, .LCPI0_11
.LPC0_11:
	add	r0, pc, r0
	bl	printf
	bl	localeconv
	ldr	r2, [r0]
	mov	r0, r4
	ldr	r1, .LCPI0_12
.LPC0_12:
	add	r1, pc, r1
	bl	sprintf
	add	r1, sp, #876
	mov	r0, r4
	bl	strtod
	mov	r2, r0
	str	r0, [sp, #56]
	ldr	r0, [sp, #876]
	mov	r3, r1
	str	r1, [sp, #60]
	str	r0, [sp]
	ldr	r0, .LCPI0_13
.LPC0_13:
	add	r0, pc, r0
	bl	printf
	mov	r0, r7
	mov	r1, r4
	mov	r2, #200
	bl	mbstowcs
	add	r1, sp, #72
	mov	r0, r7
	bl	wcstod
	mov	r2, r0
	str	r0, [sp, #56]
	ldr	r0, [sp, #72]
	mov	r3, r1
	str	r1, [sp, #60]
	sub	r0, r0, r7
	asr	r0, r0, #2
	str	r0, [sp]
	ldr	r0, .LCPI0_14
.LPC0_14:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_15
	mov	r2, r7
	ldr	r1, .LCPI0_16
	mov	r3, r11
.LPC0_15:
	add	r0, pc, r0
.LPC0_16:
	add	r1, pc, r1
	bl	sscanf
	str	r0, [sp, #68]
	mov	r1, r0
	ldr	r2, [sp, #76]
	mov	r3, r11
	ldr	r0, .LCPI0_17
.LPC0_17:
	add	r0, pc, r0
	bl	printf
	movw	r0, #0
	str	r6, [sp]
	movt	r0, #16425
	str	r5, [sp, #12]
	stmib	sp, {r0, r6}
	movw	r1, #722
	movw	r2, #10617
	ldr	r0, .LCPI0_18
	movt	r1, #18838
	movt	r2, #65517
	mov	r3, #42
.LPC0_18:
	add	r0, pc, r0
	bl	printf
	str	r6, [sp, #68]
	mov	r2, r8
	ldr	r0, .LCPI0_19
	movw	r8, #18944
	ldr	r1, .LCPI0_20
	mov	r3, r9
	ldr	r7, .LCPI0_21
.LPC0_19:
	add	r0, pc, r0
	ldr	r5, .LCPI0_22
.LPC0_20:
	add	r1, pc, r1
	movt	r8, #49299
.LPC0_21:
	add	r7, pc, r7
.LPC0_22:
	add	r5, pc, r5
	bl	sscanf
	mov	r1, r0
	ldr	r0, .LCPI0_23
.LPC0_23:
	add	r0, pc, r0
	bl	printf
	ldr	r1, [sp, #68]
	ldr	r0, .LCPI0_24
.LPC0_24:
	add	r0, pc, r0
	bl	printf
.LBB0_5:                                @   Parent Loop BB0_3 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldr	r4, [r5, -r6, lsl #2]
	movw	r0, #37749
	movt	r0, #58392
	stm	sp, {r0, r10}
	mov	r0, r9
	mov	r1, #200
	mov	r2, r4
	bl	strfmon
	mov	r1, r0
	mov	r0, r7
	mov	r2, r9
	bl	printf
	mov	r0, #0
	mov	r1, #200
	stm	sp, {r0, r8}
	mov	r0, r9
	mov	r2, r4
	bl	strfmon
	mov	r1, r0
	mov	r0, r7
	mov	r2, r9
	bl	printf
	sub	r6, r6, #1
	cmn	r6, #10
	bne	.LBB0_5
@ %bb.6:                                @   in Loop: Header=BB0_3 Depth=1
	bl	localeconv
	mov	r6, r0
	mov	r0, #10
	bl	putchar
	ldr	r1, [r6]
	ldr	r4, .LCPI0_25
.LPC0_25:
	add	r4, pc, r4
	mov	r0, r4
	bl	printf
	ldr	r1, [r6, #4]
	mov	r0, r4
	bl	printf
	ldr	r1, [r6, #12]
	mov	r0, r4
	bl	printf
	ldr	r1, [r6, #16]
	mov	r0, r4
	bl	printf
	ldr	r1, [r6, #20]
	mov	r0, r4
	bl	printf
	ldr	r1, [r6, #24]
	mov	r0, r4
	bl	printf
	ldr	r1, [r6, #32]
	mov	r0, r4
	bl	printf
	ldr	r1, [r6, #36]
	mov	r0, r4
	bl	printf
	ldrb	r0, [r6, #40]
	mvn	r4, #0
	ldr	r7, .LCPI0_26
	orr	r1, r0, #128
.LPC0_26:
	add	r7, pc, r7
	cmp	r1, #255
	mvn	r1, #0
	movne	r1, r0
	mov	r0, r7
	bl	printf
	ldrb	r0, [r6, #41]
	add	r8, sp, #76
	orr	r1, r0, #128
	cmp	r1, #255
	movne	r4, r0
	mov	r0, r7
	mov	r1, r4
	bl	printf
	ldrb	r0, [r6, #42]
	mvn	r4, #0
	orr	r1, r0, #128
	cmp	r1, #255
	mvn	r1, #0
	movne	r1, r0
	mov	r0, r7
	bl	printf
	ldrb	r0, [r6, #43]
	orr	r1, r0, #128
	cmp	r1, #255
	movne	r4, r0
	mov	r0, r7
	mov	r1, r4
	bl	printf
	ldrb	r0, [r6, #44]
	mvn	r4, #0
	orr	r1, r0, #128
	cmp	r1, #255
	mvn	r1, #0
	movne	r1, r0
	mov	r0, r7
	bl	printf
	ldrb	r0, [r6, #45]
	orr	r1, r0, #128
	cmp	r1, #255
	movne	r4, r0
	mov	r0, r7
	mov	r1, r4
	bl	printf
	ldrb	r0, [r6, #46]
	mvn	r4, #0
	orr	r1, r0, #128
	cmp	r1, #255
	mvn	r1, #0
	movne	r1, r0
	mov	r0, r7
	bl	printf
	ldrb	r0, [r6, #47]
	orr	r1, r0, #128
	cmp	r1, #255
	movne	r4, r0
	mov	r0, r7
	mov	r1, r4
	bl	printf
	ldrb	r0, [r6, #48]
	mvn	r4, #0
	orr	r1, r0, #128
	cmp	r1, #255
	mvn	r1, #0
	movne	r1, r0
	mov	r0, r7
	bl	printf
	ldrb	r0, [r6, #49]
	orr	r1, r0, #128
	cmp	r1, #255
	movne	r4, r0
	mov	r0, r7
	mov	r1, r4
	bl	printf
	ldrb	r0, [r6, #50]
	mvn	r4, #0
	orr	r1, r0, #128
	cmp	r1, #255
	mvn	r1, #0
	movne	r1, r0
	mov	r0, r7
	bl	printf
	ldrb	r0, [r6, #51]
	orr	r1, r0, #128
	cmp	r1, #255
	movne	r4, r0
	mov	r0, r7
	mov	r1, r4
	bl	printf
	ldrb	r0, [r6, #52]
	mvn	r4, #0
	orr	r1, r0, #128
	cmp	r1, #255
	mvn	r1, #0
	movne	r1, r0
	mov	r0, r7
	bl	printf
	ldrb	r0, [r6, #53]
	orr	r1, r0, #128
	cmp	r1, #255
	movne	r4, r0
	mov	r0, r7
	mov	r1, r4
	bl	printf
	mov	r0, #10
	bl	putchar
	ldr	r6, .LCPI0_27
	mov	r0, r8
	ldr	r7, .LCPI0_28
	mov	r1, #600
.LPC0_27:
	add	r6, pc, r6
.LPC0_28:
	add	r7, pc, r7
	mov	r2, r6
	mov	r3, r7
	bl	strftime
	mov	r0, r8
	bl	puts
	ldr	r5, .LCPI0_29
	mov	r0, r8
	mov	r1, #600
	mov	r3, r7
.LPC0_29:
	add	r5, pc, r5
	mov	r2, r5
	bl	strftime
	mov	r0, r8
	bl	puts
	add	r4, r7, #44
	mov	r0, r8
	mov	r1, #600
	mov	r2, r6
	mov	r3, r4
	bl	strftime
	mov	r0, r8
	bl	puts
	mov	r0, r8
	mov	r1, #600
	mov	r2, r5
	mov	r3, r4
	bl	strftime
	mov	r0, r8
	bl	puts
	add	r4, r7, #88
	mov	r0, r8
	mov	r1, #600
	mov	r2, r6
	mov	r3, r4
	bl	strftime
	mov	r0, r8
	bl	puts
	mov	r0, r8
	mov	r1, #600
	mov	r2, r5
	mov	r3, r4
	bl	strftime
	mov	r0, r8
	bl	puts
	mov	r0, r7
	bl	asctime
	mov	r1, r0
	ldr	r0, .LCPI0_30
.LPC0_30:
	add	r0, pc, r0
	bl	printf
	mov	r0, #14
	bl	nl_langinfo
	ldr	r5, .LCPI0_31
	mov	r1, r0
.LPC0_31:
	add	r5, pc, r5
	mov	r0, r5
	bl	printf
	mov	r0, #65536
	bl	nl_langinfo
	mov	r1, r0
	mov	r0, r5
	bl	printf
	movw	r0, #1
	movt	r0, #1
	bl	nl_langinfo
	mov	r1, r0
	mov	r0, r5
	bl	printf
	mov	r0, #327680
	bl	nl_langinfo
	mov	r1, r0
	mov	r0, r5
	bl	printf
	movw	r0, #1
	movt	r0, #5
	bl	nl_langinfo
	mov	r1, r0
	mov	r0, r5
	bl	printf
	movw	r0, #15
	movt	r0, #4
	bl	nl_langinfo
	mov	r1, r0
	mov	r0, r5
	bl	printf
	movw	r4, #2
	movt	r4, #2
	mov	r0, r4
	bl	nl_langinfo
	mov	r1, r0
	mov	r0, r5
	bl	printf
	add	r0, r4, #38
	bl	nl_langinfo
	mov	r1, r0
	mov	r0, r5
	bl	printf
	add	r0, r4, #39
	bl	nl_langinfo
	mov	r1, r0
	mov	r0, r5
	bl	printf
	add	r0, r4, #41
	bl	nl_langinfo
	mov	r1, r0
	mov	r0, r5
	bl	printf
	add	r0, r4, #42
	bl	nl_langinfo
	mov	r1, r0
	mov	r0, r5
	bl	printf
	add	r0, r4, #106
	bl	nl_langinfo
	mov	r1, r0
	mov	r0, r5
	bl	printf
	add	r0, r4, #109
	bl	nl_langinfo
	mov	r1, r0
	mov	r0, r5
	bl	printf
	mov	r0, #393216
	bl	nl_langinfo
	mov	r1, r0
	mov	r0, r5
	bl	printf
	mov	r0, #10
	bl	putchar
	mov	r4, #0
	mov	r6, #0
.LBB0_7:                                @   Parent Loop BB0_3 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	mov	r0, r4
	rsb	r5, r6, r6, lsl #5
	bl	towupper
	add	r5, r0, r5
	mov	r0, r4
	bl	towlower
	add	r0, r0, r0, lsl #1
	add	r6, r5, r0
	mov	r0, r4
	bl	iswspace
	cmp	r0, #0
	add	r4, r4, #1
	addne	r6, r6, #5
	cmp	r4, #5120
	bne	.LBB0_7
@ %bb.8:                                @   in Loop: Header=BB0_3 Depth=1
	mov	r4, #0
.LBB0_9:                                @   Parent Loop BB0_3 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	mov	r0, r4
	rsb	r5, r6, r6, lsl #5
	bl	toupper
	add	r5, r0, r5
	mov	r0, r4
	bl	tolower
	add	r0, r0, r0, lsl #1
	add	r4, r4, #1
	add	r6, r5, r0
	cmp	r4, #256
	bne	.LBB0_9
@ %bb.10:                               @   in Loop: Header=BB0_3 Depth=1
	mov	r0, #105
	bl	towupper
	mov	r4, r0
	ldr	r0, .LCPI0_32
	ldr	r1, .LCPI0_33
.LPC0_32:
	add	r0, pc, r0
.LPC0_33:
	add	r1, pc, r1
	bl	strcasecmp
	mov	r5, r0
	ldr	r0, .LCPI0_34
	ldr	r1, .LCPI0_35
.LPC0_34:
	add	r0, pc, r0
.LPC0_35:
	add	r1, pc, r1
	bl	strcasecmp
	str	r0, [sp]
	clz	r0, r5
	mov	r1, r6
	mov	r2, r4
	lsr	r3, r0, #5
	ldr	r0, .LCPI0_36
.LPC0_36:
	add	r0, pc, r0
	bl	printf
	mov	r10, #0
	mvn	r8, #0
	mov	r9, r11
	b	.LBB0_13
.LBB0_11:                               @   in Loop: Header=BB0_13 Depth=2
	add	r0, r7, #1
.LBB0_12:                               @   in Loop: Header=BB0_13 Depth=2
	add	r10, r10, #1
	add	r9, r9, #4
	add	r8, r8, #1
	cmp	r10, #33
	str	r5, [r11, r0, lsl #2]
	beq	.LBB0_18
.LBB0_13:                               @   Parent Loop BB0_3 Depth=1
                                        @ =>  This Loop Header: Depth=2
                                        @       Child Loop BB0_15 Depth 3
	ldr	r5, .LCPI0_37
	cmp	r10, #0
	mov	r0, #0
.LPC0_37:
	add	r5, pc, r5
	beq	.LBB0_12
@ %bb.14:                               @   in Loop: Header=BB0_13 Depth=2
	ldr	r0, .LCPI0_38
	mov	r6, r9
	mov	r7, r8
.LPC0_38:
	add	r0, pc, r0
	ldr	r5, [r0, r10, lsl #2]
.LBB0_15:                               @   Parent Loop BB0_3 Depth=1
                                        @     Parent Loop BB0_13 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	ldr	r4, [r6, #-4]
	mov	r1, r5
	mov	r0, r4
	bl	strcoll
	cmp	r0, #1
	blt	.LBB0_11
@ %bb.16:                               @   in Loop: Header=BB0_15 Depth=3
	sub	r7, r7, #1
	str	r4, [r6], #-4
	cmn	r7, #1
	bne	.LBB0_15
@ %bb.17:                               @   in Loop: Header=BB0_13 Depth=2
	mov	r0, #0
	b	.LBB0_12
.LBB0_18:                               @   in Loop: Header=BB0_3 Depth=1
	ldr	r4, [sp, #1080]
	ldr	r0, .LCPI0_39
.LPC0_39:
	add	r0, pc, r0
	mov	r1, r4
	bl	printf
	add	r10, sp, #76
	mov	r1, r4
	mov	r2, #300
	mov	r0, r10
	bl	strxfrm
	mov	r5, r0
	add	r0, sp, #880
	mov	r1, r4
	mov	r2, #20
	bl	mbstowcs
	mov	r0, r10
	bl	strlen
	mov	r8, #1
	cmp	r0, r5
	mov	r1, #1
	bne	.LBB0_21
@ %bb.19:                               @   in Loop: Header=BB0_3 Depth=1
	mov	r0, #0
	mov	r1, r4
	mov	r2, #0
	bl	strxfrm
	subs	r1, r0, r5
	movwne	r1, #1
	b	.LBB0_21
.LBB0_20:                               @   in Loop: Header=BB0_21 Depth=2
	ldr	r0, [sp, #52]                   @ 4-byte Reload
	add	lr, sp, #1024
	add	r8, r8, #1
	add	r0, r0, r6
	cmp	r8, #33
	add	r1, r0, r11
	add	r11, lr, #56
	beq	.LBB0_1
.LBB0_21:                               @   Parent Loop BB0_3 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	str	r1, [sp, #52]                   @ 4-byte Spill
	ldr	r4, [r11, r8, lsl #2]
	ldr	r0, .LCPI0_40
.LPC0_40:
	add	r0, pc, r0
	mov	r1, r4
	bl	printf
	and	r7, r8, #1
	mov	r0, #300
	mov	r1, r4
	mov	r2, #300
	smlabb	r9, r7, r0, r10
	mov	r0, r9
	bl	strxfrm
	mov	r10, r0
	add	r0, r7, r7, lsl #2
	add	r1, sp, #880
	mov	r2, #20
	add	r5, r1, r0, lsl #4
	mov	r1, r4
	mov	r0, r5
	bl	mbstowcs
	mov	r0, r9
	bl	strlen
	mov	r11, #1
	cmp	r0, r10
	mov	r6, #1
	bne	.LBB0_23
@ %bb.22:                               @   in Loop: Header=BB0_21 Depth=2
	mov	r0, #0
	mov	r1, r4
	mov	r2, #0
	bl	strxfrm
	subs	r6, r0, r10
	movwne	r6, #1
.LBB0_23:                               @   in Loop: Header=BB0_21 Depth=2
	eor	r4, r7, #1
	add	r10, sp, #76
	mov	r0, #300
	mov	r1, r9
	smlabb	r0, r4, r0, r10
	bl	strcmp
	cmp	r0, #0
	bgt	.LBB0_20
@ %bb.24:                               @   in Loop: Header=BB0_21 Depth=2
	orr	r0, r4, r4, lsl #2
	add	r1, sp, #880
	add	r0, r1, r0, lsl #4
	mov	r1, r5
	bl	wcscoll
	cmp	r0, #0
	mov	r11, #0
	movwgt	r11, #1
	b	.LBB0_20
.LBB0_25:
	ldr	r4, .LCPI0_42
	mov	r0, #6
.LPC0_42:
	add	r4, pc, r4
	mov	r1, r4
	bl	setlocale
	ldr	r1, .LCPI0_43
	mov	r0, #1
.LPC0_43:
	add	r1, pc, r1
	bl	setlocale
	ldr	r1, .LCPI0_44
	mov	r5, r0
	mov	r0, #3
.LPC0_44:
	add	r1, pc, r1
	bl	setlocale
	mov	r2, r0
	ldr	r0, .LCPI0_45
	mov	r1, r5
.LPC0_45:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_46
	ldr	r1, .LCPI0_47
.LPC0_46:
	add	r0, pc, r0
.LPC0_47:
	add	r1, pc, r1
	bl	strcoll
	mov	r5, r0
	mov	r0, #6
	mov	r1, #0
	bl	setlocale
	mov	r1, r0
	lsr	r0, r5, #31
	strd	r0, r1, [sp]
	movw	r5, #0
	ldr	r6, .LCPI0_48
	movt	r5, #16352
	mov	r2, #0
	mov	r3, r5
.LPC0_48:
	add	r6, pc, r6
	mov	r0, r6
	bl	printf
	mov	r0, #6
	mov	r1, #0
	bl	setlocale
	add	r7, sp, #76
	mov	r1, r0
	mov	r0, r7
	bl	strcpy
	mov	r0, #6
	mov	r1, r4
	bl	setlocale
	mov	r0, #6
	mov	r1, r7
	bl	setlocale
	cmp	r0, #0
	mov	r2, #0
	movwne	r0, #1
	mov	r3, r5
	str	r0, [sp]
	ldr	r0, .LCPI0_49
.LPC0_49:
	add	r0, pc, r0
	bl	printf
	ldr	r1, .LCPI0_50
	mov	r0, #6
.LPC0_50:
	add	r1, pc, r1
	bl	setlocale
	mov	r4, r0
	mov	r0, #1
	mov	r1, #0
	bl	setlocale
	mov	r1, r0
	clz	r0, r4
	mov	r2, #0
	mov	r3, r5
	lsr	r0, r0, #5
	strd	r0, r1, [sp]
	mov	r0, r6
	bl	printf
	ldr	r0, .LCPI0_51
	mov	r2, #1
	ldr	r4, .LCPI0_52
.LPC0_51:
	add	r0, pc, r0
.LPC0_52:
	add	r4, pc, r4
	mov	r1, r4
	bl	setenv
	ldr	r0, .LCPI0_53
	mov	r2, #1
	ldr	r1, .LCPI0_54
.LPC0_53:
	add	r0, pc, r0
.LPC0_54:
	add	r1, pc, r1
	bl	setenv
	ldr	r0, .LCPI0_55
	mov	r2, #1
	ldr	r1, .LCPI0_56
.LPC0_55:
	add	r0, pc, r0
.LPC0_56:
	add	r1, pc, r1
	bl	setenv
	mov	r0, #6
	mov	r1, r4
	bl	setlocale
	bl	puts
	mov	r0, #0
	add	sp, sp, #188
	add	sp, sp, #1024
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.26:
.LCPI0_0:
	.long	names-(.LPC0_0+8)
.LCPI0_1:
	.long	.L.str.1-(.LPC0_1+8)
.LCPI0_2:
	.long	.L.str-(.LPC0_2+8)
.LCPI0_3:
	.long	.L.str.30-(.LPC0_3+8)
.LCPI0_4:
	.long	.L.str.31-(.LPC0_4+8)
.LCPI0_5:
	.long	.L.str.32-(.LPC0_5+8)
.LCPI0_6:
	.long	.L.str.33-(.LPC0_6+8)
.LCPI0_7:
	.long	.L.str.34-(.LPC0_7+8)
.LCPI0_8:
	.long	.L.str.35-(.LPC0_8+8)
.LCPI0_9:
	.long	.L.str.37-(.LPC0_9+8)
.LCPI0_10:
	.long	.L.str.36-(.LPC0_10+8)
.LCPI0_11:
	.long	.L.str.38-(.LPC0_11+8)
.LCPI0_12:
	.long	.L.str.39-(.LPC0_12+8)
.LCPI0_13:
	.long	.L.str.40-(.LPC0_13+8)
.LCPI0_14:
	.long	.L.str.41-(.LPC0_14+8)
.LCPI0_15:
	.long	.L.str.42-(.LPC0_15+8)
.LCPI0_16:
	.long	.L.str.43-(.LPC0_16+8)
.LCPI0_17:
	.long	.L.str.44-(.LPC0_17+8)
.LCPI0_18:
	.long	.L.str.45-(.LPC0_18+8)
.LCPI0_19:
	.long	.L.str.46-(.LPC0_19+8)
.LCPI0_20:
	.long	.L.str.47-(.LPC0_20+8)
.LCPI0_21:
	.long	.L.str.59-(.LPC0_21+8)
.LCPI0_22:
	.long	money.formats-(.LPC0_22+8)
.LCPI0_23:
	.long	.L.str.36-(.LPC0_23+8)
.LCPI0_24:
	.long	.L.str.48-(.LPC0_24+8)
.LCPI0_25:
	.long	.L.str.60-(.LPC0_25+8)
.LCPI0_26:
	.long	.L.str.36-(.LPC0_26+8)
.LCPI0_27:
	.long	.L.str.61-(.LPC0_27+8)
.LCPI0_28:
	.long	dates.days-(.LPC0_28+8)
.LCPI0_29:
	.long	.L.str.62-(.LPC0_29+8)
.LCPI0_30:
	.long	.L.str.9-(.LPC0_30+8)
.LCPI0_31:
	.long	.L.str.63-(.LPC0_31+8)
.LCPI0_32:
	.long	.L.str.65-(.LPC0_32+8)
.LCPI0_33:
	.long	.L.str.66-(.LPC0_33+8)
.LCPI0_34:
	.long	.L.str.67-(.LPC0_34+8)
.LCPI0_35:
	.long	.L.str.68-(.LPC0_35+8)
.LCPI0_36:
	.long	.L.str.64-(.LPC0_36+8)
.LCPI0_37:
	.long	.L.str.69-(.LPC0_37+8)
.LCPI0_38:
	.long	sorted.words-(.LPC0_38+8)
.LCPI0_39:
	.long	.L.str.101-(.LPC0_39+8)
.LCPI0_40:
	.long	.L.str.101-(.LPC0_40+8)
.LCPI0_41:
	.long	.L.str.48-(.LPC0_41+8)
.LCPI0_42:
	.long	.L.str.2-(.LPC0_42+8)
.LCPI0_43:
	.long	.L.str.4-(.LPC0_43+8)
.LCPI0_44:
	.long	.L.str.5-(.LPC0_44+8)
.LCPI0_45:
	.long	.L.str.3-(.LPC0_45+8)
.LCPI0_46:
	.long	.L.str.7-(.LPC0_46+8)
.LCPI0_47:
	.long	.L.str.8-(.LPC0_47+8)
.LCPI0_48:
	.long	.L.str.6-(.LPC0_48+8)
.LCPI0_49:
	.long	.L.str.10-(.LPC0_49+8)
.LCPI0_50:
	.long	.L.str.11-(.LPC0_50+8)
.LCPI0_51:
	.long	.L.str.12-(.LPC0_51+8)
.LCPI0_52:
	.long	.L.str.13-(.LPC0_52+8)
.LCPI0_53:
	.long	.L.str.14-(.LPC0_53+8)
.LCPI0_54:
	.long	.L.str.15-(.LPC0_54+8)
.LCPI0_55:
	.long	.L.str.16-(.LPC0_55+8)
.LCPI0_56:
	.long	.L.str.17-(.LPC0_56+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	names,%object                   @ @names
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
names:
	.long	.L.str.4
	.long	.L.str.19
	.long	.L.str.15
	.long	.L.str.20
	.long	.L.str.21
	.long	.L.str.22
	.long	.L.str.23
	.long	.L.str.24
	.long	.L.str.25
	.long	.L.str.26
	.long	.L.str.27
	.long	.L.str.28
	.long	.L.str.29
	.size	names, 52

	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"== %s\n"
	.size	.L.str, 7

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"none"
	.size	.L.str.1, 5

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"C"
	.size	.L.str.2, 2

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"%s %s\n"
	.size	.L.str.3, 7

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"de_DE.UTF-8"
	.size	.L.str.4, 12

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"sv_SE.utf8"
	.size	.L.str.5, 11

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"%.1f %d %s\n"
	.size	.L.str.6, 12

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"z"
	.size	.L.str.7, 2

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"\303\244"
	.size	.L.str.8, 3

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"%s"
	.size	.L.str.9, 3

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"%.1f %d\n"
	.size	.L.str.10, 9

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"LC_CTYPE=C;LC_TIME=C"
	.size	.L.str.11, 21

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"LC_ALL"
	.size	.L.str.12, 7

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.zero	1
	.size	.L.str.13, 1

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"LANG"
	.size	.L.str.14, 5

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"fr_FR.UTF-8"
	.size	.L.str.15, 12

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"LC_NUMERIC"
	.size	.L.str.16, 11

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"en_US.UTF-8"
	.size	.L.str.17, 12

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"en_US.utf8"
	.size	.L.str.19, 11

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"tr_TR.UTF-8"
	.size	.L.str.20, 12

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"hi_IN"
	.size	.L.str.21, 6

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"ja_JP.UTF-8"
	.size	.L.str.22, 12

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	"th_TH.UTF-8"
	.size	.L.str.23, 12

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"sv_SE.UTF-8"
	.size	.L.str.24, 12

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"ps_AF.UTF-8"
	.size	.L.str.25, 12

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.asciz	"de_CH.UTF-8"
	.size	.L.str.26, 12

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	"am_ET"
	.size	.L.str.27, 6

	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	"xx_XX.UTF-8"
	.size	.L.str.28, 12

	.type	.L.str.29,%object               @ @.str.29
.L.str.29:
	.asciz	"de_DE.latin1"
	.size	.L.str.29, 13

	.type	.L.str.30,%object               @ @.str.30
.L.str.30:
	.asciz	"%.2f %8.3e %a %g|"
	.size	.L.str.30, 18

	.type	.L.str.31,%object               @ @.str.31
.L.str.31:
	.asciz	"%'d|%'15d|%'-15d|%'015d|%'.9d|%'llu|"
	.size	.L.str.31, 37

	.type	.L.str.32,%object               @ @.str.32
.L.str.32:
	.asciz	"%'.2f|%'16.2f|%'016.2f|%'.0f|%'g|%'.9g\n"
	.size	.L.str.32, 40

	.type	.L.str.33,%object               @ @.str.33
	.section	.rodata.str4.4,"aMS",%progbits,4
	.p2align	2, 0x0
.L.str.33:
	.long	37                              @ 0x25
	.long	39                              @ 0x27
	.long	49                              @ 0x31
	.long	50                              @ 0x32
	.long	100                             @ 0x64
	.long	124                             @ 0x7c
	.long	37                              @ 0x25
	.long	39                              @ 0x27
	.long	48                              @ 0x30
	.long	49                              @ 0x31
	.long	52                              @ 0x34
	.long	100                             @ 0x64
	.long	124                             @ 0x7c
	.long	37                              @ 0x25
	.long	46                              @ 0x2e
	.long	49                              @ 0x31
	.long	102                             @ 0x66
	.long	0                               @ 0x0
	.size	.L.str.33, 72

	.type	.L.str.34,%object               @ @.str.34
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.34:
	.asciz	"%ls|"
	.size	.L.str.34, 5

	.type	.L.str.35,%object               @ @.str.35
.L.str.35:
	.asciz	"%'d %'.3f"
	.size	.L.str.35, 10

	.type	.L.str.36,%object               @ @.str.36
.L.str.36:
	.asciz	"%d "
	.size	.L.str.36, 4

	.type	.L.str.37,%object               @ @.str.37
.L.str.37:
	.asciz	"%'d %'lf"
	.size	.L.str.37, 9

	.type	.L.str.38,%object               @ @.str.38
.L.str.38:
	.asciz	"%d %.3f|"
	.size	.L.str.38, 9

	.type	.L.str.39,%object               @ @.str.39
.L.str.39:
	.asciz	"-12%s5e2x"
	.size	.L.str.39, 10

	.type	.L.str.40,%object               @ @.str.40
.L.str.40:
	.asciz	"%g %s|"
	.size	.L.str.40, 7

	.type	.L.str.41,%object               @ @.str.41
.L.str.41:
	.asciz	"%g %d|"
	.size	.L.str.41, 7

	.type	.L.str.42,%object               @ @.str.42
.L.str.42:
	.asciz	"1,23,456.5 1.234"
	.size	.L.str.42, 17

	.type	.L.str.43,%object               @ @.str.43
.L.str.43:
	.asciz	"%'d%39s"
	.size	.L.str.43, 8

	.type	.L.str.44,%object               @ @.str.44
.L.str.44:
	.asciz	"%d %d %s|"
	.size	.L.str.44, 10

	.type	.L.str.45,%object               @ @.str.45
.L.str.45:
	.asciz	"%Id|%'I14d|%I06d|%I.2f|%'I012.1f|"
	.size	.L.str.45, 34

	.type	.L.str.46,%object               @ @.str.46
.L.str.46:
	.asciz	"\340\245\252\340\245\250 \340\245\247.\340\245\253"
	.size	.L.str.46, 15

	.type	.L.str.47,%object               @ @.str.47
.L.str.47:
	.asciz	"%Id %If"
	.size	.L.str.47, 8

	.type	.L.str.48,%object               @ @.str.48
.L.str.48:
	.asciz	"%d\n"
	.size	.L.str.48, 4

	.type	money.formats,%object           @ @money.formats
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
money.formats:
	.long	.L.str.49
	.long	.L.str.50
	.long	.L.str.51
	.long	.L.str.52
	.long	.L.str.53
	.long	.L.str.54
	.long	.L.str.55
	.long	.L.str.56
	.long	.L.str.57
	.long	.L.str.58
	.size	money.formats, 40

	.type	.L.str.49,%object               @ @.str.49
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.49:
	.asciz	"%n"
	.size	.L.str.49, 3

	.type	.L.str.50,%object               @ @.str.50
.L.str.50:
	.asciz	"%i"
	.size	.L.str.50, 3

	.type	.L.str.51,%object               @ @.str.51
.L.str.51:
	.asciz	"%!n"
	.size	.L.str.51, 4

	.type	.L.str.52,%object               @ @.str.52
.L.str.52:
	.asciz	"%=*#10n"
	.size	.L.str.52, 8

	.type	.L.str.53,%object               @ @.str.53
.L.str.53:
	.asciz	"%(n"
	.size	.L.str.53, 4

	.type	.L.str.54,%object               @ @.str.54
.L.str.54:
	.asciz	"%^n"
	.size	.L.str.54, 4

	.type	.L.str.55,%object               @ @.str.55
.L.str.55:
	.asciz	"%-22n|"
	.size	.L.str.55, 7

	.type	.L.str.56,%object               @ @.str.56
.L.str.56:
	.asciz	"%22n"
	.size	.L.str.56, 5

	.type	.L.str.57,%object               @ @.str.57
.L.str.57:
	.asciz	"%(#5i"
	.size	.L.str.57, 6

	.type	.L.str.58,%object               @ @.str.58
.L.str.58:
	.asciz	"%.0n"
	.size	.L.str.58, 5

	.type	.L.str.59,%object               @ @.str.59
.L.str.59:
	.asciz	"%ld %s;"
	.size	.L.str.59, 8

	.type	.L.str.60,%object               @ @.str.60
.L.str.60:
	.asciz	"%s,"
	.size	.L.str.60, 4

	.type	dates.days,%object              @ @dates.days
	.section	.rodata,"a",%progbits
	.p2align	2, 0x0
dates.days:
	.long	9                               @ 0x9
	.long	5                               @ 0x5
	.long	15                              @ 0xf
	.long	14                              @ 0xe
	.long	8                               @ 0x8
	.long	119                             @ 0x77
	.long	6                               @ 0x6
	.long	256                             @ 0x100
	.long	0                               @ 0x0
	.long	0                               @ 0x0
	.long	0
	.long	0                               @ 0x0
	.long	0                               @ 0x0
	.long	3                               @ 0x3
	.long	7                               @ 0x7
	.long	0                               @ 0x0
	.long	89                              @ 0x59
	.long	6                               @ 0x6
	.long	6                               @ 0x6
	.long	0                               @ 0x0
	.long	0                               @ 0x0
	.long	0
	.long	59                              @ 0x3b
	.long	59                              @ 0x3b
	.long	23                              @ 0x17
	.long	1                               @ 0x1
	.long	4                               @ 0x4
	.long	24                              @ 0x18
	.long	4                               @ 0x4
	.long	121                             @ 0x79
	.long	0                               @ 0x0
	.long	0                               @ 0x0
	.long	0
	.size	dates.days, 132

	.type	.L.str.61,%object               @ @.str.61
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.61:
	.asciz	"%c|%x|%X|%r|%p|%P|%A %a %B %b %^b %#p|%12A|%OB %Ob"
	.size	.L.str.61, 51

	.type	.L.str.62,%object               @ @.str.62
.L.str.62:
	.asciz	"%Ec|%Ex|%EX|%EC|%Ey|%EY|%-Ey|%-EY|%Od|%Om|%Oy|%OH|%5OM|%Ed|%OY"
	.size	.L.str.62, 63

	.type	.L.str.63,%object               @ @.str.63
.L.str.63:
	.asciz	"%s;"
	.size	.L.str.63, 4

	.type	.L.str.64,%object               @ @.str.64
.L.str.64:
	.asciz	"%x %x %d %d\n"
	.size	.L.str.64, 13

	.type	.L.str.65,%object               @ @.str.65
.L.str.65:
	.asciz	"TITLE"
	.size	.L.str.65, 6

	.type	.L.str.66,%object               @ @.str.66
.L.str.66:
	.asciz	"title"
	.size	.L.str.66, 6

	.type	.L.str.67,%object               @ @.str.67
.L.str.67:
	.asciz	"Name"
	.size	.L.str.67, 5

	.type	.L.str.68,%object               @ @.str.68
.L.str.68:
	.asciz	"nAME"
	.size	.L.str.68, 5

	.type	sorted.words,%object            @ @sorted.words
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
sorted.words:
	.long	.L.str.69
	.long	.L.str.70
	.long	.L.str.71
	.long	.L.str.72
	.long	.L.str.73
	.long	.L.str.74
	.long	.L.str.75
	.long	.L.str.76
	.long	.L.str.77
	.long	.L.str.78
	.long	.L.str.79
	.long	.L.str.80
	.long	.L.str.81
	.long	.L.str.82
	.long	.L.str.83
	.long	.L.str.84
	.long	.L.str.85
	.long	.L.str.86
	.long	.L.str.87
	.long	.L.str.88
	.long	.L.str.89
	.long	.L.str.90
	.long	.L.str.91
	.long	.L.str.92
	.long	.L.str.93
	.long	.L.str.94
	.long	.L.str.95
	.long	.L.str.96
	.long	.L.str.97
	.long	.L.str.98
	.long	.L.str.99
	.long	.L.str.100
	.long	.L.str.13
	.size	sorted.words, 132

	.type	.L.str.69,%object               @ @.str.69
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.69:
	.asciz	"cote"
	.size	.L.str.69, 5

	.type	.L.str.70,%object               @ @.str.70
.L.str.70:
	.asciz	"c\303\264te"
	.size	.L.str.70, 6

	.type	.L.str.71,%object               @ @.str.71
.L.str.71:
	.asciz	"cot\303\251"
	.size	.L.str.71, 6

	.type	.L.str.72,%object               @ @.str.72
.L.str.72:
	.asciz	"C\303\264t\303\251"
	.size	.L.str.72, 7

	.type	.L.str.73,%object               @ @.str.73
.L.str.73:
	.asciz	"zebra"
	.size	.L.str.73, 6

	.type	.L.str.74,%object               @ @.str.74
.L.str.74:
	.asciz	"Zebra"
	.size	.L.str.74, 6

	.type	.L.str.75,%object               @ @.str.75
.L.str.75:
	.asciz	"\303\245ngstr\303\266m"
	.size	.L.str.75, 11

	.type	.L.str.76,%object               @ @.str.76
.L.str.76:
	.asciz	"angle"
	.size	.L.str.76, 6

	.type	.L.str.77,%object               @ @.str.77
.L.str.77:
	.asciz	"\303\261u"
	.size	.L.str.77, 4

	.type	.L.str.78,%object               @ @.str.78
.L.str.78:
	.asciz	"nz"
	.size	.L.str.78, 3

	.type	.L.str.79,%object               @ @.str.79
.L.str.79:
	.asciz	"ch"
	.size	.L.str.79, 3

	.type	.L.str.80,%object               @ @.str.80
.L.str.80:
	.asciz	"cz"
	.size	.L.str.80, 3

	.type	.L.str.81,%object               @ @.str.81
.L.str.81:
	.asciz	"\303\266"
	.size	.L.str.81, 3

	.type	.L.str.82,%object               @ @.str.82
.L.str.82:
	.asciz	"oz"
	.size	.L.str.82, 3

	.type	.L.str.83,%object               @ @.str.83
.L.str.83:
	.asciz	"a-b"
	.size	.L.str.83, 4

	.type	.L.str.84,%object               @ @.str.84
.L.str.84:
	.asciz	"ab"
	.size	.L.str.84, 3

	.type	.L.str.85,%object               @ @.str.85
.L.str.85:
	.asciz	"a b"
	.size	.L.str.85, 4

	.type	.L.str.86,%object               @ @.str.86
.L.str.86:
	.asciz	"\303\206"
	.size	.L.str.86, 3

	.type	.L.str.87,%object               @ @.str.87
.L.str.87:
	.asciz	"ae"
	.size	.L.str.87, 3

	.type	.L.str.88,%object               @ @.str.88
.L.str.88:
	.asciz	"\303\237"
	.size	.L.str.88, 3

	.type	.L.str.89,%object               @ @.str.89
.L.str.89:
	.asciz	"ss"
	.size	.L.str.89, 3

	.type	.L.str.90,%object               @ @.str.90
.L.str.90:
	.asciz	"I"
	.size	.L.str.90, 2

	.type	.L.str.91,%object               @ @.str.91
.L.str.91:
	.asciz	"\304\261"
	.size	.L.str.91, 3

	.type	.L.str.92,%object               @ @.str.92
.L.str.92:
	.asciz	"i"
	.size	.L.str.92, 2

	.type	.L.str.93,%object               @ @.str.93
.L.str.93:
	.asciz	"1"
	.size	.L.str.93, 2

	.type	.L.str.94,%object               @ @.str.94
.L.str.94:
	.asciz	"10"
	.size	.L.str.94, 3

	.type	.L.str.95,%object               @ @.str.95
.L.str.95:
	.asciz	"2"
	.size	.L.str.95, 2

	.type	.L.str.96,%object               @ @.str.96
.L.str.96:
	.asciz	"\344\270\255"
	.size	.L.str.96, 4

	.type	.L.str.97,%object               @ @.str.97
.L.str.97:
	.asciz	"\340\271\200\340\270\201"
	.size	.L.str.97, 7

	.type	.L.str.98,%object               @ @.str.98
.L.str.98:
	.asciz	"\340\270\201"
	.size	.L.str.98, 4

	.type	.L.str.99,%object               @ @.str.99
.L.str.99:
	.asciz	"\340\244\225"
	.size	.L.str.99, 4

	.type	.L.str.100,%object              @ @.str.100
.L.str.100:
	.asciz	"\341\212\240"
	.size	.L.str.100, 4

	.type	.L.str.101,%object              @ @.str.101
.L.str.101:
	.asciz	"%s "
	.size	.L.str.101, 4

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym dates.days
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

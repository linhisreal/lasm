# exit: 4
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
	.file	"words.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.pad	#200
	sub	sp, sp, #200
	ldr	r0, .LCPI0_0
	ldr	r1, .LCPI0_1
.LPC0_0:
	add	r0, pc, r0
.LPC0_1:
	add	r1, pc, r1
	bl	strcasestr
	mov	r4, r0
	ldr	r0, .LCPI0_2
	ldr	r1, .LCPI0_3
.LPC0_2:
	add	r0, pc, r0
.LPC0_3:
	add	r1, pc, r1
	bl	strcasestr
	clz	r5, r0
	ldr	r0, .LCPI0_4
	ldr	r1, .LCPI0_5
.LPC0_4:
	add	r0, pc, r0
.LPC0_5:
	add	r1, pc, r1
	bl	strcasestr
	mov	r3, r0
	ldr	r0, .LCPI0_6
	lsr	r2, r5, #5
	mov	r1, r4
.LPC0_6:
	add	r0, pc, r0
	bl	printf
	add	r5, sp, #120
	movw	r7, #20077
	add	r0, r5, #3
	str	r0, [sp, #56]                   @ 4-byte Spill
	add	r0, r5, #2
	str	r0, [sp, #60]                   @ 4-byte Spill
	add	r0, r5, #1
	str	r0, [sp, #64]                   @ 4-byte Spill
	ldr	r10, .LCPI0_7
	movt	r7, #16838
	movw	r8, #12345
	movw	r9, #26215
.LPC0_7:
	add	r10, pc, r10
	mov	r4, #0
	mov	r11, #0
	b	.LBB0_3
.LBB0_1:                                @   in Loop: Header=BB0_3 Depth=1
	str	r0, [r6]
.LBB0_2:                                @   in Loop: Header=BB0_3 Depth=1
	add	r6, sp, #160
	mov	r0, #0
	strb	r0, [r2]
	mov	r1, r5
	mov	r0, r6
	bl	strcasestr
	sub	r1, r0, r6
	cmp	r0, #0
	rsb	r0, r4, r4, lsl #5
	movweq	r1, #99
	add	r11, r11, #1
	add	r4, r1, r0
	cmp	r11, #400
	beq	.LBB0_11
.LBB0_3:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_5 Depth 2
	ldr	r0, .LCPI0_8
	movw	r2, #15124
	movt	r2, #5041
	mov	r12, r4
	mov	r4, r5
.LPC0_8:
	ldr	r0, [pc, r0]
	mla	r0, r0, r7, r8
	ubfx	r1, r0, #16, #15
	ldr	r6, .LCPI0_9
	umull	r2, r3, r1, r2
.LPC0_9:
	add	r6, pc, r6
	mov	r2, #13
	mls	r1, r3, r2, r1
	cmp	r1, #0
	beq	.LBB0_6
@ %bb.4:                                @   in Loop: Header=BB0_3 Depth=1
	rsb	r2, r1, #0
	add	r1, sp, #160
.LBB0_5:                                @   Parent Loop BB0_3 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	mla	r0, r0, r7, r8
	adds	r2, r2, #1
	ubfx	r3, r0, #16, #15
	smulbb	r5, r3, r9
	lsr	r5, r5, #17
	add	r5, r5, r5, lsl #2
	sub	r3, r3, r5
	uxth	r3, r3
	ldrb	r3, [r10, r3]
	strb	r3, [r1], #1
	blo	.LBB0_5
	b	.LBB0_7
.LBB0_6:                                @   in Loop: Header=BB0_3 Depth=1
	add	r1, sp, #160
.LBB0_7:                                @   in Loop: Header=BB0_3 Depth=1
	mla	r0, r0, r7, r8
	mov	r2, #0
	strb	r2, [r1]
	mov	r5, r4
	mov	r2, r4
	mov	r4, r12
	str	r0, [r6]
	ubfx	r1, r0, #16, #2
	cmp	r1, #0
	beq	.LBB0_2
@ %bb.8:                                @   in Loop: Header=BB0_3 Depth=1
	mla	r0, r0, r7, r8
	cmp	r1, #1
	ubfx	r2, r0, #16, #15
	smulbb	r3, r2, r9
	lsr	r3, r3, #17
	add	r3, r3, r3, lsl #2
	sub	r2, r2, r3
	uxth	r2, r2
	ldrb	r2, [r10, r2]
	strb	r2, [sp, #120]
	ldr	r2, [sp, #64]                   @ 4-byte Reload
	beq	.LBB0_1
@ %bb.9:                                @   in Loop: Header=BB0_3 Depth=1
	mla	r0, r0, r7, r8
	cmp	r1, #2
	ubfx	r2, r0, #16, #15
	smulbb	r3, r2, r9
	lsr	r3, r3, #17
	add	r3, r3, r3, lsl #2
	sub	r2, r2, r3
	uxth	r2, r2
	ldrb	r2, [r10, r2]
	strb	r2, [sp, #121]
	ldr	r2, [sp, #60]                   @ 4-byte Reload
	beq	.LBB0_1
@ %bb.10:                               @   in Loop: Header=BB0_3 Depth=1
	mla	r0, r0, r7, r8
	ubfx	r1, r0, #16, #15
	smulbb	r2, r1, r9
	lsr	r2, r2, #17
	add	r2, r2, r2, lsl #2
	sub	r1, r1, r2
	ldr	r2, [sp, #56]                   @ 4-byte Reload
	uxth	r1, r1
	ldrb	r1, [r10, r1]
	strb	r1, [sp, #122]
	b	.LBB0_1
.LBB0_11:
	ldr	r0, .LCPI0_10
	mov	r1, r4
.LPC0_10:
	add	r0, pc, r0
	bl	printf
	add	r0, sp, #120
	movw	r9, #1500
	add	r1, r0, #7
	str	r1, [sp, #16]                   @ 4-byte Spill
	add	r1, r0, #6
	str	r1, [sp, #24]                   @ 4-byte Spill
	add	r1, r0, #5
	str	r1, [sp, #32]                   @ 4-byte Spill
	add	r1, r0, #4
	str	r1, [sp, #40]                   @ 4-byte Spill
	add	r1, r0, #3
	str	r1, [sp, #48]                   @ 4-byte Spill
	add	r1, r0, #2
	add	r0, r0, #1
	str	r0, [sp, #64]                   @ 4-byte Spill
	add	r0, sp, #160
	str	r1, [sp, #56]                   @ 4-byte Spill
	add	r1, r0, #7
	str	r1, [sp, #12]                   @ 4-byte Spill
	add	r1, r0, #6
	str	r1, [sp, #20]                   @ 4-byte Spill
	add	r1, r0, #5
	str	r1, [sp, #28]                   @ 4-byte Spill
	add	r1, r0, #4
	str	r1, [sp, #36]                   @ 4-byte Spill
	orr	r1, r0, #3
	str	r1, [sp, #44]                   @ 4-byte Spill
	orr	r1, r0, #2
	orr	r0, r0, #1
	str	r1, [sp, #52]                   @ 4-byte Spill
	str	r0, [sp, #60]                   @ 4-byte Spill
	movw	r8, #12345
	ldr	r6, .LCPI0_11
	mov	r10, #0
	movw	r11, #10923
.LPC0_11:
	add	r6, pc, r6
	b	.LBB0_14
.LBB0_12:                               @   in Loop: Header=BB0_14 Depth=1
	str	r0, [r5]
.LBB0_13:                               @   in Loop: Header=BB0_14 Depth=1
	add	r0, sp, #160
	add	r1, sp, #120
	strb	r10, [r2]
	bl	strverscmp
	asr	r1, r0, #31
	cmp	r0, #0
	mov	r2, #1
	orrne	r1, r2, r0, asr #31
	rsb	r0, r4, r4, lsl #5
	subs	r9, r9, #1
	add	r0, r0, r1
	add	r4, r0, #1
	beq	.LBB0_31
.LBB0_14:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, .LCPI0_12
.LPC0_12:
	ldr	r0, [pc, r0]
	mla	r0, r0, r7, r8
	ubfx	r1, r0, #16, #3
	cmp	r1, #0
	beq	.LBB0_22
@ %bb.15:                               @   in Loop: Header=BB0_14 Depth=1
	mla	r0, r0, r7, r8
	cmp	r1, #1
	ubfx	r2, r0, #16, #15
	smulbb	r3, r2, r11
	lsr	r3, r3, #16
	add	r3, r3, r3, lsl #1
	sub	r2, r2, r3, lsl #1
	uxth	r2, r2
	ldrb	r2, [r6, r2]
	strb	r2, [sp, #160]
	ldr	r2, [sp, #60]                   @ 4-byte Reload
	ldr	r5, .LCPI0_14
.LPC0_14:
	add	r5, pc, r5
	beq	.LBB0_23
@ %bb.16:                               @   in Loop: Header=BB0_14 Depth=1
	mla	r0, r0, r7, r8
	cmp	r1, #2
	ubfx	r2, r0, #16, #15
	smulbb	r3, r2, r11
	lsr	r3, r3, #16
	add	r3, r3, r3, lsl #1
	sub	r2, r2, r3, lsl #1
	uxth	r2, r2
	ldrb	r2, [r6, r2]
	strb	r2, [sp, #161]
	ldr	r2, [sp, #52]                   @ 4-byte Reload
	beq	.LBB0_23
@ %bb.17:                               @   in Loop: Header=BB0_14 Depth=1
	mla	r0, r0, r7, r8
	cmp	r1, #3
	ubfx	r2, r0, #16, #15
	smulbb	r3, r2, r11
	lsr	r3, r3, #16
	add	r3, r3, r3, lsl #1
	sub	r2, r2, r3, lsl #1
	uxth	r2, r2
	ldrb	r2, [r6, r2]
	strb	r2, [sp, #162]
	ldr	r2, [sp, #44]                   @ 4-byte Reload
	beq	.LBB0_23
@ %bb.18:                               @   in Loop: Header=BB0_14 Depth=1
	mla	r0, r0, r7, r8
	cmp	r1, #4
	ubfx	r2, r0, #16, #15
	smulbb	r3, r2, r11
	lsr	r3, r3, #16
	add	r3, r3, r3, lsl #1
	sub	r2, r2, r3, lsl #1
	uxth	r2, r2
	ldrb	r2, [r6, r2]
	strb	r2, [sp, #163]
	ldr	r2, [sp, #36]                   @ 4-byte Reload
	beq	.LBB0_23
@ %bb.19:                               @   in Loop: Header=BB0_14 Depth=1
	mla	r0, r0, r7, r8
	cmp	r1, #5
	ubfx	r2, r0, #16, #15
	smulbb	r3, r2, r11
	lsr	r3, r3, #16
	add	r3, r3, r3, lsl #1
	sub	r2, r2, r3, lsl #1
	uxth	r2, r2
	ldrb	r2, [r6, r2]
	strb	r2, [sp, #164]
	ldr	r2, [sp, #28]                   @ 4-byte Reload
	beq	.LBB0_23
@ %bb.20:                               @   in Loop: Header=BB0_14 Depth=1
	mla	r0, r0, r7, r8
	cmp	r1, #6
	ubfx	r2, r0, #16, #15
	smulbb	r3, r2, r11
	lsr	r3, r3, #16
	add	r3, r3, r3, lsl #1
	sub	r2, r2, r3, lsl #1
	uxth	r2, r2
	ldrb	r2, [r6, r2]
	strb	r2, [sp, #165]
	ldr	r2, [sp, #20]                   @ 4-byte Reload
	beq	.LBB0_23
@ %bb.21:                               @   in Loop: Header=BB0_14 Depth=1
	mla	r0, r0, r7, r8
	ubfx	r1, r0, #16, #15
	smulbb	r2, r1, r11
	lsr	r2, r2, #16
	add	r2, r2, r2, lsl #1
	sub	r1, r1, r2, lsl #1
	ldr	r2, [sp, #12]                   @ 4-byte Reload
	uxth	r1, r1
	ldrb	r1, [r6, r1]
	strb	r1, [sp, #166]
	b	.LBB0_23
.LBB0_22:                               @   in Loop: Header=BB0_14 Depth=1
	ldr	r5, .LCPI0_13
	add	r2, sp, #160
.LPC0_13:
	add	r5, pc, r5
.LBB0_23:                               @   in Loop: Header=BB0_14 Depth=1
	mla	r0, r0, r7, r8
	strb	r10, [r2]
	add	r2, sp, #120
	str	r0, [r5]
	ubfx	r1, r0, #16, #3
	cmp	r1, #0
	beq	.LBB0_13
@ %bb.24:                               @   in Loop: Header=BB0_14 Depth=1
	mla	r0, r0, r7, r8
	cmp	r1, #1
	ubfx	r2, r0, #16, #15
	smulbb	r3, r2, r11
	lsr	r3, r3, #16
	add	r3, r3, r3, lsl #1
	sub	r2, r2, r3, lsl #1
	uxth	r2, r2
	ldrb	r2, [r6, r2]
	strb	r2, [sp, #120]
	ldr	r2, [sp, #64]                   @ 4-byte Reload
	beq	.LBB0_12
@ %bb.25:                               @   in Loop: Header=BB0_14 Depth=1
	mla	r0, r0, r7, r8
	cmp	r1, #2
	ubfx	r2, r0, #16, #15
	smulbb	r3, r2, r11
	lsr	r3, r3, #16
	add	r3, r3, r3, lsl #1
	sub	r2, r2, r3, lsl #1
	uxth	r2, r2
	ldrb	r2, [r6, r2]
	strb	r2, [sp, #121]
	ldr	r2, [sp, #56]                   @ 4-byte Reload
	beq	.LBB0_12
@ %bb.26:                               @   in Loop: Header=BB0_14 Depth=1
	mla	r0, r0, r7, r8
	cmp	r1, #3
	ubfx	r2, r0, #16, #15
	smulbb	r3, r2, r11
	lsr	r3, r3, #16
	add	r3, r3, r3, lsl #1
	sub	r2, r2, r3, lsl #1
	uxth	r2, r2
	ldrb	r2, [r6, r2]
	strb	r2, [sp, #122]
	ldr	r2, [sp, #48]                   @ 4-byte Reload
	beq	.LBB0_12
@ %bb.27:                               @   in Loop: Header=BB0_14 Depth=1
	mla	r0, r0, r7, r8
	cmp	r1, #4
	ubfx	r2, r0, #16, #15
	smulbb	r3, r2, r11
	lsr	r3, r3, #16
	add	r3, r3, r3, lsl #1
	sub	r2, r2, r3, lsl #1
	uxth	r2, r2
	ldrb	r2, [r6, r2]
	strb	r2, [sp, #123]
	ldr	r2, [sp, #40]                   @ 4-byte Reload
	beq	.LBB0_12
@ %bb.28:                               @   in Loop: Header=BB0_14 Depth=1
	mla	r0, r0, r7, r8
	cmp	r1, #5
	ubfx	r2, r0, #16, #15
	smulbb	r3, r2, r11
	lsr	r3, r3, #16
	add	r3, r3, r3, lsl #1
	sub	r2, r2, r3, lsl #1
	uxth	r2, r2
	ldrb	r2, [r6, r2]
	strb	r2, [sp, #124]
	ldr	r2, [sp, #32]                   @ 4-byte Reload
	beq	.LBB0_12
@ %bb.29:                               @   in Loop: Header=BB0_14 Depth=1
	mla	r0, r0, r7, r8
	cmp	r1, #6
	ubfx	r2, r0, #16, #15
	smulbb	r3, r2, r11
	lsr	r3, r3, #16
	add	r3, r3, r3, lsl #1
	sub	r2, r2, r3, lsl #1
	uxth	r2, r2
	ldrb	r2, [r6, r2]
	strb	r2, [sp, #125]
	ldr	r2, [sp, #24]                   @ 4-byte Reload
	beq	.LBB0_12
@ %bb.30:                               @   in Loop: Header=BB0_14 Depth=1
	mla	r0, r0, r7, r8
	ubfx	r1, r0, #16, #15
	smulbb	r2, r1, r11
	lsr	r2, r2, #16
	add	r2, r2, r2, lsl #1
	sub	r1, r1, r2, lsl #1
	ldr	r2, [sp, #16]                   @ 4-byte Reload
	uxth	r1, r1
	ldrb	r1, [r6, r1]
	strb	r1, [sp, #126]
	b	.LBB0_12
.LBB0_31:
	ldr	r0, .LCPI0_15
	mov	r1, r4
.LPC0_15:
	add	r0, pc, r0
	bl	printf
	add	r1, sp, #120
	mov	r10, #4000
	add	r0, r1, #7
	str	r0, [sp, #12]                   @ 4-byte Spill
	add	r0, r1, #6
	str	r0, [sp, #20]                   @ 4-byte Spill
	add	r0, r1, #5
	str	r0, [sp, #28]                   @ 4-byte Spill
	add	r0, r1, #4
	str	r0, [sp, #36]                   @ 4-byte Spill
	add	r0, r1, #3
	str	r0, [sp, #44]                   @ 4-byte Spill
	add	r0, r1, #2
	str	r0, [sp, #52]                   @ 4-byte Spill
	add	r0, r1, #1
	str	r0, [sp, #60]                   @ 4-byte Spill
	add	r0, sp, #160
	movw	r7, #12345
	add	r1, r0, #7
	str	r1, [sp, #8]                    @ 4-byte Spill
	add	r1, r0, #6
	str	r1, [sp, #16]                   @ 4-byte Spill
	add	r1, r0, #5
	str	r1, [sp, #24]                   @ 4-byte Spill
	add	r1, r0, #4
	str	r1, [sp, #32]                   @ 4-byte Spill
	orr	r1, r0, #3
	str	r1, [sp, #40]                   @ 4-byte Spill
	orr	r1, r0, #2
	orr	r0, r0, #1
	str	r1, [sp, #48]                   @ 4-byte Spill
	str	r0, [sp, #56]                   @ 4-byte Spill
	b	.LBB0_34
.LBB0_32:                               @   in Loop: Header=BB0_34 Depth=1
	str	r0, [r12]
.LBB0_33:                               @   in Loop: Header=BB0_34 Depth=1
	strb	lr, [r2]
	add	r0, sp, #160
	ldr	r2, [sp, #64]                   @ 4-byte Reload
	bl	fnmatch
	rsb	r1, r4, r4, lsl #5
	subs	r10, r10, #1
	add	r4, r0, r1
	movw	r7, #12345
	beq	.LBB0_51
.LBB0_34:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, .LCPI0_16
	movw	r8, #20077
	movt	r8, #16838
	movw	r2, #26215
	mov	r6, #11
.LPC0_16:
	ldr	r0, [pc, r0]
	mla	r0, r0, r8, r7
	ubfx	r1, r0, #16, #15
	ldr	r11, .LCPI0_17
	mla	r9, r0, r8, r7
.LPC0_17:
	add	r11, pc, r11
	smulbb	r2, r1, r2
	lsr	r2, r2, #18
	add	r2, r2, r2, lsl #2
	sub	r1, r1, r2, lsl #1
	and	r2, r1, #14
	cmp	r2, #8
	ldr	r2, .LCPI0_18
	uxth	r1, r1
	movweq	r6, #10
.LPC0_18:
	add	r2, pc, r2
	moveq	r11, r2
	ldr	r2, .LCPI0_19
.LPC0_19:
	add	r2, pc, r2
	ldr	r1, [r2, r1, lsl #2]
	str	r1, [sp, #64]                   @ 4-byte Spill
	ubfx	r5, r9, #16, #3
	cmp	r5, #0
	beq	.LBB0_42
@ %bb.35:                               @   in Loop: Header=BB0_34 Depth=1
	mla	r9, r9, r8, r7
	mov	r1, r6
	ubfx	r0, r9, #16, #15
	bl	__aeabi_uidivmod
	ldrb	r0, [r11, r1]
	movw	r7, #12345
	cmp	r5, #1
	strb	r0, [sp, #160]
	ldr	r0, [sp, #56]                   @ 4-byte Reload
	beq	.LBB0_43
@ %bb.36:                               @   in Loop: Header=BB0_34 Depth=1
	mla	r9, r9, r8, r7
	mov	r1, r6
	ubfx	r0, r9, #16, #15
	bl	__aeabi_uidivmod
	ldrb	r0, [r11, r1]
	movw	r7, #12345
	cmp	r5, #2
	strb	r0, [sp, #161]
	ldr	r0, [sp, #48]                   @ 4-byte Reload
	beq	.LBB0_43
@ %bb.37:                               @   in Loop: Header=BB0_34 Depth=1
	mla	r9, r9, r8, r7
	mov	r1, r6
	ubfx	r0, r9, #16, #15
	bl	__aeabi_uidivmod
	ldrb	r0, [r11, r1]
	movw	r7, #12345
	cmp	r5, #3
	strb	r0, [sp, #162]
	ldr	r0, [sp, #40]                   @ 4-byte Reload
	beq	.LBB0_43
@ %bb.38:                               @   in Loop: Header=BB0_34 Depth=1
	mla	r9, r9, r8, r7
	mov	r1, r6
	ubfx	r0, r9, #16, #15
	bl	__aeabi_uidivmod
	ldrb	r0, [r11, r1]
	movw	r7, #12345
	cmp	r5, #4
	strb	r0, [sp, #163]
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	beq	.LBB0_43
@ %bb.39:                               @   in Loop: Header=BB0_34 Depth=1
	mla	r9, r9, r8, r7
	mov	r1, r6
	ubfx	r0, r9, #16, #15
	bl	__aeabi_uidivmod
	ldrb	r0, [r11, r1]
	movw	r7, #12345
	cmp	r5, #5
	strb	r0, [sp, #164]
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	beq	.LBB0_43
@ %bb.40:                               @   in Loop: Header=BB0_34 Depth=1
	mla	r9, r9, r8, r7
	mov	r1, r6
	ubfx	r0, r9, #16, #15
	bl	__aeabi_uidivmod
	ldrb	r0, [r11, r1]
	movw	r7, #12345
	cmp	r5, #6
	strb	r0, [sp, #165]
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	beq	.LBB0_43
@ %bb.41:                               @   in Loop: Header=BB0_34 Depth=1
	mla	r9, r9, r8, r7
	mov	r1, r6
	ubfx	r0, r9, #16, #15
	bl	__aeabi_uidivmod
	ldrb	r0, [r11, r1]
	movw	r7, #12345
	strb	r0, [sp, #166]
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	b	.LBB0_43
.LBB0_42:                               @   in Loop: Header=BB0_34 Depth=1
	add	r0, sp, #160
.LBB0_43:                               @   in Loop: Header=BB0_34 Depth=1
	mov	lr, #0
	add	r1, sp, #120
	strb	lr, [r0]
	mla	r0, r9, r8, r7
	ldr	r12, .LCPI0_20
	mov	r2, r1
	movw	r8, #18725
.LPC0_20:
	add	r12, pc, r12
	str	r0, [r12]
	ubfx	r6, r0, #16, #3
	ldr	r9, .LCPI0_21
	cmp	r6, #0
.LPC0_21:
	add	r9, pc, r9
	beq	.LBB0_33
@ %bb.44:                               @   in Loop: Header=BB0_34 Depth=1
	movw	r5, #20077
	cmp	r6, #1
	movt	r5, #16838
	mla	r0, r0, r5, r7
	ubfx	r2, r0, #16, #15
	smulbb	r3, r2, r8
	lsr	r3, r3, #17
	sub	r3, r3, r3, lsl #3
	add	r2, r2, r3
	uxth	r2, r2
	ldrb	r2, [r9, r2]
	strb	r2, [sp, #120]
	ldr	r2, [sp, #60]                   @ 4-byte Reload
	beq	.LBB0_32
@ %bb.45:                               @   in Loop: Header=BB0_34 Depth=1
	mla	r0, r0, r5, r7
	cmp	r6, #2
	ubfx	r2, r0, #16, #15
	smulbb	r3, r2, r8
	lsr	r3, r3, #17
	sub	r3, r3, r3, lsl #3
	add	r2, r2, r3
	uxth	r2, r2
	ldrb	r2, [r9, r2]
	strb	r2, [sp, #121]
	ldr	r2, [sp, #52]                   @ 4-byte Reload
	beq	.LBB0_32
@ %bb.46:                               @   in Loop: Header=BB0_34 Depth=1
	mla	r0, r0, r5, r7
	cmp	r6, #3
	ubfx	r2, r0, #16, #15
	smulbb	r3, r2, r8
	lsr	r3, r3, #17
	sub	r3, r3, r3, lsl #3
	add	r2, r2, r3
	uxth	r2, r2
	ldrb	r2, [r9, r2]
	strb	r2, [sp, #122]
	ldr	r2, [sp, #44]                   @ 4-byte Reload
	beq	.LBB0_32
@ %bb.47:                               @   in Loop: Header=BB0_34 Depth=1
	mla	r0, r0, r5, r7
	cmp	r6, #4
	ubfx	r2, r0, #16, #15
	smulbb	r3, r2, r8
	lsr	r3, r3, #17
	sub	r3, r3, r3, lsl #3
	add	r2, r2, r3
	uxth	r2, r2
	ldrb	r2, [r9, r2]
	strb	r2, [sp, #123]
	ldr	r2, [sp, #36]                   @ 4-byte Reload
	beq	.LBB0_32
@ %bb.48:                               @   in Loop: Header=BB0_34 Depth=1
	mla	r0, r0, r5, r7
	cmp	r6, #5
	ubfx	r2, r0, #16, #15
	smulbb	r3, r2, r8
	lsr	r3, r3, #17
	sub	r3, r3, r3, lsl #3
	add	r2, r2, r3
	uxth	r2, r2
	ldrb	r2, [r9, r2]
	strb	r2, [sp, #124]
	ldr	r2, [sp, #28]                   @ 4-byte Reload
	beq	.LBB0_32
@ %bb.49:                               @   in Loop: Header=BB0_34 Depth=1
	mla	r0, r0, r5, r7
	cmp	r6, #6
	ubfx	r2, r0, #16, #15
	smulbb	r3, r2, r8
	lsr	r3, r3, #17
	sub	r3, r3, r3, lsl #3
	add	r2, r2, r3
	uxth	r2, r2
	ldrb	r2, [r9, r2]
	strb	r2, [sp, #125]
	ldr	r2, [sp, #20]                   @ 4-byte Reload
	beq	.LBB0_32
@ %bb.50:                               @   in Loop: Header=BB0_34 Depth=1
	mla	r0, r0, r5, r7
	ubfx	r3, r0, #16, #15
	smulbb	r2, r3, r8
	lsr	r2, r2, #17
	sub	r2, r2, r2, lsl #3
	add	r2, r3, r2
	uxth	r2, r2
	ldrb	r2, [r9, r2]
	strb	r2, [sp, #126]
	ldr	r2, [sp, #12]                   @ 4-byte Reload
	b	.LBB0_32
.LBB0_51:
	ldr	r0, .LCPI0_22
	mov	r1, r4
.LPC0_22:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_23
	mov	r2, #0
	ldr	r1, .LCPI0_24
	mov	r4, #0
.LPC0_23:
	add	r0, pc, r0
.LPC0_24:
	add	r1, pc, r1
	bl	fnmatch
	mov	r8, r0
	ldr	r0, .LCPI0_25
	ldr	r1, .LCPI0_26
	mov	r2, #0
.LPC0_25:
	add	r0, pc, r0
.LPC0_26:
	add	r1, pc, r1
	bl	fnmatch
	mov	r5, r0
	ldr	r0, .LCPI0_27
	ldr	r1, .LCPI0_28
	mov	r2, #1
.LPC0_27:
	add	r0, pc, r0
.LPC0_28:
	add	r1, pc, r1
	bl	fnmatch
	mov	r6, r0
	ldr	r0, .LCPI0_29
	ldr	r1, .LCPI0_30
	mov	r2, #32
.LPC0_29:
	add	r0, pc, r0
.LPC0_30:
	add	r1, pc, r1
	bl	fnmatch
	str	r0, [sp]
	mov	r1, r8
	ldr	r0, .LCPI0_31
	mov	r2, r5
	mov	r3, r6
.LPC0_31:
	add	r0, pc, r0
	bl	printf
	add	r8, sp, #160
	mov	r1, #0
	add	r0, r8, #4
	mov	r2, #36
	bl	memset
	movw	r0, #28271
	mov	r1, #4
	movt	r0, #14949
	mov	r2, r8
	str	r0, [sp, #160]
	ldr	r0, .LCPI0_32
.LPC0_32:
	add	r0, pc, r0
	bl	printf
	ldr	r5, .LCPI0_33
	mov	r1, #46
.LPC0_33:
	add	r5, pc, r5
	mov	r0, r5
	bl	index
	mov	r6, r0
	mov	r0, r5
	mov	r1, #46
	bl	rindex
	mov	r2, r0
	ldr	r0, .LCPI0_34
	mov	r1, r6
.LPC0_34:
	add	r0, pc, r0
	bl	printf
	ldr	r9, .LCPI0_35
	ldr	r5, .LCPI0_36
.LPC0_35:
	add	r9, pc, r9
.LPC0_36:
	add	r5, pc, r5
.LBB0_52:                               @ =>This Inner Loop Header: Depth=1
	ldr	r6, [r9, r4, lsl #2]
	mov	r0, r6
	bl	basename
	mov	r1, r0
	mov	r0, r5
	bl	printf
	mov	r0, r8
	mov	r1, r6
	bl	strcpy
	bl	__xpg_basename
	mov	r1, r0
	mov	r0, r5
	bl	printf
	mov	r0, r8
	mov	r1, r6
	bl	strcpy
	bl	dirname
	bl	puts
	add	r4, r4, #1
	cmp	r4, #8
	bne	.LBB0_52
@ %bb.53:
	mov	r0, #11
	bl	strsignal
	mov	r5, r0
	mov	r0, #14
	bl	strsignal
	mov	r6, r0
	mov	r0, #99
	bl	strsignal
	mov	r3, r0
	ldr	r0, .LCPI0_37
	mov	r1, r5
	mov	r2, r6
.LPC0_37:
	add	r0, pc, r0
	bl	printf
	add	r5, sp, #120
	mov	r0, #13
	mov	r2, #40
	mov	r1, r5
	bl	__xpg_strerror_r
	mov	r6, r0
	mov	r0, #13
	mov	r1, r8
	mov	r2, #4
	bl	__xpg_strerror_r
	str	r8, [sp]
	mov	r3, r0
	ldr	r0, .LCPI0_38
	mov	r1, r6
	mov	r2, r5
.LPC0_38:
	add	r0, pc, r0
	bl	printf
	mov	r0, #2
	mov	r1, r8
	mov	r2, #40
	bl	strerror_r
	bl	puts
	add	r0, sp, #112
	mvn	r1, #16
	mov	r2, #5
	bl	div
	add	r0, sp, #104
	mvn	r1, #16
	mov	r2, #5
	ldr	r4, [sp, #112]
	bl	div
	ldr	r2, [sp, #108]
	mov	r1, r4
	ldr	r0, .LCPI0_39
.LPC0_39:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_40
	mov	r1, #0
	mov	r2, #10
	mov	r5, #0
.LPC0_40:
	add	r0, pc, r0
	bl	strtoimax
	mov	r4, r0
	ldr	r0, .LCPI0_41
	mov	r6, r1
	mov	r1, #0
.LPC0_41:
	add	r0, pc, r0
	mov	r2, #16
	bl	strtoumax
	strd	r0, r1, [sp]
	mov	r2, r4
	ldr	r0, .LCPI0_42
	mov	r3, r6
.LPC0_42:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	mvn	r1, #-2147483648
	mov	r2, #4
	bl	reallocarray
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI0_43
.LPC0_43:
	add	r0, pc, r0
	bl	printf
	str	r5, [sp, #100]
	movw	r7, #20077
	ldr	r11, .LCPI0_44
	add	r8, sp, #100
	ldr	r9, .LCPI0_45
	mov	r6, #0
	ldr	r10, .LCPI0_46
.LPC0_44:
	add	r11, pc, r11
.LPC0_45:
	add	r9, pc, r9
	movt	r7, #16838
.LPC0_46:
	add	r10, pc, r10
.LBB0_54:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, .LCPI0_47
	movw	r1, #12345
	mov	r2, #400
	mov	r4, r11
.LPC0_47:
	ldr	r0, [pc, r0]
	mla	r0, r0, r7, r1
	movw	r1, #5243
	str	r0, [r10]
	ubfx	r0, r0, #16, #15
	smulbb	r1, r0, r1
	lsr	r1, r1, #21
	mls	r0, r1, r2, r0
	mov	r1, r8
	mov	r2, r9
	uxth	r0, r0
	str	r0, [r4, r5]!
	mov	r0, r4
	bl	tsearch
	ldr	r0, [r0]
	add	r5, r5, #4
	cmp	r4, r0
	addeq	r6, r6, #1
	cmp	r5, #2000
	bne	.LBB0_54
@ %bb.55:
	mov	r0, #0
	add	r4, sp, #72
	str	r0, [sp, #72]
	add	r7, sp, #100
	ldr	r5, .LCPI0_48
.LPC0_48:
	add	r5, pc, r5
.LBB0_56:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r7
	mov	r2, r5
	bl	tdelete
	ldr	r1, [sp, #72]
	cmp	r0, #0
	subne	r6, r6, #1
	cmp	r1, #396
	add	r2, r1, #3
	str	r2, [sp, #72]
	ble	.LBB0_56
@ %bb.57:
	ldr	r0, [sp, #100]
	ldr	r1, .LCPI0_49
.LPC0_49:
	add	r1, pc, r1
	bl	twalk
	mov	r0, #3
	add	r8, sp, #96
	str	r0, [sp, #96]
	add	r1, sp, #100
	ldr	r4, .LCPI0_50
	mov	r0, r8
	mov	r2, r5
.LPC0_50:
	ldr	r4, [pc, r4]
	ldr	r7, .LCPI0_51
.LPC0_51:
	ldr	r7, [pc, r7]
	bl	tfind
	clz	r0, r0
	mov	r1, r6
	mov	r2, r4
	mov	r3, r7
	lsr	r0, r0, #5
	str	r0, [sp]
	ldr	r0, .LCPI0_52
.LPC0_52:
	add	r0, pc, r0
	bl	printf
	mov	r0, #2
	add	r7, sp, #72
	str	r0, [sp, #92]
	mov	r0, #9
	str	r0, [sp, #96]
	mov	r0, #6
	add	r9, sp, #92
	str	r0, [sp, #76]
	mov	r0, #5
	mov	r6, #0
	str	r0, [sp, #72]
	mov	r0, r8
	mov	r1, r7
	mov	r2, r9
	mov	r3, #4
	str	r6, [sp, #84]
	str	r6, [sp, #80]
	str	r5, [sp]
	bl	lfind
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI0_53
.LPC0_53:
	add	r0, pc, r0
	bl	printf
	mov	r0, r8
	mov	r1, r7
	mov	r2, r9
	mov	r3, #4
	str	r5, [sp]
	bl	lsearch
	mov	r0, r8
	mov	r1, r7
	mov	r2, r9
	mov	r3, #4
	str	r5, [sp]
	bl	lsearch
	ldr	r1, [sp, #92]
	ldr	r2, [sp, #80]
	ldr	r0, .LCPI0_54
.LPC0_54:
	add	r0, pc, r0
	bl	printf
	mov	r0, #50
	bl	hcreate
	ldr	r4, .LCPI0_55
	ldr	r7, .LCPI0_56
.LPC0_55:
	add	r4, pc, r4
.LPC0_56:
	add	r7, pc, r7
	mov	r5, r4
.LBB0_58:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r7
	mov	r2, r6
	bl	sprintf
	mov	r0, r5
	mov	r1, r6
	mov	r2, #1
	bl	hsearch
	add	r6, r6, #1
	add	r4, r4, #8
	add	r5, r5, #8
	cmp	r6, #50
	bne	.LBB0_58
@ %bb.59:
	ldr	r0, .LCPI0_57
	mov	r1, #0
	mov	r2, #0
	mov	r5, #0
.LPC0_57:
	add	r0, pc, r0
	bl	hsearch
	ldr	r4, [r0, #4]
	mov	r1, #0
	ldr	r0, .LCPI0_58
	mov	r2, #0
.LPC0_58:
	add	r0, pc, r0
	bl	hsearch
	clz	r0, r0
	mov	r1, r4
	lsr	r2, r0, #5
	ldr	r0, .LCPI0_59
.LPC0_59:
	add	r0, pc, r0
	bl	printf
	bl	hdestroy
	mvn	r0, #0
	mov	r1, #500
	str	r0, [sp, #68]
	add	r0, sp, #68
	str	r0, [sp]
	mov	r0, r11
	ldr	r3, .LCPI0_60
	mov	r2, #4
.LPC0_60:
	add	r3, pc, r3
	bl	qsort_r
	ldr	r1, [r11, #4]
	ldr	r0, .LCPI0_61
.LPC0_61:
	ldr	r0, [pc, r0]
	cmp	r0, r1
	ldrge	r0, [r11, #1000]
	cmpge	r1, r0
	bge	.LBB0_61
.LBB0_60:
	ldr	r0, .LCPI0_62
	mov	r1, r5
.LPC0_62:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_63
.LPC0_63:
	add	r0, pc, r0
	bl	atexit
	ldr	r0, .LCPI0_64
.LPC0_64:
	add	r0, pc, r0
	bl	at_quick_exit
	mov	r0, #4
	bl	quick_exit
.LBB0_61:
	ldr	r1, [r11, #1996]
	mov	r5, #0
	cmp	r0, r1
	movwge	r5, #1
	b	.LBB0_60
	.p2align	2
@ %bb.62:
.LCPI0_0:
	.long	.L.str.1-(.LPC0_0+8)
.LCPI0_1:
	.long	.L.str.2-(.LPC0_1+8)
.LCPI0_2:
	.long	.L.str.3-(.LPC0_2+8)
.LCPI0_3:
	.long	.L.str.4-(.LPC0_3+8)
.LCPI0_4:
	.long	.L.str.5-(.LPC0_4+8)
.LCPI0_5:
	.long	.L.str.6-(.LPC0_5+8)
.LCPI0_6:
	.long	.L.str-(.LPC0_6+8)
.LCPI0_7:
	.long	.L.str.7-(.LPC0_7+8)
.LCPI0_8:
	.long	seed-(.LPC0_8+8)
.LCPI0_9:
	.long	seed-(.LPC0_9+8)
.LCPI0_10:
	.long	.L.str.8-(.LPC0_10+8)
.LCPI0_11:
	.long	.L.str.9-(.LPC0_11+8)
.LCPI0_12:
	.long	seed-(.LPC0_12+8)
.LCPI0_13:
	.long	seed-(.LPC0_13+8)
.LCPI0_14:
	.long	seed-(.LPC0_14+8)
.LCPI0_15:
	.long	.L.str.8-(.LPC0_15+8)
.LCPI0_16:
	.long	seed-(.LPC0_16+8)
.LCPI0_17:
	.long	.L.str.11-(.LPC0_17+8)
.LCPI0_18:
	.long	.L.str.10-(.LPC0_18+8)
.LCPI0_19:
	.long	main.ways-(.LPC0_19+8)
.LCPI0_20:
	.long	seed-(.LPC0_20+8)
.LCPI0_21:
	.long	.L.str.12-(.LPC0_21+8)
.LCPI0_22:
	.long	.L.str.8-(.LPC0_22+8)
.LCPI0_23:
	.long	.L.str.14-(.LPC0_23+8)
.LCPI0_24:
	.long	.L.str.15-(.LPC0_24+8)
.LCPI0_25:
	.long	.L.str.16-(.LPC0_25+8)
.LCPI0_26:
	.long	.L.str.17-(.LPC0_26+8)
.LCPI0_27:
	.long	.L.str.18-(.LPC0_27+8)
.LCPI0_28:
	.long	.L.str.19-(.LPC0_28+8)
.LCPI0_29:
	.long	.L.str.20-(.LPC0_29+8)
.LCPI0_30:
	.long	.L.str.21-(.LPC0_30+8)
.LCPI0_31:
	.long	.L.str.13-(.LPC0_31+8)
.LCPI0_32:
	.long	.L.str.22-(.LPC0_32+8)
.LCPI0_33:
	.long	.L.str.25-(.LPC0_33+8)
.LCPI0_34:
	.long	.L.str.24-(.LPC0_34+8)
.LCPI0_35:
	.long	main.paths-(.LPC0_35+8)
.LCPI0_36:
	.long	.L.str.33-(.LPC0_36+8)
.LCPI0_37:
	.long	.L.str.35-(.LPC0_37+8)
.LCPI0_38:
	.long	.L.str.36-(.LPC0_38+8)
.LCPI0_39:
	.long	.L.str.37-(.LPC0_39+8)
.LCPI0_40:
	.long	.L.str.39-(.LPC0_40+8)
.LCPI0_41:
	.long	.L.str.40-(.LPC0_41+8)
.LCPI0_42:
	.long	.L.str.38-(.LPC0_42+8)
.LCPI0_43:
	.long	.L.str.41-(.LPC0_43+8)
.LCPI0_44:
	.long	main.numbers-(.LPC0_44+8)
.LCPI0_45:
	.long	by_number-(.LPC0_45+8)
.LCPI0_46:
	.long	seed-(.LPC0_46+8)
.LCPI0_47:
	.long	seed-(.LPC0_47+8)
.LCPI0_48:
	.long	by_number-(.LPC0_48+8)
.LCPI0_49:
	.long	visit-(.LPC0_49+8)
.LCPI0_50:
	.long	seen-(.LPC0_50+8)
.LCPI0_51:
	.long	ordered-(.LPC0_51+8)
.LCPI0_52:
	.long	.L.str.13-(.LPC0_52+8)
.LCPI0_53:
	.long	.L.str.42-(.LPC0_53+8)
.LCPI0_54:
	.long	.L.str.37-(.LPC0_54+8)
.LCPI0_55:
	.long	main.keys-(.LPC0_55+8)
.LCPI0_56:
	.long	.L.str.43-(.LPC0_56+8)
.LCPI0_57:
	.long	.L.str.44-(.LPC0_57+8)
.LCPI0_58:
	.long	.L.str.45-(.LPC0_58+8)
.LCPI0_59:
	.long	.L.str.37-(.LPC0_59+8)
.LCPI0_60:
	.long	by_way-(.LPC0_60+8)
.LCPI0_61:
	.long	main.numbers-(.LPC0_61+8)
.LCPI0_62:
	.long	.L.str.41-(.LPC0_62+8)
.LCPI0_63:
	.long	never-(.LPC0_63+8)
.LCPI0_64:
	.long	bye-(.LPC0_64+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function by_number
	.type	by_number,%function
	.code	32                              @ @by_number
by_number:
	.fnstart
@ %bb.0:
	ldr	r1, [r1]
	ldr	r0, [r0]
	sub	r0, r0, r1
	bx	lr
.Lfunc_end1:
	.size	by_number, .Lfunc_end1-by_number
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function visit
	.type	visit,%function
	.code	32                              @ @visit
visit:
	.fnstart
@ %bb.0:
	bic	r1, r1, #2
	cmp	r1, #1
	bxne	lr
.LBB2_1:
	ldr	r0, [r0]
	ldr	r0, [r0]
	ldr	r1, .LCPI2_0
.LPC2_0:
	ldr	r1, [pc, r1]
	ldr	r2, .LCPI2_1
	cmp	r0, r1
.LPC2_1:
	add	r2, pc, r2
	str	r0, [r2]
	ldr	r2, .LCPI2_2
.LPC2_2:
	ldr	r2, [pc, r2]
	ldr	r3, .LCPI2_3
	add	r2, r2, #1
.LPC2_3:
	add	r3, pc, r3
	str	r2, [r3]
	mov	r3, #0
	ldr	r2, .LCPI2_4
.LPC2_4:
	ldr	r2, [pc, r2]
	ldr	r0, .LCPI2_5
	andgt	r3, r2, #1
.LPC2_5:
	add	r0, pc, r0
	str	r3, [r0]
	bx	lr
	.p2align	2
@ %bb.2:
.LCPI2_0:
	.long	last-(.LPC2_0+8)
.LCPI2_1:
	.long	last-(.LPC2_1+8)
.LCPI2_2:
	.long	seen-(.LPC2_2+8)
.LCPI2_3:
	.long	seen-(.LPC2_3+8)
.LCPI2_4:
	.long	ordered-(.LPC2_4+8)
.LCPI2_5:
	.long	ordered-(.LPC2_5+8)
.Lfunc_end2:
	.size	visit, .Lfunc_end2-visit
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function by_way
	.type	by_way,%function
	.code	32                              @ @by_way
by_way:
	.fnstart
@ %bb.0:
	ldr	r1, [r1]
	ldr	r0, [r0]
	sub	r0, r0, r1
	ldr	r1, [r2]
	mul	r0, r0, r1
	bx	lr
.Lfunc_end3:
	.size	by_way, .Lfunc_end3-by_way
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function never
	.type	never,%function
	.code	32                              @ @never
never:
	.fnstart
@ %bb.0:
	ldr	r0, .LCPI4_0
.LPC4_0:
	add	r0, pc, r0
	b	puts
	.p2align	2
@ %bb.1:
.LCPI4_0:
	.long	.Lstr-(.LPC4_0+8)
.Lfunc_end4:
	.size	never, .Lfunc_end4-never
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function bye
	.type	bye,%function
	.code	32                              @ @bye
bye:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	ldr	r0, .LCPI5_0
.LPC5_0:
	add	r0, pc, r0
	bl	puts
	mov	r0, #0
	pop	{r11, lr}
	b	fflush
	.p2align	2
@ %bb.1:
.LCPI5_0:
	.long	.Lstr.48-(.LPC5_0+8)
.Lfunc_end5:
	.size	bye, .Lfunc_end5-bye
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"%s|%d|%s\n"
	.size	.L.str, 10

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"Hello World"
	.size	.L.str.1, 12

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"WORLD"
	.size	.L.str.2, 6

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"abc"
	.size	.L.str.3, 4

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"x"
	.size	.L.str.4, 2

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"q"
	.size	.L.str.5, 2

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.zero	1
	.size	.L.str.6, 1

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"aAbB1"
	.size	.L.str.7, 6

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"%u\n"
	.size	.L.str.8, 4

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"0012a."
	.size	.L.str.9, 7

	.type	main.ways,%object               @ @main.ways
	.section	.rodata,"a",%progbits
	.p2align	2, 0x0
main.ways:
	.long	0                               @ 0x0
	.long	1                               @ 0x1
	.long	2                               @ 0x2
	.long	4                               @ 0x4
	.long	5                               @ 0x5
	.long	8                               @ 0x8
	.long	16                              @ 0x10
	.long	7                               @ 0x7
	.long	32                              @ 0x20
	.long	32                              @ 0x20
	.size	main.ways, 40

	.type	.L.str.10,%object               @ @.str.10
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.10:
	.asciz	"ab*?@(|)+!"
	.size	.L.str.10, 11

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"ab/.*?[]!-\\"
	.size	.L.str.11, 12

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"ab/.Aab"
	.size	.L.str.12, 8

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"%d %d %d %d\n"
	.size	.L.str.13, 13

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"*.[ch]"
	.size	.L.str.14, 7

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"file.c"
	.size	.L.str.15, 7

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"[[:upper:]]*"
	.size	.L.str.16, 13

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"Abc"
	.size	.L.str.17, 4

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"src/*"
	.size	.L.str.18, 6

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"src/a/b"
	.size	.L.str.19, 8

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"@(a|bc)+(d)"
	.size	.L.str.20, 12

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"bcdd"
	.size	.L.str.21, 5

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"%d %s\n"
	.size	.L.str.22, 7

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"%s %s\n"
	.size	.L.str.24, 7

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"a.b.c"
	.size	.L.str.25, 6

	.type	main.paths,%object              @ @main.paths
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
main.paths:
	.long	.L.str.26
	.long	.L.str.27
	.long	.L.str.28
	.long	.L.str.29
	.long	.L.str.30
	.long	.L.str.6
	.long	.L.str.31
	.long	.L.str.32
	.size	main.paths, 32

	.type	.L.str.26,%object               @ @.str.26
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.26:
	.asciz	"/usr/lib/x.c"
	.size	.L.str.26, 13

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	"/usr/"
	.size	.L.str.27, 6

	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	"usr"
	.size	.L.str.28, 4

	.type	.L.str.29,%object               @ @.str.29
.L.str.29:
	.asciz	"/"
	.size	.L.str.29, 2

	.type	.L.str.30,%object               @ @.str.30
.L.str.30:
	.asciz	"a//b//"
	.size	.L.str.30, 7

	.type	.L.str.31,%object               @ @.str.31
.L.str.31:
	.asciz	"."
	.size	.L.str.31, 2

	.type	.L.str.32,%object               @ @.str.32
.L.str.32:
	.asciz	"//"
	.size	.L.str.32, 3

	.type	.L.str.33,%object               @ @.str.33
.L.str.33:
	.asciz	"%s "
	.size	.L.str.33, 4

	.type	.L.str.35,%object               @ @.str.35
.L.str.35:
	.asciz	"%s|%s|%s\n"
	.size	.L.str.35, 10

	.type	.L.str.36,%object               @ @.str.36
.L.str.36:
	.asciz	"%d %s|%d %s\n"
	.size	.L.str.36, 13

	.type	.L.str.37,%object               @ @.str.37
.L.str.37:
	.asciz	"%d %d\n"
	.size	.L.str.37, 7

	.type	.L.str.38,%object               @ @.str.38
.L.str.38:
	.asciz	"%lld %llu\n"
	.size	.L.str.38, 11

	.type	.L.str.39,%object               @ @.str.39
.L.str.39:
	.asciz	"-9223372036854775808"
	.size	.L.str.39, 21

	.type	.L.str.40,%object               @ @.str.40
.L.str.40:
	.asciz	"ffffffffffffffff"
	.size	.L.str.40, 17

	.type	.L.str.41,%object               @ @.str.41
.L.str.41:
	.asciz	"%d\n"
	.size	.L.str.41, 4

	.type	main.numbers,%object            @ @main.numbers
	.local	main.numbers
	.comm	main.numbers,2000,4
	.type	seen,%object                    @ @seen
	.local	seen
	.comm	seen,4,4
	.type	ordered,%object                 @ @ordered
	.data
	.p2align	2, 0x0
ordered:
	.long	1                               @ 0x1
	.size	ordered, 4

	.type	.L__const.main.list,%object     @ @__const.main.list
	.section	.rodata.cst16,"aM",%progbits,16
	.p2align	3, 0x0
.L__const.main.list:
	.long	5                               @ 0x5
	.long	6                               @ 0x6
	.long	0                               @ 0x0
	.long	0                               @ 0x0
	.size	.L__const.main.list, 16

	.type	.L.str.42,%object               @ @.str.42
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.42:
	.asciz	"%d "
	.size	.L.str.42, 4

	.type	main.keys,%object               @ @main.keys
	.local	main.keys
	.comm	main.keys,400,1
	.type	.L.str.43,%object               @ @.str.43
.L.str.43:
	.asciz	"key%d"
	.size	.L.str.43, 6

	.type	.L.str.44,%object               @ @.str.44
.L.str.44:
	.asciz	"key37"
	.size	.L.str.44, 6

	.type	.L.str.45,%object               @ @.str.45
.L.str.45:
	.asciz	"none"
	.size	.L.str.45, 5

	.type	seed,%object                    @ @seed
	.data
	.p2align	2, 0x0
seed:
	.long	7                               @ 0x7
	.size	seed, 4

	.type	last,%object                    @ @last
	.p2align	2, 0x0
last:
	.long	4294967295                      @ 0xffffffff
	.size	last, 4

	.type	.Lstr,%object                   @ @str
	.section	.rodata.str1.1,"aMS",%progbits,1
.Lstr:
	.asciz	"never"
	.size	.Lstr, 6

	.type	.Lstr.48,%object                @ @str.48
.Lstr.48:
	.asciz	"quick"
	.size	.Lstr.48, 6

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym by_number
	.addrsig_sym visit
	.addrsig_sym by_way
	.addrsig_sym never
	.addrsig_sym bye
	.addrsig_sym main.numbers
	.addrsig_sym main.keys
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

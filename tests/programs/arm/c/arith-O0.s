# exit: 0
	.text
	.syntax unified
	.eabi_attribute	67, "2.09"	@ Tag_conformance
	.cpu	cortex-a15
	.eabi_attribute	6, 10	@ Tag_CPU_arch
	.eabi_attribute	7, 65	@ Tag_CPU_arch_profile
	.eabi_attribute	8, 1	@ Tag_ARM_ISA_use
	.eabi_attribute	9, 2	@ Tag_THUMB_ISA_use
	.fpu	neon-vfpv4
	.eabi_attribute	36, 1	@ Tag_FP_HP_extension
	.eabi_attribute	42, 1	@ Tag_MPextension_use
	.eabi_attribute	44, 2	@ Tag_DIV_use
	.eabi_attribute	34, 1	@ Tag_CPU_unaligned_access
	.eabi_attribute	68, 3	@ Tag_Virtualization_use
	.eabi_attribute	15, 1	@ Tag_ABI_PCS_RW_data
	.eabi_attribute	16, 1	@ Tag_ABI_PCS_RO_data
	.eabi_attribute	17, 2	@ Tag_ABI_PCS_GOT_use
	.eabi_attribute	20, 1	@ Tag_ABI_FP_denormal
	.eabi_attribute	21, 0	@ Tag_ABI_FP_exceptions
	.eabi_attribute	23, 3	@ Tag_ABI_FP_number_model
	.eabi_attribute	24, 1	@ Tag_ABI_align_needed
	.eabi_attribute	25, 1	@ Tag_ABI_align_preserved
	.eabi_attribute	28, 1	@ Tag_ABI_VFP_args
	.eabi_attribute	38, 1	@ Tag_ABI_FP_16bit_format
	.eabi_attribute	18, 4	@ Tag_ABI_PCS_wchar_t
	.eabi_attribute	26, 2	@ Tag_ABI_enum_size
	.eabi_attribute	14, 0	@ Tag_ABI_PCS_R9_use
	.file	"arith.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	.setfp	r11, sp
	mov	r11, sp
	.pad	#120
	sub	sp, sp, #120
	movw	r0, #9
	str	r0, [r11, #-4]
	movw	r0, #0
	str	r0, [r11, #-8]
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r11, #-8]
	ldr	r1, [r11, #-4]
	cmp	r0, r1
	bge	.LBB0_43
@ %bb.2:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r1, [r11, #-8]
	ldr	r0, .LCPI0_0
.LPC0_0:
	add	r0, pc, r0
	add	r1, r0, r1, lsl #3
	ldrd	r2, r3, [r1]
	mov	r1, r2
	mov	r2, r3
	str	r2, [r11, #-12]
	str	r1, [r11, #-16]
	ldr	r1, [r11, #-8]
	add	r3, r1, #3
	ldr	r2, [r11, #-4]
	sdiv	r1, r3, r2
	mls	r1, r1, r2, r3
	add	r0, r0, r1, lsl #3
	ldrd	r2, r3, [r0]
	mov	r0, r2
	mov	r1, r3
	str	r1, [r11, #-20]
	str	r0, [r11, #-24]
	ldr	r0, [r11, #-16]
	ldr	r1, [r11, #-12]
	str	r1, [r11, #-28]
	str	r0, [r11, #-32]
	ldr	r0, [r11, #-24]
	ldr	r1, [r11, #-20]
	str	r1, [r11, #-36]
	str	r0, [r11, #-40]
	ldr	r0, [r11, #-8]
	movw	r2, #43691
	movt	r2, #10922
	smmul	r1, r0, r2
	add	r1, r1, r1, lsr #31
	add	r1, r1, r1, lsl #1
	sub	r1, r0, r1, lsl #1
	ldr	r0, .LCPI0_1
.LPC0_1:
	add	r0, pc, r0
	ldr	r1, [r0, r1, lsl #2]
	str	r1, [r11, #-44]
	ldr	r1, [r11, #-8]
	add	r1, r1, #1
	smmul	r2, r1, r2
	add	r2, r2, r2, lsr #31
	add	r2, r2, r2, lsl #1
	sub	r1, r1, r2, lsl #1
	ldr	r0, [r0, r1, lsl #2]
	str	r0, [r11, #-48]
	ldr	r0, [r11, #-24]
	and	r0, r0, #63
	str	r0, [r11, #-52]
	ldr	r0, [r11, #-16]
	ldr	r1, [r11, #-12]
	orr	r0, r0, r1
	cmp	r0, #0
	beq	.LBB0_4
	b	.LBB0_3
.LBB0_3:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [r11, #-16]
	ldr	r2, [r11, #-12]
	clz	r1, r2
	clz	r0, r0
	add	r0, r0, #32
	cmp	r2, #0
	movne	r0, r1
	str	r0, [r11, #-56]                 @ 4-byte Spill
	b	.LBB0_5
.LBB0_4:                                @   in Loop: Header=BB0_1 Depth=1
	movw	r0, #64
	str	r0, [r11, #-56]                 @ 4-byte Spill
	b	.LBB0_5
.LBB0_5:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [r11, #-56]                 @ 4-byte Reload
	asr	r1, r0, #31
	bl	mix
	ldr	r0, [r11, #-16]
	ldr	r1, [r11, #-12]
	orr	r0, r0, r1
	cmp	r0, #0
	beq	.LBB0_7
	b	.LBB0_6
.LBB0_6:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r2, [r11, #-16]
	ldr	r0, [r11, #-12]
	rbit	r1, r2
	clz	r1, r1
	rbit	r0, r0
	clz	r0, r0
	add	r0, r0, #32
	cmp	r2, #0
	movne	r0, r1
	str	r0, [sp, #60]                   @ 4-byte Spill
	b	.LBB0_8
.LBB0_7:                                @   in Loop: Header=BB0_1 Depth=1
	movw	r0, #64
	str	r0, [sp, #60]                   @ 4-byte Spill
	b	.LBB0_8
.LBB0_8:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #60]                   @ 4-byte Reload
	asr	r1, r0, #31
	bl	mix
	ldr	r0, [r11, #-44]
	cmp	r0, #0
	beq	.LBB0_10
@ %bb.9:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [r11, #-44]
	clz	r0, r0
	str	r0, [sp, #56]                   @ 4-byte Spill
	b	.LBB0_11
.LBB0_10:                               @   in Loop: Header=BB0_1 Depth=1
	movw	r0, #32
	str	r0, [sp, #56]                   @ 4-byte Spill
	b	.LBB0_11
.LBB0_11:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #56]                   @ 4-byte Reload
	asr	r1, r0, #31
	bl	mix
	ldr	r0, [r11, #-44]
	cmp	r0, #0
	beq	.LBB0_13
@ %bb.12:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [r11, #-44]
	rbit	r0, r0
	clz	r0, r0
	str	r0, [sp, #52]                   @ 4-byte Spill
	b	.LBB0_14
.LBB0_13:                               @   in Loop: Header=BB0_1 Depth=1
	movw	r0, #32
	str	r0, [sp, #52]                   @ 4-byte Spill
	b	.LBB0_14
.LBB0_14:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #52]                   @ 4-byte Reload
	asr	r1, r0, #31
	bl	mix
	ldr	r0, [r11, #-16]
	ldr	r1, [r11, #-12]
	ldr	r3, [r11, #-24]
	ldr	r2, [r11, #-20]
	adds	r0, r0, r3
	adc	r1, r1, r2
	bl	mix
	ldr	r0, [r11, #-16]
	ldr	r1, [r11, #-12]
	ldr	r3, [r11, #-24]
	ldr	r2, [r11, #-20]
	subs	r0, r0, r3
	sbc	r1, r1, r2
	bl	mix
	ldr	r3, [r11, #-16]
	ldr	r1, [r11, #-12]
	ldr	r2, [r11, #-24]
	ldr	r12, [r11, #-20]
	umull	r0, lr, r3, r2
	mla	r3, r3, r12, lr
	mla	r1, r1, r2, r3
	bl	mix
	ldr	r0, [r11, #-24]
	ldr	r1, [r11, #-20]
	orr	r0, r0, r1
	cmp	r0, #0
	beq	.LBB0_16
	b	.LBB0_15
.LBB0_15:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [r11, #-16]
	ldr	r1, [r11, #-12]
	ldr	r2, [r11, #-24]
	ldr	r3, [r11, #-20]
	bl	__aeabi_uldivmod
	str	r0, [sp, #44]                   @ 4-byte Spill
	str	r1, [sp, #48]                   @ 4-byte Spill
	b	.LBB0_17
.LBB0_16:                               @   in Loop: Header=BB0_1 Depth=1
	mov	r0, #0
	mov	r1, #1
	str	r1, [sp, #44]                   @ 4-byte Spill
	str	r0, [sp, #48]                   @ 4-byte Spill
	b	.LBB0_17
.LBB0_17:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #44]                   @ 4-byte Reload
	ldr	r1, [sp, #48]                   @ 4-byte Reload
	bl	mix
	ldr	r0, [r11, #-24]
	ldr	r1, [r11, #-20]
	orr	r0, r0, r1
	cmp	r0, #0
	beq	.LBB0_19
	b	.LBB0_18
.LBB0_18:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [r11, #-16]
	ldr	r1, [r11, #-12]
	ldr	r2, [r11, #-24]
	ldr	r3, [r11, #-20]
	bl	__aeabi_uldivmod
	str	r2, [sp, #36]                   @ 4-byte Spill
	str	r3, [sp, #40]                   @ 4-byte Spill
	b	.LBB0_20
.LBB0_19:                               @   in Loop: Header=BB0_1 Depth=1
	mov	r0, #0
	mov	r1, #2
	str	r1, [sp, #36]                   @ 4-byte Spill
	str	r0, [sp, #40]                   @ 4-byte Spill
	b	.LBB0_20
.LBB0_20:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #36]                   @ 4-byte Reload
	ldr	r1, [sp, #40]                   @ 4-byte Reload
	bl	mix
	ldr	r0, [r11, #-40]
	ldr	r1, [r11, #-36]
	orr	r0, r0, r1
	cmp	r0, #0
	beq	.LBB0_24
	b	.LBB0_21
.LBB0_21:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [r11, #-32]
	ldr	r1, [r11, #-28]
	eor	r1, r1, #-2147483648
	orr	r0, r0, r1
	cmp	r0, #0
	bne	.LBB0_23
	b	.LBB0_22
.LBB0_22:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [r11, #-40]
	ldr	r1, [r11, #-36]
	and	r0, r0, r1
	cmn	r0, #1
	beq	.LBB0_24
	b	.LBB0_23
.LBB0_23:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [r11, #-32]
	ldr	r1, [r11, #-28]
	ldr	r2, [r11, #-40]
	ldr	r3, [r11, #-36]
	bl	__aeabi_ldivmod
	str	r0, [sp, #28]                   @ 4-byte Spill
	str	r1, [sp, #32]                   @ 4-byte Spill
	b	.LBB0_25
.LBB0_24:                               @   in Loop: Header=BB0_1 Depth=1
	mov	r0, #0
	mov	r1, #3
	str	r1, [sp, #28]                   @ 4-byte Spill
	str	r0, [sp, #32]                   @ 4-byte Spill
	b	.LBB0_25
.LBB0_25:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	ldr	r1, [sp, #32]                   @ 4-byte Reload
	bl	mix
	ldr	r0, [r11, #-40]
	ldr	r1, [r11, #-36]
	orr	r0, r0, r1
	cmp	r0, #0
	beq	.LBB0_29
	b	.LBB0_26
.LBB0_26:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [r11, #-32]
	ldr	r1, [r11, #-28]
	eor	r1, r1, #-2147483648
	orr	r0, r0, r1
	cmp	r0, #0
	bne	.LBB0_28
	b	.LBB0_27
.LBB0_27:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [r11, #-40]
	ldr	r1, [r11, #-36]
	and	r0, r0, r1
	cmn	r0, #1
	beq	.LBB0_29
	b	.LBB0_28
.LBB0_28:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [r11, #-32]
	ldr	r1, [r11, #-28]
	ldr	r2, [r11, #-40]
	ldr	r3, [r11, #-36]
	bl	__aeabi_ldivmod
	str	r2, [sp, #20]                   @ 4-byte Spill
	str	r3, [sp, #24]                   @ 4-byte Spill
	b	.LBB0_30
.LBB0_29:                               @   in Loop: Header=BB0_1 Depth=1
	mov	r0, #0
	mov	r1, #4
	str	r1, [sp, #20]                   @ 4-byte Spill
	str	r0, [sp, #24]                   @ 4-byte Spill
	b	.LBB0_30
.LBB0_30:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	ldr	r1, [sp, #24]                   @ 4-byte Reload
	bl	mix
	ldr	r0, [r11, #-48]
	cmp	r0, #0
	beq	.LBB0_32
@ %bb.31:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [r11, #-44]
	ldr	r1, [r11, #-48]
	udiv	r0, r0, r1
	str	r0, [sp, #16]                   @ 4-byte Spill
	b	.LBB0_33
.LBB0_32:                               @   in Loop: Header=BB0_1 Depth=1
	movw	r0, #5
	str	r0, [sp, #16]                   @ 4-byte Spill
	b	.LBB0_33
.LBB0_33:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	mov	r1, #0
	bl	mix
	ldr	r0, [r11, #-48]
	cmp	r0, #0
	beq	.LBB0_35
@ %bb.34:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r2, [r11, #-44]
	ldr	r1, [r11, #-48]
	udiv	r0, r2, r1
	mls	r0, r0, r1, r2
	str	r0, [sp, #12]                   @ 4-byte Spill
	b	.LBB0_36
.LBB0_35:                               @   in Loop: Header=BB0_1 Depth=1
	movw	r0, #6
	str	r0, [sp, #12]                   @ 4-byte Spill
	b	.LBB0_36
.LBB0_36:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	mov	r1, #0
	bl	mix
	ldr	r0, [r11, #-48]
	cmp	r0, #0
	beq	.LBB0_40
@ %bb.37:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [r11, #-44]
	cmp	r0, #-2147483648
	bne	.LBB0_39
@ %bb.38:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [r11, #-48]
	cmn	r0, #1
	beq	.LBB0_40
.LBB0_39:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [r11, #-44]
	ldr	r1, [r11, #-48]
	sdiv	r0, r0, r1
	str	r0, [sp, #8]                    @ 4-byte Spill
	b	.LBB0_41
.LBB0_40:                               @   in Loop: Header=BB0_1 Depth=1
	movw	r0, #7
	str	r0, [sp, #8]                    @ 4-byte Spill
	b	.LBB0_41
.LBB0_41:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	mov	r1, #0
	str	r1, [sp, #4]                    @ 4-byte Spill
	bl	mix
	ldr	r0, [r11, #-16]
	ldr	r2, [r11, #-12]
	ldr	r3, [r11, #-52]
	rsb	r1, r3, #32
	lsr	r1, r0, r1
	orr	r1, r1, r2, lsl r3
	sub	r2, r3, #32
	cmp	r2, #0
	lslpl	r1, r0, r2
	lsl	r0, r0, r3
	cmp	r2, #0
	movwpl	r0, #0
	bl	mix
	ldr	r0, [r11, #-16]
	ldr	r1, [r11, #-12]
	ldr	r3, [r11, #-52]
	lsr	r0, r0, r3
	rsb	r2, r3, #32
	orr	r0, r0, r1, lsl r2
	sub	r2, r3, #32
	cmp	r2, #0
	lsrpl	r0, r1, r2
	lsr	r1, r1, r3
	cmp	r2, #0
	movwpl	r1, #0
	bl	mix
	ldr	r0, [r11, #-32]
	ldr	r2, [r11, #-28]
	ldr	r12, [r11, #-52]
	asr	r1, r2, r12
	sub	r3, r12, #32
	cmp	r3, #0
	asrpl	r1, r2, #31
	lsr	r0, r0, r12
	rsb	r12, r12, #32
	orr	r0, r0, r2, lsl r12
	cmp	r3, #0
	asrpl	r0, r2, r3
	bl	mix
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	ldr	r0, [r11, #-44]
	ldr	r2, [r11, #-52]
	and	r2, r2, #31
	lsl	r0, r0, r2
	bl	mix
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	ldr	r0, [r11, #-44]
	ldr	r2, [r11, #-52]
	and	r2, r2, #31
	lsr	r0, r0, r2
	bl	mix
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	ldr	r0, [r11, #-44]
	ldr	r2, [r11, #-52]
	and	r2, r2, #31
	asr	r0, r0, r2
	bl	mix
	ldr	r1, [r11, #-16]
	ldr	r2, [r11, #-12]
	lsl	r0, r2, #19
	orr	r0, r0, r1, lsr #13
	lsl	r1, r1, #19
	orr	r1, r1, r2, lsr #13
	bl	mix
	ldr	r1, [r11, #-16]
	ldr	r0, [r11, #-12]
	rev	r0, r0
	rev	r1, r1
	bl	mix
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	ldr	r0, [r11, #-44]
	rev	r0, r0
	bl	mix
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	ldr	r2, [r11, #-44]
	rbit	r0, r2
	ubfx	r3, r2, #5, #10
	eor	r0, r0, r3
	uxth	r2, r2
	eor	r0, r0, r2
	ldrsb	r2, [r11, #-48]
	eor	r0, r0, r2
	bl	mix
	ldr	r0, [r11, #-44]
	ldr	r1, [r11, #-48]
	umull	r0, r1, r0, r1
	bl	mix
	ldr	r0, [r11, #-44]
	ldr	r1, [r11, #-48]
	smull	r0, r1, r0, r1
	bl	mix
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	ldr	r3, [r11, #-16]
	ldr	r0, [r11, #-12]
	ldr	r12, [r11, #-24]
	ldr	r2, [r11, #-20]
	subs	r3, r3, r12
	sbcs	r0, r0, r2
	mov	r0, r1
	movwlo	r0, #1
	bl	mix
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	ldr	r3, [r11, #-32]
	ldr	r0, [r11, #-28]
	ldr	r12, [r11, #-40]
	ldr	r2, [r11, #-36]
	subs	r3, r3, r12
	sbcs	r0, r0, r2
	mov	r0, r1
	movwlt	r0, #1
	bl	mix
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	ldr	r3, [r11, #-16]
	ldr	r0, [r11, #-12]
	ldr	r12, [r11, #-24]
	ldr	r2, [r11, #-20]
	subs	r3, r3, r12
	sbcs	r0, r0, r2
	mov	r0, r1
	movwhs	r0, #1
	bl	mix
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	ldr	r3, [r11, #-32]
	ldr	r0, [r11, #-28]
	ldr	r12, [r11, #-40]
	ldr	r2, [r11, #-36]
	subs	r3, r3, r12
	sbcs	r0, r0, r2
	mov	r0, r1
	movwge	r0, #1
	bl	mix
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	ldr	r0, [r11, #-44]
	ldr	r2, [r11, #-48]
	cmp	r0, r2
	mov	r0, r1
	movwlo	r0, #1
	bl	mix
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	ldr	r0, [r11, #-44]
	ldr	r2, [r11, #-48]
	cmp	r0, r2
	mov	r0, r1
	movwlt	r0, #1
	bl	mix
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	ldr	r0, [r11, #-16]
	ldr	r2, [r11, #-12]
	ldr	r3, [r11, #-24]
	ldr	r12, [r11, #-20]
	eor	r2, r2, r12
	eor	r0, r0, r3
	orr	r2, r0, r2
	mov	r0, #13
	cmp	r2, #0
	movweq	r0, #11
	bl	mix
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	ldr	r0, [r11, #-16]
	ubfx	r0, r0, #4, #8
	bl	mix
	ldrsb	r0, [r11, #-16]
	asr	r1, r0, #31
	bl	mix
	ldrsh	r0, [r11, #-16]
	asr	r1, r0, #31
	bl	mix
	ldr	r0, [r11, #-16]
	asr	r1, r0, #31
	bl	mix
	ldr	r0, .LCPI0_2
.LPC0_2:
	add	r0, pc, r0
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI0_3
.LPC0_3:
	ldr	r0, [pc, r0]
	bl	print_num
@ %bb.42:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [r11, #-8]
	add	r0, r0, #1
	str	r0, [r11, #-8]
	b	.LBB0_1
.LBB0_43:
	movw	r0, #0
	mov	sp, r11
	pop	{r11, pc}
	.p2align	2
@ %bb.44:
.LCPI0_0:
	.long	values-(.LPC0_0+8)
.LCPI0_1:
	.long	small-(.LPC0_1+8)
.LCPI0_2:
	.long	h-(.LPC0_2+8)
.LCPI0_3:
	.long	h-(.LPC0_3+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function mix
	.type	mix,%function
	.code	32                              @ @mix
mix:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	.setfp	r11, sp
	mov	r11, sp
	.pad	#8
	sub	sp, sp, #8
	str	r0, [sp]
	str	r1, [sp, #4]
	ldr	r1, .LCPI1_0
.LPC1_0:
	add	r1, pc, r1
	ldr	r0, [r1, #4]
	ldr	r2, .LCPI1_1
.LPC1_1:
	ldr	r2, [pc, r2]
	ldr	r3, [sp]
	ldr	r12, [sp, #4]
	eor	r0, r0, r12
	eor	lr, r2, r3
	movw	r3, #435
	umull	r2, r12, lr, r3
	add	r12, r12, lr, lsl #8
	mla	r0, r0, r3, r12
	str	r2, [r1]
	str	r0, [r1, #4]
	mov	sp, r11
	pop	{r11, pc}
	.p2align	2
@ %bb.1:
.LCPI1_0:
	.long	h-(.LPC1_0+8)
.LCPI1_1:
	.long	h-(.LPC1_1+8)
.Lfunc_end1:
	.size	mix, .Lfunc_end1-mix
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function print_num
	.type	print_num,%function
	.code	32                              @ @print_num
print_num:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	.setfp	r11, sp
	mov	r11, sp
	.pad	#40
	sub	sp, sp, #40
	str	r0, [r11, #-8]
	str	r1, [r11, #-4]
	movw	r0, #23
	str	r0, [sp, #4]
	ldr	r1, [sp, #4]
	add	r0, sp, #8
	add	r1, r0, r1
	movw	r0, #10
	strb	r0, [r1]
.LBB2_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r11, #-8]
	ldr	r2, [r11, #-4]
	lsr	r1, r0, #1
	orr	r1, r1, r2, lsl #31
	adds	r1, r1, r2, lsr #1
	adc	r1, r1, #0
	movw	r2, #52429
	movt	r2, #52428
	umull	r3, r12, r1, r2
	bic	r3, r12, #3
	add	r3, r3, r12, lsr #2
	sub	r1, r1, r3
	and	r0, r0, #1
	orr	r0, r0, r1, lsl #1
	orr	r0, r0, #48
	ldr	r1, [sp, #4]
	sub	r3, r1, #1
	str	r3, [sp, #4]
	add	r1, sp, #8
	strb	r0, [r1, r3]
	ldr	r0, [r11, #-8]
	ldr	r12, [r11, #-4]
	lsr	r0, r0, #1
	orr	r0, r0, r12, lsl #31
	adds	r1, r0, r12, lsr #1
	adc	r1, r1, #0
	umull	r3, lr, r1, r2
	bic	r3, lr, #3
	add	r3, r3, lr, lsr #2
	sub	r1, r1, r3
	subs	r0, r0, r1
	umull	r1, lr, r0, r2
	movw	r3, #52428
	movt	r3, #52428
	mla	r3, r0, r3, lr
	mov	r0, #0
	rsc	r0, r0, r12, lsr #1
	mla	r0, r0, r2, r3
	str	r1, [r11, #-8]
	str	r0, [r11, #-4]
@ %bb.2:                                @   in Loop: Header=BB2_1 Depth=1
	ldr	r0, [r11, #-8]
	ldr	r1, [r11, #-4]
	orr	r0, r0, r1
	cmp	r0, #0
	bne	.LBB2_1
	b	.LBB2_3
.LBB2_3:
	add	r0, sp, #8
	ldr	r1, [sp, #4]
	add	r0, r0, r1
	ldr	r2, [sp, #4]
	movw	r1, #24
	sub	r1, r1, r2
	bl	print
	mov	sp, r11
	pop	{r11, pc}
.Lfunc_end2:
	.size	print_num, .Lfunc_end2-print_num
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function print
	.type	print,%function
	.code	32                              @ @print
print:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	.setfp	r11, sp
	mov	r11, sp
	.pad	#8
	sub	sp, sp, #8
	str	r0, [sp, #4]
	str	r1, [sp]
	ldr	r2, [sp, #4]
	ldr	r3, [sp]
	movw	r0, #4
	movw	r1, #1
	bl	sys3
	mov	sp, r11
	pop	{r11, pc}
.Lfunc_end3:
	.size	print, .Lfunc_end3-print
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function sys3
	.type	sys3,%function
	.code	32                              @ @sys3
sys3:
	.fnstart
@ %bb.0:
	.save	{r7, r10, r11, lr}
	push	{r7, r10, r11, lr}
	.setfp	r11, sp, #8
	add	r11, sp, #8
	.pad	#32
	sub	sp, sp, #32
	str	r0, [r11, #-12]
	str	r1, [r11, #-16]
	str	r2, [sp, #20]
	str	r3, [sp, #16]
	ldr	r0, [r11, #-12]
	str	r0, [sp, #12]
	ldr	r0, [r11, #-16]
	str	r0, [sp, #8]
	ldr	r0, [sp, #20]
	str	r0, [sp, #4]
	ldr	r0, [sp, #16]
	str	r0, [sp]
	ldr	r0, [sp, #8]
	ldr	r7, [sp, #12]
	ldr	r1, [sp, #4]
	ldr	r2, [sp]
	@APP
	svc	#0
	@NO_APP
	str	r0, [sp, #8]
	ldr	r0, [sp, #8]
	sub	sp, r11, #8
	pop	{r7, r10, r11, pc}
.Lfunc_end4:
	.size	sys3, .Lfunc_end4-sys3
	.cantunwind
	.fnend
                                        @ -- End function
	.type	values,%object                  @ @values
	.data
	.p2align	3, 0x0
values:
	.long	0                               @ 0x0
	.long	0
	.long	1                               @ 0x1
	.long	0
	.long	7                               @ 0x7
	.long	0
	.long	0                               @ 0x8000000000000000
	.long	2147483648
	.long	1985229328                      @ 0xfedcba9876543210
	.long	4275878552
	.long	3840                            @ 0xf0000000000f00
	.long	15728640
	.long	4294967295                      @ 0xffffffff
	.long	0
	.long	4294967295                      @ 0xffffffffffffffff
	.long	4294967295
	.long	1000000007                      @ 0x3b9aca07
	.long	0
	.size	values, 72

	.type	small,%object                   @ @small
	.p2align	2, 0x0
small:
	.long	0                               @ 0x0
	.long	1                               @ 0x1
	.long	2147483648                      @ 0x80000000
	.long	305419896                       @ 0x12345678
	.long	61680                           @ 0xf0f0
	.long	4294967295                      @ 0xffffffff
	.size	small, 24

	.type	h,%object                       @ @h
	.p2align	3, 0x0
h:
	.long	1939669891                      @ 0x14650fb0739d0383
	.long	342167472
	.size	h, 8

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym mix
	.addrsig_sym print_num
	.addrsig_sym print
	.addrsig_sym sys3
	.addrsig_sym values
	.addrsig_sym small
	.addrsig_sym h
	.eabi_attribute	30, 6	@ Tag_ABI_optimization_goals

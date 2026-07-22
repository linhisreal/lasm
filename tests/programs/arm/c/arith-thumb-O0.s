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
	.code	16                              @ @main
	.thumb_func
main:
	.fnstart
@ %bb.0:
	.save	{r7, lr}
	push	{r7, lr}
	.pad	#120
	sub	sp, #120
	movs	r0, #9
	str	r0, [sp, #116]
	movs	r0, #0
	str	r0, [sp, #112]
	b	.LBB0_1
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #112]
	ldr	r1, [sp, #116]
	cmp	r0, r1
	bge.w	.LBB0_45
	b	.LBB0_2
.LBB0_2:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r1, [sp, #112]
	ldr	r0, .LCPI0_3
.LPC0_0:
	add	r0, pc
	add.w	r1, r0, r1, lsl #3
	ldrd	r1, r2, [r1]
	str	r2, [sp, #108]
	str	r1, [sp, #104]
	ldr	r1, [sp, #112]
	adds	r3, r1, #3
	ldr	r2, [sp, #116]
	sdiv	r1, r3, r2
	mls	r1, r1, r2, r3
	add.w	r0, r0, r1, lsl #3
	ldrd	r0, r1, [r0]
	str	r1, [sp, #100]
	str	r0, [sp, #96]
	ldr	r0, [sp, #104]
	ldr	r1, [sp, #108]
	str	r1, [sp, #92]
	str	r0, [sp, #88]
	ldr	r0, [sp, #96]
	ldr	r1, [sp, #100]
	str	r1, [sp, #84]
	str	r0, [sp, #80]
	ldr	r0, [sp, #112]
	movw	r2, #43691
	movt	r2, #10922
	smmul	r1, r0, r2
	add.w	r1, r1, r1, lsr #31
	add.w	r1, r1, r1, lsl #1
	sub.w	r1, r0, r1, lsl #1
	ldr	r0, .LCPI0_4
.LPC0_1:
	add	r0, pc
	ldr.w	r1, [r0, r1, lsl #2]
	str	r1, [sp, #76]
	ldr	r1, [sp, #112]
	adds	r1, #1
	smmul	r2, r1, r2
	add.w	r2, r2, r2, lsr #31
	add.w	r2, r2, r2, lsl #1
	sub.w	r1, r1, r2, lsl #1
	ldr.w	r0, [r0, r1, lsl #2]
	str	r0, [sp, #72]
	ldr	r0, [sp, #96]
	and	r0, r0, #63
	str	r0, [sp, #68]
	ldr	r0, [sp, #104]
	ldr	r1, [sp, #108]
	orrs	r0, r1
	cbz	r0, .LBB0_4
	b	.LBB0_3
.LBB0_3:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #104]
	ldr	r2, [sp, #108]
	clz	r1, r2
	clz	r0, r0
	adds	r0, #32
	cmp	r2, #0
	it	ne
	movne	r0, r1
	str	r0, [sp, #64]                   @ 4-byte Spill
	b	.LBB0_5
.LBB0_4:                                @   in Loop: Header=BB0_1 Depth=1
	movs	r0, #64
	str	r0, [sp, #64]                   @ 4-byte Spill
	b	.LBB0_5
.LBB0_5:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #64]                   @ 4-byte Reload
	asrs	r1, r0, #31
	bl	mix
	ldr	r0, [sp, #104]
	ldr	r1, [sp, #108]
	orrs	r0, r1
	cbz	r0, .LBB0_7
	b	.LBB0_6
.LBB0_6:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r2, [sp, #104]
	ldr	r0, [sp, #108]
	rbit	r1, r2
	clz	r1, r1
	rbit	r0, r0
	clz	r0, r0
	adds	r0, #32
	cmp	r2, #0
	it	ne
	movne	r0, r1
	str	r0, [sp, #60]                   @ 4-byte Spill
	b	.LBB0_8
.LBB0_7:                                @   in Loop: Header=BB0_1 Depth=1
	movs	r0, #64
	str	r0, [sp, #60]                   @ 4-byte Spill
	b	.LBB0_8
.LBB0_8:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #60]                   @ 4-byte Reload
	asrs	r1, r0, #31
	bl	mix
	ldr	r0, [sp, #76]
	cbz	r0, .LBB0_10
	b	.LBB0_9
.LBB0_9:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #76]
	clz	r0, r0
	str	r0, [sp, #56]                   @ 4-byte Spill
	b	.LBB0_11
.LBB0_10:                               @   in Loop: Header=BB0_1 Depth=1
	movs	r0, #32
	str	r0, [sp, #56]                   @ 4-byte Spill
	b	.LBB0_11
.LBB0_11:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #56]                   @ 4-byte Reload
	asrs	r1, r0, #31
	bl	mix
	ldr	r0, [sp, #76]
	cbz	r0, .LBB0_13
	b	.LBB0_12
.LBB0_12:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #76]
	rbit	r0, r0
	clz	r0, r0
	str	r0, [sp, #52]                   @ 4-byte Spill
	b	.LBB0_14
.LBB0_13:                               @   in Loop: Header=BB0_1 Depth=1
	movs	r0, #32
	str	r0, [sp, #52]                   @ 4-byte Spill
	b	.LBB0_14
.LBB0_14:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #52]                   @ 4-byte Reload
	asrs	r1, r0, #31
	bl	mix
	ldr	r0, [sp, #104]
	ldr	r1, [sp, #108]
	ldr	r3, [sp, #96]
	ldr	r2, [sp, #100]
	adds	r0, r0, r3
	adcs	r1, r2
	bl	mix
	ldr	r0, [sp, #104]
	ldr	r1, [sp, #108]
	ldr	r3, [sp, #96]
	ldr	r2, [sp, #100]
	subs	r0, r0, r3
	sbcs	r1, r2
	bl	mix
	ldr	r3, [sp, #104]
	ldr	r1, [sp, #108]
	ldr	r2, [sp, #96]
	ldr.w	r12, [sp, #100]
	umull	r0, lr, r3, r2
	mla	r3, r3, r12, lr
	mla	r1, r1, r2, r3
	bl	mix
	ldr	r0, [sp, #96]
	ldr	r1, [sp, #100]
	orrs	r0, r1
	cbz	r0, .LBB0_16
	b	.LBB0_15
.LBB0_15:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #104]
	ldr	r1, [sp, #108]
	ldr	r2, [sp, #96]
	ldr	r3, [sp, #100]
	bl	__aeabi_uldivmod
	str	r0, [sp, #44]                   @ 4-byte Spill
	str	r1, [sp, #48]                   @ 4-byte Spill
	b	.LBB0_17
.LBB0_16:                               @   in Loop: Header=BB0_1 Depth=1
	movs	r0, #0
	movs	r1, #1
	str	r1, [sp, #44]                   @ 4-byte Spill
	str	r0, [sp, #48]                   @ 4-byte Spill
	b	.LBB0_17
.LBB0_17:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #44]                   @ 4-byte Reload
	ldr	r1, [sp, #48]                   @ 4-byte Reload
	bl	mix
	ldr	r0, [sp, #96]
	ldr	r1, [sp, #100]
	orrs	r0, r1
	cbz	r0, .LBB0_19
	b	.LBB0_18
.LBB0_18:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #104]
	ldr	r1, [sp, #108]
	ldr	r2, [sp, #96]
	ldr	r3, [sp, #100]
	bl	__aeabi_uldivmod
	str	r2, [sp, #36]                   @ 4-byte Spill
	str	r3, [sp, #40]                   @ 4-byte Spill
	b	.LBB0_20
.LBB0_19:                               @   in Loop: Header=BB0_1 Depth=1
	movs	r0, #0
	movs	r1, #2
	str	r1, [sp, #36]                   @ 4-byte Spill
	str	r0, [sp, #40]                   @ 4-byte Spill
	b	.LBB0_20
.LBB0_20:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #36]                   @ 4-byte Reload
	ldr	r1, [sp, #40]                   @ 4-byte Reload
	bl	mix
	ldr	r0, [sp, #80]
	ldr	r1, [sp, #84]
	orrs	r0, r1
	cbz	r0, .LBB0_24
	b	.LBB0_21
.LBB0_21:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #88]
	ldr	r1, [sp, #92]
	eor	r1, r1, #-2147483648
	orrs	r0, r1
	cbnz	r0, .LBB0_23
	b	.LBB0_22
.LBB0_22:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #80]
	ldr	r1, [sp, #84]
	ands	r0, r1
	adds	r0, #1
	cbz	r0, .LBB0_24
	b	.LBB0_23
.LBB0_23:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #88]
	ldr	r1, [sp, #92]
	ldr	r2, [sp, #80]
	ldr	r3, [sp, #84]
	bl	__aeabi_ldivmod
	str	r0, [sp, #28]                   @ 4-byte Spill
	str	r1, [sp, #32]                   @ 4-byte Spill
	b	.LBB0_25
.LBB0_24:                               @   in Loop: Header=BB0_1 Depth=1
	movs	r0, #0
	movs	r1, #3
	str	r1, [sp, #28]                   @ 4-byte Spill
	str	r0, [sp, #32]                   @ 4-byte Spill
	b	.LBB0_25
.LBB0_25:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	ldr	r1, [sp, #32]                   @ 4-byte Reload
	bl	mix
	ldr	r0, [sp, #80]
	ldr	r1, [sp, #84]
	orrs	r0, r1
	cbz	r0, .LBB0_29
	b	.LBB0_26
.LBB0_26:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #88]
	ldr	r1, [sp, #92]
	eor	r1, r1, #-2147483648
	orrs	r0, r1
	cbnz	r0, .LBB0_28
	b	.LBB0_27
.LBB0_27:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #80]
	ldr	r1, [sp, #84]
	ands	r0, r1
	adds	r0, #1
	cbz	r0, .LBB0_29
	b	.LBB0_28
.LBB0_28:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #88]
	ldr	r1, [sp, #92]
	ldr	r2, [sp, #80]
	ldr	r3, [sp, #84]
	bl	__aeabi_ldivmod
	str	r2, [sp, #20]                   @ 4-byte Spill
	str	r3, [sp, #24]                   @ 4-byte Spill
	b	.LBB0_30
.LBB0_29:                               @   in Loop: Header=BB0_1 Depth=1
	movs	r0, #0
	movs	r1, #4
	str	r1, [sp, #20]                   @ 4-byte Spill
	str	r0, [sp, #24]                   @ 4-byte Spill
	b	.LBB0_30
.LBB0_30:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	ldr	r1, [sp, #24]                   @ 4-byte Reload
	bl	mix
	ldr	r0, [sp, #72]
	cbz	r0, .LBB0_32
	b	.LBB0_31
.LBB0_31:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #76]
	ldr	r1, [sp, #72]
	udiv	r0, r0, r1
	str	r0, [sp, #16]                   @ 4-byte Spill
	b	.LBB0_33
.LBB0_32:                               @   in Loop: Header=BB0_1 Depth=1
	movs	r0, #5
	str	r0, [sp, #16]                   @ 4-byte Spill
	b	.LBB0_33
.LBB0_33:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	movs	r1, #0
	bl	mix
	ldr	r0, [sp, #72]
	cbz	r0, .LBB0_35
	b	.LBB0_34
.LBB0_34:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r2, [sp, #76]
	ldr	r1, [sp, #72]
	udiv	r0, r2, r1
	mls	r0, r0, r1, r2
	str	r0, [sp, #12]                   @ 4-byte Spill
	b	.LBB0_36
.LBB0_35:                               @   in Loop: Header=BB0_1 Depth=1
	movs	r0, #6
	str	r0, [sp, #12]                   @ 4-byte Spill
	b	.LBB0_36
.LBB0_36:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	movs	r1, #0
	bl	mix
	ldr	r0, [sp, #72]
	cbz	r0, .LBB0_42
	b	.LBB0_37
.LBB0_37:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #76]
	cmp.w	r0, #-2147483648
	bne	.LBB0_39
	b	.LBB0_38
.LBB0_38:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #72]
	adds	r0, #1
	cbz	r0, .LBB0_42
	b	.LBB0_39
.LBB0_39:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #76]
	ldr	r1, [sp, #72]
	sdiv	r0, r0, r1
	str	r0, [sp, #8]                    @ 4-byte Spill
	b	.LBB0_43
	.p2align	2
@ %bb.40:
.LCPI0_3:
	.long	values-(.LPC0_0+4)
	.p2align	2
@ %bb.41:
.LCPI0_4:
	.long	small-(.LPC0_1+4)
	.p2align	1
.LBB0_42:                               @   in Loop: Header=BB0_1 Depth=1
	movs	r0, #7
	str	r0, [sp, #8]                    @ 4-byte Spill
	b	.LBB0_43
.LBB0_43:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	movs	r1, #0
	str	r1, [sp, #4]                    @ 4-byte Spill
	bl	mix
	ldr	r0, [sp, #104]
	ldr	r1, [sp, #108]
	ldr	r3, [sp, #68]
	lsl.w	r2, r1, r3
	rsb.w	r1, r3, #32
	lsr.w	r1, r0, r1
	orrs	r1, r2
	sub.w	r2, r3, #32
	lsl.w	r12, r0, r2
	cmp	r2, #0
	it	pl
	movpl	r1, r12
	lsl.w	r0, r0, r3
	cmp	r2, #0
	it	pl
	movpl	r0, #0
	bl	mix
	ldr	r0, [sp, #104]
	ldr	r1, [sp, #108]
	ldr	r3, [sp, #68]
	lsrs	r0, r3
	rsb.w	r2, r3, #32
	lsl.w	r2, r1, r2
	orrs	r0, r2
	sub.w	r2, r3, #32
	lsr.w	r12, r1, r2
	cmp	r2, #0
	it	pl
	movpl	r0, r12
	lsr.w	r1, r1, r3
	cmp	r2, #0
	it	pl
	movpl	r1, #0
	bl	mix
	ldr	r0, [sp, #88]
	ldr	r2, [sp, #92]
	ldr	r1, [sp, #68]
	lsrs	r0, r1
	rsb.w	r3, r1, #32
	lsl.w	r3, r2, r3
	orrs	r0, r3
	sub.w	r3, r1, #32
	asr.w	r12, r2, r3
	cmp	r3, #0
	it	pl
	movpl	r0, r12
	asr.w	r1, r2, r1
	cmp	r3, #0
	it	pl
	asrpl	r1, r2, #31
	bl	mix
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	ldr	r0, [sp, #76]
	ldr	r2, [sp, #68]
	and	r2, r2, #31
	lsls	r0, r2
	bl	mix
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	ldr	r0, [sp, #76]
	ldr	r2, [sp, #68]
	and	r2, r2, #31
	lsrs	r0, r2
	bl	mix
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	ldr	r0, [sp, #76]
	ldr	r2, [sp, #68]
	and	r2, r2, #31
	asrs	r0, r2
	bl	mix
	ldr	r1, [sp, #104]
	ldr	r2, [sp, #108]
	lsls	r0, r2, #19
	orr.w	r0, r0, r1, lsr #13
	lsl.w	r1, r1, #19
	orr.w	r1, r1, r2, lsr #13
	bl	mix
	ldr	r1, [sp, #104]
	ldr	r0, [sp, #108]
	rev	r0, r0
	rev	r1, r1
	bl	mix
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	ldr	r0, [sp, #76]
	rev	r0, r0
	bl	mix
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	ldr	r2, [sp, #76]
	rbit	r0, r2
	ubfx	r3, r2, #5, #10
	eors	r0, r3
	uxth	r2, r2
	eors	r0, r2
	ldrsb.w	r2, [sp, #72]
	eors	r0, r2
	bl	mix
	ldr	r0, [sp, #76]
	ldr	r1, [sp, #72]
	umull	r0, r1, r0, r1
	bl	mix
	ldr	r0, [sp, #76]
	ldr	r1, [sp, #72]
	smull	r0, r1, r0, r1
	bl	mix
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	ldr	r3, [sp, #104]
	ldr	r0, [sp, #108]
	ldr.w	r12, [sp, #96]
	ldr	r2, [sp, #100]
	subs.w	r3, r3, r12
	sbcs	r0, r2
	mov	r0, r1
	it	lo
	movlo	r0, #1
	bl	mix
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	ldr	r3, [sp, #88]
	ldr	r0, [sp, #92]
	ldr.w	r12, [sp, #80]
	ldr	r2, [sp, #84]
	subs.w	r3, r3, r12
	sbcs	r0, r2
	mov	r0, r1
	it	lt
	movlt	r0, #1
	bl	mix
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	ldr	r3, [sp, #104]
	ldr	r0, [sp, #108]
	ldr.w	r12, [sp, #96]
	ldr	r2, [sp, #100]
	subs.w	r3, r3, r12
	sbcs	r0, r2
	mov	r0, r1
	it	hs
	movhs	r0, #1
	bl	mix
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	ldr	r3, [sp, #88]
	ldr	r0, [sp, #92]
	ldr.w	r12, [sp, #80]
	ldr	r2, [sp, #84]
	subs.w	r3, r3, r12
	sbcs	r0, r2
	mov	r0, r1
	it	ge
	movge	r0, #1
	bl	mix
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	ldr	r0, [sp, #76]
	ldr	r2, [sp, #72]
	cmp	r0, r2
	mov	r0, r1
	it	lo
	movlo	r0, #1
	bl	mix
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	ldr	r0, [sp, #76]
	ldr	r2, [sp, #72]
	cmp	r0, r2
	mov	r0, r1
	it	lt
	movlt	r0, #1
	bl	mix
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	ldr	r0, [sp, #104]
	ldr	r2, [sp, #108]
	ldr	r3, [sp, #96]
	ldr.w	r12, [sp, #100]
	eor.w	r2, r2, r12
	eors	r0, r3
	orrs	r2, r0
	movs	r0, #13
	cmp	r2, #0
	it	eq
	moveq	r0, #11
	bl	mix
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	ldr	r0, [sp, #104]
	ubfx	r0, r0, #4, #8
	bl	mix
	ldrsb.w	r0, [sp, #104]
	asrs	r1, r0, #31
	bl	mix
	ldrsh.w	r0, [sp, #104]
	asrs	r1, r0, #31
	bl	mix
	ldr	r0, [sp, #104]
	asrs	r1, r0, #31
	bl	mix
	ldr	r1, .LCPI0_2
.LPC0_2:
	add	r1, pc
	ldr	r0, [r1]
	ldr	r1, [r1, #4]
	bl	print_num
	b	.LBB0_44
.LBB0_44:                               @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #112]
	adds	r0, #1
	str	r0, [sp, #112]
	b	.LBB0_1
.LBB0_45:
	movs	r0, #0
	add	sp, #120
	pop	{r7, pc}
	.p2align	2
@ %bb.46:
.LCPI0_2:
	.long	h-(.LPC0_2+4)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function mix
	.type	mix,%function
	.code	16                              @ @mix
	.thumb_func
mix:
	.fnstart
@ %bb.0:
	.save	{r7, lr}
	push	{r7, lr}
	.pad	#8
	sub	sp, #8
                                        @ kill: def $r2 killed $r1
                                        @ kill: def $r2 killed $r0
	str	r1, [sp, #4]
	str	r0, [sp]
	ldr	r1, .LCPI1_0
.LPC1_0:
	add	r1, pc
	ldr	r2, [r1]
	ldr	r0, [r1, #4]
	ldr	r3, [sp]
	ldr.w	r12, [sp, #4]
	eor.w	r0, r0, r12
	eor.w	lr, r2, r3
	movw	r3, #435
	umull	r2, r12, lr, r3
	add.w	r12, r12, lr, lsl #8
	mla	r0, r0, r3, r12
	str	r2, [r1]
	str	r0, [r1, #4]
	add	sp, #8
	pop	{r7, pc}
	.p2align	2
@ %bb.1:
.LCPI1_0:
	.long	h-(.LPC1_0+4)
.Lfunc_end1:
	.size	mix, .Lfunc_end1-mix
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	1                               @ -- Begin function print_num
	.type	print_num,%function
	.code	16                              @ @print_num
	.thumb_func
print_num:
	.fnstart
@ %bb.0:
	.save	{r7, lr}
	push	{r7, lr}
	.pad	#40
	sub	sp, #40
                                        @ kill: def $r2 killed $r1
                                        @ kill: def $r2 killed $r0
	str	r1, [sp, #36]
	str	r0, [sp, #32]
	movs	r0, #23
	str	r0, [sp, #4]
	ldr	r2, [sp, #4]
	add	r1, sp, #8
	movs	r0, #10
	strb	r0, [r1, r2]
	b	.LBB2_1
.LBB2_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #32]
	ldr	r2, [sp, #36]
	lsrs	r1, r0, #1
	orr.w	r1, r1, r2, lsl #31
	adds.w	r1, r1, r2, lsr #1
	adc	r1, r1, #0
	movw	r2, #52429
	movt	r2, #52428
	umull	r3, r12, r1, r2
	bic	r3, r12, #3
	add.w	r3, r3, r12, lsr #2
	subs	r1, r1, r3
	and	r0, r0, #1
	orr.w	r0, r0, r1, lsl #1
	orr	r0, r0, #48
	ldr	r1, [sp, #4]
	subs	r3, r1, #1
	str	r3, [sp, #4]
	add	r1, sp, #8
	strb	r0, [r1, r3]
	ldr	r1, [sp, #32]
	ldr	r0, [sp, #36]
	lsr.w	r1, r1, #1
	orr.w	r1, r1, r0, lsl #31
	adds.w	r3, r1, r0, lsr #1
	adc	r3, r3, #0
	umull	r12, lr, r3, r2
	bic	r12, lr, #3
	add.w	r12, r12, lr, lsr #2
	sub.w	r3, r3, r12
	subs	r3, r1, r3
	umull	r1, lr, r3, r2
	mov.w	r12, #-858993460
	mla	r3, r3, r12, lr
	lsr.w	r0, r0, #1
	sbc	r0, r0, #0
	mla	r0, r0, r2, r3
	str	r1, [sp, #32]
	str	r0, [sp, #36]
	b	.LBB2_2
.LBB2_2:                                @   in Loop: Header=BB2_1 Depth=1
	ldr	r0, [sp, #32]
	ldr	r1, [sp, #36]
	orrs	r0, r1
	cmp	r0, #0
	bne	.LBB2_1
	b	.LBB2_3
.LBB2_3:
	ldr	r1, [sp, #4]
	add	r0, sp, #8
	add	r0, r1
	rsb.w	r1, r1, #24
	bl	print
	add	sp, #40
	pop	{r7, pc}
.Lfunc_end2:
	.size	print_num, .Lfunc_end2-print_num
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	1                               @ -- Begin function print
	.type	print,%function
	.code	16                              @ @print
	.thumb_func
print:
	.fnstart
@ %bb.0:
	.save	{r7, lr}
	push	{r7, lr}
	.pad	#8
	sub	sp, #8
	str	r0, [sp, #4]
	str	r1, [sp]
	ldr	r2, [sp, #4]
	ldr	r3, [sp]
	movs	r0, #4
	movs	r1, #1
	bl	sys3
	add	sp, #8
	pop	{r7, pc}
.Lfunc_end3:
	.size	print, .Lfunc_end3-print
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	1                               @ -- Begin function sys3
	.type	sys3,%function
	.code	16                              @ @sys3
	.thumb_func
sys3:
	.fnstart
@ %bb.0:
	.save	{r7, lr}
	push	{r7, lr}
	.pad	#32
	sub	sp, #32
	str	r0, [sp, #28]
	str	r1, [sp, #24]
	str	r2, [sp, #20]
	str	r3, [sp, #16]
	ldr	r0, [sp, #28]
	str	r0, [sp, #12]
	ldr	r0, [sp, #24]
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
	add	sp, #32
	pop	{r7, pc}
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

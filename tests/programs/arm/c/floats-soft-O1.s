# exit: 0
	.text
	.syntax unified
	.eabi_attribute	67, "2.09"	@ Tag_conformance
	.cpu	cortex-a15
	.eabi_attribute	6, 10	@ Tag_CPU_arch
	.eabi_attribute	7, 65	@ Tag_CPU_arch_profile
	.eabi_attribute	8, 1	@ Tag_ARM_ISA_use
	.eabi_attribute	9, 2	@ Tag_THUMB_ISA_use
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
	.eabi_attribute	38, 1	@ Tag_ABI_FP_16bit_format
	.eabi_attribute	18, 4	@ Tag_ABI_PCS_wchar_t
	.eabi_attribute	26, 2	@ Tag_ABI_enum_size
	.eabi_attribute	14, 0	@ Tag_ABI_PCS_R9_use
	.file	"floats.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#124
	sub	sp, sp, #124
	ldr	r6, .LCPI0_7
.LPC0_0:
	add	r6, pc, r6
	ldrd	r4, r5, [r6]
	ldrd	r10, r11, [r6, #8]
	ldrd	r0, r1, [r6, #16]
	strd	r0, r1, [sp, #64]               @ 8-byte Spill
	ldrd	r0, r1, [r6, #24]
	mov	r2, r0
	strd	r0, r1, [sp, #16]               @ 8-byte Spill
	mov	r3, r1
	bl	__aeabi_dmul
	mov	r8, r0
	mov	r9, r1
	ldrd	r0, r1, [r6, #32]
	strd	r0, r1, [sp, #40]               @ 8-byte Spill
	ldrd	r0, r1, [r6, #40]
	strd	r0, r1, [sp, #32]               @ 8-byte Spill
	ldr	r0, .LCPI0_8
.LPC0_1:
	ldr	r0, [pc, r0]
	str	r0, [sp, #60]                   @ 4-byte Spill
	ldr	r1, .LCPI0_9
.LPC0_2:
	add	r1, pc, r1
	ldr	r0, [r1, #4]
	str	r0, [sp, #56]                   @ 4-byte Spill
	ldr	r0, [r1, #8]
	str	r0, [sp, #52]                   @ 4-byte Spill
	ldr	r0, [r1, #12]
	str	r0, [sp, #12]                   @ 4-byte Spill
	strd	r8, r9, [sp, #88]
	ldrd	r0, r1, [sp, #88]
	strd	r0, r1, [sp]                    @ 8-byte Spill
	ldrd	r0, r1, [sp, #88]
	strd	r0, r1, [sp, #24]               @ 8-byte Spill
	mov	r0, #10
	strb	r0, [sp, #123]
	mov	r0, r4
	strd	r4, r5, [sp, #72]               @ 8-byte Spill
	mov	r1, r5
	mov	r2, r10
	strd	r10, r11, [sp, #80]             @ 8-byte Spill
	mov	r3, r11
	bl	__aeabi_dadd
	mov	r12, #0
	movw	r11, #52429
	movt	r11, #52428
	add	r10, sp, #100
	movw	lr, #52428
	movt	lr, #52428
	mov	r3, #0
	b	.LBB0_7
	.p2align	2
@ %bb.1:
.LCPI0_7:
	.long	vd-(.LPC0_0+8)
	.p2align	2
@ %bb.2:
.LCPI0_8:
	.long	vf-(.LPC0_1+8)
	.p2align	2
@ %bb.3:
.LCPI0_9:
	.long	vf-(.LPC0_2+8)
	.p2align	2
@ %bb.4:
.LCPI0_10:
	.long	vl-(.LPC0_3+8)
	.p2align	2
@ %bb.5:
.LCPI0_11:
	.long	vu-(.LPC0_4+8)
	.p2align	2
@ %bb.6:
.LCPI0_12:
	.long	vd-(.LPC0_5+8)
	.p2align	2
.LBB0_7:                                @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r1, lsl #31
	adds	r6, r7, r1, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r2, r10, r3
	strb	r4, [r2, #22]
	mla	r2, r7, lr, r5
	rsc	r7, r12, r1, lsr #1
	mla	r2, r7, r11, r2
	add	r3, r3, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r2
	blo	.LBB0_7
@ %bb.8:
	sub	r0, r10, r3
	add	r1, r0, #23
	add	r2, r3, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldrd	r0, r1, [sp, #72]               @ 8-byte Reload
	ldrd	r2, r3, [sp, #64]               @ 8-byte Reload
	bl	__aeabi_dsub
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
.LBB0_9:                                @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r1, lsl #31
	adds	r6, r7, r1, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r3, r10, r2
	strb	r4, [r3, #22]
	mla	r3, r7, lr, r5
	rsc	r7, r12, r1, lsr #1
	mla	r3, r7, r11, r3
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_9
@ %bb.10:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldrd	r0, r1, [sp, #72]               @ 8-byte Reload
	ldrd	r2, r3, [sp, #64]               @ 8-byte Reload
	bl	__aeabi_dmul
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
.LBB0_11:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r1, lsl #31
	adds	r6, r7, r1, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r3, r10, r2
	strb	r4, [r3, #22]
	mla	r3, r7, lr, r5
	rsc	r7, r12, r1, lsr #1
	mla	r3, r7, r11, r3
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_11
@ %bb.12:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldrd	r0, r1, [sp, #64]               @ 8-byte Reload
	ldrd	r2, r3, [sp, #32]               @ 8-byte Reload
	bl	__aeabi_ddiv
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
.LBB0_13:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r1, lsl #31
	adds	r6, r7, r1, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r3, r10, r2
	strb	r4, [r3, #22]
	mla	r3, r7, lr, r5
	rsc	r7, r12, r1, lsr #1
	mla	r3, r7, r11, r3
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_13
@ %bb.14:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldrd	r0, r1, [sp, #72]               @ 8-byte Reload
	ldrd	r2, r3, [sp, #80]               @ 8-byte Reload
	bl	__aeabi_dmul
	ldrd	r2, r3, [sp, #64]               @ 8-byte Reload
	bl	__aeabi_dadd
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
.LBB0_15:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r1, lsl #31
	adds	r6, r7, r1, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r3, r10, r2
	strb	r4, [r3, #22]
	mla	r3, r7, lr, r5
	rsc	r7, r12, r1, lsr #1
	mla	r3, r7, r11, r3
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_15
@ %bb.16:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldrd	r2, r3, [sp, #72]               @ 8-byte Reload
	eor	r1, r3, #-2147483648
	mov	r0, r2
	ldrd	r2, r3, [sp, #80]               @ 8-byte Reload
	bl	__aeabi_dmul
	ldrd	r2, r3, [sp, #64]               @ 8-byte Reload
	bl	__aeabi_dsub
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
.LBB0_17:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r1, lsl #31
	adds	r6, r7, r1, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r3, r10, r2
	strb	r4, [r3, #22]
	mla	r3, r7, lr, r5
	rsc	r7, r12, r1, lsr #1
	mla	r3, r7, r11, r3
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_17
@ %bb.18:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldrd	r0, r1, [sp, #32]               @ 8-byte Reload
	bl	sqrt
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
.LBB0_19:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r1, lsl #31
	adds	r6, r7, r1, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r3, r10, r2
	strb	r4, [r3, #22]
	mla	r3, r7, lr, r5
	rsc	r7, r12, r1, lsr #1
	mla	r3, r7, r11, r3
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_19
@ %bb.20:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldrd	r4, r5, [sp, #80]               @ 8-byte Reload
	bic	r2, r5, #-2147483648
	mov	r12, #0
	mov	r0, #0
	mov	r3, r4
.LBB0_21:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r3, #1
	orr	r7, r7, r2, lsl #31
	adds	r6, r7, r2, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r3, r4, lsl #1
	orr	r4, r4, #48
	sub	r1, r10, r0
	strb	r4, [r1, #22]
	mla	r1, r7, lr, r5
	rsc	r7, r12, r2, lsr #1
	mla	r1, r7, r11, r1
	add	r0, r0, #1
	rsbs	r3, r3, #9
	rscs	r2, r2, #0
	mov	r3, r6
	mov	r2, r1
	blo	.LBB0_21
@ %bb.22:
	sub	r1, r10, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldrd	r4, r5, [sp, #40]               @ 8-byte Reload
	eor	r2, r5, #-2147483648
	mov	r12, #0
	mov	r0, #0
	mov	r3, r4
.LBB0_23:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r3, #1
	orr	r7, r7, r2, lsl #31
	adds	r6, r7, r2, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r3, r4, lsl #1
	orr	r4, r4, #48
	sub	r1, r10, r0
	strb	r4, [r1, #22]
	mla	r1, r7, lr, r5
	rsc	r7, r12, r2, lsr #1
	mla	r1, r7, r11, r1
	add	r0, r0, #1
	rsbs	r3, r3, #9
	rscs	r2, r2, #0
	mov	r3, r6
	mov	r2, r1
	blo	.LBB0_23
@ %bb.24:
	sub	r1, r10, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	mov	r1, #0
	mov	r0, #0
.LBB0_25:                               @ =>This Inner Loop Header: Depth=1
	lsr	r2, r8, #1
	orr	r2, r2, r9, lsl #31
	adds	r3, r2, r9, lsr #1
	adc	r3, r3, #0
	umull	r7, r6, r3, r11
	bic	r7, r6, #3
	add	r7, r7, r6, lsr #2
	sub	r3, r3, r7
	subs	r2, r2, r3
	umull	r3, r7, r2, r11
	add	r6, r3, r3, lsl #2
	sub	r6, r8, r6, lsl #1
	orr	r6, r6, #48
	sub	r5, r10, r0
	strb	r6, [r5, #22]
	mla	r2, r2, lr, r7
	rsc	r7, r1, r9, lsr #1
	mla	r2, r7, r11, r2
	add	r0, r0, #1
	rsbs	r7, r8, #9
	rscs	r7, r9, #0
	mov	r8, r3
	mov	r9, r2
	blo	.LBB0_25
@ %bb.26:
	sub	r1, r10, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldrd	r0, r1, [sp]                    @ 8-byte Reload
	ldrd	r2, r3, [sp, #24]               @ 8-byte Reload
	bl	__aeabi_dsub
	movw	lr, #52428
	movt	lr, #52428
	mov	r2, r0
	mov	r12, #0
	mov	r0, #0
	str	r2, [sp, #32]                   @ 4-byte Spill
	str	r1, [sp, #24]                   @ 4-byte Spill
	mov	r3, r1
.LBB0_27:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r2, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r2, r4, lsl #1
	orr	r4, r4, #48
	sub	r1, r10, r0
	strb	r4, [r1, #22]
	mla	r1, r7, lr, r5
	rsc	r7, r12, r3, lsr #1
	mla	r1, r7, r11, r1
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_27
@ %bb.28:
	sub	r1, r10, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldr	r0, [sp, #60]                   @ 4-byte Reload
	ldr	r8, [sp, #56]                   @ 4-byte Reload
	mov	r1, r8
	bl	__aeabi_fadd
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
	mov	r3, #0
.LBB0_29:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r1, r10, r2
	strb	r4, [r1, #22]
	mla	r1, r7, lr, r5
	rsc	r7, r12, r3, lsr #1
	mla	r1, r7, r11, r1
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r3, #0
	mov	r0, r6
	mov	r3, r1
	blo	.LBB0_29
@ %bb.30:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldr	r0, [sp, #60]                   @ 4-byte Reload
	ldr	r1, [sp, #52]                   @ 4-byte Reload
	bl	__aeabi_fmul
	mov	r1, r8
	bl	__aeabi_fsub
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
	mov	r3, #0
.LBB0_31:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r1, r10, r2
	strb	r4, [r1, #22]
	mla	r1, r7, lr, r5
	rsc	r7, r12, r3, lsr #1
	mla	r1, r7, r11, r1
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r3, #0
	mov	r0, r6
	mov	r3, r1
	blo	.LBB0_31
@ %bb.32:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	movw	r1, #0
	movt	r1, #16448
	ldr	r0, [sp, #52]                   @ 4-byte Reload
	bl	__aeabi_fdiv
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
	mov	r3, #0
.LBB0_33:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r1, r10, r2
	strb	r4, [r1, #22]
	mla	r1, r7, lr, r5
	rsc	r7, r12, r3, lsr #1
	mla	r1, r7, r11, r1
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r3, #0
	mov	r0, r6
	mov	r3, r1
	blo	.LBB0_33
@ %bb.34:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	movw	r1, #0
	movt	r1, #16672
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	bl	__aeabi_fmul
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
	mov	r3, #0
.LBB0_35:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r1, r10, r2
	strb	r4, [r1, #22]
	mla	r1, r7, lr, r5
	rsc	r7, r12, r3, lsr #1
	mla	r1, r7, r11, r1
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r3, #0
	mov	r0, r6
	mov	r3, r1
	blo	.LBB0_35
@ %bb.36:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldr	r0, [sp, #52]                   @ 4-byte Reload
	bl	sqrtf
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
	mov	r3, #0
.LBB0_37:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r1, r10, r2
	strb	r4, [r1, #22]
	mla	r1, r7, lr, r5
	rsc	r7, r12, r3, lsr #1
	mla	r1, r7, r11, r1
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r3, #0
	mov	r0, r6
	mov	r3, r1
	blo	.LBB0_37
@ %bb.38:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldr	r0, [sp, #52]                   @ 4-byte Reload
	bl	__aeabi_f2d
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
.LBB0_39:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r1, lsl #31
	adds	r6, r7, r1, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r3, r10, r2
	strb	r4, [r3, #22]
	mla	r3, r7, lr, r5
	rsc	r7, r12, r1, lsr #1
	mla	r3, r7, r11, r3
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_39
@ %bb.40:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldrd	r0, r1, [sp, #64]               @ 8-byte Reload
	bl	__aeabi_d2f
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
	mov	r3, #0
.LBB0_41:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r1, r10, r2
	strb	r4, [r1, #22]
	mla	r1, r7, lr, r5
	rsc	r7, r12, r3, lsr #1
	mla	r1, r7, r11, r1
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r3, #0
	mov	r0, r6
	mov	r3, r1
	blo	.LBB0_41
@ %bb.42:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldrd	r0, r1, [sp, #16]               @ 8-byte Reload
	bl	__aeabi_d2f
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
	mov	r3, #0
.LBB0_43:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r1, r10, r2
	strb	r4, [r1, #22]
	mla	r1, r7, lr, r5
	rsc	r7, r12, r3, lsr #1
	mla	r1, r7, r11, r1
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r3, #0
	mov	r0, r6
	mov	r3, r1
	blo	.LBB0_43
@ %bb.44:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	r9, .LCPI0_10
.LPC0_3:
	add	r9, pc, r9
	ldrd	r0, r1, [r9]
	mov	r2, #10
	strb	r2, [sp, #123]
	bl	__aeabi_l2d
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
.LBB0_45:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r1, lsl #31
	adds	r5, r7, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r6, r5, r11
	bic	r4, r6, #3
	add	r6, r4, r6, lsr #2
	sub	r6, r5, r6
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r3, r10, r2
	strb	r4, [r3, #22]
	mla	r3, r7, lr, r5
	rsc	r7, r12, r1, lsr #1
	mla	r3, r7, r11, r3
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_45
@ %bb.46:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldrd	r0, r1, [r9, #8]
	mov	r2, #10
	strb	r2, [sp, #123]
	bl	__aeabi_l2d
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
.LBB0_47:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r1, lsl #31
	adds	r6, r7, r1, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r3, r10, r2
	strb	r4, [r3, #22]
	mla	r3, r7, lr, r5
	rsc	r7, r12, r1, lsr #1
	mla	r3, r7, r11, r3
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_47
@ %bb.48:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldrd	r0, r1, [r9, #8]
	mov	r2, #10
	strb	r2, [sp, #123]
	bl	__aeabi_l2f
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
	mov	r3, #0
.LBB0_49:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r1, r10, r2
	strb	r4, [r1, #22]
	mla	r1, r7, lr, r5
	rsc	r7, r12, r3, lsr #1
	mla	r1, r7, r11, r1
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r3, #0
	mov	r0, r6
	mov	r3, r1
	blo	.LBB0_49
@ %bb.50:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	r8, .LCPI0_11
.LPC0_4:
	add	r8, pc, r8
	ldrd	r0, r1, [r8]
	mov	r2, #10
	strb	r2, [sp, #123]
	bl	__aeabi_ul2d
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
.LBB0_51:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r1, lsl #31
	adds	r6, r7, r1, lsr #1
	adc	r6, r6, #0
	umull	r4, r5, r6, r11
	bic	r4, r5, #3
	add	r5, r4, r5, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r3, r10, r2
	strb	r4, [r3, #22]
	mla	r3, r7, lr, r5
	rsc	r7, r12, r1, lsr #1
	mla	r3, r7, r11, r3
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_51
@ %bb.52:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldrd	r0, r1, [r8, #8]
	mov	r2, #10
	strb	r2, [sp, #123]
	bl	__aeabi_ul2d
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
.LBB0_53:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r1, lsl #31
	adds	r6, r7, r1, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r3, r10, r2
	strb	r4, [r3, #22]
	mla	r3, r7, lr, r5
	rsc	r7, r12, r1, lsr #1
	mla	r3, r7, r11, r3
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_53
@ %bb.54:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldrd	r0, r1, [r8, #8]
	mov	r2, #10
	strb	r2, [sp, #123]
	bl	__aeabi_ul2f
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
	mov	r3, #0
.LBB0_55:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r1, r10, r2
	strb	r4, [r1, #22]
	mla	r1, r7, lr, r5
	rsc	r7, r12, r3, lsr #1
	mla	r1, r7, r11, r1
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r3, #0
	mov	r0, r6
	mov	r3, r1
	blo	.LBB0_55
@ %bb.56:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldrd	r0, r1, [r9, #16]
	mov	r2, #10
	strb	r2, [sp, #123]
                                        @ kill: def $r0 killed $r0 killed $r0_r1
	bl	__aeabi_ui2d
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
	ldr	r8, .LCPI0_12
.LPC0_5:
	add	r8, pc, r8
.LBB0_57:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r1, lsl #31
	adds	r6, r7, r1, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r3, r10, r2
	strb	r4, [r3, #22]
	mla	r3, r7, lr, r5
	rsc	r7, r12, r1, lsr #1
	mla	r3, r7, r11, r3
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_57
@ %bb.58:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldrd	r0, r1, [r9]
	mov	r2, #10
	strb	r2, [sp, #123]
                                        @ kill: def $r0 killed $r0 killed $r0_r1
	bl	__aeabi_i2f
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
	mov	r3, #0
.LBB0_59:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r1, r10, r2
	strb	r4, [r1, #22]
	mla	r1, r7, lr, r5
	rsc	r7, r12, r3, lsr #1
	mla	r1, r7, r11, r1
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r3, #0
	mov	r0, r6
	mov	r3, r1
	blo	.LBB0_59
@ %bb.60:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldrd	r0, r1, [sp, #80]               @ 8-byte Reload
	bl	__aeabi_d2lz
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
	ldr	r9, [sp, #56]                   @ 4-byte Reload
.LBB0_61:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r1, lsl #31
	adds	r6, r7, r1, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r3, r10, r2
	strb	r4, [r3, #22]
	mla	r3, r7, lr, r5
	rsc	r7, r12, r1, lsr #1
	mla	r3, r7, r11, r3
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_61
@ %bb.62:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldrd	r0, r1, [r8, #56]
	mov	r2, #10
	strb	r2, [sp, #123]
	bl	__aeabi_d2iz
	movw	lr, #52428
	movt	lr, #52428
	asr	r3, r0, #31
	mov	r12, #0
	mov	r2, #0
.LBB0_63:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r1, r10, r2
	strb	r4, [r1, #22]
	mla	r1, r7, lr, r5
	rsc	r7, r12, r3, lsr #1
	mla	r1, r7, r11, r1
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r3, #0
	mov	r0, r6
	mov	r3, r1
	blo	.LBB0_63
@ %bb.64:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldrd	r0, r1, [r8, #64]
	mov	r2, #10
	strb	r2, [sp, #123]
	bl	__aeabi_d2lz
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
.LBB0_65:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r1, lsl #31
	adds	r6, r7, r1, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r3, r10, r2
	strb	r4, [r3, #22]
	mla	r3, r7, lr, r5
	rsc	r7, r12, r1, lsr #1
	mla	r3, r7, r11, r3
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_65
@ %bb.66:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldrd	r0, r1, [r8, #72]
	mov	r2, #10
	strb	r2, [sp, #123]
	bl	__aeabi_d2lz
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
.LBB0_67:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r1, lsl #31
	adds	r6, r7, r1, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r3, r10, r2
	strb	r4, [r3, #22]
	mla	r3, r7, lr, r5
	rsc	r7, r12, r1, lsr #1
	mla	r3, r7, r11, r3
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_67
@ %bb.68:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldrd	r0, r1, [r8, #64]
	mov	r2, #10
	strb	r2, [sp, #123]
	bl	__aeabi_d2ulz
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
.LBB0_69:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r1, lsl #31
	adds	r6, r7, r1, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r3, r10, r2
	strb	r4, [r3, #22]
	mla	r3, r7, lr, r5
	rsc	r7, r12, r1, lsr #1
	mla	r3, r7, r11, r3
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_69
@ %bb.70:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldrd	r0, r1, [r8, #80]
	mov	r2, #10
	strb	r2, [sp, #123]
	bl	__aeabi_d2uiz
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
	mov	r3, #0
.LBB0_71:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r1, r10, r2
	strb	r4, [r1, #22]
	mla	r1, r7, lr, r5
	rsc	r7, r12, r3, lsr #1
	mla	r1, r7, r11, r1
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r3, #0
	mov	r0, r6
	mov	r3, r1
	blo	.LBB0_71
@ %bb.72:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	mov	r0, r9
	bl	__aeabi_f2iz
	movw	lr, #52428
	movt	lr, #52428
	asr	r3, r0, #31
	mov	r12, #0
	mov	r2, #0
.LBB0_73:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r1, r10, r2
	strb	r4, [r1, #22]
	mla	r1, r7, lr, r5
	rsc	r7, r12, r3, lsr #1
	mla	r1, r7, r11, r1
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r3, #0
	mov	r0, r6
	mov	r3, r1
	blo	.LBB0_73
@ %bb.74:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	r0, .LCPI0_6
.LPC0_6:
	add	r0, pc, r0
	ldr	r0, [r0, #28]
	mov	r1, #10
	strb	r1, [sp, #123]
	bl	__aeabi_f2lz
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
.LBB0_75:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r1, lsl #31
	adds	r6, r7, r1, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r3, r10, r2
	strb	r4, [r3, #22]
	mla	r3, r7, lr, r5
	rsc	r7, r12, r1, lsr #1
	mla	r3, r7, r11, r3
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_75
@ %bb.76:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldrd	r0, r1, [r8, #48]
	mov	r2, #10
	strb	r2, [sp, #123]
	bl	llround
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
.LBB0_77:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r1, lsl #31
	adds	r6, r7, r1, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r3, r10, r2
	strb	r4, [r3, #22]
	mla	r3, r7, lr, r5
	rsc	r7, r12, r1, lsr #1
	mla	r3, r7, r11, r3
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_77
@ %bb.78:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldrd	r0, r1, [r8, #56]
	mov	r2, #10
	strb	r2, [sp, #123]
	bl	llround
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
.LBB0_79:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r1, lsl #31
	adds	r6, r7, r1, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r3, r10, r2
	strb	r4, [r3, #22]
	mla	r3, r7, lr, r5
	rsc	r7, r12, r1, lsr #1
	mla	r3, r7, r11, r3
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_79
@ %bb.80:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldrd	r0, r1, [sp, #80]               @ 8-byte Reload
	bl	floor
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
.LBB0_81:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r1, lsl #31
	adds	r6, r7, r1, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r3, r10, r2
	strb	r4, [r3, #22]
	mla	r3, r7, lr, r5
	rsc	r7, r12, r1, lsr #1
	mla	r3, r7, r11, r3
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_81
@ %bb.82:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldrd	r0, r1, [sp, #80]               @ 8-byte Reload
	bl	ceil
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
.LBB0_83:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r1, lsl #31
	adds	r6, r7, r1, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r3, r10, r2
	strb	r4, [r3, #22]
	mla	r3, r7, lr, r5
	rsc	r7, r12, r1, lsr #1
	mla	r3, r7, r11, r3
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_83
@ %bb.84:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldrd	r0, r1, [sp, #80]               @ 8-byte Reload
	bl	trunc
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
.LBB0_85:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r1, lsl #31
	adds	r6, r7, r1, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r3, r10, r2
	strb	r4, [r3, #22]
	mla	r3, r7, lr, r5
	rsc	r7, r12, r1, lsr #1
	mla	r3, r7, r11, r3
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_85
@ %bb.86:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldrd	r0, r1, [r8, #48]
	mov	r2, #10
	strb	r2, [sp, #123]
	bl	round
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
.LBB0_87:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r1, lsl #31
	adds	r6, r7, r1, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r3, r10, r2
	strb	r4, [r3, #22]
	mla	r3, r7, lr, r5
	rsc	r7, r12, r1, lsr #1
	mla	r3, r7, r11, r3
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_87
@ %bb.88:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldrd	r0, r1, [r8, #48]
	mov	r2, #10
	strb	r2, [sp, #123]
	bl	rint
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
.LBB0_89:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r1, lsl #31
	adds	r6, r7, r1, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r3, r10, r2
	strb	r4, [r3, #22]
	mla	r3, r7, lr, r5
	rsc	r7, r12, r1, lsr #1
	mla	r3, r7, r11, r3
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_89
@ %bb.90:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	mov	r0, r9
	bl	floorf
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
	mov	r3, #0
.LBB0_91:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r1, r10, r2
	strb	r4, [r1, #22]
	mla	r1, r7, lr, r5
	rsc	r7, r12, r3, lsr #1
	mla	r1, r7, r11, r1
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r3, #0
	mov	r0, r6
	mov	r3, r1
	blo	.LBB0_91
@ %bb.92:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldrd	r0, r1, [sp, #72]               @ 8-byte Reload
	ldrd	r2, r3, [sp, #80]               @ 8-byte Reload
	bl	fmin
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
.LBB0_93:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r1, lsl #31
	adds	r6, r7, r1, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r3, r10, r2
	strb	r4, [r3, #22]
	mla	r3, r7, lr, r5
	rsc	r7, r12, r1, lsr #1
	mla	r3, r7, r11, r3
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_93
@ %bb.94:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	ldr	r1, [sp, #24]                   @ 4-byte Reload
	ldrd	r2, r3, [sp, #80]               @ 8-byte Reload
	bl	fmax
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
.LBB0_95:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r1, lsl #31
	adds	r6, r7, r1, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r3, r10, r2
	strb	r4, [r3, #22]
	mla	r3, r7, lr, r5
	rsc	r7, r12, r1, lsr #1
	mla	r3, r7, r11, r3
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_95
@ %bb.96:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldr	r0, [sp, #60]                   @ 4-byte Reload
	mov	r1, r9
	bl	fminf
	movw	lr, #52428
	movt	lr, #52428
	mov	r12, #0
	mov	r2, #0
	mov	r3, #0
.LBB0_97:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r11
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r11
	add	r4, r6, r6, lsl #2
	sub	r4, r0, r4, lsl #1
	orr	r4, r4, #48
	sub	r1, r10, r2
	strb	r4, [r1, #22]
	mla	r1, r7, lr, r5
	rsc	r7, r12, r3, lsr #1
	mla	r1, r7, r11, r1
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r3, #0
	mov	r0, r6
	mov	r3, r1
	blo	.LBB0_97
@ %bb.98:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldrd	r4, r5, [sp, #72]               @ 8-byte Reload
	mov	r0, r4
	mov	r1, r5
	ldrd	r8, r9, [sp, #80]               @ 8-byte Reload
	mov	r2, r8
	mov	r3, r9
	bl	__aeabi_dcmplt
	mov	r7, r0
	cmp	r0, #0
	movwne	r7, #1
	mov	r0, r4
	mov	r1, r5
	mov	r2, r4
	mov	r3, r5
	bl	__aeabi_dcmpun
	cmp	r0, #0
	orreq	r7, r7, #20
	mov	r0, r4
	mov	r1, r5
	mov	r2, r8
	mov	r3, r9
	bl	__aeabi_dcmpgt
	cmp	r0, #0
	orrne	r7, r7, #2
	mov	r0, r4
	mov	r1, r5
	mov	r2, r8
	mov	r3, r9
	bl	__aeabi_dcmpge
	cmp	r0, #0
	orrne	r7, r7, #8
	mov	r0, r4
	mov	r1, r5
	mov	r2, r8
	mov	r3, r9
	bl	__aeabi_dcmpeq
	cmp	r0, #0
	orreq	r7, r7, #32
	mov	r9, #0
	ldrd	r0, r1, [sp, #40]               @ 8-byte Reload
	mov	r2, #0
	mov	r3, #0
	bl	__aeabi_dcmpeq
	cmp	r0, #0
	orrne	r7, r7, #8192
	ldr	r8, [sp, #60]                   @ 4-byte Reload
	mov	r0, r8
	ldr	r6, [sp, #56]                   @ 4-byte Reload
	mov	r1, r6
	bl	__aeabi_fcmplt
	cmp	r0, #0
	orrne	r7, r7, #2048
	mov	r0, r6
	mov	r1, r8
	bl	__aeabi_fcmple
	cmp	r0, #0
	orrne	r7, r7, #4096
	ldr	r6, [sp, #32]                   @ 4-byte Reload
	mov	r0, r6
	ldr	r8, [sp, #24]                   @ 4-byte Reload
	mov	r1, r8
	mov	r2, r4
	mov	r3, r5
	bl	__aeabi_dcmplt
	cmp	r0, #0
	orrne	r7, r7, #64
	mov	r0, r6
	mov	r1, r8
	mov	r2, r4
	mov	r3, r5
	bl	__aeabi_dcmpgt
	cmp	r0, #0
	orrne	r7, r7, #128
	mov	r0, r6
	mov	r1, r8
	mov	r2, r6
	mov	r3, r8
	bl	__aeabi_dcmpun
	cmp	r0, #0
	orreq	r7, r7, #256
	mov	r0, r6
	mov	r1, r8
	mov	r2, r6
	mov	r3, r8
	bl	__aeabi_dcmpun
	cmp	r0, #0
	orrne	r7, r7, #512
	mov	r0, r6
	mov	r1, r8
	mov	r2, r4
	mov	r3, r5
	bl	__aeabi_dcmpge
	cmp	r0, #0
	orreq	r7, r7, #1024
	ldr	r0, [sp, #60]                   @ 4-byte Reload
	ldr	r1, [sp, #56]                   @ 4-byte Reload
	bl	__aeabi_fcmplt
	movw	r12, #52428
	movt	r12, #52428
	cmp	r0, #0
	movwne	r0, #1
	str	r0, [sp, #80]                   @ 4-byte Spill
	mov	r0, #0
	mov	r1, #0
.LBB0_99:                               @ =>This Inner Loop Header: Depth=1
	lsr	r2, r7, #1
	orr	r2, r2, r1, lsl #31
	adds	r3, r2, r1, lsr #1
	adc	r3, r3, #0
	umull	r6, r5, r3, r11
	bic	r6, r5, #3
	add	r6, r6, r5, lsr #2
	sub	r3, r3, r6
	subs	r2, r2, r3
	umull	r3, r6, r2, r11
	add	r5, r3, r3, lsl #2
	sub	r5, r7, r5, lsl #1
	orr	r5, r5, #48
	sub	r4, r10, r0
	strb	r5, [r4, #22]
	mla	r2, r2, r12, r6
	rsc	r6, r9, r1, lsr #1
	mla	r2, r6, r11, r2
	add	r0, r0, #1
	rsbs	r7, r7, #9
	rscs	r1, r1, #0
	mov	r7, r3
	mov	r1, r2
	blo	.LBB0_99
@ %bb.100:
	sub	r1, r10, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r5, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r8, #0
	movw	r9, #0
	movt	r9, #16368
	mov	r7, #0
	mov	r4, #0
	ldr	r6, [sp, #52]                   @ 4-byte Reload
.LBB0_101:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	bl	__aeabi_i2d
	mov	r2, r0
	mov	r3, r1
	mov	r0, #0
	mov	r1, r9
	bl	__aeabi_ddiv
	mov	r2, r0
	mov	r3, r1
	mov	r0, r7
	mov	r1, r4
	bl	__aeabi_dadd
	mov	r7, r0
	mov	r4, r1
	mov	r0, r5
	bl	__aeabi_i2f
	mov	r1, r0
	mov	r0, r6
	bl	__aeabi_fmul
	mov	r1, r8
	bl	__aeabi_fadd
	mov	r8, r0
	add	r5, r5, #1
	cmp	r5, #101
	bne	.LBB0_101
@ %bb.102:
	mov	r0, #10
	strb	r0, [sp, #123]
	mov	r12, #0
	mov	r0, #0
	movw	lr, #52428
	movt	lr, #52428
.LBB0_103:                              @ =>This Inner Loop Header: Depth=1
	lsr	r2, r7, #1
	orr	r2, r2, r4, lsl #31
	adds	r3, r2, r4, lsr #1
	adc	r3, r3, #0
	umull	r5, r1, r3, r11
	bic	r5, r1, #3
	add	r1, r5, r1, lsr #2
	sub	r1, r3, r1
	subs	r1, r2, r1
	umull	r2, r3, r1, r11
	add	r5, r2, r2, lsl #2
	sub	r5, r7, r5, lsl #1
	orr	r5, r5, #48
	sub	r6, r10, r0
	strb	r5, [r6, #22]
	mla	r1, r1, lr, r3
	rsc	r3, r12, r4, lsr #1
	mla	r1, r3, r11, r1
	add	r0, r0, #1
	rsbs	r3, r7, #9
	rscs	r3, r4, #0
	mov	r7, r2
	mov	r4, r1
	blo	.LBB0_103
@ %bb.104:
	sub	r1, r10, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	mov	r1, #0
	mov	r0, #0
	mov	r2, #0
.LBB0_105:                              @ =>This Inner Loop Header: Depth=1
	lsr	r3, r8, #1
	orr	r3, r3, r2, lsl #31
	adds	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r6, r5, r7, r11
	bic	r6, r5, #3
	add	r6, r6, r5, lsr #2
	sub	r7, r7, r6
	subs	r3, r3, r7
	umull	r7, r6, r3, r11
	add	r5, r7, r7, lsl #2
	sub	r5, r8, r5, lsl #1
	orr	r5, r5, #48
	sub	r4, r10, r0
	strb	r5, [r4, #22]
	mla	r3, r3, lr, r6
	rsc	r6, r1, r2, lsr #1
	mla	r3, r6, r11, r3
	add	r0, r0, #1
	rsbs	r6, r8, #9
	rscs	r2, r2, #0
	mov	r8, r7
	mov	r2, r3
	blo	.LBB0_105
@ %bb.106:
	sub	r1, r10, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldrd	r8, r9, [sp, #72]               @ 8-byte Reload
	mov	r0, r8
	mov	r1, r9
	ldrd	r4, r5, [sp, #64]               @ 8-byte Reload
	mov	r2, r4
	mov	r3, r5
	bl	__aeabi_dcmpgt
	cmp	r0, #0
	moveq	r9, r5
	movne	r4, r8
	mov	r12, #0
	mov	r0, #0
	mov	lr, r10
.LBB0_107:                              @ =>This Inner Loop Header: Depth=1
	lsr	r2, r4, #1
	orr	r2, r2, r9, lsl #31
	adds	r3, r2, r9, lsr #1
	adc	r3, r3, #0
	umull	r7, r6, r3, r11
	bic	r7, r6, #3
	add	r7, r7, r6, lsr #2
	sub	r3, r3, r7
	subs	r2, r2, r3
	umull	r3, r7, r2, r11
	add	r6, r3, r3, lsl #2
	sub	r6, r4, r6, lsl #1
	orr	r6, r6, #48
	mov	r1, r11
	mov	r10, r4
	mov	r11, r5
	sub	r5, lr, r0
	strb	r6, [r5, #22]
	movw	r4, #52428
	movt	r4, #52428
	mla	r2, r2, r4, r7
	rsc	r7, r12, r9, lsr #1
	mla	r2, r7, r1, r2
	add	r0, r0, #1
	rsbs	r7, r10, #9
	mov	r11, r1
	rscs	r7, r9, #0
	mov	r4, r3
	mov	r9, r2
	blo	.LBB0_107
@ %bb.108:
	sub	r1, lr, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #123]
	ldr	r0, [sp, #80]                   @ 4-byte Reload
	cmp	r0, #0
	ldr	r1, [sp, #56]                   @ 4-byte Reload
	ldr	r0, [sp, #60]                   @ 4-byte Reload
	movne	r1, r0
	mov	r12, #0
	mov	r0, #0
	mov	r2, #0
	movw	r8, #52428
	movt	r8, #52428
.LBB0_109:                              @ =>This Inner Loop Header: Depth=1
	lsr	r3, r1, #1
	orr	r3, r3, r2, lsl #31
	adds	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r6, r5, r7, r11
	bic	r6, r5, #3
	add	r6, r6, r5, lsr #2
	sub	r7, r7, r6
	subs	r3, r3, r7
	umull	r7, r6, r3, r11
	add	r5, r7, r7, lsl #2
	sub	r5, r1, r5, lsl #1
	orr	r5, r5, #48
	sub	r4, lr, r0
	strb	r5, [r4, #22]
	mla	r3, r3, r8, r6
	rsc	r6, r12, r2, lsr #1
	mla	r3, r6, r11, r3
	add	r0, r0, #1
	rsbs	r6, r1, #9
	rscs	r2, r2, #0
	mov	r1, r7
	mov	r2, r3
	blo	.LBB0_109
@ %bb.110:
	sub	r1, lr, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #0
	add	sp, sp, #124
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.111:
.LCPI0_6:
	.long	vf-(.LPC0_6+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	vd,%object                      @ @vd
	.data
	.p2align	3, 0x0
vd:
	.long	0                               @ double 1.5
	.long	1073217536
	.long	0                               @ double -2.25
	.long	3221356544
	.long	2576980378                      @ double 0.10000000000000001
	.long	1069128089
	.long	2281731484                      @ double 1.0000000000000001E+300
	.long	2117592124
	.long	0                               @ double -0
	.long	2147483648
	.long	0                               @ double 3
	.long	1074266112
	.long	0                               @ double 2.5
	.long	1074003968
	.long	0                               @ double -2.5
	.long	3221487616
	.long	1620131072                      @ double 1.0E+19
	.long	1138841828
	.long	1620131072                      @ double -1.0E+19
	.long	3286325476
	.long	0                               @ double 4.0E+9
	.long	1106103653
	.size	vd, 88

	.type	vf,%object                      @ @vf
	.p2align	2, 0x0
vf:
	.long	0x3fc00000                      @ float 1.5
	.long	0xc0100000                      @ float -2.25
	.long	0x3dcccccd                      @ float 0.100000001
	.long	0x7f61b1e6                      @ float 3.00000001E+38
	.long	0x80000000                      @ float -0
	.long	0x40400000                      @ float 3
	.long	0x40200000                      @ float 2.5
	.long	0xc0f80000                      @ float -7.75
	.size	vf, 32

	.type	vl,%object                      @ @vl
	.p2align	3, 0x0
vl:
	.long	4294967291                      @ 0xfffffffffffffffb
	.long	4294967295
	.long	1                               @ 0x20000000000001
	.long	2097152
	.long	4294967295                      @ 0xffffffffffffffff
	.long	4294967295
	.size	vl, 24

	.type	vu,%object                      @ @vu
	.p2align	3, 0x0
vu:
	.long	4294967295                      @ 0xffffffffffffffff
	.long	4294967295
	.long	1                               @ 0x8000000000000001
	.long	2147483648
	.size	vu, 16

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym vd
	.addrsig_sym vf
	.addrsig_sym vl
	.addrsig_sym vu
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

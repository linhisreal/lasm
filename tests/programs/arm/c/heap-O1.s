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
	.file	"heap.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#84
	sub	sp, sp, #84
	mvn	r1, #0
	mov	r0, #34
	strd	r0, r1, [sp]
	mov	r4, #0
	mov	r0, #192
	mov	r1, #0
	mov	r2, #12288
	mov	r3, #3
	bl	sys6
	mov	r10, r0
	mov	r0, #10
	strb	r0, [sp, #47]
	mov	r0, r10
	bfc	r0, #12, #20
	movw	r12, #52429
	movt	r12, #52428
	movw	r11, #52428
	movt	r11, #52428
	add	r9, sp, #24
	mov	r2, #0
	mov	r1, #0
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	lsr	r3, r0, #1
	orr	r3, r3, r1, lsl #31
	adds	r7, r3, r1, lsr #1
	adc	r7, r7, #0
	umull	r6, r5, r7, r12
	bic	r6, r5, #3
	add	r6, r6, r5, lsr #2
	sub	r7, r7, r6
	subs	r3, r3, r7
	umull	r7, r6, r3, r12
	rsc	r5, r4, r1, lsr #1
	mla	r3, r3, r11, r6
	add	r6, r7, r7, lsl #2
	sub	r6, r0, r6, lsl #1
	mla	r3, r5, r12, r3
	orr	r6, r6, #48
	sub	r5, r9, r2
	strb	r6, [r5, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r7
	mov	r1, r3
	blo	.LBB0_1
@ %bb.2:
	sub	r0, r9, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r1, #0
	movw	r3, #53248
	movt	r3, #65535
	mov	r0, #0
.LBB0_3:                                @ =>This Inner Loop Header: Depth=1
	rsb	r0, r0, r0, lsl #5
	ldrb	r2, [r10, -r1]
	add	r0, r0, r2
	sub	r1, r1, #1
	cmp	r1, r3
	bne	.LBB0_3
@ %bb.4:
	mov	r1, #10
	strb	r1, [sp, #47]
	mov	r1, #0
	mov	r2, #0
	mov	r3, #0
.LBB0_5:                                @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r12
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r12
	rsc	r4, r1, r3, lsr #1
	mla	r7, r7, r11, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	mla	r7, r4, r12, r7
	orr	r5, r5, #48
	sub	r4, r9, r2
	strb	r5, [r4, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r3, #0
	mov	r0, r6
	mov	r3, r7
	blo	.LBB0_5
@ %bb.6:
	sub	r0, r9, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #0
.LBB0_7:                                @ =>This Inner Loop Header: Depth=1
	rsb	r1, r0, r0, lsl #3
	add	r1, r1, #1
	strb	r1, [r10, r0]
	add	r0, r0, #1
	cmp	r0, #12288
	bne	.LBB0_7
@ %bb.8:
	add	r8, r10, #4096
	mov	r3, #0
	mov	r7, #91
	mov	r1, #1
	mov	r2, #0
	mov	r0, r8
	@APP
	svc	#0
	@NO_APP
	mov	r1, #10
	strb	r1, [sp, #47]
	asr	r1, r0, #31
.LBB0_9:                                @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r1, lsl #31
	adds	r6, r7, r1, lsr #1
	adc	r6, r6, #0
	umull	r4, r5, r6, r12
	bic	r4, r5, #3
	add	r5, r4, r5, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r12
	rsc	r4, r3, r1, lsr #1
	mla	r7, r7, r11, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	mla	r7, r4, r12, r7
	orr	r5, r5, #48
	sub	r4, r9, r2
	strb	r5, [r4, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r7
	blo	.LBB0_9
@ %bb.10:
	sub	r0, r9, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mvn	r1, #0
	mov	r0, #50
	strd	r0, r1, [sp]
	mov	r0, #192
	mov	r1, r8
	mov	r2, #4096
	mov	r3, #3
	bl	sys6
	movw	r12, #52429
	movt	r12, #52428
	mov	r1, #10
	strb	r1, [sp, #47]
	sub	r2, r0, r10
	asr	r3, r2, #31
	mov	r1, #0
	mov	r0, #0
.LBB0_11:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r2, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r12
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r12
	rsc	r4, r1, r3, lsr #1
	mla	r7, r7, r11, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r7, r4, r12, r7
	orr	r5, r5, #48
	sub	r4, r9, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r7
	blo	.LBB0_11
@ %bb.12:
	sub	r1, r9, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r1, #0
	mov	r0, #0
	movw	r3, #53248
	movt	r3, #65535
.LBB0_13:                               @ =>This Inner Loop Header: Depth=1
	rsb	r0, r0, r0, lsl #5
	ldrb	r2, [r10, -r1]
	add	r0, r0, r2
	sub	r1, r1, #1
	cmp	r1, r3
	bne	.LBB0_13
@ %bb.14:
	mov	r1, #10
	strb	r1, [sp, #47]
	mov	r1, #0
	mov	r2, #0
	mov	r3, #0
.LBB0_15:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r12
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r12
	rsc	r4, r1, r3, lsr #1
	mla	r7, r7, r11, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	mla	r7, r4, r12, r7
	orr	r5, r5, #48
	sub	r4, r9, r2
	strb	r5, [r4, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r3, #0
	mov	r0, r6
	mov	r3, r7
	blo	.LBB0_15
@ %bb.16:
	sub	r0, r9, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mvn	r1, #0
	movw	r0, #34
	movt	r0, #16
	strd	r0, r1, [sp]
	mov	r0, #192
	mov	r1, r8
	mov	r2, #4096
	mov	r3, #3
	bl	sys6
	movw	r12, #52429
	movt	r12, #52428
	mov	r1, #10
	strb	r1, [sp, #47]
	rsb	r2, r0, #0
	asr	r3, r2, #31
	mov	r1, #0
	mov	r0, #0
.LBB0_17:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r2, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r12
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r12
	rsc	r4, r1, r3, lsr #1
	mla	r7, r7, r11, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r7, r4, r12, r7
	orr	r5, r5, #48
	sub	r4, r9, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r7
	blo	.LBB0_17
@ %bb.18:
	sub	r1, r9, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mvn	r1, #0
	mov	r0, #50
	strd	r0, r1, [sp]
	str	r10, [sp, #8]                   @ 4-byte Spill
	add	r8, r10, #1
	mov	r0, #192
	mov	r1, r8
	mov	r2, #4096
	mov	r3, #3
	bl	sys6
	movw	r12, #52429
	movt	r12, #52428
	mov	r1, #10
	strb	r1, [sp, #47]
	rsb	r2, r0, #0
	asr	r3, r2, #31
	mov	r1, #0
	mov	r0, #0
.LBB0_19:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r2, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r4, r5, r6, r12
	bic	r4, r5, #3
	add	r5, r4, r5, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r12
	rsc	r4, r1, r3, lsr #1
	mla	r7, r7, r11, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r7, r4, r12, r7
	orr	r5, r5, #48
	sub	r4, r9, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r7
	blo	.LBB0_19
@ %bb.20:
	sub	r1, r9, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mvn	r1, #0
	mov	r0, #34
	strd	r0, r1, [sp]
	mov	r10, r9
	mov	r9, #0
	mov	r0, #192
	mov	r1, #0
	mov	r2, #0
	mov	r3, #3
	bl	sys6
	movw	r4, #52429
	movt	r4, #52428
	mov	r1, #10
	strb	r1, [sp, #47]
	rsb	r1, r0, #0
	asr	r2, r1, #31
	mov	r0, #0
.LBB0_21:                               @ =>This Inner Loop Header: Depth=1
	lsr	r3, r1, #1
	orr	r3, r3, r2, lsl #31
	adds	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r6, r5, r7, r4
	bic	r6, r5, #3
	add	r6, r6, r5, lsr #2
	sub	r7, r7, r6
	subs	r3, r3, r7
	umull	r7, r6, r3, r4
	rsc	r5, r9, r2, lsr #1
	mla	r3, r3, r11, r6
	add	r6, r7, r7, lsl #2
	sub	r6, r1, r6, lsl #1
	mla	r3, r5, r4, r3
	orr	r6, r6, #48
	sub	r5, r10, r0
	strb	r6, [r5, #22]
	add	r0, r0, #1
	rsbs	r1, r1, #9
	rscs	r1, r2, #0
	mov	r1, r7
	mov	r2, r3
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
	mvn	r1, #0
	mov	r0, #32
	strd	r0, r1, [sp]
	mov	r9, #0
	mov	r0, #192
	mov	r1, #0
	mov	r2, #4096
	mov	r3, #3
	bl	sys6
	movw	r4, #52429
	movt	r4, #52428
	mov	r1, #10
	strb	r1, [sp, #47]
	rsb	r1, r0, #0
	asr	r2, r1, #31
	mov	r0, #0
.LBB0_23:                               @ =>This Inner Loop Header: Depth=1
	lsr	r3, r1, #1
	orr	r3, r3, r2, lsl #31
	adds	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r6, r5, r7, r4
	bic	r6, r5, #3
	add	r6, r6, r5, lsr #2
	sub	r7, r7, r6
	subs	r3, r3, r7
	umull	r7, r6, r3, r4
	rsc	r5, r9, r2, lsr #1
	mla	r3, r3, r11, r6
	add	r6, r7, r7, lsl #2
	sub	r6, r1, r6, lsl #1
	mla	r3, r5, r4, r3
	orr	r6, r6, #48
	sub	r5, r10, r0
	strb	r6, [r5, #22]
	add	r0, r0, #1
	rsbs	r1, r1, #9
	rscs	r1, r2, #0
	mov	r1, r7
	mov	r2, r3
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
	mvn	r1, #0
	mov	r0, #2
	strd	r0, r1, [sp]
	mov	r4, #0
	mov	r0, #192
	mov	r1, #0
	mov	r2, #4096
	mov	r3, #3
	bl	sys6
	movw	lr, #52429
	movt	lr, #52428
	mov	r1, #10
	strb	r1, [sp, #47]
	rsb	r1, r0, #0
	asr	r2, r1, #31
	mov	r0, #0
	mov	r9, r10
.LBB0_25:                               @ =>This Inner Loop Header: Depth=1
	lsr	r3, r1, #1
	orr	r3, r3, r2, lsl #31
	adds	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r6, r5, r7, lr
	bic	r6, r5, #3
	add	r6, r6, r5, lsr #2
	sub	r7, r7, r6
	subs	r3, r3, r7
	umull	r7, r6, r3, lr
	rsc	r5, r4, r2, lsr #1
	mla	r3, r3, r11, r6
	add	r6, r7, r7, lsl #2
	sub	r6, r1, r6, lsl #1
	mla	r3, r5, lr, r3
	orr	r6, r6, #48
	sub	r5, r9, r0
	strb	r6, [r5, #22]
	add	r0, r0, #1
	rsbs	r1, r1, #9
	rscs	r1, r2, #0
	mov	r1, r7
	mov	r2, r3
	blo	.LBB0_25
@ %bb.26:
	sub	r1, r9, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r3, #0
	mov	r7, #91
	mov	r1, #4096
	mov	r2, #0
	mov	r0, r8
	@APP
	svc	#0
	@NO_APP
	mov	r1, #10
	strb	r1, [sp, #47]
	rsb	r1, r0, #0
	asr	r2, r1, #31
	mov	r0, #0
	ldr	r12, [sp, #8]                   @ 4-byte Reload
.LBB0_27:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r1, #1
	orr	r7, r7, r2, lsl #31
	adds	r6, r7, r2, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, lr
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, lr
	rsc	r4, r3, r2, lsr #1
	mla	r7, r7, r11, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r1, r5, lsl #1
	mla	r7, r4, lr, r7
	orr	r5, r5, #48
	sub	r4, r9, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r1, r1, #9
	rscs	r1, r2, #0
	mov	r1, r6
	mov	r2, r7
	blo	.LBB0_27
@ %bb.28:
	sub	r1, r9, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r3, #0
	mov	r7, #91
	mov	r1, #0
	mov	r2, #0
	mov	r0, r12
	@APP
	svc	#0
	@NO_APP
	mov	r1, #10
	strb	r1, [sp, #47]
	rsb	r1, r0, #0
	asr	r2, r1, #31
	mov	r0, #0
.LBB0_29:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r1, #1
	orr	r7, r7, r2, lsl #31
	adds	r6, r7, r2, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, lr
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, lr
	rsc	r4, r3, r2, lsr #1
	mla	r7, r7, r11, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r1, r5, lsl #1
	mla	r7, r4, lr, r7
	orr	r5, r5, #48
	sub	r4, r9, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r1, r1, #9
	rscs	r1, r2, #0
	mov	r1, r6
	mov	r2, r7
	blo	.LBB0_29
@ %bb.30:
	sub	r1, r9, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #125
	mov	r1, #4096
	mov	r2, #1
	mov	r0, r12
	@APP
	svc	#0
	@NO_APP
	mov	r1, #10
	strb	r1, [sp, #47]
	asr	r3, r0, #31
	mov	r1, #0
	mov	r2, #0
.LBB0_31:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, lr
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, lr
	rsc	r4, r1, r3, lsr #1
	mla	r7, r7, r11, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	mla	r7, r4, lr, r7
	orr	r5, r5, #48
	sub	r4, r9, r2
	strb	r5, [r4, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r3, #0
	mov	r0, r6
	mov	r3, r7
	blo	.LBB0_31
@ %bb.32:
	sub	r0, r9, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #125
	mov	r1, #4096
	mov	r2, #3
	mov	r0, r12
	@APP
	svc	#0
	@NO_APP
	mov	r1, #10
	strb	r1, [sp, #47]
	asr	r3, r0, #31
	mov	r1, #0
	mov	r2, #0
.LBB0_33:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, lr
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, lr
	rsc	r4, r1, r3, lsr #1
	mla	r7, r7, r11, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	mla	r7, r4, lr, r7
	orr	r5, r5, #48
	sub	r4, r9, r2
	strb	r5, [r4, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r3, #0
	mov	r0, r6
	mov	r3, r7
	blo	.LBB0_33
@ %bb.34:
	sub	r0, r9, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r6, #0
	mov	r7, #45
	mov	r1, #0
	mov	r2, #0
	mov	r0, #0
	@APP
	svc	#0
	@NO_APP
	mov	r12, r0
	mov	r0, #10
	strb	r0, [sp, #47]
	mov	r1, r12
	bfc	r1, #12, #20
	mov	r0, #0
.LBB0_35:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r1, #1
	orr	r7, r7, r2, lsl #31
	adds	r5, r7, r2, lsr #1
	adc	r5, r5, #0
	umull	r4, r3, r5, lr
	bic	r4, r3, #3
	add	r3, r4, r3, lsr #2
	sub	r3, r5, r3
	subs	r3, r7, r3
	umull	r7, r5, r3, lr
	rsc	r4, r6, r2, lsr #1
	mla	r3, r3, r11, r5
	add	r5, r7, r7, lsl #2
	sub	r5, r1, r5, lsl #1
	mla	r3, r4, lr, r3
	orr	r5, r5, #48
	sub	r4, r9, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r1, r1, #9
	rscs	r1, r2, #0
	mov	r1, r7
	mov	r2, r3
	blo	.LBB0_35
@ %bb.36:
	sub	r1, r9, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	movw	r0, #10000
	add	r0, r12, r0
	mov	r6, #0
	mov	r7, #45
	mov	r1, #0
	mov	r2, #0
	@APP
	svc	#0
	@NO_APP
	mov	r1, #10
	strb	r1, [sp, #47]
	sub	r1, r0, r12
	asr	r2, r1, #31
	mov	r0, #0
.LBB0_37:                               @ =>This Inner Loop Header: Depth=1
	lsr	r3, r1, #1
	orr	r3, r3, r2, lsl #31
	adds	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r5, r4, r7, lr
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r7, r7, r5
	subs	r3, r3, r7
	umull	r7, r5, r3, lr
	rsc	r4, r6, r2, lsr #1
	mla	r3, r3, r11, r5
	add	r5, r7, r7, lsl #2
	sub	r5, r1, r5, lsl #1
	mla	r3, r4, lr, r3
	orr	r5, r5, #48
	sub	r4, r9, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r1, r1, #9
	rscs	r1, r2, #0
	mov	r1, r7
	mov	r2, r3
	blo	.LBB0_37
@ %bb.38:
	sub	r1, r9, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #0
	movw	r1, #10000
	mov	r2, r12
.LBB0_39:                               @ =>This Inner Loop Header: Depth=1
	rsb	r0, r0, r0, lsl #5
	ldrb	r3, [r2], #1
	add	r0, r0, r3
	subs	r1, r1, #1
	bne	.LBB0_39
@ %bb.40:
	mov	r1, #10
	strb	r1, [sp, #47]
	mov	r1, #0
	mov	r2, #0
	mov	r6, #0
.LBB0_41:                               @ =>This Inner Loop Header: Depth=1
	lsr	r3, r0, #1
	orr	r3, r3, r6, lsl #31
	adds	r7, r3, r6, lsr #1
	adc	r7, r7, #0
	umull	r5, r4, r7, lr
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r7, r7, r5
	subs	r3, r3, r7
	umull	r7, r5, r3, lr
	rsc	r4, r1, r6, lsr #1
	mla	r3, r3, r11, r5
	add	r5, r7, r7, lsl #2
	sub	r5, r0, r5, lsl #1
	mla	r3, r4, lr, r3
	orr	r5, r5, #48
	sub	r4, r9, r2
	strb	r5, [r4, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r6, #0
	mov	r0, r7
	mov	r6, r3
	blo	.LBB0_41
@ %bb.42:
	sub	r0, r9, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #0
	movw	r1, #10000
.LBB0_43:                               @ =>This Inner Loop Header: Depth=1
	rsb	r2, r0, r0, lsl #3
	add	r2, r2, #3
	strb	r2, [r12, r0]
	add	r0, r0, #1
	cmp	r0, r1
	bne	.LBB0_43
@ %bb.44:
	mov	r0, #0
	movw	r1, #10000
	mov	r2, r12
.LBB0_45:                               @ =>This Inner Loop Header: Depth=1
	rsb	r0, r0, r0, lsl #5
	ldrb	r3, [r2], #1
	add	r0, r0, r3
	subs	r1, r1, #1
	bne	.LBB0_45
@ %bb.46:
	mov	r1, #10
	strb	r1, [sp, #47]
	mov	r1, #0
	mov	r2, #0
	mov	r6, #0
.LBB0_47:                               @ =>This Inner Loop Header: Depth=1
	lsr	r3, r0, #1
	orr	r3, r3, r6, lsl #31
	adds	r7, r3, r6, lsr #1
	adc	r7, r7, #0
	umull	r5, r4, r7, lr
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r7, r7, r5
	subs	r3, r3, r7
	umull	r7, r5, r3, lr
	rsc	r4, r1, r6, lsr #1
	mla	r3, r3, r11, r5
	add	r5, r7, r7, lsl #2
	sub	r5, r0, r5, lsl #1
	mla	r3, r4, lr, r3
	orr	r5, r5, #48
	sub	r4, r9, r2
	strb	r5, [r4, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r6, #0
	mov	r0, r7
	mov	r6, r3
	blo	.LBB0_47
@ %bb.48:
	sub	r0, r9, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	movw	r0, #5000
	add	r0, r12, r0
	mov	r6, #0
	mov	r7, #45
	mov	r1, #0
	mov	r2, #0
	@APP
	svc	#0
	@NO_APP
	mov	r1, #10
	strb	r1, [sp, #47]
	sub	r1, r0, r12
	asr	r2, r1, #31
	mov	r0, #0
.LBB0_49:                               @ =>This Inner Loop Header: Depth=1
	lsr	r3, r1, #1
	orr	r3, r3, r2, lsl #31
	adds	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r5, r4, r7, lr
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r7, r7, r5
	subs	r3, r3, r7
	umull	r7, r5, r3, lr
	rsc	r4, r6, r2, lsr #1
	mla	r3, r3, r11, r5
	add	r5, r7, r7, lsl #2
	sub	r5, r1, r5, lsl #1
	mla	r3, r4, lr, r3
	orr	r5, r5, #48
	sub	r4, r9, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r1, r1, #9
	rscs	r1, r2, #0
	mov	r1, r7
	mov	r2, r3
	blo	.LBB0_49
@ %bb.50:
	sub	r1, r9, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	movw	r0, #20000
	add	r0, r12, r0
	mov	r6, #0
	mov	r7, #45
	mov	r1, #0
	mov	r2, #0
	@APP
	svc	#0
	@NO_APP
	mov	r1, #10
	strb	r1, [sp, #47]
	sub	r1, r0, r12
	asr	r2, r1, #31
	mov	r0, #0
.LBB0_51:                               @ =>This Inner Loop Header: Depth=1
	lsr	r3, r1, #1
	orr	r3, r3, r2, lsl #31
	adds	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r5, r4, r7, lr
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r7, r7, r5
	subs	r3, r3, r7
	umull	r7, r5, r3, lr
	rsc	r4, r6, r2, lsr #1
	mla	r3, r3, r11, r5
	add	r5, r7, r7, lsl #2
	sub	r5, r1, r5, lsl #1
	mla	r3, r4, lr, r3
	orr	r5, r5, #48
	sub	r4, r9, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r1, r1, #9
	rscs	r1, r2, #0
	mov	r1, r7
	mov	r2, r3
	blo	.LBB0_51
@ %bb.52:
	sub	r1, r9, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #0
	movw	r1, #5000
	mov	r2, r12
.LBB0_53:                               @ =>This Inner Loop Header: Depth=1
	rsb	r0, r0, r0, lsl #5
	ldrb	r3, [r2], #1
	add	r0, r0, r3
	subs	r1, r1, #1
	bne	.LBB0_53
@ %bb.54:
	mov	r1, #10
	strb	r1, [sp, #47]
	mov	r1, #0
	mov	r2, #0
	mov	r6, #0
.LBB0_55:                               @ =>This Inner Loop Header: Depth=1
	lsr	r3, r0, #1
	orr	r3, r3, r6, lsl #31
	adds	r7, r3, r6, lsr #1
	adc	r7, r7, #0
	umull	r5, r4, r7, lr
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r7, r7, r5
	subs	r3, r3, r7
	umull	r7, r5, r3, lr
	rsc	r4, r1, r6, lsr #1
	mla	r3, r3, r11, r5
	add	r5, r7, r7, lsl #2
	sub	r5, r0, r5, lsl #1
	mla	r3, r4, lr, r3
	orr	r5, r5, #48
	sub	r4, r9, r2
	strb	r5, [r4, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r6, #0
	mov	r0, r7
	mov	r6, r3
	blo	.LBB0_55
@ %bb.56:
	sub	r0, r9, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	add	r1, r12, #8192
	mov	r0, #0
	movw	r2, #11808
.LBB0_57:                               @ =>This Inner Loop Header: Depth=1
	rsb	r0, r0, r0, lsl #5
	ldrb	r3, [r1], #1
	add	r0, r0, r3
	subs	r2, r2, #1
	bne	.LBB0_57
@ %bb.58:
	mov	r1, #10
	strb	r1, [sp, #47]
	mov	r1, #0
	mov	r2, #0
	mov	r6, #0
.LBB0_59:                               @ =>This Inner Loop Header: Depth=1
	lsr	r3, r0, #1
	orr	r3, r3, r6, lsl #31
	adds	r7, r3, r6, lsr #1
	adc	r7, r7, #0
	umull	r5, r4, r7, lr
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r7, r7, r5
	subs	r3, r3, r7
	umull	r7, r5, r3, lr
	rsc	r4, r1, r6, lsr #1
	mla	r3, r3, r11, r5
	add	r5, r7, r7, lsl #2
	sub	r5, r0, r5, lsl #1
	mla	r3, r4, lr, r3
	orr	r5, r5, #48
	sub	r4, r9, r2
	strb	r5, [r4, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r6, #0
	mov	r0, r7
	mov	r6, r3
	blo	.LBB0_59
@ %bb.60:
	sub	r0, r9, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r6, #0
	mov	r7, #45
	mov	r1, #0
	mov	r2, #0
	mov	r0, #4096
	@APP
	svc	#0
	@NO_APP
	mov	r1, #10
	strb	r1, [sp, #47]
	sub	r1, r0, r12
	asr	r2, r1, #31
	mov	r0, #0
.LBB0_61:                               @ =>This Inner Loop Header: Depth=1
	lsr	r3, r1, #1
	orr	r3, r3, r2, lsl #31
	adds	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r5, r4, r7, lr
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r7, r7, r5
	subs	r3, r3, r7
	umull	r7, r5, r3, lr
	rsc	r4, r6, r2, lsr #1
	mla	r3, r3, r11, r5
	add	r5, r7, r7, lsl #2
	sub	r5, r1, r5, lsl #1
	mla	r3, r4, lr, r3
	orr	r5, r5, #48
	sub	r4, r9, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r1, r1, #9
	rscs	r1, r2, #0
	mov	r1, r7
	mov	r2, r3
	blo	.LBB0_61
@ %bb.62:
	sub	r1, r9, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r6, #0
	mov	r7, #45
	mov	r1, #0
	mov	r2, #0
	mov	r0, r12
	@APP
	svc	#0
	@NO_APP
	mov	r1, #10
	strb	r1, [sp, #47]
	sub	r1, r0, r12
	asr	r2, r1, #31
	mov	r0, #0
.LBB0_63:                               @ =>This Inner Loop Header: Depth=1
	lsr	r3, r1, #1
	orr	r3, r3, r2, lsl #31
	adds	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r5, r4, r7, lr
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r7, r7, r5
	subs	r3, r3, r7
	umull	r7, r5, r3, lr
	rsc	r4, r6, r2, lsr #1
	mla	r3, r3, r11, r5
	add	r5, r7, r7, lsl #2
	sub	r5, r1, r5, lsl #1
	mla	r3, r4, lr, r3
	orr	r5, r5, #48
	sub	r4, r9, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r1, r1, #9
	rscs	r1, r2, #0
	mov	r1, r7
	mov	r2, r3
	blo	.LBB0_63
@ %bb.64:
	vmov.i32	q8, #0x0
	sub	r1, r9, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, r9
	vst1.64	{d16, d17}, [r0]!
	vst1.64	{d16, d17}, [r0]
	mov	r3, #40
	mov	r5, #0
	ldr	r4, .LCPI0_0
.LPC0_0:
	add	r4, pc, r4
	mov	r11, #0
	mov	r10, #0
.LBB0_65:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_66 Depth 2
                                        @     Child Loop BB0_73 Depth 2
                                        @     Child Loop BB0_75 Depth 2
	mov	r0, #37
	mul	r0, r10, r0
	movw	r6, #19923
	movt	r6, #4194
	umull	r1, r2, r5, r6
	add	r7, r10, r10, lsl #2
	umull	r6, r1, r0, r6
	and	r7, r7, #7
	str	r7, [sp, #20]                   @ 4-byte Spill
	ldr	r7, [r9, r7, lsl #2]
	cmp	r7, #0
	ldrne	r6, .LCPI0_1
.LPC0_1:
	ldrne	r6, [pc, r6]
	strne	r6, [r7, #-8]!
	strne	r7, [r4]
	lsr	r2, r2, #5
	mov	r7, #500
	mls	r9, r2, r7, r3
	mul	r8, r2, r7
	lsr	r1, r1, #5
	mls	r0, r1, r7, r0
	add	r0, r0, #55
	and	r12, r0, #1008
	mov	r0, r4
.LBB0_66:                               @   Parent Loop BB0_65 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	mov	r1, r0
	ldr	r0, [r0]
	cmp	r0, #0
                                        @ implicit-def: $r6
	beq	.LBB0_69
@ %bb.67:                               @   in Loop: Header=BB0_66 Depth=2
	ldr	r2, [r0, #4]
	cmp	r2, r12
	blt	.LBB0_66
@ %bb.68:                               @   in Loop: Header=BB0_65 Depth=1
	mov	r6, r0
	ldr	r2, [r6], #8
	str	r2, [r1]
.LBB0_69:                               @   in Loop: Header=BB0_65 Depth=1
	cmp	r0, #0
	bne	.LBB0_72
@ %bb.70:                               @   in Loop: Header=BB0_65 Depth=1
	mov	r6, #0
	mov	r7, #45
	mov	r1, #0
	mov	r2, #0
	mov	r0, #0
	@APP
	svc	#0
	@NO_APP
	str	r0, [sp, #16]                   @ 4-byte Spill
	add	r0, r0, #8
	str	r0, [sp, #12]                   @ 4-byte Spill
	add	lr, r0, r12
	mov	r0, lr
	@APP
	svc	#0
	@NO_APP
	cmp	lr, r0
	movw	lr, #52429
	movt	lr, #52428
	bne	.LBB0_72
@ %bb.71:                               @   in Loop: Header=BB0_65 Depth=1
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	str	r12, [r0, #4]
	ldr	r6, [sp, #12]                   @ 4-byte Reload
.LBB0_72:                               @   in Loop: Header=BB0_65 Depth=1
	add	r0, sp, #24
	ldr	r1, [sp, #20]                   @ 4-byte Reload
	str	r6, [r0, r1, lsl #2]
	mov	r0, r10
	mov	r1, r6
.LBB0_73:                               @   Parent Loop BB0_65 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	strb	r0, [r1], #1
	add	r0, r0, #7
	subs	r9, r9, #1
	bne	.LBB0_73
@ %bb.74:                               @   in Loop: Header=BB0_65 Depth=1
	mov	r0, #0
.LBB0_75:                               @   Parent Loop BB0_65 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	rsb	r0, r0, r0, lsl #5
	ldrb	r1, [r6], #1
	add	r0, r0, r1
	add	r8, r8, #1
	cmp	r3, r8
	bne	.LBB0_75
@ %bb.76:                               @   in Loop: Header=BB0_65 Depth=1
	add	r11, r0, r11
	add	r5, r5, #37
	add	r3, r3, #37
	add	r10, r10, #1
	cmp	r10, #400
	add	r9, sp, #24
	bne	.LBB0_65
@ %bb.77:
	mov	r0, #10
	strb	r0, [sp, #83]
	mov	r12, #0
	add	r8, sp, #60
	mov	r2, #0
	mov	r3, #0
	movw	r1, #52428
	movt	r1, #52428
.LBB0_78:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r11, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r0, r6, lr
	bic	r5, r0, #3
	add	r0, r5, r0, lsr #2
	sub	r0, r6, r0
	subs	r0, r7, r0
	umull	r4, r7, r0, lr
	rsc	r6, r12, r3, lsr #1
	mla	r0, r0, r1, r7
	add	r7, r4, r4, lsl #2
	sub	r7, r11, r7, lsl #1
	mla	r0, r6, lr, r0
	orr	r7, r7, #48
	sub	r6, r8, r2
	strb	r7, [r6, #22]
	add	r2, r2, #1
	subs	r7, r11, #10
	sbcs	r3, r3, #0
	mov	r11, r4
	mov	r3, r0
	bhs	.LBB0_78
@ %bb.79:
	sub	r0, r8, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	add	r0, r9, #23
	str	r0, [sp, #16]                   @ 4-byte Spill
	mov	r10, #0
	movw	r8, #64536
	movt	r8, #65535
	mov	r9, #0
	mov	r11, #0
.LBB0_80:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_81 Depth 2
                                        @     Child Loop BB0_83 Depth 2
                                        @     Child Loop BB0_85 Depth 2
                                        @     Child Loop BB0_87 Depth 2
                                        @     Child Loop BB0_89 Depth 2
                                        @     Child Loop BB0_91 Depth 2
	mvn	r0, #0
	mov	r1, #33
	str	r1, [sp]
	str	r0, [sp, #4]
	mov	r0, #192
	mov	r1, #0
	movw	r2, #34464
	movt	r2, #1
	mov	r3, #3
	bl	sys6
	mov	r1, #0
	mov	r3, #0
.LBB0_81:                               @   Parent Loop BB0_80 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	rsb	r2, r3, r3, lsl #5
	ldrb	r3, [r0, -r1]
	add	r3, r2, r3
	sub	r1, r1, #1
	cmn	r1, #100
	bne	.LBB0_81
@ %bb.82:                               @   in Loop: Header=BB0_80 Depth=1
	movw	r1, #33464
	movt	r1, #1
	add	r1, r0, r1
	mov	r2, #0
	mov	r6, #0
.LBB0_83:                               @   Parent Loop BB0_80 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	rsb	r7, r6, r6, lsl #5
	ldrb	r6, [r1, -r2]
	add	r6, r7, r6
	sub	r2, r2, #1
	cmp	r2, r8
	bne	.LBB0_83
@ %bb.84:                               @   in Loop: Header=BB0_80 Depth=1
	mov	r2, #0
	mov	r7, r0
	movw	lr, #52429
	movt	lr, #52428
.LBB0_85:                               @   Parent Loop BB0_80 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	add	r5, r11, r2
	strb	r5, [r7], #1
	add	r2, r2, #7
	cmp	r2, #700
	bne	.LBB0_85
@ %bb.86:                               @   in Loop: Header=BB0_80 Depth=1
	mov	r2, #0
	mov	r7, r11
.LBB0_87:                               @   Parent Loop BB0_80 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	strb	r7, [r1, -r2]
	add	r7, r7, #7
	sub	r2, r2, #1
	cmp	r2, r8
	bne	.LBB0_87
@ %bb.88:                               @   in Loop: Header=BB0_80 Depth=1
	mov	r5, #0
	mov	r1, r0
	movw	r2, #34464
	movt	r2, #1
.LBB0_89:                               @   Parent Loop BB0_80 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	rsb	r7, r5, r5, lsl #5
	ldrb	r5, [r1], #1
	add	r5, r7, r5
	subs	r2, r2, #1
	bne	.LBB0_89
@ %bb.90:                               @   in Loop: Header=BB0_80 Depth=1
	mov	r4, #0
	mov	r7, #91
	movw	r1, #34464
	movt	r1, #1
	mov	r2, #0
	@APP
	svc	#0
	@NO_APP
	mov	r1, #10
	strb	r1, [sp, #47]
	asr	r1, r0, #31
	add	r2, r3, r9
	add	r2, r2, r6
	str	r2, [sp, #20]                   @ 4-byte Spill
	add	r9, sp, #24
	movw	r12, #52428
	movt	r12, #52428
.LBB0_91:                               @   Parent Loop BB0_80 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	lsr	r2, r0, #1
	orr	r2, r2, r1, lsl #31
	adds	r7, r2, r1, lsr #1
	adc	r7, r7, #0
	umull	r6, r3, r7, lr
	bic	r6, r3, #3
	add	r3, r6, r3, lsr #2
	sub	r3, r7, r3
	subs	r2, r2, r3
	umull	r3, r7, r2, lr
	rsc	r6, r10, r1, lsr #1
	mla	r2, r2, r12, r7
	add	r7, r3, r3, lsl #2
	sub	r7, r0, r7, lsl #1
	mla	r2, r6, lr, r2
	orr	r7, r7, #48
	sub	r6, r9, r4
	strb	r7, [r6, #22]
	add	r4, r4, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r3
	mov	r1, r2
	blo	.LBB0_91
@ %bb.92:                               @   in Loop: Header=BB0_80 Depth=1
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	sub	r1, r0, r4
	add	r2, r4, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	add	r9, r0, r5
	add	r11, r11, #1
	cmp	r11, #40
	bne	.LBB0_80
@ %bb.93:
	mov	r0, #10
	strb	r0, [sp, #47]
	mov	r1, #0
	mov	r0, #0
	mov	r2, #0
	add	r4, sp, #24
	movw	r11, #52428
	movt	r11, #52428
.LBB0_94:                               @ =>This Inner Loop Header: Depth=1
	lsr	r3, r9, #1
	orr	r3, r3, r2, lsl #31
	adds	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r6, r5, r7, lr
	bic	r6, r5, #3
	add	r6, r6, r5, lsr #2
	sub	r7, r7, r6
	subs	r3, r3, r7
	umull	r7, r6, r3, lr
	rsc	r5, r1, r2, lsr #1
	mla	r3, r3, r11, r6
	add	r6, r7, r7, lsl #2
	sub	r6, r9, r6, lsl #1
	mla	r3, r5, lr, r3
	orr	r6, r6, #48
	sub	r5, r4, r0
	strb	r6, [r5, #22]
	add	r0, r0, #1
	rsbs	r6, r9, #9
	rscs	r2, r2, #0
	mov	r9, r7
	mov	r2, r3
	blo	.LBB0_94
@ %bb.95:
	sub	r1, r4, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mvn	r1, #0
	mov	r0, #34
	strd	r0, r1, [sp]
	mov	r4, #0
	mov	r0, #192
	mov	r1, #0
	mov	r2, #8192
	mov	r3, #3
	bl	sys6
	mov	r1, r0
.LBB0_96:                               @ =>This Inner Loop Header: Depth=1
	rsb	r0, r4, r4, lsl #3
	add	r0, r0, #9
	strb	r0, [r1, r4]
	add	r4, r4, #1
	cmp	r4, #8192
	bne	.LBB0_96
@ %bb.97:
	mov	r0, #0
	mov	r4, #0
.LBB0_98:                               @ =>This Inner Loop Header: Depth=1
	rsb	r2, r4, r4, lsl #5
	ldrb	r3, [r1, r0]
	add	r4, r2, r3
	add	r0, r0, #1
	cmp	r0, #8192
	bne	.LBB0_98
@ %bb.99:
	mov	r7, #0
	mov	r6, #1
	strd	r6, r7, [sp]
	mov	r0, #163
	mov	r2, #8192
	mov	r3, #81920
	bl	sys6
	mov	r9, r0
	mov	r0, #0
.LBB0_100:                              @ =>This Inner Loop Header: Depth=1
	rsb	r0, r0, r0, lsl #5
	ldrb	r1, [r9, r7]
	add	r0, r0, r1
	add	r7, r7, #1
	cmp	r7, #8192
	bne	.LBB0_100
@ %bb.101:
	mov	r1, #10
	strb	r1, [sp, #47]
	sub	r0, r0, r4
	clz	r0, r0
	lsr	r0, r0, #5
	orr	r0, r0, #48
	strb	r0, [sp, #46]
	add	r0, sp, #24
	add	r1, r0, #22
	mov	r7, #4
	mov	r2, #2
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	movw	r3, #53248
	movt	r3, #65535
	add	r1, r3, #4096
	mov	r0, #0
	movw	r5, #52429
	movt	r5, #52428
.LBB0_102:                              @ =>This Inner Loop Header: Depth=1
	rsb	r0, r0, r0, lsl #5
	ldrb	r2, [r9, -r1]
	add	r0, r0, r2
	sub	r1, r1, #1
	sub	r2, r3, #69632
	cmp	r1, r2
	bne	.LBB0_102
@ %bb.103:
	mov	r1, #10
	strb	r1, [sp, #47]
	mov	r12, #0
	mov	r2, #0
	mov	r3, #0
	add	r10, sp, #24
.LBB0_104:                              @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r4, r1, r6, r5
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r6, r1
	subs	r1, r7, r1
	umull	r7, r6, r1, r5
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r11, r6
	add	r6, r7, r7, lsl #2
	sub	r6, r0, r6, lsl #1
	mla	r1, r4, r5, r1
	orr	r6, r6, #48
	sub	r4, r10, r2
	strb	r6, [r4, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r3, #0
	mov	r0, r7
	mov	r3, r1
	blo	.LBB0_104
@ %bb.105:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r8, #0
	str	r8, [sp]
	str	r8, [sp, #4]
	mov	r0, #163
	mov	r1, r9
	mov	r2, #81920
	mov	r3, #4096
	bl	sys6
	movw	r12, #52429
	movt	r12, #52428
	mov	r1, #10
	strb	r1, [sp, #47]
	sub	r1, r0, r9
	asr	r2, r1, #31
	mov	r0, #0
.LBB0_106:                              @ =>This Inner Loop Header: Depth=1
	lsr	r3, r1, #1
	orr	r3, r3, r2, lsl #31
	adds	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r6, r4, r7, r12
	bic	r6, r4, #3
	add	r6, r6, r4, lsr #2
	sub	r7, r7, r6
	subs	r3, r3, r7
	umull	r7, r6, r3, r12
	rsc	r4, r8, r2, lsr #1
	mla	r3, r3, r11, r6
	add	r6, r7, r7, lsl #2
	sub	r6, r1, r6, lsl #1
	mla	r3, r4, r12, r3
	orr	r6, r6, #48
	sub	r4, r10, r0
	strb	r6, [r4, #22]
	add	r0, r0, #1
	rsbs	r1, r1, #9
	rscs	r1, r2, #0
	mov	r1, r7
	mov	r2, r3
	blo	.LBB0_106
@ %bb.107:
	sub	r1, r10, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r1, #0
	mov	r0, #0
.LBB0_108:                              @ =>This Inner Loop Header: Depth=1
	rsb	r0, r0, r0, lsl #5
	ldrb	r2, [r9, r1]
	add	r0, r0, r2
	add	r1, r1, #1
	cmp	r1, #4096
	bne	.LBB0_108
@ %bb.109:
	mov	r1, #10
	strb	r1, [sp, #47]
	mov	r1, #0
	mov	r2, #0
	mov	r3, #0
	add	lr, sp, #24
	ldr	r8, [sp, #8]                    @ 4-byte Reload
.LBB0_110:                              @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r12
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r12
	rsc	r4, r1, r3, lsr #1
	mla	r7, r7, r11, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	mla	r7, r4, r12, r7
	orr	r5, r5, #48
	sub	r4, lr, r2
	strb	r5, [r4, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r3, #0
	mov	r0, r6
	mov	r3, r7
	blo	.LBB0_110
@ %bb.111:
	sub	r0, lr, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r1, #0
	mov	r0, #0
	movw	r3, #53248
	movt	r3, #65535
.LBB0_112:                              @ =>This Inner Loop Header: Depth=1
	rsb	r0, r0, r0, lsl #5
	ldrb	r2, [r8, -r1]
	add	r0, r0, r2
	sub	r1, r1, #1
	cmp	r1, r3
	bne	.LBB0_112
@ %bb.113:
	mov	r1, #10
	strb	r1, [sp, #47]
	mov	r1, #0
	mov	r2, #0
	mov	r3, #0
.LBB0_114:                              @ =>This Inner Loop Header: Depth=1
	lsr	r7, r0, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r12
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r12
	rsc	r4, r1, r3, lsr #1
	mla	r7, r7, r11, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	mla	r7, r4, r12, r7
	orr	r5, r5, #48
	sub	r4, lr, r2
	strb	r5, [r4, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r3, #0
	mov	r0, r6
	mov	r3, r7
	blo	.LBB0_114
@ %bb.115:
	sub	r0, lr, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #0
	add	sp, sp, #84
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.116:
.LCPI0_0:
	.long	unused-(.LPC0_0+8)
.LCPI0_1:
	.long	unused-(.LPC0_1+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function sys6
	.type	sys6,%function
	.code	32                              @ @sys6
sys6:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r7, lr}
	push	{r4, r5, r7, lr}
	mov	lr, r3
	mov	r12, r1
	ldr	r3, [sp, #16]
	ldr	r4, [sp, #20]
	mov	r7, r0
	mov	r1, r2
	mov	r2, lr
	mov	r5, #0
	mov	r0, r12
	@APP
	svc	#0
	@NO_APP
	pop	{r4, r5, r7, pc}
.Lfunc_end1:
	.size	sys6, .Lfunc_end1-sys6
	.cantunwind
	.fnend
                                        @ -- End function
	.type	unused,%object                  @ @unused
	.local	unused
	.comm	unused,4,4
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

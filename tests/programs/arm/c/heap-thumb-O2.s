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
	.p2align	4
	.type	main,%function
	.code	16                              @ @main
	.thumb_func
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push.w	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#4
	sub	sp, #4
	.vsave	{d8, d9, d10, d11, d12, d13, d14, d15}
	vpush	{d8, d9, d10, d11, d12, d13, d14, d15}
	.pad	#208
	sub	sp, #208
	mov.w	r0, #-1
	movs	r1, #34
	strd	r1, r0, [sp]
	movs	r0, #192
	movs	r1, #0
	mov.w	r2, #12288
	movs	r3, #3
	mov.w	r8, #0
	bl	sys6
	mov	r10, r0
	movs	r0, #10
	strb.w	r0, [sp, #175]
	mov	r0, r10
	movw	r9, #52429
	bfc	r0, #12, #20
	movt	r9, #52428
	mov.w	r12, #-858993460
	add.w	r11, sp, #152
	movs	r2, #0
	movs	r3, #0
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	lsr.w	r6, r0, #1
	add.w	r1, r11, r2
	orr.w	r6, r6, r3, lsl #31
	subs	r2, #1
	adds.w	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r7, r5, r9
	bic	r4, r7, #3
	add.w	r7, r4, r7, lsr #2
	lsr.w	r4, r3, #1
	subs	r7, r5, r7
	subs	r7, r6, r7
	umull	r6, r5, r7, r9
	sbc	r4, r4, #0
	mla	r7, r7, r12, r5
	add.w	r5, r6, r6, lsl #2
	sub.w	r5, r0, r5, lsl #1
	rsbs.w	r0, r0, #9
	sbcs.w	r0, r8, r3
	mla	r7, r4, r9, r7
	orr	r5, r5, #48
	mov	r0, r6
	strb	r5, [r1, #22]
	mov	r3, r7
	blo	.LBB0_1
@ %bb.2:
	add.w	r0, r11, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r1, #0
	movs	r0, #0
.LBB0_3:                                @ =>This Inner Loop Header: Depth=1
	ldrb.w	r2, [r10, r1]
	rsb	r0, r0, r0, lsl #5
	adds	r1, #1
	cmp.w	r1, #12288
	add	r0, r2
	bne	.LBB0_3
@ %bb.4:
	movs	r1, #10
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r2, #0
	movs	r6, #0
	strb.w	r1, [sp, #175]
.LBB0_5:                                @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r0, #1
	add.w	r3, r11, r2
	orr.w	r7, r7, r6, lsl #31
	subs	r2, #1
	adds.w	r5, r7, r6, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r9
	bic	r4, r1, #3
	add.w	r1, r4, r1, lsr #2
	lsr.w	r4, r6, #1
	subs	r1, r5, r1
	subs	r1, r7, r1
	umull	r7, r5, r1, r9
	sbc	r4, r4, #0
	mla	r1, r1, lr, r5
	add.w	r5, r7, r7, lsl #2
	sub.w	r5, r0, r5, lsl #1
	rsbs.w	r0, r0, #9
	sbcs.w	r0, r12, r6
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	mov	r0, r7
	strb	r5, [r3, #22]
	mov	r6, r1
	blo	.LBB0_5
@ %bb.6:
	adr.w	r0, .LCPI0_17
	vmov.i8	q9, #0x7
	vld1.64	{d16, d17}, [r0:128]
	add.w	r0, r11, r2
	vmov.i8	q10, #0x20
	add.w	r1, r0, #23
	rsb.w	r2, r2, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #0
.LBB0_7:                                @ =>This Inner Loop Header: Depth=1
	vmov.i8	q11, #0x1
	add.w	r1, r10, r0
	vmov.i8	q12, #0x71
	adds	r0, #32
	vmla.i8	q11, q8, q9
	cmp.w	r0, #12288
	vmla.i8	q12, q8, q9
	vadd.i8	q8, q8, q10
	vst1.8	{d22, d23}, [r1]!
	vst1.8	{d24, d25}, [r1]
	bne	.LBB0_7
@ %bb.8:
	add.w	r8, r10, #4096
	movs	r7, #91
	movs	r1, #1
	movs	r2, #0
	mov	r0, r8
	@APP
	svc	#0
	@NO_APP
	movs	r1, #10
	strb.w	r1, [sp, #175]
	mov.w	r12, #0
	asr.w	r1, r0, #31
	mov.w	lr, #-858993460
.LBB0_9:                                @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r0, #1
	add.w	r6, r11, r2
	orr.w	r7, r7, r1, lsl #31
	subs	r2, #1
	adds.w	r4, r7, r1, lsr #1
	adc	r4, r4, #0
	umull	r5, r3, r4, r9
	bic	r5, r3, #3
	add.w	r3, r5, r3, lsr #2
	subs	r3, r4, r3
	lsr.w	r4, r1, #1
	subs	r3, r7, r3
	umull	r7, r5, r3, r9
	sbc	r4, r4, #0
	mla	r3, r3, lr, r5
	add.w	r5, r7, r7, lsl #2
	sub.w	r5, r0, r5, lsl #1
	rsbs.w	r0, r0, #9
	sbcs.w	r0, r12, r1
	mla	r3, r4, r9, r3
	orr	r5, r5, #48
	mov	r0, r7
	strb	r5, [r6, #22]
	mov	r1, r3
	blo	.LBB0_9
@ %bb.10:
	add.w	r0, r11, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov.w	r0, #-1
	movs	r1, #50
	mov.w	r2, #4096
	strd	r1, r0, [sp]
	movs	r0, #192
	mov	r1, r8
	movs	r3, #3
	bl	sys6
	movs	r1, #10
	mov.w	r12, #0
	strb.w	r1, [sp, #175]
	sub.w	r1, r0, r10
	asrs	r2, r1, #31
	mov.w	lr, #-858993460
	movs	r3, #0
.LBB0_11:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r1, #1
	add.w	r6, r11, r3
	orr.w	r7, r7, r2, lsl #31
	subs	r3, #1
	adds.w	r5, r7, r2, lsr #1
	adc	r5, r5, #0
	umull	r4, r0, r5, r9
	bic	r4, r0, #3
	add.w	r0, r4, r0, lsr #2
	lsr.w	r4, r2, #1
	subs	r0, r5, r0
	subs	r0, r7, r0
	umull	r7, r5, r0, r9
	sbc	r4, r4, #0
	mla	r0, r0, lr, r5
	add.w	r5, r7, r7, lsl #2
	sub.w	r5, r1, r5, lsl #1
	rsbs.w	r1, r1, #9
	sbcs.w	r1, r12, r2
	mla	r0, r4, r9, r0
	orr	r5, r5, #48
	mov	r1, r7
	strb	r5, [r6, #22]
	mov	r2, r0
	blo	.LBB0_11
@ %bb.12:
	add.w	r0, r11, r3
	rsb.w	r2, r3, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r1, #0
	movs	r0, #0
.LBB0_13:                               @ =>This Inner Loop Header: Depth=1
	ldrb.w	r2, [r10, r1]
	rsb	r0, r0, r0, lsl #5
	adds	r1, #1
	cmp.w	r1, #12288
	add	r0, r2
	bne	.LBB0_13
@ %bb.14:
	movs	r1, #10
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r2, #0
	movs	r6, #0
	strb.w	r1, [sp, #175]
.LBB0_15:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r0, #1
	add.w	r3, r11, r2
	orr.w	r7, r7, r6, lsl #31
	subs	r2, #1
	adds.w	r5, r7, r6, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r9
	bic	r4, r1, #3
	add.w	r1, r4, r1, lsr #2
	lsr.w	r4, r6, #1
	subs	r1, r5, r1
	subs	r1, r7, r1
	umull	r7, r5, r1, r9
	sbc	r4, r4, #0
	mla	r1, r1, lr, r5
	add.w	r5, r7, r7, lsl #2
	sub.w	r5, r0, r5, lsl #1
	rsbs.w	r0, r0, #9
	sbcs.w	r0, r12, r6
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	mov	r0, r7
	strb	r5, [r3, #22]
	mov	r6, r1
	blo	.LBB0_15
@ %bb.16:
	add.w	r0, r11, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r1, #34
	mov.w	r0, #-1
	movt	r1, #16
	strd	r1, r0, [sp]
	movs	r0, #192
	mov	r1, r8
	mov.w	r2, #4096
	movs	r3, #3
	bl	sys6
	movs	r1, #10
	mov.w	r12, #0
	strb.w	r1, [sp, #175]
	rsbs	r1, r0, #0
	asrs	r3, r1, #31
	mov.w	lr, #-858993460
	movs	r2, #0
.LBB0_17:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r1, #1
	add.w	r6, r11, r2
	orr.w	r7, r7, r3, lsl #31
	subs	r2, #1
	adds.w	r5, r7, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r0, r5, r9
	bic	r4, r0, #3
	add.w	r0, r4, r0, lsr #2
	lsr.w	r4, r3, #1
	subs	r0, r5, r0
	subs	r0, r7, r0
	umull	r7, r5, r0, r9
	sbc	r4, r4, #0
	mla	r0, r0, lr, r5
	add.w	r5, r7, r7, lsl #2
	sub.w	r5, r1, r5, lsl #1
	rsbs.w	r1, r1, #9
	sbcs.w	r1, r12, r3
	mla	r0, r4, r9, r0
	orr	r5, r5, #48
	mov	r1, r7
	strb	r5, [r6, #22]
	mov	r3, r0
	blo	.LBB0_17
@ %bb.18:
	add.w	r0, r11, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov.w	r0, #-1
	movs	r1, #50
	add.w	r8, r10, #1
	strd	r1, r0, [sp]
	movs	r0, #192
	mov	r1, r8
	mov.w	r2, #4096
	movs	r3, #3
	str.w	r10, [sp, #12]                  @ 4-byte Spill
	bl	sys6
	movs	r1, #10
	mov.w	r12, #0
	strb.w	r1, [sp, #175]
	rsbs	r1, r0, #0
	asrs	r3, r1, #31
	mov.w	lr, #-858993460
	movs	r2, #0
.LBB0_19:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r1, #1
	add.w	r6, r11, r2
	orr.w	r7, r7, r3, lsl #31
	subs	r2, #1
	adds.w	r4, r7, r3, lsr #1
	adc	r4, r4, #0
	umull	r5, r0, r4, r9
	bic	r5, r0, #3
	add.w	r0, r5, r0, lsr #2
	subs	r0, r4, r0
	lsr.w	r4, r3, #1
	subs	r0, r7, r0
	umull	r7, r5, r0, r9
	sbc	r4, r4, #0
	mla	r0, r0, lr, r5
	add.w	r5, r7, r7, lsl #2
	sub.w	r5, r1, r5, lsl #1
	rsbs.w	r1, r1, #9
	sbcs.w	r1, r12, r3
	mla	r0, r4, r9, r0
	orr	r5, r5, #48
	mov	r1, r7
	strb	r5, [r6, #22]
	mov	r3, r0
	blo	.LBB0_19
@ %bb.20:
	add.w	r0, r11, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov.w	r0, #-1
	movs	r1, #34
	movs	r2, #0
	strd	r1, r0, [sp]
	movs	r0, #192
	movs	r1, #0
	movs	r3, #3
	mov	r10, r9
	mov.w	r9, #0
	bl	sys6
	movs	r1, #10
	mov.w	r12, #-858993460
	strb.w	r1, [sp, #175]
	rsbs	r1, r0, #0
	asrs	r2, r1, #31
	movs	r0, #0
.LBB0_21:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r1, #1
	add.w	r3, r11, r0
	orr.w	r7, r7, r2, lsl #31
	subs	r0, #1
	adds.w	r6, r7, r2, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r10
	bic	r5, r4, #3
	add.w	r5, r5, r4, lsr #2
	lsr.w	r4, r2, #1
	subs	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r10
	sbc	r4, r4, #0
	mla	r7, r7, r12, r5
	add.w	r5, r6, r6, lsl #2
	sub.w	r5, r1, r5, lsl #1
	rsbs.w	r1, r1, #9
	sbcs.w	r1, r9, r2
	mla	r7, r4, r10, r7
	orr	r5, r5, #48
	mov	r1, r6
	strb	r5, [r3, #22]
	mov	r2, r7
	blo	.LBB0_21
@ %bb.22:
	add.w	r1, r11, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov.w	r0, #-1
	movs	r1, #32
	mov.w	r2, #4096
	strd	r1, r0, [sp]
	movs	r0, #192
	movs	r1, #0
	movs	r3, #3
	mov.w	r9, #0
	bl	sys6
	movs	r1, #10
	mov.w	r12, #-858993460
	strb.w	r1, [sp, #175]
	rsbs	r1, r0, #0
	asrs	r2, r1, #31
	movs	r0, #0
.LBB0_23:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r1, #1
	add.w	r3, r11, r0
	orr.w	r7, r7, r2, lsl #31
	subs	r0, #1
	adds.w	r6, r7, r2, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r10
	bic	r5, r4, #3
	add.w	r5, r5, r4, lsr #2
	lsr.w	r4, r2, #1
	subs	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r10
	sbc	r4, r4, #0
	mla	r7, r7, r12, r5
	add.w	r5, r6, r6, lsl #2
	sub.w	r5, r1, r5, lsl #1
	rsbs.w	r1, r1, #9
	sbcs.w	r1, r9, r2
	mla	r7, r4, r10, r7
	orr	r5, r5, #48
	mov	r1, r6
	strb	r5, [r3, #22]
	mov	r2, r7
	blo	.LBB0_23
@ %bb.24:
	add.w	r1, r11, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov.w	r0, #-1
	movs	r1, #2
	mov.w	r2, #4096
	strd	r1, r0, [sp]
	movs	r0, #192
	movs	r1, #0
	movs	r3, #3
	mov.w	r9, #0
	bl	sys6
	movs	r1, #10
	mov.w	r12, #-858993460
	strb.w	r1, [sp, #175]
	rsbs	r1, r0, #0
	asrs	r2, r1, #31
	movs	r0, #0
.LBB0_25:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r1, #1
	add.w	r3, r11, r0
	orr.w	r7, r7, r2, lsl #31
	subs	r0, #1
	adds.w	r6, r7, r2, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r10
	bic	r5, r4, #3
	add.w	r5, r5, r4, lsr #2
	lsr.w	r4, r2, #1
	subs	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r10
	sbc	r4, r4, #0
	mla	r7, r7, r12, r5
	add.w	r5, r6, r6, lsl #2
	sub.w	r5, r1, r5, lsl #1
	rsbs.w	r1, r1, #9
	sbcs.w	r1, r9, r2
	mla	r7, r4, r10, r7
	orr	r5, r5, #48
	mov	r1, r6
	strb	r5, [r3, #22]
	mov	r2, r7
	blo	.LBB0_25
@ %bb.26:
	add.w	r1, r11, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r7, #91
	mov.w	r1, #4096
	movs	r2, #0
	mov	r0, r8
	@APP
	svc	#0
	@NO_APP
	movs	r1, #10
	strb.w	r1, [sp, #175]
	rsbs	r1, r0, #0
	mov.w	r12, #0
	asrs	r2, r1, #31
	mov.w	lr, #-858993460
	movs	r0, #0
	mov	r9, r10
.LBB0_27:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r1, #1
	add.w	r6, r11, r0
	orr.w	r7, r7, r2, lsl #31
	subs	r0, #1
	adds.w	r5, r7, r2, lsr #1
	adc	r5, r5, #0
	umull	r4, r3, r5, r9
	bic	r4, r3, #3
	add.w	r3, r4, r3, lsr #2
	lsr.w	r4, r2, #1
	subs	r3, r5, r3
	subs	r3, r7, r3
	umull	r7, r5, r3, r9
	sbc	r4, r4, #0
	mla	r3, r3, lr, r5
	add.w	r5, r7, r7, lsl #2
	sub.w	r5, r1, r5, lsl #1
	rsbs.w	r1, r1, #9
	sbcs.w	r1, r12, r2
	mla	r3, r4, r9, r3
	orr	r5, r5, #48
	mov	r1, r7
	strb	r5, [r6, #22]
	mov	r2, r3
	blo	.LBB0_27
@ %bb.28:
	add.w	r1, r11, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r7, #91
	ldr.w	r8, [sp, #12]                   @ 4-byte Reload
	movs	r1, #0
	movs	r2, #0
	mov.w	r12, #0
	mov.w	lr, #-858993460
	mov	r0, r8
	@APP
	svc	#0
	@NO_APP
	movs	r1, #10
	strb.w	r1, [sp, #175]
	rsbs	r1, r0, #0
	asrs	r2, r1, #31
	movs	r0, #0
.LBB0_29:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r1, #1
	add.w	r6, r11, r0
	orr.w	r7, r7, r2, lsl #31
	subs	r0, #1
	adds.w	r5, r7, r2, lsr #1
	adc	r5, r5, #0
	umull	r4, r3, r5, r9
	bic	r4, r3, #3
	add.w	r3, r4, r3, lsr #2
	lsr.w	r4, r2, #1
	subs	r3, r5, r3
	subs	r3, r7, r3
	umull	r7, r5, r3, r9
	sbc	r4, r4, #0
	mla	r3, r3, lr, r5
	add.w	r5, r7, r7, lsl #2
	sub.w	r5, r1, r5, lsl #1
	rsbs.w	r1, r1, #9
	sbcs.w	r1, r12, r2
	mla	r3, r4, r9, r3
	orr	r5, r5, #48
	mov	r1, r7
	strb	r5, [r6, #22]
	mov	r2, r3
	blo	.LBB0_29
@ %bb.30:
	add.w	r1, r11, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r7, #125
	mov.w	r1, #4096
	movs	r2, #1
	mov	r0, r8
	@APP
	svc	#0
	@NO_APP
	movs	r1, #10
	asr.w	r3, r0, #31
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r2, #0
	strb.w	r1, [sp, #175]
.LBB0_31:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r0, #1
	add.w	r6, r11, r2
	orr.w	r7, r7, r3, lsl #31
	subs	r2, #1
	adds.w	r5, r7, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r9
	bic	r4, r1, #3
	add.w	r1, r4, r1, lsr #2
	lsr.w	r4, r3, #1
	subs	r1, r5, r1
	subs	r1, r7, r1
	umull	r7, r5, r1, r9
	sbc	r4, r4, #0
	mla	r1, r1, lr, r5
	add.w	r5, r7, r7, lsl #2
	sub.w	r5, r0, r5, lsl #1
	rsbs.w	r0, r0, #9
	sbcs.w	r0, r12, r3
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	mov	r0, r7
	strb	r5, [r6, #22]
	mov	r3, r1
	blo	.LBB0_31
@ %bb.32:
	add.w	r0, r11, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r7, #125
	mov.w	r1, #4096
	movs	r2, #3
	mov	r0, r8
	@APP
	svc	#0
	@NO_APP
	movs	r1, #10
	asr.w	r3, r0, #31
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r2, #0
	strb.w	r1, [sp, #175]
.LBB0_33:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r0, #1
	add.w	r6, r11, r2
	orr.w	r7, r7, r3, lsl #31
	subs	r2, #1
	adds.w	r5, r7, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r9
	bic	r4, r1, #3
	add.w	r1, r4, r1, lsr #2
	lsr.w	r4, r3, #1
	subs	r1, r5, r1
	subs	r1, r7, r1
	umull	r7, r5, r1, r9
	sbc	r4, r4, #0
	mla	r1, r1, lr, r5
	add.w	r5, r7, r7, lsl #2
	sub.w	r5, r0, r5, lsl #1
	rsbs.w	r0, r0, #9
	sbcs.w	r0, r12, r3
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	mov	r0, r7
	strb	r5, [r6, #22]
	mov	r3, r1
	blo	.LBB0_33
@ %bb.34:
	add.w	r0, r11, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r7, #45
	movs	r1, #0
	movs	r2, #0
	movs	r0, #0
	@APP
	svc	#0
	@NO_APP
	mov	r12, r0
	mov	r1, r12
	movs	r0, #10
	bfc	r1, #12, #20
	strb.w	r0, [sp, #175]
	mov.w	lr, #0
	mov.w	r8, #-858993460
	movs	r0, #0
	movs	r5, #0
.LBB0_35:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r1, #1
	add.w	r2, r11, r0
	orr.w	r7, r7, r5, lsl #31
	subs	r0, #1
	adds.w	r4, r7, r5, lsr #1
	adc	r4, r4, #0
	umull	r3, r6, r4, r9
	bic	r3, r6, #3
	add.w	r3, r3, r6, lsr #2
	subs	r3, r4, r3
	subs	r3, r7, r3
	lsr.w	r7, r5, #1
	umull	r4, r6, r3, r9
	sbc	r7, r7, #0
	mla	r3, r3, r8, r6
	add.w	r6, r4, r4, lsl #2
	sub.w	r6, r1, r6, lsl #1
	rsbs.w	r1, r1, #9
	sbcs.w	r1, lr, r5
	mla	r3, r7, r9, r3
	orr	r6, r6, #48
	mov	r1, r4
	strb	r6, [r2, #22]
	mov	r5, r3
	blo	.LBB0_35
@ %bb.36:
	add.w	r1, r11, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movw	r0, #10000
	add	r0, r12
	movs	r7, #45
	movs	r1, #0
	movs	r2, #0
	@APP
	svc	#0
	@NO_APP
	movs	r1, #10
	mov.w	lr, #0
	strb.w	r1, [sp, #175]
	sub.w	r1, r0, r12
	asrs	r2, r1, #31
	mov.w	r8, #-858993460
	movs	r0, #0
.LBB0_37:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r3, r1, #1
	add.w	r5, r11, r0
	orr.w	r3, r3, r2, lsl #31
	subs	r0, #1
	adds.w	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r4, r6, r7, r9
	bic	r4, r6, #3
	add.w	r4, r4, r6, lsr #2
	subs	r4, r7, r4
	lsr.w	r7, r2, #1
	subs	r3, r3, r4
	umull	r4, r6, r3, r9
	sbc	r7, r7, #0
	mla	r3, r3, r8, r6
	add.w	r6, r4, r4, lsl #2
	sub.w	r6, r1, r6, lsl #1
	rsbs.w	r1, r1, #9
	sbcs.w	r1, lr, r2
	mla	r3, r7, r9, r3
	orr	r6, r6, #48
	mov	r1, r4
	strb	r6, [r5, #22]
	mov	r2, r3
	blo	.LBB0_37
@ %bb.38:
	add.w	r1, r11, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #0
	movw	r1, #10000
	mov	r2, r12
.LBB0_39:                               @ =>This Inner Loop Header: Depth=1
	ldrb	r3, [r2], #1
	rsb	r0, r0, r0, lsl #5
	subs	r1, #1
	add	r0, r3
	bne	.LBB0_39
@ %bb.40:
	movs	r1, #10
	mov.w	lr, #0
	mov.w	r8, #-858993460
	movs	r2, #0
	movs	r5, #0
	strb.w	r1, [sp, #175]
.LBB0_41:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r3, r0, #1
	add.w	r6, r11, r2
	orr.w	r3, r3, r5, lsl #31
	subs	r2, #1
	adds.w	r7, r3, r5, lsr #1
	adc	r7, r7, #0
	umull	r4, r1, r7, r9
	bic	r4, r1, #3
	add.w	r1, r4, r1, lsr #2
	subs	r1, r7, r1
	lsr.w	r7, r5, #1
	subs	r1, r3, r1
	umull	r3, r4, r1, r9
	sbc	r7, r7, #0
	mla	r1, r1, r8, r4
	add.w	r4, r3, r3, lsl #2
	sub.w	r4, r0, r4, lsl #1
	rsbs.w	r0, r0, #9
	sbcs.w	r0, lr, r5
	mla	r1, r7, r9, r1
	orr	r4, r4, #48
	mov	r0, r3
	strb	r4, [r6, #22]
	mov	r5, r1
	blo	.LBB0_41
@ %bb.42:
	adr.w	r0, .LCPI0_0
	vmov.i8	q9, #0x7
	vld1.64	{d16, d17}, [r0:128]
	add.w	r0, r11, r2
	vmov.i8	q10, #0x20
	add.w	r1, r0, #23
	rsb.w	r2, r2, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #0
.LBB0_43:                               @ =>This Inner Loop Header: Depth=1
	vmov.i8	q11, #0x3
	add.w	r1, r12, r0
	vmov.i8	q12, #0x73
	adds	r0, #32
	vmla.i8	q11, q8, q9
	cmp.w	r0, #9984
	vmla.i8	q12, q8, q9
	vadd.i8	q8, q8, q10
	vst1.8	{d22, d23}, [r1]!
	vst1.8	{d24, d25}, [r1]
	bne	.LBB0_43
@ %bb.44:
	vldr	d16, .LCPI0_18
	add.w	r0, r12, #9984
	vldr	d17, .LCPI0_19
	movw	r1, #10000
	mov	r2, r12
	vst1.8	{d16}, [r0]!
	vst1.8	{d17}, [r0]
	movs	r0, #0
	b	.LBB0_47
	.p2align	3
@ %bb.45:
.LCPI0_18:
	.byte	3                               @ 0x3
	.byte	10                              @ 0xa
	.byte	17                              @ 0x11
	.byte	24                              @ 0x18
	.byte	31                              @ 0x1f
	.byte	38                              @ 0x26
	.byte	45                              @ 0x2d
	.byte	52                              @ 0x34
	.p2align	3
@ %bb.46:
.LCPI0_19:
	.byte	59                              @ 0x3b
	.byte	66                              @ 0x42
	.byte	73                              @ 0x49
	.byte	80                              @ 0x50
	.byte	87                              @ 0x57
	.byte	94                              @ 0x5e
	.byte	101                             @ 0x65
	.byte	108                             @ 0x6c
	.p2align	1
.LBB0_47:                               @ =>This Inner Loop Header: Depth=1
	ldrb	r3, [r2], #1
	rsb	r0, r0, r0, lsl #5
	subs	r1, #1
	add	r0, r3
	bne	.LBB0_47
@ %bb.48:
	movs	r1, #10
	mov.w	lr, #0
	mov.w	r8, #-858993460
	movs	r2, #0
	movs	r5, #0
	strb.w	r1, [sp, #175]
.LBB0_49:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r3, r0, #1
	add.w	r6, r11, r2
	orr.w	r3, r3, r5, lsl #31
	subs	r2, #1
	adds.w	r7, r3, r5, lsr #1
	adc	r7, r7, #0
	umull	r4, r1, r7, r9
	bic	r4, r1, #3
	add.w	r1, r4, r1, lsr #2
	subs	r1, r7, r1
	lsr.w	r7, r5, #1
	subs	r1, r3, r1
	umull	r3, r4, r1, r9
	sbc	r7, r7, #0
	mla	r1, r1, r8, r4
	add.w	r4, r3, r3, lsl #2
	sub.w	r4, r0, r4, lsl #1
	rsbs.w	r0, r0, #9
	sbcs.w	r0, lr, r5
	mla	r1, r7, r9, r1
	orr	r4, r4, #48
	mov	r0, r3
	strb	r4, [r6, #22]
	mov	r5, r1
	blo	.LBB0_49
@ %bb.50:
	add.w	r0, r11, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movw	r0, #5000
	add	r0, r12
	movs	r7, #45
	movs	r1, #0
	movs	r2, #0
	@APP
	svc	#0
	@NO_APP
	movs	r1, #10
	mov.w	lr, #0
	strb.w	r1, [sp, #175]
	sub.w	r1, r0, r12
	asrs	r2, r1, #31
	mov.w	r8, #-858993460
	movs	r0, #0
.LBB0_51:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r3, r1, #1
	add.w	r5, r11, r0
	orr.w	r3, r3, r2, lsl #31
	subs	r0, #1
	adds.w	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r4, r6, r7, r9
	bic	r4, r6, #3
	add.w	r4, r4, r6, lsr #2
	subs	r4, r7, r4
	lsr.w	r7, r2, #1
	subs	r3, r3, r4
	umull	r4, r6, r3, r9
	sbc	r7, r7, #0
	mla	r3, r3, r8, r6
	add.w	r6, r4, r4, lsl #2
	sub.w	r6, r1, r6, lsl #1
	rsbs.w	r1, r1, #9
	sbcs.w	r1, lr, r2
	mla	r3, r7, r9, r3
	orr	r6, r6, #48
	mov	r1, r4
	strb	r6, [r5, #22]
	mov	r2, r3
	blo	.LBB0_51
@ %bb.52:
	add.w	r1, r11, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movw	r0, #20000
	add	r0, r12
	movs	r7, #45
	movs	r1, #0
	movs	r2, #0
	@APP
	svc	#0
	@NO_APP
	movs	r1, #10
	mov.w	lr, #0
	strb.w	r1, [sp, #175]
	sub.w	r1, r0, r12
	asrs	r2, r1, #31
	mov.w	r8, #-858993460
	movs	r0, #0
.LBB0_53:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r3, r1, #1
	add.w	r5, r11, r0
	orr.w	r3, r3, r2, lsl #31
	subs	r0, #1
	adds.w	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r4, r6, r7, r9
	bic	r4, r6, #3
	add.w	r4, r4, r6, lsr #2
	subs	r4, r7, r4
	lsr.w	r7, r2, #1
	subs	r3, r3, r4
	umull	r4, r6, r3, r9
	sbc	r7, r7, #0
	mla	r3, r3, r8, r6
	add.w	r6, r4, r4, lsl #2
	sub.w	r6, r1, r6, lsl #1
	rsbs.w	r1, r1, #9
	sbcs.w	r1, lr, r2
	mla	r3, r7, r9, r3
	orr	r6, r6, #48
	mov	r1, r4
	strb	r6, [r5, #22]
	mov	r2, r3
	blo	.LBB0_53
@ %bb.54:
	add.w	r1, r11, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #0
	movw	r1, #5000
	mov	r2, r12
.LBB0_55:                               @ =>This Inner Loop Header: Depth=1
	ldrb	r3, [r2], #1
	rsb	r0, r0, r0, lsl #5
	subs	r1, #1
	add	r0, r3
	bne	.LBB0_55
@ %bb.56:
	movs	r1, #10
	mov.w	lr, #0
	mov.w	r8, #-858993460
	movs	r2, #0
	movs	r5, #0
	strb.w	r1, [sp, #175]
.LBB0_57:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r3, r0, #1
	add.w	r6, r11, r2
	orr.w	r3, r3, r5, lsl #31
	subs	r2, #1
	adds.w	r7, r3, r5, lsr #1
	adc	r7, r7, #0
	umull	r4, r1, r7, r9
	bic	r4, r1, #3
	add.w	r1, r4, r1, lsr #2
	subs	r1, r7, r1
	lsr.w	r7, r5, #1
	subs	r1, r3, r1
	umull	r3, r4, r1, r9
	sbc	r7, r7, #0
	mla	r1, r1, r8, r4
	add.w	r4, r3, r3, lsl #2
	sub.w	r4, r0, r4, lsl #1
	rsbs.w	r0, r0, #9
	sbcs.w	r0, lr, r5
	mla	r1, r7, r9, r1
	orr	r4, r4, #48
	mov	r0, r3
	strb	r4, [r6, #22]
	mov	r5, r1
	blo	.LBB0_57
@ %bb.58:
	add.w	r0, r11, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	add.w	r1, r12, #8192
	movs	r0, #0
	movw	r2, #11808
.LBB0_59:                               @ =>This Inner Loop Header: Depth=1
	ldrb	r3, [r1], #1
	rsb	r0, r0, r0, lsl #5
	subs	r2, #1
	add	r0, r3
	bne	.LBB0_59
@ %bb.60:
	movs	r1, #10
	mov.w	lr, #0
	mov.w	r8, #-858993460
	movs	r2, #0
	movs	r5, #0
	strb.w	r1, [sp, #175]
.LBB0_61:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r3, r0, #1
	add.w	r6, r11, r2
	orr.w	r3, r3, r5, lsl #31
	subs	r2, #1
	adds.w	r7, r3, r5, lsr #1
	adc	r7, r7, #0
	umull	r4, r1, r7, r9
	bic	r4, r1, #3
	add.w	r1, r4, r1, lsr #2
	subs	r1, r7, r1
	lsr.w	r7, r5, #1
	subs	r1, r3, r1
	umull	r3, r4, r1, r9
	sbc	r7, r7, #0
	mla	r1, r1, r8, r4
	add.w	r4, r3, r3, lsl #2
	sub.w	r4, r0, r4, lsl #1
	rsbs.w	r0, r0, #9
	sbcs.w	r0, lr, r5
	mla	r1, r7, r9, r1
	orr	r4, r4, #48
	mov	r0, r3
	strb	r4, [r6, #22]
	mov	r5, r1
	blo	.LBB0_61
@ %bb.62:
	add.w	r0, r11, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r7, #45
	movs	r1, #0
	movs	r2, #0
	mov.w	r0, #4096
	@APP
	svc	#0
	@NO_APP
	movs	r1, #10
	strb.w	r1, [sp, #175]
	sub.w	r1, r0, r12
	mov.w	lr, #0
	asrs	r2, r1, #31
	mov.w	r8, #-858993460
	movs	r0, #0
.LBB0_63:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r3, r1, #1
	add.w	r5, r11, r0
	orr.w	r3, r3, r2, lsl #31
	subs	r0, #1
	adds.w	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r4, r6, r7, r9
	bic	r4, r6, #3
	add.w	r4, r4, r6, lsr #2
	subs	r4, r7, r4
	lsr.w	r7, r2, #1
	subs	r3, r3, r4
	umull	r4, r6, r3, r9
	sbc	r7, r7, #0
	mla	r3, r3, r8, r6
	add.w	r6, r4, r4, lsl #2
	sub.w	r6, r1, r6, lsl #1
	rsbs.w	r1, r1, #9
	sbcs.w	r1, lr, r2
	mla	r3, r7, r9, r3
	orr	r6, r6, #48
	mov	r1, r4
	strb	r6, [r5, #22]
	mov	r2, r3
	blo	.LBB0_63
@ %bb.64:
	add.w	r1, r11, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r7, #45
	movs	r1, #0
	movs	r2, #0
	mov	r0, r12
	@APP
	svc	#0
	@NO_APP
	movs	r1, #10
	strb.w	r1, [sp, #175]
	sub.w	r1, r0, r12
	mov.w	lr, #0
	asrs	r2, r1, #31
	mov.w	r12, #-858993460
	movs	r0, #0
.LBB0_65:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r1, #1
	add.w	r3, r11, r0
	orr.w	r7, r7, r2, lsl #31
	subs	r0, #1
	adds.w	r5, r7, r2, lsr #1
	adc	r5, r5, #0
	umull	r4, r6, r5, r9
	bic	r4, r6, #3
	add.w	r6, r4, r6, lsr #2
	lsr.w	r4, r2, #1
	subs	r6, r5, r6
	subs	r7, r7, r6
	umull	r6, r5, r7, r9
	sbc	r4, r4, #0
	mla	r7, r7, r12, r5
	add.w	r5, r6, r6, lsl #2
	sub.w	r5, r1, r5, lsl #1
	rsbs.w	r1, r1, #9
	sbcs.w	r1, lr, r2
	mla	r4, r4, r9, r7
	orr	r5, r5, #48
	mov	r1, r6
	strb	r5, [r3, #22]
	mov	r2, r4
	blo	.LBB0_65
@ %bb.66:
	vmov.i32	q8, #0x0
	add.w	r1, r11, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, r11
	vmov.i32	q10, #0x7
	vst1.64	{d16, d17}, [r0]!
	movs	r3, #0
	vst1.64	{d16, d17}, [r0]
	adr.w	r0, .LCPI0_3
	vld1.64	{d16, d17}, [r0:128]
	adr.w	r0, .LCPI0_6
	vld1.64	{d18, d19}, [r0:128]
	adr.w	r0, .LCPI0_4
	vld1.64	{d24, d25}, [r0:128]
	adr.w	r0, .LCPI0_5
	vld1.64	{d26, d27}, [r0:128]
	movs	r7, #40
	vmov.i32	q11, #0x8
	movs	r5, #37
	vmov.i32	q14, #0x10
	mov.w	r9, #0
	mov.w	r10, #0
.LBB0_67:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_70 Depth 2
                                        @     Child Loop BB0_88 Depth 2
                                        @     Child Loop BB0_80 Depth 2
                                        @     Child Loop BB0_92 Depth 2
                                        @     Child Loop BB0_94 Depth 2
	add.w	r0, r10, r10, lsl #2
	and	r0, r0, #7
	str	r0, [sp, #144]                  @ 4-byte Spill
	ldr.w	r0, [r11, r0, lsl #2]
	cbz	r0, .LBB0_69
@ %bb.68:                               @   in Loop: Header=BB0_67 Depth=1
	ldr	r1, .LCPI0_20
.LPC0_0:
	add	r1, pc
	ldr	r2, [r1]
	str	r2, [r0, #-8]!
	str	r0, [r1]
.LBB0_69:                               @   in Loop: Header=BB0_67 Depth=1
	mul	r0, r10, r5
	uxth	r2, r3
	movw	r6, #8389
	str	r7, [sp, #148]                  @ 4-byte Spill
	lsrs	r2, r2, #2
	ldr	r4, .LCPI0_21
	muls	r2, r6, r2
	uxth	r1, r0
.LPC0_1:
	add	r4, pc
	lsr.w	r1, r1, #2
	mul	r1, r6, r1
	mov.w	r6, #500
	lsr.w	r1, r1, #20
	mls	r0, r1, r6, r0
	lsrs	r1, r2, #20
	mls	r1, r1, r6, r7
	adds	r0, #40
	uxth.w	lr, r0
	movw	r0, #65520
	and.w	r12, r1, r0
	movw	r0, #65528
	and.w	r2, r1, r0
	add.w	r0, lr, #15
	uxth.w	r11, r1
	and	r6, r0, #2032
.LBB0_70:                               @   Parent Loop BB0_67 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	mov	r0, r4
	ldr	r4, [r4]
	cbz	r4, .LBB0_73
@ %bb.71:                               @   in Loop: Header=BB0_70 Depth=2
	ldr	r1, [r4, #4]
	cmp	r1, r6
	blt	.LBB0_70
@ %bb.72:                               @   in Loop: Header=BB0_67 Depth=1
	ldr	r1, [r4], #8
	str	r1, [r0]
	b	.LBB0_75
.LBB0_73:                               @   in Loop: Header=BB0_67 Depth=1
	str	r2, [sp, #128]                  @ 4-byte Spill
	movs	r7, #45
	movs	r1, #0
	movs	r2, #0
	movs	r0, #0
	@APP
	svc	#0
	@NO_APP
	add.w	r8, r0, #8
	str	r0, [sp, #112]                  @ 4-byte Spill
	add.w	r5, r8, r6
	mov	r0, r5
	@APP
	svc	#0
	@NO_APP
	cmp	r5, r0
	ldr	r2, [sp, #128]                  @ 4-byte Reload
	mov.w	r4, #0
	mov.w	r5, #37
	bne	.LBB0_75
@ %bb.74:                               @   in Loop: Header=BB0_67 Depth=1
	ldr	r0, [sp, #112]                  @ 4-byte Reload
	mov	r4, r8
	str	r6, [r0, #4]
.LBB0_75:                               @   in Loop: Header=BB0_67 Depth=1
	ldr	r1, [sp, #144]                  @ 4-byte Reload
	add	r0, sp, #152
	cmp.w	lr, #8
	str.w	r4, [r0, r1, lsl #2]
	bhs	.LBB0_77
@ %bb.76:                               @   in Loop: Header=BB0_67 Depth=1
	movs	r0, #0
	ldr	r7, [sp, #148]                  @ 4-byte Reload
	b	.LBB0_91
.LBB0_77:                               @   in Loop: Header=BB0_67 Depth=1
	cmp.w	lr, #16
	bhs	.LBB0_87
@ %bb.78:                               @   in Loop: Header=BB0_67 Depth=1
	movs	r0, #0
	ldr	r7, [sp, #148]                  @ 4-byte Reload
.LBB0_79:                               @   in Loop: Header=BB0_67 Depth=1
	vdup.32	q0, r0
	subs	r1, r0, r2
	vorr	q15, q0, q8
	adds	r2, r4, r0
	vorr	q0, q0, q9
	bic	r0, lr, #7
	vdup.32	q1, r10
.LBB0_80:                               @   Parent Loop BB0_67 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	vorr	q2, q1, q1
	adds	r1, #8
	vmla.i32	q2, q15, q10
	vorr	q3, q1, q1
	vmla.i32	q3, q0, q10
	vmovn.i32	d5, q2
	vadd.i32	q15, q15, q11
	vadd.i32	q0, q0, q11
	vmovn.i32	d4, q3
	vmovn.i16	d4, q2
	vst1.8	{d4}, [r2]!
	bne	.LBB0_80
@ %bb.81:                               @   in Loop: Header=BB0_67 Depth=1
	cmp	r0, lr
	bne	.LBB0_91
	b	.LBB0_93
	.p2align	4
@ %bb.82:
.LCPI0_17:
	.byte	0                               @ 0x0
	.byte	1                               @ 0x1
	.byte	2                               @ 0x2
	.byte	3                               @ 0x3
	.byte	4                               @ 0x4
	.byte	5                               @ 0x5
	.byte	6                               @ 0x6
	.byte	7                               @ 0x7
	.byte	8                               @ 0x8
	.byte	9                               @ 0x9
	.byte	10                              @ 0xa
	.byte	11                              @ 0xb
	.byte	12                              @ 0xc
	.byte	13                              @ 0xd
	.byte	14                              @ 0xe
	.byte	15                              @ 0xf
	.p2align	2
@ %bb.83:
.LCPI0_20:
	.long	unused-(.LPC0_0+4)
	.p2align	2
@ %bb.84:
.LCPI0_21:
	.long	unused-(.LPC0_1+4)
	.p2align	3
@ %bb.85:
.LCPI0_22:
	.short	160                             @ 0xa0
	.short	167                             @ 0xa7
	.short	174                             @ 0xae
	.short	181                             @ 0xb5
	.p2align	3
@ %bb.86:
.LCPI0_23:
	.byte	32                              @ 0x20
	.byte	39                              @ 0x27
	.byte	46                              @ 0x2e
	.byte	53                              @ 0x35
	.byte	60                              @ 0x3c
	.byte	67                              @ 0x43
	.byte	74                              @ 0x4a
	.byte	81                              @ 0x51
	.p2align	1
.LBB0_87:                               @   in Loop: Header=BB0_67 Depth=1
	vorr	q0, q9, q9
	bic	r0, lr, #15
	vorr	q1, q8, q8
	mov	r1, r4
	vorr	q2, q13, q13
	vorr	q3, q12, q12
	vdup.32	q15, r10
.LBB0_88:                               @   Parent Loop BB0_67 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	vorr	q4, q15, q15
	subs.w	r12, r12, #16
	vmla.i32	q4, q1, q10
	vorr	q5, q15, q15
	vorr	q6, q15, q15
	vorr	q7, q15, q15
	vmla.i32	q5, q0, q10
	vmla.i32	q6, q2, q10
	vmla.i32	q7, q3, q10
	vmovn.i32	d9, q4
	vmovn.i32	d8, q5
	vmovn.i32	d10, q6
	vadd.i32	q1, q1, q14
	vmovn.i16	d8, q4
	vmovn.i32	d11, q7
	vadd.i32	q0, q0, q14
	vadd.i32	q2, q2, q14
	vmovn.i16	d9, q5
	vadd.i32	q3, q3, q14
	vst1.8	{d8, d9}, [r1]!
	bne	.LBB0_88
@ %bb.89:                               @   in Loop: Header=BB0_67 Depth=1
	ldr	r7, [sp, #148]                  @ 4-byte Reload
	cmp	r0, lr
	beq	.LBB0_93
@ %bb.90:                               @   in Loop: Header=BB0_67 Depth=1
	lsls.w	r1, lr, #28
	bmi.w	.LBB0_79
.LBB0_91:                               @   in Loop: Header=BB0_67 Depth=1
	adds	r1, r4, r0
	sub.w	r2, r0, r11
	rsb	r0, r0, r0, lsl #3
	add	r0, r10
.LBB0_92:                               @   Parent Loop BB0_67 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	strb	r0, [r1], #1
	adds	r0, #7
	adds	r2, #1
	blo	.LBB0_92
.LBB0_93:                               @   in Loop: Header=BB0_67 Depth=1
	movs	r0, #0
.LBB0_94:                               @   Parent Loop BB0_67 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrb	r1, [r4], #1
	rsb	r0, r0, r0, lsl #5
	subs.w	r11, r11, #1
	add	r0, r1
	bne	.LBB0_94
@ %bb.95:                               @   in Loop: Header=BB0_67 Depth=1
	add.w	r10, r10, #1
	add	r9, r0
	adds	r3, #37
	adds	r7, #37
	cmp.w	r10, #400
	add.w	r11, sp, #152
	bne.w	.LBB0_67
@ %bb.96:
	movw	r1, #52429
	movs	r0, #10
	strb.w	r0, [sp, #207]
	movs	r0, #0
	mov.w	r12, #-858993460
	add.w	lr, sp, #184
	movs	r3, #0
	movt	r1, #52428
.LBB0_97:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r9, #1
	add.w	r2, lr, r0
	orr.w	r7, r7, r3, lsl #31
	subs	r0, #1
	adds.w	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r1
	bic	r5, r4, #3
	add.w	r5, r5, r4, lsr #2
	lsr.w	r4, r3, #1
	subs	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r1
	sbc	r4, r4, #0
	mla	r7, r7, r12, r5
	add.w	r5, r6, r6, lsl #2
	sub.w	r5, r9, r5, lsl #1
	mla	r7, r4, r1, r7
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	subs.w	r2, r9, #10
	sbcs	r2, r3, #0
	mov	r9, r6
	mov	r3, r7
	bhs	.LBB0_97
@ %bb.98:
	add.w	r1, lr, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	add.w	r0, r11, #23
	str	r0, [sp, #144]                  @ 4-byte Spill
	adr.w	r0, .LCPI0_8
	vld1.64	{d16, d17}, [r0:128]
	add.w	lr, sp, #128
	adr.w	r0, .LCPI0_9
	vmov.i32	q4, #0x7
	vmov.i32	q7, #0x10
	mov.w	r8, #0
	mov.w	r11, #-858993460
	mov.w	r9, #0
	mov.w	r10, #0
	vstmia	lr, {d16, d17}                  @ 16-byte Spill
	add.w	lr, sp, #112
	vld1.64	{d16, d17}, [r0:128]
	adr.w	r0, .LCPI0_10
	vstmia	lr, {d16, d17}                  @ 16-byte Spill
	add.w	lr, sp, #96
	vld1.64	{d16, d17}, [r0:128]
	adr.w	r0, .LCPI0_11
	vstmia	lr, {d16, d17}                  @ 16-byte Spill
	add.w	lr, sp, #80
	vld1.64	{d16, d17}, [r0:128]
	adr.w	r0, .LCPI0_12
	vstmia	lr, {d16, d17}                  @ 16-byte Spill
	add.w	lr, sp, #64
	vld1.64	{d16, d17}, [r0:128]
	adr.w	r0, .LCPI0_4
	vstmia	lr, {d16, d17}                  @ 16-byte Spill
	add.w	lr, sp, #48
	vld1.64	{d16, d17}, [r0:128]
	adr.w	r0, .LCPI0_5
	vstmia	lr, {d16, d17}                  @ 16-byte Spill
	add.w	lr, sp, #32
	vld1.64	{d16, d17}, [r0:128]
	adr.w	r0, .LCPI0_13
	vstmia	lr, {d16, d17}                  @ 16-byte Spill
	add.w	lr, sp, #16
	vld1.64	{d16, d17}, [r0:128]
	adr.w	r0, .LCPI0_3
	vld1.64	{d10, d11}, [r0:128]
	adr.w	r0, .LCPI0_6
	vld1.64	{d12, d13}, [r0:128]
	vstmia	lr, {d16, d17}                  @ 16-byte Spill
.LBB0_99:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_100 Depth 2
                                        @     Child Loop BB0_102 Depth 2
                                        @     Child Loop BB0_104 Depth 2
                                        @     Child Loop BB0_106 Depth 2
                                        @     Child Loop BB0_108 Depth 2
	movw	r2, #34464
	mov.w	r0, #-1
	movs	r1, #33
	movt	r2, #1
	strd	r1, r0, [sp]
	movs	r0, #192
	movs	r1, #0
	movs	r3, #3
	movs	r4, #0
	bl	sys6
	movs	r3, #0
.LBB0_100:                              @   Parent Loop BB0_99 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrb	r1, [r0, r4]
	rsb	r2, r3, r3, lsl #5
	adds	r4, #1
	cmp	r4, #100
	add.w	r3, r2, r1
	bne	.LBB0_100
@ %bb.101:                              @   in Loop: Header=BB0_99 Depth=1
	movw	r1, #33464
	movs	r2, #0
	movt	r1, #1
	movs	r6, #0
	add	r1, r0
.LBB0_102:                              @   Parent Loop BB0_99 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrb	r7, [r1, r2]
	rsb	r6, r6, r6, lsl #5
	adds	r2, #1
	cmp.w	r2, #1000
	add	r6, r7
	bne	.LBB0_102
@ %bb.103:                              @   in Loop: Header=BB0_99 Depth=1
	vdup.16	d16, r10
	add.w	lr, sp, #80
	mov	r2, r0
	vldr	d17, .LCPI0_22
	vadd.i16	d18, d16, d17
	vdup.32	q8, r10
	vmovn.i32	d20, q8
	vuzp.8	d18, d19
	vorr	d21, d20, d20
	vmovn.i16	d20, q10
	vorr	d21, d20, d20
	vldmia	lr, {d22, d23}                  @ 16-byte Reload
	add.w	lr, sp, #96
	vldmia	lr, {d24, d25}                  @ 16-byte Reload
	add.w	lr, sp, #112
	vldmia	lr, {d26, d27}                  @ 16-byte Reload
	add.w	lr, sp, #128
	vldmia	lr, {d28, d29}                  @ 16-byte Reload
	add.w	lr, sp, #64
	vldmia	lr, {d30, d31}                  @ 16-byte Reload
	add.w	lr, sp, #16
	vadd.i8	q15, q10, q15
	vadd.i8	q11, q10, q11
	vadd.i8	q12, q10, q12
	vadd.i8	q13, q10, q13
	vadd.i8	q14, q10, q14
	vst1.8	{d30, d31}, [r2]!
	vldmia	lr, {d0, d1}                    @ 16-byte Reload
	add.w	lr, sp, #32
	vadd.i8	q10, q10, q0
	vst1.8	{d20, d21}, [r2]!
	vst1.8	{d28, d29}, [r2]!
	vst1.8	{d26, d27}, [r2]!
	vst1.8	{d24, d25}, [r2]!
	vst1.8	{d22, d23}, [r2]!
	vst1.32	{d18[0]}, [r2]
	movs	r2, #0
	vorr	q9, q6, q6
	vorr	q10, q5, q5
	vldmia	lr, {d22, d23}                  @ 16-byte Reload
	add.w	lr, sp, #48
	vldmia	lr, {d24, d25}                  @ 16-byte Reload
.LBB0_104:                              @   Parent Loop BB0_99 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	vorr	q13, q8, q8
	adds	r7, r1, r2
	vmla.i32	q13, q10, q4
	adds	r2, #16
	cmp.w	r2, #992
	vorr	q14, q8, q8
	vorr	q15, q8, q8
	vorr	q0, q8, q8
	vmla.i32	q14, q9, q4
	vmla.i32	q15, q11, q4
	vmla.i32	q0, q12, q4
	vmovn.i32	d27, q13
	vmovn.i32	d26, q14
	vmovn.i32	d28, q15
	vadd.i32	q10, q10, q7
	vmovn.i16	d26, q13
	vmovn.i32	d29, q0
	vadd.i32	q9, q9, q7
	vadd.i32	q11, q11, q7
	vmovn.i16	d27, q14
	vadd.i32	q12, q12, q7
	vst1.8	{d26, d27}, [r7]
	bne	.LBB0_104
@ %bb.105:                              @   in Loop: Header=BB0_99 Depth=1
	vdup.8	d16, r10
	movw	r1, #34456
	movt	r1, #1
	movw	r2, #34464
	add	r1, r0
	mov.w	lr, #0
	vldr	d17, .LCPI0_23
	movt	r2, #1
	vadd.i8	d16, d16, d17
	vst1.8	{d16}, [r1]
	mov	r1, r0
.LBB0_106:                              @   Parent Loop BB0_99 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrb	r7, [r1], #1
	rsb	r5, lr, lr, lsl #5
	subs	r2, #1
	add.w	lr, r5, r7
	bne	.LBB0_106
@ %bb.107:                              @   in Loop: Header=BB0_99 Depth=1
	movw	r1, #34464
	movs	r7, #91
	movt	r1, #1
	movs	r2, #0
	@APP
	svc	#0
	@NO_APP
	add.w	r2, r3, r9
	movw	r9, #52429
	movs	r1, #10
	add	r2, r6
	strb.w	r1, [sp, #175]
	movs	r5, #0
	asr.w	r1, r0, #31
	movt	r9, #52428
	add.w	r12, sp, #152
	str	r2, [sp, #148]                  @ 4-byte Spill
.LBB0_108:                              @   Parent Loop BB0_99 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	lsr.w	r2, r0, #1
	add.w	r4, r12, r5
	orr.w	r2, r2, r1, lsl #31
	subs	r5, #1
	adds.w	r7, r2, r1, lsr #1
	adc	r7, r7, #0
	umull	r6, r3, r7, r9
	bic	r6, r3, #3
	add.w	r3, r6, r3, lsr #2
	lsr.w	r6, r1, #1
	subs	r3, r7, r3
	subs	r2, r2, r3
	umull	r3, r7, r2, r9
	sbc	r6, r6, #0
	mla	r2, r2, r11, r7
	add.w	r7, r3, r3, lsl #2
	sub.w	r7, r0, r7, lsl #1
	rsbs.w	r0, r0, #9
	sbcs.w	r0, r8, r1
	mla	r2, r6, r9, r2
	orr	r7, r7, #48
	mov	r0, r3
	strb	r7, [r4, #22]
	mov	r1, r2
	blo	.LBB0_108
@ %bb.109:                              @   in Loop: Header=BB0_99 Depth=1
	ldr	r0, [sp, #144]                  @ 4-byte Reload
	rsb.w	r2, r5, #1
	movs	r7, #4
	add.w	r10, r10, #1
	adds	r1, r0, r5
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	cmp.w	r10, #40
	ldr	r0, [sp, #148]                  @ 4-byte Reload
	add.w	r9, r0, lr
	bne.w	.LBB0_99
@ %bb.110:
	movw	r1, #52429
	movs	r0, #10
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r2, #0
	movs	r3, #0
	movt	r1, #52428
	add.w	r11, sp, #152
	strb.w	r0, [sp, #175]
.LBB0_111:                              @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r9, #1
	add.w	r0, r11, r2
	orr.w	r7, r7, r3, lsl #31
	subs	r2, #1
	adds.w	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r1
	bic	r5, r4, #3
	add.w	r5, r5, r4, lsr #2
	lsr.w	r4, r3, #1
	subs	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r1
	sbc	r4, r4, #0
	mla	r7, r7, lr, r5
	add.w	r5, r6, r6, lsl #2
	sub.w	r5, r9, r5, lsl #1
	mla	r7, r4, r1, r7
	orr	r5, r5, #48
	strb	r5, [r0, #22]
	rsbs.w	r0, r9, #9
	sbcs.w	r0, r12, r3
	mov	r9, r6
	mov	r3, r7
	blo	.LBB0_111
@ %bb.112:
	add.w	r0, r11, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov.w	r0, #-1
	movs	r1, #34
	mov.w	r2, #8192
	strd	r1, r0, [sp]
	movs	r0, #192
	movs	r1, #0
	movs	r3, #3
	movs	r4, #0
	bl	sys6
	mov	r1, r0
	adr	r0, .LCPI0_0
	vld1.64	{d16, d17}, [r0:128]
	vmov.i8	q9, #0x7
	vmov.i8	q10, #0x20
.LBB0_113:                              @ =>This Inner Loop Header: Depth=1
	vmov.i8	q11, #0x9
	adds	r0, r1, r4
	vmov.i8	q12, #0x79
	adds	r4, #32
	vmla.i8	q11, q8, q9
	cmp.w	r4, #8192
	vmla.i8	q12, q8, q9
	vadd.i8	q8, q8, q10
	vst1.8	{d22, d23}, [r0]!
	vst1.8	{d24, d25}, [r0]
	bne	.LBB0_113
@ %bb.114:
	movw	r9, #52429
	movs	r0, #0
	movs	r4, #0
	movt	r9, #52428
.LBB0_115:                              @ =>This Inner Loop Header: Depth=1
	ldrb	r2, [r1, r0]
	rsb	r3, r4, r4, lsl #5
	adds	r0, #1
	cmp.w	r0, #8192
	add.w	r4, r3, r2
	bne	.LBB0_115
@ %bb.116:
	movs	r6, #0
	movs	r0, #1
	strd	r0, r6, [sp]
	movs	r0, #163
	mov.w	r2, #8192
	mov.w	r3, #81920
	bl	sys6
	mov	r8, r0
	movs	r0, #0
.LBB0_117:                              @ =>This Inner Loop Header: Depth=1
	ldrb.w	r1, [r8, r6]
	rsb	r0, r0, r0, lsl #5
	adds	r6, #1
	cmp.w	r6, #8192
	add	r0, r1
	bne	.LBB0_117
@ %bb.118:
	subs	r0, r0, r4
	movs	r1, #10
	clz	r0, r0
	strb.w	r1, [sp, #175]
	lsr.w	r0, r0, #5
	add.w	r1, r11, #22
	adds	r0, #48
	movs	r7, #4
	strb.w	r0, [sp, #174]
	movs	r2, #2
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #0
	mov.w	r1, #8192
.LBB0_119:                              @ =>This Inner Loop Header: Depth=1
	ldrb.w	r2, [r8, r1]
	rsb	r0, r0, r0, lsl #5
	adds	r1, #1
	cmp.w	r1, #81920
	add	r0, r2
	bne	.LBB0_119
@ %bb.120:
	movs	r1, #10
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r2, #0
	movs	r6, #0
	strb.w	r1, [sp, #175]
.LBB0_121:                              @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r0, #1
	add.w	r5, r11, r2
	orr.w	r7, r7, r6, lsl #31
	subs	r2, #1
	adds.w	r4, r7, r6, lsr #1
	adc	r4, r4, #0
	umull	r1, r3, r4, r9
	bic	r1, r3, #3
	add.w	r1, r1, r3, lsr #2
	subs	r1, r4, r1
	subs	r1, r7, r1
	lsr.w	r7, r6, #1
	umull	r3, r4, r1, r9
	sbc	r7, r7, #0
	mla	r1, r1, lr, r4
	add.w	r4, r3, r3, lsl #2
	sub.w	r4, r0, r4, lsl #1
	rsbs.w	r0, r0, #9
	sbcs.w	r0, r12, r6
	mla	r1, r7, r9, r1
	orr	r4, r4, #48
	mov	r0, r3
	strb	r4, [r5, #22]
	mov	r6, r1
	blo	.LBB0_121
@ %bb.122:
	add.w	r0, r11, r2
	mov	r10, r9
	add.w	r1, r0, #23
	rsb.w	r2, r2, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov.w	r9, #0
	movs	r0, #163
	mov	r1, r8
	mov.w	r2, #81920
	mov.w	r3, #4096
	strd	r9, r9, [sp]
	bl	sys6
	movs	r1, #10
	mov.w	r12, #-858993460
	strb.w	r1, [sp, #175]
	sub.w	r1, r0, r8
	asrs	r2, r1, #31
	movs	r0, #0
.LBB0_123:                              @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r1, #1
	add.w	r3, r11, r0
	orr.w	r7, r7, r2, lsl #31
	subs	r0, #1
	adds.w	r6, r7, r2, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r10
	bic	r5, r4, #3
	add.w	r5, r5, r4, lsr #2
	lsr.w	r4, r2, #1
	subs	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r10
	sbc	r4, r4, #0
	mla	r7, r7, r12, r5
	add.w	r5, r6, r6, lsl #2
	sub.w	r5, r1, r5, lsl #1
	rsbs.w	r1, r1, #9
	sbcs.w	r1, r9, r2
	mla	r7, r4, r10, r7
	orr	r5, r5, #48
	mov	r1, r6
	strb	r5, [r3, #22]
	mov	r2, r7
	blo	.LBB0_123
@ %bb.124:
	add.w	r1, r11, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r1, #0
	movs	r0, #0
.LBB0_125:                              @ =>This Inner Loop Header: Depth=1
	ldrb.w	r2, [r8, r1]
	rsb	r0, r0, r0, lsl #5
	adds	r1, #1
	cmp.w	r1, #4096
	add	r0, r2
	bne	.LBB0_125
@ %bb.126:
	ldr.w	r9, [sp, #12]                   @ 4-byte Reload
	movw	r8, #52429
	movs	r1, #10
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r2, #0
	movs	r6, #0
	movt	r8, #52428
	strb.w	r1, [sp, #175]
.LBB0_127:                              @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r0, #1
	add.w	r3, r11, r2
	orr.w	r7, r7, r6, lsl #31
	subs	r2, #1
	adds.w	r5, r7, r6, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add.w	r1, r4, r1, lsr #2
	lsr.w	r4, r6, #1
	subs	r1, r5, r1
	subs	r1, r7, r1
	umull	r7, r5, r1, r8
	sbc	r4, r4, #0
	mla	r1, r1, lr, r5
	add.w	r5, r7, r7, lsl #2
	sub.w	r5, r0, r5, lsl #1
	rsbs.w	r0, r0, #9
	sbcs.w	r0, r12, r6
	mla	r1, r4, r8, r1
	orr	r5, r5, #48
	mov	r0, r7
	strb	r5, [r3, #22]
	mov	r6, r1
	blo	.LBB0_127
@ %bb.128:
	add.w	r0, r11, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r1, #0
	movs	r0, #0
.LBB0_129:                              @ =>This Inner Loop Header: Depth=1
	ldrb.w	r2, [r9, r1]
	rsb	r0, r0, r0, lsl #5
	adds	r1, #1
	cmp.w	r1, #12288
	add	r0, r2
	bne	.LBB0_129
@ %bb.130:
	movs	r1, #10
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r2, #0
	movs	r6, #0
	strb.w	r1, [sp, #175]
.LBB0_131:                              @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r0, #1
	add.w	r3, r11, r2
	orr.w	r7, r7, r6, lsl #31
	subs	r2, #1
	adds.w	r5, r7, r6, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add.w	r1, r4, r1, lsr #2
	lsr.w	r4, r6, #1
	subs	r1, r5, r1
	subs	r1, r7, r1
	umull	r7, r5, r1, r8
	sbc	r4, r4, #0
	mla	r1, r1, lr, r5
	add.w	r5, r7, r7, lsl #2
	sub.w	r5, r0, r5, lsl #1
	rsbs.w	r0, r0, #9
	sbcs.w	r0, r12, r6
	mla	r1, r4, r8, r1
	orr	r5, r5, #48
	mov	r0, r7
	strb	r5, [r3, #22]
	mov	r6, r1
	blo	.LBB0_131
@ %bb.132:
	add.w	r0, r11, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #0
	add	sp, #208
	vpop	{d8, d9, d10, d11, d12, d13, d14, d15}
	add	sp, #4
	pop.w	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	4
@ %bb.133:
.LCPI0_0:
	.byte	0                               @ 0x0
	.byte	1                               @ 0x1
	.byte	2                               @ 0x2
	.byte	3                               @ 0x3
	.byte	4                               @ 0x4
	.byte	5                               @ 0x5
	.byte	6                               @ 0x6
	.byte	7                               @ 0x7
	.byte	8                               @ 0x8
	.byte	9                               @ 0x9
	.byte	10                              @ 0xa
	.byte	11                              @ 0xb
	.byte	12                              @ 0xc
	.byte	13                              @ 0xd
	.byte	14                              @ 0xe
	.byte	15                              @ 0xf
.LCPI0_3:
	.long	4                               @ 0x4
	.long	5                               @ 0x5
	.long	6                               @ 0x6
	.long	7                               @ 0x7
.LCPI0_4:
	.long	12                              @ 0xc
	.long	13                              @ 0xd
	.long	14                              @ 0xe
	.long	15                              @ 0xf
.LCPI0_5:
	.long	8                               @ 0x8
	.long	9                               @ 0x9
	.long	10                              @ 0xa
	.long	11                              @ 0xb
.LCPI0_6:
	.long	0                               @ 0x0
	.long	1                               @ 0x1
	.long	2                               @ 0x2
	.long	3                               @ 0x3
.LCPI0_8:
	.byte	224                             @ 0xe0
	.byte	231                             @ 0xe7
	.byte	238                             @ 0xee
	.byte	245                             @ 0xf5
	.byte	252                             @ 0xfc
	.byte	3                               @ 0x3
	.byte	10                              @ 0xa
	.byte	17                              @ 0x11
	.byte	24                              @ 0x18
	.byte	31                              @ 0x1f
	.byte	38                              @ 0x26
	.byte	45                              @ 0x2d
	.byte	52                              @ 0x34
	.byte	59                              @ 0x3b
	.byte	66                              @ 0x42
	.byte	73                              @ 0x49
.LCPI0_9:
	.byte	80                              @ 0x50
	.byte	87                              @ 0x57
	.byte	94                              @ 0x5e
	.byte	101                             @ 0x65
	.byte	108                             @ 0x6c
	.byte	115                             @ 0x73
	.byte	122                             @ 0x7a
	.byte	129                             @ 0x81
	.byte	136                             @ 0x88
	.byte	143                             @ 0x8f
	.byte	150                             @ 0x96
	.byte	157                             @ 0x9d
	.byte	164                             @ 0xa4
	.byte	171                             @ 0xab
	.byte	178                             @ 0xb2
	.byte	185                             @ 0xb9
.LCPI0_10:
	.byte	192                             @ 0xc0
	.byte	199                             @ 0xc7
	.byte	206                             @ 0xce
	.byte	213                             @ 0xd5
	.byte	220                             @ 0xdc
	.byte	227                             @ 0xe3
	.byte	234                             @ 0xea
	.byte	241                             @ 0xf1
	.byte	248                             @ 0xf8
	.byte	255                             @ 0xff
	.byte	6                               @ 0x6
	.byte	13                              @ 0xd
	.byte	20                              @ 0x14
	.byte	27                              @ 0x1b
	.byte	34                              @ 0x22
	.byte	41                              @ 0x29
.LCPI0_11:
	.byte	48                              @ 0x30
	.byte	55                              @ 0x37
	.byte	62                              @ 0x3e
	.byte	69                              @ 0x45
	.byte	76                              @ 0x4c
	.byte	83                              @ 0x53
	.byte	90                              @ 0x5a
	.byte	97                              @ 0x61
	.byte	104                             @ 0x68
	.byte	111                             @ 0x6f
	.byte	118                             @ 0x76
	.byte	125                             @ 0x7d
	.byte	132                             @ 0x84
	.byte	139                             @ 0x8b
	.byte	146                             @ 0x92
	.byte	153                             @ 0x99
.LCPI0_12:
	.byte	0                               @ 0x0
	.byte	7                               @ 0x7
	.byte	14                              @ 0xe
	.byte	21                              @ 0x15
	.byte	28                              @ 0x1c
	.byte	35                              @ 0x23
	.byte	42                              @ 0x2a
	.byte	49                              @ 0x31
	.byte	56                              @ 0x38
	.byte	63                              @ 0x3f
	.byte	70                              @ 0x46
	.byte	77                              @ 0x4d
	.byte	84                              @ 0x54
	.byte	91                              @ 0x5b
	.byte	98                              @ 0x62
	.byte	105                             @ 0x69
.LCPI0_13:
	.byte	112                             @ 0x70
	.byte	119                             @ 0x77
	.byte	126                             @ 0x7e
	.byte	133                             @ 0x85
	.byte	140                             @ 0x8c
	.byte	147                             @ 0x93
	.byte	154                             @ 0x9a
	.byte	161                             @ 0xa1
	.byte	168                             @ 0xa8
	.byte	175                             @ 0xaf
	.byte	182                             @ 0xb6
	.byte	189                             @ 0xbd
	.byte	196                             @ 0xc4
	.byte	203                             @ 0xcb
	.byte	210                             @ 0xd2
	.byte	217                             @ 0xd9
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	1                               @ -- Begin function sys6
	.type	sys6,%function
	.code	16                              @ @sys6
	.thumb_func
sys6:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r7, lr}
	push	{r4, r5, r7, lr}
	mov	lr, r3
	mov	r12, r1
	mov	r7, r0
	mov	r1, r2
	ldrd	r3, r4, [sp, #16]
	mov	r2, lr
	movs	r5, #0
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

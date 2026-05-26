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
	.file	"floats.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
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
	.pad	#40
	sub	sp, #40
	ldr	r0, .LCPI0_5
	movw	r9, #52429
	mov.w	r12, #0
	movt	r9, #52428
.LPC0_0:
	add	r0, pc
	mov.w	lr, #-858993460
	vldr	d10, [r0]
	add.w	r8, sp, #16
	vldr	d11, [r0, #8]
	vldr	d13, [r0, #16]
	vldr	d16, [r0, #24]
	vldr	d15, [r0, #32]
	vmul.f64	d19, d16, d16
	str	r0, [sp, #4]                    @ 4-byte Spill
	vldr	d20, [r0, #40]
	ldr	r0, .LCPI0_6
	vadd.f64	d21, d10, d11
.LPC0_1:
	add	r0, pc
	vldr	s18, [r0]
	vldr	s16, [r0, #4]
	vldr	s28, [r0, #8]
	str	r0, [sp]                        @ 4-byte Spill
	vldr	s0, [r0, #12]
	movs	r0, #10
	vstr	d19, [sp, #8]
	vldr	d17, [sp, #8]
	vldr	d18, [sp, #8]
	vmov	r2, r3, d21
	strb.w	r0, [sp, #39]
	movs	r0, #0
	b	.LBB0_3
	.p2align	2
@ %bb.1:
.LCPI0_5:
	.long	vd-(.LPC0_0+4)
	.p2align	2
@ %bb.2:
.LCPI0_6:
	.long	vf-(.LPC0_1+4)
	.p2align	1
.LBB0_3:                                @ =>This Inner Loop Header: Depth=1
	lsr.w	r1, r2, #1
	add.w	r4, r8, r0
	orr.w	r1, r1, r3, lsl #31
	subs	r0, #1
	adds.w	r6, r1, r3, lsr #1
	adc	r6, r6, #0
	umull	r7, r5, r6, r9
	bic	r7, r5, #3
	add.w	r5, r7, r5, lsr #2
	lsr.w	r7, r3, #1
	subs	r5, r6, r5
	subs	r1, r1, r5
	umull	r5, r6, r1, r9
	sbc	r7, r7, #0
	mla	r1, r1, lr, r6
	add.w	r6, r5, r5, lsl #2
	sub.w	r6, r2, r6, lsl #1
	rsbs.w	r2, r2, #9
	sbcs.w	r2, r12, r3
	mla	r1, r7, r9, r1
	orr	r6, r6, #48
	mov	r2, r5
	strb	r6, [r4, #22]
	mov	r3, r1
	blo	.LBB0_3
@ %bb.4:
	vsub.f64	d21, d10, d13
	add.w	r1, r8, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	mov.w	r12, #0
	vmov	r3, r6, d21
	mov.w	lr, #-858993460
	strb.w	r0, [sp, #39]
	movs	r0, #0
.LBB0_5:                                @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r3, r5, lsl #1
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r6
	mov	r3, r7
	mov	r6, r1
	blo	.LBB0_5
@ %bb.6:
	vmul.f64	d21, d10, d13
	add.w	r1, r8, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	mov.w	r12, #0
	strb.w	r0, [sp, #39]
	mov.w	lr, #-858993460
	movs	r0, #0
	vmov	r3, r6, d21
.LBB0_7:                                @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r3, r5, lsl #1
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r6
	mov	r3, r7
	mov	r6, r1
	blo	.LBB0_7
@ %bb.8:
	vdiv.f64	d21, d13, d20
	add.w	r1, r8, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	mov.w	r12, #0
	strb.w	r0, [sp, #39]
	mov.w	lr, #-858993460
	movs	r0, #0
	vmov	r3, r6, d21
.LBB0_9:                                @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r3, r5, lsl #1
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r6
	mov	r3, r7
	mov	r6, r1
	blo	.LBB0_9
@ %bb.10:
	vmov.f64	d21, d13
	add.w	r1, r8, r0
	vfma.f64	d21, d10, d11
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	strb.w	r0, [sp, #39]
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r0, #0
	vmov	r3, r6, d21
.LBB0_11:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r3, r5, lsl #1
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r6
	mov	r3, r7
	mov	r6, r1
	blo	.LBB0_11
@ %bb.12:
	vmov.f64	d21, d13
	add.w	r1, r8, r0
	vfnma.f64	d21, d10, d11
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	strb.w	r0, [sp, #39]
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r0, #0
	vmov	r3, r6, d21
.LBB0_13:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r3, r5, lsl #1
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r6
	mov	r3, r7
	mov	r6, r1
	blo	.LBB0_13
@ %bb.14:
	vsqrt.f64	d20, d20
	add.w	r1, r8, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	mov.w	r12, #0
	strb.w	r0, [sp, #39]
	mov.w	lr, #-858993460
	movs	r0, #0
	vmov	r3, r6, d20
.LBB0_15:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r3, r5, lsl #1
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r6
	mov	r3, r7
	mov	r6, r1
	blo	.LBB0_15
@ %bb.16:
	add.w	r1, r8, r0
	rsb.w	r2, r0, #1
	movs	r3, #10
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	vmov	r2, r0, d11
	mov.w	r12, #0
	strb.w	r3, [sp, #39]
	bic	r3, r0, #-2147483648
	mov.w	lr, #-858993460
	movs	r0, #0
.LBB0_17:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r2, #1
	add.w	r6, r8, r0
	orr.w	r7, r7, r3, lsl #31
	subs	r0, #1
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
	sub.w	r5, r2, r5, lsl #1
	rsbs.w	r2, r2, #9
	sbcs.w	r2, r12, r3
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	mov	r2, r7
	strb	r5, [r6, #22]
	mov	r3, r1
	blo	.LBB0_17
@ %bb.18:
	add.w	r1, r8, r0
	rsb.w	r2, r0, #1
	movs	r3, #10
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	vmov	r2, r0, d15
	mov.w	r12, #0
	strb.w	r3, [sp, #39]
	eor	r3, r0, #-2147483648
	mov.w	lr, #-858993460
	movs	r0, #0
.LBB0_19:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r2, #1
	add.w	r6, r8, r0
	orr.w	r7, r7, r3, lsl #31
	subs	r0, #1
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
	sub.w	r5, r2, r5, lsl #1
	rsbs.w	r2, r2, #9
	sbcs.w	r2, r12, r3
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	mov	r2, r7
	strb	r5, [r6, #22]
	mov	r3, r1
	blo	.LBB0_19
@ %bb.20:
	add.w	r1, r8, r0
	movs	r3, #10
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb.w	r3, [sp, #39]
	mov.w	r12, #0
	vmov	r3, r6, d19
	mov.w	lr, #-858993460
	movs	r0, #0
.LBB0_21:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r3, r5, lsl #1
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r6
	mov	r3, r7
	mov	r6, r1
	blo	.LBB0_21
@ %bb.22:
	vsub.f64	d12, d17, d18
	add.w	r1, r8, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	mov.w	r12, #0
	vmov	r3, r6, d12
	mov.w	lr, #-858993460
	strb.w	r0, [sp, #39]
	movs	r0, #0
.LBB0_23:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r3, r5, lsl #1
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r6
	mov	r3, r7
	mov	r6, r1
	blo	.LBB0_23
@ %bb.24:
	vadd.f32	s2, s18, s16
	add.w	r1, r8, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	mov.w	r12, #0
	vmov	r3, s2
	mov.w	lr, #-858993460
	strb.w	r0, [sp, #39]
	movs	r0, #0
	movs	r6, #0
.LBB0_25:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r3, r5, lsl #1
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r6
	mov	r3, r7
	mov	r6, r1
	blo	.LBB0_25
@ %bb.26:
	vmov.f32	s2, s16
	add.w	r1, r8, r0
	vfnms.f32	s2, s18, s28
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	strb.w	r0, [sp, #39]
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r0, #0
	movs	r6, #0
	vmov	r3, s2
.LBB0_27:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r3, r5, lsl #1
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r6
	mov	r3, r7
	mov	r6, r1
	blo	.LBB0_27
@ %bb.28:
	vmov.f32	s2, #3.000000e+00
	add.w	r1, r8, r0
	vdiv.f32	s2, s28, s2
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	strb.w	r0, [sp, #39]
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r0, #0
	movs	r6, #0
	vmov	r3, s2
.LBB0_29:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r3, r5, lsl #1
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r6
	mov	r3, r7
	mov	r6, r1
	blo	.LBB0_29
@ %bb.30:
	vmov.f32	s2, #1.000000e+01
	add.w	r1, r8, r0
	vmul.f32	s0, s0, s2
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	strb.w	r0, [sp, #39]
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r0, #0
	vmov	r3, s0
	movs	r6, #0
.LBB0_31:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r3, r5, lsl #1
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r6
	mov	r3, r7
	mov	r6, r1
	blo	.LBB0_31
@ %bb.32:
	vsqrt.f32	s0, s28
	add.w	r1, r8, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	mov.w	r12, #0
	strb.w	r0, [sp, #39]
	mov.w	lr, #-858993460
	movs	r0, #0
	movs	r6, #0
	vmov	r3, s0
.LBB0_33:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r3, r5, lsl #1
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r6
	mov	r3, r7
	mov	r6, r1
	blo	.LBB0_33
@ %bb.34:
	vcvt.f64.f32	d17, s28
	add.w	r1, r8, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	mov.w	r12, #0
	vmov	r3, r6, d17
	mov.w	lr, #-858993460
	strb.w	r0, [sp, #39]
	movs	r0, #0
.LBB0_35:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r3, r5, lsl #1
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r6
	mov	r3, r7
	mov	r6, r1
	blo	.LBB0_35
@ %bb.36:
	vcvt.f32.f64	s0, d13
	add.w	r1, r8, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	mov.w	r12, #0
	vmov	r3, s0
	mov.w	lr, #-858993460
	strb.w	r0, [sp, #39]
	movs	r0, #0
	movs	r6, #0
.LBB0_37:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r3, r5, lsl #1
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r6
	mov	r3, r7
	mov	r6, r1
	blo	.LBB0_37
@ %bb.38:
	vcvt.f32.f64	s0, d16
	add.w	r1, r8, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	mov.w	r12, #0
	vmov	r3, s0
	mov.w	lr, #-858993460
	strb.w	r0, [sp, #39]
	movs	r0, #0
	movs	r6, #0
.LBB0_39:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r3, r5, lsl #1
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r6
	mov	r3, r7
	mov	r6, r1
	blo	.LBB0_39
@ %bb.40:
	add.w	r1, r8, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r2, #10
	ldr	r0, .LCPI0_7
.LPC0_2:
	add	r0, pc
	mov	r11, r0
	ldrd	r0, r1, [r0]
	strb.w	r2, [sp, #39]
	bl	__aeabi_l2d
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r3, #0
	b	.LBB0_42
	.p2align	2
@ %bb.41:
.LCPI0_7:
	.long	vl-(.LPC0_2+4)
	.p2align	1
.LBB0_42:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r0, #1
	add.w	r6, r8, r3
	orr.w	r7, r7, r1, lsl #31
	subs	r3, #1
	adds.w	r5, r7, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r2, r5, r9
	bic	r4, r2, #3
	add.w	r2, r4, r2, lsr #2
	lsr.w	r4, r1, #1
	subs	r2, r5, r2
	subs	r2, r7, r2
	umull	r7, r5, r2, r9
	sbc	r4, r4, #0
	mla	r2, r2, lr, r5
	add.w	r5, r7, r7, lsl #2
	sub.w	r5, r0, r5, lsl #1
	rsbs.w	r0, r0, #9
	sbcs.w	r0, r12, r1
	mla	r2, r4, r9, r2
	orr	r5, r5, #48
	mov	r0, r7
	strb	r5, [r6, #22]
	mov	r1, r2
	blo	.LBB0_42
@ %bb.43:
	add.w	r0, r8, r3
	rsb.w	r2, r3, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r2, #10
	ldrd	r0, r1, [r11, #8]
	strb.w	r2, [sp, #39]
	bl	__aeabi_l2d
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r3, #0
.LBB0_44:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r0, #1
	add.w	r6, r8, r3
	orr.w	r7, r7, r1, lsl #31
	subs	r3, #1
	adds.w	r5, r7, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r2, r5, r9
	bic	r4, r2, #3
	add.w	r2, r4, r2, lsr #2
	lsr.w	r4, r1, #1
	subs	r2, r5, r2
	subs	r2, r7, r2
	umull	r7, r5, r2, r9
	sbc	r4, r4, #0
	mla	r2, r2, lr, r5
	add.w	r5, r7, r7, lsl #2
	sub.w	r5, r0, r5, lsl #1
	rsbs.w	r0, r0, #9
	sbcs.w	r0, r12, r1
	mla	r2, r4, r9, r2
	orr	r5, r5, #48
	mov	r0, r7
	strb	r5, [r6, #22]
	mov	r1, r2
	blo	.LBB0_44
@ %bb.45:
	add.w	r0, r8, r3
	rsb.w	r2, r3, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r2, #10
	ldrd	r0, r1, [r11, #8]
	strb.w	r2, [sp, #39]
	bl	__aeabi_l2f
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r2, #0
	movs	r6, #0
.LBB0_46:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r0, #1
	add.w	r3, r8, r2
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
	blo	.LBB0_46
@ %bb.47:
	add.w	r0, r8, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r2, #10
	ldr	r0, .LCPI0_8
.LPC0_3:
	add	r0, pc
	mov	r10, r0
	ldrd	r0, r1, [r0]
	strb.w	r2, [sp, #39]
	bl	__aeabi_ul2d
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r3, #0
	b	.LBB0_49
	.p2align	2
@ %bb.48:
.LCPI0_8:
	.long	vu-(.LPC0_3+4)
	.p2align	1
.LBB0_49:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r0, #1
	add.w	r6, r8, r3
	orr.w	r7, r7, r1, lsl #31
	subs	r3, #1
	adds.w	r5, r7, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r2, r5, r9
	bic	r4, r2, #3
	add.w	r2, r4, r2, lsr #2
	lsr.w	r4, r1, #1
	subs	r2, r5, r2
	subs	r2, r7, r2
	umull	r7, r5, r2, r9
	sbc	r4, r4, #0
	mla	r2, r2, lr, r5
	add.w	r5, r7, r7, lsl #2
	sub.w	r5, r0, r5, lsl #1
	rsbs.w	r0, r0, #9
	sbcs.w	r0, r12, r1
	mla	r2, r4, r9, r2
	orr	r5, r5, #48
	mov	r0, r7
	strb	r5, [r6, #22]
	mov	r1, r2
	blo	.LBB0_49
@ %bb.50:
	add.w	r0, r8, r3
	rsb.w	r2, r3, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r2, #10
	ldrd	r0, r1, [r10, #8]
	strb.w	r2, [sp, #39]
	bl	__aeabi_ul2d
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r3, #0
.LBB0_51:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r0, #1
	add.w	r6, r8, r3
	orr.w	r7, r7, r1, lsl #31
	subs	r3, #1
	adds.w	r5, r7, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r2, r5, r9
	bic	r4, r2, #3
	add.w	r2, r4, r2, lsr #2
	lsr.w	r4, r1, #1
	subs	r2, r5, r2
	subs	r2, r7, r2
	umull	r7, r5, r2, r9
	sbc	r4, r4, #0
	mla	r2, r2, lr, r5
	add.w	r5, r7, r7, lsl #2
	sub.w	r5, r0, r5, lsl #1
	rsbs.w	r0, r0, #9
	sbcs.w	r0, r12, r1
	mla	r2, r4, r9, r2
	orr	r5, r5, #48
	mov	r0, r7
	strb	r5, [r6, #22]
	mov	r1, r2
	blo	.LBB0_51
@ %bb.52:
	add.w	r0, r8, r3
	rsb.w	r2, r3, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r2, #10
	ldrd	r0, r1, [r10, #8]
	strb.w	r2, [sp, #39]
	bl	__aeabi_ul2f
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r2, #0
	movs	r6, #0
.LBB0_53:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r0, #1
	add.w	r3, r8, r2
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
	blo	.LBB0_53
@ %bb.54:
	add.w	r0, r8, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, r11
	ldrd	r0, r1, [r11, #16]
	mov.w	r12, #0
	mov.w	lr, #-858993460
	vmov	s0, r0
	movs	r0, #10
	vcvt.f64.u32	d16, s0
	strb.w	r0, [sp, #39]
	movs	r0, #0
	vmov	r3, r6, d16
.LBB0_55:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r3, r5, lsl #1
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r6
	mov	r3, r7
	mov	r6, r1
	blo	.LBB0_55
@ %bb.56:
	add.w	r1, r8, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov.w	r12, #0
	ldrd	r0, r1, [r11]
	mov.w	lr, #-858993460
	movs	r6, #0
	vmov	s0, r0
	movs	r0, #10
	vcvt.f32.s32	s0, s0
	strb.w	r0, [sp, #39]
	movs	r0, #0
	vmov	r3, s0
.LBB0_57:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r3, r5, lsl #1
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r6
	mov	r3, r7
	mov	r6, r1
	blo	.LBB0_57
@ %bb.58:
	add.w	r1, r8, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	vmov	r0, r1, d11
	movs	r3, #10
	strb.w	r3, [sp, #39]
	bl	__aeabi_d2lz
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r3, #0
.LBB0_59:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r0, #1
	add.w	r6, r8, r3
	orr.w	r7, r7, r1, lsl #31
	subs	r3, #1
	adds.w	r5, r7, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r2, r5, r9
	bic	r4, r2, #3
	add.w	r2, r4, r2, lsr #2
	lsr.w	r4, r1, #1
	subs	r2, r5, r2
	subs	r2, r7, r2
	umull	r7, r5, r2, r9
	sbc	r4, r4, #0
	mla	r2, r2, lr, r5
	add.w	r5, r7, r7, lsl #2
	sub.w	r5, r0, r5, lsl #1
	rsbs.w	r0, r0, #9
	sbcs.w	r0, r12, r1
	mla	r2, r4, r9, r2
	orr	r5, r5, #48
	mov	r0, r7
	strb	r5, [r6, #22]
	mov	r1, r2
	blo	.LBB0_59
@ %bb.60:
	add.w	r0, r8, r3
	rsb.w	r2, r3, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov.w	r12, #0
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	mov.w	lr, #-858993460
	movs	r2, #0
	vldr	d16, [r0, #56]
	movs	r0, #10
	strb.w	r0, [sp, #39]
	vcvt.s32.f64	s0, d16
	vmov	r1, s0
	asr.w	r3, r1, #31
.LBB0_61:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r1, #1
	add.w	r6, r8, r2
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
	blo	.LBB0_61
@ %bb.62:
	add.w	r0, r8, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	vldr	d16, [r0, #64]
	movs	r0, #10
	strb.w	r0, [sp, #39]
	vmov	r0, r1, d16
	bl	__aeabi_d2lz
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r3, #0
.LBB0_63:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r0, #1
	add.w	r6, r8, r3
	orr.w	r7, r7, r1, lsl #31
	subs	r3, #1
	adds.w	r5, r7, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r2, r5, r9
	bic	r4, r2, #3
	add.w	r2, r4, r2, lsr #2
	lsr.w	r4, r1, #1
	subs	r2, r5, r2
	subs	r2, r7, r2
	umull	r7, r5, r2, r9
	sbc	r4, r4, #0
	mla	r2, r2, lr, r5
	add.w	r5, r7, r7, lsl #2
	sub.w	r5, r0, r5, lsl #1
	rsbs.w	r0, r0, #9
	sbcs.w	r0, r12, r1
	mla	r2, r4, r9, r2
	orr	r5, r5, #48
	mov	r0, r7
	strb	r5, [r6, #22]
	mov	r1, r2
	blo	.LBB0_63
@ %bb.64:
	add.w	r0, r8, r3
	rsb.w	r2, r3, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	vldr	d16, [r0, #72]
	movs	r0, #10
	strb.w	r0, [sp, #39]
	vmov	r0, r1, d16
	bl	__aeabi_d2lz
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r3, #0
.LBB0_65:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r0, #1
	add.w	r6, r8, r3
	orr.w	r7, r7, r1, lsl #31
	subs	r3, #1
	adds.w	r5, r7, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r2, r5, r9
	bic	r4, r2, #3
	add.w	r2, r4, r2, lsr #2
	lsr.w	r4, r1, #1
	subs	r2, r5, r2
	subs	r2, r7, r2
	umull	r7, r5, r2, r9
	sbc	r4, r4, #0
	mla	r2, r2, lr, r5
	add.w	r5, r7, r7, lsl #2
	sub.w	r5, r0, r5, lsl #1
	rsbs.w	r0, r0, #9
	sbcs.w	r0, r12, r1
	mla	r2, r4, r9, r2
	orr	r5, r5, #48
	mov	r0, r7
	strb	r5, [r6, #22]
	mov	r1, r2
	blo	.LBB0_65
@ %bb.66:
	add.w	r0, r8, r3
	rsb.w	r2, r3, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	vldr	d16, [r0, #64]
	movs	r0, #10
	strb.w	r0, [sp, #39]
	vmov	r0, r1, d16
	bl	__aeabi_d2ulz
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r3, #0
.LBB0_67:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r0, #1
	add.w	r6, r8, r3
	orr.w	r7, r7, r1, lsl #31
	subs	r3, #1
	adds.w	r5, r7, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r2, r5, r9
	bic	r4, r2, #3
	add.w	r2, r4, r2, lsr #2
	lsr.w	r4, r1, #1
	subs	r2, r5, r2
	subs	r2, r7, r2
	umull	r7, r5, r2, r9
	sbc	r4, r4, #0
	mla	r2, r2, lr, r5
	add.w	r5, r7, r7, lsl #2
	sub.w	r5, r0, r5, lsl #1
	rsbs.w	r0, r0, #9
	sbcs.w	r0, r12, r1
	mla	r2, r4, r9, r2
	orr	r5, r5, #48
	mov	r0, r7
	strb	r5, [r6, #22]
	mov	r1, r2
	blo	.LBB0_67
@ %bb.68:
	add.w	r0, r8, r3
	rsb.w	r2, r3, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov.w	r12, #0
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	mov.w	lr, #-858993460
	movs	r6, #0
	vldr	d16, [r0, #80]
	movs	r0, #10
	strb.w	r0, [sp, #39]
	movs	r0, #0
	vcvt.u32.f64	s0, d16
	vmov	r2, s0
.LBB0_69:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r2, #1
	add.w	r3, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r2, r5, lsl #1
	rsbs.w	r2, r2, #9
	sbcs.w	r2, r12, r6
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	mov	r2, r7
	strb	r5, [r3, #22]
	mov	r6, r1
	blo	.LBB0_69
@ %bb.70:
	vcvt.s32.f32	s0, s16
	add.w	r1, r8, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	mov.w	r12, #0
	vmov	r1, s0
	mov.w	lr, #-858993460
	movs	r2, #0
	strb.w	r0, [sp, #39]
	asr.w	r3, r1, #31
.LBB0_71:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r1, #1
	add.w	r6, r8, r2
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
	blo	.LBB0_71
@ %bb.72:
	add.w	r0, r8, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r1, #10
	ldr	r0, [sp]                        @ 4-byte Reload
	ldr	r0, [r0, #28]
	strb.w	r1, [sp, #39]
	bl	__aeabi_f2lz
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r3, #0
.LBB0_73:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r0, #1
	add.w	r6, r8, r3
	orr.w	r7, r7, r1, lsl #31
	subs	r3, #1
	adds.w	r5, r7, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r2, r5, r9
	bic	r4, r2, #3
	add.w	r2, r4, r2, lsr #2
	lsr.w	r4, r1, #1
	subs	r2, r5, r2
	subs	r2, r7, r2
	umull	r7, r5, r2, r9
	sbc	r4, r4, #0
	mla	r2, r2, lr, r5
	add.w	r5, r7, r7, lsl #2
	sub.w	r5, r0, r5, lsl #1
	rsbs.w	r0, r0, #9
	sbcs.w	r0, r12, r1
	mla	r2, r4, r9, r2
	orr	r5, r5, #48
	mov	r0, r7
	strb	r5, [r6, #22]
	mov	r1, r2
	blo	.LBB0_73
@ %bb.74:
	add.w	r0, r8, r3
	rsb.w	r2, r3, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	vldr	d0, [r0, #48]
	movs	r0, #10
	strb.w	r0, [sp, #39]
	bl	llround
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r3, #0
.LBB0_75:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r0, #1
	add.w	r6, r8, r3
	orr.w	r7, r7, r1, lsl #31
	subs	r3, #1
	adds.w	r5, r7, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r2, r5, r9
	bic	r4, r2, #3
	add.w	r2, r4, r2, lsr #2
	lsr.w	r4, r1, #1
	subs	r2, r5, r2
	subs	r2, r7, r2
	umull	r7, r5, r2, r9
	sbc	r4, r4, #0
	mla	r2, r2, lr, r5
	add.w	r5, r7, r7, lsl #2
	sub.w	r5, r0, r5, lsl #1
	rsbs.w	r0, r0, #9
	sbcs.w	r0, r12, r1
	mla	r2, r4, r9, r2
	orr	r5, r5, #48
	mov	r0, r7
	strb	r5, [r6, #22]
	mov	r1, r2
	blo	.LBB0_75
@ %bb.76:
	add.w	r0, r8, r3
	rsb.w	r2, r3, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	vldr	d0, [r0, #56]
	movs	r0, #10
	strb.w	r0, [sp, #39]
	bl	llround
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r2, #0
.LBB0_77:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r0, #1
	add.w	r6, r8, r2
	orr.w	r7, r7, r1, lsl #31
	subs	r2, #1
	adds.w	r5, r7, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r3, r5, r9
	bic	r4, r3, #3
	add.w	r3, r4, r3, lsr #2
	lsr.w	r4, r1, #1
	subs	r3, r5, r3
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
	blo	.LBB0_77
@ %bb.78:
	vorr	d0, d11, d11
	add.w	r0, r8, r2
	movs	r3, #10
	add.w	r1, r0, #23
	rsb.w	r2, r2, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb.w	r3, [sp, #39]
	bl	floor
	vmov	r3, r6, d0
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r0, #0
.LBB0_79:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r3, r5, lsl #1
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r6
	mov	r3, r7
	mov	r6, r1
	blo	.LBB0_79
@ %bb.80:
	vorr	d0, d11, d11
	add.w	r1, r8, r0
	movs	r3, #10
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb.w	r3, [sp, #39]
	bl	ceil
	vmov	r3, r6, d0
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r0, #0
.LBB0_81:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r3, r5, lsl #1
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r6
	mov	r3, r7
	mov	r6, r1
	blo	.LBB0_81
@ %bb.82:
	vorr	d0, d11, d11
	add.w	r1, r8, r0
	movs	r3, #10
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb.w	r3, [sp, #39]
	bl	trunc
	vmov	r3, r6, d0
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r0, #0
.LBB0_83:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r3, r5, lsl #1
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r6
	mov	r3, r7
	mov	r6, r1
	blo	.LBB0_83
@ %bb.84:
	add.w	r1, r8, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	vldr	d0, [r0, #48]
	movs	r0, #10
	strb.w	r0, [sp, #39]
	bl	round
	vmov	r3, r6, d0
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r0, #0
.LBB0_85:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r3, r5, lsl #1
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r6
	mov	r3, r7
	mov	r6, r1
	blo	.LBB0_85
@ %bb.86:
	add.w	r1, r8, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	vldr	d0, [r0, #48]
	movs	r0, #10
	strb.w	r0, [sp, #39]
	bl	rint
	vmov	r3, r6, d0
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r0, #0
.LBB0_87:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r3, r5, lsl #1
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r6
	mov	r3, r7
	mov	r6, r1
	blo	.LBB0_87
@ %bb.88:
	add.w	r1, r8, r0
	vmov.f32	s0, s16
	movs	r3, #10
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb.w	r3, [sp, #39]
	bl	floorf
	vmov	r3, s0
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r0, #0
	movs	r6, #0
.LBB0_89:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r3, r5, lsl #1
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r6
	mov	r3, r7
	mov	r6, r1
	blo	.LBB0_89
@ %bb.90:
	vorr	d0, d10, d10
	add.w	r1, r8, r0
	movs	r3, #10
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb.w	r3, [sp, #39]
	vmov.f64	d1, d11
	bl	fmin
	vmov	r3, r6, d0
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r0, #0
.LBB0_91:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r3, r5, lsl #1
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r6
	mov	r3, r7
	mov	r6, r1
	blo	.LBB0_91
@ %bb.92:
	vorr	d0, d12, d12
	add.w	r1, r8, r0
	movs	r3, #10
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb.w	r3, [sp, #39]
	vmov.f64	d1, d11
	bl	fmax
	vmov	r3, r6, d0
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r0, #0
.LBB0_93:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r3, r5, lsl #1
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r6
	mov	r3, r7
	mov	r6, r1
	blo	.LBB0_93
@ %bb.94:
	add.w	r1, r8, r0
	movs	r3, #10
	vmov.f32	s0, s18
	rsb.w	r2, r0, #1
	vmov.f32	s1, s16
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb.w	r3, [sp, #39]
	bl	fminf
	vmov	r3, s0
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r0, #0
	movs	r6, #0
.LBB0_95:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r3, r5, lsl #1
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r6
	mov	r3, r7
	mov	r6, r1
	blo	.LBB0_95
@ %bb.96:
	vcmp.f64	d10, d11
	add.w	r1, r8, r0
	movs	r3, #10
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb.w	r3, [sp, #39]
	movs	r3, #0
	mov.w	r12, #0
	vmrs	APSR_nzcv, fpscr
	it	mi
	movmi	r3, #1
	vcmp.f64	d10, d10
	mov.w	lr, #-858993460
	mov.w	r2, #0
	mov.w	r6, #0
	vmrs	APSR_nzcv, fpscr
	it	vc
	addvc	r3, #20
	vcmp.f64	d10, d11
	vmrs	APSR_nzcv, fpscr
	it	gt
	addgt	r3, #2
	vcmp.f64	d10, d11
	it	ge
	addge	r3, #8
	vmrs	APSR_nzcv, fpscr
	it	ne
	orrne	r3, r3, #32
	vcmp.f64	d15, #0
	vmrs	APSR_nzcv, fpscr
	it	eq
	orreq	r3, r3, #8192
	vcmp.f32	s18, s16
	vmrs	APSR_nzcv, fpscr
	it	mi
	orrmi	r3, r3, #2048
	vcmp.f32	s16, s18
	vmrs	APSR_nzcv, fpscr
	it	ls
	orrls	r3, r3, #4096
	vcmp.f64	d12, d10
	vmrs	APSR_nzcv, fpscr
	it	mi
	orrmi	r3, r3, #64
	vcmp.f64	d12, d12
	it	gt
	orrgt	r3, r3, #128
	vmrs	APSR_nzcv, fpscr
	ite	vc
	orrvc	r3, r3, #256
	orrvs	r3, r3, #512
	vcmp.f64	d12, d10
	vmrs	APSR_nzcv, fpscr
	it	lt
	orrlt	r3, r3, #1024
.LBB0_97:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	orr.w	r7, r7, r6, lsl #31
	adds.w	r5, r7, r6, lsr #1
	adc	r5, r5, #0
	umull	r4, r0, r5, r9
	bic	r4, r0, #3
	add.w	r0, r4, r0, lsr #2
	subs	r0, r5, r0
	lsr.w	r5, r6, #1
	subs	r0, r7, r0
	add.w	r7, r8, r2
	umull	r1, r4, r0, r9
	sbc	r5, r5, #0
	subs	r2, #1
	mla	r0, r0, lr, r4
	add.w	r4, r1, r1, lsl #2
	sub.w	r4, r3, r4, lsl #1
	rsbs.w	r3, r3, #9
	sbcs.w	r3, r12, r6
	mla	r0, r5, r9, r0
	orr	r4, r4, #48
	mov	r3, r1
	strb	r4, [r7, #22]
	mov	r6, r0
	blo	.LBB0_97
@ %bb.98:
	vmov.i32	d16, #0x0
	add.w	r0, r8, r2
	movs	r3, #1
	add.w	r1, r0, #23
	rsb.w	r2, r2, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	vmov.f64	d17, #1.000000e+00
	vldr	s0, .LCPI0_0
	vmov.f64	d18, d17
.LBB0_99:                               @ =>This Inner Loop Header: Depth=1
	vdiv.f64	d19, d17, d18
	vmov	s2, r3
	adds	r3, #1
	vcvt.f32.s32	s2, s2
	cmp	r3, #101
	vadd.f64	d18, d18, d17
	vfma.f32	s0, s28, s2
	vadd.f64	d16, d16, d19
	bne	.LBB0_99
@ %bb.100:
	movs	r0, #10
	vmov	r3, r6, d16
	strb.w	r0, [sp, #39]
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r0, #0
.LBB0_101:                              @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r3, r5, lsl #1
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r6
	mov	r3, r7
	mov	r6, r1
	blo	.LBB0_101
@ %bb.102:
	add.w	r1, r8, r0
	movs	r3, #10
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb.w	r3, [sp, #39]
	mov.w	r12, #0
	vmov	r3, s0
	mov.w	lr, #-858993460
	movs	r0, #0
	movs	r6, #0
.LBB0_103:                              @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r3, r5, lsl #1
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r6
	mov	r3, r7
	mov	r6, r1
	blo	.LBB0_103
@ %bb.104:
	vcmp.f64	d10, d13
	add.w	r1, r8, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	mov.w	r12, #0
	mov.w	lr, #-858993460
	vmrs	APSR_nzcv, fpscr
	it	gt
	vmovgt.f64	d13, d10
	@APP
	svc	#0
	@NO_APP
	mov.w	r0, #10
	vmov	r3, r6, d13
	strb.w	r0, [sp, #39]
	mov.w	r0, #0
.LBB0_105:                              @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r3, r5, lsl #1
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r6
	mov	r3, r7
	mov	r6, r1
	blo	.LBB0_105
@ %bb.106:
	vcmp.f32	s18, s16
	add.w	r1, r8, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r6, #0
	vmrs	APSR_nzcv, fpscr
	it	mi
	vmovmi.f32	s16, s18
	@APP
	svc	#0
	@NO_APP
	mov.w	r0, #10
	vmov	r3, s16
	strb.w	r0, [sp, #39]
	mov.w	r0, #0
.LBB0_107:                              @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r8, r0
	orr.w	r7, r7, r6, lsl #31
	subs	r0, #1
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
	sub.w	r5, r3, r5, lsl #1
	mla	r1, r4, r9, r1
	orr	r5, r5, #48
	strb	r5, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r6
	mov	r3, r7
	mov	r6, r1
	blo	.LBB0_107
@ %bb.108:
	add.w	r1, r8, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #0
	add	sp, #40
	vpop	{d8, d9, d10, d11, d12, d13, d14, d15}
	add	sp, #4
	pop.w	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.109:
.LCPI0_0:
	.long	0x00000000                      @ float 0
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

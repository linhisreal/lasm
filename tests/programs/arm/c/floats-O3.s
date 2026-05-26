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
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#4
	sub	sp, sp, #4
	.vsave	{d8, d9, d10, d11, d12, d13, d14, d15}
	vpush	{d8, d9, d10, d11, d12, d13, d14, d15}
	.pad	#32
	sub	sp, sp, #32
	ldr	r0, .LCPI0_12
	movw	r8, #52429
	movw	r10, #52428
	mov	r12, #0
.LPC0_0:
	add	r0, pc, r0
	movt	r8, #52428
	vldr	d10, [r0]
	movt	r10, #52428
	vldr	d11, [r0, #8]
	add	r11, sp, #8
	vldr	d13, [r0, #16]
	vldr	d16, [r0, #24]
	vldr	d15, [r0, #32]
	vmul.f64	d19, d16, d16
	vldr	d20, [r0, #40]
	mov	r0, #10
	ldr	r9, .LCPI0_13
	vadd.f64	d21, d10, d11
.LPC0_1:
	add	r9, pc, r9
	vldr	s18, [r9, #40]
	vldr	s16, [r9, #44]
	vldr	s28, [r9, #48]
	vldr	s0, [r9, #52]
	vstr	d19, [sp]
	vldr	d17, [sp]
	vldr	d18, [sp]
	vmov	r2, r3, d21
	strb	r0, [sp, #31]
	mov	r0, #0
	b	.LBB0_3
	.p2align	2
@ %bb.1:
.LCPI0_12:
	.long	vd-(.LPC0_0+8)
	.p2align	2
@ %bb.2:
.LCPI0_13:
	.long	.L_MergedGlobals-(.LPC0_1+8)
	.p2align	2
.LBB0_3:                                @ =>This Inner Loop Header: Depth=1
	lsr	r1, r2, #1
	orr	r1, r1, r3, lsl #31
	adds	r6, r1, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r8
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r1, r1, r6
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_3
@ %bb.4:
	vsub.f64	d21, d10, d13
	sub	r1, r11, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	mov	r12, #0
	vmov	r2, r3, d21
	strb	r0, [sp, #31]
	mov	r0, #0
.LBB0_5:                                @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_5
@ %bb.6:
	vmul.f64	d21, d10, d13
	sub	r1, r11, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	mov	r12, #0
	strb	r0, [sp, #31]
	mov	r0, #0
	vmov	r2, r3, d21
.LBB0_7:                                @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_7
@ %bb.8:
	vdiv.f64	d21, d13, d20
	sub	r1, r11, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	mov	r12, #0
	strb	r0, [sp, #31]
	mov	r0, #0
	vmov	r2, r3, d21
.LBB0_9:                                @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_9
@ %bb.10:
	vmov.f64	d21, d13
	sub	r1, r11, r0
	vfma.f64	d21, d10, d11
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #31]
	mov	r12, #0
	mov	r0, #0
	vmov	r2, r3, d21
.LBB0_11:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_11
@ %bb.12:
	vmov.f64	d21, d13
	sub	r1, r11, r0
	vfnma.f64	d21, d10, d11
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #31]
	mov	r12, #0
	mov	r0, #0
	vmov	r2, r3, d21
.LBB0_13:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_13
@ %bb.14:
	vsqrt.f64	d20, d20
	sub	r1, r11, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	mov	r12, #0
	strb	r0, [sp, #31]
	mov	r0, #0
	vmov	r2, r3, d20
.LBB0_15:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_15
@ %bb.16:
	sub	r1, r11, r0
	add	r2, r0, #1
	mov	r3, #10
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	vmov	r2, r0, d11
	mov	r12, #0
	strb	r3, [sp, #31]
	bic	r3, r0, #-2147483648
	mov	r0, #0
.LBB0_17:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_17
@ %bb.18:
	sub	r1, r11, r0
	add	r2, r0, #1
	mov	r3, #10
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	vmov	r2, r0, d15
	mov	r12, #0
	strb	r3, [sp, #31]
	eor	r3, r0, #-2147483648
	mov	r0, #0
.LBB0_19:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_19
@ %bb.20:
	sub	r1, r11, r0
	mov	r3, #10
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb	r3, [sp, #31]
	mov	r12, #0
	vmov	r2, r3, d19
	mov	r0, #0
.LBB0_21:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_21
@ %bb.22:
	vsub.f64	d12, d17, d18
	sub	r1, r11, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	mov	r12, #0
	vmov	r2, r3, d12
	strb	r0, [sp, #31]
	mov	r0, #0
.LBB0_23:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_23
@ %bb.24:
	vadd.f32	s2, s18, s16
	sub	r1, r11, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	mov	r12, #0
	vmov	r2, s2
	mov	r3, #0
	strb	r0, [sp, #31]
	mov	r0, #0
.LBB0_25:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_25
@ %bb.26:
	vmov.f32	s2, s16
	sub	r1, r11, r0
	vfnms.f32	s2, s18, s28
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #31]
	mov	r12, #0
	mov	r0, #0
	mov	r3, #0
	vmov	r2, s2
.LBB0_27:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_27
@ %bb.28:
	vmov.f32	s2, #3.000000e+00
	sub	r1, r11, r0
	vdiv.f32	s2, s28, s2
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #31]
	mov	r12, #0
	mov	r0, #0
	mov	r3, #0
	vmov	r2, s2
.LBB0_29:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_29
@ %bb.30:
	vmov.f32	s2, #1.000000e+01
	sub	r1, r11, r0
	vmul.f32	s0, s0, s2
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #31]
	mov	r12, #0
	mov	r0, #0
	mov	r3, #0
	vmov	r2, s0
.LBB0_31:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_31
@ %bb.32:
	vsqrt.f32	s0, s28
	sub	r1, r11, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	mov	r12, #0
	strb	r0, [sp, #31]
	mov	r0, #0
	mov	r3, #0
	vmov	r2, s0
.LBB0_33:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_33
@ %bb.34:
	vcvt.f64.f32	d17, s28
	sub	r1, r11, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	mov	r12, #0
	vmov	r2, r3, d17
	strb	r0, [sp, #31]
	mov	r0, #0
.LBB0_35:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_35
@ %bb.36:
	vcvt.f32.f64	s0, d13
	sub	r1, r11, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	mov	r12, #0
	vmov	r2, s0
	mov	r3, #0
	strb	r0, [sp, #31]
	mov	r0, #0
.LBB0_37:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_37
@ %bb.38:
	vcvt.f32.f64	s0, d16
	sub	r1, r11, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	mov	r12, #0
	vmov	r2, s0
	mov	r3, #0
	strb	r0, [sp, #31]
	mov	r0, #0
.LBB0_39:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_39
@ %bb.40:
	sub	r1, r11, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r2, #10
	ldrd	r0, r1, [r9, #16]
	strb	r2, [sp, #31]
	bl	__aeabi_l2d
	mov	r12, #0
	mov	r2, #0
.LBB0_41:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r0, #1
	orr	r6, r6, r1, lsl #31
	adds	r5, r6, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r3, r5, r8
	bic	r4, r3, #3
	add	r3, r4, r3, lsr #2
	sub	r3, r5, r3
	subs	r3, r6, r3
	umull	r6, r5, r3, r8
	rsc	r4, r12, r1, lsr #1
	mla	r3, r3, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	rsbs	r0, r0, #9
	mla	r3, r4, r8, r3
	rscs	r0, r1, #0
	sub	r4, r11, r2
	orr	r5, r5, #48
	add	r2, r2, #1
	mov	r0, r6
	mov	r1, r3
	strb	r5, [r4, #22]
	blo	.LBB0_41
@ %bb.42:
	sub	r0, r11, r2
	add	r2, r2, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r2, #10
	ldrd	r0, r1, [r9, #24]
	strb	r2, [sp, #31]
	bl	__aeabi_l2d
	mov	r12, #0
	mov	r2, #0
.LBB0_43:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r0, #1
	orr	r6, r6, r1, lsl #31
	adds	r5, r6, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r3, r5, r8
	bic	r4, r3, #3
	add	r3, r4, r3, lsr #2
	sub	r3, r5, r3
	subs	r3, r6, r3
	umull	r6, r5, r3, r8
	rsc	r4, r12, r1, lsr #1
	mla	r3, r3, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	rsbs	r0, r0, #9
	mla	r3, r4, r8, r3
	rscs	r0, r1, #0
	sub	r4, r11, r2
	orr	r5, r5, #48
	add	r2, r2, #1
	mov	r0, r6
	mov	r1, r3
	strb	r5, [r4, #22]
	blo	.LBB0_43
@ %bb.44:
	sub	r0, r11, r2
	add	r2, r2, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r2, #10
	ldrd	r0, r1, [r9, #24]
	strb	r2, [sp, #31]
	bl	__aeabi_l2f
	mov	r12, #0
	mov	r2, #0
	mov	r3, #0
.LBB0_45:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r0, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	rsbs	r0, r0, #9
	mla	r1, r4, r8, r1
	rscs	r0, r3, #0
	sub	r4, r11, r2
	orr	r5, r5, #48
	add	r2, r2, #1
	mov	r0, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_45
@ %bb.46:
	sub	r0, r11, r2
	add	r2, r2, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r2, #10
	ldrd	r0, r1, [r9]
	strb	r2, [sp, #31]
	bl	__aeabi_ul2d
	mov	r12, #0
	mov	r2, #0
.LBB0_47:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r0, #1
	orr	r6, r6, r1, lsl #31
	adds	r5, r6, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r3, r5, r8
	bic	r4, r3, #3
	add	r3, r4, r3, lsr #2
	sub	r3, r5, r3
	subs	r3, r6, r3
	umull	r6, r5, r3, r8
	rsc	r4, r12, r1, lsr #1
	mla	r3, r3, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	rsbs	r0, r0, #9
	mla	r3, r4, r8, r3
	rscs	r0, r1, #0
	sub	r4, r11, r2
	orr	r5, r5, #48
	add	r2, r2, #1
	mov	r0, r6
	mov	r1, r3
	strb	r5, [r4, #22]
	blo	.LBB0_47
@ %bb.48:
	sub	r0, r11, r2
	add	r2, r2, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r2, #10
	ldrd	r0, r1, [r9, #8]
	strb	r2, [sp, #31]
	bl	__aeabi_ul2d
	mov	r12, #0
	mov	r2, #0
.LBB0_49:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r0, #1
	orr	r6, r6, r1, lsl #31
	adds	r5, r6, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r3, r5, r8
	bic	r4, r3, #3
	add	r3, r4, r3, lsr #2
	sub	r3, r5, r3
	subs	r3, r6, r3
	umull	r6, r5, r3, r8
	rsc	r4, r12, r1, lsr #1
	mla	r3, r3, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	rsbs	r0, r0, #9
	mla	r3, r4, r8, r3
	rscs	r0, r1, #0
	sub	r4, r11, r2
	orr	r5, r5, #48
	add	r2, r2, #1
	mov	r0, r6
	mov	r1, r3
	strb	r5, [r4, #22]
	blo	.LBB0_49
@ %bb.50:
	sub	r0, r11, r2
	add	r2, r2, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r2, #10
	ldrd	r0, r1, [r9, #8]
	strb	r2, [sp, #31]
	bl	__aeabi_ul2f
	mov	r12, #0
	mov	r2, #0
	mov	r3, #0
.LBB0_51:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r0, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	rsbs	r0, r0, #9
	mla	r1, r4, r8, r1
	rscs	r0, r3, #0
	sub	r4, r11, r2
	orr	r5, r5, #48
	add	r2, r2, #1
	mov	r0, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_51
@ %bb.52:
	sub	r0, r11, r2
	add	r2, r2, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r12, #0
	ldrd	r0, r1, [r9, #32]
	vmov	s0, r0
	mov	r0, #10
	vcvt.f64.u32	d16, s0
	strb	r0, [sp, #31]
	mov	r0, #0
	vmov	r2, r3, d16
.LBB0_53:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_53
@ %bb.54:
	sub	r1, r11, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r12, #0
	ldrd	r0, r1, [r9, #16]
	mov	r3, #0
	vmov	s0, r0
	mov	r0, #10
	vcvt.f32.s32	s0, s0
	strb	r0, [sp, #31]
	mov	r0, #0
	vmov	r2, s0
.LBB0_55:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_55
@ %bb.56:
	sub	r1, r11, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	vmov	r0, r1, d11
	mov	r3, #10
	strb	r3, [sp, #31]
	bl	__aeabi_d2lz
	mov	r12, #0
	mov	r2, #0
.LBB0_57:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r0, #1
	orr	r6, r6, r1, lsl #31
	adds	r5, r6, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r3, r5, r8
	bic	r4, r3, #3
	add	r3, r4, r3, lsr #2
	sub	r3, r5, r3
	subs	r3, r6, r3
	umull	r6, r5, r3, r8
	rsc	r4, r12, r1, lsr #1
	mla	r3, r3, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	rsbs	r0, r0, #9
	mla	r3, r4, r8, r3
	rscs	r0, r1, #0
	sub	r4, r11, r2
	orr	r5, r5, #48
	add	r2, r2, #1
	mov	r0, r6
	mov	r1, r3
	strb	r5, [r4, #22]
	blo	.LBB0_57
@ %bb.58:
	sub	r0, r11, r2
	add	r2, r2, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r12, #0
	ldr	r0, .LCPI0_3
.LPC0_2:
	add	r0, pc, r0
	vldr	d16, [r0, #56]
	mov	r0, #10
	strb	r0, [sp, #31]
	mov	r0, #0
	vcvt.s32.f64	s0, d16
	vmov	r2, s0
	asr	r3, r2, #31
.LBB0_59:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_59
@ %bb.60:
	sub	r1, r11, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	r0, .LCPI0_4
.LPC0_3:
	add	r0, pc, r0
	vldr	d16, [r0, #64]
	mov	r0, #10
	strb	r0, [sp, #31]
	vmov	r0, r1, d16
	bl	__aeabi_d2lz
	mov	r12, #0
	mov	r2, #0
.LBB0_61:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r0, #1
	orr	r6, r6, r1, lsl #31
	adds	r5, r6, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r3, r5, r8
	bic	r4, r3, #3
	add	r3, r4, r3, lsr #2
	sub	r3, r5, r3
	subs	r3, r6, r3
	umull	r6, r5, r3, r8
	rsc	r4, r12, r1, lsr #1
	mla	r3, r3, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	rsbs	r0, r0, #9
	mla	r3, r4, r8, r3
	rscs	r0, r1, #0
	sub	r4, r11, r2
	orr	r5, r5, #48
	add	r2, r2, #1
	mov	r0, r6
	mov	r1, r3
	strb	r5, [r4, #22]
	blo	.LBB0_61
@ %bb.62:
	sub	r0, r11, r2
	add	r2, r2, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	r0, .LCPI0_5
.LPC0_4:
	add	r0, pc, r0
	vldr	d16, [r0, #72]
	mov	r0, #10
	strb	r0, [sp, #31]
	vmov	r0, r1, d16
	bl	__aeabi_d2lz
	mov	r12, #0
	mov	r2, #0
.LBB0_63:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r0, #1
	orr	r6, r6, r1, lsl #31
	adds	r5, r6, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r3, r5, r8
	bic	r4, r3, #3
	add	r3, r4, r3, lsr #2
	sub	r3, r5, r3
	subs	r3, r6, r3
	umull	r6, r5, r3, r8
	rsc	r4, r12, r1, lsr #1
	mla	r3, r3, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	rsbs	r0, r0, #9
	mla	r3, r4, r8, r3
	rscs	r0, r1, #0
	sub	r4, r11, r2
	orr	r5, r5, #48
	add	r2, r2, #1
	mov	r0, r6
	mov	r1, r3
	strb	r5, [r4, #22]
	blo	.LBB0_63
@ %bb.64:
	sub	r0, r11, r2
	add	r2, r2, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	r0, .LCPI0_6
.LPC0_5:
	add	r0, pc, r0
	vldr	d16, [r0, #64]
	mov	r0, #10
	strb	r0, [sp, #31]
	vmov	r0, r1, d16
	bl	__aeabi_d2ulz
	mov	r12, #0
	mov	r2, #0
.LBB0_65:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r0, #1
	orr	r6, r6, r1, lsl #31
	adds	r5, r6, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r3, r5, r8
	bic	r4, r3, #3
	add	r3, r4, r3, lsr #2
	sub	r3, r5, r3
	subs	r3, r6, r3
	umull	r6, r5, r3, r8
	rsc	r4, r12, r1, lsr #1
	mla	r3, r3, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	rsbs	r0, r0, #9
	mla	r3, r4, r8, r3
	rscs	r0, r1, #0
	sub	r4, r11, r2
	orr	r5, r5, #48
	add	r2, r2, #1
	mov	r0, r6
	mov	r1, r3
	strb	r5, [r4, #22]
	blo	.LBB0_65
@ %bb.66:
	sub	r0, r11, r2
	add	r2, r2, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r12, #0
	ldr	r0, .LCPI0_7
	mov	r3, #0
.LPC0_6:
	add	r0, pc, r0
	vldr	d16, [r0, #80]
	mov	r0, #10
	strb	r0, [sp, #31]
	mov	r0, #0
	vcvt.u32.f64	s0, d16
	vmov	r2, s0
.LBB0_67:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_67
@ %bb.68:
	vcvt.s32.f32	s0, s16
	sub	r1, r11, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	mov	r12, #0
	vmov	r2, s0
	strb	r0, [sp, #31]
	mov	r0, #0
	asr	r3, r2, #31
.LBB0_69:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_69
@ %bb.70:
	sub	r1, r11, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r1, #10
	ldr	r0, [r9, #68]
	strb	r1, [sp, #31]
	bl	__aeabi_f2lz
	mov	r12, #0
	mov	r2, #0
.LBB0_71:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r0, #1
	orr	r6, r6, r1, lsl #31
	adds	r5, r6, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r3, r5, r8
	bic	r4, r3, #3
	add	r3, r4, r3, lsr #2
	sub	r3, r5, r3
	subs	r3, r6, r3
	umull	r6, r5, r3, r8
	rsc	r4, r12, r1, lsr #1
	mla	r3, r3, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	rsbs	r0, r0, #9
	mla	r3, r4, r8, r3
	rscs	r0, r1, #0
	sub	r4, r11, r2
	orr	r5, r5, #48
	add	r2, r2, #1
	mov	r0, r6
	mov	r1, r3
	strb	r5, [r4, #22]
	blo	.LBB0_71
@ %bb.72:
	sub	r0, r11, r2
	add	r2, r2, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	r0, .LCPI0_8
.LPC0_7:
	add	r0, pc, r0
	vldr	d0, [r0, #48]
	mov	r0, #10
	strb	r0, [sp, #31]
	bl	llround
	mov	r12, #0
	mov	r2, #0
.LBB0_73:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r0, #1
	orr	r6, r6, r1, lsl #31
	adds	r5, r6, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r3, r5, r8
	bic	r4, r3, #3
	add	r3, r4, r3, lsr #2
	sub	r3, r5, r3
	subs	r3, r6, r3
	umull	r6, r5, r3, r8
	rsc	r4, r12, r1, lsr #1
	mla	r3, r3, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	rsbs	r0, r0, #9
	mla	r3, r4, r8, r3
	rscs	r0, r1, #0
	sub	r4, r11, r2
	orr	r5, r5, #48
	add	r2, r2, #1
	mov	r0, r6
	mov	r1, r3
	strb	r5, [r4, #22]
	blo	.LBB0_73
@ %bb.74:
	sub	r0, r11, r2
	add	r2, r2, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	r0, .LCPI0_9
.LPC0_8:
	add	r0, pc, r0
	vldr	d0, [r0, #56]
	mov	r0, #10
	strb	r0, [sp, #31]
	bl	llround
	mov	r12, #0
	mov	r2, #0
.LBB0_75:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r0, #1
	orr	r6, r6, r1, lsl #31
	adds	r5, r6, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r3, r5, r8
	bic	r4, r3, #3
	add	r3, r4, r3, lsr #2
	sub	r3, r5, r3
	subs	r3, r6, r3
	umull	r6, r5, r3, r8
	rsc	r4, r12, r1, lsr #1
	mla	r3, r3, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	rsbs	r0, r0, #9
	mla	r3, r4, r8, r3
	rscs	r0, r1, #0
	sub	r4, r11, r2
	orr	r5, r5, #48
	add	r2, r2, #1
	mov	r0, r6
	mov	r1, r3
	strb	r5, [r4, #22]
	blo	.LBB0_75
@ %bb.76:
	vorr	d0, d11, d11
	sub	r0, r11, r2
	mov	r3, #10
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb	r3, [sp, #31]
	bl	floor
	vmov	r2, r3, d0
	mov	r12, #0
	mov	r0, #0
.LBB0_77:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_77
@ %bb.78:
	vorr	d0, d11, d11
	sub	r1, r11, r0
	mov	r3, #10
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb	r3, [sp, #31]
	bl	ceil
	vmov	r2, r3, d0
	mov	r12, #0
	mov	r0, #0
.LBB0_79:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_79
@ %bb.80:
	vorr	d0, d11, d11
	sub	r1, r11, r0
	mov	r3, #10
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb	r3, [sp, #31]
	bl	trunc
	vmov	r2, r3, d0
	mov	r12, #0
	mov	r0, #0
.LBB0_81:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_81
@ %bb.82:
	sub	r1, r11, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	r0, .LCPI0_10
.LPC0_9:
	add	r0, pc, r0
	vldr	d0, [r0, #48]
	mov	r0, #10
	strb	r0, [sp, #31]
	bl	round
	vmov	r2, r3, d0
	mov	r12, #0
	mov	r0, #0
.LBB0_83:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_83
@ %bb.84:
	sub	r1, r11, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	r0, .LCPI0_11
.LPC0_10:
	add	r0, pc, r0
	vldr	d0, [r0, #48]
	mov	r0, #10
	strb	r0, [sp, #31]
	bl	rint
	vmov	r2, r3, d0
	mov	r12, #0
	mov	r0, #0
.LBB0_85:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_85
@ %bb.86:
	sub	r1, r11, r0
	vmov.f32	s0, s16
	mov	r3, #10
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb	r3, [sp, #31]
	bl	floorf
	vmov	r2, s0
	mov	r12, #0
	mov	r0, #0
	mov	r3, #0
.LBB0_87:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_87
@ %bb.88:
	vorr	d0, d10, d10
	sub	r1, r11, r0
	mov	r3, #10
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb	r3, [sp, #31]
	vmov.f64	d1, d11
	bl	fmin
	vmov	r2, r3, d0
	mov	r12, #0
	mov	r0, #0
.LBB0_89:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_89
@ %bb.90:
	vorr	d0, d12, d12
	sub	r1, r11, r0
	mov	r3, #10
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb	r3, [sp, #31]
	vmov.f64	d1, d11
	bl	fmax
	vmov	r2, r3, d0
	mov	r12, #0
	mov	r0, #0
.LBB0_91:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_91
@ %bb.92:
	sub	r1, r11, r0
	mov	r3, #10
	vmov.f32	s0, s18
	add	r2, r0, #1
	vmov.f32	s1, s16
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb	r3, [sp, #31]
	bl	fminf
	vmov	r2, s0
	mov	r12, #0
	mov	r0, #0
	mov	r3, #0
.LBB0_93:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_93
@ %bb.94:
	vcmp.f64	d10, d11
	mov	lr, #0
	sub	r1, r11, r0
	mov	r3, #10
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb	r3, [sp, #31]
	mov	r12, #0
	vmrs	APSR_nzcv, fpscr
	mov	r2, #0
	vcmp.f64	d10, d10
	movwmi	lr, #1
	mov	r3, #0
	vmrs	APSR_nzcv, fpscr
	vcmp.f64	d10, d11
	orrvc	lr, lr, #20
	vmrs	APSR_nzcv, fpscr
	vcmp.f64	d10, d11
	orrgt	lr, lr, #2
	orrge	lr, lr, #8
	vmrs	APSR_nzcv, fpscr
	vcmp.f64	d15, #0
	orrne	lr, lr, #32
	vmrs	APSR_nzcv, fpscr
	vcmp.f32	s18, s16
	orreq	lr, lr, #8192
	vmrs	APSR_nzcv, fpscr
	vcmp.f32	s16, s18
	orrmi	lr, lr, #2048
	vmrs	APSR_nzcv, fpscr
	vcmp.f64	d12, d10
	orrls	lr, lr, #4096
	vmrs	APSR_nzcv, fpscr
	vcmp.f64	d12, d12
	orrmi	lr, lr, #64
	orrgt	lr, lr, #128
	vmrs	APSR_nzcv, fpscr
	vcmp.f64	d12, d10
	orrvc	lr, lr, #256
	orrvs	lr, lr, #512
	vmrs	APSR_nzcv, fpscr
	orrlt	lr, lr, #1024
.LBB0_95:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, lr, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r0, r5, r8
	bic	r4, r0, #3
	add	r0, r4, r0, lsr #2
	sub	r0, r5, r0
	subs	r0, r6, r0
	umull	r1, r4, r0, r8
	rsc	r5, r12, r3, lsr #1
	rsbs	r6, lr, #9
	rscs	r3, r3, #0
	mla	r0, r0, r10, r4
	add	r4, r1, r1, lsl #2
	sub	r4, lr, r4, lsl #1
	mov	lr, r1
	mla	r0, r5, r8, r0
	sub	r5, r11, r2
	orr	r4, r4, #48
	add	r2, r2, #1
	strb	r4, [r5, #22]
	mov	r3, r0
	blo	.LBB0_95
@ %bb.96:
	vmov.i32	d16, #0x0
	sub	r0, r11, r2
	mov	r3, #1
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	vmov.f64	d17, #1.000000e+00
	vldr	s0, .LCPI0_0
	vmov.f64	d18, d17
.LBB0_97:                               @ =>This Inner Loop Header: Depth=1
	vdiv.f64	d19, d17, d18
	vmov	s2, r3
	add	r3, r3, #1
	vcvt.f32.s32	s2, s2
	cmp	r3, #101
	vadd.f64	d18, d18, d17
	vfma.f32	s0, s28, s2
	vadd.f64	d16, d16, d19
	bne	.LBB0_97
@ %bb.98:
	mov	r0, #10
	vmov	r2, r3, d16
	strb	r0, [sp, #31]
	mov	r12, #0
	mov	r0, #0
.LBB0_99:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_99
@ %bb.100:
	sub	r1, r11, r0
	add	r2, r0, #1
	mov	r3, #10
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	vmov	r2, s0
	mov	r12, #0
	strb	r3, [sp, #31]
	mov	r0, #0
	mov	r3, #0
.LBB0_101:                              @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_101
@ %bb.102:
	vcmp.f64	d10, d13
	sub	r1, r11, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	mov	r12, #0
	strb	r0, [sp, #31]
	mov	r0, #0
	vmrs	APSR_nzcv, fpscr
	vmovgt.f64	d13, d10
	vmov	r2, r3, d13
.LBB0_103:                              @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_103
@ %bb.104:
	vcmp.f32	s18, s16
	sub	r1, r11, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	mov	r12, #0
	strb	r0, [sp, #31]
	mov	r0, #0
	vmrs	APSR_nzcv, fpscr
	mov	r3, #0
	vmovmi.f32	s16, s18
	vmov	r2, s16
.LBB0_105:                              @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r8
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r8
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r4, r8, r1
	rscs	r2, r3, #0
	sub	r4, r11, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r2, r6
	mov	r3, r1
	strb	r5, [r4, #22]
	blo	.LBB0_105
@ %bb.106:
	sub	r1, r11, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #0
	add	sp, sp, #32
	vpop	{d8, d9, d10, d11, d12, d13, d14, d15}
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.107:
.LCPI0_0:
	.long	0x00000000                      @ float 0
.LCPI0_3:
	.long	vd-(.LPC0_2+8)
.LCPI0_4:
	.long	vd-(.LPC0_3+8)
.LCPI0_5:
	.long	vd-(.LPC0_4+8)
.LCPI0_6:
	.long	vd-(.LPC0_5+8)
.LCPI0_7:
	.long	vd-(.LPC0_6+8)
.LCPI0_8:
	.long	vd-(.LPC0_7+8)
.LCPI0_9:
	.long	vd-(.LPC0_8+8)
.LCPI0_10:
	.long	vd-(.LPC0_9+8)
.LCPI0_11:
	.long	vd-(.LPC0_10+8)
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

	.type	.L_MergedGlobals,%object        @ @_MergedGlobals
	.p2align	3, 0x0
.L_MergedGlobals:
	.long	4294967295                      @ 0xffffffffffffffff
	.long	4294967295
	.long	1                               @ 0x8000000000000001
	.long	2147483648
	.long	4294967291                      @ 0xfffffffffffffffb
	.long	4294967295
	.long	1                               @ 0x20000000000001
	.long	2097152
	.long	4294967295                      @ 0xffffffffffffffff
	.long	4294967295
	.long	0x3fc00000                      @ float 1.5
	.long	0xc0100000                      @ float -2.25
	.long	0x3dcccccd                      @ float 0.100000001
	.long	0x7f61b1e6                      @ float 3.00000001E+38
	.long	0x80000000                      @ float -0
	.long	0x40400000                      @ float 3
	.long	0x40200000                      @ float 2.5
	.long	0xc0f80000                      @ float -7.75
	.size	.L_MergedGlobals, 72

.set vu, .L_MergedGlobals
	.size	vu, 16
.set vl, .L_MergedGlobals+16
	.size	vl, 24
.set vf, .L_MergedGlobals+40
	.size	vf, 32
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym vd
	.addrsig_sym .L_MergedGlobals
	.eabi_attribute	30, 2	@ Tag_ABI_optimization_goals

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
	ldr	r0, .LCPI0_9
.LPC0_0:
	add	r0, pc, r0
	vldr	d10, [r0]
	vldr	d11, [r0, #8]
	vldr	d13, [r0, #16]
	vldr	d16, [r0, #24]
	vldr	d15, [r0, #32]
	vmul.f64	d19, d16, d16
	vldr	d20, [r0, #40]
	ldr	r0, .LCPI0_10
.LPC0_1:
	add	r0, pc, r0
	vldr	s18, [r0]
	vldr	s16, [r0, #4]
	vldr	s28, [r0, #8]
	vldr	s0, [r0, #12]
	vadd.f64	d21, d10, d11
	vstr	d19, [sp]
	vldr	d17, [sp]
	vldr	d18, [sp]
	mov	r0, #10
	strb	r0, [sp, #31]
	vmov	r2, r3, d21
	mov	r12, #0
	movw	r10, #52429
	movt	r10, #52428
	movw	r9, #52428
	movt	r9, #52428
	add	r8, sp, #8
	mov	r0, #0
	b	.LBB0_7
	.p2align	2
@ %bb.1:
.LCPI0_9:
	.long	vd-(.LPC0_0+8)
	.p2align	2
@ %bb.2:
.LCPI0_10:
	.long	vf-(.LPC0_1+8)
	.p2align	2
@ %bb.3:
.LCPI0_11:
	.long	vl-(.LPC0_2+8)
	.p2align	2
@ %bb.4:
.LCPI0_12:
	.long	vu-(.LPC0_3+8)
	.p2align	2
@ %bb.5:
.LCPI0_13:
	.long	vl-(.LPC0_4+8)
	.p2align	2
@ %bb.6:
.LCPI0_14:
	.long	vd-(.LPC0_5+8)
	.p2align	2
.LBB0_7:                                @ =>This Inner Loop Header: Depth=1
	lsr	r1, r2, #1
	orr	r1, r1, r3, lsl #31
	adds	r6, r1, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r10
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r1, r1, r6
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_7
@ %bb.8:
	vsub.f64	d21, d10, d13
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #31]
	vmov	r2, r3, d21
	mov	r12, #0
	mov	r0, #0
.LBB0_9:                                @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_9
@ %bb.10:
	vmul.f64	d21, d10, d13
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #31]
	vmov	r2, r3, d21
	mov	r12, #0
	mov	r0, #0
.LBB0_11:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_11
@ %bb.12:
	vdiv.f64	d21, d13, d20
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #31]
	vmov	r2, r3, d21
	mov	r12, #0
	mov	r0, #0
.LBB0_13:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_13
@ %bb.14:
	vmov.f64	d21, d13
	vfma.f64	d21, d10, d11
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #31]
	vmov	r2, r3, d21
	mov	r12, #0
	mov	r0, #0
.LBB0_15:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_15
@ %bb.16:
	vmov.f64	d21, d13
	vfnma.f64	d21, d10, d11
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #31]
	vmov	r2, r3, d21
	mov	r12, #0
	mov	r0, #0
.LBB0_17:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_17
@ %bb.18:
	vsqrt.f64	d20, d20
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #31]
	vmov	r2, r3, d20
	mov	r12, #0
	mov	r0, #0
.LBB0_19:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_19
@ %bb.20:
	mov	r3, #10
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb	r3, [sp, #31]
	vmov	r2, r0, d11
	bic	r3, r0, #-2147483648
	mov	r12, #0
	mov	r0, #0
.LBB0_21:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_21
@ %bb.22:
	mov	r3, #10
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb	r3, [sp, #31]
	vmov	r2, r0, d15
	eor	r3, r0, #-2147483648
	mov	r12, #0
	mov	r0, #0
.LBB0_23:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_23
@ %bb.24:
	mov	r3, #10
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb	r3, [sp, #31]
	vmov	r2, r3, d19
	mov	r12, #0
	mov	r0, #0
.LBB0_25:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_25
@ %bb.26:
	vsub.f64	d12, d17, d18
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #31]
	vmov	r2, r3, d12
	mov	r12, #0
	mov	r0, #0
.LBB0_27:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_27
@ %bb.28:
	vadd.f32	s2, s18, s16
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #31]
	vmov	r2, s2
	mov	r12, #0
	mov	r0, #0
	mov	r3, #0
.LBB0_29:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_29
@ %bb.30:
	vmov.f32	s2, s16
	vfnms.f32	s2, s18, s28
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #31]
	vmov	r2, s2
	mov	r12, #0
	mov	r0, #0
	mov	r3, #0
.LBB0_31:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_31
@ %bb.32:
	vmov.f32	s2, #3.000000e+00
	vdiv.f32	s2, s28, s2
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #31]
	vmov	r2, s2
	mov	r12, #0
	mov	r0, #0
	mov	r3, #0
.LBB0_33:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_33
@ %bb.34:
	vmov.f32	s2, #1.000000e+01
	vmul.f32	s0, s0, s2
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #31]
	vmov	r2, s0
	mov	r12, #0
	mov	r0, #0
	mov	r3, #0
.LBB0_35:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_35
@ %bb.36:
	vsqrt.f32	s0, s28
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #31]
	vmov	r2, s0
	mov	r12, #0
	mov	r0, #0
	mov	r3, #0
.LBB0_37:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_37
@ %bb.38:
	vcvt.f64.f32	d17, s28
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #31]
	vmov	r2, r3, d17
	mov	r12, #0
	mov	r0, #0
.LBB0_39:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_39
@ %bb.40:
	vcvt.f32.f64	s0, d13
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #31]
	vmov	r2, s0
	mov	r12, #0
	mov	r0, #0
	mov	r3, #0
.LBB0_41:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_41
@ %bb.42:
	vcvt.f32.f64	s0, d16
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #31]
	vmov	r2, s0
	mov	r12, #0
	mov	r0, #0
	mov	r3, #0
.LBB0_43:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_43
@ %bb.44:
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	r11, .LCPI0_11
.LPC0_2:
	add	r11, pc, r11
	ldrd	r0, r1, [r11]
	mov	r2, #10
	strb	r2, [sp, #31]
	bl	__aeabi_l2d
	mov	r12, #0
	mov	r2, #0
.LBB0_45:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r0, #1
	orr	r6, r6, r1, lsl #31
	adds	r5, r6, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r3, r5, r10
	bic	r4, r3, #3
	add	r3, r4, r3, lsr #2
	sub	r3, r5, r3
	subs	r3, r6, r3
	umull	r6, r5, r3, r10
	rsc	r4, r12, r1, lsr #1
	mla	r3, r3, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	mla	r3, r4, r10, r3
	orr	r5, r5, #48
	sub	r4, r8, r2
	strb	r5, [r4, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_45
@ %bb.46:
	sub	r0, r8, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldrd	r0, r1, [r11, #8]
	mov	r2, #10
	strb	r2, [sp, #31]
	bl	__aeabi_l2d
	mov	r12, #0
	mov	r2, #0
.LBB0_47:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r0, #1
	orr	r6, r6, r1, lsl #31
	adds	r5, r6, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r3, r5, r10
	bic	r4, r3, #3
	add	r3, r4, r3, lsr #2
	sub	r3, r5, r3
	subs	r3, r6, r3
	umull	r6, r5, r3, r10
	rsc	r4, r12, r1, lsr #1
	mla	r3, r3, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	mla	r3, r4, r10, r3
	orr	r5, r5, #48
	sub	r4, r8, r2
	strb	r5, [r4, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_47
@ %bb.48:
	sub	r0, r8, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldrd	r0, r1, [r11, #8]
	mov	r2, #10
	strb	r2, [sp, #31]
	bl	__aeabi_l2f
	mov	r12, #0
	mov	r2, #0
	mov	r3, #0
.LBB0_49:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r0, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r2
	strb	r5, [r4, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r3, #0
	mov	r0, r6
	mov	r3, r1
	blo	.LBB0_49
@ %bb.50:
	sub	r0, r8, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	r11, .LCPI0_12
.LPC0_3:
	add	r11, pc, r11
	ldrd	r0, r1, [r11]
	mov	r2, #10
	strb	r2, [sp, #31]
	bl	__aeabi_ul2d
	mov	r12, #0
	mov	r2, #0
.LBB0_51:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r0, #1
	orr	r6, r6, r1, lsl #31
	adds	r5, r6, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r3, r5, r10
	bic	r4, r3, #3
	add	r3, r4, r3, lsr #2
	sub	r3, r5, r3
	subs	r3, r6, r3
	umull	r6, r5, r3, r10
	rsc	r4, r12, r1, lsr #1
	mla	r3, r3, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	mla	r3, r4, r10, r3
	orr	r5, r5, #48
	sub	r4, r8, r2
	strb	r5, [r4, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_51
@ %bb.52:
	sub	r0, r8, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldrd	r0, r1, [r11, #8]
	mov	r2, #10
	strb	r2, [sp, #31]
	bl	__aeabi_ul2d
	mov	r12, #0
	mov	r2, #0
.LBB0_53:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r0, #1
	orr	r6, r6, r1, lsl #31
	adds	r5, r6, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r3, r5, r10
	bic	r4, r3, #3
	add	r3, r4, r3, lsr #2
	sub	r3, r5, r3
	subs	r3, r6, r3
	umull	r6, r5, r3, r10
	rsc	r4, r12, r1, lsr #1
	mla	r3, r3, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	mla	r3, r4, r10, r3
	orr	r5, r5, #48
	sub	r4, r8, r2
	strb	r5, [r4, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_53
@ %bb.54:
	sub	r0, r8, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldrd	r0, r1, [r11, #8]
	mov	r2, #10
	strb	r2, [sp, #31]
	bl	__aeabi_ul2f
	mov	r12, #0
	mov	r2, #0
	mov	r3, #0
.LBB0_55:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r0, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r2
	strb	r5, [r4, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r3, #0
	mov	r0, r6
	mov	r3, r1
	blo	.LBB0_55
@ %bb.56:
	sub	r0, r8, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	r0, .LCPI0_13
.LPC0_4:
	add	r0, pc, r0
	ldrd	r0, r1, [r0, #16]
	vmov	s0, r0
	vcvt.f64.u32	d16, s0
	mov	r0, #10
	strb	r0, [sp, #31]
	vmov	r2, r3, d16
	mov	r12, #0
	mov	r0, #0
	ldr	r11, .LCPI0_14
.LPC0_5:
	add	r11, pc, r11
.LBB0_57:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_57
@ %bb.58:
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	r0, .LCPI0_7
.LPC0_6:
	add	r0, pc, r0
	ldrd	r0, r1, [r0]
	vmov	s0, r0
	vcvt.f32.s32	s0, s0
	mov	r0, #10
	strb	r0, [sp, #31]
	vmov	r2, s0
	mov	r12, #0
	mov	r0, #0
	mov	r3, #0
.LBB0_59:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_59
@ %bb.60:
	mov	r3, #10
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb	r3, [sp, #31]
	vmov	r0, r1, d11
	bl	__aeabi_d2lz
	mov	r12, #0
	mov	r2, #0
.LBB0_61:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r0, #1
	orr	r6, r6, r1, lsl #31
	adds	r5, r6, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r3, r5, r10
	bic	r4, r3, #3
	add	r3, r4, r3, lsr #2
	sub	r3, r5, r3
	subs	r3, r6, r3
	umull	r6, r5, r3, r10
	rsc	r4, r12, r1, lsr #1
	mla	r3, r3, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	mla	r3, r4, r10, r3
	orr	r5, r5, #48
	sub	r4, r8, r2
	strb	r5, [r4, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_61
@ %bb.62:
	sub	r0, r8, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	vldr	d16, [r11, #56]
	vcvt.s32.f64	s0, d16
	mov	r0, #10
	strb	r0, [sp, #31]
	vmov	r2, s0
	asr	r3, r2, #31
	mov	r12, #0
	mov	r0, #0
.LBB0_63:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_63
@ %bb.64:
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	vldr	d16, [r11, #64]
	mov	r0, #10
	strb	r0, [sp, #31]
	vmov	r0, r1, d16
	bl	__aeabi_d2lz
	mov	r12, #0
	mov	r2, #0
.LBB0_65:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r0, #1
	orr	r6, r6, r1, lsl #31
	adds	r5, r6, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r3, r5, r10
	bic	r4, r3, #3
	add	r3, r4, r3, lsr #2
	sub	r3, r5, r3
	subs	r3, r6, r3
	umull	r6, r5, r3, r10
	rsc	r4, r12, r1, lsr #1
	mla	r3, r3, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	mla	r3, r4, r10, r3
	orr	r5, r5, #48
	sub	r4, r8, r2
	strb	r5, [r4, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_65
@ %bb.66:
	sub	r0, r8, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	vldr	d16, [r11, #72]
	mov	r0, #10
	strb	r0, [sp, #31]
	vmov	r0, r1, d16
	bl	__aeabi_d2lz
	mov	r12, #0
	mov	r2, #0
.LBB0_67:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r0, #1
	orr	r6, r6, r1, lsl #31
	adds	r5, r6, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r3, r5, r10
	bic	r4, r3, #3
	add	r3, r4, r3, lsr #2
	sub	r3, r5, r3
	subs	r3, r6, r3
	umull	r6, r5, r3, r10
	rsc	r4, r12, r1, lsr #1
	mla	r3, r3, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	mla	r3, r4, r10, r3
	orr	r5, r5, #48
	sub	r4, r8, r2
	strb	r5, [r4, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_67
@ %bb.68:
	sub	r0, r8, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	vldr	d16, [r11, #64]
	mov	r0, #10
	strb	r0, [sp, #31]
	vmov	r0, r1, d16
	bl	__aeabi_d2ulz
	mov	r12, #0
	mov	r2, #0
.LBB0_69:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r0, #1
	orr	r6, r6, r1, lsl #31
	adds	r5, r6, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r3, r5, r10
	bic	r4, r3, #3
	add	r3, r4, r3, lsr #2
	sub	r3, r5, r3
	subs	r3, r6, r3
	umull	r6, r5, r3, r10
	rsc	r4, r12, r1, lsr #1
	mla	r3, r3, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	mla	r3, r4, r10, r3
	orr	r5, r5, #48
	sub	r4, r8, r2
	strb	r5, [r4, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_69
@ %bb.70:
	sub	r0, r8, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	vldr	d16, [r11, #80]
	vcvt.u32.f64	s0, d16
	mov	r0, #10
	strb	r0, [sp, #31]
	vmov	r2, s0
	mov	r12, #0
	mov	r0, #0
	mov	r3, #0
.LBB0_71:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_71
@ %bb.72:
	vcvt.s32.f32	s0, s16
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #31]
	vmov	r2, s0
	asr	r3, r2, #31
	mov	r12, #0
	mov	r0, #0
.LBB0_73:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_73
@ %bb.74:
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	r0, .LCPI0_8
.LPC0_7:
	add	r0, pc, r0
	ldr	r0, [r0, #28]
	mov	r1, #10
	strb	r1, [sp, #31]
	bl	__aeabi_f2lz
	mov	r12, #0
	mov	r2, #0
.LBB0_75:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r0, #1
	orr	r6, r6, r1, lsl #31
	adds	r5, r6, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r3, r5, r10
	bic	r4, r3, #3
	add	r3, r4, r3, lsr #2
	sub	r3, r5, r3
	subs	r3, r6, r3
	umull	r6, r5, r3, r10
	rsc	r4, r12, r1, lsr #1
	mla	r3, r3, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	mla	r3, r4, r10, r3
	orr	r5, r5, #48
	sub	r4, r8, r2
	strb	r5, [r4, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_75
@ %bb.76:
	sub	r0, r8, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	vldr	d0, [r11, #48]
	mov	r0, #10
	strb	r0, [sp, #31]
	bl	llround
	mov	r12, #0
	mov	r2, #0
.LBB0_77:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r0, #1
	orr	r6, r6, r1, lsl #31
	adds	r5, r6, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r3, r5, r10
	bic	r4, r3, #3
	add	r3, r4, r3, lsr #2
	sub	r3, r5, r3
	subs	r3, r6, r3
	umull	r6, r5, r3, r10
	rsc	r4, r12, r1, lsr #1
	mla	r3, r3, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	mla	r3, r4, r10, r3
	orr	r5, r5, #48
	sub	r4, r8, r2
	strb	r5, [r4, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_77
@ %bb.78:
	sub	r0, r8, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	vldr	d0, [r11, #56]
	mov	r0, #10
	strb	r0, [sp, #31]
	bl	llround
	mov	r12, #0
	mov	r2, #0
.LBB0_79:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r0, #1
	orr	r6, r6, r1, lsl #31
	adds	r5, r6, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r3, r5, r10
	bic	r4, r3, #3
	add	r3, r4, r3, lsr #2
	sub	r3, r5, r3
	subs	r3, r6, r3
	umull	r6, r5, r3, r10
	rsc	r4, r12, r1, lsr #1
	mla	r3, r3, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r0, r5, lsl #1
	mla	r3, r4, r10, r3
	orr	r5, r5, #48
	sub	r4, r8, r2
	strb	r5, [r4, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r6
	mov	r1, r3
	blo	.LBB0_79
@ %bb.80:
	mov	r3, #10
	sub	r0, r8, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb	r3, [sp, #31]
	vorr	d0, d11, d11
	bl	floor
	vmov	r2, r3, d0
	mov	r12, #0
	mov	r0, #0
.LBB0_81:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_81
@ %bb.82:
	mov	r3, #10
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb	r3, [sp, #31]
	vorr	d0, d11, d11
	bl	ceil
	vmov	r2, r3, d0
	mov	r12, #0
	mov	r0, #0
.LBB0_83:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_83
@ %bb.84:
	mov	r3, #10
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb	r3, [sp, #31]
	vorr	d0, d11, d11
	bl	trunc
	vmov	r2, r3, d0
	mov	r12, #0
	mov	r0, #0
.LBB0_85:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_85
@ %bb.86:
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	vldr	d0, [r11, #48]
	mov	r0, #10
	strb	r0, [sp, #31]
	bl	round
	vmov	r2, r3, d0
	mov	r12, #0
	mov	r0, #0
.LBB0_87:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_87
@ %bb.88:
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	vldr	d0, [r11, #48]
	mov	r0, #10
	strb	r0, [sp, #31]
	bl	rint
	vmov	r2, r3, d0
	mov	r12, #0
	mov	r0, #0
.LBB0_89:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_89
@ %bb.90:
	mov	r3, #10
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb	r3, [sp, #31]
	vmov.f32	s0, s16
	bl	floorf
	vmov	r2, s0
	mov	r12, #0
	mov	r0, #0
	mov	r3, #0
.LBB0_91:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_91
@ %bb.92:
	mov	r3, #10
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb	r3, [sp, #31]
	vorr	d0, d10, d10
	vmov.f64	d1, d11
	bl	fmin
	vmov	r2, r3, d0
	mov	r12, #0
	mov	r0, #0
.LBB0_93:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_93
@ %bb.94:
	mov	r3, #10
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb	r3, [sp, #31]
	vorr	d0, d12, d12
	vmov.f64	d1, d11
	bl	fmax
	vmov	r2, r3, d0
	mov	r12, #0
	mov	r0, #0
.LBB0_95:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_95
@ %bb.96:
	mov	r3, #10
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb	r3, [sp, #31]
	vmov.f32	s0, s18
	vmov.f32	s1, s16
	bl	fminf
	vmov	r2, s0
	mov	r12, #0
	mov	r0, #0
	mov	r3, #0
.LBB0_97:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_97
@ %bb.98:
	mov	r3, #10
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb	r3, [sp, #31]
	mov	r12, #0
	vcmp.f64	d10, d11
	vmrs	APSR_nzcv, fpscr
	mov	lr, #0
	movwmi	lr, #1
	vcmp.f64	d10, d10
	vmrs	APSR_nzcv, fpscr
	orrvc	lr, lr, #20
	vcmp.f64	d10, d11
	vmrs	APSR_nzcv, fpscr
	orrgt	lr, lr, #2
	orrge	lr, lr, #8
	vcmp.f64	d10, d11
	vmrs	APSR_nzcv, fpscr
	orrne	lr, lr, #32
	vcmp.f64	d15, #0
	vmrs	APSR_nzcv, fpscr
	orreq	lr, lr, #8192
	vcmp.f32	s18, s16
	vmrs	APSR_nzcv, fpscr
	orrmi	lr, lr, #2048
	vcmp.f32	s16, s18
	vmrs	APSR_nzcv, fpscr
	orrls	lr, lr, #4096
	vcmp.f64	d12, d10
	vmrs	APSR_nzcv, fpscr
	orrmi	lr, lr, #64
	orrgt	lr, lr, #128
	vcmp.f64	d12, d12
	vmrs	APSR_nzcv, fpscr
	orrvc	lr, lr, #256
	orrvs	lr, lr, #512
	vcmp.f64	d12, d10
	vmrs	APSR_nzcv, fpscr
	orrlt	lr, lr, #1024
	mov	r2, #0
	mov	r3, #0
.LBB0_99:                               @ =>This Inner Loop Header: Depth=1
	lsr	r6, lr, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r0, r5, r10
	bic	r4, r0, #3
	add	r0, r4, r0, lsr #2
	sub	r0, r5, r0
	subs	r0, r6, r0
	umull	r1, r4, r0, r10
	rsc	r5, r12, r3, lsr #1
	mla	r0, r0, r9, r4
	add	r4, r1, r1, lsl #2
	sub	r4, lr, r4, lsl #1
	mla	r0, r5, r10, r0
	orr	r4, r4, #48
	sub	r5, r8, r2
	strb	r4, [r5, #22]
	add	r2, r2, #1
	rsbs	r6, lr, #9
	rscs	r3, r3, #0
	mov	lr, r1
	mov	r3, r0
	blo	.LBB0_99
@ %bb.100:
	vmov.i32	d16, #0x0
	vmov.f64	d17, #1.000000e+00
	vldr	s0, .LCPI0_0
	sub	r0, r8, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r3, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	vmov.f64	d18, d17
.LBB0_101:                              @ =>This Inner Loop Header: Depth=1
	vdiv.f64	d19, d17, d18
	vmov	s2, r3
	vcvt.f32.s32	s2, s2
	vfma.f32	s0, s28, s2
	vadd.f64	d18, d18, d17
	vadd.f64	d16, d16, d19
	add	r3, r3, #1
	cmp	r3, #101
	bne	.LBB0_101
@ %bb.102:
	mov	r0, #10
	strb	r0, [sp, #31]
	vmov	r2, r3, d16
	mov	r12, #0
	mov	r0, #0
.LBB0_103:                              @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_103
@ %bb.104:
	mov	r3, #10
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb	r3, [sp, #31]
	vmov	r2, s0
	mov	r12, #0
	mov	r0, #0
	mov	r3, #0
.LBB0_105:                              @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_105
@ %bb.106:
	vcmp.f64	d10, d13
	vmrs	APSR_nzcv, fpscr
	vmovgt.f64	d13, d10
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #31]
	vmov	r2, r3, d13
	mov	r12, #0
	mov	r0, #0
.LBB0_107:                              @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_107
@ %bb.108:
	vcmp.f32	s18, s16
	vmrs	APSR_nzcv, fpscr
	vmovmi.f32	s16, s18
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #31]
	vmov	r2, s16
	mov	r12, #0
	mov	r0, #0
	mov	r3, #0
.LBB0_109:                              @ =>This Inner Loop Header: Depth=1
	lsr	r6, r2, #1
	orr	r6, r6, r3, lsl #31
	adds	r5, r6, r3, lsr #1
	adc	r5, r5, #0
	umull	r4, r1, r5, r10
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r5, r1
	subs	r1, r6, r1
	umull	r6, r5, r1, r10
	rsc	r4, r12, r3, lsr #1
	mla	r1, r1, r9, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r1, r4, r10, r1
	orr	r5, r5, #48
	sub	r4, r8, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r1
	blo	.LBB0_109
@ %bb.110:
	sub	r1, r8, r0
	add	r1, r1, #23
	add	r2, r0, #1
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
@ %bb.111:
.LCPI0_0:
	.long	0x00000000                      @ float 0
.LCPI0_7:
	.long	vl-(.LPC0_6+8)
.LCPI0_8:
	.long	vf-(.LPC0_7+8)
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

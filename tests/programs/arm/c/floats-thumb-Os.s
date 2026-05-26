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
	.pad	#64
	sub	sp, #64
	ldr	r0, .LCPI0_5
	mov.w	r8, #0
	add	r6, sp, #40
	movs	r7, #0
.LPC0_0:
	add	r0, pc
	vldr	d10, [r0]
	mov	r9, r0
	vldr	d11, [r0, #8]
	vldr	d13, [r0, #16]
	vldr	d17, [r0, #24]
	vldr	d16, [r0, #32]
	vmul.f64	d15, d17, d17
	vstr	d16, [sp, #24]                  @ 8-byte Spill
	vstr	d17, [sp, #16]                  @ 8-byte Spill
	vldr	d12, [r0, #40]
	ldr	r0, .LCPI0_6
	vadd.f64	d16, d10, d11
.LPC0_1:
	add	r0, pc
	vldr	s29, [r0]
	vldr	s16, [r0, #4]
	vldr	s28, [r0, #8]
	str	r0, [sp, #4]                    @ 4-byte Spill
	vldr	s17, [r0, #12]
	movs	r0, #10
	vstr	d15, [sp, #32]
	vldr	d17, [sp, #32]
	vmov	r4, r5, d16
	vstr	d17, [sp, #8]                   @ 8-byte Spill
	vldr	d9, [sp, #32]
	strb.w	r0, [sp, #63]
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
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_3
@ %bb.4:
	vsub.f64	d16, d10, d13
	adds	r0, r6, r7
	add.w	r1, r0, #23
	rsb.w	r2, r7, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	mov.w	r8, #0
	vmov	r4, r5, d16
	movs	r7, #0
	strb.w	r0, [sp, #63]
.LBB0_5:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_5
@ %bb.6:
	vmul.f64	d16, d10, d13
	adds	r0, r6, r7
	add.w	r1, r0, #23
	rsb.w	r2, r7, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	mov.w	r8, #0
	movs	r7, #0
	strb.w	r0, [sp, #63]
	vmov	r4, r5, d16
.LBB0_7:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_7
@ %bb.8:
	vdiv.f64	d16, d13, d12
	adds	r0, r6, r7
	add.w	r1, r0, #23
	rsb.w	r2, r7, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	mov.w	r8, #0
	movs	r7, #0
	strb.w	r0, [sp, #63]
	vmov	r4, r5, d16
.LBB0_9:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_9
@ %bb.10:
	vmov.f64	d16, d13
	adds	r0, r6, r7
	vfma.f64	d16, d10, d11
	add.w	r1, r0, #23
	rsb.w	r2, r7, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	mov.w	r8, #0
	movs	r7, #0
	strb.w	r0, [sp, #63]
	vmov	r4, r5, d16
.LBB0_11:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_11
@ %bb.12:
	vmov.f64	d16, d13
	adds	r0, r6, r7
	vfnma.f64	d16, d10, d11
	add.w	r1, r0, #23
	rsb.w	r2, r7, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	mov.w	r8, #0
	movs	r7, #0
	strb.w	r0, [sp, #63]
	vmov	r4, r5, d16
.LBB0_13:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_13
@ %bb.14:
	vsqrt.f64	d16, d12
	adds	r0, r6, r7
	add.w	r1, r0, #23
	rsb.w	r2, r7, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	mov.w	r8, #0
	movs	r7, #0
	strb.w	r0, [sp, #63]
	vmov	r4, r5, d16
.LBB0_15:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_15
@ %bb.16:
	adds	r0, r6, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	vmov	r4, r0, d11
	movs	r3, #10
	bic	r5, r0, #-2147483648
	mov.w	r8, #0
	movs	r7, #0
	strb.w	r3, [sp, #63]
.LBB0_17:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_17
@ %bb.18:
	adds	r0, r6, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r3, #10
	vldr	d16, [sp, #24]                  @ 8-byte Reload
	mov.w	r8, #0
	movs	r7, #0
	strb.w	r3, [sp, #63]
	vmov	r4, r0, d16
	eor	r5, r0, #-2147483648
.LBB0_19:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_19
@ %bb.20:
	adds	r0, r6, r7
	vmov	r4, r5, d15
	add.w	r1, r0, #23
	rsb.w	r2, r7, #1
	movs	r3, #10
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov.w	r8, #0
	movs	r7, #0
	strb.w	r3, [sp, #63]
.LBB0_21:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_21
@ %bb.22:
	vldr	d16, [sp, #8]                   @ 8-byte Reload
	adds	r0, r6, r7
	add.w	r1, r0, #23
	rsb.w	r2, r7, #1
	vsub.f64	d12, d16, d9
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	mov.w	r8, #0
	movs	r7, #0
	strb.w	r0, [sp, #63]
	vmov	r4, r5, d12
.LBB0_23:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_23
@ %bb.24:
	vadd.f32	s0, s29, s16
	adds	r0, r6, r7
	add.w	r1, r0, #23
	rsb.w	r2, r7, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	mov.w	r8, #0
	vmov	r4, s0
	movs	r7, #0
	movs	r5, #0
	strb.w	r0, [sp, #63]
.LBB0_25:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_25
@ %bb.26:
	vmov.f32	s0, s16
	adds	r0, r6, r7
	vfnms.f32	s0, s29, s28
	add.w	r1, r0, #23
	rsb.w	r2, r7, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	mov.w	r8, #0
	movs	r7, #0
	movs	r5, #0
	strb.w	r0, [sp, #63]
	vmov	r4, s0
.LBB0_27:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_27
@ %bb.28:
	vmov.f32	s0, #3.000000e+00
	adds	r0, r6, r7
	vdiv.f32	s0, s28, s0
	add.w	r1, r0, #23
	rsb.w	r2, r7, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	mov.w	r8, #0
	movs	r7, #0
	movs	r5, #0
	strb.w	r0, [sp, #63]
	vmov	r4, s0
.LBB0_29:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_29
@ %bb.30:
	vmov.f32	s0, #1.000000e+01
	adds	r0, r6, r7
	vmul.f32	s0, s17, s0
	add.w	r1, r0, #23
	rsb.w	r2, r7, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	mov.w	r8, #0
	movs	r7, #0
	movs	r5, #0
	strb.w	r0, [sp, #63]
	vmov	r4, s0
.LBB0_31:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_31
@ %bb.32:
	vsqrt.f32	s0, s28
	adds	r0, r6, r7
	add.w	r1, r0, #23
	rsb.w	r2, r7, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	mov.w	r8, #0
	movs	r7, #0
	movs	r5, #0
	strb.w	r0, [sp, #63]
	vmov	r4, s0
.LBB0_33:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_33
@ %bb.34:
	vcvt.f64.f32	d16, s28
	adds	r0, r6, r7
	add.w	r1, r0, #23
	rsb.w	r2, r7, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	mov.w	r8, #0
	vmov	r4, r5, d16
	movs	r7, #0
	strb.w	r0, [sp, #63]
.LBB0_35:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_35
@ %bb.36:
	vcvt.f32.f64	s0, d13
	adds	r0, r6, r7
	add.w	r1, r0, #23
	rsb.w	r2, r7, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	mov.w	r8, #0
	vmov	r4, s0
	movs	r7, #0
	movs	r5, #0
	strb.w	r0, [sp, #63]
.LBB0_37:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_37
@ %bb.38:
	vldr	d16, [sp, #16]                  @ 8-byte Reload
	adds	r0, r6, r7
	add.w	r1, r0, #23
	rsb.w	r2, r7, #1
	vcvt.f32.f64	s0, d16
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	mov.w	r8, #0
	movs	r7, #0
	movs	r5, #0
	strb.w	r0, [sp, #63]
	vmov	r4, s0
.LBB0_39:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_39
@ %bb.40:
	adds	r0, r6, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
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
	strb.w	r2, [sp, #63]
	bl	__aeabi_l2d
	mov	r4, r0
	mov	r5, r1
	mov.w	r8, #0
	movs	r7, #0
	b	.LBB0_42
	.p2align	2
@ %bb.41:
.LCPI0_7:
	.long	vl-(.LPC0_2+4)
	.p2align	1
.LBB0_42:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_42
@ %bb.43:
	adds	r0, r6, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r2, #10
	ldrd	r0, r1, [r11, #8]
	strb.w	r2, [sp, #63]
	bl	__aeabi_l2d
	mov	r4, r0
	mov	r5, r1
	mov.w	r8, #0
	movs	r7, #0
.LBB0_44:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_44
@ %bb.45:
	adds	r0, r6, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r2, #10
	ldrd	r0, r1, [r11, #8]
	strb.w	r2, [sp, #63]
	bl	__aeabi_l2f
	mov	r4, r0
	mov.w	r8, #0
	movs	r7, #0
	movs	r5, #0
.LBB0_46:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_46
@ %bb.47:
	adds	r0, r6, r7
	rsb.w	r2, r7, #1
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
	strb.w	r2, [sp, #63]
	bl	__aeabi_ul2d
	mov	r4, r0
	mov	r5, r1
	mov.w	r8, #0
	movs	r7, #0
	b	.LBB0_49
	.p2align	2
@ %bb.48:
.LCPI0_8:
	.long	vu-(.LPC0_3+4)
	.p2align	1
.LBB0_49:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_49
@ %bb.50:
	adds	r0, r6, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r2, #10
	ldrd	r0, r1, [r10, #8]
	strb.w	r2, [sp, #63]
	bl	__aeabi_ul2d
	mov	r4, r0
	mov	r5, r1
	mov.w	r8, #0
	movs	r7, #0
.LBB0_51:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_51
@ %bb.52:
	adds	r0, r6, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r2, #10
	ldrd	r0, r1, [r10, #8]
	strb.w	r2, [sp, #63]
	bl	__aeabi_ul2f
	mov	r4, r0
	mov.w	r8, #0
	movs	r7, #0
	movs	r5, #0
.LBB0_53:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_53
@ %bb.54:
	adds	r0, r6, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, r11
	ldrd	r0, r1, [r11, #16]
	mov.w	r8, #0
	movs	r7, #0
	vmov	s0, r0
	movs	r0, #10
	vcvt.f64.u32	d16, s0
	strb.w	r0, [sp, #63]
	vmov	r4, r5, d16
.LBB0_55:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_55
@ %bb.56:
	adds	r0, r6, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov.w	r8, #0
	ldrd	r0, r1, [r11]
	movs	r7, #0
	movs	r5, #0
	vmov	s0, r0
	movs	r0, #10
	vcvt.f32.s32	s0, s0
	strb.w	r0, [sp, #63]
	vmov	r4, s0
.LBB0_57:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_57
@ %bb.58:
	adds	r0, r6, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	vmov	r0, r1, d11
	movs	r3, #10
	strb.w	r3, [sp, #63]
	bl	__aeabi_d2lz
	mov	r4, r0
	mov	r5, r1
	mov.w	r8, #0
	movs	r7, #0
.LBB0_59:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_59
@ %bb.60:
	adds	r0, r6, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, r9
	vldr	d16, [r9, #56]
	movs	r0, #10
	mov.w	r8, #0
	movs	r7, #0
	vcvt.s32.f64	s0, d16
	strb.w	r0, [sp, #63]
	vmov	r4, s0
	asr.w	r5, r4, #31
.LBB0_61:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_61
@ %bb.62:
	adds	r0, r6, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	vldr	d16, [r9, #64]
	strb.w	r0, [sp, #63]
	vmov	r0, r1, d16
	bl	__aeabi_d2lz
	mov	r4, r0
	mov	r5, r1
	mov.w	r8, #0
	movs	r7, #0
.LBB0_63:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_63
@ %bb.64:
	adds	r0, r6, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	vldr	d16, [r9, #72]
	strb.w	r0, [sp, #63]
	vmov	r0, r1, d16
	bl	__aeabi_d2lz
	mov	r4, r0
	mov	r5, r1
	mov.w	r8, #0
	movs	r7, #0
.LBB0_65:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_65
@ %bb.66:
	adds	r0, r6, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	vldr	d16, [r9, #64]
	strb.w	r0, [sp, #63]
	vmov	r0, r1, d16
	bl	__aeabi_d2ulz
	mov	r4, r0
	mov	r5, r1
	mov.w	r8, #0
	movs	r7, #0
.LBB0_67:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_67
@ %bb.68:
	adds	r0, r6, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, r9
	vldr	d16, [r9, #80]
	movs	r0, #10
	mov.w	r8, #0
	movs	r7, #0
	vcvt.u32.f64	s0, d16
	movs	r5, #0
	strb.w	r0, [sp, #63]
	vmov	r4, s0
.LBB0_69:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_69
@ %bb.70:
	vcvt.s32.f32	s0, s16
	adds	r0, r6, r7
	add.w	r1, r0, #23
	rsb.w	r2, r7, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	mov.w	r8, #0
	vmov	r4, s0
	movs	r7, #0
	strb.w	r0, [sp, #63]
	asr.w	r5, r4, #31
.LBB0_71:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_71
@ %bb.72:
	adds	r0, r6, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r1, #10
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	ldr	r0, [r0, #28]
	strb.w	r1, [sp, #63]
	bl	__aeabi_f2lz
	mov	r4, r0
	mov	r5, r1
	mov.w	r8, #0
	movs	r7, #0
.LBB0_73:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_73
@ %bb.74:
	adds	r0, r6, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	vldr	d0, [r9, #48]
	strb.w	r0, [sp, #63]
	bl	llround
	mov	r4, r0
	mov	r5, r1
	mov.w	r8, #0
	movs	r7, #0
.LBB0_75:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_75
@ %bb.76:
	adds	r0, r6, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	vldr	d0, [r9, #56]
	strb.w	r0, [sp, #63]
	bl	llround
	mov	r4, r0
	mov	r5, r1
	mov.w	r8, #0
	movs	r7, #0
.LBB0_77:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_77
@ %bb.78:
	vorr	d0, d11, d11
	adds	r0, r6, r7
	movs	r3, #10
	add.w	r1, r0, #23
	rsb.w	r2, r7, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb.w	r3, [sp, #63]
	bl	floor
	vmov	r4, r5, d0
	mov.w	r8, #0
	movs	r7, #0
.LBB0_79:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_79
@ %bb.80:
	vorr	d0, d11, d11
	adds	r0, r6, r7
	movs	r3, #10
	add.w	r1, r0, #23
	rsb.w	r2, r7, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb.w	r3, [sp, #63]
	bl	ceil
	vmov	r4, r5, d0
	mov.w	r8, #0
	movs	r7, #0
.LBB0_81:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_81
@ %bb.82:
	vorr	d0, d11, d11
	adds	r0, r6, r7
	movs	r3, #10
	add.w	r1, r0, #23
	rsb.w	r2, r7, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb.w	r3, [sp, #63]
	bl	trunc
	vmov	r4, r5, d0
	mov.w	r8, #0
	movs	r7, #0
.LBB0_83:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_83
@ %bb.84:
	adds	r0, r6, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	vldr	d0, [r9, #48]
	strb.w	r0, [sp, #63]
	bl	round
	vmov	r4, r5, d0
	mov.w	r8, #0
	movs	r7, #0
.LBB0_85:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_85
@ %bb.86:
	adds	r0, r6, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	vldr	d0, [r9, #48]
	strb.w	r0, [sp, #63]
	bl	rint
	vmov	r4, r5, d0
	mov.w	r8, #0
	movs	r7, #0
.LBB0_87:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_87
@ %bb.88:
	adds	r0, r6, r7
	vmov.f32	s0, s16
	movs	r3, #10
	add.w	r1, r0, #23
	rsb.w	r2, r7, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb.w	r3, [sp, #63]
	bl	floorf
	vmov	r4, s0
	mov.w	r8, #0
	movs	r7, #0
	movs	r5, #0
.LBB0_89:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_89
@ %bb.90:
	vorr	d0, d10, d10
	adds	r0, r6, r7
	movs	r3, #10
	add.w	r1, r0, #23
	rsb.w	r2, r7, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb.w	r3, [sp, #63]
	vmov.f64	d1, d11
	bl	fmin
	vmov	r4, r5, d0
	mov.w	r8, #0
	movs	r7, #0
.LBB0_91:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_91
@ %bb.92:
	vorr	d0, d12, d12
	adds	r0, r6, r7
	movs	r3, #10
	add.w	r1, r0, #23
	rsb.w	r2, r7, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb.w	r3, [sp, #63]
	vmov.f64	d1, d11
	bl	fmax
	vmov	r4, r5, d0
	mov.w	r8, #0
	movs	r7, #0
.LBB0_93:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_93
@ %bb.94:
	adds	r0, r6, r7
	movs	r3, #10
	vmov.f32	s0, s29
	add.w	r1, r0, #23
	vmov.f32	s1, s16
	rsb.w	r2, r7, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb.w	r3, [sp, #63]
	bl	fminf
	vmov	r4, s0
	mov.w	r8, #0
	movs	r7, #0
	movs	r5, #0
.LBB0_95:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_95
@ %bb.96:
	vcmp.f64	d10, d11
	adds	r0, r6, r7
	movs	r3, #10
	add.w	r1, r0, #23
	rsb.w	r2, r7, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb.w	r3, [sp, #63]
	movs	r4, #0
	mov.w	r8, #0
	vmrs	APSR_nzcv, fpscr
	it	mi
	movmi	r4, #1
	vcmp.f64	d10, d10
	mov.w	r7, #0
	mov.w	r5, #0
	vmrs	APSR_nzcv, fpscr
	it	vc
	addvc	r4, #20
	vcmp.f64	d10, d11
	vmrs	APSR_nzcv, fpscr
	it	gt
	addgt	r4, #2
	vcmp.f64	d10, d11
	it	ge
	addge	r4, #8
	vmrs	APSR_nzcv, fpscr
	it	ne
	orrne	r4, r4, #32
	vldr	d16, [sp, #24]                  @ 8-byte Reload
	vcmp.f64	d16, #0
	vmrs	APSR_nzcv, fpscr
	it	eq
	orreq	r4, r4, #8192
	vcmp.f32	s29, s16
	vmrs	APSR_nzcv, fpscr
	it	mi
	orrmi	r4, r4, #2048
	vcmp.f32	s16, s29
	vmrs	APSR_nzcv, fpscr
	it	ls
	orrls	r4, r4, #4096
	vcmp.f64	d12, d10
	vmrs	APSR_nzcv, fpscr
	it	mi
	orrmi	r4, r4, #64
	vcmp.f64	d12, d12
	it	gt
	orrgt	r4, r4, #128
	vmrs	APSR_nzcv, fpscr
	ite	vc
	orrvc	r4, r4, #256
	orrvs	r4, r4, #512
	vcmp.f64	d12, d10
	vmrs	APSR_nzcv, fpscr
	it	lt
	orrlt	r4, r4, #1024
.LBB0_97:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_97
@ %bb.98:
	vmov.i32	d16, #0x0
	adds	r0, r6, r7
	movs	r3, #1
	add.w	r1, r0, #23
	rsb.w	r2, r7, #1
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	vmov.f64	d17, #1.000000e+00
	vldr	s18, .LCPI0_0
	vmov.f64	d18, d17
.LBB0_99:                               @ =>This Inner Loop Header: Depth=1
	vdiv.f64	d19, d17, d18
	vmov	s0, r3
	adds	r3, #1
	vcvt.f32.s32	s0, s0
	cmp	r3, #101
	vadd.f64	d18, d18, d17
	vfma.f32	s18, s28, s0
	vadd.f64	d16, d16, d19
	bne	.LBB0_99
@ %bb.100:
	vmov	r4, r5, d16
	movs	r0, #10
	mov.w	r8, #0
	movs	r7, #0
	strb.w	r0, [sp, #63]
.LBB0_101:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_101
@ %bb.102:
	adds	r0, r6, r7
	vmov	r4, s18
	add.w	r1, r0, #23
	rsb.w	r2, r7, #1
	movs	r3, #10
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov.w	r8, #0
	movs	r7, #0
	movs	r5, #0
	strb.w	r3, [sp, #63]
.LBB0_103:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_103
@ %bb.104:
	vcmp.f64	d10, d13
	adds	r0, r6, r7
	add.w	r1, r0, #23
	rsb.w	r2, r7, #1
	movs	r7, #4
	movs	r0, #1
	mov.w	r8, #0
	vmrs	APSR_nzcv, fpscr
	it	gt
	vmovgt.f64	d13, d10
	vmov	r4, r5, d13
	@APP
	svc	#0
	@NO_APP
	mov.w	r0, #10
	mov.w	r7, #0
	strb.w	r0, [sp, #63]
.LBB0_105:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_105
@ %bb.106:
	vcmp.f32	s29, s16
	adds	r0, r6, r7
	add.w	r1, r0, #23
	rsb.w	r2, r7, #1
	movs	r7, #4
	movs	r0, #1
	mov.w	r8, #0
	movs	r5, #0
	vmrs	APSR_nzcv, fpscr
	it	mi
	vmovmi.f32	s16, s29
	vmov	r4, s16
	@APP
	svc	#0
	@NO_APP
	mov.w	r0, #10
	mov.w	r7, #0
	strb.w	r0, [sp, #63]
.LBB0_107:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	adds	r3, r6, r7
	subs	r7, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r8, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_107
@ %bb.108:
	adds	r0, r6, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #0
	add	sp, #64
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
	.eabi_attribute	30, 3	@ Tag_ABI_optimization_goals

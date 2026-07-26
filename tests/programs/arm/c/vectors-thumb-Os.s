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
	.file	"vectors.c"
	.globl	main                            @ -- Begin function main
	.p2align	1
	.type	main,%function
	.code	16                              @ @main
	.thumb_func
main:
	.fnstart
@ %bb.0:
	.save	{r7, lr}
	push	{r7, lr}
	bl	fill
	bl	arith
	bl	report
	bl	logic
	bl	report
	bl	widen
	bl	report
	bl	reduce
	bl	shuffle
	bl	report
	movs	r0, #0
	pop	{r7, pc}
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	3                               @ -- Begin function fill
	.type	fill,%function
	.code	16                              @ @fill
	.thumb_func
fill:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push.w	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	ldr	r2, .LCPI1_1
	movs	r0, #7
	ldr	r3, .LCPI1_2
	movs	r1, #0
	ldr	r4, .LCPI1_3
.LPC1_0:
	add	r2, pc
	ldr	r5, .LCPI1_4
.LPC1_1:
	add	r3, pc
	vldr	d16, .LCPI1_0
.LPC1_2:
	add	r4, pc
.LPC1_3:
	add	r5, pc
	vmov.f32	s0, #2.500000e-01
	vmov.f32	s2, #1.250000e-01
.LBB1_1:                                @ =>This Inner Loop Header: Depth=1
	movw	r7, #20077
	movw	r6, #12345
	movt	r7, #16838
	lsl.w	r12, r1, #1
	mla	r0, r0, r7, r6
	movw	r7, #12737
	movt	r7, #20833
	mov	r8, r2
	umull	r6, r11, r0, r7
	movw	r7, #7919
	umull	r9, r10, r0, r7
	movw	r7, #61441
	movt	r7, #255
	umull	r6, lr, r0, r7
	ldr	r7, .LCPI1_5
	lsr.w	r6, r0, #3
.LPC1_4:
	add	r7, pc
	strh.w	r6, [r7, r12]
	movw	r6, #21387
	movt	r6, #1539
	ldr	r2, .LCPI1_6
	umull	r6, r7, r0, r6
	lsr.w	r6, r0, #11
.LPC1_5:
	add	r2, pc
	strh.w	r6, [r2, r12]
	lsr.w	r2, r0, #5
	ldr	r6, .LCPI1_7
.LPC1_6:
	add	r6, pc
	strb	r2, [r6, r1]
	lsr.w	r2, r0, #17
	ldr	r6, .LCPI1_8
.LPC1_7:
	add	r6, pc
	strb	r2, [r6, r1]
	subs	r2, r0, r7
	add.w	r2, r7, r2, lsr #1
	lsr.w	r7, lr, #4
	add.w	r7, r7, r7, lsl #12
	lsrs	r2, r2, #10
	subs	r7, r0, r7
	movw	r6, #2001
	vmov	s4, r7
	sub.w	r7, r0, r11
	mls	r2, r2, r6, r0
	add.w	r7, r11, r7, lsr #1
	vcvt.f64.s32	d17, s4
	movs	r6, #0
	mov	lr, r3
	movw	r3, #19923
	movt	r6, #65472
	add.w	r12, r6, r0, lsr #8
	lsr.w	r7, r7, #9
	movw	r6, #777
	vmul.f64	d17, d17, d16
	movt	r3, #4194
	mls	r7, r7, r6, r0
	sub.w	r2, r2, #1000
	umull	r3, r6, r0, r3
	vmov	s6, r2
	vcvt.f32.s32	s6, s6
	mov.w	r2, #1000
	vmov	s4, r7
	vcvt.f32.s32	s4, s4
	lsrs	r3, r6, #6
	vmul.f32	s6, s6, s2
	mls	r2, r3, r2, r0
	ldr	r3, .LCPI1_9
	vmul.f32	s4, s4, s0
.LPC1_8:
	add	r3, pc
	str.w	r12, [r3, r1, lsl #2]
	ldr	r3, .LCPI1_10
	sub.w	r2, r2, #500
	vstmia	r4!, {s6}
.LPC1_9:
	add	r3, pc
	str.w	r2, [r3, r1, lsl #2]
	sub.w	r2, r10, #256
	strd	r9, r2, [r5], #8
	adds	r1, #1
	mov	r3, lr
	mov	r2, r8
	add.w	r3, lr, #4
	add.w	r2, r8, #8
	cmp	r1, #203
	vstr	d17, [r8]
	vstr	s4, [lr]
	bne.w	.LBB1_1
@ %bb.2:
	pop.w	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	3
@ %bb.3:
.LCPI1_0:
	.long	0                               @ double 0.0625
	.long	1068498944
.LCPI1_1:
	.long	d-(.LPC1_0+4)
.LCPI1_2:
	.long	g-(.LPC1_1+4)
.LCPI1_3:
	.long	f-(.LPC1_2+4)
.LCPI1_4:
	.long	l-(.LPC1_3+4)
.LCPI1_5:
	.long	s-(.LPC1_4+4)
.LCPI1_6:
	.long	t-(.LPC1_5+4)
.LCPI1_7:
	.long	u-(.LPC1_6+4)
.LCPI1_8:
	.long	w-(.LPC1_7+4)
.LCPI1_9:
	.long	a-(.LPC1_8+4)
.LCPI1_10:
	.long	b-(.LPC1_9+4)
.Lfunc_end1:
	.size	fill, .Lfunc_end1-fill
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function arith
	.type	arith,%function
	.code	16                              @ @arith
	.thumb_func
arith:
	.fnstart
@ %bb.0:
	movs	r0, #0
.LBB2_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r1, .LCPI2_0
.LPC2_0:
	add	r1, pc
	ldr.w	r1, [r1, r0, lsl #2]
	ldr	r2, .LCPI2_1
.LPC2_1:
	add	r2, pc
	add.w	r1, r1, r1, lsl #1
	ldr.w	r2, [r2, r0, lsl #2]
	sub.w	r2, r2, r2, asr #2
	add	r1, r2
	ldr	r2, .LCPI2_2
.LPC2_2:
	add	r2, pc
	str.w	r1, [r2, r0, lsl #2]
	adds	r0, #1
	cmp	r0, #203
	bne	.LBB2_1
@ %bb.2:
	.save	{r4, r5, r7, lr}
	push	{r4, r5, r7, lr}
	ldr	r2, .LCPI2_3
	movs	r0, #0
.LPC2_3:
	add	r2, pc
.LBB2_3:                                @ =>This Inner Loop Header: Depth=1
	lsl.w	r1, r0, #1
	adds	r0, #1
	ldrh	r3, [r2, r1]
	cmp	r0, #203
	ldr	r4, .LCPI2_4
.LPC2_4:
	add	r4, pc
	ldrh	r4, [r4, r1]
	mul	r3, r4, r3
	add.w	r3, r3, #5
	strh	r3, [r2, r1]
	bne	.LBB2_3
@ %bb.4:
	ldr	r1, .LCPI2_5
	movs	r0, #0
.LPC2_5:
	add	r1, pc
.LBB2_5:                                @ =>This Inner Loop Header: Depth=1
	ldrb	r2, [r1, r0]
	ldr	r3, .LCPI2_6
.LPC2_6:
	add	r3, pc
	ldrb	r3, [r3, r0]
	add	r2, r3
	strb	r2, [r1, r0]
	adds	r0, #1
	cmp	r0, #203
	bne	.LBB2_5
@ %bb.6:
	movs	r0, #0
	mov.w	r12, #3
.LBB2_7:                                @ =>This Inner Loop Header: Depth=1
	ldr	r2, .LCPI2_7
.LPC2_7:
	add	r2, pc
	ldr	r3, [r2, r0]
	adds	r4, r2, r0
	ldr	r1, [r4, #4]
	umull	lr, r5, r3, r12
	lsr.w	r3, r3, #5
	orr.w	r3, r3, r1, lsl #27
	adds.w	r3, r3, lr
	str	r3, [r2, r0]
	add.w	r2, r1, r1, lsl #1
	add.w	r0, r0, #8
	add	r2, r5
	adc.w	r1, r2, r1, asr #5
	cmp.w	r0, #1624
	str	r1, [r4, #4]
	bne	.LBB2_7
@ %bb.8:
	ldr	r2, .LCPI2_8
	movs	r0, #0
	vmov.f32	s0, #1.500000e+00
.LPC2_8:
	add	r2, pc
	pop.w	{r4, r5, r7, lr}
.LBB2_9:                                @ =>This Inner Loop Header: Depth=1
	ldr	r1, .LCPI2_9
	vmov.f32	s6, s0
.LPC2_9:
	add	r1, pc
	add	r1, r0
	vldr	s2, [r1]
	adds	r1, r2, r0
	vldr	s4, [r1]
	adds	r0, #4
	vmla.f32	s6, s4, s2
	cmp.w	r0, #812
	vstr	s6, [r1]
	bne	.LBB2_9
@ %bb.10:
	movs	r0, #0
	vmov.f64	d16, #-2.500000e-01
	vmov.f64	d17, #5.000000e-01
.LBB2_11:                               @ =>This Inner Loop Header: Depth=1
	ldr	r1, .LCPI2_10
.LPC2_10:
	add	r1, pc
	add	r1, r0
	adds	r0, #8
	vldr	d18, [r1]
	cmp.w	r0, #1624
	vmul.f64	d19, d18, d16
	vmla.f64	d19, d18, d17
	vstr	d19, [r1]
	bne	.LBB2_11
@ %bb.12:
	bx	lr
	.p2align	2
@ %bb.13:
.LCPI2_0:
	.long	b-(.LPC2_0+4)
.LCPI2_1:
	.long	a-(.LPC2_1+4)
.LCPI2_2:
	.long	c-(.LPC2_2+4)
.LCPI2_3:
	.long	s-(.LPC2_3+4)
.LCPI2_4:
	.long	t-(.LPC2_4+4)
.LCPI2_5:
	.long	u-(.LPC2_5+4)
.LCPI2_6:
	.long	w-(.LPC2_6+4)
.LCPI2_7:
	.long	l-(.LPC2_7+4)
.LCPI2_8:
	.long	f-(.LPC2_8+4)
.LCPI2_9:
	.long	g-(.LPC2_9+4)
.LCPI2_10:
	.long	d-(.LPC2_10+4)
.Lfunc_end2:
	.size	arith, .Lfunc_end2-arith
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function report
	.type	report,%function
	.code	16                              @ @report
	.thumb_func
report:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push.w	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#28
	sub	sp, #28
	movw	r4, #4016
	movw	r10, #899
	movt	r4, #5221
	movt	r10, #29597
	movs	r0, #0
	mov.w	r12, #256
	movw	r11, #435
	movw	r1, #811
	movs	r2, #0
	mov	r6, r10
	mov	r7, r4
.LBB3_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r3, .LCPI3_11
.LPC3_0:
	add	r3, pc
	ldrb	r3, [r3, r0]
	eor.w	r3, r3, r6
	umull	r6, r5, r3, r11
	mla	r3, r3, r12, r5
	mla	r7, r7, r11, r3
	adds	r3, r0, #1
	adc	r5, r2, #0
	subs	r0, r0, r1
	sbcs	r0, r2, #0
	mov	r0, r3
	mov	r2, r5
	blo	.LBB3_1
	b	.LBB3_3
	.p2align	2
@ %bb.2:
.LCPI3_11:
	.long	a-(.LPC3_0+4)
	.p2align	1
.LBB3_3:
	movs	r0, #10
	mov.w	r8, #0
	add.w	r9, sp, #4
	movs	r5, #0
	strb.w	r0, [sp, #27]
.LBB3_4:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r7
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r5
	subs	r5, #1
	sub.w	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r6, #9
	sbcs.w	r2, r8, r7
	mov	r6, r0
	mov	r7, r1
	blo	.LBB3_4
@ %bb.5:
	add.w	r0, r9, r5
	rsb.w	r2, r5, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r1, #0
	movw	r12, #811
	movs	r2, #0
	mov	r6, r10
	mov	r7, r4
	mov.w	r0, #256
.LBB3_6:                                @ =>This Inner Loop Header: Depth=1
	ldr	r3, .LCPI3_12
.LPC3_1:
	add	r3, pc
	ldrb	r3, [r3, r1]
	eor.w	r3, r3, r6
	umull	r6, r5, r3, r11
	mla	r3, r3, r0, r5
	mla	r7, r7, r11, r3
	adds	r3, r1, #1
	adc	r5, r2, #0
	subs.w	r1, r1, r12
	sbcs	r1, r2, #0
	mov	r1, r3
	mov	r2, r5
	blo	.LBB3_6
	b	.LBB3_8
	.p2align	2
@ %bb.7:
.LCPI3_12:
	.long	b-(.LPC3_1+4)
	.p2align	1
.LBB3_8:
	movs	r0, #10
	mov.w	r8, #0
	movs	r5, #0
	strb.w	r0, [sp, #27]
.LBB3_9:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r7
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r5
	subs	r5, #1
	sub.w	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r6, #9
	sbcs.w	r2, r8, r7
	mov	r6, r0
	mov	r7, r1
	blo	.LBB3_9
@ %bb.10:
	add.w	r0, r9, r5
	rsb.w	r2, r5, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r1, #0
	movw	r12, #811
	movs	r2, #0
	mov	r6, r10
	mov	r7, r4
	mov.w	r0, #256
.LBB3_11:                               @ =>This Inner Loop Header: Depth=1
	ldr	r3, .LCPI3_13
.LPC3_2:
	add	r3, pc
	ldrb	r3, [r3, r1]
	eor.w	r3, r3, r6
	umull	r6, r5, r3, r11
	mla	r3, r3, r0, r5
	mla	r7, r7, r11, r3
	adds	r3, r1, #1
	adc	r5, r2, #0
	subs.w	r1, r1, r12
	sbcs	r1, r2, #0
	mov	r1, r3
	mov	r2, r5
	blo	.LBB3_11
	b	.LBB3_13
	.p2align	2
@ %bb.12:
.LCPI3_13:
	.long	c-(.LPC3_2+4)
	.p2align	1
.LBB3_13:
	movs	r0, #10
	mov.w	r8, #0
	movs	r5, #0
	strb.w	r0, [sp, #27]
.LBB3_14:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r7
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r5
	subs	r5, #1
	sub.w	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r6, #9
	sbcs.w	r2, r8, r7
	mov	r6, r0
	mov	r7, r1
	blo	.LBB3_14
@ %bb.15:
	add.w	r0, r9, r5
	rsb.w	r2, r5, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r1, #0
	movw	r12, #405
	movs	r2, #0
	mov	r6, r10
	mov	r7, r4
	mov.w	r0, #256
.LBB3_16:                               @ =>This Inner Loop Header: Depth=1
	ldr	r3, .LCPI3_14
.LPC3_3:
	add	r3, pc
	ldrb	r3, [r3, r1]
	eor.w	r3, r3, r6
	umull	r6, r5, r3, r11
	mla	r3, r3, r0, r5
	mla	r7, r7, r11, r3
	adds	r3, r1, #1
	adc	r5, r2, #0
	subs.w	r1, r1, r12
	sbcs	r1, r2, #0
	mov	r1, r3
	mov	r2, r5
	blo	.LBB3_16
	b	.LBB3_18
	.p2align	2
@ %bb.17:
.LCPI3_14:
	.long	s-(.LPC3_3+4)
	.p2align	1
.LBB3_18:
	movs	r0, #10
	mov.w	r8, #0
	movs	r5, #0
	strb.w	r0, [sp, #27]
.LBB3_19:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r7
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r5
	subs	r5, #1
	sub.w	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r6, #9
	sbcs.w	r2, r8, r7
	mov	r6, r0
	mov	r7, r1
	blo	.LBB3_19
@ %bb.20:
	add.w	r0, r9, r5
	rsb.w	r2, r5, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r1, #0
	movw	r12, #405
	movs	r2, #0
	mov	r6, r10
	mov	r7, r4
	mov.w	r0, #256
.LBB3_21:                               @ =>This Inner Loop Header: Depth=1
	ldr	r3, .LCPI3_4
.LPC3_4:
	add	r3, pc
	ldrb	r3, [r3, r1]
	eor.w	r3, r3, r6
	umull	r6, r5, r3, r11
	mla	r3, r3, r0, r5
	mla	r7, r7, r11, r3
	adds	r3, r1, #1
	adc	r5, r2, #0
	subs.w	r1, r1, r12
	sbcs	r1, r2, #0
	mov	r1, r3
	mov	r2, r5
	blo	.LBB3_21
@ %bb.22:
	movs	r0, #10
	mov.w	r8, #0
	movs	r5, #0
	strb.w	r0, [sp, #27]
.LBB3_23:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r7
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r5
	subs	r5, #1
	sub.w	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r6, #9
	sbcs.w	r2, r8, r7
	mov	r6, r0
	mov	r7, r1
	blo	.LBB3_23
@ %bb.24:
	add.w	r0, r9, r5
	rsb.w	r2, r5, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #0
	movs	r1, #0
	mov	r6, r10
	mov	r7, r4
	mov.w	r5, #256
.LBB3_25:                               @ =>This Inner Loop Header: Depth=1
	ldr	r2, .LCPI3_5
.LPC3_5:
	add	r2, pc
	ldrb	r2, [r2, r0]
	eor.w	r2, r2, r6
	umull	r6, r3, r2, r11
	mla	r2, r2, r5, r3
	mla	r7, r7, r11, r2
	adds	r2, r0, #1
	adc	r3, r1, #0
	subs	r0, #202
	sbcs	r0, r1, #0
	mov	r0, r2
	mov	r1, r3
	blo	.LBB3_25
@ %bb.26:
	movs	r0, #10
	mov.w	r8, #0
	movs	r5, #0
	strb.w	r0, [sp, #27]
.LBB3_27:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r7
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r5
	subs	r5, #1
	sub.w	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r6, #9
	sbcs.w	r2, r8, r7
	mov	r6, r0
	mov	r7, r1
	blo	.LBB3_27
@ %bb.28:
	add.w	r0, r9, r5
	rsb.w	r2, r5, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #0
	movs	r1, #0
	mov	r6, r10
	mov	r7, r4
	mov.w	r5, #256
.LBB3_29:                               @ =>This Inner Loop Header: Depth=1
	ldr	r2, .LCPI3_6
.LPC3_6:
	add	r2, pc
	ldrb	r2, [r2, r0]
	eor.w	r2, r2, r6
	umull	r6, r3, r2, r11
	mla	r2, r2, r5, r3
	mla	r7, r7, r11, r2
	adds	r2, r0, #1
	adc	r3, r1, #0
	subs	r0, #202
	sbcs	r0, r1, #0
	mov	r0, r2
	mov	r1, r3
	blo	.LBB3_29
@ %bb.30:
	movs	r0, #10
	mov.w	r8, #0
	movs	r5, #0
	strb.w	r0, [sp, #27]
.LBB3_31:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r7
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r5
	subs	r5, #1
	sub.w	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r6, #9
	sbcs.w	r2, r8, r7
	mov	r6, r0
	mov	r7, r1
	blo	.LBB3_31
@ %bb.32:
	add.w	r0, r9, r5
	rsb.w	r2, r5, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r1, #0
	movw	r12, #1623
	movs	r2, #0
	mov	r6, r10
	mov	r7, r4
	mov.w	r0, #256
.LBB3_33:                               @ =>This Inner Loop Header: Depth=1
	ldr	r3, .LCPI3_7
.LPC3_7:
	add	r3, pc
	ldrb	r3, [r3, r1]
	eor.w	r3, r3, r6
	umull	r6, r5, r3, r11
	mla	r3, r3, r0, r5
	mla	r7, r7, r11, r3
	adds	r3, r1, #1
	adc	r5, r2, #0
	subs.w	r1, r1, r12
	sbcs	r1, r2, #0
	mov	r1, r3
	mov	r2, r5
	blo	.LBB3_33
@ %bb.34:
	movs	r0, #10
	mov.w	r8, #0
	movs	r5, #0
	strb.w	r0, [sp, #27]
.LBB3_35:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r7
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r5
	subs	r5, #1
	sub.w	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r6, #9
	sbcs.w	r2, r8, r7
	mov	r6, r0
	mov	r7, r1
	blo	.LBB3_35
@ %bb.36:
	add.w	r0, r9, r5
	rsb.w	r2, r5, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r1, #0
	movw	r12, #811
	movs	r2, #0
	mov	r6, r10
	mov	r7, r4
	mov.w	r0, #256
.LBB3_37:                               @ =>This Inner Loop Header: Depth=1
	ldr	r3, .LCPI3_8
.LPC3_8:
	add	r3, pc
	ldrb	r3, [r3, r1]
	eor.w	r3, r3, r6
	umull	r6, r5, r3, r11
	mla	r3, r3, r0, r5
	mla	r7, r7, r11, r3
	adds	r3, r1, #1
	adc	r5, r2, #0
	subs.w	r1, r1, r12
	sbcs	r1, r2, #0
	mov	r1, r3
	mov	r2, r5
	blo	.LBB3_37
@ %bb.38:
	movs	r0, #10
	mov.w	r8, #0
	movs	r5, #0
	strb.w	r0, [sp, #27]
.LBB3_39:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r7
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r5
	subs	r5, #1
	sub.w	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r6, #9
	sbcs.w	r2, r8, r7
	mov	r6, r0
	mov	r7, r1
	blo	.LBB3_39
@ %bb.40:
	add.w	r0, r9, r5
	rsb.w	r2, r5, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r1, #0
	movw	r12, #811
	movs	r2, #0
	mov	r6, r10
	mov	r7, r4
	mov.w	r0, #256
.LBB3_41:                               @ =>This Inner Loop Header: Depth=1
	ldr	r3, .LCPI3_9
.LPC3_9:
	add	r3, pc
	ldrb	r3, [r3, r1]
	eor.w	r3, r3, r6
	umull	r6, r5, r3, r11
	mla	r3, r3, r0, r5
	mla	r7, r7, r11, r3
	adds	r3, r1, #1
	adc	r5, r2, #0
	subs.w	r1, r1, r12
	sbcs	r1, r2, #0
	mov	r1, r3
	mov	r2, r5
	blo	.LBB3_41
@ %bb.42:
	movs	r0, #10
	mov.w	r8, #0
	movs	r5, #0
	strb.w	r0, [sp, #27]
.LBB3_43:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r7
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r5
	subs	r5, #1
	sub.w	r2, r6, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r6, #9
	sbcs.w	r2, r8, r7
	mov	r6, r0
	mov	r7, r1
	blo	.LBB3_43
@ %bb.44:
	add.w	r0, r9, r5
	rsb.w	r2, r5, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r1, #0
	movw	r0, #1623
	movs	r2, #0
	mov.w	r6, #256
.LBB3_45:                               @ =>This Inner Loop Header: Depth=1
	ldr	r3, .LCPI3_10
.LPC3_10:
	add	r3, pc
	ldrb	r3, [r3, r1]
	eor.w	r3, r3, r10
	umull	r10, r7, r3, r11
	mla	r3, r3, r6, r7
	mla	r4, r4, r11, r3
	adds	r3, r1, #1
	adc	r7, r2, #0
	subs	r1, r1, r0
	sbcs	r1, r2, #0
	mov	r1, r3
	mov	r2, r7
	blo	.LBB3_45
@ %bb.46:
	movs	r0, #10
	movs	r6, #0
	movs	r5, #0
	strb.w	r0, [sp, #27]
.LBB3_47:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r10
	mov	r1, r4
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r9, r5
	subs	r5, #1
	sub.w	r2, r10, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r10, #9
	sbcs.w	r2, r6, r4
	mov	r10, r0
	mov	r4, r1
	blo	.LBB3_47
@ %bb.48:
	add.w	r0, r9, r5
	rsb.w	r2, r5, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	add	sp, #28
	pop.w	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.49:
.LCPI3_4:
	.long	t-(.LPC3_4+4)
.LCPI3_5:
	.long	u-(.LPC3_5+4)
.LCPI3_6:
	.long	w-(.LPC3_6+4)
.LCPI3_7:
	.long	l-(.LPC3_7+4)
.LCPI3_8:
	.long	f-(.LPC3_8+4)
.LCPI3_9:
	.long	g-(.LPC3_9+4)
.LCPI3_10:
	.long	d-(.LPC3_10+4)
.Lfunc_end3:
	.size	report, .Lfunc_end3-report
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function logic
	.type	logic,%function
	.code	16                              @ @logic
	.thumb_func
logic:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	ldr	r1, .LCPI4_0
	movs	r2, #0
	ldr	r0, .LCPI4_1
	movw	r12, #65295
	ldr	r4, .LCPI4_2
.LPC4_0:
	add	r1, pc
.LPC4_1:
	add	r0, pc
.LPC4_2:
	add	r4, pc
.LBB4_1:                                @ =>This Inner Loop Header: Depth=1
	ldr.w	lr, [r1, r2, lsl #2]
	ldr.w	r3, [r0, r2, lsl #2]
	and.w	lr, lr, r12
	eor	r3, r3, #85
	orr.w	r3, r3, lr
	str.w	r3, [r4, r2, lsl #2]
	adds	r2, #1
	cmp	r2, #203
	bne	.LBB4_1
@ %bb.2:
	movs	r2, #0
.LBB4_3:                                @ =>This Inner Loop Header: Depth=1
	ldr.w	r3, [r0, r2, lsl #2]
	ldr.w	r4, [r1, r2, lsl #2]
	cmp	r4, r3
	it	gt
	movgt	r3, r4
	str.w	r3, [r1, r2, lsl #2]
	adds	r2, #1
	cmp	r2, #203
	bne	.LBB4_3
@ %bb.4:
	movs	r1, #0
.LBB4_5:                                @ =>This Inner Loop Header: Depth=1
	ldr.w	r2, [r0, r1, lsl #2]
	cmp	r2, #0
	bpl	.LBB4_7
@ %bb.6:                                @   in Loop: Header=BB4_5 Depth=1
	rsbs	r2, r2, #0
.LBB4_7:                                @   in Loop: Header=BB4_5 Depth=1
	str.w	r2, [r0, r1, lsl #2]
	adds	r1, #1
	cmp	r1, #203
	bne	.LBB4_5
@ %bb.8:
	ldr	r2, .LCPI4_3
	movs	r0, #0
.LPC4_3:
	add	r2, pc
.LBB4_9:                                @ =>This Inner Loop Header: Depth=1
	ldr	r1, .LCPI4_4
	ldrb	r3, [r2, r0]
.LPC4_4:
	add	r1, pc
	ldrb	r1, [r1, r0]
	subs	r4, r1, r3
	it	lo
	sublo	r4, r3, r1
	strb	r4, [r2, r0]
	adds	r0, #1
	cmp	r0, #203
	bne	.LBB4_9
@ %bb.10:
	ldr	r2, .LCPI4_5
	movs	r0, #0
.LPC4_5:
	add	r2, pc
.LBB4_11:                               @ =>This Inner Loop Header: Depth=1
	lsl.w	r1, r0, #1
	adds	r0, #1
	ldrh	r3, [r2, r1]
	ldr	r4, .LCPI4_6
.LPC4_6:
	add	r4, pc
	ldrh.w	r12, [r4, r1]
	lsl.w	r4, r3, #1
	cmp	r3, r12
	it	eq
	moveq	r4, #1
	cmp	r0, #203
	strh	r4, [r2, r1]
	bne	.LBB4_11
@ %bb.12:
	ldr	r2, .LCPI4_7
	movs	r0, #0
.LPC4_7:
	add	r2, pc
.LBB4_13:                               @ =>This Inner Loop Header: Depth=1
	ldr	r1, .LCPI4_8
.LPC4_8:
	add	r1, pc
	add	r1, r0
	vldr	s0, [r1]
	adds	r1, r2, r0
	vldr	s2, [r1]
	adds	r0, #4
	vcmp.f32	s2, s0
	vmrs	APSR_nzcv, fpscr
	it	mi
	vmovmi.f32	s2, s0
	cmp.w	r0, #812
	vstr	s2, [r1]
	bne	.LBB4_13
@ %bb.14:
	pop	{r4, pc}
	.p2align	2
@ %bb.15:
.LCPI4_0:
	.long	a-(.LPC4_0+4)
.LCPI4_1:
	.long	b-(.LPC4_1+4)
.LCPI4_2:
	.long	c-(.LPC4_2+4)
.LCPI4_3:
	.long	u-(.LPC4_3+4)
.LCPI4_4:
	.long	w-(.LPC4_4+4)
.LCPI4_5:
	.long	t-(.LPC4_5+4)
.LCPI4_6:
	.long	s-(.LPC4_6+4)
.LCPI4_7:
	.long	f-(.LPC4_7+4)
.LCPI4_8:
	.long	g-(.LPC4_8+4)
.Lfunc_end4:
	.size	logic, .Lfunc_end4-logic
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function widen
	.type	widen,%function
	.code	16                              @ @widen
	.thumb_func
widen:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, lr}
	push	{r4, r5, r6, r7, lr}
	ldr	r2, .LCPI5_0
	movs	r1, #0
	ldr	r4, .LCPI5_1
	ldr	r7, .LCPI5_2
.LPC5_0:
	add	r2, pc
.LPC5_1:
	add	r4, pc
.LPC5_2:
	add	r7, pc
.LBB5_1:                                @ =>This Inner Loop Header: Depth=1
	lsl.w	r0, r1, #1
	ldrsh	r3, [r2, r0]
	ldrsh	r0, [r4, r0]
	mul	r3, r0, r3
	str.w	r3, [r7, r1, lsl #2]
	adds	r1, #1
	cmp	r1, #203
	bne	.LBB5_1
@ %bb.2:
	ldr	r1, .LCPI5_3
	movs	r3, #0
.LPC5_3:
	add	r1, pc
.LBB5_3:                                @ =>This Inner Loop Header: Depth=1
	ldrb	r5, [r1, r3]
	ldr	r4, .LCPI5_4
.LPC5_4:
	add	r4, pc
	ldrb	r4, [r4, r3]
	add	r5, r4
	strh.w	r5, [r2, r3, lsl #1]
	adds	r3, #1
	cmp	r3, #203
	bne	.LBB5_3
@ %bb.4:
	ldr	r5, .LCPI5_5
	movs	r4, #0
	ldr	r3, .LCPI5_6
	ldr	r2, .LCPI5_7
.LPC5_5:
	add	r5, pc
.LPC5_6:
	add	r3, pc
.LPC5_7:
	add	r2, pc
.LBB5_5:                                @ =>This Inner Loop Header: Depth=1
	ldr.w	r0, [r3, r4, lsl #2]
	ldr.w	r6, [r2, r4, lsl #2]
	adds	r4, #1
	cmp	r4, #203
	smull	r0, r6, r6, r0
	strd	r0, r6, [r5], #8
	bne	.LBB5_5
@ %bb.6:
	ldr	r5, .LCPI5_8
	movs	r4, #0
.LPC5_8:
	add	r5, pc
.LBB5_7:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, .LCPI5_9
.LPC5_9:
	add	r0, pc
	add	r0, r4
	adds	r4, #4
	vldr	s0, [r0]
	cmp.w	r4, #812
	vcvt.f64.f32	d16, s0
	vstmia	r5!, {d16}
	bne	.LBB5_7
@ %bb.8:
	ldr	r4, .LCPI5_10
	movs	r5, #0
.LPC5_10:
	add	r4, pc
.LBB5_9:                                @ =>This Inner Loop Header: Depth=1
	adds	r0, r4, r5
	vldr	s0, [r0]
	vcvt.s32.f32	s0, s0
	vmov	r0, s0
	str	r0, [r3, r5]
	adds	r5, #4
	cmp.w	r5, #812
	bne	.LBB5_9
@ %bb.10:
	movs	r3, #0
.LBB5_11:                               @ =>This Inner Loop Header: Depth=1
	adds	r0, r2, r3
	vldr	s0, [r0]
	adds	r0, r4, r3
	vcvt.f32.s32	s0, s0
	adds	r3, #4
	cmp.w	r3, #812
	vstr	s0, [r0]
	bne	.LBB5_11
@ %bb.12:
	movs	r2, #0
.LBB5_13:                               @ =>This Inner Loop Header: Depth=1
	ldr.w	r0, [r7, r2, lsl #2]
	lsr.w	r0, r0, #4
	strb	r0, [r1, r2]
	adds	r2, #1
	cmp	r2, #203
	bne	.LBB5_13
@ %bb.14:
	pop	{r4, r5, r6, r7, pc}
	.p2align	2
@ %bb.15:
.LCPI5_0:
	.long	s-(.LPC5_0+4)
.LCPI5_1:
	.long	t-(.LPC5_1+4)
.LCPI5_2:
	.long	c-(.LPC5_2+4)
.LCPI5_3:
	.long	u-(.LPC5_3+4)
.LCPI5_4:
	.long	w-(.LPC5_4+4)
.LCPI5_5:
	.long	l-(.LPC5_5+4)
.LCPI5_6:
	.long	a-(.LPC5_6+4)
.LCPI5_7:
	.long	b-(.LPC5_7+4)
.LCPI5_8:
	.long	d-(.LPC5_8+4)
.LCPI5_9:
	.long	f-(.LPC5_9+4)
.LCPI5_10:
	.long	g-(.LPC5_10+4)
.Lfunc_end5:
	.size	widen, .Lfunc_end5-widen
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function reduce
	.type	reduce,%function
	.code	16                              @ @reduce
	.thumb_func
reduce:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push.w	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#4
	sub	sp, #4
	.vsave	{d8}
	vpush	{d8}
	.pad	#24
	sub	sp, #24
	ldr	r0, .LCPI6_1
	movs	r6, #1
	movs	r7, #0
	movt	r6, #32768
	mvn	r10, #-2147483648
	movs	r4, #0
	movs	r1, #0
.LPC6_0:
	add	r0, pc
.LBB6_1:                                @ =>This Inner Loop Header: Depth=1
	ldr.w	r2, [r0, r1, lsl #2]
	ldr	r3, .LCPI6_2
	adds	r7, r7, r2
.LPC6_1:
	add	r3, pc
	adc.w	r4, r4, r2, asr #31
	ldr.w	r3, [r3, r1, lsl #2]
	adds	r1, #1
	cmp	r3, r10
	it	lt
	movlt	r10, r3
	cmp	r2, r6
	it	gt
	movgt	r6, r2
	cmp	r1, #203
	bne	.LBB6_1
@ %bb.2:
	movs	r1, #0
	movs	r5, #0
	mov.w	r9, #0
.LBB6_3:                                @ =>This Inner Loop Header: Depth=1
	ldr	r2, .LCPI6_3
	uxtb	r5, r5
.LPC6_2:
	add	r2, pc
	ldrb	r2, [r2, r1]
	adds	r1, #1
	cmp	r2, r5
	it	hi
	movhi	r5, r2
	add	r9, r2
	cmp	r1, #203
	bne	.LBB6_3
@ %bb.4:
	vldr	s16, .LCPI6_0
	movs	r1, #0
.LBB6_5:                                @ =>This Inner Loop Header: Depth=1
	ldr	r2, .LCPI6_4
	ldr	r3, .LCPI6_5
.LPC6_3:
	add	r2, pc
.LPC6_4:
	add	r3, pc
	add	r2, r1
	add	r3, r1
	vldr	s2, [r2]
	vldr	s0, [r3]
	adds	r1, #4
	cmp.w	r1, #812
	vmla.f32	s16, s2, s0
	bne	.LBB6_5
@ %bb.6:
	movs	r1, #0
	mov.w	r8, #0
.LBB6_7:                                @ =>This Inner Loop Header: Depth=1
	ldr	r2, .LCPI6_6
	ldr.w	r3, [r0, r1, lsl #2]
.LPC6_5:
	add	r2, pc
	ldr.w	r2, [r2, r1, lsl #2]
	adds	r1, #1
	cmp	r3, r2
	it	eq
	addeq.w	r8, r8, #1
	cmp	r1, #203
	bne	.LBB6_7
@ %bb.8:
	movs	r0, #10
	mov.w	r11, #0
	strb.w	r0, [sp, #23]
.LBB6_9:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r7
	mov	r1, r4
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	mov	r3, sp
	add	r3, r11
	sub.w	r2, r7, r2, lsl #1
	sub.w	r11, r11, #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r7, #9
	mov.w	r2, #0
	mov	r7, r0
	sbcs	r2, r4
	mov	r4, r1
	blo	.LBB6_9
@ %bb.10:
	mov	r0, sp
	rsb.w	r2, r11, #1
	add	r0, r11
	movs	r7, #4
	add.w	r1, r0, #23
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	asr.w	r4, r6, #31
	mov.w	r11, #0
	movs	r7, #0
	strb.w	r0, [sp, #23]
.LBB6_11:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r4
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	mov	r3, sp
	add	r3, r7
	sub.w	r2, r6, r2, lsl #1
	subs	r7, #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r6, #9
	sbcs.w	r2, r11, r4
	mov	r6, r0
	mov	r4, r1
	blo	.LBB6_11
@ %bb.12:
	mov	r11, sp
	rsb.w	r2, r7, #1
	add.w	r0, r11, r7
	movs	r7, #4
	add.w	r1, r0, #23
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	asr.w	r4, r10, #31
	movs	r7, #0
	movs	r6, #0
	strb.w	r0, [sp, #23]
.LBB6_13:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r10
	mov	r1, r4
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r11, r6
	subs	r6, #1
	sub.w	r2, r10, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r10, #9
	sbcs.w	r2, r7, r4
	mov	r10, r0
	mov	r4, r1
	blo	.LBB6_13
@ %bb.14:
	add.w	r0, r11, r6
	rsb.w	r2, r6, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	movs	r7, #0
	movs	r6, #0
	movs	r4, #0
	strb.w	r0, [sp, #23]
.LBB6_15:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r9
	mov	r1, r4
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r11, r6
	subs	r6, #1
	sub.w	r2, r9, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r9, #9
	sbcs.w	r2, r7, r4
	mov	r9, r0
	mov	r4, r1
	blo	.LBB6_15
@ %bb.16:
	add.w	r0, r11, r6
	rsb.w	r2, r6, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	movs	r7, #0
	movs	r6, #0
	movs	r4, #0
	strb.w	r0, [sp, #23]
.LBB6_17:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r4
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r11, r6
	subs	r6, #1
	sub.w	r2, r5, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r5, #9
	sbcs.w	r2, r7, r4
	mov	r5, r0
	mov	r4, r1
	blo	.LBB6_17
@ %bb.18:
	add.w	r0, r11, r6
	vmov	r4, s16
	add.w	r1, r0, #23
	rsb.w	r2, r6, #1
	movs	r3, #10
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r7, #0
	movs	r6, #0
	movs	r5, #0
	strb.w	r3, [sp, #23]
.LBB6_19:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r11, r6
	subs	r6, #1
	sub.w	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r4, #9
	sbcs.w	r2, r7, r5
	mov	r4, r0
	mov	r5, r1
	blo	.LBB6_19
@ %bb.20:
	add.w	r0, r11, r6
	rsb.w	r2, r6, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	movs	r6, #0
	movs	r5, #0
	movs	r4, #0
	strb.w	r0, [sp, #23]
.LBB6_21:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r8
	mov	r1, r4
	mov.w	r2, #10
	mov.w	r3, #0
	bl	__aeabi_uldivmod
	add.w	r2, r0, r0, lsl #2
	add.w	r3, r11, r5
	subs	r5, #1
	sub.w	r2, r8, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs.w	r2, r8, #9
	sbcs.w	r2, r6, r4
	mov	r8, r0
	mov	r4, r1
	blo	.LBB6_21
@ %bb.22:
	add.w	r0, r11, r5
	rsb.w	r2, r5, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	add	sp, #24
	vpop	{d8}
	add	sp, #4
	pop.w	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.23:
.LCPI6_0:
	.long	0x00000000                      @ float 0
.LCPI6_1:
	.long	a-(.LPC6_0+4)
.LCPI6_2:
	.long	b-(.LPC6_1+4)
.LCPI6_3:
	.long	u-(.LPC6_2+4)
.LCPI6_4:
	.long	f-(.LPC6_3+4)
.LCPI6_5:
	.long	g-(.LPC6_4+4)
.LCPI6_6:
	.long	c-(.LPC6_5+4)
.Lfunc_end6:
	.size	reduce, .Lfunc_end6-reduce
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function shuffle
	.type	shuffle,%function
	.code	16                              @ @shuffle
	.thumb_func
shuffle:
	.fnstart
@ %bb.0:
	ldr	r0, .LCPI7_0
	movs	r1, #0
	movs	r2, #202
.LPC7_0:
	add	r0, pc
.LBB7_1:                                @ =>This Inner Loop Header: Depth=1
	ldr.w	r3, [r0, r2, lsl #2]
	ldr.w	r12, [r0, r1, lsl #2]
	str.w	r3, [r0, r1, lsl #2]
	adds	r1, #1
	str.w	r12, [r0, r2, lsl #2]
	subs	r2, #1
	cmp	r1, #101
	bne	.LBB7_1
@ %bb.2:
	.save	{r4, r5, r7, lr}
	push	{r4, r5, r7, lr}
	ldr	r3, .LCPI7_1
	movs	r1, #0
	movs	r2, #202
.LPC7_1:
	add	r3, pc
.LBB7_3:                                @ =>This Inner Loop Header: Depth=1
	ldrb.w	r12, [r3, r2]
	ldrb.w	lr, [r3, r1]
	strb.w	r12, [r3, r1]
	adds	r1, #1
	cmp	r1, #101
	strb.w	lr, [r3, r2]
	sub.w	r2, r2, #1
	bne	.LBB7_3
@ %bb.4:
	ldr	r1, .LCPI7_2
	adds	r0, #4
	ldr	r5, .LCPI7_3
	movs	r2, #0
.LPC7_2:
	add	r1, pc
	adds	r1, #2
.LPC7_3:
	add	r5, pc
.LBB7_5:                                @ =>This Inner Loop Header: Depth=1
	ldrh	lr, [r1], #4
	ldrd	r3, r12, [r0, #-4]
	adds	r0, #8
	ldrh	r4, [r1, #-6]
	add	r3, r12
	str.w	r3, [r5, r2, lsl #2]
	sub.w	r3, r4, lr
	ldr	r4, .LCPI7_4
.LPC7_4:
	add	r4, pc
	strh.w	r3, [r4, r2, lsl #1]
	adds	r2, #1
	cmp	r2, #101
	bne	.LBB7_5
@ %bb.6:
	pop	{r4, r5, r7, pc}
	.p2align	2
@ %bb.7:
.LCPI7_0:
	.long	a-(.LPC7_0+4)
.LCPI7_1:
	.long	u-(.LPC7_1+4)
.LCPI7_2:
	.long	s-(.LPC7_2+4)
.LCPI7_3:
	.long	c-(.LPC7_3+4)
.LCPI7_4:
	.long	t-(.LPC7_4+4)
.Lfunc_end7:
	.size	shuffle, .Lfunc_end7-shuffle
	.cantunwind
	.fnend
                                        @ -- End function
	.type	a,%object                       @ @a
	.local	a
	.comm	a,812,4
	.type	b,%object                       @ @b
	.local	b
	.comm	b,812,4
	.type	s,%object                       @ @s
	.local	s
	.comm	s,406,2
	.type	t,%object                       @ @t
	.local	t
	.comm	t,406,2
	.type	u,%object                       @ @u
	.local	u
	.comm	u,203,1
	.type	w,%object                       @ @w
	.local	w
	.comm	w,203,1
	.type	l,%object                       @ @l
	.local	l
	.comm	l,1624,8
	.type	f,%object                       @ @f
	.local	f
	.comm	f,812,4
	.type	g,%object                       @ @g
	.local	g
	.comm	g,812,4
	.type	d,%object                       @ @d
	.local	d
	.comm	d,1624,8
	.type	c,%object                       @ @c
	.local	c
	.comm	c,812,4
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 3	@ Tag_ABI_optimization_goals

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
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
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
	mov	r0, #0
	pop	{r11, pc}
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	3                               @ -- Begin function fill
	.type	fill,%function
	.code	32                              @ @fill
fill:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#4
	sub	sp, sp, #4
	mov	r0, #7
	mov	r9, #0
	ldr	r2, .LCPI1_1
.LPC1_0:
	add	r2, pc, r2
	ldr	r8, .LCPI1_2
.LPC1_1:
	add	r8, pc, r8
	ldr	r3, .LCPI1_3
.LPC1_2:
	add	r3, pc, r3
	ldr	r12, .LCPI1_4
.LPC1_3:
	add	r12, pc, r12
	ldr	r1, .LCPI1_5
.LPC1_4:
	add	r1, pc, r1
	ldr	r10, .LCPI1_6
.LPC1_5:
	add	r10, pc, r10
	vmov.f32	s0, #2.500000e-01
	vldr	d16, .LCPI1_0
	vmov.f32	s2, #1.250000e-01
.LBB1_1:                                @ =>This Inner Loop Header: Depth=1
	str	r2, [sp]                        @ 4-byte Spill
	movw	r2, #20077
	movt	r2, #16838
	movw	r4, #12345
	mla	r0, r0, r2, r4
	movw	r2, #21387
	movt	r2, #1539
	umull	r11, r6, r0, r2
	movw	r2, #12737
	movt	r2, #20833
	umull	r7, r4, r0, r2
	movw	r2, #19923
	movt	r2, #4194
	umull	r7, r5, r0, r2
	movw	r2, #0
	movt	r2, #65472
	add	r7, r2, r0, lsr #8
	movw	r2, #7919
	umull	lr, r11, r0, r2
	mov	r2, r12
	sub	r12, r0, r6
	add	r6, r6, r12, lsr #1
	mov	r12, r2
	sub	r2, r0, r4
	add	r2, r4, r2, lsr #1
	lsr	r5, r5, #6
	mov	r4, #1000
	mls	r5, r5, r4, r0
	ldr	r4, .LCPI1_7
.LPC1_6:
	add	r4, pc, r4
	str	r7, [r4, r9]
	lsr	r7, r6, #10
	movw	r4, #2001
	mls	r7, r7, r4, r0
	str	lr, [r8]
	sub	r6, r5, #500
	lsr	r5, r0, #3
	strh	r5, [r10], #2
	ldr	r4, .LCPI1_8
.LPC1_7:
	add	r4, pc, r4
	str	r6, [r4, r9]
	movw	r4, #61441
	movt	r4, #255
	umull	r6, r5, r0, r4
	lsr	r6, r5, #4
	add	r6, r6, r6, lsl #12
	sub	r5, r11, #256
	str	r5, [r8, #4]
	sub	r6, r0, r6
	lsr	r2, r2, #9
	movw	r4, #777
	mls	r2, r2, r4, r0
	lsr	r5, r0, #11
	strh	r5, [r1], #2
	vmov	s4, r6
	lsr	r6, r0, #5
	strb	r6, [r12], #1
	vmov	s6, r2
	sub	r2, r7, #1000
	lsr	r7, r0, #17
	strb	r7, [r3], #1
	vmov	s8, r2
	ldr	r2, .LCPI1_9
.LPC1_8:
	add	r2, pc, r2
	add	r2, r2, r9
	vcvt.f32.s32	s6, s6
	vmul.f32	s6, s6, s0
	vstr	s6, [r2]
	ldr	r2, .LCPI1_10
.LPC1_9:
	add	r2, pc, r2
	add	r2, r2, r9
	vcvt.f64.s32	d17, s4
	vcvt.f32.s32	s4, s8
	vmul.f64	d17, d17, d16
	vmul.f32	s4, s4, s2
	vstr	s4, [r2]
	ldr	r2, [sp]                        @ 4-byte Reload
	add	r8, r8, #8
	vstmia	r2!, {d17}
	add	r9, r9, #4
	cmp	r9, #812
	bne	.LBB1_1
@ %bb.2:
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	3
@ %bb.3:
.LCPI1_0:
	.long	0                               @ double 0.0625
	.long	1068498944
.LCPI1_1:
	.long	d-(.LPC1_0+8)
.LCPI1_2:
	.long	l-(.LPC1_1+8)
.LCPI1_3:
	.long	w-(.LPC1_2+8)
.LCPI1_4:
	.long	u-(.LPC1_3+8)
.LCPI1_5:
	.long	t-(.LPC1_4+8)
.LCPI1_6:
	.long	s-(.LPC1_5+8)
.LCPI1_7:
	.long	a-(.LPC1_6+8)
.LCPI1_8:
	.long	b-(.LPC1_7+8)
.LCPI1_9:
	.long	g-(.LPC1_8+8)
.LCPI1_10:
	.long	f-(.LPC1_9+8)
.Lfunc_end1:
	.size	fill, .Lfunc_end1-fill
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function arith
	.type	arith,%function
	.code	32                              @ @arith
arith:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	mov	r0, #0
	ldr	r12, .LCPI2_0
.LPC2_0:
	add	r12, pc, r12
	ldr	lr, .LCPI2_1
.LPC2_1:
	add	lr, pc, lr
	ldr	r3, .LCPI2_2
.LPC2_2:
	add	r3, pc, r3
.LBB2_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r1, [r12, -r0, lsl #2]
	ldr	r2, [lr, -r0, lsl #2]
	add	r1, r1, r1, lsl #1
	sub	r2, r2, r2, asr #2
	add	r1, r2, r1
	str	r1, [r3, -r0, lsl #2]
	sub	r0, r0, #1
	cmn	r0, #203
	bne	.LBB2_1
@ %bb.2:
	mov	r0, #203
	ldr	r1, .LCPI2_3
.LPC2_3:
	add	r1, pc, r1
	ldr	r2, .LCPI2_4
.LPC2_4:
	add	r2, pc, r2
.LBB2_3:                                @ =>This Inner Loop Header: Depth=1
	ldrh	r12, [r2]
	ldrh	r3, [r1], #2
	mul	r3, r3, r12
	add	r3, r3, #5
	strh	r3, [r2], #2
	subs	r0, r0, #1
	bne	.LBB2_3
@ %bb.4:
	mov	r0, #0
	ldr	r1, .LCPI2_5
.LPC2_5:
	add	r1, pc, r1
	ldr	r12, .LCPI2_6
.LPC2_6:
	add	r12, pc, r12
.LBB2_5:                                @ =>This Inner Loop Header: Depth=1
	ldrb	r3, [r1, -r0]
	ldrb	r2, [r12, -r0]
	add	r2, r2, r3
	strb	r2, [r1, -r0]
	sub	r0, r0, #1
	cmn	r0, #203
	bne	.LBB2_5
@ %bb.6:
	mov	r0, #203
	ldr	r1, .LCPI2_7
.LPC2_7:
	add	r1, pc, r1
	mov	r12, #3
.LBB2_7:                                @ =>This Inner Loop Header: Depth=1
	ldrd	r4, r5, [r1]
	umull	lr, r2, r4, r12
	add	r3, r5, r5, lsl #1
	lsr	r4, r4, #5
	orr	r4, r4, r5, lsl #27
	add	r2, r2, r3
	adds	r4, lr, r4
	adc	r5, r2, r5, asr #5
	strd	r4, r5, [r1]
	add	r1, r1, #8
	subs	r0, r0, #1
	bne	.LBB2_7
@ %bb.8:
	mov	r0, #0
	vmov.f32	s0, #1.500000e+00
	ldr	r1, .LCPI2_8
.LPC2_8:
	add	r1, pc, r1
	ldr	r2, .LCPI2_9
.LPC2_9:
	add	r2, pc, r2
.LBB2_9:                                @ =>This Inner Loop Header: Depth=1
	add	r3, r1, r0
	vldr	s2, [r3]
	add	r3, r2, r0
	vldr	s4, [r3]
	vmov.f32	s6, s0
	vmla.f32	s6, s4, s2
	vstr	s6, [r3]
	add	r0, r0, #4
	cmp	r0, #812
	bne	.LBB2_9
@ %bb.10:
	mov	r0, #203
	ldr	r1, .LCPI2_10
.LPC2_10:
	add	r1, pc, r1
	vmov.f64	d16, #-2.500000e-01
	vmov.f64	d17, #5.000000e-01
.LBB2_11:                               @ =>This Inner Loop Header: Depth=1
	vldr	d18, [r1]
	vmul.f64	d19, d18, d16
	vmla.f64	d19, d18, d17
	vstmia	r1!, {d19}
	subs	r0, r0, #1
	bne	.LBB2_11
@ %bb.12:
	pop	{r4, r5, r11, pc}
	.p2align	2
@ %bb.13:
.LCPI2_0:
	.long	b-(.LPC2_0+8)
.LCPI2_1:
	.long	a-(.LPC2_1+8)
.LCPI2_2:
	.long	c-(.LPC2_2+8)
.LCPI2_3:
	.long	t-(.LPC2_3+8)
.LCPI2_4:
	.long	s-(.LPC2_4+8)
.LCPI2_5:
	.long	u-(.LPC2_5+8)
.LCPI2_6:
	.long	w-(.LPC2_6+8)
.LCPI2_7:
	.long	l-(.LPC2_7+8)
.LCPI2_8:
	.long	g-(.LPC2_8+8)
.LCPI2_9:
	.long	f-(.LPC2_9+8)
.LCPI2_10:
	.long	d-(.LPC2_10+8)
.Lfunc_end2:
	.size	arith, .Lfunc_end2-arith
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function report
	.type	report,%function
	.code	32                              @ @report
report:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#24
	sub	sp, sp, #24
	mov	r2, #0
	mov	r5, #256
	movw	r9, #435
	movw	lr, #4016
	movt	lr, #5221
	movw	r12, #899
	movt	r12, #29597
	ldr	r8, .LCPI3_0
.LPC3_0:
	add	r8, pc, r8
	movw	r4, #811
	mov	r6, #0
	mov	r0, r12
	mov	r1, lr
.LBB3_1:                                @ =>This Inner Loop Header: Depth=1
	ldrb	r7, [r8, r2]
	eor	r7, r0, r7
	umull	r0, r3, r7, r9
	mla	r3, r7, r5, r3
	mla	r1, r1, r9, r3
	adds	r3, r2, #1
	adc	r7, r6, #0
	subs	r2, r2, r4
	sbcs	r2, r6, #0
	mov	r2, r3
	mov	r6, r7
	blo	.LBB3_1
@ %bb.2:
	mov	r2, #10
	strb	r2, [sp, #23]
	mov	r10, #0
	movw	r3, #52429
	movt	r3, #52428
	movw	r11, #52428
	movt	r11, #52428
	mov	r7, #0
.LBB3_3:                                @ =>This Inner Loop Header: Depth=1
	lsr	r4, r0, #1
	orr	r4, r4, r1, lsl #31
	adds	r6, r4, r1, lsr #1
	adc	r6, r6, #0
	umull	r2, r8, r6, r3
	bic	r2, r8, #3
	add	r2, r2, r8, lsr #2
	sub	r2, r6, r2
	subs	r2, r4, r2
	umull	r4, r6, r2, r3
	rsc	r5, r10, r1, lsr #1
	mla	r2, r2, r11, r6
	add	r6, r4, r4, lsl #2
	sub	r6, r0, r6, lsl #1
	mla	r2, r5, r3, r2
	orr	r5, r6, #48
	mov	r6, sp
	sub	r6, r6, r7
	strb	r5, [r6, #22]
	add	r7, r7, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r4
	mov	r1, r2
	blo	.LBB3_3
@ %bb.4:
	mov	r0, sp
	sub	r0, r0, r7
	add	r1, r0, #23
	add	r2, r7, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #0
	ldr	r8, .LCPI3_1
.LPC3_1:
	add	r8, pc, r8
	movw	r10, #811
	mov	r4, #0
	mov	r0, r12
	mov	r1, lr
	mov	r6, #256
.LBB3_5:                                @ =>This Inner Loop Header: Depth=1
	ldrb	r5, [r8, r7]
	eor	r5, r0, r5
	umull	r0, r2, r5, r9
	mla	r2, r5, r6, r2
	mla	r1, r1, r9, r2
	adds	r2, r7, #1
	adc	r5, r4, #0
	subs	r7, r7, r10
	sbcs	r4, r4, #0
	mov	r7, r2
	mov	r4, r5
	blo	.LBB3_5
@ %bb.6:
	mov	r2, #10
	strb	r2, [sp, #23]
	mov	r8, #0
	mov	r2, #0
	mov	r10, sp
.LBB3_7:                                @ =>This Inner Loop Header: Depth=1
	lsr	r4, r0, #1
	orr	r4, r4, r1, lsl #31
	adds	r5, r4, r1, lsr #1
	adc	r5, r5, #0
	umull	r6, r7, r5, r3
	bic	r6, r7, #3
	add	r6, r6, r7, lsr #2
	sub	r5, r5, r6
	subs	r4, r4, r5
	umull	r5, r6, r4, r3
	rsc	r7, r8, r1, lsr #1
	mla	r4, r4, r11, r6
	add	r6, r5, r5, lsl #2
	sub	r6, r0, r6, lsl #1
	mla	r4, r7, r3, r4
	orr	r6, r6, #48
	sub	r7, r10, r2
	strb	r6, [r7, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r5
	mov	r1, r4
	blo	.LBB3_7
@ %bb.8:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #0
	ldr	r8, .LCPI3_2
.LPC3_2:
	add	r8, pc, r8
	movw	r6, #811
	mov	r4, #0
	mov	r0, r12
	mov	r1, lr
	mov	r10, #256
.LBB3_9:                                @ =>This Inner Loop Header: Depth=1
	ldrb	r5, [r8, r7]
	eor	r5, r0, r5
	umull	r0, r2, r5, r9
	mla	r2, r5, r10, r2
	mla	r1, r1, r9, r2
	adds	r2, r7, #1
	adc	r5, r4, #0
	subs	r7, r7, r6
	sbcs	r4, r4, #0
	mov	r7, r2
	mov	r4, r5
	blo	.LBB3_9
@ %bb.10:
	mov	r2, #10
	strb	r2, [sp, #23]
	mov	r8, #0
	mov	r2, #0
	mov	r10, sp
.LBB3_11:                               @ =>This Inner Loop Header: Depth=1
	lsr	r4, r0, #1
	orr	r4, r4, r1, lsl #31
	adds	r5, r4, r1, lsr #1
	adc	r5, r5, #0
	umull	r6, r7, r5, r3
	bic	r6, r7, #3
	add	r6, r6, r7, lsr #2
	sub	r5, r5, r6
	subs	r4, r4, r5
	umull	r5, r6, r4, r3
	rsc	r7, r8, r1, lsr #1
	mla	r4, r4, r11, r6
	add	r6, r5, r5, lsl #2
	sub	r6, r0, r6, lsl #1
	mla	r4, r7, r3, r4
	orr	r6, r6, #48
	sub	r7, r10, r2
	strb	r6, [r7, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r5
	mov	r1, r4
	blo	.LBB3_11
@ %bb.12:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #0
	ldr	r8, .LCPI3_3
.LPC3_3:
	add	r8, pc, r8
	movw	r10, #405
	mov	r4, #0
	mov	r0, r12
	mov	r1, lr
	mov	r6, #256
.LBB3_13:                               @ =>This Inner Loop Header: Depth=1
	ldrb	r5, [r8, r7]
	eor	r5, r0, r5
	umull	r0, r2, r5, r9
	mla	r2, r5, r6, r2
	mla	r1, r1, r9, r2
	adds	r2, r7, #1
	adc	r5, r4, #0
	subs	r7, r7, r10
	sbcs	r4, r4, #0
	mov	r7, r2
	mov	r4, r5
	blo	.LBB3_13
@ %bb.14:
	mov	r2, #10
	strb	r2, [sp, #23]
	mov	r8, #0
	mov	r2, #0
	mov	r10, sp
.LBB3_15:                               @ =>This Inner Loop Header: Depth=1
	lsr	r4, r0, #1
	orr	r4, r4, r1, lsl #31
	adds	r5, r4, r1, lsr #1
	adc	r5, r5, #0
	umull	r6, r7, r5, r3
	bic	r6, r7, #3
	add	r6, r6, r7, lsr #2
	sub	r5, r5, r6
	subs	r4, r4, r5
	umull	r5, r6, r4, r3
	rsc	r7, r8, r1, lsr #1
	mla	r4, r4, r11, r6
	add	r6, r5, r5, lsl #2
	sub	r6, r0, r6, lsl #1
	mla	r4, r7, r3, r4
	orr	r6, r6, #48
	sub	r7, r10, r2
	strb	r6, [r7, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r5
	mov	r1, r4
	blo	.LBB3_15
@ %bb.16:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #0
	ldr	r8, .LCPI3_4
.LPC3_4:
	add	r8, pc, r8
	movw	r10, #405
	mov	r4, #0
	mov	r0, r12
	mov	r1, lr
	mov	r6, #256
.LBB3_17:                               @ =>This Inner Loop Header: Depth=1
	ldrb	r5, [r8, r7]
	eor	r5, r0, r5
	umull	r0, r2, r5, r9
	mla	r2, r5, r6, r2
	mla	r1, r1, r9, r2
	adds	r2, r7, #1
	adc	r5, r4, #0
	subs	r7, r7, r10
	sbcs	r4, r4, #0
	mov	r7, r2
	mov	r4, r5
	blo	.LBB3_17
@ %bb.18:
	mov	r2, #10
	strb	r2, [sp, #23]
	mov	r8, #0
	mov	r2, #0
	mov	r10, sp
.LBB3_19:                               @ =>This Inner Loop Header: Depth=1
	lsr	r4, r0, #1
	orr	r4, r4, r1, lsl #31
	adds	r5, r4, r1, lsr #1
	adc	r5, r5, #0
	umull	r6, r7, r5, r3
	bic	r6, r7, #3
	add	r6, r6, r7, lsr #2
	sub	r5, r5, r6
	subs	r4, r4, r5
	umull	r5, r6, r4, r3
	rsc	r7, r8, r1, lsr #1
	mla	r4, r4, r11, r6
	add	r6, r5, r5, lsl #2
	sub	r6, r0, r6, lsl #1
	mla	r4, r7, r3, r4
	orr	r6, r6, #48
	sub	r7, r10, r2
	strb	r6, [r7, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r5
	mov	r1, r4
	blo	.LBB3_19
@ %bb.20:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r6, #0
	ldr	r8, .LCPI3_5
.LPC3_5:
	add	r8, pc, r8
	mov	r4, #0
	mov	r0, r12
	mov	r1, lr
	mov	r2, #256
.LBB3_21:                               @ =>This Inner Loop Header: Depth=1
	ldrb	r5, [r8, r6]
	eor	r5, r0, r5
	umull	r0, r7, r5, r9
	mla	r5, r5, r2, r7
	mla	r1, r1, r9, r5
	adds	r5, r6, #1
	adc	r7, r4, #0
	subs	r6, r6, #202
	sbcs	r4, r4, #0
	mov	r6, r5
	mov	r4, r7
	blo	.LBB3_21
@ %bb.22:
	mov	r2, #10
	strb	r2, [sp, #23]
	mov	r8, #0
	mov	r2, #0
.LBB3_23:                               @ =>This Inner Loop Header: Depth=1
	lsr	r4, r0, #1
	orr	r4, r4, r1, lsl #31
	adds	r5, r4, r1, lsr #1
	adc	r5, r5, #0
	umull	r6, r7, r5, r3
	bic	r6, r7, #3
	add	r6, r6, r7, lsr #2
	sub	r5, r5, r6
	subs	r4, r4, r5
	umull	r5, r6, r4, r3
	rsc	r7, r8, r1, lsr #1
	mla	r4, r4, r11, r6
	add	r6, r5, r5, lsl #2
	sub	r6, r0, r6, lsl #1
	mla	r4, r7, r3, r4
	orr	r6, r6, #48
	sub	r7, r10, r2
	strb	r6, [r7, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r5
	mov	r1, r4
	blo	.LBB3_23
@ %bb.24:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r6, #0
	ldr	r8, .LCPI3_6
.LPC3_6:
	add	r8, pc, r8
	mov	r4, #0
	mov	r0, r12
	mov	r1, lr
	mov	r2, #256
.LBB3_25:                               @ =>This Inner Loop Header: Depth=1
	ldrb	r5, [r8, r6]
	eor	r5, r0, r5
	umull	r0, r7, r5, r9
	mla	r5, r5, r2, r7
	mla	r1, r1, r9, r5
	adds	r5, r6, #1
	adc	r7, r4, #0
	subs	r6, r6, #202
	sbcs	r4, r4, #0
	mov	r6, r5
	mov	r4, r7
	blo	.LBB3_25
@ %bb.26:
	mov	r2, #10
	strb	r2, [sp, #23]
	mov	r8, #0
	mov	r2, #0
.LBB3_27:                               @ =>This Inner Loop Header: Depth=1
	lsr	r4, r0, #1
	orr	r4, r4, r1, lsl #31
	adds	r5, r4, r1, lsr #1
	adc	r5, r5, #0
	umull	r6, r7, r5, r3
	bic	r6, r7, #3
	add	r6, r6, r7, lsr #2
	sub	r5, r5, r6
	subs	r4, r4, r5
	umull	r5, r6, r4, r3
	rsc	r7, r8, r1, lsr #1
	mla	r4, r4, r11, r6
	add	r6, r5, r5, lsl #2
	sub	r6, r0, r6, lsl #1
	mla	r4, r7, r3, r4
	orr	r6, r6, #48
	sub	r7, r10, r2
	strb	r6, [r7, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r5
	mov	r1, r4
	blo	.LBB3_27
@ %bb.28:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #0
	ldr	r8, .LCPI3_7
.LPC3_7:
	add	r8, pc, r8
	movw	r10, #1623
	mov	r4, #0
	mov	r0, r12
	mov	r1, lr
	mov	r6, #256
.LBB3_29:                               @ =>This Inner Loop Header: Depth=1
	ldrb	r5, [r8, r7]
	eor	r5, r0, r5
	umull	r0, r2, r5, r9
	mla	r2, r5, r6, r2
	mla	r1, r1, r9, r2
	adds	r2, r7, #1
	adc	r5, r4, #0
	subs	r7, r7, r10
	sbcs	r4, r4, #0
	mov	r7, r2
	mov	r4, r5
	blo	.LBB3_29
@ %bb.30:
	mov	r2, #10
	strb	r2, [sp, #23]
	mov	r8, #0
	mov	r2, #0
	mov	r10, sp
.LBB3_31:                               @ =>This Inner Loop Header: Depth=1
	lsr	r4, r0, #1
	orr	r4, r4, r1, lsl #31
	adds	r5, r4, r1, lsr #1
	adc	r5, r5, #0
	umull	r6, r7, r5, r3
	bic	r6, r7, #3
	add	r6, r6, r7, lsr #2
	sub	r5, r5, r6
	subs	r4, r4, r5
	umull	r5, r6, r4, r3
	rsc	r7, r8, r1, lsr #1
	mla	r4, r4, r11, r6
	add	r6, r5, r5, lsl #2
	sub	r6, r0, r6, lsl #1
	mla	r4, r7, r3, r4
	orr	r6, r6, #48
	sub	r7, r10, r2
	strb	r6, [r7, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r5
	mov	r1, r4
	blo	.LBB3_31
@ %bb.32:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #0
	ldr	r8, .LCPI3_8
.LPC3_8:
	add	r8, pc, r8
	movw	r10, #811
	mov	r4, #0
	mov	r0, r12
	mov	r1, lr
	mov	r6, #256
.LBB3_33:                               @ =>This Inner Loop Header: Depth=1
	ldrb	r5, [r8, r7]
	eor	r5, r0, r5
	umull	r0, r2, r5, r9
	mla	r2, r5, r6, r2
	mla	r1, r1, r9, r2
	adds	r2, r7, #1
	adc	r5, r4, #0
	subs	r7, r7, r10
	sbcs	r4, r4, #0
	mov	r7, r2
	mov	r4, r5
	blo	.LBB3_33
@ %bb.34:
	mov	r2, #10
	strb	r2, [sp, #23]
	mov	r8, #0
	mov	r2, #0
	mov	r10, sp
.LBB3_35:                               @ =>This Inner Loop Header: Depth=1
	lsr	r4, r0, #1
	orr	r4, r4, r1, lsl #31
	adds	r5, r4, r1, lsr #1
	adc	r5, r5, #0
	umull	r6, r7, r5, r3
	bic	r6, r7, #3
	add	r6, r6, r7, lsr #2
	sub	r5, r5, r6
	subs	r4, r4, r5
	umull	r5, r6, r4, r3
	rsc	r7, r8, r1, lsr #1
	mla	r4, r4, r11, r6
	add	r6, r5, r5, lsl #2
	sub	r6, r0, r6, lsl #1
	mla	r4, r7, r3, r4
	orr	r6, r6, #48
	sub	r7, r10, r2
	strb	r6, [r7, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r5
	mov	r1, r4
	blo	.LBB3_35
@ %bb.36:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #0
	ldr	r8, .LCPI3_9
.LPC3_9:
	add	r8, pc, r8
	movw	r10, #811
	mov	r4, #0
	mov	r0, r12
	mov	r1, lr
	mov	r6, #256
.LBB3_37:                               @ =>This Inner Loop Header: Depth=1
	ldrb	r5, [r8, r7]
	eor	r5, r0, r5
	umull	r0, r2, r5, r9
	mla	r2, r5, r6, r2
	mla	r1, r1, r9, r2
	adds	r2, r7, #1
	adc	r5, r4, #0
	subs	r7, r7, r10
	sbcs	r4, r4, #0
	mov	r7, r2
	mov	r4, r5
	blo	.LBB3_37
@ %bb.38:
	mov	r2, #10
	strb	r2, [sp, #23]
	mov	r8, #0
	mov	r2, #0
	mov	r10, sp
.LBB3_39:                               @ =>This Inner Loop Header: Depth=1
	lsr	r4, r0, #1
	orr	r4, r4, r1, lsl #31
	adds	r5, r4, r1, lsr #1
	adc	r5, r5, #0
	umull	r6, r7, r5, r3
	bic	r6, r7, #3
	add	r6, r6, r7, lsr #2
	sub	r5, r5, r6
	subs	r4, r4, r5
	umull	r5, r6, r4, r3
	rsc	r7, r8, r1, lsr #1
	mla	r4, r4, r11, r6
	add	r6, r5, r5, lsl #2
	sub	r6, r0, r6, lsl #1
	mla	r4, r7, r3, r4
	orr	r6, r6, #48
	sub	r7, r10, r2
	strb	r6, [r7, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r5
	mov	r1, r4
	blo	.LBB3_39
@ %bb.40:
	sub	r0, r10, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r1, #0
	ldr	r0, .LCPI3_10
.LPC3_10:
	add	r0, pc, r0
	movw	r2, #1623
	mov	r4, #0
	mov	r7, #256
.LBB3_41:                               @ =>This Inner Loop Header: Depth=1
	ldrb	r5, [r0, r1]
	eor	r5, r12, r5
	umull	r12, r6, r5, r9
	mla	r5, r5, r7, r6
	mla	lr, lr, r9, r5
	adds	r5, r1, #1
	adc	r6, r4, #0
	subs	r1, r1, r2
	sbcs	r1, r4, #0
	mov	r1, r5
	mov	r4, r6
	blo	.LBB3_41
@ %bb.42:
	mov	r0, #10
	strb	r0, [sp, #23]
	mov	r1, #0
	mov	r0, #0
.LBB3_43:                               @ =>This Inner Loop Header: Depth=1
	lsr	r2, r12, #1
	orr	r2, r2, lr, lsl #31
	adds	r4, r2, lr, lsr #1
	adc	r4, r4, #0
	umull	r5, r6, r4, r3
	bic	r5, r6, #3
	add	r5, r5, r6, lsr #2
	sub	r4, r4, r5
	subs	r2, r2, r4
	umull	r4, r5, r2, r3
	rsc	r6, r1, lr, lsr #1
	mla	r2, r2, r11, r5
	add	r5, r4, r4, lsl #2
	sub	r5, r12, r5, lsl #1
	mla	r2, r6, r3, r2
	orr	r5, r5, #48
	sub	r6, r10, r0
	strb	r5, [r6, #22]
	add	r0, r0, #1
	rsbs	r7, r12, #9
	rscs	r7, lr, #0
	mov	r12, r4
	mov	lr, r2
	blo	.LBB3_43
@ %bb.44:
	sub	r1, r10, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	add	sp, sp, #24
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.45:
.LCPI3_0:
	.long	a-(.LPC3_0+8)
.LCPI3_1:
	.long	b-(.LPC3_1+8)
.LCPI3_2:
	.long	c-(.LPC3_2+8)
.LCPI3_3:
	.long	s-(.LPC3_3+8)
.LCPI3_4:
	.long	t-(.LPC3_4+8)
.LCPI3_5:
	.long	u-(.LPC3_5+8)
.LCPI3_6:
	.long	w-(.LPC3_6+8)
.LCPI3_7:
	.long	l-(.LPC3_7+8)
.LCPI3_8:
	.long	f-(.LPC3_8+8)
.LCPI3_9:
	.long	g-(.LPC3_9+8)
.LCPI3_10:
	.long	d-(.LPC3_10+8)
.Lfunc_end3:
	.size	report, .Lfunc_end3-report
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function logic
	.type	logic,%function
	.code	32                              @ @logic
logic:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r2, #0
	ldr	r1, .LCPI4_0
.LPC4_0:
	add	r1, pc, r1
	ldr	r0, .LCPI4_1
.LPC4_1:
	add	r0, pc, r0
	movw	r12, #65295
	ldr	lr, .LCPI4_2
.LPC4_2:
	add	lr, pc, lr
.LBB4_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r3, [r1, -r2, lsl #2]
	ldr	r4, [r0, -r2, lsl #2]
	and	r3, r3, r12
	eor	r4, r4, #85
	orr	r3, r4, r3
	str	r3, [lr, -r2, lsl #2]
	sub	r2, r2, #1
	cmn	r2, #203
	bne	.LBB4_1
@ %bb.2:
	mov	r2, #0
.LBB4_3:                                @ =>This Inner Loop Header: Depth=1
	ldr	r3, [r0, -r2, lsl #2]
	ldr	r4, [r1, -r2, lsl #2]
	cmp	r4, r3
	movgt	r3, r4
	str	r3, [r1, -r2, lsl #2]
	sub	r2, r2, #1
	cmn	r2, #203
	bne	.LBB4_3
@ %bb.4:
	mov	r1, #0
.LBB4_5:                                @ =>This Inner Loop Header: Depth=1
	ldr	r2, [r0, -r1, lsl #2]
	cmp	r2, #0
	rsbmi	r2, r2, #0
	str	r2, [r0, -r1, lsl #2]
	sub	r1, r1, #1
	cmn	r1, #203
	bne	.LBB4_5
@ %bb.6:
	mov	r0, #0
	ldr	r12, .LCPI4_3
.LPC4_3:
	add	r12, pc, r12
	ldr	r2, .LCPI4_4
.LPC4_4:
	add	r2, pc, r2
.LBB4_7:                                @ =>This Inner Loop Header: Depth=1
	ldrb	r3, [r12, -r0]
	ldrb	r4, [r2, -r0]
	subs	r1, r3, r4
	sublo	r1, r4, r3
	strb	r1, [r2, -r0]
	sub	r0, r0, #1
	cmn	r0, #203
	bne	.LBB4_7
@ %bb.8:
	mov	r0, #203
	ldr	r1, .LCPI4_5
.LPC4_5:
	add	r1, pc, r1
	ldr	r2, .LCPI4_6
.LPC4_6:
	add	r2, pc, r2
.LBB4_9:                                @ =>This Inner Loop Header: Depth=1
	ldrh	r3, [r2]
	ldrh	r12, [r1], #2
	lsl	r4, r3, #1
	cmp	r3, r12
	movweq	r4, #1
	strh	r4, [r2], #2
	subs	r0, r0, #1
	bne	.LBB4_9
@ %bb.10:
	mov	r0, #0
	ldr	r1, .LCPI4_7
.LPC4_7:
	add	r1, pc, r1
	ldr	r2, .LCPI4_8
.LPC4_8:
	add	r2, pc, r2
.LBB4_11:                               @ =>This Inner Loop Header: Depth=1
	add	r3, r1, r0
	vldr	s0, [r3]
	add	r3, r2, r0
	vldr	s2, [r3]
	vcmp.f32	s2, s0
	vmrs	APSR_nzcv, fpscr
	vmovmi.f32	s2, s0
	vstr	s2, [r3]
	add	r0, r0, #4
	cmp	r0, #812
	bne	.LBB4_11
@ %bb.12:
	pop	{r4, pc}
	.p2align	2
@ %bb.13:
.LCPI4_0:
	.long	a-(.LPC4_0+8)
.LCPI4_1:
	.long	b-(.LPC4_1+8)
.LCPI4_2:
	.long	c-(.LPC4_2+8)
.LCPI4_3:
	.long	w-(.LPC4_3+8)
.LCPI4_4:
	.long	u-(.LPC4_4+8)
.LCPI4_5:
	.long	s-(.LPC4_5+8)
.LCPI4_6:
	.long	t-(.LPC4_6+8)
.LCPI4_7:
	.long	g-(.LPC4_7+8)
.LCPI4_8:
	.long	f-(.LPC4_8+8)
.Lfunc_end4:
	.size	logic, .Lfunc_end4-logic
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function widen
	.type	widen,%function
	.code	32                              @ @widen
widen:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	mov	r0, #0
	ldr	r1, .LCPI5_0
.LPC5_0:
	add	r1, pc, r1
	ldr	r2, .LCPI5_1
.LPC5_1:
	add	r2, pc, r2
	ldr	r12, .LCPI5_2
.LPC5_2:
	add	r12, pc, r12
.LBB5_1:                                @ =>This Inner Loop Header: Depth=1
	ldrsh	r3, [r2], #2
	ldrsh	r4, [r1], #2
	smulbb	r3, r4, r3
	str	r3, [r12, -r0, lsl #2]
	sub	r0, r0, #1
	cmn	r0, #203
	bne	.LBB5_1
@ %bb.2:
	mov	r0, #0
	ldr	r2, .LCPI5_3
.LPC5_3:
	add	r2, pc, r2
	ldr	lr, .LCPI5_4
.LPC5_4:
	add	lr, pc, lr
	ldr	r1, .LCPI5_5
.LPC5_5:
	add	r1, pc, r1
.LBB5_3:                                @ =>This Inner Loop Header: Depth=1
	ldrb	r3, [lr, -r0]
	ldrb	r4, [r1, -r0]
	add	r3, r4, r3
	strh	r3, [r2], #2
	sub	r0, r0, #1
	cmn	r0, #203
	bne	.LBB5_3
@ %bb.4:
	mov	r0, #0
	ldr	r1, .LCPI5_6
.LPC5_6:
	add	r1, pc, r1
	ldr	r3, .LCPI5_7
.LPC5_7:
	add	r3, pc, r3
	ldr	r2, .LCPI5_8
.LPC5_8:
	add	r2, pc, r2
.LBB5_5:                                @ =>This Inner Loop Header: Depth=1
	ldr	r4, [r3, -r0, lsl #2]
	ldr	r5, [r2, -r0, lsl #2]
	smull	r4, r5, r5, r4
	strd	r4, r5, [r1]
	add	r1, r1, #8
	sub	r0, r0, #1
	cmn	r0, #203
	bne	.LBB5_5
@ %bb.6:
	mov	r0, #0
	ldr	r1, .LCPI5_9
.LPC5_9:
	add	r1, pc, r1
	ldr	r4, .LCPI5_10
.LPC5_10:
	add	r4, pc, r4
.LBB5_7:                                @ =>This Inner Loop Header: Depth=1
	add	r5, r4, r0
	vldr	s0, [r5]
	vcvt.f64.f32	d16, s0
	vstmia	r1!, {d16}
	add	r0, r0, #4
	cmp	r0, #812
	bne	.LBB5_7
@ %bb.8:
	mov	r1, #0
	ldr	r0, .LCPI5_11
.LPC5_11:
	add	r0, pc, r0
.LBB5_9:                                @ =>This Inner Loop Header: Depth=1
	add	r4, r0, r1
	vldr	s0, [r4]
	vcvt.s32.f32	s0, s0
	vmov	r4, s0
	str	r4, [r3, r1]
	add	r1, r1, #4
	cmp	r1, #812
	bne	.LBB5_9
@ %bb.10:
	mov	r1, #0
.LBB5_11:                               @ =>This Inner Loop Header: Depth=1
	add	r3, r2, r1
	vldr	s0, [r3]
	vcvt.f32.s32	s0, s0
	add	r3, r0, r1
	vstr	s0, [r3]
	add	r1, r1, #4
	cmp	r1, #812
	bne	.LBB5_11
@ %bb.12:
	mov	r0, #0
.LBB5_13:                               @ =>This Inner Loop Header: Depth=1
	ldr	r1, [r12, -r0, lsl #2]
	lsr	r1, r1, #4
	strb	r1, [lr, -r0]
	sub	r0, r0, #1
	cmn	r0, #203
	bne	.LBB5_13
@ %bb.14:
	pop	{r4, r5, r11, pc}
	.p2align	2
@ %bb.15:
.LCPI5_0:
	.long	t-(.LPC5_0+8)
.LCPI5_1:
	.long	s-(.LPC5_1+8)
.LCPI5_2:
	.long	c-(.LPC5_2+8)
.LCPI5_3:
	.long	s-(.LPC5_3+8)
.LCPI5_4:
	.long	u-(.LPC5_4+8)
.LCPI5_5:
	.long	w-(.LPC5_5+8)
.LCPI5_6:
	.long	l-(.LPC5_6+8)
.LCPI5_7:
	.long	a-(.LPC5_7+8)
.LCPI5_8:
	.long	b-(.LPC5_8+8)
.LCPI5_9:
	.long	d-(.LPC5_9+8)
.LCPI5_10:
	.long	f-(.LPC5_10+8)
.LCPI5_11:
	.long	g-(.LPC5_11+8)
.Lfunc_end5:
	.size	widen, .Lfunc_end5-widen
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function reduce
	.type	reduce,%function
	.code	32                              @ @reduce
reduce:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#28
	sub	sp, sp, #28
	mov	r7, #0
	mov	r3, #-2147483647
	mvn	lr, #-2147483648
	ldr	r6, .LCPI6_1
.LPC6_0:
	add	r6, pc, r6
	ldr	r10, .LCPI6_2
.LPC6_1:
	add	r10, pc, r10
	mov	r0, #0
	mov	r1, #0
.LBB6_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r2, [r6, -r7, lsl #2]
	ldr	r5, [r10, -r7, lsl #2]
	cmp	r2, lr
	movlt	lr, r2
	cmp	r5, r3
	movgt	r3, r5
	adds	r0, r0, r5
	adc	r1, r1, r5, asr #31
	sub	r7, r7, #1
	cmn	r7, #203
	bne	.LBB6_1
@ %bb.2:
	mov	r7, #0
	ldr	r4, .LCPI6_3
.LPC6_2:
	add	r4, pc, r4
	mov	r12, #0
	mov	r11, #0
.LBB6_3:                                @ =>This Inner Loop Header: Depth=1
	ldrb	r2, [r4, -r7]
	uxtb	r12, r12
	cmp	r2, r12
	movhi	r12, r2
	add	r11, r11, r2
	sub	r7, r7, #1
	cmn	r7, #203
	bne	.LBB6_3
@ %bb.4:
	vldr	s0, .LCPI6_7
	mov	r2, #0
	ldr	r4, .LCPI6_4
.LPC6_3:
	add	r4, pc, r4
	ldr	r8, .LCPI6_5
.LPC6_4:
	add	r8, pc, r8
	b	.LBB6_6
	.p2align	2
@ %bb.5:
.LCPI6_7:
	.long	0x00000000                      @ float 0
	.p2align	2
.LBB6_6:                                @ =>This Inner Loop Header: Depth=1
	add	r7, r8, r2
	vldr	s2, [r7]
	add	r7, r4, r2
	vldr	s4, [r7]
	vmla.f32	s0, s4, s2
	add	r2, r2, #4
	cmp	r2, #812
	bne	.LBB6_6
@ %bb.7:
	mov	r2, #0
	ldr	r7, .LCPI6_6
.LPC6_5:
	add	r7, pc, r7
	mov	r6, #0
.LBB6_8:                                @ =>This Inner Loop Header: Depth=1
	ldr	r4, [r7, -r2, lsl #2]
	ldr	r5, [r10, -r2, lsl #2]
	cmp	r5, r4
	addeq	r6, r6, #1
	sub	r2, r2, #1
	cmn	r2, #203
	bne	.LBB6_8
@ %bb.9:
	str	r6, [sp]                        @ 4-byte Spill
	mov	r2, #10
	strb	r2, [sp, #27]
	movw	r8, #52429
	movt	r8, #52428
	add	r10, sp, #4
	mov	r7, #0
.LBB6_10:                               @ =>This Inner Loop Header: Depth=1
	lsr	r2, r0, #1
	orr	r2, r2, r1, lsl #31
	adds	r6, r2, r1, lsr #1
	adc	r6, r6, #0
	mov	r5, r8
	mov	r9, r10
	umull	r10, r8, r6, r8
	bic	r4, r8, #3
	add	r4, r4, r8, lsr #2
	mov	r8, r5
	sub	r4, r6, r4
	subs	r2, r2, r4
	umull	r4, r6, r2, r5
	mov	r5, #0
	rsc	r5, r5, r1, lsr #1
	movw	r10, #52428
	movt	r10, #52428
	mla	r2, r2, r10, r6
	add	r6, r4, r4, lsl #2
	sub	r6, r0, r6, lsl #1
	mla	r2, r5, r8, r2
	orr	r5, r6, #48
	mov	r10, r9
	sub	r6, r9, r7
	strb	r5, [r6, #22]
	add	r7, r7, #1
	rsbs	r0, r0, #9
	rscs	r0, r1, #0
	mov	r0, r4
	mov	r1, r2
	blo	.LBB6_10
@ %bb.11:
	sub	r0, r10, r7
	add	r1, r0, #23
	add	r2, r7, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #27]
	asr	r2, r3, #31
	mov	r9, #0
	mov	r0, #0
	movw	r1, #52428
	movt	r1, #52428
.LBB6_12:                               @ =>This Inner Loop Header: Depth=1
	lsr	r4, r3, #1
	orr	r4, r4, r2, lsl #31
	adds	r5, r4, r2, lsr #1
	adc	r5, r5, #0
	umull	r6, r7, r5, r8
	bic	r6, r7, #3
	add	r6, r6, r7, lsr #2
	sub	r5, r5, r6
	subs	r4, r4, r5
	umull	r5, r6, r4, r8
	rsc	r7, r9, r2, lsr #1
	mla	r4, r4, r1, r6
	add	r6, r5, r5, lsl #2
	sub	r6, r3, r6, lsl #1
	mla	r4, r7, r8, r4
	orr	r6, r6, #48
	sub	r7, r10, r0
	strb	r6, [r7, #22]
	add	r0, r0, #1
	rsbs	r3, r3, #9
	rscs	r2, r2, #0
	mov	r3, r5
	mov	r2, r4
	blo	.LBB6_12
@ %bb.13:
	sub	r1, r10, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #27]
	asr	r2, lr, #31
	mov	r1, #0
	mov	r0, #0
.LBB6_14:                               @ =>This Inner Loop Header: Depth=1
	lsr	r3, lr, #1
	orr	r3, r3, r2, lsl #31
	adds	r4, r3, r2, lsr #1
	adc	r4, r4, #0
	umull	r5, r6, r4, r8
	bic	r5, r6, #3
	add	r5, r5, r6, lsr #2
	sub	r4, r4, r5
	subs	r3, r3, r4
	umull	r4, r5, r3, r8
	rsc	r6, r1, r2, lsr #1
	movw	r7, #52428
	movt	r7, #52428
	mla	r3, r3, r7, r5
	add	r5, r4, r4, lsl #2
	sub	r5, lr, r5, lsl #1
	mla	r3, r6, r8, r3
	orr	r5, r5, #48
	sub	r6, r10, r0
	strb	r5, [r6, #22]
	add	r0, r0, #1
	rsbs	r7, lr, #9
	rscs	r2, r2, #0
	mov	lr, r4
	mov	r2, r3
	blo	.LBB6_14
@ %bb.15:
	sub	r1, r10, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #27]
	mov	r1, #0
	mov	r0, #0
	mov	r2, #0
	movw	lr, #52428
	movt	lr, #52428
	ldr	r9, [sp]                        @ 4-byte Reload
.LBB6_16:                               @ =>This Inner Loop Header: Depth=1
	lsr	r3, r11, #1
	orr	r3, r3, r2, lsl #31
	adds	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r6, r5, r7, r8
	bic	r6, r5, #3
	add	r6, r6, r5, lsr #2
	sub	r7, r7, r6
	subs	r3, r3, r7
	umull	r7, r6, r3, r8
	rsc	r5, r1, r2, lsr #1
	mla	r3, r3, lr, r6
	add	r6, r7, r7, lsl #2
	sub	r6, r11, r6, lsl #1
	mla	r3, r5, r8, r3
	orr	r6, r6, #48
	sub	r5, r10, r0
	strb	r6, [r5, #22]
	add	r0, r0, #1
	rsbs	r6, r11, #9
	rscs	r2, r2, #0
	mov	r11, r7
	mov	r2, r3
	blo	.LBB6_16
@ %bb.17:
	sub	r1, r10, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #27]
	mov	r1, #0
	mov	r0, #0
	mov	r2, #0
.LBB6_18:                               @ =>This Inner Loop Header: Depth=1
	lsr	r3, r12, #1
	orr	r3, r3, r2, lsl #31
	adds	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r6, r5, r7, r8
	bic	r6, r5, #3
	add	r6, r6, r5, lsr #2
	sub	r7, r7, r6
	subs	r3, r3, r7
	umull	r7, r6, r3, r8
	rsc	r5, r1, r2, lsr #1
	mla	r3, r3, lr, r6
	add	r6, r7, r7, lsl #2
	sub	r6, r12, r6, lsl #1
	mla	r3, r5, r8, r3
	orr	r6, r6, #48
	sub	r5, r10, r0
	strb	r6, [r5, #22]
	add	r0, r0, #1
	rsbs	r6, r12, #9
	rscs	r2, r2, #0
	mov	r12, r7
	mov	r2, r3
	blo	.LBB6_18
@ %bb.19:
	mov	r3, #10
	sub	r1, r10, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	strb	r3, [sp, #27]
	vmov	r2, s0
	mov	r1, #0
	mov	r0, #0
	mov	r3, #0
.LBB6_20:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r2, #1
	orr	r7, r7, r3, lsl #31
	adds	r6, r7, r3, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r8
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r8
	rsc	r4, r1, r3, lsr #1
	mla	r7, r7, lr, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r2, r5, lsl #1
	mla	r7, r4, r8, r7
	orr	r5, r5, #48
	sub	r4, r10, r0
	strb	r5, [r4, #22]
	add	r0, r0, #1
	rsbs	r2, r2, #9
	rscs	r2, r3, #0
	mov	r2, r6
	mov	r3, r7
	blo	.LBB6_20
@ %bb.21:
	sub	r1, r10, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #27]
	mov	r1, #0
	mov	r0, #0
	mov	r2, #0
.LBB6_22:                               @ =>This Inner Loop Header: Depth=1
	lsr	r3, r9, #1
	orr	r3, r3, r2, lsl #31
	adds	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r6, r5, r7, r8
	bic	r6, r5, #3
	add	r6, r6, r5, lsr #2
	sub	r7, r7, r6
	subs	r3, r3, r7
	umull	r7, r6, r3, r8
	rsc	r5, r1, r2, lsr #1
	mla	r3, r3, lr, r6
	add	r6, r7, r7, lsl #2
	sub	r6, r9, r6, lsl #1
	mla	r3, r5, r8, r3
	orr	r6, r6, #48
	sub	r5, r10, r0
	strb	r6, [r5, #22]
	add	r0, r0, #1
	rsbs	r6, r9, #9
	rscs	r2, r2, #0
	mov	r9, r7
	mov	r2, r3
	blo	.LBB6_22
@ %bb.23:
	sub	r1, r10, r0
	add	r1, r1, #23
	add	r2, r0, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.24:
.LCPI6_1:
	.long	b-(.LPC6_0+8)
.LCPI6_2:
	.long	a-(.LPC6_1+8)
.LCPI6_3:
	.long	u-(.LPC6_2+8)
.LCPI6_4:
	.long	f-(.LPC6_3+8)
.LCPI6_5:
	.long	g-(.LPC6_4+8)
.LCPI6_6:
	.long	c-(.LPC6_5+8)
.Lfunc_end6:
	.size	reduce, .Lfunc_end6-reduce
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function shuffle
	.type	shuffle,%function
	.code	32                              @ @shuffle
shuffle:
	.fnstart
@ %bb.0:
	mov	r1, #0
	ldr	r12, .LCPI7_0
.LPC7_0:
	add	r12, pc, r12
.LBB7_1:                                @ =>This Inner Loop Header: Depth=1
	add	r2, r12, r1, lsl #2
	ldr	r3, [r2, #808]
	ldr	r0, [r12, -r1, lsl #2]
	str	r3, [r12, -r1, lsl #2]
	str	r0, [r2, #808]
	sub	r1, r1, #1
	cmn	r1, #101
	bne	.LBB7_1
@ %bb.2:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	mov	r1, #0
	ldr	lr, .LCPI7_1
.LPC7_1:
	add	lr, pc, lr
.LBB7_3:                                @ =>This Inner Loop Header: Depth=1
	add	r0, lr, r1
	ldrb	r3, [r0, #202]
	ldrb	r2, [lr, -r1]
	strb	r3, [lr, -r1]
	strb	r2, [r0, #202]
	sub	r1, r1, #1
	cmn	r1, #101
	bne	.LBB7_3
@ %bb.4:
	add	r0, r12, #4
	ldr	r1, .LCPI7_2
.LPC7_2:
	add	r1, pc, r1
	add	r1, r1, #2
	mov	r2, #0
	ldr	r12, .LCPI7_3
.LPC7_3:
	add	r12, pc, r12
	ldr	lr, .LCPI7_4
.LPC7_4:
	add	lr, pc, lr
.LBB7_5:                                @ =>This Inner Loop Header: Depth=1
	ldrd	r4, r5, [r0, #-4]
	ldrh	r3, [r1]
	ldrh	r6, [r1, #-2]
	add	r4, r5, r4
	str	r4, [r12, -r2, lsl #1]
	sub	r3, r6, r3
	strh	r3, [lr, -r2]
	add	r1, r1, #4
	add	r0, r0, #8
	sub	r2, r2, #2
	cmn	r2, #202
	bne	.LBB7_5
@ %bb.6:
	pop	{r4, r5, r6, pc}
	.p2align	2
@ %bb.7:
.LCPI7_0:
	.long	a-(.LPC7_0+8)
.LCPI7_1:
	.long	u-(.LPC7_1+8)
.LCPI7_2:
	.long	s-(.LPC7_2+8)
.LCPI7_3:
	.long	c-(.LPC7_3+8)
.LCPI7_4:
	.long	t-(.LPC7_4+8)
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
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

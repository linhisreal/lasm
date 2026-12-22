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
	ldr	r2, .LCPI1_1
	mov	r0, #7
	ldr	r8, .LCPI1_2
	mov	r9, #0
	ldr	r3, .LCPI1_3
.LPC1_0:
	add	r2, pc, r2
	ldr	r12, .LCPI1_4
.LPC1_1:
	add	r8, pc, r8
	ldr	r1, .LCPI1_5
.LPC1_2:
	add	r3, pc, r3
	ldr	r10, .LCPI1_6
.LPC1_3:
	add	r12, pc, r12
	vldr	d16, .LCPI1_0
.LPC1_4:
	add	r1, pc, r1
.LPC1_5:
	add	r10, pc, r10
	vmov.f32	s0, #2.500000e-01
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
	lsr	r5, r5, #6
	add	r2, r4, r2, lsr #1
	mov	r4, #1000
	mls	r5, r5, r4, r0
	ldr	r4, .LCPI1_7
	str	lr, [r8]
	lsr	r2, r2, #9
.LPC1_6:
	add	r4, pc, r4
	str	r7, [r4, r9]
	lsr	r7, r6, #10
	sub	r6, r5, #500
	lsr	r5, r0, #3
	movw	r4, #2001
	mls	r7, r7, r4, r0
	strh	r5, [r10], #2
	ldr	r4, .LCPI1_8
.LPC1_7:
	add	r4, pc, r4
	str	r6, [r4, r9]
	movw	r4, #61441
	movt	r4, #255
	umull	r6, r5, r0, r4
	movw	r4, #777
	mls	r2, r2, r4, r0
	lsr	r6, r5, #4
	sub	r5, r11, #256
	str	r5, [r8, #4]
	lsr	r5, r0, #11
	add	r6, r6, r6, lsl #12
	vmov	s6, r2
	vcvt.f32.s32	s6, s6
	sub	r2, r7, #1000
	lsr	r7, r0, #17
	strh	r5, [r1], #2
	sub	r6, r0, r6
	vmov	s8, r2
	vmov	s4, r6
	lsr	r6, r0, #5
	strb	r7, [r3], #1
	add	r8, r8, #8
	vmul.f32	s6, s6, s0
	strb	r6, [r12], #1
	vcvt.f64.s32	d17, s4
	ldr	r2, .LCPI1_9
	vcvt.f32.s32	s4, s8
.LPC1_8:
	add	r2, pc, r2
	add	r2, r2, r9
	vmul.f64	d17, d17, d16
	vstr	s6, [r2]
	vmul.f32	s4, s4, s2
	ldr	r2, .LCPI1_10
.LPC1_9:
	add	r2, pc, r2
	add	r2, r2, r9
	add	r9, r9, #4
	vstr	s4, [r2]
	cmp	r9, #812
	ldr	r2, [sp]                        @ 4-byte Reload
	vstmia	r2!, {d17}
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
	ldr	r1, .LCPI2_0
	mov	r3, #0
	ldr	r2, .LCPI2_1
	ldr	r12, .LCPI2_2
.LPC2_0:
	add	r1, pc, r1
	vmov.i32	q8, #0x3
.LPC2_1:
	add	r2, pc, r2
.LPC2_2:
	add	r12, pc, r12
.LBB2_1:                                @ =>This Inner Loop Header: Depth=1
	add	r0, r1, r3
	vld1.32	{d18, d19}, [r0]!
	vshr.s32	q10, q9, #2
	vld1.32	{d22, d23}, [r0]
	add	r0, r2, r3
	vld1.32	{d24, d25}, [r0]!
	vsub.i32	q9, q9, q10
	vshr.s32	q10, q11, #2
	vld1.32	{d26, d27}, [r0]
	add	r0, r12, r3
	vmla.i32	q9, q12, q8
	add	r3, r3, #32
	cmp	r3, #800
	vsub.i32	q10, q11, q10
	vmla.i32	q10, q13, q8
	vst1.32	{d18, d19}, [r0]!
	vst1.32	{d20, d21}, [r0]
	bne	.LBB2_1
@ %bb.2:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	add	lr, r2, #800
	ldr	r2, [r1, #800]
	ldm	lr, {r0, r3, lr}
	add	r3, r3, r3, lsl #1
	add	r4, lr, lr, lsl #1
	ldr	r5, [r1, #804]
	add	r0, r0, r0, lsl #1
	ldr	r1, [r1, #808]
	sub	r2, r2, r2, asr #2
	sub	r5, r5, r5, asr #2
	sub	r1, r1, r1, asr #2
	add	r0, r2, r0
	add	r2, r5, r3
	add	r1, r1, r4
	str	r2, [r12, #804]
	mov	r2, #0
	str	r0, [r12, #800]
	str	r1, [r12, #808]
	ldr	r1, .LCPI2_3
	ldr	r0, .LCPI2_4
.LPC2_3:
	add	r1, pc, r1
.LPC2_4:
	add	r0, pc, r0
.LBB2_3:                                @ =>This Inner Loop Header: Depth=1
	add	r5, r0, r2
	add	r3, r1, r2
	vld1.16	{d16, d17}, [r3]!
	add	r2, r2, #32
	vld1.16	{d18, d19}, [r5]
	cmp	r2, #384
	vmov.i16	q10, #0x5
	vmla.i16	q10, q8, q9
	vld1.16	{d16, d17}, [r3]
	vst1.16	{d20, d21}, [r5]!
	vld1.16	{d18, d19}, [r5]
	vmov.i16	q10, #0x5
	vmla.i16	q10, q8, q9
	vst1.16	{d20, d21}, [r5]
	bne	.LBB2_3
@ %bb.4:
	mov	r3, #392
	mov	r2, r0
	movw	r12, #394
	ldrh	lr, [r2, r3]!
	ldrh	r6, [r1, r3]
	mov	r3, r0
	ldrh	r5, [r3, r12]!
	ldrh	r4, [r1, r12]
	mul	lr, r6, lr
	mul	r12, r4, r5
	mov	r4, #384
	mov	r5, r0
	ldrh	r6, [r5, r4]!
	ldrh	r4, [r1, r4]
	mul	r4, r4, r6
	add	r4, r4, #5
	strh	r4, [r5]
	movw	r4, #386
	mov	r5, r0
	ldrh	r6, [r5, r4]!
	ldrh	r4, [r1, r4]
	mul	r4, r4, r6
	add	r4, r4, #5
	strh	r4, [r5]
	mov	r4, #388
	mov	r5, r0
	ldrh	r6, [r5, r4]!
	ldrh	r4, [r1, r4]
	mul	r4, r4, r6
	add	r4, r4, #5
	strh	r4, [r5]
	movw	r4, #390
	mov	r5, r0
	ldrh	r6, [r5, r4]!
	ldrh	r4, [r1, r4]
	mul	r4, r4, r6
	add	r6, lr, #5
	strh	r6, [r2]
	add	r2, r12, #5
	mov	lr, #3
	strh	r2, [r3]
	mov	r2, #396
	mov	r3, r0
	add	r4, r4, #5
	ldrh	r6, [r3, r2]!
	ldrh	r2, [r1, r2]
	strh	r4, [r5]
	mul	r2, r2, r6
	add	r2, r2, #5
	strh	r2, [r3]
	movw	r2, #398
	mov	r3, r0
	ldrh	r6, [r3, r2]!
	ldrh	r2, [r1, r2]
	mul	r2, r2, r6
	add	r2, r2, #5
	strh	r2, [r3]
	mov	r2, #400
	mov	r3, r0
	ldrh	r6, [r3, r2]!
	ldrh	r2, [r1, r2]
	mul	r2, r2, r6
	add	r2, r2, #5
	strh	r2, [r3]
	movw	r2, #402
	mov	r3, r0
	ldrh	r6, [r3, r2]!
	ldrh	r2, [r1, r2]
	mul	r2, r2, r6
	add	r2, r2, #5
	strh	r2, [r3]
	mov	r2, #404
	ldrh	r3, [r0, r2]!
	ldrh	r1, [r1, r2]
	mul	r1, r1, r3
	add	r1, r1, #5
	strh	r1, [r0]
	ldr	r2, .LCPI2_5
.LPC2_5:
	add	r2, pc, r2
	mov	r3, r2
	vld1.8	{d16, d17}, [r3:128]!
	ldr	r0, .LCPI2_6
	vld1.64	{d20, d21}, [r3:128]
.LPC2_6:
	add	r0, pc, r0
	mov	r1, r0
	vld1.8	{d18, d19}, [r1:128]!
	vadd.i8	q8, q9, q8
	vld1.8	{d18, d19}, [r1:128]!
	vadd.i8	q9, q9, q10
	vst1.64	{d16, d17}, [r2:128]
	ldrb	r12, [r0, #202]
	vst1.8	{d18, d19}, [r3:128]!
	mov	r2, r3
	vld1.8	{d16, d17}, [r2:128]!
	vld1.8	{d18, d19}, [r1:128]!
	vadd.i8	q8, q9, q8
	vld1.8	{d18, d19}, [r1:128]!
	vld1.64	{d20, d21}, [r2:128]
	vadd.i8	q9, q9, q10
	vst1.64	{d16, d17}, [r3:128]
	vst1.8	{d18, d19}, [r2:128]!
	mov	r3, r2
	vld1.8	{d16, d17}, [r3:128]!
	vld1.8	{d18, d19}, [r1:128]!
	vadd.i8	q8, q9, q8
	vld1.8	{d18, d19}, [r1:128]!
	vld1.64	{d20, d21}, [r3:128]
	vadd.i8	q9, q9, q10
	vst1.64	{d16, d17}, [r2:128]
	vst1.8	{d18, d19}, [r3:128]!
	mov	r2, r3
	vld1.8	{d16, d17}, [r2:128]!
	vld1.8	{d18, d19}, [r1:128]!
	vadd.i8	q8, q9, q8
	vld1.8	{d18, d19}, [r1:128]!
	vld1.64	{d20, d21}, [r2:128]
	vadd.i8	q9, q9, q10
	vst1.64	{d16, d17}, [r3:128]
	vst1.8	{d18, d19}, [r2:128]!
	mov	r6, r2
	vld1.8	{d16, d17}, [r6:128]!
	vld1.8	{d18, d19}, [r1:128]!
	vadd.i8	q8, q9, q8
	vld1.8	{d18, d19}, [r1:128]!
	vld1.64	{d20, d21}, [r6:128]
	vadd.i8	q9, q9, q10
	vst1.64	{d16, d17}, [r2:128]
	mov	r2, #42
	vst1.8	{d18, d19}, [r6:128]!
	mov	r3, r6
	vld1.8	{d16, d17}, [r3:128]!
	vld1.8	{d18, d19}, [r1:128]!
	vadd.i8	q8, q9, q8
	vld1.8	{d18, d19}, [r1:128]!
	vld1.64	{d20, d21}, [r3:128]
	vadd.i8	q9, q9, q10
	vst1.8	{d18, d19}, [r3:128]!
	vst1.8	{d16, d17}, [r6:128], r2
	mov	r2, #9
	mov	r5, r3
	vld1.8	{d17}, [r1:64]!
	vld1.8	{d16}, [r5:64], r2
	vadd.i8	d16, d17, d16
	ldrb	r1, [r1]
	ldrb	r2, [r0, #201]
	ldrb	r4, [r5]
	vst1.8	{d16}, [r3:64]!
	ldrb	r0, [r3]
	add	r0, r1, r0
	ldrb	r1, [r6]
	strb	r0, [r3]
	add	r0, r2, r4
	strb	r0, [r5]
	add	r0, r12, r1
	mov	r1, #0
	strb	r0, [r6]
	ldr	r12, .LCPI2_7
.LPC2_7:
	add	r12, pc, r12
.LBB2_5:                                @ =>This Inner Loop Header: Depth=1
	add	r3, r12, r1
	add	r1, r1, #32
	vld1.64	{d16, d17}, [r3]
	cmp	r1, #1600
	vmov	r6, r5, d17
	vmov	r0, r2, d16
	add	r5, r5, r5, lsl #1
	umull	r6, r4, r6, lr
	add	r2, r2, r2, lsl #1
	umull	r0, r7, r0, lr
	vmov.32	d19[0], r6
	vmov.32	d18[0], r0
	add	r0, r4, r5
	vmov.32	d19[1], r0
	add	r0, r7, r2
	vmov.32	d18[1], r0
	vsra.s64	q9, q8, #5
	vst1.64	{d18, d19}, [r3]!
	vld1.64	{d16, d17}, [r3]
	vmov	r5, r6, d17
	vmov	r0, r2, d16
	add	r6, r6, r6, lsl #1
	umull	r5, r7, r5, lr
	add	r2, r2, r2, lsl #1
	umull	r0, r4, r0, lr
	vmov.32	d19[0], r5
	vmov.32	d18[0], r0
	add	r0, r7, r6
	vmov.32	d19[1], r0
	add	r0, r4, r2
	vmov.32	d18[1], r0
	vsra.s64	q9, q8, #5
	vst1.64	{d18, d19}, [r3]
	bne	.LBB2_5
@ %bb.6:
	ldr	r7, [r12, #1616]
	mov	lr, #3
	ldr	r6, [r12, #1620]
	ldr	r2, [r12, #1608]
	umull	r4, r5, r7, lr
	lsr	r7, r7, #5
	ldr	r3, [r12, #1612]
	add	r0, r6, r6, lsl #1
	ldr	r8, [r12, #1600]
	orr	r7, r7, r6, lsl #27
	ldr	r1, [r12, #1604]
	vmov.f32	s0, #1.500000e+00
	add	r0, r5, r0
	adds	r4, r4, r7
	add	r7, r3, r3, lsl #1
	adc	r0, r0, r6, asr #5
	str	r4, [r12, #1616]
	umull	r5, r6, r2, lr
	lsr	r2, r2, #5
	str	r0, [r12, #1620]
	orr	r2, r2, r3, lsl #27
	mov	r0, #0
	add	r6, r6, r7
	adds	r2, r5, r2
	add	r5, r1, r1, lsl #1
	adc	r3, r6, r3, asr #5
	str	r2, [r12, #1608]
	umull	r7, r6, r8, lr
	str	r3, [r12, #1612]
	add	r6, r6, r5
	lsr	r5, r8, #5
	orr	r5, r5, r1, lsl #27
	adds	r7, r7, r5
	adc	r1, r6, r1, asr #5
	str	r7, [r12, #1600]
	str	r1, [r12, #1604]
	ldr	r1, .LCPI2_8
	ldr	r2, .LCPI2_9
.LPC2_8:
	add	r1, pc, r1
.LPC2_9:
	add	r2, pc, r2
.LBB2_7:                                @ =>This Inner Loop Header: Depth=1
	add	r3, r1, r0
	vmov.f32	s6, s0
	vldr	s2, [r3]
	add	r3, r2, r0
	vldr	s4, [r3]
	add	r0, r0, #4
	vmla.f32	s6, s4, s2
	cmp	r0, #812
	vstr	s6, [r3]
	bne	.LBB2_7
@ %bb.8:
	ldr	r1, .LCPI2_10
	mov	r0, #203
	vmov.f64	d16, #-2.500000e-01
.LPC2_10:
	add	r1, pc, r1
	vmov.f64	d17, #5.000000e-01
.LBB2_9:                                @ =>This Inner Loop Header: Depth=1
	vldr	d18, [r1]
	subs	r0, r0, #1
	vmul.f64	d19, d18, d16
	vmla.f64	d19, d18, d17
	vstmia	r1!, {d19}
	bne	.LBB2_9
@ %bb.10:
	pop	{r4, r5, r6, r7, r8, pc}
	.p2align	2
@ %bb.11:
.LCPI2_0:
	.long	a-(.LPC2_0+8)
.LCPI2_1:
	.long	b-(.LPC2_1+8)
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
	movw	lr, #4016
	movw	r12, #899
	ldr	r8, .LCPI3_0
	movt	lr, #5221
	movt	r12, #29597
	mov	r2, #0
	mov	r5, #256
	movw	r9, #435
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
	movw	r3, #52429
	movw	r11, #52428
	mov	r2, #10
	mov	r10, #0
	movt	r3, #52428
	movt	r11, #52428
	mov	r7, #0
	strb	r2, [sp, #23]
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
	rsbs	r0, r0, #9
	mla	r2, r5, r3, r2
	orr	r5, r6, #48
	mov	r6, sp
	sub	r6, r6, r7
	rscs	r0, r1, #0
	add	r7, r7, #1
	mov	r0, r4
	mov	r1, r2
	strb	r5, [r6, #22]
	blo	.LBB3_3
@ %bb.4:
	mov	r0, sp
	add	r2, r7, #1
	sub	r0, r0, r7
	mov	r7, #4
	add	r1, r0, #23
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #0
	movw	r10, #811
	ldr	r8, .LCPI3_1
	mov	r4, #0
	mov	r0, r12
	mov	r1, lr
.LPC3_1:
	add	r8, pc, r8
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
	mov	r7, r2
	sbcs	r4, r4, #0
	mov	r4, r5
	blo	.LBB3_5
@ %bb.6:
	mov	r2, #10
	mov	r8, #0
	strb	r2, [sp, #23]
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
	rsbs	r0, r0, #9
	mla	r4, r7, r3, r4
	rscs	r0, r1, #0
	sub	r7, r10, r2
	orr	r6, r6, #48
	add	r2, r2, #1
	mov	r0, r5
	mov	r1, r4
	strb	r6, [r7, #22]
	blo	.LBB3_7
@ %bb.8:
	sub	r0, r10, r2
	add	r2, r2, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #0
	ldr	r8, .LCPI3_2
	movw	r6, #811
	mov	r4, #0
	mov	r0, r12
.LPC3_2:
	add	r8, pc, r8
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
	mov	r7, r2
	sbcs	r4, r4, #0
	mov	r4, r5
	blo	.LBB3_9
@ %bb.10:
	mov	r2, #10
	mov	r8, #0
	strb	r2, [sp, #23]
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
	rsbs	r0, r0, #9
	mla	r4, r7, r3, r4
	rscs	r0, r1, #0
	sub	r7, r10, r2
	orr	r6, r6, #48
	add	r2, r2, #1
	mov	r0, r5
	mov	r1, r4
	strb	r6, [r7, #22]
	blo	.LBB3_11
@ %bb.12:
	sub	r0, r10, r2
	add	r2, r2, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #0
	ldr	r8, .LCPI3_3
	movw	r10, #405
	mov	r4, #0
	mov	r0, r12
.LPC3_3:
	add	r8, pc, r8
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
	mov	r7, r2
	sbcs	r4, r4, #0
	mov	r4, r5
	blo	.LBB3_13
@ %bb.14:
	mov	r2, #10
	mov	r8, #0
	strb	r2, [sp, #23]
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
	rsbs	r0, r0, #9
	mla	r4, r7, r3, r4
	rscs	r0, r1, #0
	sub	r7, r10, r2
	orr	r6, r6, #48
	add	r2, r2, #1
	mov	r0, r5
	mov	r1, r4
	strb	r6, [r7, #22]
	blo	.LBB3_15
@ %bb.16:
	sub	r0, r10, r2
	add	r2, r2, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #0
	ldr	r8, .LCPI3_4
	movw	r10, #405
	mov	r4, #0
	mov	r0, r12
.LPC3_4:
	add	r8, pc, r8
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
	mov	r7, r2
	sbcs	r4, r4, #0
	mov	r4, r5
	blo	.LBB3_17
@ %bb.18:
	mov	r2, #10
	mov	r8, #0
	strb	r2, [sp, #23]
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
	rsbs	r0, r0, #9
	mla	r4, r7, r3, r4
	rscs	r0, r1, #0
	sub	r7, r10, r2
	orr	r6, r6, #48
	add	r2, r2, #1
	mov	r0, r5
	mov	r1, r4
	strb	r6, [r7, #22]
	blo	.LBB3_19
@ %bb.20:
	sub	r0, r10, r2
	add	r2, r2, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r6, #0
	ldr	r8, .LCPI3_5
	mov	r4, #0
	mov	r0, r12
	mov	r1, lr
.LPC3_5:
	add	r8, pc, r8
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
	mov	r6, r5
	sbcs	r4, r4, #0
	mov	r4, r7
	blo	.LBB3_21
@ %bb.22:
	mov	r2, #10
	mov	r8, #0
	strb	r2, [sp, #23]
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
	rsbs	r0, r0, #9
	mla	r4, r7, r3, r4
	rscs	r0, r1, #0
	sub	r7, r10, r2
	orr	r6, r6, #48
	add	r2, r2, #1
	mov	r0, r5
	mov	r1, r4
	strb	r6, [r7, #22]
	blo	.LBB3_23
@ %bb.24:
	sub	r0, r10, r2
	add	r2, r2, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r6, #0
	ldr	r8, .LCPI3_6
	mov	r4, #0
	mov	r0, r12
	mov	r1, lr
.LPC3_6:
	add	r8, pc, r8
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
	mov	r6, r5
	sbcs	r4, r4, #0
	mov	r4, r7
	blo	.LBB3_25
@ %bb.26:
	mov	r2, #10
	mov	r8, #0
	strb	r2, [sp, #23]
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
	rsbs	r0, r0, #9
	mla	r4, r7, r3, r4
	rscs	r0, r1, #0
	sub	r7, r10, r2
	orr	r6, r6, #48
	add	r2, r2, #1
	mov	r0, r5
	mov	r1, r4
	strb	r6, [r7, #22]
	blo	.LBB3_27
@ %bb.28:
	sub	r0, r10, r2
	add	r2, r2, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #0
	ldr	r8, .LCPI3_7
	movw	r10, #1623
	mov	r4, #0
	mov	r0, r12
.LPC3_7:
	add	r8, pc, r8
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
	mov	r7, r2
	sbcs	r4, r4, #0
	mov	r4, r5
	blo	.LBB3_29
@ %bb.30:
	mov	r2, #10
	mov	r8, #0
	strb	r2, [sp, #23]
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
	rsbs	r0, r0, #9
	mla	r4, r7, r3, r4
	rscs	r0, r1, #0
	sub	r7, r10, r2
	orr	r6, r6, #48
	add	r2, r2, #1
	mov	r0, r5
	mov	r1, r4
	strb	r6, [r7, #22]
	blo	.LBB3_31
@ %bb.32:
	sub	r0, r10, r2
	add	r2, r2, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #0
	ldr	r8, .LCPI3_8
	movw	r10, #811
	mov	r4, #0
	mov	r0, r12
.LPC3_8:
	add	r8, pc, r8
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
	mov	r7, r2
	sbcs	r4, r4, #0
	mov	r4, r5
	blo	.LBB3_33
@ %bb.34:
	mov	r2, #10
	mov	r8, #0
	strb	r2, [sp, #23]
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
	rsbs	r0, r0, #9
	mla	r4, r7, r3, r4
	rscs	r0, r1, #0
	sub	r7, r10, r2
	orr	r6, r6, #48
	add	r2, r2, #1
	mov	r0, r5
	mov	r1, r4
	strb	r6, [r7, #22]
	blo	.LBB3_35
@ %bb.36:
	sub	r0, r10, r2
	add	r2, r2, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, #0
	ldr	r8, .LCPI3_9
	movw	r10, #811
	mov	r4, #0
	mov	r0, r12
.LPC3_9:
	add	r8, pc, r8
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
	mov	r7, r2
	sbcs	r4, r4, #0
	mov	r4, r5
	blo	.LBB3_37
@ %bb.38:
	mov	r2, #10
	mov	r8, #0
	strb	r2, [sp, #23]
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
	rsbs	r0, r0, #9
	mla	r4, r7, r3, r4
	rscs	r0, r1, #0
	sub	r7, r10, r2
	orr	r6, r6, #48
	add	r2, r2, #1
	mov	r0, r5
	mov	r1, r4
	strb	r6, [r7, #22]
	blo	.LBB3_39
@ %bb.40:
	sub	r0, r10, r2
	add	r2, r2, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r1, #0
	ldr	r0, .LCPI3_10
	movw	r2, #1623
	mov	r4, #0
	mov	r7, #256
.LPC3_10:
	add	r0, pc, r0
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
	mov	r1, #0
	strb	r0, [sp, #23]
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
	rsbs	r7, r12, #9
	rscs	r7, lr, #0
	mla	r2, r2, r11, r5
	add	r5, r4, r4, lsl #2
	sub	r5, r12, r5, lsl #1
	mov	r12, r4
	mla	r2, r6, r3, r2
	sub	r6, r10, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	strb	r5, [r6, #22]
	mov	lr, r2
	blo	.LBB3_43
@ %bb.44:
	sub	r1, r10, r0
	add	r2, r0, #1
	add	r1, r1, #23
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
	.p2align	4                               @ -- Begin function logic
	.type	logic,%function
	.code	32                              @ @logic
logic:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	ldr	r0, .LCPI4_1
	mov	r3, #0
	ldr	r2, .LCPI4_2
	ldr	r12, .LCPI4_3
.LPC4_0:
	add	r0, pc, r0
	vmov.i32	q8, #0x55
.LPC4_1:
	add	r2, pc, r2
.LPC4_2:
	add	r12, pc, r12
.LBB4_1:                                @ =>This Inner Loop Header: Depth=1
	adr	r4, .LCPI4_10
	add	r1, r2, r3
	vld1.32	{d22, d23}, [r1]!
	vld1.64	{d18, d19}, [r4:128]
	add	r4, r0, r3
	vld1.32	{d20, d21}, [r4]!
	vld1.32	{d26, d27}, [r1]
	add	r1, r12, r3
	vld1.32	{d24, d25}, [r4]
	add	r3, r3, #32
	vand	q10, q10, q9
	cmp	r3, #800
	veor	q11, q11, q8
	vand	q9, q12, q9
	veor	q12, q13, q8
	vorr	q10, q11, q10
	vorr	q9, q12, q9
	vst1.32	{d20, d21}, [r1]!
	vst1.32	{d18, d19}, [r1]
	bne	.LBB4_1
	b	.LBB4_3
	.p2align	4
@ %bb.2:
.LCPI4_10:
	.long	65295                           @ 0xff0f
	.long	65295                           @ 0xff0f
	.long	65295                           @ 0xff0f
	.long	65295                           @ 0xff0f
	.p2align	2
.LBB4_3:
	add	lr, r0, #800
	add	r6, r2, #800
	ldm	r6, {r4, r5, r6}
	movw	r7, #65295
	eor	r6, r6, #85
	add	r12, r12, #800
	ldm	lr, {r1, r3, lr}
	and	r3, r3, r7
	eor	r4, r4, #85
	and	r1, r1, r7
	and	r7, lr, r7
	orr	r1, r4, r1
	eor	r4, r5, #85
	orr	r3, r4, r3
	orr	r7, r6, r7
	stm	r12, {r1, r3, r7}
	mov	r1, #0
.LBB4_4:                                @ =>This Inner Loop Header: Depth=1
	add	r3, r2, r1
	add	r7, r0, r1
	vld1.32	{d16, d17}, [r3]!
	add	r1, r1, #32
	vld1.32	{d18, d19}, [r7]
	cmp	r1, #800
	vmax.s32	q8, q9, q8
	vld1.32	{d18, d19}, [r3]
	vst1.32	{d16, d17}, [r7]!
	vld1.32	{d16, d17}, [r7]
	vmax.s32	q8, q8, q9
	vst1.32	{d16, d17}, [r7]
	bne	.LBB4_4
@ %bb.5:
	add	r7, r0, #800
	ldr	r6, [r2, #800]
	ldm	r7, {r1, r3, r7}
	ldr	r5, [r2, #804]
	cmp	r1, r6
	ldr	r4, [r2, #808]
	movgt	r6, r1
	cmp	r3, r5
	str	r6, [r0, #800]
	movgt	r5, r3
	cmp	r7, r4
	movgt	r4, r7
	str	r5, [r0, #804]
	str	r4, [r0, #808]
	mov	r0, #0
.LBB4_6:                                @ =>This Inner Loop Header: Depth=1
	add	r1, r2, r0
	add	r0, r0, #32
	vld1.32	{d16, d17}, [r1]
	cmp	r0, #800
	vabs.s32	q8, q8
	vst1.32	{d16, d17}, [r1]!
	vld1.32	{d16, d17}, [r1]
	vabs.s32	q8, q8
	vst1.32	{d16, d17}, [r1]
	bne	.LBB4_6
@ %bb.7:
	ldr	r3, .LCPI4_4
.LPC4_3:
	add	r3, pc, r3
	vld1.64	{d16, d17}, [r3:128]
	ldr	r12, .LCPI4_5
	ldr	r4, [r2, #800]
.LPC4_4:
	add	r12, pc, r12
	ldr	lr, [r2, #804]
	mov	r1, r12
	vld1.8	{d18, d19}, [r1:128]!
	vcgt.u8	q11, q8, q9
	cmp	r4, #0
	vsub.i8	q10, q9, q8
	rsbmi	r4, r4, #0
	vsub.i8	q8, q8, q9
	cmp	lr, #0
	ldr	r0, [r2, #808]
	rsbmi	lr, lr, #0
	str	r4, [r2, #800]
	cmp	r0, #0
	rsbmi	r0, r0, #0
	vbif	q8, q10, q11
	vld1.8	{d18, d19}, [r1:128]!
	str	r0, [r2, #808]
	mov	r0, #42
	vst1.8	{d16, d17}, [r3:128]!
	vld1.64	{d16, d17}, [r3:128]
	vcgt.u8	q11, q8, q9
	vsub.i8	q10, q9, q8
	vsub.i8	q8, q8, q9
	str	lr, [r2, #804]
	vbif	q8, q10, q11
	vld1.8	{d18, d19}, [r1:128]!
	vst1.8	{d16, d17}, [r3:128]!
	vld1.64	{d16, d17}, [r3:128]
	vcgt.u8	q11, q8, q9
	vsub.i8	q10, q9, q8
	vsub.i8	q8, q8, q9
	vbif	q8, q10, q11
	vld1.8	{d18, d19}, [r1:128]!
	vst1.8	{d16, d17}, [r3:128]!
	vld1.64	{d16, d17}, [r3:128]
	vcgt.u8	q11, q8, q9
	vsub.i8	q10, q9, q8
	vsub.i8	q8, q8, q9
	vbif	q8, q10, q11
	vld1.8	{d18, d19}, [r1:128]!
	vld1.8	{d24, d25}, [r1:128]!
	vst1.8	{d16, d17}, [r3:128]!
	mov	r2, r3
	vld1.8	{d16, d17}, [r2:128]!
	vld1.64	{d22, d23}, [r2:128]
	vcgt.u8	q14, q8, q9
	vcgt.u8	q15, q11, q12
	vsub.i8	q10, q9, q8
	vsub.i8	q8, q8, q9
	vsub.i8	q13, q12, q11
	vsub.i8	q9, q11, q12
	vbif	q8, q10, q14
	vbif	q9, q13, q15
	vst1.64	{d16, d17}, [r3:128]
	vst1.8	{d18, d19}, [r2:128]!
	mov	r3, r2
	vld1.8	{d18, d19}, [r1:128]!
	vld1.8	{d16, d17}, [r3:128]!
	vld1.8	{d24, d25}, [r1:128]!
	vld1.64	{d22, d23}, [r3:128]
	vcgt.u8	q14, q8, q9
	vcgt.u8	q15, q11, q12
	vsub.i8	q10, q9, q8
	vsub.i8	q8, q8, q9
	vsub.i8	q13, q12, q11
	vsub.i8	q9, q11, q12
	vbif	q8, q10, q14
	vbif	q9, q13, q15
	vst1.64	{d16, d17}, [r2:128]
	vst1.8	{d18, d19}, [r3:128]!
	mov	r2, r3
	vld1.8	{d18, d19}, [r1:128]!
	vld1.8	{d16, d17}, [r2:128]!
	vld1.8	{d24, d25}, [r1:128]!
	vld1.64	{d22, d23}, [r2:128]
	vcgt.u8	q14, q8, q9
	vcgt.u8	q15, q11, q12
	vsub.i8	q10, q9, q8
	vsub.i8	q8, q8, q9
	vsub.i8	q13, q12, q11
	vsub.i8	q9, q11, q12
	vbif	q8, q10, q14
	vbif	q9, q13, q15
	vst1.64	{d16, d17}, [r3:128]
	vst1.8	{d18, d19}, [r2:128]!
	vld1.8	{d18, d19}, [r1:128]!
	mov	r3, r2
	vld1.8	{d16, d17}, [r3:128]!
	vcgt.u8	q11, q8, q9
	vsub.i8	q10, q9, q8
	vsub.i8	q8, q8, q9
	vld1.8	{d26, d27}, [r1:128]!
	vld1.64	{d24, d25}, [r3:128]
	vsub.i8	q9, q13, q12
	vbif	q8, q10, q11
	vcgt.u8	q10, q12, q13
	vsub.i8	q11, q12, q13
	vbit	q9, q11, q10
	vst1.8	{d16, d17}, [r2:128], r0
	mov	r0, #9
	vld1.8	{d17}, [r1:64]!
	vst1.8	{d18, d19}, [r3:128]!
	mov	r7, r3
	vld1.8	{d16}, [r7:64], r0
	vcgt.u8	d19, d16, d17
	vsub.i8	d18, d17, d16
	vsub.i8	d16, d16, d17
	vbif	d16, d18, d19
	ldrb	r0, [r1]
	ldrb	r1, [r12, #201]
	ldrb	r5, [r7]
	vst1.8	{d16}, [r3:64]!
	ldrb	r4, [r3]
	vmov.i16	q8, #0x1
	ldrb	r12, [r12, #202]
	subs	r6, r0, r4
	sublo	r6, r4, r0
	ldrb	r0, [r2]
	strb	r6, [r3]
	subs	r3, r1, r5
	sublo	r3, r5, r1
	subs	r1, r12, r0
	sublo	r1, r0, r12
	strb	r3, [r7]
	strb	r1, [r2]
	mov	r2, #0
	ldr	r0, .LCPI4_6
	ldr	r1, .LCPI4_7
.LPC4_5:
	add	r0, pc, r0
.LPC4_6:
	add	r1, pc, r1
.LBB4_8:                                @ =>This Inner Loop Header: Depth=1
	add	r3, r0, r2
	add	r7, r1, r2
	vld1.16	{d18, d19}, [r3]
	add	r2, r2, #32
	vld1.16	{d22, d23}, [r7]!
	cmp	r2, #384
	vshl.i16	q10, q9, #1
	vceq.i16	q9, q9, q11
	vbsl	q9, q8, q10
	vld1.16	{d22, d23}, [r7]
	vst1.16	{d18, d19}, [r3]!
	vld1.16	{d18, d19}, [r3]
	vshl.i16	q10, q9, #1
	vceq.i16	q9, q9, q11
	vbsl	q9, q8, q10
	vst1.16	{d18, d19}, [r3]
	bne	.LBB4_8
@ %bb.9:
	movw	r5, #394
	mov	r2, r0
	mov	r7, #384
	ldrh	r3, [r2, r5]!
	ldrh	r12, [r1, r5]
	mov	r5, r0
	ldrh	r6, [r1, r7]
	ldrh	r7, [r5, r7]!
	cmp	r7, r6
	lsl	r4, r7, #1
	movweq	r4, #1
	movw	r7, #386
	strh	r4, [r5]
	mov	r5, r0
	ldrh	r6, [r1, r7]
	ldrh	r7, [r5, r7]!
	cmp	r7, r6
	lsl	r4, r7, #1
	movweq	r4, #1
	mov	r7, #388
	strh	r4, [r5]
	mov	r5, r0
	ldrh	r6, [r1, r7]
	ldrh	r7, [r5, r7]!
	cmp	r7, r6
	lsl	r4, r7, #1
	movweq	r4, #1
	movw	r7, #390
	strh	r4, [r5]
	mov	r5, r0
	ldrh	r6, [r1, r7]
	ldrh	r7, [r5, r7]!
	cmp	r7, r6
	lsl	r4, r7, #1
	movweq	r4, #1
	mov	r7, #392
	strh	r4, [r5]
	mov	r5, r0
	ldrh	r6, [r1, r7]
	ldrh	r7, [r5, r7]!
	cmp	r7, r6
	lsl	r4, r7, #1
	movweq	r4, #1
	cmp	r3, r12
	strh	r4, [r5]
	lsl	r7, r3, #1
	movweq	r7, #1
	strh	r7, [r2]
	mov	r2, #396
	mov	r3, r0
	ldrh	r7, [r3, r2]!
	ldrh	r2, [r1, r2]
	lsl	r6, r7, #1
	cmp	r7, r2
	movweq	r6, #1
	movw	r2, #398
	strh	r6, [r3]
	mov	r3, r0
	ldrh	r7, [r3, r2]!
	ldrh	r2, [r1, r2]
	lsl	r6, r7, #1
	cmp	r7, r2
	movweq	r6, #1
	mov	r2, #400
	strh	r6, [r3]
	mov	r3, r0
	ldrh	r7, [r3, r2]!
	ldrh	r2, [r1, r2]
	lsl	r6, r7, #1
	cmp	r7, r2
	movweq	r6, #1
	movw	r2, #402
	strh	r6, [r3]
	mov	r3, r0
	ldrh	r7, [r3, r2]!
	ldrh	r2, [r1, r2]
	lsl	r6, r7, #1
	cmp	r7, r2
	movweq	r6, #1
	mov	r2, #404
	strh	r6, [r3]
	ldrh	r3, [r0, r2]!
	ldrh	r1, [r1, r2]
	lsl	r2, r3, #1
	cmp	r3, r1
	movweq	r2, #1
	strh	r2, [r0]
	mov	r2, #0
	ldr	r0, .LCPI4_8
	ldr	r1, .LCPI4_9
.LPC4_7:
	add	r0, pc, r0
.LPC4_8:
	add	r1, pc, r1
.LBB4_10:                               @ =>This Inner Loop Header: Depth=1
	add	r3, r0, r2
	add	r7, r1, r2
	vld1.32	{d16, d17}, [r3]
	add	r2, r2, #32
	vld1.32	{d18, d19}, [r7]!
	cmp	r2, #800
	vcgt.f32	q10, q9, q8
	vbit	q8, q9, q10
	vld1.32	{d18, d19}, [r7]
	vst1.32	{d16, d17}, [r3]!
	vld1.32	{d16, d17}, [r3]
	vcgt.f32	q10, q9, q8
	vbit	q8, q9, q10
	vst1.32	{d16, d17}, [r3]
	bne	.LBB4_10
@ %bb.11:
	vldr	s0, [r1, #800]
	vldr	s6, [r0, #800]
	vcmp.f32	s6, s0
	vldr	s2, [r1, #804]
	vldr	s8, [r0, #804]
	vldr	s4, [r1, #808]
	vldr	s10, [r0, #808]
	vmrs	APSR_nzcv, fpscr
	vcmp.f32	s8, s2
	vmovmi.f32	s6, s0
	vstr	s6, [r0, #800]
	vmrs	APSR_nzcv, fpscr
	vcmp.f32	s10, s4
	vmovmi.f32	s8, s2
	vstr	s8, [r0, #804]
	vmrs	APSR_nzcv, fpscr
	vmovmi.f32	s10, s4
	vstr	s10, [r0, #808]
	pop	{r4, r5, r6, r7, r11, pc}
	.p2align	2
@ %bb.12:
.LCPI4_1:
	.long	a-(.LPC4_0+8)
.LCPI4_2:
	.long	b-(.LPC4_1+8)
.LCPI4_3:
	.long	c-(.LPC4_2+8)
.LCPI4_4:
	.long	u-(.LPC4_3+8)
.LCPI4_5:
	.long	w-(.LPC4_4+8)
.LCPI4_6:
	.long	t-(.LPC4_5+8)
.LCPI4_7:
	.long	s-(.LPC4_6+8)
.LCPI4_8:
	.long	f-(.LPC4_7+8)
.LCPI4_9:
	.long	g-(.LPC4_8+8)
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
	.save	{r4, r5, r6, r7, r8, r9, r10, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r3, .LCPI5_0
	mov	r1, #0
	ldr	r2, .LCPI5_1
	ldr	r12, .LCPI5_2
.LPC5_0:
	add	r3, pc, r3
.LPC5_1:
	add	r2, pc, r2
.LPC5_2:
	add	r12, pc, r12
.LBB5_1:                                @ =>This Inner Loop Header: Depth=1
	add	r4, r2, r1
	add	r0, r12, r1
	vld1.16	{d16}, [r4]!
	add	r1, r1, #16
	vld1.16	{d17}, [r0]!
	cmp	r1, #400
	vmull.s16	q8, d17, d16
	vld1.16	{d18}, [r4]
	vld1.16	{d19}, [r0]
	vmull.s16	q9, d19, d18
	vst1.32	{d16, d17}, [r3]!
	vst1.32	{d18, d19}, [r3]!
	bne	.LBB5_1
@ %bb.2:
	movw	lr, #402
	mov	r0, #400
	mov	r3, #404
	ldrsh	r6, [r2, r0]
	ldrsh	r0, [r12, r0]
	ldrsh	r4, [r2, r3]
	ldrsh	r3, [r12, r3]
	smulbb	r0, r0, r6
	ldrsh	r5, [r2, lr]
	ldrsh	r1, [r12, lr]
	smulbb	r3, r3, r4
	smulbb	r6, r1, r5
	ldr	r1, .LCPI5_3
.LPC5_3:
	add	r1, pc, r1
	str	r0, [r1, #800]
	mov	r0, #0
	str	r6, [r1, #804]
	str	r3, [r1, #808]
	ldr	r12, .LCPI5_4
	ldr	r3, .LCPI5_5
.LPC5_4:
	add	r12, pc, r12
.LPC5_5:
	add	r3, pc, r3
.LBB5_3:                                @ =>This Inner Loop Header: Depth=1
	add	r6, r12, r0
	add	r5, r3, r0
	vld1.8	{d16}, [r6:64]!
	add	r0, r0, #16
	vld1.8	{d17}, [r5:64]!
	cmp	r0, #192
	vaddl.u8	q8, d17, d16
	vst1.16	{d16, d17}, [r2]!
	vldr	d18, [r6]
	vldr	d19, [r5]
	vaddl.u8	q9, d19, d18
	vst1.16	{d18, d19}, [r2]!
	bne	.LBB5_3
@ %bb.4:
	ldrb	r0, [r12, #192]
	mov	r6, #384
	ldrb	r4, [r3, #192]
	ldrb	r2, [r12, #193]
	add	r4, r4, r0
	ldrb	r5, [r3, #193]
	ldrb	r9, [r12, #194]
	add	r2, r5, r2
	ldrb	lr, [r12, #195]
	ldrb	r7, [r3, #194]
	ldrb	r8, [r3, #195]
	ldr	r0, .LCPI5_6
	ldrb	r10, [r12, #196]
.LPC5_6:
	add	r0, pc, r0
	strh	r4, [r0, r6]
	movw	r4, #386
	mov	r6, #388
	strh	r2, [r0, r4]
	add	r4, r7, r9
	add	r7, r8, lr
	movw	r2, #390
	ldrb	r5, [r3, #196]
	strh	r4, [r0, r6]
	ldrb	r4, [r12, #197]
	ldrb	r6, [r3, #197]
	strh	r7, [r0, r2]
	add	r2, r5, r10
	mov	r7, #392
	strh	r2, [r0, r7]
	add	r2, r6, r4
	movw	r4, #394
	strh	r2, [r0, r4]
	ldrb	r7, [r12, #198]
	ldrb	r2, [r3, #198]
	ldrb	r6, [r12, #199]
	add	r2, r2, r7
	mov	r7, #396
	ldrb	r4, [r3, #199]
	ldrb	r8, [r12, #200]
	ldrb	r5, [r3, #200]
	ldrb	r9, [r3, #201]
	ldrb	lr, [r12, #201]
	strh	r2, [r0, r7]
	add	r2, r4, r6
	movw	r6, #398
	movw	r7, #402
	ldrb	r4, [r12, #202]
	ldrb	r3, [r3, #202]
	strh	r2, [r0, r6]
	add	r2, r5, r8
	mov	r5, #400
	strh	r2, [r0, r5]
	add	r2, r9, lr
	strh	r2, [r0, r7]
	add	r2, r3, r4
	mov	r3, #404
	strh	r2, [r0, r3]
	mov	r0, #0
	ldr	r2, .LCPI5_7
	ldr	r3, .LCPI5_8
	ldr	lr, .LCPI5_9
.LPC5_7:
	add	r2, pc, r2
.LPC5_8:
	add	r3, pc, r3
.LPC5_9:
	add	lr, pc, lr
.LBB5_5:                                @ =>This Inner Loop Header: Depth=1
	add	r4, r3, r0
	add	r5, lr, r0
	vld1.32	{d16}, [r4]!
	add	r0, r0, #16
	vld1.32	{d17}, [r5]!
	cmp	r0, #800
	vmull.s32	q8, d17, d16
	vst1.64	{d16, d17}, [r2]!
	vldr	d18, [r4]
	vldr	d19, [r5]
	vmull.s32	q9, d19, d18
	vst1.64	{d18, d19}, [r2]!
	bne	.LBB5_5
@ %bb.6:
	add	r4, r3, #800
	add	r7, lr, #800
	ldm	r4, {r0, r2, r4}
	ldm	r7, {r5, r6, r7}
	smull	r4, r8, r7, r4
	smull	r0, r5, r5, r0
	ldr	r7, .LCPI5_10
.LPC5_10:
	add	r7, pc, r7
	smull	r2, r6, r6, r2
	str	r4, [r7, #1616]
	str	r0, [r7, #1600]
	str	r5, [r7, #1604]
	str	r8, [r7, #1620]
	str	r2, [r7, #1608]
	mov	r2, #0
	str	r6, [r7, #1612]
	ldr	r4, .LCPI5_11
	ldr	r0, .LCPI5_12
.LPC5_11:
	add	r4, pc, r4
.LPC5_12:
	add	r0, pc, r0
.LBB5_7:                                @ =>This Inner Loop Header: Depth=1
	add	r5, r0, r2
	add	r2, r2, #16
	vld1.32	{d0}, [r5]!
	cmp	r2, #800
	vldr	d1, [r5]
	vcvt.f64.f32	d19, s1
	vcvt.f64.f32	d17, s3
	vcvt.f64.f32	d18, s0
	vcvt.f64.f32	d16, s2
	vst1.64	{d18, d19}, [r4]!
	vst1.64	{d16, d17}, [r4]!
	bne	.LBB5_7
@ %bb.8:
	vldr	s0, [r0, #800]
	vldr	s2, [r0, #804]
	vldr	s4, [r0, #808]
	ldr	r0, .LCPI5_13
	vcvt.f64.f32	d16, s0
.LPC5_13:
	add	r0, pc, r0
	vcvt.f64.f32	d17, s2
	vcvt.f64.f32	d18, s4
	add	r2, r0, #1600
	vstr	d16, [r2]
	movw	r2, #1608
	add	r2, r0, r2
	add	r0, r0, #1616
	vstr	d17, [r2]
	mov	r2, #0
	vstr	d18, [r0]
	ldr	r0, .LCPI5_14
.LPC5_14:
	add	r0, pc, r0
.LBB5_9:                                @ =>This Inner Loop Header: Depth=1
	add	r4, r0, r2
	vld1.32	{d16, d17}, [r4]!
	vcvt.s32.f32	q8, q8
	vld1.32	{d18, d19}, [r4]
	add	r4, r3, r2
	vcvt.s32.f32	q9, q9
	add	r2, r2, #32
	cmp	r2, #800
	vst1.32	{d16, d17}, [r4]!
	vst1.32	{d18, d19}, [r4]
	bne	.LBB5_9
@ %bb.10:
	vldr	s0, [r0, #800]
	mov	r2, #0
	vldr	s2, [r0, #804]
	vldr	s4, [r0, #808]
	vcvt.s32.f32	s0, s0
	vcvt.s32.f32	s2, s2
	vcvt.s32.f32	s4, s4
	vstr	s0, [r3, #800]
	vstr	s2, [r3, #804]
	vstr	s4, [r3, #808]
.LBB5_11:                               @ =>This Inner Loop Header: Depth=1
	add	r3, lr, r2
	vld1.32	{d16, d17}, [r3]!
	vcvt.f32.s32	q8, q8
	vld1.32	{d18, d19}, [r3]
	add	r3, r0, r2
	vcvt.f32.s32	q9, q9
	add	r2, r2, #32
	cmp	r2, #800
	vst1.32	{d16, d17}, [r3]!
	vst1.32	{d18, d19}, [r3]
	bne	.LBB5_11
@ %bb.12:
	vldr	s0, [lr, #800]
	vldr	s2, [lr, #804]
	vldr	s4, [lr, #808]
	vcvt.f32.s32	s0, s0
	vcvt.f32.s32	s2, s2
	vcvt.f32.s32	s4, s4
	vstr	s0, [r0, #800]
	vstr	s2, [r0, #804]
	vstr	s4, [r0, #808]
	mov	r0, #0
.LBB5_13:                               @ =>This Inner Loop Header: Depth=1
	vld1.32	{d16, d17}, [r1]!
	mov	r3, r12
	vld1.32	{d18, d19}, [r1]!
	vshrn.i32	d16, q8, #4
	vshrn.i32	d17, q9, #4
	vuzp.8	d16, d18
	vmov.32	r2, d16[0]
	vuzp.8	d17, d18
	str	r2, [r3, r0]!
	add	r0, r0, #8
	cmp	r0, #200
	add	r2, r3, #4
	vst1.32	{d17[0]}, [r2:32]
	bne	.LBB5_13
@ %bb.14:
	ldr	r0, .LCPI5_15
.LPC5_15:
	add	r0, pc, r0
	ldr	r1, [r0, #800]
	ldr	r2, [r0, #804]
	ldr	r0, [r0, #808]
	lsr	r1, r1, #4
	strb	r1, [r12, #200]
	lsr	r1, r2, #4
	lsr	r0, r0, #4
	strb	r1, [r12, #201]
	strb	r0, [r12, #202]
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
	.p2align	2
@ %bb.15:
.LCPI5_0:
	.long	c-(.LPC5_0+8)
.LCPI5_1:
	.long	s-(.LPC5_1+8)
.LCPI5_2:
	.long	t-(.LPC5_2+8)
.LCPI5_3:
	.long	c-(.LPC5_3+8)
.LCPI5_4:
	.long	u-(.LPC5_4+8)
.LCPI5_5:
	.long	w-(.LPC5_5+8)
.LCPI5_6:
	.long	s-(.LPC5_6+8)
.LCPI5_7:
	.long	l-(.LPC5_7+8)
.LCPI5_8:
	.long	a-(.LPC5_8+8)
.LCPI5_9:
	.long	b-(.LPC5_9+8)
.LCPI5_10:
	.long	l-(.LPC5_10+8)
.LCPI5_11:
	.long	d-(.LPC5_11+8)
.LCPI5_12:
	.long	f-(.LPC5_12+8)
.LCPI5_13:
	.long	d-(.LPC5_13+8)
.LCPI5_14:
	.long	g-(.LPC5_14+8)
.LCPI5_15:
	.long	c-(.LPC5_15+8)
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
	.pad	#32
	sub	sp, sp, #32
	vmvn.i32	d16, #0x80000000
	mov	r0, #-2147483647
	ldr	r1, .LCPI6_1
	mov	r2, #0
	ldr	r6, .LCPI6_2
	vdup.32	d17, r0
.LPC6_0:
	add	r1, pc, r1
	vmov.i32	q9, #0x0
.LPC6_1:
	add	r6, pc, r6
	vmov.i32	q10, #0x0
	vorr	d22, d16, d16
	vorr	d23, d17, d17
.LBB6_1:                                @ =>This Inner Loop Header: Depth=1
	add	r0, r1, r2
	add	r3, r6, r2
	vld1.32	{d25}, [r3]!
	add	r2, r2, #16
	vld1.32	{d24}, [r0]!
	cmp	r2, #800
	vmin.s32	d16, d24, d16
	vmax.s32	d17, d25, d17
	vaddw.s32	q9, q9, d25
	vldr	d27, [r3]
	vldr	d26, [r0]
	vmin.s32	d22, d26, d22
	vmax.s32	d23, d27, d23
	vaddw.s32	q10, q10, d27
	bne	.LBB6_1
@ %bb.2:
	vmin.s32	d16, d16, d22
	vadd.i64	q9, q10, q9
	vmax.s32	d17, d17, d23
	vadd.i64	d20, d18, d19
	vpmin.s32	d21, d16, d16
	ldr	r0, [r6, #800]
	vmov.32	r4, d20[0]
	ldr	r7, [r1, #800]
	vmov.32	r12, d20[1]
	adds	r4, r4, r0
	vmov.32	r11, d21[0]
	ldr	r5, [r1, #804]
	adc	lr, r12, r0, asr #31
	cmp	r7, r11
	vpmax.s32	d17, d17, d17
	movlt	r11, r7
	ldr	r1, [r1, #808]
	cmp	r5, r11
	ldr	r3, [r6, #804]
	movlt	r11, r5
	ldr	r2, [r6, #808]
	cmp	r1, r11
	vmov.32	r12, d17[0]
	movlt	r11, r1
	adds	r1, r4, r3
	adc	r7, lr, r3, asr #31
	cmp	r0, r12
	movgt	r12, r0
	vmov.i32	q9, #0x0
	cmp	r3, r12
	vmov.i32	d16, #0x0
	movgt	r12, r3
	ldr	r3, .LCPI6_3
	cmp	r2, r12
	vmov.i32	d17, #0x0
	movgt	r12, r2
	adds	r1, r1, r2
	adc	r2, r7, r2, asr #31
	vmov.i32	q10, #0x0
	mov	r4, #0
.LPC6_2:
	add	r3, pc, r3
.LBB6_3:                                @ =>This Inner Loop Header: Depth=1
	add	r0, r3, r4
	vmov.f64	d22, #5.000000e-01
	add	r4, r4, #8
	cmp	r4, #200
	vld1.32	{d22[0]}, [r0:32]
	add	r0, r0, #4
	vld1.32	{d23[0]}, [r0:32]
	vmovl.u8	q12, d22
	vbic.i16	d16, #0xff00
	vmovl.u8	q11, d23
	vbic.i16	d17, #0xff00
	vmax.u16	d16, d24, d16
	vaddw.u16	q9, q9, d24
	vmax.u16	d17, d22, d17
	vaddw.u16	q10, q10, d22
	bne	.LBB6_3
@ %bb.4:
	vbic.i16	d17, #0xff00
	vbic.i16	d16, #0xff00
	ldrb	r0, [r3, #200]
	vmax.u16	d16, d16, d17
	ldrb	r7, [r3, #201]
	vadd.i32	q9, q10, q9
	ldrb	r8, [r3, #202]
	vpmax.u16	d16, d16, d16
	vadd.i32	d17, d18, d19
	vpmax.u16	d16, d16, d16
	vmov.32	lr, d17[1]
	vmov.32	r4, d17[0]
	vmov.u16	r3, d16[0]
	add	r4, r4, lr
	add	r4, r4, r0
	uxtb	r3, r3
	add	r4, r4, r7
	add	lr, r4, r8
	vldr	s0, .LCPI6_7
	cmp	r0, r3
	movhi	r3, r0
	cmp	r7, r3
	movhi	r3, r7
	cmp	r8, r3
	movhi	r3, r8
	str	r3, [sp]                        @ 4-byte Spill
	mov	r3, #0
	ldr	r4, .LCPI6_4
	ldr	r0, .LCPI6_5
.LPC6_3:
	add	r4, pc, r4
.LPC6_4:
	add	r0, pc, r0
	b	.LBB6_6
	.p2align	2
@ %bb.5:
.LCPI6_7:
	.long	0x00000000                      @ float 0
	.p2align	2
.LBB6_6:                                @ =>This Inner Loop Header: Depth=1
	add	r7, r0, r3
	vldr	s2, [r7]
	add	r7, r4, r3
	vldr	s4, [r7]
	add	r3, r3, #4
	cmp	r3, #812
	vmla.f32	s0, s4, s2
	bne	.LBB6_6
@ %bb.7:
	ldr	r4, .LCPI6_6
	mov	r7, #0
	vmov.i32	q8, #0x0
	vmov.i32	q9, #0x0
.LPC6_5:
	add	r4, pc, r4
.LBB6_8:                                @ =>This Inner Loop Header: Depth=1
	add	r0, r4, r7
	vld1.32	{d20, d21}, [r0]!
	add	r3, r6, r7
	vld1.32	{d22, d23}, [r3]!
	vld1.32	{d24, d25}, [r0]
	add	r7, r7, #32
	vceq.i32	q10, q11, q10
	cmp	r7, #800
	vld1.32	{d22, d23}, [r3]
	vceq.i32	q11, q11, q12
	vsub.i32	q8, q8, q10
	vsub.i32	q9, q9, q11
	bne	.LBB6_8
@ %bb.9:
	vadd.i32	q8, q9, q8
	movw	r9, #52429
	ldr	r0, [r4, #800]
	movt	r9, #52428
	vadd.i32	d16, d16, d17
	ldr	r10, [r4, #804]
	ldr	r8, [r4, #808]
	mov	r4, #10
	ldr	r5, [r6, #800]
	strb	r4, [sp, #31]
	vmov.32	r4, d16[1]
	cmp	r5, r0
	vmov.32	r3, d16[0]
	ldr	r7, [r6, #804]
	add	r3, r3, r4
	ldr	r6, [r6, #808]
	addeq	r3, r3, #1
	cmp	r7, r10
	addeq	r3, r3, #1
	cmp	r6, r8
	movw	r8, #52428
	addeq	r3, r3, #1
	str	r3, [sp, #4]                    @ 4-byte Spill
	movt	r8, #52428
	add	r3, sp, #8
	mov	r7, #0
.LBB6_10:                               @ =>This Inner Loop Header: Depth=1
	lsr	r0, r1, #1
	mov	r5, r8
	orr	r0, r0, r2, lsl #31
	adds	r6, r0, r2, lsr #1
	adc	r6, r6, #0
	umull	r10, r8, r6, r9
	bic	r4, r8, #3
	add	r4, r4, r8, lsr #2
	mov	r8, r5
	mov	r5, #0
	sub	r4, r6, r4
	subs	r0, r0, r4
	umull	r4, r6, r0, r9
	rsc	r5, r5, r2, lsr #1
	mla	r0, r0, r8, r6
	add	r6, r4, r4, lsl #2
	sub	r6, r1, r6, lsl #1
	rsbs	r1, r1, #9
	mla	r0, r5, r9, r0
	rscs	r1, r2, #0
	orr	r5, r6, #48
	sub	r6, r3, r7
	add	r7, r7, #1
	mov	r1, r4
	mov	r2, r0
	strb	r5, [r6, #22]
	blo	.LBB6_10
@ %bb.11:
	sub	r0, r3, r7
	add	r2, r7, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	asr	r2, r12, #31
	strb	r0, [sp, #31]
	mov	r1, #0
	mov	r0, #0
.LBB6_12:                               @ =>This Inner Loop Header: Depth=1
	lsr	r4, r12, #1
	orr	r4, r4, r2, lsl #31
	adds	r5, r4, r2, lsr #1
	adc	r5, r5, #0
	umull	r6, r7, r5, r9
	bic	r6, r7, #3
	add	r6, r6, r7, lsr #2
	sub	r5, r5, r6
	subs	r4, r4, r5
	umull	r5, r6, r4, r9
	rsc	r7, r1, r2, lsr #1
	mla	r4, r4, r8, r6
	add	r6, r5, r5, lsl #2
	sub	r6, r12, r6, lsl #1
	mla	r4, r7, r9, r4
	sub	r7, r3, r0
	orr	r6, r6, #48
	strb	r6, [r7, #22]
	rsbs	r7, r12, #9
	rscs	r2, r2, #0
	add	r0, r0, #1
	mov	r12, r5
	mov	r2, r4
	blo	.LBB6_12
@ %bb.13:
	sub	r1, r3, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	asr	r2, r11, #31
	strb	r0, [sp, #31]
	mov	r1, #0
	mov	r0, #0
.LBB6_14:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r11, #1
	orr	r7, r7, r2, lsl #31
	adds	r6, r7, r2, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r9
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r9
	rsc	r4, r1, r2, lsr #1
	mla	r7, r7, r8, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r11, r5, lsl #1
	mla	r7, r4, r9, r7
	sub	r4, r3, r0
	orr	r5, r5, #48
	strb	r5, [r4, #22]
	rsbs	r5, r11, #9
	rscs	r2, r2, #0
	add	r0, r0, #1
	mov	r11, r6
	mov	r2, r7
	blo	.LBB6_14
@ %bb.15:
	sub	r1, r3, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	ldr	r12, [sp]                       @ 4-byte Reload
	mov	r1, #0
	strb	r0, [sp, #31]
	mov	r0, #0
	mov	r2, #0
.LBB6_16:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, lr, #1
	orr	r7, r7, r2, lsl #31
	adds	r6, r7, r2, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r9
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r9
	rsc	r4, r1, r2, lsr #1
	mla	r7, r7, r8, r5
	add	r5, r6, r6, lsl #2
	sub	r5, lr, r5, lsl #1
	mla	r7, r4, r9, r7
	sub	r4, r3, r0
	orr	r5, r5, #48
	strb	r5, [r4, #22]
	rsbs	r5, lr, #9
	rscs	r2, r2, #0
	add	r0, r0, #1
	mov	lr, r6
	mov	r2, r7
	blo	.LBB6_16
@ %bb.17:
	sub	r1, r3, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	strb	r0, [sp, #31]
	mov	r1, #0
	mov	r0, #0
	mov	r2, #0
.LBB6_18:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r12, #1
	orr	r7, r7, r2, lsl #31
	adds	r6, r7, r2, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r9
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r9
	rsc	r4, r1, r2, lsr #1
	mla	r7, r7, r8, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r12, r5, lsl #1
	mla	r7, r4, r9, r7
	sub	r4, r3, r0
	orr	r5, r5, #48
	strb	r5, [r4, #22]
	rsbs	r5, r12, #9
	rscs	r2, r2, #0
	add	r0, r0, #1
	mov	r12, r6
	mov	r2, r7
	blo	.LBB6_18
@ %bb.19:
	sub	r1, r3, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	vmov	r2, s0
	mov	r6, #10
	mov	r12, #0
	mov	r0, #0
	mov	r4, #0
	strb	r6, [sp, #31]
.LBB6_20:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r2, #1
	orr	r7, r7, r4, lsl #31
	adds	r6, r7, r4, lsr #1
	adc	r6, r6, #0
	umull	r5, r1, r6, r9
	bic	r5, r1, #3
	add	r1, r5, r1, lsr #2
	sub	r1, r6, r1
	subs	r1, r7, r1
	umull	r7, r6, r1, r9
	rsc	r5, r12, r4, lsr #1
	mla	r1, r1, r8, r6
	add	r6, r7, r7, lsl #2
	sub	r6, r2, r6, lsl #1
	rsbs	r2, r2, #9
	mla	r1, r5, r9, r1
	rscs	r2, r4, #0
	sub	r5, r3, r0
	orr	r6, r6, #48
	add	r0, r0, #1
	mov	r2, r7
	mov	r4, r1
	strb	r6, [r5, #22]
	blo	.LBB6_20
@ %bb.21:
	sub	r1, r3, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #10
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	mov	r12, #0
	strb	r0, [sp, #31]
	mov	r0, #0
	mov	r2, #0
.LBB6_22:                               @ =>This Inner Loop Header: Depth=1
	lsr	r7, r1, #1
	orr	r7, r7, r2, lsl #31
	adds	r6, r7, r2, lsr #1
	adc	r6, r6, #0
	umull	r5, r4, r6, r9
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r6, r6, r5
	subs	r7, r7, r6
	umull	r6, r5, r7, r9
	rsc	r4, r12, r2, lsr #1
	mla	r7, r7, r8, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r1, r5, lsl #1
	mla	r7, r4, r9, r7
	sub	r4, r3, r0
	orr	r5, r5, #48
	strb	r5, [r4, #22]
	rsbs	r5, r1, #9
	rscs	r2, r2, #0
	add	r0, r0, #1
	mov	r1, r6
	mov	r2, r7
	blo	.LBB6_22
@ %bb.23:
	sub	r1, r3, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	add	sp, sp, #32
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
	ldr	r0, .LCPI7_0
	mov	r1, #0
.LPC7_0:
	add	r0, pc, r0
.LBB7_1:                                @ =>This Inner Loop Header: Depth=1
	add	r2, r0, r1, lsl #2
	ldr	r12, [r0, -r1, lsl #2]
	ldr	r3, [r2, #808]
	str	r3, [r0, -r1, lsl #2]
	sub	r1, r1, #1
	cmn	r1, #101
	str	r12, [r2, #808]
	bne	.LBB7_1
@ %bb.2:
	.save	{r11, lr}
	push	{r11, lr}
	ldr	r12, .LCPI7_1
	mov	r1, #0
.LPC7_1:
	add	r12, pc, r12
.LBB7_3:                                @ =>This Inner Loop Header: Depth=1
	add	r3, r12, r1
	ldrb	lr, [r12, -r1]
	ldrb	r2, [r3, #202]
	strb	r2, [r12, -r1]
	sub	r1, r1, #1
	cmn	r1, #101
	strb	lr, [r3, #202]
	bne	.LBB7_3
@ %bb.4:
	ldr	r1, .LCPI7_2
	mov	r3, #0
	ldr	r12, .LCPI7_3
	ldr	lr, .LCPI7_4
.LPC7_2:
	add	r1, pc, r1
.LPC7_3:
	add	r12, pc, r12
.LPC7_4:
	add	lr, pc, lr
.LBB7_5:                                @ =>This Inner Loop Header: Depth=1
	vld2.32	{d16, d17, d18, d19}, [r0]!
	add	r2, r12, r3
	vadd.i32	q8, q9, q8
	vst1.32	{d16, d17}, [r2]
	add	r2, lr, r3
	vld2.16	{d16, d17}, [r2]
	add	r3, r3, #16
	cmp	r3, #400
	vsub.i16	d16, d16, d17
	vst1.16	{d16}, [r1]!
	bne	.LBB7_5
@ %bb.6:
	movw	r0, #402
	mov	r3, #400
	ldrh	r0, [lr, r0]
	ldr	r1, .LCPI7_5
	ldrh	r3, [lr, r3]
.LPC7_5:
	add	r1, pc, r1
	ldr	r2, [r1, #800]
	ldr	r1, [r1, #804]
	sub	r0, r3, r0
	add	r1, r1, r2
	str	r1, [r12, #400]
	ldr	r1, .LCPI7_6
.LPC7_6:
	add	r1, pc, r1
	strh	r0, [r1, #200]
	pop	{r11, pc}
	.p2align	2
@ %bb.7:
.LCPI7_0:
	.long	a-(.LPC7_0+8)
.LCPI7_1:
	.long	u-(.LPC7_1+8)
.LCPI7_2:
	.long	t-(.LPC7_2+8)
.LCPI7_3:
	.long	c-(.LPC7_3+8)
.LCPI7_4:
	.long	s-(.LPC7_4+8)
.LCPI7_5:
	.long	a-(.LPC7_5+8)
.LCPI7_6:
	.long	t-(.LPC7_6+8)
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
	.comm	u,203,16
	.type	w,%object                       @ @w
	.local	w
	.comm	w,203,16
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

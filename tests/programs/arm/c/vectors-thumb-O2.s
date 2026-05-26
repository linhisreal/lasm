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
	.save	{r4, r5, r6, r7, lr}
	push	{r4, r5, r6, r7, lr}
	ldr	r4, .LCPI2_0
	movs	r1, #0
	ldr	r3, .LCPI2_1
	vmov.i32	q8, #0x3
.LPC2_0:
	add	r4, pc
.LPC2_1:
	add	r3, pc
.LBB2_1:                                @ =>This Inner Loop Header: Depth=1
	adds	r2, r4, r1
	vld1.32	{d18, d19}, [r2]!
	vshr.s32	q10, q9, #2
	vld1.32	{d22, d23}, [r2]
	adds	r2, r3, r1
	vld1.32	{d24, d25}, [r2]!
	vsub.i32	q9, q9, q10
	vshr.s32	q10, q11, #2
	vld1.32	{d26, d27}, [r2]
	vmla.i32	q9, q12, q8
	ldr	r2, .LCPI2_2
.LPC2_2:
	add	r2, pc
	vsub.i32	q10, q11, q10
	adds	r0, r2, r1
	vmla.i32	q10, q13, q8
	adds	r1, #32
	cmp.w	r1, #800
	vst1.32	{d18, d19}, [r0]!
	vst1.32	{d20, d21}, [r0]
	bne	.LBB2_1
@ %bb.2:
	ldrd	r0, lr, [r3, #800]
	add.w	r2, r2, #800
	ldr.w	r12, [r3, #808]
	ldrd	r3, r1, [r4, #800]
	add.w	r0, r0, r0, lsl #1
	ldr.w	r4, [r4, #808]
	sub.w	r3, r3, r3, asr #2
	sub.w	r1, r1, r1, asr #2
	add	r0, r3
	add.w	r3, lr, lr, lsl #1
	sub.w	r4, r4, r4, asr #2
	add	r1, r3
	add.w	r3, r12, r12, lsl #1
	add	r3, r4
	stm	r2!, {r0, r1, r3}
	movs	r2, #0
	ldr	r1, .LCPI2_3
	ldr	r0, .LCPI2_4
.LPC2_3:
	add	r1, pc
.LPC2_4:
	add	r0, pc
.LBB2_3:                                @ =>This Inner Loop Header: Depth=1
	adds	r4, r0, r2
	adds	r3, r1, r2
	vld1.16	{d16, d17}, [r3]!
	adds	r2, #32
	vld1.16	{d18, d19}, [r4]
	cmp.w	r2, #384
	vmov.i16	q10, #0x5
	vmla.i16	q10, q8, q9
	vld1.16	{d16, d17}, [r3]
	vst1.16	{d20, d21}, [r4]!
	vld1.16	{d18, d19}, [r4]
	vmov.i16	q10, #0x5
	vmla.i16	q10, q8, q9
	vst1.16	{d20, d21}, [r4]
	bne	.LBB2_3
@ %bb.4:
	ldrh.w	r12, [r0, #394]
	ldrh.w	r3, [r1, #394]
	ldrh.w	r4, [r0, #392]
	ldrh.w	r2, [r1, #392]
	mul	r12, r3, r12
	ldrh.w	r3, [r0, #388]
	mul	r7, r2, r4
	ldrh.w	r4, [r1, #388]
	ldrh.w	r2, [r0, #386]
	muls	r3, r4, r3
	ldrh.w	r4, [r1, #386]
	ldrh.w	lr, [r0, #390]
	ldrh.w	r5, [r1, #390]
	mul	r2, r4, r2
	ldrh.w	r4, [r0, #384]
	mul	r5, r5, lr
	adds	r2, #5
	strh.w	r2, [r0, #386]
	adds	r2, r3, #5
	strh.w	r2, [r0, #388]
	adds	r2, r5, #5
	strh.w	r2, [r0, #390]
	adds	r2, r7, #5
	strh.w	r2, [r0, #392]
	add.w	r2, r12, #5
	mov.w	r12, #3
	strh.w	r2, [r0, #394]
	ldrh.w	r2, [r0, #396]
	ldrh.w	r3, [r1, #396]
	ldrh.w	r6, [r1, #384]
	muls	r2, r3, r2
	ldrh.w	r3, [r1, #398]
	mul	r6, r4, r6
	adds	r2, #5
	strh.w	r2, [r0, #396]
	adds	r6, #5
	ldrh.w	r2, [r0, #398]
	strh.w	r6, [r0, #384]
	mul	r2, r3, r2
	ldrh.w	r3, [r1, #400]
	adds	r2, #5
	strh.w	r2, [r0, #398]
	ldrh.w	r2, [r0, #400]
	muls	r2, r3, r2
	ldrh.w	r3, [r1, #402]
	ldrh.w	r1, [r1, #404]
	adds	r2, #5
	strh.w	r2, [r0, #400]
	ldrh.w	r2, [r0, #402]
	muls	r2, r3, r2
	adds	r2, #5
	strh.w	r2, [r0, #402]
	ldrh.w	r2, [r0, #404]
	muls	r1, r2, r1
	adds	r1, #5
	strh.w	r1, [r0, #404]
	ldr	r2, .LCPI2_5
.LPC2_5:
	add	r2, pc
	mov	r3, r2
	vld1.8	{d16, d17}, [r3:128]!
	ldr	r0, .LCPI2_6
	vld1.64	{d20, d21}, [r3:128]
.LPC2_6:
	add	r0, pc
	mov	r1, r0
	vld1.8	{d18, d19}, [r1:128]!
	vadd.i8	q8, q9, q8
	vld1.8	{d18, d19}, [r1:128]!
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
	mov	r7, r2
	vld1.8	{d16, d17}, [r7:128]!
	vld1.8	{d18, d19}, [r1:128]!
	vadd.i8	q8, q9, q8
	vld1.8	{d18, d19}, [r1:128]!
	vld1.64	{d20, d21}, [r7:128]
	vadd.i8	q9, q9, q10
	vst1.64	{d16, d17}, [r2:128]
	movs	r2, #42
	vst1.8	{d18, d19}, [r7:128]!
	mov	r3, r7
	vld1.8	{d16, d17}, [r3:128]!
	vld1.8	{d18, d19}, [r1:128]!
	vadd.i8	q8, q9, q8
	vld1.8	{d18, d19}, [r1:128]!
	vld1.64	{d20, d21}, [r3:128]
	vadd.i8	q9, q9, q10
	vst1.8	{d18, d19}, [r3:128]!
	vst1.8	{d16, d17}, [r7:128], r2
	movs	r2, #9
	mov	r4, r3
	vld1.8	{d17}, [r1:64]!
	vld1.8	{d16}, [r4:64], r2
	vadd.i8	d16, d17, d16
	ldrb	r1, [r1]
	ldrb.w	r2, [r0, #201]
	ldrb	r6, [r4]
	vst1.8	{d16}, [r3:64]!
	ldrb	r5, [r3]
	ldrb.w	r0, [r0, #202]
	add	r1, r5
	ldrb	r5, [r7]
	strb	r1, [r3]
	adds	r1, r2, r6
	add	r0, r5
	strb	r1, [r4]
	movs	r1, #0
	strb	r0, [r7]
.LBB2_5:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, .LCPI2_7
.LPC2_7:
	add	r0, pc
	adds	r3, r0, r1
	mov	lr, r0
	vld1.64	{d16, d17}, [r3]
	adds	r1, #32
	vmov	r7, r6, d16
	cmp.w	r1, #1600
	vmov	r4, r2, d17
	umull	r7, r5, r7, r12
	add.w	r2, r2, r2, lsl #1
	umull	r4, r0, r4, r12
	vmov.32	d18[0], r7
	vmov.32	d19[0], r4
	add	r0, r2
	vmov.32	d19[1], r0
	add.w	r0, r6, r6, lsl #1
	add	r0, r5
	vmov.32	d18[1], r0
	vsra.s64	q9, q8, #5
	vst1.64	{d18, d19}, [r3]!
	vld1.64	{d16, d17}, [r3]
	vmov	r6, r5, d16
	vmov	r0, r2, d17
	umull	r6, r4, r6, r12
	umull	r0, r7, r0, r12
	vmov.32	d18[0], r6
	vmov.32	d19[0], r0
	add.w	r0, r2, r2, lsl #1
	add	r0, r7
	vmov.32	d19[1], r0
	add.w	r0, r5, r5, lsl #1
	add	r0, r4
	vmov.32	d18[1], r0
	vsra.s64	q9, q8, #5
	vst1.64	{d18, d19}, [r3]
	bne	.LBB2_5
@ %bb.6:
	add.w	r3, lr, #1600
	movs	r7, #3
	ldm	r3, {r0, r1, r2, r3}
	umull	r6, r5, r2, r7
	lsr.w	r2, r2, #5
	vmov.f32	s0, #1.500000e+00
	orr.w	r2, r2, r3, lsl #27
	ldr.w	r4, [lr, #1616]
	adds	r2, r2, r6
	add.w	r6, r1, r1, lsl #1
	str.w	r2, [lr, #1608]
	add.w	r2, r3, r3, lsl #1
	add	r2, r5
	adc.w	r2, r2, r3, asr #5
	umull	r3, r12, r4, r7
	str.w	r2, [lr, #1612]
	umull	r7, r5, r0, r7
	lsr.w	r0, r0, #5
	orr.w	r0, r0, r1, lsl #27
	adds	r0, r0, r7
	ldr.w	r7, [lr, #1620]
	add	r6, r5
	str.w	r0, [lr, #1600]
	adc.w	r0, r6, r1, asr #5
	lsr.w	r1, r4, #5
	orr.w	r1, r1, r7, lsl #27
	str.w	r0, [lr, #1604]
	add.w	r0, r7, r7, lsl #1
	adds	r1, r1, r3
	add	r0, r12
	str.w	r1, [lr, #1616]
	adc.w	r0, r0, r7, asr #5
	str.w	r0, [lr, #1620]
	movs	r0, #0
	ldr	r2, .LCPI2_8
.LPC2_8:
	add	r2, pc
.LBB2_7:                                @ =>This Inner Loop Header: Depth=1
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
	bne	.LBB2_7
@ %bb.8:
	movs	r0, #0
	vmov.f64	d16, #-2.500000e-01
	vmov.f64	d17, #5.000000e-01
.LBB2_9:                                @ =>This Inner Loop Header: Depth=1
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
	bne	.LBB2_9
@ %bb.10:
	pop	{r4, r5, r6, r7, pc}
	.p2align	2
@ %bb.11:
.LCPI2_0:
	.long	a-(.LPC2_0+4)
.LCPI2_1:
	.long	b-(.LPC2_1+4)
.LCPI2_2:
	.long	c-(.LPC2_2+4)
.LCPI2_3:
	.long	t-(.LPC2_3+4)
.LCPI2_4:
	.long	s-(.LPC2_4+4)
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
	.pad	#24
	sub	sp, #24
	movw	lr, #4016
	movw	r12, #899
	movt	lr, #5221
	movt	r12, #29597
	movs	r2, #0
	mov.w	r6, #256
	movw	r9, #435
	movw	r3, #811
	movs	r4, #0
	mov	r0, r12
	mov	r1, lr
.LBB3_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r5, .LCPI3_11
.LPC3_0:
	add	r5, pc
	ldrb	r5, [r5, r2]
	eor.w	r5, r5, r0
	umull	r0, r7, r5, r9
	mla	r5, r5, r6, r7
	mla	r1, r1, r9, r5
	adds	r5, r2, #1
	adc	r7, r4, #0
	subs	r2, r2, r3
	sbcs	r2, r4, #0
	mov	r2, r5
	mov	r4, r7
	blo	.LBB3_1
	b	.LBB3_3
	.p2align	2
@ %bb.2:
.LCPI3_11:
	.long	a-(.LPC3_0+4)
	.p2align	1
.LBB3_3:
	movw	r10, #52429
	movs	r2, #10
	movt	r10, #52428
	mov.w	r11, #-858993460
	movs	r7, #0
	strb.w	r2, [sp, #23]
.LBB3_4:                                @ =>This Inner Loop Header: Depth=1
	lsr.w	r4, r0, #1
	lsr.w	r6, r1, #1
	orr.w	r4, r4, r1, lsl #31
	adds.w	r2, r4, r1, lsr #1
	adc	r2, r2, #0
	umull	r5, r8, r2, r10
	bic	r5, r8, #3
	add.w	r5, r5, r8, lsr #2
	mov	r8, sp
	add.w	r3, r8, r7
	subs	r2, r2, r5
	subs	r7, #1
	subs	r2, r4, r2
	umull	r4, r5, r2, r10
	sbc	r6, r6, #0
	mla	r2, r2, r11, r5
	add.w	r5, r4, r4, lsl #2
	sub.w	r5, r0, r5, lsl #1
	rsbs.w	r0, r0, #9
	mov.w	r0, #0
	mla	r2, r6, r10, r2
	sbcs	r0, r1
	orr	r5, r5, #48
	mov	r0, r4
	strb	r5, [r3, #22]
	mov	r1, r2
	blo	.LBB3_4
@ %bb.5:
	add.w	r0, r8, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r5, #0
	movw	r2, #811
	movs	r7, #0
	mov	r0, r12
	mov	r1, lr
	mov.w	r6, #256
.LBB3_6:                                @ =>This Inner Loop Header: Depth=1
	ldr	r3, .LCPI3_12
.LPC3_1:
	add	r3, pc
	ldrb	r3, [r3, r5]
	eor.w	r3, r3, r0
	umull	r0, r4, r3, r9
	mla	r3, r3, r6, r4
	mla	r1, r1, r9, r3
	adds	r3, r5, #1
	adc	r4, r7, #0
	subs	r5, r5, r2
	sbcs	r5, r7, #0
	mov	r5, r3
	mov	r7, r4
	blo	.LBB3_6
	b	.LBB3_8
	.p2align	2
@ %bb.7:
.LCPI3_12:
	.long	b-(.LPC3_1+4)
	.p2align	1
.LBB3_8:
	movs	r2, #10
	mov.w	r11, #-858993460
	strb.w	r2, [sp, #23]
	movs	r2, #0
	mov	r8, sp
.LBB3_9:                                @ =>This Inner Loop Header: Depth=1
	lsr.w	r3, r0, #1
	add.w	r5, r8, r2
	orr.w	r3, r3, r1, lsl #31
	subs	r2, #1
	adds.w	r4, r3, r1, lsr #1
	adc	r4, r4, #0
	umull	r6, r7, r4, r10
	bic	r6, r7, #3
	add.w	r6, r6, r7, lsr #2
	lsr.w	r7, r1, #1
	subs	r4, r4, r6
	subs	r3, r3, r4
	umull	r4, r6, r3, r10
	sbc	r7, r7, #0
	mla	r3, r3, r11, r6
	add.w	r6, r4, r4, lsl #2
	sub.w	r6, r0, r6, lsl #1
	rsbs.w	r0, r0, #9
	mov.w	r0, #0
	mla	r3, r7, r10, r3
	sbcs	r0, r1
	orr	r6, r6, #48
	mov	r0, r4
	strb	r6, [r5, #22]
	mov	r1, r3
	blo	.LBB3_9
@ %bb.10:
	add.w	r0, r8, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r5, #0
	movw	r2, #811
	movs	r7, #0
	mov	r0, r12
	mov	r1, lr
	mov.w	r6, #256
.LBB3_11:                               @ =>This Inner Loop Header: Depth=1
	ldr	r3, .LCPI3_13
.LPC3_2:
	add	r3, pc
	ldrb	r3, [r3, r5]
	eor.w	r3, r3, r0
	umull	r0, r4, r3, r9
	mla	r3, r3, r6, r4
	mla	r1, r1, r9, r3
	adds	r3, r5, #1
	adc	r4, r7, #0
	subs	r5, r5, r2
	sbcs	r5, r7, #0
	mov	r5, r3
	mov	r7, r4
	blo	.LBB3_11
	b	.LBB3_13
	.p2align	2
@ %bb.12:
.LCPI3_13:
	.long	c-(.LPC3_2+4)
	.p2align	1
.LBB3_13:
	movs	r2, #10
	mov.w	r11, #-858993460
	strb.w	r2, [sp, #23]
	movs	r2, #0
	mov	r8, sp
.LBB3_14:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r3, r0, #1
	add.w	r5, r8, r2
	orr.w	r3, r3, r1, lsl #31
	subs	r2, #1
	adds.w	r4, r3, r1, lsr #1
	adc	r4, r4, #0
	umull	r6, r7, r4, r10
	bic	r6, r7, #3
	add.w	r6, r6, r7, lsr #2
	lsr.w	r7, r1, #1
	subs	r4, r4, r6
	subs	r3, r3, r4
	umull	r4, r6, r3, r10
	sbc	r7, r7, #0
	mla	r3, r3, r11, r6
	add.w	r6, r4, r4, lsl #2
	sub.w	r6, r0, r6, lsl #1
	rsbs.w	r0, r0, #9
	mov.w	r0, #0
	mla	r3, r7, r10, r3
	sbcs	r0, r1
	orr	r6, r6, #48
	mov	r0, r4
	strb	r6, [r5, #22]
	mov	r1, r3
	blo	.LBB3_14
@ %bb.15:
	add.w	r0, r8, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r5, #0
	movw	r2, #405
	movs	r7, #0
	mov	r0, r12
	mov	r1, lr
	mov.w	r6, #256
.LBB3_16:                               @ =>This Inner Loop Header: Depth=1
	ldr	r3, .LCPI3_14
.LPC3_3:
	add	r3, pc
	ldrb	r3, [r3, r5]
	eor.w	r3, r3, r0
	umull	r0, r4, r3, r9
	mla	r3, r3, r6, r4
	mla	r1, r1, r9, r3
	adds	r3, r5, #1
	adc	r4, r7, #0
	subs	r5, r5, r2
	sbcs	r5, r7, #0
	mov	r5, r3
	mov	r7, r4
	blo	.LBB3_16
	b	.LBB3_18
	.p2align	2
@ %bb.17:
.LCPI3_14:
	.long	s-(.LPC3_3+4)
	.p2align	1
.LBB3_18:
	movs	r2, #10
	mov.w	r11, #-858993460
	strb.w	r2, [sp, #23]
	movs	r2, #0
	mov	r8, sp
.LBB3_19:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r3, r0, #1
	add.w	r5, r8, r2
	orr.w	r3, r3, r1, lsl #31
	subs	r2, #1
	adds.w	r4, r3, r1, lsr #1
	adc	r4, r4, #0
	umull	r6, r7, r4, r10
	bic	r6, r7, #3
	add.w	r6, r6, r7, lsr #2
	lsr.w	r7, r1, #1
	subs	r4, r4, r6
	subs	r3, r3, r4
	umull	r4, r6, r3, r10
	sbc	r7, r7, #0
	mla	r3, r3, r11, r6
	add.w	r6, r4, r4, lsl #2
	sub.w	r6, r0, r6, lsl #1
	rsbs.w	r0, r0, #9
	mov.w	r0, #0
	mla	r3, r7, r10, r3
	sbcs	r0, r1
	orr	r6, r6, #48
	mov	r0, r4
	strb	r6, [r5, #22]
	mov	r1, r3
	blo	.LBB3_19
@ %bb.20:
	add.w	r0, r8, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r5, #0
	movw	r2, #405
	movs	r7, #0
	mov	r0, r12
	mov	r1, lr
	mov.w	r6, #256
.LBB3_21:                               @ =>This Inner Loop Header: Depth=1
	ldr	r3, .LCPI3_15
.LPC3_4:
	add	r3, pc
	ldrb	r3, [r3, r5]
	eor.w	r3, r3, r0
	umull	r0, r4, r3, r9
	mla	r3, r3, r6, r4
	mla	r1, r1, r9, r3
	adds	r3, r5, #1
	adc	r4, r7, #0
	subs	r5, r5, r2
	sbcs	r5, r7, #0
	mov	r5, r3
	mov	r7, r4
	blo	.LBB3_21
	b	.LBB3_23
	.p2align	2
@ %bb.22:
.LCPI3_15:
	.long	t-(.LPC3_4+4)
	.p2align	1
.LBB3_23:
	movs	r2, #10
	mov.w	r11, #-858993460
	strb.w	r2, [sp, #23]
	movs	r2, #0
	mov	r8, sp
.LBB3_24:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r3, r0, #1
	add.w	r5, r8, r2
	orr.w	r3, r3, r1, lsl #31
	subs	r2, #1
	adds.w	r4, r3, r1, lsr #1
	adc	r4, r4, #0
	umull	r6, r7, r4, r10
	bic	r6, r7, #3
	add.w	r6, r6, r7, lsr #2
	lsr.w	r7, r1, #1
	subs	r4, r4, r6
	subs	r3, r3, r4
	umull	r4, r6, r3, r10
	sbc	r7, r7, #0
	mla	r3, r3, r11, r6
	add.w	r6, r4, r4, lsl #2
	sub.w	r6, r0, r6, lsl #1
	rsbs.w	r0, r0, #9
	mov.w	r0, #0
	mla	r3, r7, r10, r3
	sbcs	r0, r1
	orr	r6, r6, #48
	mov	r0, r4
	strb	r6, [r5, #22]
	mov	r1, r3
	blo	.LBB3_24
@ %bb.25:
	add.w	r0, r8, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r2, #0
	movs	r5, #0
	mov	r0, r12
	mov	r1, lr
	mov.w	r6, #256
.LBB3_26:                               @ =>This Inner Loop Header: Depth=1
	ldr	r3, .LCPI3_16
.LPC3_5:
	add	r3, pc
	ldrb	r3, [r3, r2]
	eor.w	r3, r3, r0
	umull	r0, r4, r3, r9
	mla	r3, r3, r6, r4
	mla	r1, r1, r9, r3
	adds	r3, r2, #1
	adc	r4, r5, #0
	subs	r2, #202
	sbcs	r2, r5, #0
	mov	r2, r3
	mov	r5, r4
	blo	.LBB3_26
	b	.LBB3_28
	.p2align	2
@ %bb.27:
.LCPI3_16:
	.long	u-(.LPC3_5+4)
	.p2align	1
.LBB3_28:
	movs	r2, #10
	mov.w	r11, #-858993460
	strb.w	r2, [sp, #23]
	movs	r2, #0
	mov	r8, sp
.LBB3_29:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r3, r0, #1
	add.w	r5, r8, r2
	orr.w	r3, r3, r1, lsl #31
	subs	r2, #1
	adds.w	r4, r3, r1, lsr #1
	adc	r4, r4, #0
	umull	r6, r7, r4, r10
	bic	r6, r7, #3
	add.w	r6, r6, r7, lsr #2
	lsr.w	r7, r1, #1
	subs	r4, r4, r6
	subs	r3, r3, r4
	umull	r4, r6, r3, r10
	sbc	r7, r7, #0
	mla	r3, r3, r11, r6
	add.w	r6, r4, r4, lsl #2
	sub.w	r6, r0, r6, lsl #1
	rsbs.w	r0, r0, #9
	mov.w	r0, #0
	mla	r3, r7, r10, r3
	sbcs	r0, r1
	orr	r6, r6, #48
	mov	r0, r4
	strb	r6, [r5, #22]
	mov	r1, r3
	blo	.LBB3_29
@ %bb.30:
	add.w	r0, r8, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r2, #0
	movs	r5, #0
	mov	r0, r12
	mov	r1, lr
	mov.w	r6, #256
.LBB3_31:                               @ =>This Inner Loop Header: Depth=1
	ldr	r3, .LCPI3_6
.LPC3_6:
	add	r3, pc
	ldrb	r3, [r3, r2]
	eor.w	r3, r3, r0
	umull	r0, r4, r3, r9
	mla	r3, r3, r6, r4
	mla	r1, r1, r9, r3
	adds	r3, r2, #1
	adc	r4, r5, #0
	subs	r2, #202
	sbcs	r2, r5, #0
	mov	r2, r3
	mov	r5, r4
	blo	.LBB3_31
@ %bb.32:
	movs	r2, #10
	mov.w	r11, #-858993460
	strb.w	r2, [sp, #23]
	movs	r2, #0
	mov	r8, sp
.LBB3_33:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r3, r0, #1
	add.w	r5, r8, r2
	orr.w	r3, r3, r1, lsl #31
	subs	r2, #1
	adds.w	r4, r3, r1, lsr #1
	adc	r4, r4, #0
	umull	r6, r7, r4, r10
	bic	r6, r7, #3
	add.w	r6, r6, r7, lsr #2
	lsr.w	r7, r1, #1
	subs	r4, r4, r6
	subs	r3, r3, r4
	umull	r4, r6, r3, r10
	sbc	r7, r7, #0
	mla	r3, r3, r11, r6
	add.w	r6, r4, r4, lsl #2
	sub.w	r6, r0, r6, lsl #1
	rsbs.w	r0, r0, #9
	mov.w	r0, #0
	mla	r3, r7, r10, r3
	sbcs	r0, r1
	orr	r6, r6, #48
	mov	r0, r4
	strb	r6, [r5, #22]
	mov	r1, r3
	blo	.LBB3_33
@ %bb.34:
	add.w	r0, r8, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r5, #0
	movw	r2, #1623
	movs	r7, #0
	mov	r0, r12
	mov	r1, lr
	mov.w	r6, #256
.LBB3_35:                               @ =>This Inner Loop Header: Depth=1
	ldr	r3, .LCPI3_7
.LPC3_7:
	add	r3, pc
	ldrb	r3, [r3, r5]
	eor.w	r3, r3, r0
	umull	r0, r4, r3, r9
	mla	r3, r3, r6, r4
	mla	r1, r1, r9, r3
	adds	r3, r5, #1
	adc	r4, r7, #0
	subs	r5, r5, r2
	sbcs	r5, r7, #0
	mov	r5, r3
	mov	r7, r4
	blo	.LBB3_35
@ %bb.36:
	movs	r2, #10
	mov.w	r11, #-858993460
	strb.w	r2, [sp, #23]
	movs	r2, #0
	mov	r8, sp
.LBB3_37:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r3, r0, #1
	add.w	r5, r8, r2
	orr.w	r3, r3, r1, lsl #31
	subs	r2, #1
	adds.w	r4, r3, r1, lsr #1
	adc	r4, r4, #0
	umull	r6, r7, r4, r10
	bic	r6, r7, #3
	add.w	r6, r6, r7, lsr #2
	lsr.w	r7, r1, #1
	subs	r4, r4, r6
	subs	r3, r3, r4
	umull	r4, r6, r3, r10
	sbc	r7, r7, #0
	mla	r3, r3, r11, r6
	add.w	r6, r4, r4, lsl #2
	sub.w	r6, r0, r6, lsl #1
	rsbs.w	r0, r0, #9
	mov.w	r0, #0
	mla	r3, r7, r10, r3
	sbcs	r0, r1
	orr	r6, r6, #48
	mov	r0, r4
	strb	r6, [r5, #22]
	mov	r1, r3
	blo	.LBB3_37
@ %bb.38:
	add.w	r0, r8, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r5, #0
	movw	r2, #811
	movs	r7, #0
	mov	r0, r12
	mov	r1, lr
	mov.w	r6, #256
.LBB3_39:                               @ =>This Inner Loop Header: Depth=1
	ldr	r3, .LCPI3_8
.LPC3_8:
	add	r3, pc
	ldrb	r3, [r3, r5]
	eor.w	r3, r3, r0
	umull	r0, r4, r3, r9
	mla	r3, r3, r6, r4
	mla	r1, r1, r9, r3
	adds	r3, r5, #1
	adc	r4, r7, #0
	subs	r5, r5, r2
	sbcs	r5, r7, #0
	mov	r5, r3
	mov	r7, r4
	blo	.LBB3_39
@ %bb.40:
	movs	r2, #10
	mov.w	r11, #-858993460
	strb.w	r2, [sp, #23]
	movs	r2, #0
	mov	r8, sp
.LBB3_41:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r3, r0, #1
	add.w	r5, r8, r2
	orr.w	r3, r3, r1, lsl #31
	subs	r2, #1
	adds.w	r4, r3, r1, lsr #1
	adc	r4, r4, #0
	umull	r6, r7, r4, r10
	bic	r6, r7, #3
	add.w	r6, r6, r7, lsr #2
	lsr.w	r7, r1, #1
	subs	r4, r4, r6
	subs	r3, r3, r4
	umull	r4, r6, r3, r10
	sbc	r7, r7, #0
	mla	r3, r3, r11, r6
	add.w	r6, r4, r4, lsl #2
	sub.w	r6, r0, r6, lsl #1
	rsbs.w	r0, r0, #9
	mov.w	r0, #0
	mla	r3, r7, r10, r3
	sbcs	r0, r1
	orr	r6, r6, #48
	mov	r0, r4
	strb	r6, [r5, #22]
	mov	r1, r3
	blo	.LBB3_41
@ %bb.42:
	add.w	r0, r8, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r5, #0
	movw	r2, #811
	movs	r7, #0
	mov	r0, r12
	mov	r1, lr
	mov.w	r6, #256
.LBB3_43:                               @ =>This Inner Loop Header: Depth=1
	ldr	r3, .LCPI3_9
.LPC3_9:
	add	r3, pc
	ldrb	r3, [r3, r5]
	eor.w	r3, r3, r0
	umull	r0, r4, r3, r9
	mla	r3, r3, r6, r4
	mla	r1, r1, r9, r3
	adds	r3, r5, #1
	adc	r4, r7, #0
	subs	r5, r5, r2
	sbcs	r5, r7, #0
	mov	r5, r3
	mov	r7, r4
	blo	.LBB3_43
@ %bb.44:
	movs	r2, #10
	mov.w	r11, #-858993460
	strb.w	r2, [sp, #23]
	movs	r2, #0
	mov	r8, sp
.LBB3_45:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r3, r0, #1
	add.w	r5, r8, r2
	orr.w	r3, r3, r1, lsl #31
	subs	r2, #1
	adds.w	r4, r3, r1, lsr #1
	adc	r4, r4, #0
	umull	r6, r7, r4, r10
	bic	r6, r7, #3
	add.w	r6, r6, r7, lsr #2
	lsr.w	r7, r1, #1
	subs	r4, r4, r6
	subs	r3, r3, r4
	umull	r4, r6, r3, r10
	sbc	r7, r7, #0
	mla	r3, r3, r11, r6
	add.w	r6, r4, r4, lsl #2
	sub.w	r6, r0, r6, lsl #1
	rsbs.w	r0, r0, #9
	mov.w	r0, #0
	mla	r3, r7, r10, r3
	sbcs	r0, r1
	orr	r6, r6, #48
	mov	r0, r4
	strb	r6, [r5, #22]
	mov	r1, r3
	blo	.LBB3_45
@ %bb.46:
	add.w	r0, r8, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r1, #0
	movw	r0, #1623
	movs	r2, #0
	mov.w	r5, #256
.LBB3_47:                               @ =>This Inner Loop Header: Depth=1
	ldr	r3, .LCPI3_10
.LPC3_10:
	add	r3, pc
	ldrb	r3, [r3, r1]
	eor.w	r3, r3, r12
	umull	r12, r4, r3, r9
	mla	r3, r3, r5, r4
	mla	lr, lr, r9, r3
	adds	r3, r1, #1
	adc	r4, r2, #0
	subs	r1, r1, r0
	sbcs	r1, r2, #0
	mov	r1, r3
	mov	r2, r4
	blo	.LBB3_47
@ %bb.48:
	movs	r0, #10
	movs	r1, #0
	strb.w	r0, [sp, #23]
	mov.w	r2, #-858993460
	movs	r0, #0
.LBB3_49:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r3, r12, #1
	add.w	r7, r8, r0
	orr.w	r3, r3, lr, lsl #31
	subs	r0, #1
	adds.w	r4, r3, lr, lsr #1
	adc	r4, r4, #0
	umull	r5, r6, r4, r10
	bic	r5, r6, #3
	add.w	r5, r5, r6, lsr #2
	lsr.w	r6, lr, #1
	subs	r4, r4, r5
	subs	r3, r3, r4
	umull	r4, r5, r3, r10
	sbc	r6, r6, #0
	mla	r3, r3, r2, r5
	add.w	r5, r4, r4, lsl #2
	sub.w	r5, r12, r5, lsl #1
	mla	r3, r6, r10, r3
	orr	r5, r5, #48
	strb	r5, [r7, #22]
	rsbs.w	r7, r12, #9
	sbcs.w	r7, r1, lr
	mov	r12, r4
	mov	lr, r3
	blo	.LBB3_49
@ %bb.50:
	add.w	r1, r8, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	add	sp, #24
	pop.w	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.51:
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
	.p2align	4                               @ -- Begin function logic
	.type	logic,%function
	.code	16                              @ @logic
	.thumb_func
logic:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, lr}
	push	{r4, r5, r6, r7, lr}
	adr.w	r0, .LCPI4_0
	vmov.i32	q8, #0x55
	vld1.64	{d18, d19}, [r0:128]
	movs	r1, #0
	ldr	r0, .LCPI4_10
	ldr	r2, .LCPI4_11
.LPC4_0:
	add	r0, pc
.LPC4_1:
	add	r2, pc
	b	.LBB4_3
	.p2align	2
@ %bb.1:
.LCPI4_10:
	.long	a-(.LPC4_0+4)
	.p2align	2
@ %bb.2:
.LCPI4_11:
	.long	b-(.LPC4_1+4)
	.p2align	1
.LBB4_3:                                @ =>This Inner Loop Header: Depth=1
	adds	r3, r0, r1
	vld1.32	{d20, d21}, [r3]!
	adds	r6, r2, r1
	vld1.32	{d22, d23}, [r6]!
	vld1.32	{d24, d25}, [r3]
	vld1.32	{d26, d27}, [r6]
	vand	q10, q10, q9
	veor	q11, q11, q8
	ldr	r3, .LCPI4_12
	vand	q12, q12, q9
	veor	q13, q13, q8
.LPC4_2:
	add	r3, pc
	vorr	q10, q11, q10
	adds	r6, r3, r1
	vorr	q11, q13, q12
	adds	r1, #32
	cmp.w	r1, #800
	vst1.32	{d20, d21}, [r6]!
	vst1.32	{d22, d23}, [r6]
	bne	.LBB4_3
	b	.LBB4_5
	.p2align	2
@ %bb.4:
.LCPI4_12:
	.long	c-(.LPC4_2+4)
	.p2align	1
.LBB4_5:
	add.w	r12, r0, #800
	add.w	lr, r2, #800
	ldm.w	lr, {r4, r5, lr}
	movw	r7, #65295
	eor	r5, r5, #85
	add.w	r3, r3, #800
	ldm.w	r12, {r1, r6, r12}
	eor	r4, r4, #85
	ands	r1, r7
	orrs	r1, r4
	and.w	r4, r6, r7
	and.w	r7, r7, r12
	eor	r6, lr, #85
	orr.w	r4, r4, r5
	orr.w	r7, r7, r6
	stm	r3!, {r1, r4, r7}
	movs	r1, #0
.LBB4_6:                                @ =>This Inner Loop Header: Depth=1
	adds	r3, r2, r1
	adds	r7, r0, r1
	vld1.32	{d16, d17}, [r3]!
	adds	r1, #32
	vld1.32	{d18, d19}, [r7]
	cmp.w	r1, #800
	vmax.s32	q8, q9, q8
	vld1.32	{d18, d19}, [r3]
	vst1.32	{d16, d17}, [r7]!
	vld1.32	{d16, d17}, [r7]
	vmax.s32	q8, q8, q9
	vst1.32	{d16, d17}, [r7]
	bne	.LBB4_6
@ %bb.7:
	add.w	r7, r0, #800
	ldrd	r6, r5, [r2, #800]
	ldm	r7, {r1, r3, r7}
	ldr.w	r4, [r2, #808]
	cmp	r1, r6
	it	gt
	movgt	r6, r1
	cmp	r3, r5
	it	gt
	movgt	r5, r3
	cmp	r7, r4
	it	gt
	movgt	r4, r7
	strd	r6, r5, [r0, #800]
	str.w	r4, [r0, #808]
	movs	r0, #0
.LBB4_8:                                @ =>This Inner Loop Header: Depth=1
	adds	r1, r2, r0
	adds	r0, #32
	vld1.32	{d16, d17}, [r1]
	cmp.w	r0, #800
	vabs.s32	q8, q8
	vst1.32	{d16, d17}, [r1]!
	vld1.32	{d16, d17}, [r1]
	vabs.s32	q8, q8
	vst1.32	{d16, d17}, [r1]
	bne	.LBB4_8
@ %bb.9:
	ldr	r3, .LCPI4_4
	movs	r7, #9
.LPC4_3:
	add	r3, pc
	vld1.64	{d16, d17}, [r3:128]
	ldr	r6, .LCPI4_5
	ldrd	r5, r0, [r2, #800]
.LPC4_4:
	add	r6, pc
	mov	r1, r6
	vld1.8	{d20, d21}, [r1:128]!
	vcgt.u8	q11, q8, q10
	cmp	r5, #0
	vsub.i8	q9, q10, q8
	it	mi
	rsbmi	r5, r5, #0
	vsub.i8	q8, q8, q10
	cmp	r0, #0
	ldr.w	r4, [r2, #808]
	str.w	r5, [r2, #800]
	it	mi
	rsbmi	r0, r0, #0
	cmp	r4, #0
	vbif	q8, q9, q11
	str.w	r0, [r2, #804]
	it	mi
	rsbmi	r4, r4, #0
	vld1.8	{d18, d19}, [r1:128]!
	movs	r0, #42
	vst1.8	{d16, d17}, [r3:128]!
	vld1.64	{d16, d17}, [r3:128]
	vcgt.u8	q11, q8, q9
	vsub.i8	q10, q9, q8
	vsub.i8	q8, q8, q9
	str.w	r4, [r2, #808]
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
	vld1.8	{d17}, [r1:64]!
	vst1.8	{d18, d19}, [r3:128]!
	mov	r0, r3
	vld1.8	{d16}, [r0:64], r7
	vcgt.u8	d19, d16, d17
	vsub.i8	d18, d17, d16
	vsub.i8	d16, d16, d17
	vbif	d16, d18, d19
	ldrb	r1, [r1]
	ldrb.w	r7, [r6, #201]
	ldrb.w	r12, [r6, #202]
	vst1.8	{d16}, [r3:64]!
	ldrb	r4, [r3]
	vmov.i16	q8, #0x1
	ldrb	r5, [r0]
	subs	r6, r1, r4
	it	lo
	sublo	r6, r4, r1
	ldrb	r1, [r2]
	strb	r6, [r3]
	subs	r3, r7, r5
	it	lo
	sublo	r3, r5, r7
	strb	r3, [r0]
	subs.w	r0, r12, r1
	it	lo
	sublo.w	r0, r1, r12
	strb	r0, [r2]
	movs	r2, #0
	ldr	r0, .LCPI4_6
	ldr	r1, .LCPI4_7
.LPC4_5:
	add	r0, pc
.LPC4_6:
	add	r1, pc
.LBB4_10:                               @ =>This Inner Loop Header: Depth=1
	adds	r3, r0, r2
	adds	r7, r1, r2
	vld1.16	{d18, d19}, [r3]
	adds	r2, #32
	vld1.16	{d22, d23}, [r7]!
	cmp.w	r2, #384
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
	bne	.LBB4_10
@ %bb.11:
	ldrh.w	r2, [r0, #384]
	ldrh.w	r7, [r0, #386]
	ldrh.w	r3, [r1, #384]
	lsls	r4, r2, #1
	ldrh.w	r6, [r1, #386]
	cmp	r2, r3
	ldrh.w	r5, [r0, #388]
	ldrh.w	r12, [r1, #388]
	it	eq
	moveq	r4, #1
	cmp	r7, r6
	strh.w	r4, [r0, #384]
	lsl.w	r4, r7, #1
	ldrh.w	r2, [r0, #390]
	ldrh.w	r3, [r0, #392]
	it	eq
	moveq	r4, #1
	cmp	r5, r12
	ldrh.w	r6, [r0, #394]
	strh.w	r4, [r0, #386]
	lsl.w	r4, r5, #1
	lsl.w	r5, r2, #1
	ldrh.w	r7, [r1, #390]
	it	eq
	moveq	r4, #1
	strh.w	r4, [r0, #388]
	cmp	r2, r7
	lsl.w	r2, r3, #1
	ldrh.w	r12, [r1, #394]
	ldrh.w	r4, [r1, #392]
	it	eq
	moveq	r5, #1
	strh.w	r5, [r0, #390]
	cmp	r3, r4
	it	eq
	moveq	r2, #1
	strh.w	r2, [r0, #392]
	lsl.w	r2, r6, #1
	cmp	r6, r12
	it	eq
	moveq	r2, #1
	strh.w	r2, [r0, #394]
	ldrh.w	r2, [r0, #396]
	ldrh.w	r3, [r1, #396]
	lsl.w	r7, r2, #1
	cmp	r2, r3
	it	eq
	moveq	r7, #1
	ldrh.w	r2, [r0, #398]
	ldrh.w	r3, [r1, #398]
	strh.w	r7, [r0, #396]
	lsl.w	r7, r2, #1
	cmp	r2, r3
	it	eq
	moveq	r7, #1
	ldrh.w	r2, [r0, #400]
	ldrh.w	r3, [r1, #400]
	strh.w	r7, [r0, #398]
	lsl.w	r7, r2, #1
	cmp	r2, r3
	it	eq
	moveq	r7, #1
	ldrh.w	r2, [r0, #402]
	ldrh.w	r3, [r1, #402]
	strh.w	r7, [r0, #400]
	lsl.w	r7, r2, #1
	cmp	r2, r3
	it	eq
	moveq	r7, #1
	ldrh.w	r2, [r0, #404]
	ldrh.w	r1, [r1, #404]
	strh.w	r7, [r0, #402]
	lsl.w	r3, r2, #1
	cmp	r2, r1
	it	eq
	moveq	r3, #1
	strh.w	r3, [r0, #404]
	movs	r1, #0
	ldr	r0, .LCPI4_8
	ldr	r2, .LCPI4_9
.LPC4_7:
	add	r0, pc
.LPC4_8:
	add	r2, pc
.LBB4_12:                               @ =>This Inner Loop Header: Depth=1
	adds	r3, r0, r1
	adds	r7, r2, r1
	vld1.32	{d16, d17}, [r3]
	adds	r1, #32
	vld1.32	{d18, d19}, [r7]!
	cmp.w	r1, #800
	vcgt.f32	q10, q9, q8
	vbit	q8, q9, q10
	vld1.32	{d18, d19}, [r7]
	vst1.32	{d16, d17}, [r3]!
	vld1.32	{d16, d17}, [r3]
	vcgt.f32	q10, q9, q8
	vbit	q8, q9, q10
	vst1.32	{d16, d17}, [r3]
	bne	.LBB4_12
@ %bb.13:
	vldr	s0, [r2, #800]
	vldr	s6, [r0, #800]
	vcmp.f32	s6, s0
	vldr	s2, [r2, #804]
	vldr	s8, [r0, #804]
	vldr	s4, [r2, #808]
	vldr	s10, [r0, #808]
	vmrs	APSR_nzcv, fpscr
	it	mi
	vmovmi.f32	s6, s0
	vcmp.f32	s8, s2
	vmrs	APSR_nzcv, fpscr
	it	mi
	vmovmi.f32	s8, s2
	vcmp.f32	s10, s4
	vmrs	APSR_nzcv, fpscr
	it	mi
	vmovmi.f32	s10, s4
	vstr	s6, [r0, #800]
	vstr	s8, [r0, #804]
	vstr	s10, [r0, #808]
	pop	{r4, r5, r6, r7, pc}
	.p2align	4
@ %bb.14:
.LCPI4_0:
	.long	65295                           @ 0xff0f
	.long	65295                           @ 0xff0f
	.long	65295                           @ 0xff0f
	.long	65295                           @ 0xff0f
.LCPI4_4:
	.long	u-(.LPC4_3+4)
.LCPI4_5:
	.long	w-(.LPC4_4+4)
.LCPI4_6:
	.long	t-(.LPC4_5+4)
.LCPI4_7:
	.long	s-(.LPC4_6+4)
.LCPI4_8:
	.long	f-(.LPC4_7+4)
.LCPI4_9:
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
	.save	{r4, r5, r6, r7, r8, lr}
	push.w	{r4, r5, r6, r7, r8, lr}
	ldr	r0, .LCPI5_0
	movs	r2, #0
	ldr	r4, .LCPI5_1
	ldr	r1, .LCPI5_2
.LPC5_0:
	add	r0, pc
	mov	r3, r0
.LPC5_1:
	add	r4, pc
.LPC5_2:
	add	r1, pc
.LBB5_1:                                @ =>This Inner Loop Header: Depth=1
	adds	r6, r4, r2
	adds	r5, r1, r2
	vld1.16	{d16}, [r6]!
	adds	r2, #16
	vld1.16	{d17}, [r5]!
	cmp.w	r2, #400
	vmull.s16	q8, d17, d16
	vld1.16	{d18}, [r6]
	vld1.16	{d19}, [r5]
	vmull.s16	q9, d19, d18
	vst1.32	{d16, d17}, [r3]!
	vst1.32	{d18, d19}, [r3]!
	bne	.LBB5_1
@ %bb.2:
	ldrsh.w	r12, [r4, #400]
	ldrsh.w	r5, [r1, #400]
	ldrsh.w	r2, [r1, #402]
	ldrsh.w	r3, [r4, #402]
	mul	r5, r5, r12
	ldrsh.w	r6, [r4, #404]
	ldrsh.w	r1, [r1, #404]
	muls	r2, r3, r2
	mov.w	r3, #0
	mul	r1, r6, r1
	strd	r5, r2, [r0, #800]
	str.w	r1, [r0, #808]
	mov	r1, r4
	ldr	r0, .LCPI5_3
	ldr	r2, .LCPI5_4
.LPC5_3:
	add	r0, pc
.LPC5_4:
	add	r2, pc
.LBB5_3:                                @ =>This Inner Loop Header: Depth=1
	adds	r6, r0, r3
	adds	r5, r2, r3
	vld1.8	{d16}, [r6:64]!
	adds	r3, #16
	vld1.8	{d17}, [r5:64]!
	cmp	r3, #192
	vaddl.u8	q8, d17, d16
	vst1.16	{d16, d17}, [r1]!
	vldr	d18, [r6]
	vldr	d19, [r5]
	vaddl.u8	q9, d19, d18
	vst1.16	{d18, d19}, [r1]!
	bne	.LBB5_3
@ %bb.4:
	ldrb.w	r1, [r0, #192]
	ldrb.w	r5, [r2, #192]
	ldrb.w	r3, [r0, #193]
	add	r1, r5
	ldrb.w	r6, [r2, #193]
	ldrb.w	lr, [r0, #194]
	ldrb.w	r7, [r2, #194]
	strh.w	r1, [r4, #384]
	adds	r1, r6, r3
	add.w	r3, r7, lr
	strh.w	r1, [r4, #386]
	ldrb.w	r1, [r0, #196]
	ldrb.w	r7, [r2, #196]
	strh.w	r3, [r4, #388]
	add	r1, r7
	ldrb.w	r3, [r0, #197]
	ldrb.w	r5, [r2, #197]
	ldrb.w	r12, [r0, #195]
	ldrb.w	r8, [r2, #195]
	strh.w	r1, [r4, #392]
	adds	r1, r5, r3
	add.w	r6, r8, r12
	strh.w	r1, [r4, #394]
	ldrb.w	r3, [r0, #198]
	ldrb.w	r1, [r2, #198]
	ldrb.w	r8, [r0, #199]
	add	r1, r3
	ldrb.w	r5, [r2, #199]
	strh.w	r6, [r4, #390]
	ldrb.w	lr, [r0, #200]
	ldrb.w	r6, [r2, #200]
	ldrb.w	r7, [r2, #201]
	ldrb.w	r12, [r0, #201]
	strh.w	r1, [r4, #396]
	add.w	r1, r5, r8
	ldrb.w	r3, [r0, #202]
	ldrb.w	r2, [r2, #202]
	strh.w	r1, [r4, #398]
	add.w	r1, r6, lr
	movs	r6, #0
	strh.w	r1, [r4, #400]
	add.w	r1, r7, r12
	strh.w	r1, [r4, #402]
	adds	r1, r2, r3
	strh.w	r1, [r4, #404]
	ldr	r4, .LCPI5_5
	ldr	r2, .LCPI5_6
	ldr	r1, .LCPI5_7
.LPC5_5:
	add	r4, pc
	mov	r3, r4
.LPC5_6:
	add	r2, pc
.LPC5_7:
	add	r1, pc
.LBB5_5:                                @ =>This Inner Loop Header: Depth=1
	adds	r7, r2, r6
	adds	r5, r1, r6
	vld1.32	{d16}, [r7]!
	adds	r6, #16
	vld1.32	{d17}, [r5]!
	cmp.w	r6, #800
	vmull.s32	q8, d17, d16
	vst1.64	{d16, d17}, [r3]!
	vldr	d18, [r7]
	vldr	d19, [r5]
	vmull.s32	q9, d19, d18
	vst1.64	{d18, d19}, [r3]!
	bne	.LBB5_5
@ %bb.6:
	ldrd	r12, r8, [r2, #800]
	ldrd	r5, r3, [r1, #800]
	ldr.w	lr, [r2, #808]
	ldr.w	r6, [r1, #808]
	smull	r5, r7, r5, r12
	smull	r3, r12, r3, r8
	str.w	r5, [r4, #1600]
	str.w	r7, [r4, #1604]
	smull	r6, lr, r6, lr
	str.w	r3, [r4, #1608]
	movs	r3, #0
	str.w	r12, [r4, #1612]
	str.w	r6, [r4, #1616]
	str.w	lr, [r4, #1620]
	ldr	r5, .LCPI5_8
	ldr	r6, .LCPI5_9
.LPC5_8:
	add	r5, pc
	mov	r4, r5
.LPC5_9:
	add	r6, pc
.LBB5_7:                                @ =>This Inner Loop Header: Depth=1
	adds	r7, r6, r3
	adds	r3, #16
	vld1.32	{d0}, [r7]!
	cmp.w	r3, #800
	vldr	d1, [r7]
	vcvt.f64.f32	d19, s1
	vcvt.f64.f32	d17, s3
	vcvt.f64.f32	d18, s0
	vcvt.f64.f32	d16, s2
	vst1.64	{d18, d19}, [r4]!
	vst1.64	{d16, d17}, [r4]!
	bne	.LBB5_7
@ %bb.8:
	vldr	s0, [r6, #800]
	add.w	r3, r5, #1600
	vldr	s2, [r6, #804]
	vcvt.f64.f32	d16, s0
	vldr	s4, [r6, #808]
	movs	r6, #0
	vcvt.f64.f32	d17, s2
	vcvt.f64.f32	d18, s4
	vstr	d16, [r3]
	add.w	r3, r5, #1608
	vstr	d17, [r3]
	add.w	r3, r5, #1616
	vstr	d18, [r3]
	ldr	r3, .LCPI5_10
.LPC5_10:
	add	r3, pc
.LBB5_9:                                @ =>This Inner Loop Header: Depth=1
	adds	r7, r3, r6
	vld1.32	{d16, d17}, [r7]!
	vcvt.s32.f32	q8, q8
	vld1.32	{d18, d19}, [r7]
	adds	r7, r2, r6
	vcvt.s32.f32	q9, q9
	adds	r6, #32
	cmp.w	r6, #800
	vst1.32	{d16, d17}, [r7]!
	vst1.32	{d18, d19}, [r7]
	bne	.LBB5_9
@ %bb.10:
	vldr	s0, [r3, #800]
	vldr	s2, [r3, #804]
	vldr	s4, [r3, #808]
	vcvt.s32.f32	s0, s0
	vcvt.s32.f32	s2, s2
	vcvt.s32.f32	s4, s4
	vstr	s0, [r2, #800]
	vstr	s2, [r2, #804]
	vstr	s4, [r2, #808]
	movs	r2, #0
.LBB5_11:                               @ =>This Inner Loop Header: Depth=1
	adds	r7, r1, r2
	vld1.32	{d16, d17}, [r7]!
	vcvt.f32.s32	q8, q8
	vld1.32	{d18, d19}, [r7]
	adds	r7, r3, r2
	vcvt.f32.s32	q9, q9
	adds	r2, #32
	cmp.w	r2, #800
	vst1.32	{d16, d17}, [r7]!
	vst1.32	{d18, d19}, [r7]
	bne	.LBB5_11
@ %bb.12:
	vldr	s0, [r1, #800]
	movs	r2, #0
	vldr	s2, [r1, #804]
	vldr	s4, [r1, #808]
	vcvt.f32.s32	s0, s0
	vcvt.f32.s32	s2, s2
	vcvt.f32.s32	s4, s4
	vstr	s0, [r3, #800]
	vstr	s2, [r3, #804]
	vstr	s4, [r3, #808]
	ldr	r1, .LCPI5_11
.LPC5_11:
	add	r1, pc
	mov	r3, r1
.LBB5_13:                               @ =>This Inner Loop Header: Depth=1
	vld1.32	{d16, d17}, [r3]!
	adds	r7, r0, r2
	vld1.32	{d18, d19}, [r3]!
	adds	r2, #8
	vshrn.i32	d16, q8, #4
	cmp	r2, #200
	vshrn.i32	d17, q9, #4
	vuzp.8	d16, d18
	vuzp.8	d17, d18
	vst1.32	{d16[0]}, [r7:32]
	add.w	r7, r7, #4
	vst1.32	{d17[0]}, [r7:32]
	bne	.LBB5_13
@ %bb.14:
	ldrd	r2, r3, [r1, #800]
	ldr.w	r1, [r1, #808]
	lsrs	r2, r2, #4
	strb.w	r2, [r0, #200]
	lsr.w	r2, r3, #4
	lsr.w	r1, r1, #4
	strb.w	r2, [r0, #201]
	strb.w	r1, [r0, #202]
	pop.w	{r4, r5, r6, r7, r8, pc}
	.p2align	2
@ %bb.15:
.LCPI5_0:
	.long	c-(.LPC5_0+4)
.LCPI5_1:
	.long	s-(.LPC5_1+4)
.LCPI5_2:
	.long	t-(.LPC5_2+4)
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
.LCPI5_11:
	.long	c-(.LPC5_11+4)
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
	.pad	#36
	sub	sp, #36
	movs	r0, #1
	vmvn.i32	d16, #0x80000000
	movt	r0, #32768
	ldr	r1, .LCPI6_7
	vdup.32	d17, r0
	movs	r0, #0
	ldr	r2, .LCPI6_8
.LPC6_0:
	add	r1, pc
	vmov.i32	q9, #0x0
	vmov.i32	q10, #0x0
.LPC6_1:
	add	r2, pc
	vorr	d22, d16, d16
	vorr	d23, d17, d17
	b	.LBB6_3
	.p2align	2
@ %bb.1:
.LCPI6_7:
	.long	b-(.LPC6_0+4)
	.p2align	2
@ %bb.2:
.LCPI6_8:
	.long	a-(.LPC6_1+4)
	.p2align	1
.LBB6_3:                                @ =>This Inner Loop Header: Depth=1
	adds	r3, r1, r0
	adds	r7, r2, r0
	vld1.32	{d25}, [r7]!
	adds	r0, #16
	vld1.32	{d24}, [r3]!
	cmp.w	r0, #800
	vmin.s32	d16, d24, d16
	vmax.s32	d17, d25, d17
	vaddw.s32	q9, q9, d25
	vldr	d27, [r7]
	vldr	d26, [r3]
	vmin.s32	d22, d26, d22
	vmax.s32	d23, d27, d23
	vaddw.s32	q10, q10, d27
	bne	.LBB6_3
@ %bb.4:
	vadd.i64	q9, q10, q9
	add.w	lr, r1, #800
	vmin.s32	d16, d16, d22
	vadd.i64	d20, d18, d19
	vmax.s32	d17, d17, d23
	ldrd	r6, r7, [r2, #800]
	vmov.32	r1, d20[0]
	vpmin.s32	d21, d16, d16
	vmov.32	r0, d20[1]
	adds	r1, r1, r6
	vpmax.s32	d17, d17, d17
	adc.w	r0, r0, r6, asr #31
	adds	r1, r1, r7
	ldr.w	r3, [r2, #808]
	ldm.w	lr, {r4, r8, lr}
	adc.w	r5, r0, r7, asr #31
	vmov.32	r0, d21[0]
	adds.w	r12, r1, r3
	adc.w	r1, r5, r3, asr #31
	vmov.i32	q9, #0x0
	cmp	r4, r0
	it	lt
	movlt	r0, r4
	cmp	r8, r0
	it	lt
	movlt	r0, r8
	cmp	lr, r0
	it	lt
	movlt	r0, lr
	vmov.32	lr, d17[0]
	str	r0, [sp]                        @ 4-byte Spill
	cmp	r6, lr
	it	gt
	movgt	lr, r6
	vmov.f64	d16, #5.000000e-01
	cmp	r7, lr
	it	gt
	movgt	lr, r7
	cmp	r3, lr
	it	gt
	movgt	lr, r3
	ldr	r6, .LCPI6_9
	vmov.i32	d16, #0x0
	movs	r3, #0
	vmov.i32	d17, #0x0
.LPC6_2:
	add	r6, pc
	vmov.i32	q10, #0x0
	b	.LBB6_7
	.p2align	2
@ %bb.5:
.LCPI6_9:
	.long	u-(.LPC6_2+4)
	.p2align	2
@ %bb.6:
.LCPI6_10:
	.long	0x00000000                      @ float 0
	.p2align	1
.LBB6_7:                                @ =>This Inner Loop Header: Depth=1
	adds	r7, r6, r3
	vmov.f64	d22, #5.000000e-01
	adds	r3, #8
	cmp	r3, #200
	vld1.32	{d22[0]}, [r7:32]
	add.w	r7, r7, #4
	vld1.32	{d23[0]}, [r7:32]
	vmovl.u8	q12, d22
	vbic.i16	d16, #0xff00
	vmovl.u8	q11, d23
	vbic.i16	d17, #0xff00
	vmax.u16	d16, d24, d16
	vaddw.u16	q9, q9, d24
	vmax.u16	d17, d22, d17
	vaddw.u16	q10, q10, d22
	bne	.LBB6_7
@ %bb.8:
	vbic.i16	d17, #0xff00
	vbic.i16	d16, #0xff00
	vadd.i32	q9, q10, q9
	vmax.u16	d16, d16, d17
	vadd.i32	d17, d18, d19
	ldrb.w	r3, [r6, #200]
	vpmax.u16	d16, d16, d16
	ldrb.w	r9, [r6, #201]
	vmov.32	r4, d17[1]
	ldrb.w	r0, [r6, #202]
	vpmax.u16	d16, d16, d16
	vmov.32	r6, d17[0]
	add	r6, r4
	vmov.u16	r7, d16[0]
	add	r6, r3
	add	r6, r9
	uxtb	r4, r7
	add.w	r11, r6, r0
	vldr	s0, .LCPI6_10
	cmp	r3, r4
	it	hi
	movhi	r4, r3
	cmp	r9, r4
	it	hi
	movhi	r4, r9
	cmp	r0, r4
	it	hi
	movhi	r4, r0
	str	r4, [sp, #4]                    @ 4-byte Spill
	movs	r3, #0
	ldr	r5, .LCPI6_11
	ldr	r6, .LCPI6_12
.LPC6_3:
	add	r5, pc
.LPC6_4:
	add	r6, pc
	b	.LBB6_11
	.p2align	2
@ %bb.9:
.LCPI6_11:
	.long	f-(.LPC6_3+4)
	.p2align	2
@ %bb.10:
.LCPI6_12:
	.long	g-(.LPC6_4+4)
	.p2align	1
.LBB6_11:                               @ =>This Inner Loop Header: Depth=1
	adds	r7, r6, r3
	vldr	s2, [r7]
	adds	r7, r5, r3
	vldr	s4, [r7]
	adds	r3, #4
	cmp.w	r3, #812
	vmla.f32	s0, s4, s2
	bne	.LBB6_11
@ %bb.12:
	ldr	r7, .LCPI6_13
	movs	r3, #0
	vmov.i32	q8, #0x0
	vmov.i32	q9, #0x0
.LPC6_5:
	add	r7, pc
	b	.LBB6_14
	.p2align	2
@ %bb.13:
.LCPI6_13:
	.long	c-(.LPC6_5+4)
	.p2align	1
.LBB6_14:                               @ =>This Inner Loop Header: Depth=1
	adds	r5, r7, r3
	vld1.32	{d20, d21}, [r5]!
	adds	r6, r2, r3
	vld1.32	{d22, d23}, [r6]!
	vld1.32	{d24, d25}, [r5]
	adds	r3, #32
	vceq.i32	q10, q11, q10
	cmp.w	r3, #800
	vld1.32	{d22, d23}, [r6]
	vceq.i32	q11, q11, q12
	vsub.i32	q8, q8, q10
	vsub.i32	q9, q9, q11
	bne	.LBB6_14
@ %bb.15:
	vadd.i32	q8, q9, q8
	add.w	r8, r7, #800
	ldrd	r5, r6, [r2, #800]
	movs	r7, #10
	vadd.i32	d16, d16, d17
	add.w	r10, sp, #12
	ldm.w	r8, {r0, r3, r8}
	strb.w	r7, [sp, #35]
	vmov.32	r7, d16[1]
	cmp	r5, r0
	vmov.32	r4, d16[0]
	ldr.w	r2, [r2, #808]
	add	r4, r7
	it	eq
	addeq	r4, #1
	cmp	r6, r3
	it	eq
	addeq	r4, #1
	cmp	r2, r8
	movw	r8, #52429
	mov.w	r3, #0
	movt	r8, #52428
	mov.w	r7, #0
	it	eq
	addeq	r4, #1
	str	r4, [sp, #8]                    @ 4-byte Spill
.LBB6_16:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r5, r12, #1
	mov.w	r0, #-858993460
	orr.w	r5, r5, r1, lsl #31
	adds.w	r6, r5, r1, lsr #1
	adc	r6, r6, #0
	umull	r9, r2, r6, r8
	bic	r4, r2, #3
	add.w	r2, r4, r2, lsr #2
	subs	r2, r6, r2
	lsr.w	r6, r1, #1
	subs	r2, r5, r2
	umull	r4, r5, r2, r8
	sbc	r6, r6, #0
	mla	r2, r2, r0, r5
	add.w	r5, r4, r4, lsl #2
	sub.w	r5, r12, r5, lsl #1
	add.w	r0, r10, r7
	subs	r7, #1
	mla	r2, r6, r8, r2
	orr	r5, r5, #48
	strb	r5, [r0, #22]
	rsbs.w	r0, r12, #9
	sbcs.w	r0, r3, r1
	mov	r12, r4
	mov	r1, r2
	blo	.LBB6_16
@ %bb.17:
	add.w	r0, r10, r7
	rsb.w	r2, r7, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	ldr	r3, [sp]                        @ 4-byte Reload
	asr.w	r1, lr, #31
	mov.w	r12, #0
	mov.w	r9, #-858993460
	movs	r2, #0
	strb.w	r0, [sp, #35]
.LBB6_18:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r6, lr, #1
	add.w	r7, r10, r2
	orr.w	r6, r6, r1, lsl #31
	subs	r2, #1
	adds.w	r5, r6, r1, lsr #1
	adc	r5, r5, #0
	umull	r4, r0, r5, r8
	bic	r4, r0, #3
	add.w	r0, r4, r0, lsr #2
	subs	r0, r5, r0
	subs	r0, r6, r0
	lsr.w	r6, r1, #1
	umull	r4, r5, r0, r8
	sbc	r6, r6, #0
	mla	r0, r0, r9, r5
	add.w	r5, r4, r4, lsl #2
	sub.w	r5, lr, r5, lsl #1
	mla	r0, r6, r8, r0
	orr	r5, r5, #48
	strb	r5, [r7, #22]
	rsbs.w	r7, lr, #9
	sbcs.w	r1, r12, r1
	mov	lr, r4
	mov	r1, r0
	blo	.LBB6_18
@ %bb.19:
	add.w	r0, r10, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	asr.w	r1, r3, #31
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r2, #0
	strb.w	r0, [sp, #35]
.LBB6_20:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r4, r10, r2
	orr.w	r7, r7, r1, lsl #31
	subs	r2, #1
	adds.w	r6, r7, r1, lsr #1
	adc	r6, r6, #0
	umull	r5, r0, r6, r8
	bic	r5, r0, #3
	add.w	r0, r5, r0, lsr #2
	lsr.w	r5, r1, #1
	subs	r0, r6, r0
	subs	r0, r7, r0
	umull	r7, r6, r0, r8
	sbc	r5, r5, #0
	mla	r0, r0, lr, r6
	add.w	r6, r7, r7, lsl #2
	sub.w	r6, r3, r6, lsl #1
	mla	r0, r5, r8, r0
	orr	r6, r6, #48
	strb	r6, [r4, #22]
	rsbs.w	r4, r3, #9
	sbcs.w	r1, r12, r1
	mov	r3, r7
	mov	r1, r0
	blo	.LBB6_20
@ %bb.21:
	add.w	r0, r10, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r2, #0
	movs	r4, #0
	strb.w	r0, [sp, #35]
.LBB6_22:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r11, #1
	add.w	r1, r10, r2
	orr.w	r7, r7, r4, lsl #31
	subs	r2, #1
	adds.w	r6, r7, r4, lsr #1
	adc	r6, r6, #0
	umull	r5, r0, r6, r8
	bic	r5, r0, #3
	add.w	r0, r5, r0, lsr #2
	lsr.w	r5, r4, #1
	subs	r0, r6, r0
	subs	r0, r7, r0
	umull	r7, r6, r0, r8
	sbc	r5, r5, #0
	mla	r0, r0, lr, r6
	add.w	r6, r7, r7, lsl #2
	sub.w	r6, r11, r6, lsl #1
	mla	r0, r5, r8, r0
	orr	r6, r6, #48
	strb	r6, [r1, #22]
	rsbs.w	r1, r11, #9
	sbcs.w	r1, r12, r4
	mov	r11, r7
	mov	r4, r0
	blo	.LBB6_22
@ %bb.23:
	add.w	r0, r10, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	ldr	r3, [sp, #4]                    @ 4-byte Reload
	mov.w	r12, #0
	strb.w	r0, [sp, #35]
	mov.w	lr, #-858993460
	movs	r0, #0
	movs	r4, #0
.LBB6_24:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r3, #1
	add.w	r2, r10, r0
	orr.w	r7, r7, r4, lsl #31
	subs	r0, #1
	adds.w	r6, r7, r4, lsr #1
	adc	r6, r6, #0
	umull	r5, r1, r6, r8
	bic	r5, r1, #3
	add.w	r1, r5, r1, lsr #2
	lsr.w	r5, r4, #1
	subs	r1, r6, r1
	subs	r1, r7, r1
	umull	r7, r6, r1, r8
	sbc	r5, r5, #0
	mla	r1, r1, lr, r6
	add.w	r6, r7, r7, lsl #2
	sub.w	r6, r3, r6, lsl #1
	mla	r1, r5, r8, r1
	orr	r6, r6, #48
	strb	r6, [r2, #22]
	rsbs.w	r2, r3, #9
	sbcs.w	r2, r12, r4
	mov	r3, r7
	mov	r4, r1
	blo	.LBB6_24
@ %bb.25:
	add.w	r1, r10, r0
	vmov	r4, s0
	rsb.w	r2, r0, #1
	movs	r6, #10
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r0, #0
	movs	r5, #0
	strb.w	r6, [sp, #35]
.LBB6_26:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r4, #1
	add.w	r3, r10, r0
	orr.w	r7, r7, r5, lsl #31
	subs	r0, #1
	adds.w	r6, r7, r5, lsr #1
	adc	r6, r6, #0
	umull	r1, r2, r6, r8
	bic	r1, r2, #3
	add.w	r1, r1, r2, lsr #2
	subs	r1, r6, r1
	subs	r1, r7, r1
	lsr.w	r7, r5, #1
	umull	r2, r6, r1, r8
	sbc	r7, r7, #0
	mla	r1, r1, lr, r6
	add.w	r6, r2, r2, lsl #2
	sub.w	r6, r4, r6, lsl #1
	mla	r1, r7, r8, r1
	orr	r6, r6, #48
	strb	r6, [r3, #22]
	rsbs.w	r3, r4, #9
	sbcs.w	r3, r12, r5
	mov	r4, r2
	mov	r5, r1
	blo	.LBB6_26
@ %bb.27:
	add.w	r1, r10, r0
	rsb.w	r2, r0, #1
	adds	r1, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #10
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	mov	r9, r10
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r2, #0
	movs	r4, #0
	strb.w	r0, [sp, #35]
.LBB6_28:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r3, r1, #1
	add.w	r0, r9, r2
	orr.w	r3, r3, r4, lsl #31
	subs	r2, #1
	adds.w	r7, r3, r4, lsr #1
	adc	r7, r7, #0
	umull	r6, r5, r7, r8
	bic	r6, r5, #3
	add.w	r6, r6, r5, lsr #2
	lsr.w	r5, r4, #1
	subs	r7, r7, r6
	subs	r3, r3, r7
	umull	r7, r6, r3, r8
	sbc	r5, r5, #0
	mla	r3, r3, lr, r6
	add.w	r6, r7, r7, lsl #2
	sub.w	r6, r1, r6, lsl #1
	mla	r3, r5, r8, r3
	orr	r6, r6, #48
	strb	r6, [r0, #22]
	rsbs.w	r0, r1, #9
	sbcs.w	r0, r12, r4
	mov	r1, r7
	mov	r4, r3
	blo	.LBB6_28
@ %bb.29:
	add.w	r0, r9, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	add	sp, #36
	pop.w	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
@ %bb.30:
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
	.save	{r4, r5, r6, r7, lr}
	push	{r4, r5, r6, r7, lr}
	ldr	r2, .LCPI7_0
	movs	r0, #0
	movs	r1, #202
.LPC7_0:
	add	r2, pc
.LBB7_1:                                @ =>This Inner Loop Header: Depth=1
	ldr.w	r3, [r2, r1, lsl #2]
	ldr.w	r6, [r2, r0, lsl #2]
	str.w	r3, [r2, r0, lsl #2]
	adds	r0, #1
	str.w	r6, [r2, r1, lsl #2]
	subs	r1, #1
	cmp	r0, #101
	bne	.LBB7_1
@ %bb.2:
	ldr	r2, .LCPI7_1
	movs	r0, #0
	movs	r1, #202
.LPC7_1:
	add	r2, pc
.LBB7_3:                                @ =>This Inner Loop Header: Depth=1
	ldrb	r3, [r2, r1]
	ldrb	r6, [r2, r0]
	strb	r3, [r2, r0]
	adds	r0, #1
	cmp	r0, #101
	strb	r6, [r2, r1]
	sub.w	r1, r1, #1
	bne	.LBB7_3
@ %bb.4:
	ldr	r4, .LCPI7_2
	movs	r1, #0
	ldr	r7, .LCPI7_3
	ldr	r5, .LCPI7_4
.LPC7_2:
	add	r4, pc
.LPC7_3:
	add	r7, pc
	mov	r2, r4
	mov	r3, r7
.LPC7_4:
	add	r5, pc
.LBB7_5:                                @ =>This Inner Loop Header: Depth=1
	vld2.32	{d16, d17, d18, d19}, [r2]!
	adds	r6, r5, r1
	vadd.i32	q8, q9, q8
	vst1.32	{d16, d17}, [r6]
	ldr	r6, .LCPI7_5
.LPC7_5:
	add	r6, pc
	adds	r0, r6, r1
	vld2.16	{d16, d17}, [r0]
	adds	r1, #16
	cmp.w	r1, #400
	vsub.i16	d16, d16, d17
	vst1.16	{d16}, [r3]!
	bne	.LBB7_5
@ %bb.6:
	ldrd	r0, r1, [r4, #800]
	ldrh.w	r2, [r6, #402]
	add	r0, r1
	ldrh.w	r3, [r6, #400]
	str.w	r0, [r5, #400]
	subs	r0, r3, r2
	strh.w	r0, [r7, #200]
	pop	{r4, r5, r6, r7, pc}
	.p2align	2
@ %bb.7:
.LCPI7_0:
	.long	a-(.LPC7_0+4)
.LCPI7_1:
	.long	u-(.LPC7_1+4)
.LCPI7_2:
	.long	a-(.LPC7_2+4)
.LCPI7_3:
	.long	t-(.LPC7_3+4)
.LCPI7_4:
	.long	c-(.LPC7_4+4)
.LCPI7_5:
	.long	s-(.LPC7_5+4)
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

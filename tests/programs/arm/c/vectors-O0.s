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
	.setfp	r11, sp
	mov	r11, sp
	movw	r0, #7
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
	movw	r0, #0
	pop	{r11, pc}
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function fill
	.type	fill,%function
	.code	32                              @ @fill
fill:
	.fnstart
@ %bb.0:
	.pad	#12
	sub	sp, sp, #12
	str	r0, [sp, #8]
	ldr	r0, [sp, #8]
	str	r0, [sp, #4]
	movw	r0, #0
	str	r0, [sp]
.LBB1_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp]
	cmp	r0, #203
	bge	.LBB1_4
@ %bb.2:                                @   in Loop: Header=BB1_1 Depth=1
	ldr	r0, .LCPI1_0
.LPC1_0:
	add	r0, pc, r0
	ldr	r0, [sp, #4]
	movw	r2, #12345
	movw	r1, #20077
	movt	r1, #16838
	mla	r0, r0, r1, r2
	str	r0, [sp, #4]
	ldr	r1, [sp, #4]
	movw	r0, #0
	movt	r0, #65472
	add	r0, r0, r1, lsr #8
	ldr	r2, [sp]
	ldr	r1, .LCPI1_1
.LPC1_1:
	add	r1, pc, r1
	str	r0, [r1, r2, lsl #2]
	ldr	r2, [sp, #4]
	movw	r0, #19923
	movt	r0, #4194
	umull	r1, r0, r2, r0
	lsr	r0, r0, #6
	mov	r1, #1000
	mls	r0, r0, r1, r2
	sub	r0, r0, #500
	ldr	r2, [sp]
	ldr	r1, .LCPI1_2
.LPC1_2:
	add	r1, pc, r1
	str	r0, [r1, r2, lsl #2]
	ldr	r0, [sp, #4]
	lsr	r0, r0, #3
	ldr	r2, [sp]
	ldr	r1, .LCPI1_3
.LPC1_3:
	add	r1, pc, r1
	add	r1, r1, r2, lsl #1
	strh	r0, [r1]
	ldr	r0, [sp, #4]
	lsr	r0, r0, #11
	ldr	r2, [sp]
	ldr	r1, .LCPI1_4
.LPC1_4:
	add	r1, pc, r1
	add	r1, r1, r2, lsl #1
	strh	r0, [r1]
	ldr	r0, [sp, #4]
	lsr	r0, r0, #5
	ldr	r2, [sp]
	ldr	r1, .LCPI1_5
.LPC1_5:
	add	r1, pc, r1
	strb	r0, [r1, r2]
	ldr	r0, [sp, #4]
	lsr	r0, r0, #17
	ldr	r2, [sp]
	ldr	r1, .LCPI1_6
.LPC1_6:
	add	r1, pc, r1
	strb	r0, [r1, r2]
	ldr	r0, [sp, #4]
	movw	r1, #7919
	umull	r2, r0, r0, r1
	sub	r0, r0, #256
	ldr	r3, [sp]
	ldr	r1, .LCPI1_7
.LPC1_7:
	add	r1, pc, r1
	str	r2, [r1, r3, lsl #3]!
	str	r0, [r1, #4]
	ldr	r2, [sp, #4]
	movw	r0, #21387
	movt	r0, #1539
	umull	r1, r0, r2, r0
	sub	r1, r2, r0
	add	r0, r0, r1, lsr #1
	lsr	r0, r0, #10
	movw	r1, #2001
	mls	r0, r0, r1, r2
	sub	r0, r0, #1000
	vmov	s0, r0
	vcvt.f32.s32	s0, s0
	vmov.f32	s2, #8.000000e+00
	vdiv.f32	s0, s0, s2
	ldr	r1, [sp]
	ldr	r0, .LCPI1_8
.LPC1_8:
	add	r0, pc, r0
	add	r0, r0, r1, lsl #2
	vstr	s0, [r0]
	ldr	r2, [sp, #4]
	movw	r0, #12737
	movt	r0, #20833
	umull	r1, r0, r2, r0
	sub	r1, r2, r0
	add	r0, r0, r1, lsr #1
	lsr	r0, r0, #9
	movw	r1, #777
	mls	r0, r0, r1, r2
	vmov	s0, r0
	vcvt.f32.s32	s0, s0
	vmov.f32	s2, #2.500000e-01
	vmul.f32	s0, s0, s2
	ldr	r1, [sp]
	ldr	r0, .LCPI1_9
.LPC1_9:
	add	r0, pc, r0
	add	r0, r0, r1, lsl #2
	vstr	s0, [r0]
	ldr	r0, [sp, #4]
	movw	r1, #61441
	movt	r1, #255
	umull	r2, r1, r0, r1
	lsr	r1, r1, #4
	add	r1, r1, r1, lsl #12
	sub	r0, r0, r1
	vmov	s0, r0
	vcvt.f64.s32	d16, s0
	vmov.f64	d17, #1.600000e+01
	vdiv.f64	d16, d16, d17
	ldr	r1, [sp]
	ldr	r0, .LCPI1_10
.LPC1_10:
	add	r0, pc, r0
	add	r0, r0, r1, lsl #3
	vstr	d16, [r0]
@ %bb.3:                                @   in Loop: Header=BB1_1 Depth=1
	ldr	r0, [sp]
	add	r0, r0, #1
	str	r0, [sp]
	b	.LBB1_1
.LBB1_4:
	add	sp, sp, #12
	bx	lr
	.p2align	2
@ %bb.5:
.LCPI1_0:
	.long	d-(.LPC1_0+8)
.LCPI1_1:
	.long	a-(.LPC1_1+8)
.LCPI1_2:
	.long	b-(.LPC1_2+8)
.LCPI1_3:
	.long	s-(.LPC1_3+8)
.LCPI1_4:
	.long	t-(.LPC1_4+8)
.LCPI1_5:
	.long	u-(.LPC1_5+8)
.LCPI1_6:
	.long	w-(.LPC1_6+8)
.LCPI1_7:
	.long	l-(.LPC1_7+8)
.LCPI1_8:
	.long	f-(.LPC1_8+8)
.LCPI1_9:
	.long	g-(.LPC1_9+8)
.LCPI1_10:
	.long	d-(.LPC1_10+8)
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
	.save	{r11, lr}
	push	{r11, lr}
	.setfp	r11, sp
	mov	r11, sp
	.pad	#24
	sub	sp, sp, #24
	movw	r0, #0
	str	r0, [r11, #-4]
.LBB2_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r11, #-4]
	cmp	r0, #203
	bge	.LBB2_4
@ %bb.2:                                @   in Loop: Header=BB2_1 Depth=1
	ldr	r0, .LCPI2_6
.LPC2_6:
	add	r0, pc, r0
	ldr	r2, [r11, #-4]
	ldr	r0, .LCPI2_7
.LPC2_7:
	add	r0, pc, r0
	ldr	r1, [r0, r2, lsl #2]
	ldr	r0, .LCPI2_8
.LPC2_8:
	add	r0, pc, r0
	ldr	r0, [r0, r2, lsl #2]
	add	r0, r0, r0, lsl #1
	add	r0, r1, r0
	sub	r0, r0, r1, asr #2
	ldr	r1, .LCPI2_9
.LPC2_9:
	add	r1, pc, r1
	add	r1, r1, r2, lsl #2
	str	r0, [r1]
@ %bb.3:                                @   in Loop: Header=BB2_1 Depth=1
	ldr	r0, [r11, #-4]
	add	r0, r0, #1
	str	r0, [r11, #-4]
	b	.LBB2_1
.LBB2_4:
	movw	r0, #0
	str	r0, [r11, #-8]
.LBB2_5:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r11, #-8]
	cmp	r0, #203
	bge	.LBB2_8
@ %bb.6:                                @   in Loop: Header=BB2_5 Depth=1
	ldr	r0, .LCPI2_5
.LPC2_5:
	add	r0, pc, r0
	ldr	r3, [r11, #-8]
	lsl	r0, r3, #1
	ldr	r1, .LCPI2_10
.LPC2_10:
	add	r1, pc, r1
	ldrsh	r0, [r1, r0]!
	ldr	r2, .LCPI2_11
.LPC2_11:
	add	r2, pc, r2
	add	r2, r2, r3, lsl #1
	ldrsh	r2, [r2]
	mov	r3, #5
	smlabb	r0, r0, r2, r3
	strh	r0, [r1]
@ %bb.7:                                @   in Loop: Header=BB2_5 Depth=1
	ldr	r0, [r11, #-8]
	add	r0, r0, #1
	str	r0, [r11, #-8]
	b	.LBB2_5
.LBB2_8:
	movw	r0, #0
	str	r0, [sp, #12]
.LBB2_9:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #12]
	cmp	r0, #203
	bge	.LBB2_12
@ %bb.10:                               @   in Loop: Header=BB2_9 Depth=1
	ldr	r1, [sp, #12]
	ldr	r0, .LCPI2_4
.LPC2_4:
	add	r0, pc, r0
	add	r0, r0, r1
	ldrb	r0, [r0]
	ldr	r2, [sp, #12]
	ldr	r1, .LCPI2_3
.LPC2_3:
	add	r1, pc, r1
	add	r1, r1, r2
	ldrb	r1, [r1]
	add	r0, r0, r1
	ldr	r2, [sp, #12]
	ldr	r1, .LCPI2_2
.LPC2_2:
	add	r1, pc, r1
	add	r1, r1, r2
	strb	r0, [r1]
@ %bb.11:                               @   in Loop: Header=BB2_9 Depth=1
	ldr	r0, [sp, #12]
	add	r0, r0, #1
	str	r0, [sp, #12]
	b	.LBB2_9
.LBB2_12:
	movw	r0, #0
	str	r0, [sp, #8]
.LBB2_13:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #8]
	cmp	r0, #203
	bge	.LBB2_16
@ %bb.14:                               @   in Loop: Header=BB2_13 Depth=1
	ldr	r0, [sp, #8]
	ldr	r1, .LCPI2_12
.LPC2_12:
	add	r1, pc, r1
	ldr	r12, [r1, r0, lsl #3]!
	ldr	r3, [r1, #4]
	mov	r0, #3
	umull	r2, r0, r12, r0
	add	lr, r3, r3, lsl #1
	add	r0, r0, lr
	lsr	r12, r12, #5
	orr	r12, r12, r3, lsl #27
	adds	r2, r2, r12
	adc	r0, r0, r3, asr #5
	str	r2, [r1]
	str	r0, [r1, #4]
@ %bb.15:                               @   in Loop: Header=BB2_13 Depth=1
	ldr	r0, [sp, #8]
	add	r0, r0, #1
	str	r0, [sp, #8]
	b	.LBB2_13
.LBB2_16:
	movw	r0, #0
	str	r0, [sp, #4]
.LBB2_17:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #4]
	cmp	r0, #203
	bge	.LBB2_20
@ %bb.18:                               @   in Loop: Header=BB2_17 Depth=1
	ldr	r0, .LCPI2_1
.LPC2_1:
	add	r0, pc, r0
	ldr	r2, [sp, #4]
	ldr	r0, .LCPI2_13
.LPC2_13:
	add	r0, pc, r0
	add	r0, r0, r2, lsl #2
	vldr	s2, [r0]
	ldr	r1, .LCPI2_14
.LPC2_14:
	add	r1, pc, r1
	add	r1, r1, r2, lsl #2
	vldr	s4, [r1]
	vmov.f32	s0, #1.500000e+00
	vmla.f32	s0, s2, s4
	vstr	s0, [r0]
@ %bb.19:                               @   in Loop: Header=BB2_17 Depth=1
	ldr	r0, [sp, #4]
	add	r0, r0, #1
	str	r0, [sp, #4]
	b	.LBB2_17
.LBB2_20:
	movw	r0, #0
	str	r0, [sp]
.LBB2_21:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp]
	cmp	r0, #203
	bge	.LBB2_24
@ %bb.22:                               @   in Loop: Header=BB2_21 Depth=1
	ldr	r0, .LCPI2_0
.LPC2_0:
	add	r0, pc, r0
	ldr	r1, [sp]
	ldr	r0, .LCPI2_15
.LPC2_15:
	add	r0, pc, r0
	add	r0, r0, r1, lsl #3
	vldr	d17, [r0]
	vmov.f64	d16, #-4.000000e+00
	vdiv.f64	d16, d17, d16
	vmov.f64	d18, #5.000000e-01
	vmla.f64	d16, d17, d18
	vstr	d16, [r0]
@ %bb.23:                               @   in Loop: Header=BB2_21 Depth=1
	ldr	r0, [sp]
	add	r0, r0, #1
	str	r0, [sp]
	b	.LBB2_21
.LBB2_24:
	mov	sp, r11
	pop	{r11, pc}
	.p2align	2
@ %bb.25:
.LCPI2_0:
	.long	d-(.LPC2_0+8)
.LCPI2_1:
	.long	f-(.LPC2_1+8)
.LCPI2_2:
	.long	u-(.LPC2_2+8)
.LCPI2_3:
	.long	w-(.LPC2_3+8)
.LCPI2_4:
	.long	u-(.LPC2_4+8)
.LCPI2_5:
	.long	s-(.LPC2_5+8)
.LCPI2_6:
	.long	c-(.LPC2_6+8)
.LCPI2_7:
	.long	a-(.LPC2_7+8)
.LCPI2_8:
	.long	b-(.LPC2_8+8)
.LCPI2_9:
	.long	c-(.LPC2_9+8)
.LCPI2_10:
	.long	s-(.LPC2_10+8)
.LCPI2_11:
	.long	t-(.LPC2_11+8)
.LCPI2_12:
	.long	l-(.LPC2_12+8)
.LCPI2_13:
	.long	f-(.LPC2_13+8)
.LCPI2_14:
	.long	g-(.LPC2_14+8)
.LCPI2_15:
	.long	d-(.LPC2_15+8)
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
	.save	{r11, lr}
	push	{r11, lr}
	.setfp	r11, sp
	mov	r11, sp
	ldr	r0, .LCPI3_0
.LPC3_0:
	add	r0, pc, r0
	mov	r2, #812
	mov	r3, #0
	bl	hash
	bl	print_num
	ldr	r0, .LCPI3_1
.LPC3_1:
	add	r0, pc, r0
	mov	r2, #812
	mov	r3, #0
	bl	hash
	bl	print_num
	ldr	r0, .LCPI3_2
.LPC3_2:
	add	r0, pc, r0
	mov	r2, #812
	mov	r3, #0
	bl	hash
	bl	print_num
	ldr	r0, .LCPI3_3
.LPC3_3:
	add	r0, pc, r0
	movw	r2, #406
	mov	r3, #0
	bl	hash
	bl	print_num
	ldr	r0, .LCPI3_4
.LPC3_4:
	add	r0, pc, r0
	movw	r2, #406
	mov	r3, #0
	bl	hash
	bl	print_num
	ldr	r0, .LCPI3_5
.LPC3_5:
	add	r0, pc, r0
	mov	r2, #203
	mov	r3, #0
	bl	hash
	bl	print_num
	ldr	r0, .LCPI3_6
.LPC3_6:
	add	r0, pc, r0
	mov	r2, #203
	mov	r3, #0
	bl	hash
	bl	print_num
	ldr	r0, .LCPI3_7
.LPC3_7:
	add	r0, pc, r0
	movw	r2, #1624
	mov	r3, #0
	bl	hash
	bl	print_num
	ldr	r0, .LCPI3_8
.LPC3_8:
	add	r0, pc, r0
	mov	r2, #812
	mov	r3, #0
	bl	hash
	bl	print_num
	ldr	r0, .LCPI3_9
.LPC3_9:
	add	r0, pc, r0
	mov	r2, #812
	mov	r3, #0
	bl	hash
	bl	print_num
	ldr	r0, .LCPI3_10
.LPC3_10:
	add	r0, pc, r0
	movw	r2, #1624
	mov	r3, #0
	bl	hash
	bl	print_num
	pop	{r11, pc}
	.p2align	2
@ %bb.1:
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
	.pad	#44
	sub	sp, sp, #44
	movw	r0, #0
	str	r0, [sp, #40]
.LBB4_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #40]
	cmp	r0, #203
	bge	.LBB4_4
@ %bb.2:                                @   in Loop: Header=BB4_1 Depth=1
	ldr	r0, .LCPI4_22
.LPC4_22:
	add	r0, pc, r0
	ldr	r2, [sp, #40]
	ldr	r0, .LCPI4_23
.LPC4_23:
	add	r0, pc, r0
	ldr	r0, [r0, r2, lsl #2]
	movw	r1, #65295
	and	r0, r0, r1
	ldr	r1, .LCPI4_24
.LPC4_24:
	add	r1, pc, r1
	ldr	r1, [r1, r2, lsl #2]
	eor	r1, r1, #85
	orr	r0, r0, r1
	ldr	r1, .LCPI4_25
.LPC4_25:
	add	r1, pc, r1
	add	r1, r1, r2, lsl #2
	str	r0, [r1]
@ %bb.3:                                @   in Loop: Header=BB4_1 Depth=1
	ldr	r0, [sp, #40]
	add	r0, r0, #1
	str	r0, [sp, #40]
	b	.LBB4_1
.LBB4_4:
	movw	r0, #0
	str	r0, [sp, #36]
.LBB4_5:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #36]
	cmp	r0, #203
	bge	.LBB4_11
@ %bb.6:                                @   in Loop: Header=BB4_5 Depth=1
	ldr	r0, .LCPI4_18
.LPC4_18:
	add	r0, pc, r0
	ldr	r2, [sp, #36]
	ldr	r0, .LCPI4_26
.LPC4_26:
	add	r0, pc, r0
	ldr	r0, [r0, r2, lsl #2]
	ldr	r1, .LCPI4_27
.LPC4_27:
	add	r1, pc, r1
	add	r1, r1, r2, lsl #2
	ldr	r1, [r1]
	cmp	r0, r1
	ble	.LBB4_8
@ %bb.7:                                @   in Loop: Header=BB4_5 Depth=1
	ldr	r0, .LCPI4_20
.LPC4_20:
	add	r0, pc, r0
	ldr	r1, [sp, #36]
	ldr	r0, .LCPI4_28
.LPC4_28:
	add	r0, pc, r0
	add	r0, r0, r1, lsl #2
	ldr	r0, [r0]
	str	r0, [sp, #16]                   @ 4-byte Spill
	b	.LBB4_9
.LBB4_8:                                @   in Loop: Header=BB4_5 Depth=1
	ldr	r0, .LCPI4_19
.LPC4_19:
	add	r0, pc, r0
	ldr	r1, [sp, #36]
	ldr	r0, .LCPI4_29
.LPC4_29:
	add	r0, pc, r0
	add	r0, r0, r1, lsl #2
	ldr	r0, [r0]
	str	r0, [sp, #16]                   @ 4-byte Spill
.LBB4_9:                                @   in Loop: Header=BB4_5 Depth=1
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	ldr	r1, .LCPI4_21
.LPC4_21:
	add	r1, pc, r1
	ldr	r2, [sp, #36]
	ldr	r1, .LCPI4_30
.LPC4_30:
	add	r1, pc, r1
	add	r1, r1, r2, lsl #2
	str	r0, [r1]
@ %bb.10:                               @   in Loop: Header=BB4_5 Depth=1
	ldr	r0, [sp, #36]
	add	r0, r0, #1
	str	r0, [sp, #36]
	b	.LBB4_5
.LBB4_11:
	movw	r0, #0
	str	r0, [sp, #32]
.LBB4_12:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #32]
	cmp	r0, #203
	bge	.LBB4_18
@ %bb.13:                               @   in Loop: Header=BB4_12 Depth=1
	ldr	r0, .LCPI4_14
.LPC4_14:
	add	r0, pc, r0
	ldr	r1, [sp, #32]
	ldr	r0, .LCPI4_31
.LPC4_31:
	add	r0, pc, r0
	add	r0, r0, r1, lsl #2
	ldr	r0, [r0]
	cmp	r0, #0
	bge	.LBB4_15
@ %bb.14:                               @   in Loop: Header=BB4_12 Depth=1
	ldr	r0, .LCPI4_16
.LPC4_16:
	add	r0, pc, r0
	ldr	r1, [sp, #32]
	ldr	r0, .LCPI4_32
.LPC4_32:
	add	r0, pc, r0
	add	r0, r0, r1, lsl #2
	ldr	r1, [r0]
	movw	r0, #0
	sub	r0, r0, r1
	str	r0, [sp, #12]                   @ 4-byte Spill
	b	.LBB4_16
.LBB4_15:                               @   in Loop: Header=BB4_12 Depth=1
	ldr	r0, .LCPI4_15
.LPC4_15:
	add	r0, pc, r0
	ldr	r1, [sp, #32]
	ldr	r0, .LCPI4_33
.LPC4_33:
	add	r0, pc, r0
	add	r0, r0, r1, lsl #2
	ldr	r0, [r0]
	str	r0, [sp, #12]                   @ 4-byte Spill
.LBB4_16:                               @   in Loop: Header=BB4_12 Depth=1
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	ldr	r1, .LCPI4_17
.LPC4_17:
	add	r1, pc, r1
	ldr	r2, [sp, #32]
	ldr	r1, .LCPI4_34
.LPC4_34:
	add	r1, pc, r1
	add	r1, r1, r2, lsl #2
	str	r0, [r1]
@ %bb.17:                               @   in Loop: Header=BB4_12 Depth=1
	ldr	r0, [sp, #32]
	add	r0, r0, #1
	str	r0, [sp, #32]
	b	.LBB4_12
.LBB4_18:
	movw	r0, #0
	str	r0, [sp, #28]
.LBB4_19:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #28]
	cmp	r0, #203
	bge	.LBB4_25
@ %bb.20:                               @   in Loop: Header=BB4_19 Depth=1
	ldr	r1, [sp, #28]
	ldr	r0, .LCPI4_8
.LPC4_8:
	add	r0, pc, r0
	add	r0, r0, r1
	ldrb	r0, [r0]
	ldr	r2, [sp, #28]
	ldr	r1, .LCPI4_7
.LPC4_7:
	add	r1, pc, r1
	add	r1, r1, r2
	ldrb	r1, [r1]
	cmp	r0, r1
	ble	.LBB4_22
@ %bb.21:                               @   in Loop: Header=BB4_19 Depth=1
	ldr	r1, [sp, #28]
	ldr	r0, .LCPI4_12
.LPC4_12:
	add	r0, pc, r0
	add	r0, r0, r1
	ldrb	r0, [r0]
	ldr	r2, [sp, #28]
	ldr	r1, .LCPI4_11
.LPC4_11:
	add	r1, pc, r1
	add	r1, r1, r2
	ldrb	r1, [r1]
	sub	r0, r0, r1
	str	r0, [sp, #8]                    @ 4-byte Spill
	b	.LBB4_23
.LBB4_22:                               @   in Loop: Header=BB4_19 Depth=1
	ldr	r1, [sp, #28]
	ldr	r0, .LCPI4_10
.LPC4_10:
	add	r0, pc, r0
	add	r0, r0, r1
	ldrb	r0, [r0]
	ldr	r2, [sp, #28]
	ldr	r1, .LCPI4_9
.LPC4_9:
	add	r1, pc, r1
	add	r1, r1, r2
	ldrb	r1, [r1]
	sub	r0, r0, r1
	str	r0, [sp, #8]                    @ 4-byte Spill
.LBB4_23:                               @   in Loop: Header=BB4_19 Depth=1
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	ldr	r2, [sp, #28]
	ldr	r1, .LCPI4_13
.LPC4_13:
	add	r1, pc, r1
	add	r1, r1, r2
	strb	r0, [r1]
@ %bb.24:                               @   in Loop: Header=BB4_19 Depth=1
	ldr	r0, [sp, #28]
	add	r0, r0, #1
	str	r0, [sp, #28]
	b	.LBB4_19
.LBB4_25:
	movw	r0, #0
	str	r0, [sp, #24]
.LBB4_26:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #24]
	cmp	r0, #203
	bge	.LBB4_32
@ %bb.27:                               @   in Loop: Header=BB4_26 Depth=1
	ldr	r0, .LCPI4_4
.LPC4_4:
	add	r0, pc, r0
	ldr	r2, [sp, #24]
	ldr	r0, .LCPI4_35
.LPC4_35:
	add	r0, pc, r0
	add	r0, r0, r2, lsl #1
	ldrsh	r0, [r0]
	ldr	r1, .LCPI4_36
.LPC4_36:
	add	r1, pc, r1
	add	r1, r1, r2, lsl #1
	ldrsh	r1, [r1]
	cmp	r0, r1
	bne	.LBB4_29
@ %bb.28:                               @   in Loop: Header=BB4_26 Depth=1
	movw	r0, #1
	str	r0, [sp, #4]                    @ 4-byte Spill
	b	.LBB4_30
.LBB4_29:                               @   in Loop: Header=BB4_26 Depth=1
	ldr	r0, .LCPI4_5
.LPC4_5:
	add	r0, pc, r0
	ldr	r1, [sp, #24]
	ldr	r0, .LCPI4_37
.LPC4_37:
	add	r0, pc, r0
	add	r0, r0, r1, lsl #1
	ldrsh	r0, [r0]
	lsl	r0, r0, #1
	str	r0, [sp, #4]                    @ 4-byte Spill
.LBB4_30:                               @   in Loop: Header=BB4_26 Depth=1
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	ldr	r1, .LCPI4_6
.LPC4_6:
	add	r1, pc, r1
	ldr	r2, [sp, #24]
	ldr	r1, .LCPI4_38
.LPC4_38:
	add	r1, pc, r1
	add	r1, r1, r2, lsl #1
	strh	r0, [r1]
@ %bb.31:                               @   in Loop: Header=BB4_26 Depth=1
	ldr	r0, [sp, #24]
	add	r0, r0, #1
	str	r0, [sp, #24]
	b	.LBB4_26
.LBB4_32:
	movw	r0, #0
	str	r0, [sp, #20]
.LBB4_33:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #20]
	cmp	r0, #203
	bge	.LBB4_39
@ %bb.34:                               @   in Loop: Header=BB4_33 Depth=1
	ldr	r0, .LCPI4_0
.LPC4_0:
	add	r0, pc, r0
	ldr	r1, [sp, #20]
	ldr	r0, .LCPI4_39
.LPC4_39:
	add	r0, pc, r0
	add	r0, r0, r1, lsl #2
	vldr	s0, [r0]
	ldr	r0, .LCPI4_40
.LPC4_40:
	add	r0, pc, r0
	add	r0, r0, r1, lsl #2
	vldr	s2, [r0]
	vcmp.f32	s0, s2
	vmrs	APSR_nzcv, fpscr
	bpl	.LBB4_36
@ %bb.35:                               @   in Loop: Header=BB4_33 Depth=1
	ldr	r0, .LCPI4_2
.LPC4_2:
	add	r0, pc, r0
	ldr	r1, [sp, #20]
	ldr	r0, .LCPI4_41
.LPC4_41:
	add	r0, pc, r0
	add	r0, r0, r1, lsl #2
	vldr	s0, [r0]
	vstr	s0, [sp]                        @ 4-byte Spill
	b	.LBB4_37
.LBB4_36:                               @   in Loop: Header=BB4_33 Depth=1
	ldr	r0, .LCPI4_1
.LPC4_1:
	add	r0, pc, r0
	ldr	r1, [sp, #20]
	ldr	r0, .LCPI4_42
.LPC4_42:
	add	r0, pc, r0
	add	r0, r0, r1, lsl #2
	vldr	s0, [r0]
	vstr	s0, [sp]                        @ 4-byte Spill
.LBB4_37:                               @   in Loop: Header=BB4_33 Depth=1
	vldr	s0, [sp]                        @ 4-byte Reload
	ldr	r0, .LCPI4_3
.LPC4_3:
	add	r0, pc, r0
	ldr	r1, [sp, #20]
	ldr	r0, .LCPI4_43
.LPC4_43:
	add	r0, pc, r0
	add	r0, r0, r1, lsl #2
	vstr	s0, [r0]
@ %bb.38:                               @   in Loop: Header=BB4_33 Depth=1
	ldr	r0, [sp, #20]
	add	r0, r0, #1
	str	r0, [sp, #20]
	b	.LBB4_33
.LBB4_39:
	add	sp, sp, #44
	bx	lr
	.p2align	2
@ %bb.40:
.LCPI4_0:
	.long	g-(.LPC4_0+8)
.LCPI4_1:
	.long	f-(.LPC4_1+8)
.LCPI4_2:
	.long	g-(.LPC4_2+8)
.LCPI4_3:
	.long	f-(.LPC4_3+8)
.LCPI4_4:
	.long	s-(.LPC4_4+8)
.LCPI4_5:
	.long	t-(.LPC4_5+8)
.LCPI4_6:
	.long	t-(.LPC4_6+8)
.LCPI4_7:
	.long	w-(.LPC4_7+8)
.LCPI4_8:
	.long	u-(.LPC4_8+8)
.LCPI4_9:
	.long	u-(.LPC4_9+8)
.LCPI4_10:
	.long	w-(.LPC4_10+8)
.LCPI4_11:
	.long	w-(.LPC4_11+8)
.LCPI4_12:
	.long	u-(.LPC4_12+8)
.LCPI4_13:
	.long	u-(.LPC4_13+8)
.LCPI4_14:
	.long	b-(.LPC4_14+8)
.LCPI4_15:
	.long	b-(.LPC4_15+8)
.LCPI4_16:
	.long	b-(.LPC4_16+8)
.LCPI4_17:
	.long	b-(.LPC4_17+8)
.LCPI4_18:
	.long	b-(.LPC4_18+8)
.LCPI4_19:
	.long	b-(.LPC4_19+8)
.LCPI4_20:
	.long	a-(.LPC4_20+8)
.LCPI4_21:
	.long	a-(.LPC4_21+8)
.LCPI4_22:
	.long	c-(.LPC4_22+8)
.LCPI4_23:
	.long	a-(.LPC4_23+8)
.LCPI4_24:
	.long	b-(.LPC4_24+8)
.LCPI4_25:
	.long	c-(.LPC4_25+8)
.LCPI4_26:
	.long	a-(.LPC4_26+8)
.LCPI4_27:
	.long	b-(.LPC4_27+8)
.LCPI4_28:
	.long	a-(.LPC4_28+8)
.LCPI4_29:
	.long	b-(.LPC4_29+8)
.LCPI4_30:
	.long	a-(.LPC4_30+8)
.LCPI4_31:
	.long	b-(.LPC4_31+8)
.LCPI4_32:
	.long	b-(.LPC4_32+8)
.LCPI4_33:
	.long	b-(.LPC4_33+8)
.LCPI4_34:
	.long	b-(.LPC4_34+8)
.LCPI4_35:
	.long	t-(.LPC4_35+8)
.LCPI4_36:
	.long	s-(.LPC4_36+8)
.LCPI4_37:
	.long	t-(.LPC4_37+8)
.LCPI4_38:
	.long	t-(.LPC4_38+8)
.LCPI4_39:
	.long	f-(.LPC4_39+8)
.LCPI4_40:
	.long	g-(.LPC4_40+8)
.LCPI4_41:
	.long	g-(.LPC4_41+8)
.LCPI4_42:
	.long	f-(.LPC4_42+8)
.LCPI4_43:
	.long	f-(.LPC4_43+8)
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
	.pad	#28
	sub	sp, sp, #28
	movw	r0, #0
	str	r0, [sp, #24]
.LBB5_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #24]
	cmp	r0, #203
	bge	.LBB5_4
@ %bb.2:                                @   in Loop: Header=BB5_1 Depth=1
	ldr	r0, .LCPI5_6
.LPC5_6:
	add	r0, pc, r0
	ldr	r2, [sp, #24]
	ldr	r0, .LCPI5_7
.LPC5_7:
	add	r0, pc, r0
	add	r0, r0, r2, lsl #1
	ldrsh	r0, [r0]
	ldr	r1, .LCPI5_8
.LPC5_8:
	add	r1, pc, r1
	add	r1, r1, r2, lsl #1
	ldrsh	r1, [r1]
	smulbb	r0, r0, r1
	ldr	r1, .LCPI5_9
.LPC5_9:
	add	r1, pc, r1
	add	r1, r1, r2, lsl #2
	str	r0, [r1]
@ %bb.3:                                @   in Loop: Header=BB5_1 Depth=1
	ldr	r0, [sp, #24]
	add	r0, r0, #1
	str	r0, [sp, #24]
	b	.LBB5_1
.LBB5_4:
	movw	r0, #0
	str	r0, [sp, #20]
.LBB5_5:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #20]
	cmp	r0, #203
	bge	.LBB5_8
@ %bb.6:                                @   in Loop: Header=BB5_5 Depth=1
	ldr	r0, .LCPI5_5
.LPC5_5:
	add	r0, pc, r0
	ldr	r2, [sp, #20]
	ldr	r0, .LCPI5_10
.LPC5_10:
	add	r0, pc, r0
	ldrb	r0, [r0, r2]
	ldr	r1, .LCPI5_11
.LPC5_11:
	add	r1, pc, r1
	ldrb	r1, [r1, r2]
	add	r0, r0, r1
	ldr	r1, .LCPI5_12
.LPC5_12:
	add	r1, pc, r1
	add	r1, r1, r2, lsl #1
	strh	r0, [r1]
@ %bb.7:                                @   in Loop: Header=BB5_5 Depth=1
	ldr	r0, [sp, #20]
	add	r0, r0, #1
	str	r0, [sp, #20]
	b	.LBB5_5
.LBB5_8:
	movw	r0, #0
	str	r0, [sp, #16]
.LBB5_9:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #16]
	cmp	r0, #203
	bge	.LBB5_12
@ %bb.10:                               @   in Loop: Header=BB5_9 Depth=1
	ldr	r3, [sp, #16]
	ldr	r0, .LCPI5_13
.LPC5_13:
	add	r0, pc, r0
	ldr	r0, [r0, r3, lsl #2]
	ldr	r1, .LCPI5_14
.LPC5_14:
	add	r1, pc, r1
	ldr	r1, [r1, r3, lsl #2]
	smull	r2, r0, r0, r1
	ldr	r1, .LCPI5_15
.LPC5_15:
	add	r1, pc, r1
	str	r2, [r1, r3, lsl #3]!
	str	r0, [r1, #4]
@ %bb.11:                               @   in Loop: Header=BB5_9 Depth=1
	ldr	r0, [sp, #16]
	add	r0, r0, #1
	str	r0, [sp, #16]
	b	.LBB5_9
.LBB5_12:
	movw	r0, #0
	str	r0, [sp, #12]
.LBB5_13:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #12]
	cmp	r0, #203
	bge	.LBB5_16
@ %bb.14:                               @   in Loop: Header=BB5_13 Depth=1
	ldr	r0, .LCPI5_4
.LPC5_4:
	add	r0, pc, r0
	ldr	r1, [sp, #12]
	ldr	r0, .LCPI5_16
.LPC5_16:
	add	r0, pc, r0
	add	r0, r0, r1, lsl #2
	vldr	s0, [r0]
	vcvt.f64.f32	d16, s0
	ldr	r0, .LCPI5_17
.LPC5_17:
	add	r0, pc, r0
	add	r0, r0, r1, lsl #3
	vstr	d16, [r0]
@ %bb.15:                               @   in Loop: Header=BB5_13 Depth=1
	ldr	r0, [sp, #12]
	add	r0, r0, #1
	str	r0, [sp, #12]
	b	.LBB5_13
.LBB5_16:
	movw	r0, #0
	str	r0, [sp, #8]
.LBB5_17:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #8]
	cmp	r0, #203
	bge	.LBB5_20
@ %bb.18:                               @   in Loop: Header=BB5_17 Depth=1
	ldr	r0, .LCPI5_3
.LPC5_3:
	add	r0, pc, r0
	ldr	r2, [sp, #8]
	ldr	r0, .LCPI5_18
.LPC5_18:
	add	r0, pc, r0
	add	r0, r0, r2, lsl #2
	vldr	s0, [r0]
	vcvt.s32.f32	s0, s0
	vmov	r0, s0
	ldr	r1, .LCPI5_19
.LPC5_19:
	add	r1, pc, r1
	add	r1, r1, r2, lsl #2
	str	r0, [r1]
@ %bb.19:                               @   in Loop: Header=BB5_17 Depth=1
	ldr	r0, [sp, #8]
	add	r0, r0, #1
	str	r0, [sp, #8]
	b	.LBB5_17
.LBB5_20:
	movw	r0, #0
	str	r0, [sp, #4]
.LBB5_21:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #4]
	cmp	r0, #203
	bge	.LBB5_24
@ %bb.22:                               @   in Loop: Header=BB5_21 Depth=1
	ldr	r0, .LCPI5_2
.LPC5_2:
	add	r0, pc, r0
	ldr	r1, [sp, #4]
	ldr	r0, .LCPI5_20
.LPC5_20:
	add	r0, pc, r0
	add	r0, r0, r1, lsl #2
	vldr	s0, [r0]
	vcvt.f32.s32	s0, s0
	ldr	r0, .LCPI5_21
.LPC5_21:
	add	r0, pc, r0
	add	r0, r0, r1, lsl #2
	vstr	s0, [r0]
@ %bb.23:                               @   in Loop: Header=BB5_21 Depth=1
	ldr	r0, [sp, #4]
	add	r0, r0, #1
	str	r0, [sp, #4]
	b	.LBB5_21
.LBB5_24:
	movw	r0, #0
	str	r0, [sp]
.LBB5_25:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp]
	cmp	r0, #203
	bge	.LBB5_28
@ %bb.26:                               @   in Loop: Header=BB5_25 Depth=1
	ldr	r0, .LCPI5_1
.LPC5_1:
	add	r0, pc, r0
	ldr	r1, [sp]
	ldr	r0, .LCPI5_22
.LPC5_22:
	add	r0, pc, r0
	add	r0, r0, r1, lsl #2
	ldr	r0, [r0]
	asr	r0, r0, #4
	ldr	r2, [sp]
	ldr	r1, .LCPI5_0
.LPC5_0:
	add	r1, pc, r1
	add	r1, r1, r2
	strb	r0, [r1]
@ %bb.27:                               @   in Loop: Header=BB5_25 Depth=1
	ldr	r0, [sp]
	add	r0, r0, #1
	str	r0, [sp]
	b	.LBB5_25
.LBB5_28:
	add	sp, sp, #28
	bx	lr
	.p2align	2
@ %bb.29:
.LCPI5_0:
	.long	u-(.LPC5_0+8)
.LCPI5_1:
	.long	c-(.LPC5_1+8)
.LCPI5_2:
	.long	g-(.LPC5_2+8)
.LCPI5_3:
	.long	a-(.LPC5_3+8)
.LCPI5_4:
	.long	d-(.LPC5_4+8)
.LCPI5_5:
	.long	s-(.LPC5_5+8)
.LCPI5_6:
	.long	c-(.LPC5_6+8)
.LCPI5_7:
	.long	s-(.LPC5_7+8)
.LCPI5_8:
	.long	t-(.LPC5_8+8)
.LCPI5_9:
	.long	c-(.LPC5_9+8)
.LCPI5_10:
	.long	u-(.LPC5_10+8)
.LCPI5_11:
	.long	w-(.LPC5_11+8)
.LCPI5_12:
	.long	s-(.LPC5_12+8)
.LCPI5_13:
	.long	a-(.LPC5_13+8)
.LCPI5_14:
	.long	b-(.LPC5_14+8)
.LCPI5_15:
	.long	l-(.LPC5_15+8)
.LCPI5_16:
	.long	f-(.LPC5_16+8)
.LCPI5_17:
	.long	d-(.LPC5_17+8)
.LCPI5_18:
	.long	g-(.LPC5_18+8)
.LCPI5_19:
	.long	a-(.LPC5_19+8)
.LCPI5_20:
	.long	b-(.LPC5_20+8)
.LCPI5_21:
	.long	g-(.LPC5_21+8)
.LCPI5_22:
	.long	c-(.LPC5_22+8)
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
	.save	{r11, lr}
	push	{r11, lr}
	.setfp	r11, sp
	mov	r11, sp
	.pad	#72
	sub	sp, sp, #72
	mov	r0, #0
	str	r0, [r11, #-4]
	str	r0, [r11, #-8]
	ldr	r0, .LCPI6_2
	str	r0, [r11, #-12]
	ldr	r0, .LCPI6_1
	str	r0, [r11, #-16]
	movw	r0, #0
	str	r0, [r11, #-20]
	movw	r0, #0
	strb	r0, [r11, #-21]
	vldr	s0, .LCPI6_0
	vstr	s0, [r11, #-28]
	movw	r0, #0
	str	r0, [r11, #-32]
.LBB6_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r11, #-32]
	cmp	r0, #203
	bge	.LBB6_10
@ %bb.2:                                @   in Loop: Header=BB6_1 Depth=1
	ldr	r0, .LCPI6_8
.LPC6_5:
	add	r0, pc, r0
	ldr	r1, [r11, #-32]
	ldr	r0, .LCPI6_12
.LPC6_9:
	add	r0, pc, r0
	ldr	r3, [r0, r1, lsl #2]
	ldr	r2, [r11, #-8]
	ldr	r1, [r11, #-4]
	adds	r2, r2, r3
	adc	r1, r1, r3, asr #31
	str	r2, [r11, #-8]
	str	r1, [r11, #-4]
	ldr	r1, [r11, #-32]
	add	r0, r0, r1, lsl #2
	ldr	r0, [r0]
	ldr	r1, [r11, #-12]
	cmp	r0, r1
	ble	.LBB6_4
@ %bb.3:                                @   in Loop: Header=BB6_1 Depth=1
	ldr	r0, .LCPI6_9
.LPC6_6:
	add	r0, pc, r0
	ldr	r1, [r11, #-32]
	ldr	r0, .LCPI6_13
.LPC6_10:
	add	r0, pc, r0
	add	r0, r0, r1, lsl #2
	ldr	r0, [r0]
	str	r0, [sp, #16]                   @ 4-byte Spill
	b	.LBB6_5
.LBB6_4:                                @   in Loop: Header=BB6_1 Depth=1
	ldr	r0, [r11, #-12]
	str	r0, [sp, #16]                   @ 4-byte Spill
.LBB6_5:                                @   in Loop: Header=BB6_1 Depth=1
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	ldr	r1, .LCPI6_10
.LPC6_7:
	add	r1, pc, r1
	str	r0, [r11, #-12]
	ldr	r1, [r11, #-32]
	ldr	r0, .LCPI6_14
.LPC6_11:
	add	r0, pc, r0
	add	r0, r0, r1, lsl #2
	ldr	r0, [r0]
	ldr	r1, [r11, #-16]
	cmp	r0, r1
	bge	.LBB6_7
@ %bb.6:                                @   in Loop: Header=BB6_1 Depth=1
	ldr	r0, .LCPI6_11
.LPC6_8:
	add	r0, pc, r0
	ldr	r1, [r11, #-32]
	ldr	r0, .LCPI6_15
.LPC6_12:
	add	r0, pc, r0
	add	r0, r0, r1, lsl #2
	ldr	r0, [r0]
	str	r0, [sp, #12]                   @ 4-byte Spill
	b	.LBB6_8
.LBB6_7:                                @   in Loop: Header=BB6_1 Depth=1
	ldr	r0, [r11, #-16]
	str	r0, [sp, #12]                   @ 4-byte Spill
.LBB6_8:                                @   in Loop: Header=BB6_1 Depth=1
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	str	r0, [r11, #-16]
@ %bb.9:                                @   in Loop: Header=BB6_1 Depth=1
	ldr	r0, [r11, #-32]
	add	r0, r0, #1
	str	r0, [r11, #-32]
	b	.LBB6_1
.LBB6_10:
	movw	r0, #0
	str	r0, [sp, #36]
.LBB6_11:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #36]
	cmp	r0, #203
	bge	.LBB6_17
@ %bb.12:                               @   in Loop: Header=BB6_11 Depth=1
	ldr	r1, [sp, #36]
	ldr	r0, .LCPI6_6
.LPC6_3:
	add	r0, pc, r0
	add	r0, r0, r1
	ldrb	r1, [r0]
	ldr	r0, [r11, #-20]
	add	r0, r0, r1
	str	r0, [r11, #-20]
	ldr	r1, [sp, #36]
	ldr	r0, .LCPI6_5
.LPC6_2:
	add	r0, pc, r0
	add	r0, r0, r1
	ldrb	r0, [r0]
	ldrb	r1, [r11, #-21]
	cmp	r0, r1
	ble	.LBB6_14
@ %bb.13:                               @   in Loop: Header=BB6_11 Depth=1
	ldr	r1, [sp, #36]
	ldr	r0, .LCPI6_7
.LPC6_4:
	add	r0, pc, r0
	add	r0, r0, r1
	ldrb	r0, [r0]
	str	r0, [sp, #8]                    @ 4-byte Spill
	b	.LBB6_15
.LBB6_14:                               @   in Loop: Header=BB6_11 Depth=1
	ldrb	r0, [r11, #-21]
	str	r0, [sp, #8]                    @ 4-byte Spill
.LBB6_15:                               @   in Loop: Header=BB6_11 Depth=1
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	strb	r0, [r11, #-21]
@ %bb.16:                               @   in Loop: Header=BB6_11 Depth=1
	ldr	r0, [sp, #36]
	add	r0, r0, #1
	str	r0, [sp, #36]
	b	.LBB6_11
.LBB6_17:
	movw	r0, #0
	str	r0, [sp, #32]
.LBB6_18:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #32]
	cmp	r0, #203
	bge	.LBB6_21
@ %bb.19:                               @   in Loop: Header=BB6_18 Depth=1
	ldr	r0, .LCPI6_4
.LPC6_1:
	add	r0, pc, r0
	ldr	r1, [sp, #32]
	ldr	r0, .LCPI6_16
.LPC6_13:
	add	r0, pc, r0
	add	r0, r0, r1, lsl #2
	vldr	s0, [r0]
	ldr	r0, .LCPI6_17
.LPC6_14:
	add	r0, pc, r0
	add	r0, r0, r1, lsl #2
	vldr	s2, [r0]
	vmul.f32	s2, s0, s2
	vldr	s0, [r11, #-28]
	vadd.f32	s0, s0, s2
	vstr	s0, [r11, #-28]
@ %bb.20:                               @   in Loop: Header=BB6_18 Depth=1
	ldr	r0, [sp, #32]
	add	r0, r0, #1
	str	r0, [sp, #32]
	b	.LBB6_18
.LBB6_21:
	movw	r0, #0
	str	r0, [sp, #28]
	movw	r0, #0
	str	r0, [sp, #24]
.LBB6_22:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #24]
	cmp	r0, #203
	bge	.LBB6_25
@ %bb.23:                               @   in Loop: Header=BB6_22 Depth=1
	ldr	r0, .LCPI6_3
.LPC6_0:
	add	r0, pc, r0
	ldr	r2, [sp, #24]
	ldr	r0, .LCPI6_18
.LPC6_15:
	add	r0, pc, r0
	ldr	r0, [r0, r2, lsl #2]
	ldr	r1, .LCPI6_19
.LPC6_16:
	add	r1, pc, r1
	add	r1, r1, r2, lsl #2
	ldr	r1, [r1]
	cmp	r0, r1
	movw	r0, #0
	moveq	r0, #1
	and	r1, r0, #1
	ldr	r0, [sp, #28]
	add	r0, r0, r1
	str	r0, [sp, #28]
@ %bb.24:                               @   in Loop: Header=BB6_22 Depth=1
	ldr	r0, [sp, #24]
	add	r0, r0, #1
	str	r0, [sp, #24]
	b	.LBB6_22
.LBB6_25:
	ldr	r0, [r11, #-8]
	ldr	r1, [r11, #-4]
	bl	print_num
	ldr	r0, [r11, #-12]
	asr	r1, r0, #31
	bl	print_num
	ldr	r0, [r11, #-16]
	asr	r1, r0, #31
	bl	print_num
	ldr	r0, [r11, #-20]
	mov	r1, #0
	str	r1, [sp, #4]                    @ 4-byte Spill
	bl	print_num
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	ldrb	r0, [r11, #-21]
	bl	print_num
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	ldr	r0, [r11, #-28]
	str	r0, [sp, #20]
	ldr	r0, [sp, #20]
	bl	print_num
	ldr	r0, [sp, #28]
	asr	r1, r0, #31
	bl	print_num
	mov	sp, r11
	pop	{r11, pc}
	.p2align	2
@ %bb.26:
.LCPI6_0:
	.long	0x00000000                      @ float 0
.LCPI6_1:
	.long	2147483647                      @ 0x7fffffff
.LCPI6_2:
	.long	2147483649                      @ 0x80000001
.LCPI6_3:
	.long	c-(.LPC6_0+8)
.LCPI6_4:
	.long	g-(.LPC6_1+8)
.LCPI6_5:
	.long	u-(.LPC6_2+8)
.LCPI6_6:
	.long	u-(.LPC6_3+8)
.LCPI6_7:
	.long	u-(.LPC6_4+8)
.LCPI6_8:
	.long	a-(.LPC6_5+8)
.LCPI6_9:
	.long	a-(.LPC6_6+8)
.LCPI6_10:
	.long	b-(.LPC6_7+8)
.LCPI6_11:
	.long	b-(.LPC6_8+8)
.LCPI6_12:
	.long	a-(.LPC6_9+8)
.LCPI6_13:
	.long	a-(.LPC6_10+8)
.LCPI6_14:
	.long	b-(.LPC6_11+8)
.LCPI6_15:
	.long	b-(.LPC6_12+8)
.LCPI6_16:
	.long	f-(.LPC6_13+8)
.LCPI6_17:
	.long	g-(.LPC6_14+8)
.LCPI6_18:
	.long	a-(.LPC6_15+8)
.LCPI6_19:
	.long	c-(.LPC6_16+8)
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
	.pad	#20
	sub	sp, sp, #20
	movw	r0, #0
	str	r0, [sp, #16]
.LBB7_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #16]
	cmp	r0, #101
	bge	.LBB7_4
@ %bb.2:                                @   in Loop: Header=BB7_1 Depth=1
	ldr	r0, .LCPI7_5
.LPC7_5:
	add	r0, pc, r0
	ldr	r0, [sp, #16]
	ldr	r1, .LCPI7_6
.LPC7_6:
	add	r1, pc, r1
	ldr	r0, [r1, r0, lsl #2]
	str	r0, [sp, #12]
	ldr	r2, [sp, #16]
	rsb	r0, r2, #202
	ldr	r0, [r1, r0, lsl #2]
	str	r0, [r1, r2, lsl #2]
	ldr	r0, [sp, #12]
	ldr	r2, [sp, #16]
	rsb	r2, r2, #202
	add	r1, r1, r2, lsl #2
	str	r0, [r1]
@ %bb.3:                                @   in Loop: Header=BB7_1 Depth=1
	ldr	r0, [sp, #16]
	add	r0, r0, #1
	str	r0, [sp, #16]
	b	.LBB7_1
.LBB7_4:
	movw	r0, #0
	str	r0, [sp, #8]
.LBB7_5:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #8]
	cmp	r0, #101
	bge	.LBB7_8
@ %bb.6:                                @   in Loop: Header=BB7_5 Depth=1
	ldr	r1, [sp, #8]
	ldr	r0, .LCPI7_4
.LPC7_4:
	add	r0, pc, r0
	add	r0, r0, r1
	ldrb	r0, [r0]
	strb	r0, [sp, #7]
	ldr	r1, [sp, #8]
	movw	r0, #202
	sub	r1, r0, r1
	ldr	r0, .LCPI7_3
.LPC7_3:
	add	r0, pc, r0
	add	r0, r0, r1
	ldrb	r0, [r0]
	ldr	r2, [sp, #8]
	ldr	r1, .LCPI7_2
.LPC7_2:
	add	r1, pc, r1
	add	r1, r1, r2
	strb	r0, [r1]
	ldrb	r0, [sp, #7]
	ldr	r2, [sp, #8]
	movw	r1, #202
	sub	r2, r1, r2
	ldr	r1, .LCPI7_1
.LPC7_1:
	add	r1, pc, r1
	add	r1, r1, r2
	strb	r0, [r1]
@ %bb.7:                                @   in Loop: Header=BB7_5 Depth=1
	ldr	r0, [sp, #8]
	add	r0, r0, #1
	str	r0, [sp, #8]
	b	.LBB7_5
.LBB7_8:
	movw	r0, #0
	str	r0, [sp]
.LBB7_9:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp]
	cmp	r0, #101
	bge	.LBB7_12
@ %bb.10:                               @   in Loop: Header=BB7_9 Depth=1
	ldr	r0, .LCPI7_0
.LPC7_0:
	add	r0, pc, r0
	ldr	r2, [sp]
	ldr	r1, .LCPI7_7
.LPC7_7:
	add	r1, pc, r1
	ldr	r0, [r1, r2, lsl #3]!
	ldr	r1, [r1, #4]
	add	r0, r0, r1
	ldr	r1, .LCPI7_8
.LPC7_8:
	add	r1, pc, r1
	str	r0, [r1, r2, lsl #2]
	ldr	r2, [sp]
	lsl	r0, r2, #2
	ldr	r1, .LCPI7_9
.LPC7_9:
	add	r1, pc, r1
	ldrsh	r0, [r1, r0]!
	ldrsh	r1, [r1, #2]
	sub	r0, r0, r1
	ldr	r1, .LCPI7_10
.LPC7_10:
	add	r1, pc, r1
	add	r1, r1, r2, lsl #1
	strh	r0, [r1]
@ %bb.11:                               @   in Loop: Header=BB7_9 Depth=1
	ldr	r0, [sp]
	add	r0, r0, #1
	str	r0, [sp]
	b	.LBB7_9
.LBB7_12:
	add	sp, sp, #20
	bx	lr
	.p2align	2
@ %bb.13:
.LCPI7_0:
	.long	t-(.LPC7_0+8)
.LCPI7_1:
	.long	u-(.LPC7_1+8)
.LCPI7_2:
	.long	u-(.LPC7_2+8)
.LCPI7_3:
	.long	u-(.LPC7_3+8)
.LCPI7_4:
	.long	u-(.LPC7_4+8)
.LCPI7_5:
	.long	a-(.LPC7_5+8)
.LCPI7_6:
	.long	a-(.LPC7_6+8)
.LCPI7_7:
	.long	a-(.LPC7_7+8)
.LCPI7_8:
	.long	c-(.LPC7_8+8)
.LCPI7_9:
	.long	s-(.LPC7_9+8)
.LCPI7_10:
	.long	t-(.LPC7_10+8)
.Lfunc_end7:
	.size	shuffle, .Lfunc_end7-shuffle
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function print_num
	.type	print_num,%function
	.code	32                              @ @print_num
print_num:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	.setfp	r11, sp
	mov	r11, sp
	.pad	#40
	sub	sp, sp, #40
	str	r0, [r11, #-8]
	str	r1, [r11, #-4]
	movw	r0, #23
	str	r0, [sp, #4]
	ldr	r1, [sp, #4]
	add	r0, sp, #8
	add	r1, r0, r1
	movw	r0, #10
	strb	r0, [r1]
.LBB8_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r11, #-8]
	ldr	r2, [r11, #-4]
	lsr	r1, r0, #1
	orr	r1, r1, r2, lsl #31
	adds	r1, r1, r2, lsr #1
	adc	r1, r1, #0
	movw	r2, #52429
	movt	r2, #52428
	umull	r3, r12, r1, r2
	bic	r3, r12, #3
	add	r3, r3, r12, lsr #2
	sub	r1, r1, r3
	and	r0, r0, #1
	orr	r0, r0, r1, lsl #1
	orr	r0, r0, #48
	ldr	r1, [sp, #4]
	sub	r3, r1, #1
	str	r3, [sp, #4]
	add	r1, sp, #8
	strb	r0, [r1, r3]
	ldr	r0, [r11, #-8]
	ldr	r12, [r11, #-4]
	lsr	r0, r0, #1
	orr	r0, r0, r12, lsl #31
	adds	r1, r0, r12, lsr #1
	adc	r1, r1, #0
	umull	r3, lr, r1, r2
	bic	r3, lr, #3
	add	r3, r3, lr, lsr #2
	sub	r1, r1, r3
	subs	r0, r0, r1
	umull	r1, lr, r0, r2
	movw	r3, #52428
	movt	r3, #52428
	mla	r3, r0, r3, lr
	mov	r0, #0
	rsc	r0, r0, r12, lsr #1
	mla	r0, r0, r2, r3
	str	r1, [r11, #-8]
	str	r0, [r11, #-4]
@ %bb.2:                                @   in Loop: Header=BB8_1 Depth=1
	ldr	r0, [r11, #-8]
	ldr	r1, [r11, #-4]
	orr	r0, r0, r1
	cmp	r0, #0
	bne	.LBB8_1
	b	.LBB8_3
.LBB8_3:
	add	r0, sp, #8
	ldr	r1, [sp, #4]
	add	r0, r0, r1
	ldr	r2, [sp, #4]
	movw	r1, #24
	sub	r1, r1, r2
	bl	print
	mov	sp, r11
	pop	{r11, pc}
.Lfunc_end8:
	.size	print_num, .Lfunc_end8-print_num
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function hash
	.type	hash,%function
	.code	32                              @ @hash
hash:
	.fnstart
@ %bb.0:
	.pad	#40
	sub	sp, sp, #40
	str	r0, [sp, #36]
	str	r3, [sp, #28]
	str	r2, [sp, #24]
	ldr	r0, [sp, #36]
	str	r0, [sp, #20]
	movw	r0, #4016
	movt	r0, #5221
	str	r0, [sp, #12]
	movw	r0, #899
	movt	r0, #29597
	str	r0, [sp, #8]
	mov	r0, #0
	str	r0, [sp, #4]
	str	r0, [sp]
.LBB9_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r2, [sp]
	ldr	r0, [sp, #4]
	ldr	r3, [sp, #24]
	ldr	r1, [sp, #28]
	subs	r2, r2, r3
	sbcs	r0, r0, r1
	bhs	.LBB9_4
	b	.LBB9_2
.LBB9_2:                                @   in Loop: Header=BB9_1 Depth=1
	ldr	r1, [sp, #8]
	ldr	r0, [sp, #12]
	ldr	r2, [sp, #20]
	ldr	r3, [sp]
	ldrb	r2, [r2, r3]
	eor	r12, r1, r2
	movw	r2, #435
	umull	r1, r3, r12, r2
	add	r3, r3, r12, lsl #8
	mla	r0, r0, r2, r3
	str	r1, [sp, #8]
	str	r0, [sp, #12]
@ %bb.3:                                @   in Loop: Header=BB9_1 Depth=1
	ldr	r1, [sp]
	ldr	r0, [sp, #4]
	adds	r1, r1, #1
	adc	r0, r0, #0
	str	r1, [sp]
	str	r0, [sp, #4]
	b	.LBB9_1
.LBB9_4:
	ldr	r0, [sp, #8]
	ldr	r1, [sp, #12]
	add	sp, sp, #40
	bx	lr
.Lfunc_end9:
	.size	hash, .Lfunc_end9-hash
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function print
	.type	print,%function
	.code	32                              @ @print
print:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	.setfp	r11, sp
	mov	r11, sp
	.pad	#8
	sub	sp, sp, #8
	str	r0, [sp, #4]
	str	r1, [sp]
	ldr	r2, [sp, #4]
	ldr	r3, [sp]
	movw	r0, #4
	movw	r1, #1
	bl	sys3
	mov	sp, r11
	pop	{r11, pc}
.Lfunc_end10:
	.size	print, .Lfunc_end10-print
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function sys3
	.type	sys3,%function
	.code	32                              @ @sys3
sys3:
	.fnstart
@ %bb.0:
	.save	{r7, r10, r11, lr}
	push	{r7, r10, r11, lr}
	.setfp	r11, sp, #8
	add	r11, sp, #8
	.pad	#32
	sub	sp, sp, #32
	str	r0, [r11, #-12]
	str	r1, [r11, #-16]
	str	r2, [sp, #20]
	str	r3, [sp, #16]
	ldr	r0, [r11, #-12]
	str	r0, [sp, #12]
	ldr	r0, [r11, #-16]
	str	r0, [sp, #8]
	ldr	r0, [sp, #20]
	str	r0, [sp, #4]
	ldr	r0, [sp, #16]
	str	r0, [sp]
	ldr	r0, [sp, #8]
	ldr	r7, [sp, #12]
	ldr	r1, [sp, #4]
	ldr	r2, [sp]
	@APP
	svc	#0
	@NO_APP
	str	r0, [sp, #8]
	ldr	r0, [sp, #8]
	sub	sp, r11, #8
	pop	{r7, r10, r11, pc}
.Lfunc_end11:
	.size	sys3, .Lfunc_end11-sys3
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
	.addrsig_sym fill
	.addrsig_sym arith
	.addrsig_sym report
	.addrsig_sym logic
	.addrsig_sym widen
	.addrsig_sym reduce
	.addrsig_sym shuffle
	.addrsig_sym print_num
	.addrsig_sym hash
	.addrsig_sym print
	.addrsig_sym sys3
	.addrsig_sym a
	.addrsig_sym b
	.addrsig_sym s
	.addrsig_sym t
	.addrsig_sym u
	.addrsig_sym w
	.addrsig_sym l
	.addrsig_sym f
	.addrsig_sym g
	.addrsig_sym d
	.addrsig_sym c
	.eabi_attribute	30, 6	@ Tag_ABI_optimization_goals

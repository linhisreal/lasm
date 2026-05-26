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
	movs	r0, #7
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
	.p2align	2                               @ -- Begin function fill
	.type	fill,%function
	.code	16                              @ @fill
	.thumb_func
fill:
	.fnstart
@ %bb.0:
	.pad	#12
	sub	sp, #12
	str	r0, [sp, #8]
	ldr	r0, [sp, #8]
	str	r0, [sp, #4]
	movs	r0, #0
	str	r0, [sp]
	b	.LBB1_1
.LBB1_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp]
	cmp	r0, #202
	bgt.w	.LBB1_4
	b	.LBB1_2
.LBB1_2:                                @   in Loop: Header=BB1_1 Depth=1
	ldr	r0, [sp, #4]
	movw	r2, #12345
	movw	r1, #20077
	movt	r1, #16838
	mla	r0, r0, r1, r2
	str	r0, [sp, #4]
	ldr	r1, [sp, #4]
	movs	r0, #0
	movt	r0, #65472
	add.w	r0, r0, r1, lsr #8
	ldr	r2, [sp]
	ldr	r1, .LCPI1_0
.LPC1_0:
	add	r1, pc
	str.w	r0, [r1, r2, lsl #2]
	ldr	r2, [sp, #4]
	movw	r0, #19923
	movt	r0, #4194
	umull	r1, r0, r2, r0
	lsrs	r0, r0, #6
	mov.w	r1, #1000
	mls	r0, r0, r1, r2
	sub.w	r0, r0, #500
	ldr	r2, [sp]
	ldr	r1, .LCPI1_1
.LPC1_1:
	add	r1, pc
	str.w	r0, [r1, r2, lsl #2]
	ldr	r0, [sp, #4]
	lsrs	r0, r0, #3
	ldr	r2, [sp]
	ldr	r1, .LCPI1_2
.LPC1_2:
	add	r1, pc
	strh.w	r0, [r1, r2, lsl #1]
	ldr	r0, [sp, #4]
	lsrs	r0, r0, #11
	ldr	r2, [sp]
	ldr	r1, .LCPI1_3
.LPC1_3:
	add	r1, pc
	strh.w	r0, [r1, r2, lsl #1]
	ldr	r0, [sp, #4]
	lsrs	r0, r0, #5
	ldr	r2, [sp]
	ldr	r1, .LCPI1_4
.LPC1_4:
	add	r1, pc
	strb	r0, [r1, r2]
	ldr	r0, [sp, #4]
	lsrs	r0, r0, #17
	ldr	r2, [sp]
	ldr	r1, .LCPI1_5
.LPC1_5:
	add	r1, pc
	strb	r0, [r1, r2]
	ldr	r0, [sp, #4]
	movw	r1, #7919
	umull	r2, r0, r0, r1
	sub.w	r0, r0, #256
	ldr.w	r12, [sp]
	ldr	r3, .LCPI1_6
.LPC1_6:
	add	r3, pc
	add.w	r1, r3, r12, lsl #3
	str.w	r2, [r3, r12, lsl #3]
	str	r0, [r1, #4]
	ldr	r2, [sp, #4]
	movw	r0, #21387
	movt	r0, #1539
	umull	r1, r0, r2, r0
	subs	r1, r2, r0
	add.w	r0, r0, r1, lsr #1
	lsr.w	r0, r0, #10
	movw	r1, #2001
	mls	r0, r0, r1, r2
	sub.w	r0, r0, #1000
	vmov	s0, r0
	vcvt.f32.s32	s0, s0
	vmov.f32	s2, #8.000000e+00
	vdiv.f32	s0, s0, s2
	ldr	r1, [sp]
	ldr	r0, .LCPI1_7
.LPC1_7:
	add	r0, pc
	add.w	r0, r0, r1, lsl #2
	vstr	s0, [r0]
	ldr	r2, [sp, #4]
	movw	r0, #12737
	movt	r0, #20833
	umull	r1, r0, r2, r0
	subs	r1, r2, r0
	add.w	r0, r0, r1, lsr #1
	lsr.w	r0, r0, #9
	movw	r1, #777
	mls	r0, r0, r1, r2
	vmov	s0, r0
	vcvt.f32.s32	s0, s0
	vmov.f32	s2, #2.500000e-01
	vmul.f32	s0, s0, s2
	ldr	r1, [sp]
	ldr	r0, .LCPI1_8
.LPC1_8:
	add	r0, pc
	add.w	r0, r0, r1, lsl #2
	vstr	s0, [r0]
	ldr	r0, [sp, #4]
	movw	r1, #61441
	movt	r1, #255
	umull	r2, r1, r0, r1
	lsrs	r1, r1, #4
	add.w	r1, r1, r1, lsl #12
	subs	r0, r0, r1
	vmov	s0, r0
	vcvt.f64.s32	d16, s0
	vmov.f64	d17, #1.600000e+01
	vdiv.f64	d16, d16, d17
	ldr	r1, [sp]
	ldr	r0, .LCPI1_9
.LPC1_9:
	add	r0, pc
	add.w	r0, r0, r1, lsl #3
	vstr	d16, [r0]
	b	.LBB1_3
.LBB1_3:                                @   in Loop: Header=BB1_1 Depth=1
	ldr	r0, [sp]
	adds	r0, #1
	str	r0, [sp]
	b	.LBB1_1
.LBB1_4:
	add	sp, #12
	bx	lr
	.p2align	2
@ %bb.5:
.LCPI1_0:
	.long	a-(.LPC1_0+4)
.LCPI1_1:
	.long	b-(.LPC1_1+4)
.LCPI1_2:
	.long	s-(.LPC1_2+4)
.LCPI1_3:
	.long	t-(.LPC1_3+4)
.LCPI1_4:
	.long	u-(.LPC1_4+4)
.LCPI1_5:
	.long	w-(.LPC1_5+4)
.LCPI1_6:
	.long	l-(.LPC1_6+4)
.LCPI1_7:
	.long	f-(.LPC1_7+4)
.LCPI1_8:
	.long	g-(.LPC1_8+4)
.LCPI1_9:
	.long	d-(.LPC1_9+4)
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
	.save	{r4, r5, r7, lr}
	push	{r4, r5, r7, lr}
	.pad	#24
	sub	sp, #24
	movs	r0, #0
	str	r0, [sp, #20]
	b	.LBB2_1
.LBB2_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #20]
	cmp	r0, #202
	bgt	.LBB2_4
	b	.LBB2_2
.LBB2_2:                                @   in Loop: Header=BB2_1 Depth=1
	ldr	r2, [sp, #20]
	ldr	r0, .LCPI2_0
.LPC2_0:
	add	r0, pc
	ldr.w	r1, [r0, r2, lsl #2]
	ldr	r0, .LCPI2_1
.LPC2_1:
	add	r0, pc
	ldr.w	r0, [r0, r2, lsl #2]
	add.w	r0, r0, r0, lsl #1
	add	r0, r1
	sub.w	r0, r0, r1, asr #2
	ldr	r1, .LCPI2_2
.LPC2_2:
	add	r1, pc
	str.w	r0, [r1, r2, lsl #2]
	b	.LBB2_3
.LBB2_3:                                @   in Loop: Header=BB2_1 Depth=1
	ldr	r0, [sp, #20]
	adds	r0, #1
	str	r0, [sp, #20]
	b	.LBB2_1
.LBB2_4:
	movs	r0, #0
	str	r0, [sp, #16]
	b	.LBB2_5
.LBB2_5:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #16]
	cmp	r0, #202
	bgt	.LBB2_8
	b	.LBB2_6
.LBB2_6:                                @   in Loop: Header=BB2_5 Depth=1
	ldr	r0, [sp, #16]
	lsls	r2, r0, #1
	ldr	r1, .LCPI2_3
.LPC2_3:
	add	r1, pc
	ldrh	r0, [r1, r2]
	ldr	r3, .LCPI2_4
.LPC2_4:
	add	r3, pc
	ldrh	r3, [r3, r2]
	mul	r0, r3, r0
	adds	r0, #5
	strh	r0, [r1, r2]
	b	.LBB2_7
.LBB2_7:                                @   in Loop: Header=BB2_5 Depth=1
	ldr	r0, [sp, #16]
	adds	r0, #1
	str	r0, [sp, #16]
	b	.LBB2_5
.LBB2_8:
	movs	r0, #0
	str	r0, [sp, #12]
	b	.LBB2_9
.LBB2_9:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #12]
	cmp	r0, #202
	bgt	.LBB2_12
	b	.LBB2_10
.LBB2_10:                               @   in Loop: Header=BB2_9 Depth=1
	ldr	r2, [sp, #12]
	ldr	r1, .LCPI2_5
.LPC2_5:
	add	r1, pc
	ldrb	r0, [r1, r2]
	ldr	r3, .LCPI2_6
.LPC2_6:
	add	r3, pc
	ldrb	r3, [r3, r2]
	add	r0, r3
	strb	r0, [r1, r2]
	b	.LBB2_11
.LBB2_11:                               @   in Loop: Header=BB2_9 Depth=1
	ldr	r0, [sp, #12]
	adds	r0, #1
	str	r0, [sp, #12]
	b	.LBB2_9
.LBB2_12:
	movs	r0, #0
	str	r0, [sp, #8]
	b	.LBB2_13
.LBB2_13:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #8]
	cmp	r0, #202
	bgt	.LBB2_16
	b	.LBB2_14
.LBB2_14:                               @   in Loop: Header=BB2_13 Depth=1
	ldr.w	r12, [sp, #8]
	ldr	r3, .LCPI2_7
.LPC2_7:
	add	r3, pc
	add.w	r1, r3, r12, lsl #3
	ldr.w	lr, [r1, #4]
	ldr.w	r4, [r3, r12, lsl #3]
	movs	r0, #3
	umull	r2, r0, r4, r0
	add.w	r5, lr, lr, lsl #1
	add	r0, r5
	lsr.w	r4, r4, #5
	orr.w	r4, r4, lr, lsl #27
	adds	r2, r2, r4
	adc.w	r0, r0, lr, asr #5
	str.w	r2, [r3, r12, lsl #3]
	str	r0, [r1, #4]
	b	.LBB2_15
.LBB2_15:                               @   in Loop: Header=BB2_13 Depth=1
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
	b	.LBB2_13
.LBB2_16:
	movs	r0, #0
	str	r0, [sp, #4]
	b	.LBB2_17
.LBB2_17:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #4]
	cmp	r0, #202
	bgt	.LBB2_20
	b	.LBB2_18
.LBB2_18:                               @   in Loop: Header=BB2_17 Depth=1
	ldr	r2, [sp, #4]
	ldr	r0, .LCPI2_8
.LPC2_8:
	add	r0, pc
	add.w	r0, r0, r2, lsl #2
	vldr	s2, [r0]
	ldr	r1, .LCPI2_9
.LPC2_9:
	add	r1, pc
	add.w	r1, r1, r2, lsl #2
	vldr	s4, [r1]
	vmov.f32	s0, #1.500000e+00
	vmla.f32	s0, s2, s4
	vstr	s0, [r0]
	b	.LBB2_19
.LBB2_19:                               @   in Loop: Header=BB2_17 Depth=1
	ldr	r0, [sp, #4]
	adds	r0, #1
	str	r0, [sp, #4]
	b	.LBB2_17
.LBB2_20:
	movs	r0, #0
	str	r0, [sp]
	b	.LBB2_21
.LBB2_21:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp]
	cmp	r0, #202
	bgt	.LBB2_24
	b	.LBB2_22
.LBB2_22:                               @   in Loop: Header=BB2_21 Depth=1
	ldr	r1, [sp]
	ldr	r0, .LCPI2_10
.LPC2_10:
	add	r0, pc
	add.w	r0, r0, r1, lsl #3
	vldr	d17, [r0]
	vmov.f64	d16, #-4.000000e+00
	vdiv.f64	d16, d17, d16
	vmov.f64	d18, #5.000000e-01
	vmla.f64	d16, d17, d18
	vstr	d16, [r0]
	b	.LBB2_23
.LBB2_23:                               @   in Loop: Header=BB2_21 Depth=1
	ldr	r0, [sp]
	adds	r0, #1
	str	r0, [sp]
	b	.LBB2_21
.LBB2_24:
	add	sp, #24
	pop	{r4, r5, r7, pc}
	.p2align	2
@ %bb.25:
.LCPI2_0:
	.long	a-(.LPC2_0+4)
.LCPI2_1:
	.long	b-(.LPC2_1+4)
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
	.save	{r7, lr}
	push	{r7, lr}
	.pad	#24
	sub	sp, #24
	ldr	r0, .LCPI3_0
.LPC3_0:
	add	r0, pc
	mov.w	r2, #812
	str	r2, [sp, #12]                   @ 4-byte Spill
	movs	r3, #0
	str	r3, [sp, #20]                   @ 4-byte Spill
	bl	hash
	bl	print_num
	ldr	r2, [sp, #12]                   @ 4-byte Reload
	ldr	r3, [sp, #20]                   @ 4-byte Reload
	ldr	r0, .LCPI3_1
.LPC3_1:
	add	r0, pc
	bl	hash
	bl	print_num
	ldr	r2, [sp, #12]                   @ 4-byte Reload
	ldr	r3, [sp, #20]                   @ 4-byte Reload
	ldr	r0, .LCPI3_2
.LPC3_2:
	add	r0, pc
	bl	hash
	bl	print_num
	ldr	r3, [sp, #20]                   @ 4-byte Reload
	ldr	r0, .LCPI3_3
.LPC3_3:
	add	r0, pc
	mov.w	r2, #406
	str	r2, [sp, #4]                    @ 4-byte Spill
	bl	hash
	bl	print_num
	ldr	r2, [sp, #4]                    @ 4-byte Reload
	ldr	r3, [sp, #20]                   @ 4-byte Reload
	ldr	r0, .LCPI3_4
.LPC3_4:
	add	r0, pc
	bl	hash
	bl	print_num
	ldr	r3, [sp, #20]                   @ 4-byte Reload
	ldr	r0, .LCPI3_5
.LPC3_5:
	add	r0, pc
	movs	r2, #203
	str	r2, [sp, #8]                    @ 4-byte Spill
	bl	hash
	bl	print_num
	ldr	r2, [sp, #8]                    @ 4-byte Reload
	ldr	r3, [sp, #20]                   @ 4-byte Reload
	ldr	r0, .LCPI3_6
.LPC3_6:
	add	r0, pc
	bl	hash
	bl	print_num
	ldr	r3, [sp, #20]                   @ 4-byte Reload
	ldr	r0, .LCPI3_7
.LPC3_7:
	add	r0, pc
	mov.w	r2, #1624
	str	r2, [sp, #16]                   @ 4-byte Spill
	bl	hash
	bl	print_num
	ldr	r2, [sp, #12]                   @ 4-byte Reload
	ldr	r3, [sp, #20]                   @ 4-byte Reload
	ldr	r0, .LCPI3_8
.LPC3_8:
	add	r0, pc
	bl	hash
	bl	print_num
	ldr	r2, [sp, #12]                   @ 4-byte Reload
	ldr	r3, [sp, #20]                   @ 4-byte Reload
	ldr	r0, .LCPI3_9
.LPC3_9:
	add	r0, pc
	bl	hash
	bl	print_num
	ldr	r2, [sp, #16]                   @ 4-byte Reload
	ldr	r3, [sp, #20]                   @ 4-byte Reload
	ldr	r0, .LCPI3_10
.LPC3_10:
	add	r0, pc
	bl	hash
	bl	print_num
	add	sp, #24
	pop	{r7, pc}
	.p2align	2
@ %bb.1:
.LCPI3_0:
	.long	a-(.LPC3_0+4)
.LCPI3_1:
	.long	b-(.LPC3_1+4)
.LCPI3_2:
	.long	c-(.LPC3_2+4)
.LCPI3_3:
	.long	s-(.LPC3_3+4)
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
	.pad	#44
	sub	sp, #44
	movs	r0, #0
	str	r0, [sp, #40]
	b	.LBB4_1
.LBB4_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #40]
	cmp	r0, #202
	bgt	.LBB4_4
	b	.LBB4_2
.LBB4_2:                                @   in Loop: Header=BB4_1 Depth=1
	ldr	r2, [sp, #40]
	ldr	r0, .LCPI4_0
.LPC4_0:
	add	r0, pc
	ldr.w	r0, [r0, r2, lsl #2]
	movw	r1, #65295
	ands	r0, r1
	ldr	r1, .LCPI4_1
.LPC4_1:
	add	r1, pc
	ldr.w	r1, [r1, r2, lsl #2]
	eor	r1, r1, #85
	orrs	r0, r1
	ldr	r1, .LCPI4_2
.LPC4_2:
	add	r1, pc
	str.w	r0, [r1, r2, lsl #2]
	b	.LBB4_3
.LBB4_3:                                @   in Loop: Header=BB4_1 Depth=1
	ldr	r0, [sp, #40]
	adds	r0, #1
	str	r0, [sp, #40]
	b	.LBB4_1
.LBB4_4:
	movs	r0, #0
	str	r0, [sp, #36]
	b	.LBB4_5
.LBB4_5:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #36]
	cmp	r0, #202
	bgt	.LBB4_11
	b	.LBB4_6
.LBB4_6:                                @   in Loop: Header=BB4_5 Depth=1
	ldr	r2, [sp, #36]
	ldr	r0, .LCPI4_3
.LPC4_3:
	add	r0, pc
	ldr.w	r0, [r0, r2, lsl #2]
	ldr	r1, .LCPI4_4
.LPC4_4:
	add	r1, pc
	ldr.w	r1, [r1, r2, lsl #2]
	cmp	r0, r1
	ble	.LBB4_8
	b	.LBB4_7
.LBB4_7:                                @   in Loop: Header=BB4_5 Depth=1
	ldr	r1, [sp, #36]
	ldr	r0, .LCPI4_5
.LPC4_5:
	add	r0, pc
	ldr.w	r0, [r0, r1, lsl #2]
	str	r0, [sp, #16]                   @ 4-byte Spill
	b	.LBB4_9
.LBB4_8:                                @   in Loop: Header=BB4_5 Depth=1
	ldr	r1, [sp, #36]
	ldr	r0, .LCPI4_6
.LPC4_6:
	add	r0, pc
	ldr.w	r0, [r0, r1, lsl #2]
	str	r0, [sp, #16]                   @ 4-byte Spill
	b	.LBB4_9
.LBB4_9:                                @   in Loop: Header=BB4_5 Depth=1
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	ldr	r2, [sp, #36]
	ldr	r1, .LCPI4_7
.LPC4_7:
	add	r1, pc
	str.w	r0, [r1, r2, lsl #2]
	b	.LBB4_10
.LBB4_10:                               @   in Loop: Header=BB4_5 Depth=1
	ldr	r0, [sp, #36]
	adds	r0, #1
	str	r0, [sp, #36]
	b	.LBB4_5
.LBB4_11:
	movs	r0, #0
	str	r0, [sp, #32]
	b	.LBB4_12
.LBB4_12:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #32]
	cmp	r0, #202
	bgt	.LBB4_18
	b	.LBB4_13
.LBB4_13:                               @   in Loop: Header=BB4_12 Depth=1
	ldr	r1, [sp, #32]
	ldr	r0, .LCPI4_8
.LPC4_8:
	add	r0, pc
	ldr.w	r0, [r0, r1, lsl #2]
	cmp.w	r0, #-1
	bgt	.LBB4_15
	b	.LBB4_14
.LBB4_14:                               @   in Loop: Header=BB4_12 Depth=1
	ldr	r1, [sp, #32]
	ldr	r0, .LCPI4_9
.LPC4_9:
	add	r0, pc
	ldr.w	r0, [r0, r1, lsl #2]
	rsbs	r0, r0, #0
	str	r0, [sp, #12]                   @ 4-byte Spill
	b	.LBB4_16
.LBB4_15:                               @   in Loop: Header=BB4_12 Depth=1
	ldr	r1, [sp, #32]
	ldr	r0, .LCPI4_10
.LPC4_10:
	add	r0, pc
	ldr.w	r0, [r0, r1, lsl #2]
	str	r0, [sp, #12]                   @ 4-byte Spill
	b	.LBB4_16
.LBB4_16:                               @   in Loop: Header=BB4_12 Depth=1
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	ldr	r2, [sp, #32]
	ldr	r1, .LCPI4_11
.LPC4_11:
	add	r1, pc
	str.w	r0, [r1, r2, lsl #2]
	b	.LBB4_17
.LBB4_17:                               @   in Loop: Header=BB4_12 Depth=1
	ldr	r0, [sp, #32]
	adds	r0, #1
	str	r0, [sp, #32]
	b	.LBB4_12
.LBB4_18:
	movs	r0, #0
	str	r0, [sp, #28]
	b	.LBB4_19
.LBB4_19:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #28]
	cmp	r0, #202
	bgt	.LBB4_25
	b	.LBB4_20
.LBB4_20:                               @   in Loop: Header=BB4_19 Depth=1
	ldr	r2, [sp, #28]
	ldr	r0, .LCPI4_12
.LPC4_12:
	add	r0, pc
	ldrb	r0, [r0, r2]
	ldr	r1, .LCPI4_13
.LPC4_13:
	add	r1, pc
	ldrb	r1, [r1, r2]
	cmp	r0, r1
	ble	.LBB4_22
	b	.LBB4_21
.LBB4_21:                               @   in Loop: Header=BB4_19 Depth=1
	ldr	r2, [sp, #28]
	ldr	r0, .LCPI4_14
.LPC4_14:
	add	r0, pc
	ldrb	r0, [r0, r2]
	ldr	r1, .LCPI4_15
.LPC4_15:
	add	r1, pc
	ldrb	r1, [r1, r2]
	subs	r0, r0, r1
	str	r0, [sp, #8]                    @ 4-byte Spill
	b	.LBB4_23
.LBB4_22:                               @   in Loop: Header=BB4_19 Depth=1
	ldr	r2, [sp, #28]
	ldr	r0, .LCPI4_16
.LPC4_16:
	add	r0, pc
	ldrb	r0, [r0, r2]
	ldr	r1, .LCPI4_17
.LPC4_17:
	add	r1, pc
	ldrb	r1, [r1, r2]
	subs	r0, r0, r1
	str	r0, [sp, #8]                    @ 4-byte Spill
	b	.LBB4_23
.LBB4_23:                               @   in Loop: Header=BB4_19 Depth=1
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	ldr	r2, [sp, #28]
	ldr	r1, .LCPI4_18
.LPC4_18:
	add	r1, pc
	strb	r0, [r1, r2]
	b	.LBB4_24
.LBB4_24:                               @   in Loop: Header=BB4_19 Depth=1
	ldr	r0, [sp, #28]
	adds	r0, #1
	str	r0, [sp, #28]
	b	.LBB4_19
.LBB4_25:
	movs	r0, #0
	str	r0, [sp, #24]
	b	.LBB4_26
.LBB4_26:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #24]
	cmp	r0, #202
	bgt	.LBB4_32
	b	.LBB4_27
.LBB4_27:                               @   in Loop: Header=BB4_26 Depth=1
	ldr	r0, [sp, #24]
	lsls	r2, r0, #1
	ldr	r0, .LCPI4_19
.LPC4_19:
	add	r0, pc
	ldrsh	r0, [r0, r2]
	ldr	r1, .LCPI4_20
.LPC4_20:
	add	r1, pc
	ldrsh	r1, [r1, r2]
	cmp	r0, r1
	bne	.LBB4_29
	b	.LBB4_28
.LBB4_28:                               @   in Loop: Header=BB4_26 Depth=1
	movs	r0, #1
	str	r0, [sp, #4]                    @ 4-byte Spill
	b	.LBB4_30
.LBB4_29:                               @   in Loop: Header=BB4_26 Depth=1
	ldr	r1, [sp, #24]
	ldr	r0, .LCPI4_21
.LPC4_21:
	add	r0, pc
	ldrsh.w	r0, [r0, r1, lsl #1]
	lsls	r0, r0, #1
	str	r0, [sp, #4]                    @ 4-byte Spill
	b	.LBB4_30
.LBB4_30:                               @   in Loop: Header=BB4_26 Depth=1
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	ldr	r2, [sp, #24]
	ldr	r1, .LCPI4_22
.LPC4_22:
	add	r1, pc
	strh.w	r0, [r1, r2, lsl #1]
	b	.LBB4_31
.LBB4_31:                               @   in Loop: Header=BB4_26 Depth=1
	ldr	r0, [sp, #24]
	adds	r0, #1
	str	r0, [sp, #24]
	b	.LBB4_26
.LBB4_32:
	movs	r0, #0
	str	r0, [sp, #20]
	b	.LBB4_33
.LBB4_33:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #20]
	cmp	r0, #202
	bgt	.LBB4_39
	b	.LBB4_34
.LBB4_34:                               @   in Loop: Header=BB4_33 Depth=1
	ldr	r1, [sp, #20]
	ldr	r0, .LCPI4_23
.LPC4_23:
	add	r0, pc
	add.w	r0, r0, r1, lsl #2
	vldr	s0, [r0]
	ldr	r0, .LCPI4_24
.LPC4_24:
	add	r0, pc
	add.w	r0, r0, r1, lsl #2
	vldr	s2, [r0]
	vcmp.f32	s0, s2
	vmrs	APSR_nzcv, fpscr
	bpl	.LBB4_36
	b	.LBB4_35
.LBB4_35:                               @   in Loop: Header=BB4_33 Depth=1
	ldr	r1, [sp, #20]
	ldr	r0, .LCPI4_25
.LPC4_25:
	add	r0, pc
	add.w	r0, r0, r1, lsl #2
	vldr	s0, [r0]
	vstr	s0, [sp]                        @ 4-byte Spill
	b	.LBB4_37
.LBB4_36:                               @   in Loop: Header=BB4_33 Depth=1
	ldr	r1, [sp, #20]
	ldr	r0, .LCPI4_26
.LPC4_26:
	add	r0, pc
	add.w	r0, r0, r1, lsl #2
	vldr	s0, [r0]
	vstr	s0, [sp]                        @ 4-byte Spill
	b	.LBB4_37
.LBB4_37:                               @   in Loop: Header=BB4_33 Depth=1
	vldr	s0, [sp]                        @ 4-byte Reload
	ldr	r1, [sp, #20]
	ldr	r0, .LCPI4_27
.LPC4_27:
	add	r0, pc
	add.w	r0, r0, r1, lsl #2
	vstr	s0, [r0]
	b	.LBB4_38
.LBB4_38:                               @   in Loop: Header=BB4_33 Depth=1
	ldr	r0, [sp, #20]
	adds	r0, #1
	str	r0, [sp, #20]
	b	.LBB4_33
.LBB4_39:
	add	sp, #44
	bx	lr
	.p2align	2
@ %bb.40:
.LCPI4_0:
	.long	a-(.LPC4_0+4)
.LCPI4_1:
	.long	b-(.LPC4_1+4)
.LCPI4_2:
	.long	c-(.LPC4_2+4)
.LCPI4_3:
	.long	a-(.LPC4_3+4)
.LCPI4_4:
	.long	b-(.LPC4_4+4)
.LCPI4_5:
	.long	a-(.LPC4_5+4)
.LCPI4_6:
	.long	b-(.LPC4_6+4)
.LCPI4_7:
	.long	a-(.LPC4_7+4)
.LCPI4_8:
	.long	b-(.LPC4_8+4)
.LCPI4_9:
	.long	b-(.LPC4_9+4)
.LCPI4_10:
	.long	b-(.LPC4_10+4)
.LCPI4_11:
	.long	b-(.LPC4_11+4)
.LCPI4_12:
	.long	u-(.LPC4_12+4)
.LCPI4_13:
	.long	w-(.LPC4_13+4)
.LCPI4_14:
	.long	u-(.LPC4_14+4)
.LCPI4_15:
	.long	w-(.LPC4_15+4)
.LCPI4_16:
	.long	w-(.LPC4_16+4)
.LCPI4_17:
	.long	u-(.LPC4_17+4)
.LCPI4_18:
	.long	u-(.LPC4_18+4)
.LCPI4_19:
	.long	t-(.LPC4_19+4)
.LCPI4_20:
	.long	s-(.LPC4_20+4)
.LCPI4_21:
	.long	t-(.LPC4_21+4)
.LCPI4_22:
	.long	t-(.LPC4_22+4)
.LCPI4_23:
	.long	f-(.LPC4_23+4)
.LCPI4_24:
	.long	g-(.LPC4_24+4)
.LCPI4_25:
	.long	g-(.LPC4_25+4)
.LCPI4_26:
	.long	f-(.LPC4_26+4)
.LCPI4_27:
	.long	f-(.LPC4_27+4)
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
	.pad	#28
	sub	sp, #28
	movs	r0, #0
	str	r0, [sp, #24]
	b	.LBB5_1
.LBB5_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #24]
	cmp	r0, #202
	bgt	.LBB5_4
	b	.LBB5_2
.LBB5_2:                                @   in Loop: Header=BB5_1 Depth=1
	ldr	r2, [sp, #24]
	lsls	r3, r2, #1
	ldr	r0, .LCPI5_0
.LPC5_0:
	add	r0, pc
	ldrsh	r0, [r0, r3]
	ldr	r1, .LCPI5_1
.LPC5_1:
	add	r1, pc
	ldrsh	r1, [r1, r3]
	mul	r0, r1, r0
	ldr	r1, .LCPI5_2
.LPC5_2:
	add	r1, pc
	str.w	r0, [r1, r2, lsl #2]
	b	.LBB5_3
.LBB5_3:                                @   in Loop: Header=BB5_1 Depth=1
	ldr	r0, [sp, #24]
	adds	r0, #1
	str	r0, [sp, #24]
	b	.LBB5_1
.LBB5_4:
	movs	r0, #0
	str	r0, [sp, #20]
	b	.LBB5_5
.LBB5_5:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #20]
	cmp	r0, #202
	bgt	.LBB5_8
	b	.LBB5_6
.LBB5_6:                                @   in Loop: Header=BB5_5 Depth=1
	ldr	r2, [sp, #20]
	ldr	r0, .LCPI5_3
.LPC5_3:
	add	r0, pc
	ldrb	r0, [r0, r2]
	ldr	r1, .LCPI5_4
.LPC5_4:
	add	r1, pc
	ldrb	r1, [r1, r2]
	add	r0, r1
	ldr	r1, .LCPI5_5
.LPC5_5:
	add	r1, pc
	strh.w	r0, [r1, r2, lsl #1]
	b	.LBB5_7
.LBB5_7:                                @   in Loop: Header=BB5_5 Depth=1
	ldr	r0, [sp, #20]
	adds	r0, #1
	str	r0, [sp, #20]
	b	.LBB5_5
.LBB5_8:
	movs	r0, #0
	str	r0, [sp, #16]
	b	.LBB5_9
.LBB5_9:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #16]
	cmp	r0, #202
	bgt	.LBB5_12
	b	.LBB5_10
.LBB5_10:                               @   in Loop: Header=BB5_9 Depth=1
	ldr.w	r12, [sp, #16]
	ldr	r0, .LCPI5_6
.LPC5_6:
	add	r0, pc
	ldr.w	r0, [r0, r12, lsl #2]
	ldr	r1, .LCPI5_7
.LPC5_7:
	add	r1, pc
	ldr.w	r1, [r1, r12, lsl #2]
	smull	r2, r0, r0, r1
	ldr	r3, .LCPI5_8
.LPC5_8:
	add	r3, pc
	add.w	r1, r3, r12, lsl #3
	str.w	r2, [r3, r12, lsl #3]
	str	r0, [r1, #4]
	b	.LBB5_11
.LBB5_11:                               @   in Loop: Header=BB5_9 Depth=1
	ldr	r0, [sp, #16]
	adds	r0, #1
	str	r0, [sp, #16]
	b	.LBB5_9
.LBB5_12:
	movs	r0, #0
	str	r0, [sp, #12]
	b	.LBB5_13
.LBB5_13:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #12]
	cmp	r0, #202
	bgt	.LBB5_16
	b	.LBB5_14
.LBB5_14:                               @   in Loop: Header=BB5_13 Depth=1
	ldr	r1, [sp, #12]
	ldr	r0, .LCPI5_9
.LPC5_9:
	add	r0, pc
	add.w	r0, r0, r1, lsl #2
	vldr	s0, [r0]
	vcvt.f64.f32	d16, s0
	ldr	r0, .LCPI5_10
.LPC5_10:
	add	r0, pc
	add.w	r0, r0, r1, lsl #3
	vstr	d16, [r0]
	b	.LBB5_15
.LBB5_15:                               @   in Loop: Header=BB5_13 Depth=1
	ldr	r0, [sp, #12]
	adds	r0, #1
	str	r0, [sp, #12]
	b	.LBB5_13
.LBB5_16:
	movs	r0, #0
	str	r0, [sp, #8]
	b	.LBB5_17
.LBB5_17:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #8]
	cmp	r0, #202
	bgt	.LBB5_20
	b	.LBB5_18
.LBB5_18:                               @   in Loop: Header=BB5_17 Depth=1
	ldr	r2, [sp, #8]
	ldr	r0, .LCPI5_11
.LPC5_11:
	add	r0, pc
	add.w	r0, r0, r2, lsl #2
	vldr	s0, [r0]
	vcvt.s32.f32	s0, s0
	vmov	r0, s0
	ldr	r1, .LCPI5_12
.LPC5_12:
	add	r1, pc
	str.w	r0, [r1, r2, lsl #2]
	b	.LBB5_19
.LBB5_19:                               @   in Loop: Header=BB5_17 Depth=1
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
	b	.LBB5_17
.LBB5_20:
	movs	r0, #0
	str	r0, [sp, #4]
	b	.LBB5_21
.LBB5_21:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #4]
	cmp	r0, #202
	bgt	.LBB5_24
	b	.LBB5_22
.LBB5_22:                               @   in Loop: Header=BB5_21 Depth=1
	ldr	r1, [sp, #4]
	ldr	r0, .LCPI5_13
.LPC5_13:
	add	r0, pc
	add.w	r0, r0, r1, lsl #2
	vldr	s0, [r0]
	vcvt.f32.s32	s0, s0
	ldr	r0, .LCPI5_14
.LPC5_14:
	add	r0, pc
	add.w	r0, r0, r1, lsl #2
	vstr	s0, [r0]
	b	.LBB5_23
.LBB5_23:                               @   in Loop: Header=BB5_21 Depth=1
	ldr	r0, [sp, #4]
	adds	r0, #1
	str	r0, [sp, #4]
	b	.LBB5_21
.LBB5_24:
	movs	r0, #0
	str	r0, [sp]
	b	.LBB5_25
.LBB5_25:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp]
	cmp	r0, #202
	bgt	.LBB5_28
	b	.LBB5_26
.LBB5_26:                               @   in Loop: Header=BB5_25 Depth=1
	ldr	r2, [sp]
	ldr	r0, .LCPI5_15
.LPC5_15:
	add	r0, pc
	ldr.w	r0, [r0, r2, lsl #2]
	lsrs	r0, r0, #4
	ldr	r1, .LCPI5_16
.LPC5_16:
	add	r1, pc
	strb	r0, [r1, r2]
	b	.LBB5_27
.LBB5_27:                               @   in Loop: Header=BB5_25 Depth=1
	ldr	r0, [sp]
	adds	r0, #1
	str	r0, [sp]
	b	.LBB5_25
.LBB5_28:
	add	sp, #28
	bx	lr
	.p2align	2
@ %bb.29:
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
	.long	s-(.LPC5_5+4)
.LCPI5_6:
	.long	a-(.LPC5_6+4)
.LCPI5_7:
	.long	b-(.LPC5_7+4)
.LCPI5_8:
	.long	l-(.LPC5_8+4)
.LCPI5_9:
	.long	f-(.LPC5_9+4)
.LCPI5_10:
	.long	d-(.LPC5_10+4)
.LCPI5_11:
	.long	g-(.LPC5_11+4)
.LCPI5_12:
	.long	a-(.LPC5_12+4)
.LCPI5_13:
	.long	b-(.LPC5_13+4)
.LCPI5_14:
	.long	g-(.LPC5_14+4)
.LCPI5_15:
	.long	c-(.LPC5_15+4)
.LCPI5_16:
	.long	u-(.LPC5_16+4)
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
	.save	{r7, lr}
	push	{r7, lr}
	.pad	#72
	sub	sp, #72
	movs	r0, #0
	str	r0, [sp, #68]
	str	r0, [sp, #64]
	movs	r1, #1
	movt	r1, #32768
	str	r1, [sp, #60]
	mvn	r1, #-2147483648
	str	r1, [sp, #56]
	str	r0, [sp, #52]
	strb.w	r0, [sp, #51]
	str	r0, [sp, #44]
	str	r0, [sp, #40]
	b	.LBB6_1
.LBB6_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #40]
	cmp	r0, #202
	bgt	.LBB6_10
	b	.LBB6_2
.LBB6_2:                                @   in Loop: Header=BB6_1 Depth=1
	ldr	r1, [sp, #40]
	ldr	r0, .LCPI6_0
.LPC6_0:
	add	r0, pc
	ldr.w	r3, [r0, r1, lsl #2]
	ldr	r2, [sp, #64]
	ldr	r1, [sp, #68]
	adds	r2, r2, r3
	adc.w	r1, r1, r3, asr #31
	str	r2, [sp, #64]
	str	r1, [sp, #68]
	ldr	r1, [sp, #40]
	ldr.w	r0, [r0, r1, lsl #2]
	ldr	r1, [sp, #60]
	cmp	r0, r1
	ble	.LBB6_4
	b	.LBB6_3
.LBB6_3:                                @   in Loop: Header=BB6_1 Depth=1
	ldr	r1, [sp, #40]
	ldr	r0, .LCPI6_1
.LPC6_1:
	add	r0, pc
	ldr.w	r0, [r0, r1, lsl #2]
	str	r0, [sp, #16]                   @ 4-byte Spill
	b	.LBB6_5
.LBB6_4:                                @   in Loop: Header=BB6_1 Depth=1
	ldr	r0, [sp, #60]
	str	r0, [sp, #16]                   @ 4-byte Spill
	b	.LBB6_5
.LBB6_5:                                @   in Loop: Header=BB6_1 Depth=1
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	str	r0, [sp, #60]
	ldr	r1, [sp, #40]
	ldr	r0, .LCPI6_2
.LPC6_2:
	add	r0, pc
	ldr.w	r0, [r0, r1, lsl #2]
	ldr	r1, [sp, #56]
	cmp	r0, r1
	bge	.LBB6_7
	b	.LBB6_6
.LBB6_6:                                @   in Loop: Header=BB6_1 Depth=1
	ldr	r1, [sp, #40]
	ldr	r0, .LCPI6_3
.LPC6_3:
	add	r0, pc
	ldr.w	r0, [r0, r1, lsl #2]
	str	r0, [sp, #12]                   @ 4-byte Spill
	b	.LBB6_8
.LBB6_7:                                @   in Loop: Header=BB6_1 Depth=1
	ldr	r0, [sp, #56]
	str	r0, [sp, #12]                   @ 4-byte Spill
	b	.LBB6_8
.LBB6_8:                                @   in Loop: Header=BB6_1 Depth=1
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	str	r0, [sp, #56]
	b	.LBB6_9
.LBB6_9:                                @   in Loop: Header=BB6_1 Depth=1
	ldr	r0, [sp, #40]
	adds	r0, #1
	str	r0, [sp, #40]
	b	.LBB6_1
.LBB6_10:
	movs	r0, #0
	str	r0, [sp, #36]
	b	.LBB6_11
.LBB6_11:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #36]
	cmp	r0, #202
	bgt	.LBB6_17
	b	.LBB6_12
.LBB6_12:                               @   in Loop: Header=BB6_11 Depth=1
	ldr	r1, [sp, #36]
	ldr	r0, .LCPI6_4
.LPC6_4:
	add	r0, pc
	ldrb	r2, [r0, r1]
	ldr	r1, [sp, #52]
	add	r1, r2
	str	r1, [sp, #52]
	ldr	r1, [sp, #36]
	ldrb	r0, [r0, r1]
	ldrb.w	r1, [sp, #51]
	cmp	r0, r1
	ble	.LBB6_14
	b	.LBB6_13
.LBB6_13:                               @   in Loop: Header=BB6_11 Depth=1
	ldr	r1, [sp, #36]
	ldr	r0, .LCPI6_5
.LPC6_5:
	add	r0, pc
	ldrb	r0, [r0, r1]
	str	r0, [sp, #8]                    @ 4-byte Spill
	b	.LBB6_15
.LBB6_14:                               @   in Loop: Header=BB6_11 Depth=1
	ldrb.w	r0, [sp, #51]
	str	r0, [sp, #8]                    @ 4-byte Spill
	b	.LBB6_15
.LBB6_15:                               @   in Loop: Header=BB6_11 Depth=1
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	strb.w	r0, [sp, #51]
	b	.LBB6_16
.LBB6_16:                               @   in Loop: Header=BB6_11 Depth=1
	ldr	r0, [sp, #36]
	adds	r0, #1
	str	r0, [sp, #36]
	b	.LBB6_11
.LBB6_17:
	movs	r0, #0
	str	r0, [sp, #32]
	b	.LBB6_18
.LBB6_18:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #32]
	cmp	r0, #202
	bgt	.LBB6_21
	b	.LBB6_19
.LBB6_19:                               @   in Loop: Header=BB6_18 Depth=1
	ldr	r1, [sp, #32]
	ldr	r0, .LCPI6_6
.LPC6_6:
	add	r0, pc
	add.w	r0, r0, r1, lsl #2
	vldr	s2, [r0]
	ldr	r0, .LCPI6_7
.LPC6_7:
	add	r0, pc
	add.w	r0, r0, r1, lsl #2
	vldr	s4, [r0]
	vldr	s0, [sp, #44]
	vmla.f32	s0, s2, s4
	vstr	s0, [sp, #44]
	b	.LBB6_20
.LBB6_20:                               @   in Loop: Header=BB6_18 Depth=1
	ldr	r0, [sp, #32]
	adds	r0, #1
	str	r0, [sp, #32]
	b	.LBB6_18
.LBB6_21:
	movs	r0, #0
	str	r0, [sp, #28]
	str	r0, [sp, #24]
	b	.LBB6_22
.LBB6_22:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #24]
	cmp	r0, #202
	bgt	.LBB6_25
	b	.LBB6_23
.LBB6_23:                               @   in Loop: Header=BB6_22 Depth=1
	ldr	r1, [sp, #24]
	ldr	r0, .LCPI6_8
.LPC6_8:
	add	r0, pc
	ldr.w	r2, [r0, r1, lsl #2]
	ldr	r0, .LCPI6_9
.LPC6_9:
	add	r0, pc
	ldr.w	r3, [r0, r1, lsl #2]
	ldr	r0, [sp, #28]
	adds	r1, r0, #1
	cmp	r2, r3
	it	eq
	moveq	r0, r1
	str	r0, [sp, #28]
	b	.LBB6_24
.LBB6_24:                               @   in Loop: Header=BB6_22 Depth=1
	ldr	r0, [sp, #24]
	adds	r0, #1
	str	r0, [sp, #24]
	b	.LBB6_22
.LBB6_25:
	ldr	r0, [sp, #64]
	ldr	r1, [sp, #68]
	bl	print_num
	ldr	r0, [sp, #60]
	asrs	r1, r0, #31
	bl	print_num
	ldr	r0, [sp, #56]
	asrs	r1, r0, #31
	bl	print_num
	ldr	r0, [sp, #52]
	movs	r1, #0
	str	r1, [sp, #4]                    @ 4-byte Spill
	bl	print_num
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	ldrb.w	r0, [sp, #51]
	bl	print_num
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	ldr	r0, [sp, #44]
	str	r0, [sp, #20]
	ldr	r0, [sp, #20]
	bl	print_num
	ldr	r0, [sp, #28]
	asrs	r1, r0, #31
	bl	print_num
	add	sp, #72
	pop	{r7, pc}
	.p2align	2
@ %bb.26:
.LCPI6_0:
	.long	a-(.LPC6_0+4)
.LCPI6_1:
	.long	a-(.LPC6_1+4)
.LCPI6_2:
	.long	b-(.LPC6_2+4)
.LCPI6_3:
	.long	b-(.LPC6_3+4)
.LCPI6_4:
	.long	u-(.LPC6_4+4)
.LCPI6_5:
	.long	u-(.LPC6_5+4)
.LCPI6_6:
	.long	f-(.LPC6_6+4)
.LCPI6_7:
	.long	g-(.LPC6_7+4)
.LCPI6_8:
	.long	a-(.LPC6_8+4)
.LCPI6_9:
	.long	c-(.LPC6_9+4)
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
	.pad	#20
	sub	sp, #20
	movs	r0, #0
	str	r0, [sp, #16]
	b	.LBB7_1
.LBB7_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #16]
	cmp	r0, #100
	bgt	.LBB7_4
	b	.LBB7_2
.LBB7_2:                                @   in Loop: Header=BB7_1 Depth=1
	ldr	r0, [sp, #16]
	ldr	r1, .LCPI7_0
.LPC7_0:
	add	r1, pc
	ldr.w	r0, [r1, r0, lsl #2]
	str	r0, [sp, #12]
	ldr	r2, [sp, #16]
	rsb.w	r0, r2, #202
	ldr.w	r0, [r1, r0, lsl #2]
	str.w	r0, [r1, r2, lsl #2]
	ldr	r0, [sp, #12]
	ldr	r2, [sp, #16]
	rsb.w	r2, r2, #202
	str.w	r0, [r1, r2, lsl #2]
	b	.LBB7_3
.LBB7_3:                                @   in Loop: Header=BB7_1 Depth=1
	ldr	r0, [sp, #16]
	adds	r0, #1
	str	r0, [sp, #16]
	b	.LBB7_1
.LBB7_4:
	movs	r0, #0
	str	r0, [sp, #8]
	b	.LBB7_5
.LBB7_5:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #8]
	cmp	r0, #100
	bgt	.LBB7_8
	b	.LBB7_6
.LBB7_6:                                @   in Loop: Header=BB7_5 Depth=1
	ldr	r0, [sp, #8]
	ldr	r1, .LCPI7_1
.LPC7_1:
	add	r1, pc
	ldrb	r0, [r1, r0]
	strb.w	r0, [sp, #7]
	ldr	r2, [sp, #8]
	subs	r0, r1, r2
	ldrb.w	r0, [r0, #202]
	strb	r0, [r1, r2]
	ldrb.w	r0, [sp, #7]
	ldr	r2, [sp, #8]
	subs	r1, r1, r2
	strb.w	r0, [r1, #202]
	b	.LBB7_7
.LBB7_7:                                @   in Loop: Header=BB7_5 Depth=1
	ldr	r0, [sp, #8]
	adds	r0, #1
	str	r0, [sp, #8]
	b	.LBB7_5
.LBB7_8:
	movs	r0, #0
	str	r0, [sp]
	b	.LBB7_9
.LBB7_9:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp]
	cmp	r0, #100
	bgt	.LBB7_12
	b	.LBB7_10
.LBB7_10:                               @   in Loop: Header=BB7_9 Depth=1
	ldr	r2, [sp]
	ldr	r0, .LCPI7_2
.LPC7_2:
	add	r0, pc
	add.w	r1, r0, r2, lsl #3
	ldr.w	r0, [r0, r2, lsl #3]
	ldr	r1, [r1, #4]
	add	r0, r1
	ldr	r1, .LCPI7_3
.LPC7_3:
	add	r1, pc
	str.w	r0, [r1, r2, lsl #2]
	ldr	r2, [sp]
	ldr	r0, .LCPI7_4
.LPC7_4:
	add	r0, pc
	add.w	r1, r0, r2, lsl #2
	ldrh.w	r0, [r0, r2, lsl #2]
	ldrh	r1, [r1, #2]
	subs	r0, r0, r1
	ldr	r1, .LCPI7_5
.LPC7_5:
	add	r1, pc
	strh.w	r0, [r1, r2, lsl #1]
	b	.LBB7_11
.LBB7_11:                               @   in Loop: Header=BB7_9 Depth=1
	ldr	r0, [sp]
	adds	r0, #1
	str	r0, [sp]
	b	.LBB7_9
.LBB7_12:
	add	sp, #20
	bx	lr
	.p2align	2
@ %bb.13:
.LCPI7_0:
	.long	a-(.LPC7_0+4)
.LCPI7_1:
	.long	u-(.LPC7_1+4)
.LCPI7_2:
	.long	a-(.LPC7_2+4)
.LCPI7_3:
	.long	c-(.LPC7_3+4)
.LCPI7_4:
	.long	s-(.LPC7_4+4)
.LCPI7_5:
	.long	t-(.LPC7_5+4)
.Lfunc_end7:
	.size	shuffle, .Lfunc_end7-shuffle
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	1                               @ -- Begin function print_num
	.type	print_num,%function
	.code	16                              @ @print_num
	.thumb_func
print_num:
	.fnstart
@ %bb.0:
	.save	{r7, lr}
	push	{r7, lr}
	.pad	#40
	sub	sp, #40
                                        @ kill: def $r2 killed $r1
                                        @ kill: def $r2 killed $r0
	str	r1, [sp, #36]
	str	r0, [sp, #32]
	movs	r0, #23
	str	r0, [sp, #4]
	ldr	r2, [sp, #4]
	add	r1, sp, #8
	movs	r0, #10
	strb	r0, [r1, r2]
	b	.LBB8_1
.LBB8_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #32]
	ldr	r2, [sp, #36]
	lsrs	r1, r0, #1
	orr.w	r1, r1, r2, lsl #31
	adds.w	r1, r1, r2, lsr #1
	adc	r1, r1, #0
	movw	r2, #52429
	movt	r2, #52428
	umull	r3, r12, r1, r2
	bic	r3, r12, #3
	add.w	r3, r3, r12, lsr #2
	subs	r1, r1, r3
	and	r0, r0, #1
	orr.w	r0, r0, r1, lsl #1
	orr	r0, r0, #48
	ldr	r1, [sp, #4]
	subs	r3, r1, #1
	str	r3, [sp, #4]
	add	r1, sp, #8
	strb	r0, [r1, r3]
	ldr	r1, [sp, #32]
	ldr	r0, [sp, #36]
	lsr.w	r1, r1, #1
	orr.w	r1, r1, r0, lsl #31
	adds.w	r3, r1, r0, lsr #1
	adc	r3, r3, #0
	umull	r12, lr, r3, r2
	bic	r12, lr, #3
	add.w	r12, r12, lr, lsr #2
	sub.w	r3, r3, r12
	subs	r3, r1, r3
	umull	r1, lr, r3, r2
	mov.w	r12, #-858993460
	mla	r3, r3, r12, lr
	lsr.w	r0, r0, #1
	sbc	r0, r0, #0
	mla	r0, r0, r2, r3
	str	r1, [sp, #32]
	str	r0, [sp, #36]
	b	.LBB8_2
.LBB8_2:                                @   in Loop: Header=BB8_1 Depth=1
	ldr	r0, [sp, #32]
	ldr	r1, [sp, #36]
	orrs	r0, r1
	cmp	r0, #0
	bne	.LBB8_1
	b	.LBB8_3
.LBB8_3:
	ldr	r1, [sp, #4]
	add	r0, sp, #8
	add	r0, r1
	rsb.w	r1, r1, #24
	bl	print
	add	sp, #40
	pop	{r7, pc}
.Lfunc_end8:
	.size	print_num, .Lfunc_end8-print_num
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	1                               @ -- Begin function hash
	.type	hash,%function
	.code	16                              @ @hash
	.thumb_func
hash:
	.fnstart
@ %bb.0:
	.pad	#40
	sub	sp, #40
                                        @ kill: def $r1 killed $r3
                                        @ kill: def $r1 killed $r2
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
	movs	r0, #0
	str	r0, [sp, #4]
	str	r0, [sp]
	b	.LBB9_1
.LBB9_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r2, [sp]
	ldr	r0, [sp, #4]
	ldr	r3, [sp, #24]
	ldr	r1, [sp, #28]
	subs	r2, r2, r3
	sbcs	r0, r1
	bhs	.LBB9_4
	b	.LBB9_2
.LBB9_2:                                @   in Loop: Header=BB9_1 Depth=1
	ldr	r1, [sp, #8]
	ldr	r0, [sp, #12]
	ldr	r2, [sp, #20]
	ldr	r3, [sp]
	ldrb	r2, [r2, r3]
	eor.w	r12, r1, r2
	movw	r2, #435
	umull	r1, r3, r12, r2
	add.w	r3, r3, r12, lsl #8
	mla	r0, r0, r2, r3
	str	r1, [sp, #8]
	str	r0, [sp, #12]
	b	.LBB9_3
.LBB9_3:                                @   in Loop: Header=BB9_1 Depth=1
	ldr	r1, [sp]
	ldr	r0, [sp, #4]
	adds	r1, #1
	adc	r0, r0, #0
	str	r1, [sp]
	str	r0, [sp, #4]
	b	.LBB9_1
.LBB9_4:
	ldr	r0, [sp, #8]
	ldr	r1, [sp, #12]
	add	sp, #40
	bx	lr
.Lfunc_end9:
	.size	hash, .Lfunc_end9-hash
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	1                               @ -- Begin function print
	.type	print,%function
	.code	16                              @ @print
	.thumb_func
print:
	.fnstart
@ %bb.0:
	.save	{r7, lr}
	push	{r7, lr}
	.pad	#8
	sub	sp, #8
	str	r0, [sp, #4]
	str	r1, [sp]
	ldr	r2, [sp, #4]
	ldr	r3, [sp]
	movs	r0, #4
	movs	r1, #1
	bl	sys3
	add	sp, #8
	pop	{r7, pc}
.Lfunc_end10:
	.size	print, .Lfunc_end10-print
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	1                               @ -- Begin function sys3
	.type	sys3,%function
	.code	16                              @ @sys3
	.thumb_func
sys3:
	.fnstart
@ %bb.0:
	.save	{r7, lr}
	push	{r7, lr}
	.pad	#32
	sub	sp, #32
	str	r0, [sp, #28]
	str	r1, [sp, #24]
	str	r2, [sp, #20]
	str	r3, [sp, #16]
	ldr	r0, [sp, #28]
	str	r0, [sp, #12]
	ldr	r0, [sp, #24]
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
	add	sp, #32
	pop	{r7, pc}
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

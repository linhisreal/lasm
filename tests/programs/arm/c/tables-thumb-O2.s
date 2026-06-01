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
	.file	"tables.c"
	.globl	small                           @ -- Begin function small
	.p2align	2
	.type	small,%function
	.code	16                              @ @small
	.thumb_func
small:
	.fnstart
@ %bb.0:
	cmp	r0, #7
	itt	hi
	movhi.w	r0, #-1
	bxhi	lr
.LBB0_1:
.LCPI0_8:
	tbb	[pc, r0]
@ %bb.2:
.LJTI0_0:
	.byte	(.LBB0_3-(.LCPI0_8+4))/2
	.byte	(.LBB0_10-(.LCPI0_8+4))/2
	.byte	(.LBB0_6-(.LCPI0_8+4))/2
	.byte	(.LBB0_7-(.LCPI0_8+4))/2
	.byte	(.LBB0_4-(.LCPI0_8+4))/2
	.byte	(.LBB0_11-(.LCPI0_8+4))/2
	.byte	(.LBB0_13-(.LCPI0_8+4))/2
	.byte	(.LBB0_8-(.LCPI0_8+4))/2
	.p2align	1
.LBB0_3:
	ldr	r0, .LCPI0_0
	add.w	r1, r1, r1, lsl #1
.LPC0_0:
	add	r0, pc
	b	.LBB0_5
.LBB0_4:
	ldr	r0, .LCPI0_4
	add.w	r1, r1, r1, lsl #2
.LPC0_4:
	add	r0, pc
.LBB0_5:
	ldr	r0, [r0]
	add	r0, r1
	bx	lr
.LBB0_6:
	ldr	r0, .LCPI0_2
	add.w	r1, r1, r1, lsl #1
.LPC0_2:
	add	r0, pc
	b	.LBB0_14
.LBB0_7:
	ldr	r0, .LCPI0_3
	add.w	r1, r1, r1, lsl #1
.LPC0_3:
	add	r0, pc
	b	.LBB0_9
.LBB0_8:
	ldr	r0, .LCPI0_7
	add.w	r1, r1, r1, lsl #2
.LPC0_7:
	add	r0, pc
.LBB0_9:
	ldr	r0, [r0]
	add	r0, r1
	adds	r0, #9
	bx	lr
.LBB0_10:
	ldr	r0, .LCPI0_1
	add.w	r1, r1, r1, lsl #1
.LPC0_1:
	add	r0, pc
	b	.LBB0_12
.LBB0_11:
	ldr	r0, .LCPI0_5
	add.w	r1, r1, r1, lsl #2
.LPC0_5:
	add	r0, pc
.LBB0_12:
	ldr	r0, [r0]
	add	r0, r1
	adds	r0, #7
	bx	lr
.LBB0_13:
	ldr	r0, .LCPI0_6
	add.w	r1, r1, r1, lsl #2
.LPC0_6:
	add	r0, pc
.LBB0_14:
	ldr	r0, [r0]
	add	r0, r1
	adds	r0, #1
	bx	lr
	.p2align	2
@ %bb.15:
.LCPI0_0:
	.long	bias-(.LPC0_0+4)
.LCPI0_1:
	.long	bias-(.LPC0_1+4)
.LCPI0_2:
	.long	bias-(.LPC0_2+4)
.LCPI0_3:
	.long	bias-(.LPC0_3+4)
.LCPI0_4:
	.long	bias-(.LPC0_4+4)
.LCPI0_5:
	.long	bias-(.LPC0_5+4)
.LCPI0_6:
	.long	bias-(.LPC0_6+4)
.LCPI0_7:
	.long	bias-(.LPC0_7+4)
.Lfunc_end0:
	.size	small, .Lfunc_end0-small
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	medium                          @ -- Begin function medium
	.p2align	2
	.type	medium,%function
	.code	16                              @ @medium
	.thumb_func
medium:
	.fnstart
@ %bb.0:
	cmp	r0, #15
	it	hi
	bxhi	lr
.LBB1_1:
.LCPI1_16:
	tbh	[pc, r0, lsl #1]
@ %bb.2:
.LJTI1_0:
	.short	(.LBB1_3-(.LCPI1_16+4))/2
	.short	(.LBB1_13-(.LCPI1_16+4))/2
	.short	(.LBB1_9-(.LCPI1_16+4))/2
	.short	(.LBB1_11-(.LCPI1_16+4))/2
	.short	(.LBB1_6-(.LCPI1_16+4))/2
	.short	(.LBB1_14-(.LCPI1_16+4))/2
	.short	(.LBB1_16-(.LCPI1_16+4))/2
	.short	(.LBB1_12-(.LCPI1_16+4))/2
	.short	(.LBB1_19-(.LCPI1_16+4))/2
	.short	(.LBB1_8-(.LCPI1_16+4))/2
	.short	(.LBB1_17-(.LCPI1_16+4))/2
	.short	(.LBB1_5-(.LCPI1_16+4))/2
	.short	(.LBB1_7-(.LCPI1_16+4))/2
	.short	(.LBB1_15-(.LCPI1_16+4))/2
	.short	(.LBB1_4-(.LCPI1_16+4))/2
	.short	(.LBB1_10-(.LCPI1_16+4))/2
	.p2align	1
.LBB1_3:
	movw	r2, #17767
	add.w	r0, r1, r1, lsl #1
	movt	r2, #291
	ldr	r1, .LCPI1_0
	eors	r0, r2
	add.w	r0, r0, r0, lsl #5
.LPC1_0:
	add	r1, pc
	ldr	r1, [r1]
	eor.w	r0, r0, r0, lsr #7
	add	r0, r1
	add.w	r0, r0, r0, lsl #16
	eor.w	r0, r0, r0, lsr #11
	add.w	r0, r0, r0, lsl #3
	eor	r0, r0, #3
	b	.LBB1_20
.LBB1_4:
	movs	r0, #21
	movw	r2, #17767
	muls	r0, r1, r0
	movt	r2, #291
	ldr	r1, .LCPI1_14
.LPC1_14:
	add	r1, pc
	adds	r0, #1
	ldr	r1, [r1]
	eors	r0, r2
	add.w	r0, r0, r0, lsl #5
	eor.w	r0, r0, r0, lsr #7
	add	r0, r1
	add.w	r0, r0, r0, lsl #16
	eor.w	r0, r0, r0, lsr #11
	add.w	r0, r0, r0, lsl #3
	eor	r0, r0, #22
	b	.LBB1_20
.LBB1_5:
	movs	r0, #11
	movw	r2, #17767
	muls	r0, r1, r0
	movt	r2, #291
	ldr	r1, .LCPI1_11
.LPC1_11:
	add	r1, pc
	adds	r0, #9
	ldr	r1, [r1]
	eors	r0, r2
	add.w	r0, r0, r0, lsl #5
	eor.w	r0, r0, r0, lsr #7
	add	r0, r1
	add.w	r0, r0, r0, lsl #16
	eor.w	r0, r0, r0, lsr #11
	add.w	r0, r0, r0, lsl #3
	eor	r0, r0, #20
	b	.LBB1_20
.LBB1_6:
	movw	r2, #17767
	add.w	r0, r1, r1, lsl #2
	movt	r2, #291
	ldr	r1, .LCPI1_4
	eors	r0, r2
	add.w	r0, r0, r0, lsl #5
.LPC1_4:
	add	r1, pc
	ldr	r1, [r1]
	eor.w	r0, r0, r0, lsr #7
	add	r0, r1
	add.w	r0, r0, r0, lsl #16
	eor.w	r0, r0, r0, lsr #11
	add.w	r0, r0, r0, lsl #3
	eor	r0, r0, #5
	b	.LBB1_20
.LBB1_7:
	movs	r0, #21
	movw	r2, #17767
	muls	r0, r1, r0
	movt	r2, #291
	ldr	r1, .LCPI1_12
.LPC1_12:
	add	r1, pc
	eors	r0, r2
	ldr	r1, [r1]
	add.w	r0, r0, r0, lsl #5
	eor.w	r0, r0, r0, lsr #7
	add	r0, r1
	add.w	r0, r0, r0, lsl #16
	eor.w	r0, r0, r0, lsr #11
	add.w	r0, r0, r0, lsl #3
	eor	r0, r0, #21
	b	.LBB1_20
.LBB1_8:
	movs	r0, #11
	movw	r2, #17767
	muls	r0, r1, r0
	movt	r2, #291
	ldr	r1, .LCPI1_9
.LPC1_9:
	add	r1, pc
	adds	r0, #7
	ldr	r1, [r1]
	eors	r0, r2
	add.w	r0, r0, r0, lsl #5
	eor.w	r0, r0, r0, lsr #7
	add	r0, r1
	add.w	r0, r0, r0, lsl #16
	eor.w	r0, r0, r0, lsr #11
	add.w	r0, r0, r0, lsl #3
	eor	r0, r0, #18
	b	.LBB1_20
.LBB1_9:
	add.w	r0, r1, r1, lsl #1
	movw	r2, #17767
	movt	r2, #291
	ldr	r1, .LCPI1_2
	adds	r0, #1
	eors	r0, r2
.LPC1_2:
	add	r1, pc
	add.w	r0, r0, r0, lsl #5
	ldr	r1, [r1]
	eor.w	r0, r0, r0, lsr #7
	add	r0, r1
	add.w	r0, r0, r0, lsl #16
	eor.w	r0, r0, r0, lsr #11
	add.w	r0, r0, r0, lsl #3
	eor	r0, r0, #4
	b	.LBB1_20
.LBB1_10:
	movs	r0, #21
	movw	r2, #17767
	muls	r0, r1, r0
	movt	r2, #291
	ldr	r1, .LCPI1_15
.LPC1_15:
	add	r1, pc
	adds	r0, #9
	ldr	r1, [r1]
	eors	r0, r2
	add.w	r0, r0, r0, lsl #5
	eor.w	r0, r0, r0, lsr #7
	add	r0, r1
	add.w	r0, r0, r0, lsl #16
	eor.w	r0, r0, r0, lsr #11
	add.w	r0, r0, r0, lsl #3
	eor	r0, r0, #30
	b	.LBB1_20
.LBB1_11:
	add.w	r0, r1, r1, lsl #1
	ldr	r1, .LCPI1_3
.LPC1_3:
	add	r1, pc
	adds	r0, #9
	ldr	r1, [r1]
	b	.LBB1_18
.LBB1_12:
	add.w	r0, r1, r1, lsl #2
	movw	r2, #17767
	movt	r2, #291
	ldr	r1, .LCPI1_7
	adds	r0, #9
	eors	r0, r2
.LPC1_7:
	add	r1, pc
	add.w	r0, r0, r0, lsl #5
	ldr	r1, [r1]
	eor.w	r0, r0, r0, lsr #7
	add	r0, r1
	add.w	r0, r0, r0, lsl #16
	eor.w	r0, r0, r0, lsr #11
	add.w	r0, r0, r0, lsl #3
	eor	r0, r0, #14
	b	.LBB1_20
.LBB1_13:
	add.w	r0, r1, r1, lsl #1
	movw	r2, #17767
	movt	r2, #291
	ldr	r1, .LCPI1_1
	adds	r0, #7
	eors	r0, r2
.LPC1_1:
	add	r1, pc
	add.w	r0, r0, r0, lsl #5
	ldr	r1, [r1]
	eor.w	r0, r0, r0, lsr #7
	add	r0, r1
	add.w	r0, r0, r0, lsl #16
	eor.w	r0, r0, r0, lsr #11
	add.w	r0, r0, r0, lsl #3
	eor	r0, r0, #10
	b	.LBB1_20
.LBB1_14:
	add.w	r0, r1, r1, lsl #2
	ldr	r1, .LCPI1_5
.LPC1_5:
	add	r1, pc
	adds	r0, #7
	ldr	r1, [r1]
	b	.LBB1_18
.LBB1_15:
	movs	r0, #21
	movw	r2, #17767
	muls	r0, r1, r0
	movt	r2, #291
	ldr	r1, .LCPI1_13
.LPC1_13:
	add	r1, pc
	adds	r0, #7
	ldr	r1, [r1]
	eors	r0, r2
	add.w	r0, r0, r0, lsl #5
	eor.w	r0, r0, r0, lsr #7
	add	r0, r1
	add.w	r0, r0, r0, lsl #16
	eor.w	r0, r0, r0, lsr #11
	add.w	r0, r0, r0, lsl #3
	eor	r0, r0, #28
	b	.LBB1_20
.LBB1_16:
	add.w	r0, r1, r1, lsl #2
	movw	r2, #17767
	movt	r2, #291
	ldr	r1, .LCPI1_6
	adds	r0, #1
	eors	r0, r2
.LPC1_6:
	add	r1, pc
	add.w	r0, r0, r0, lsl #5
	ldr	r1, [r1]
	eor.w	r0, r0, r0, lsr #7
	add	r0, r1
	add.w	r0, r0, r0, lsl #16
	eor.w	r0, r0, r0, lsr #11
	add.w	r0, r0, r0, lsl #3
	eor	r0, r0, #6
	b	.LBB1_20
.LBB1_17:
	movs	r0, #11
	muls	r0, r1, r0
	ldr	r1, .LCPI1_10
.LPC1_10:
	add	r1, pc
	ldr	r1, [r1]
	adds	r0, #1
.LBB1_18:
	movw	r2, #17767
	movt	r2, #291
	eors	r0, r2
	add.w	r0, r0, r0, lsl #5
	eor.w	r0, r0, r0, lsr #7
	add	r0, r1
	add.w	r0, r0, r0, lsl #16
	eor.w	r0, r0, r0, lsr #11
	add.w	r0, r0, r0, lsl #3
	eor	r0, r0, #12
	b	.LBB1_20
.LBB1_19:
	movs	r0, #11
	movw	r2, #17767
	muls	r0, r1, r0
	movt	r2, #291
	ldr	r1, .LCPI1_8
.LPC1_8:
	add	r1, pc
	eors	r0, r2
	ldr	r1, [r1]
	add.w	r0, r0, r0, lsl #5
	eor.w	r0, r0, r0, lsr #7
	add	r0, r1
	add.w	r0, r0, r0, lsl #16
	eor.w	r0, r0, r0, lsr #11
	add.w	r0, r0, r0, lsl #3
	eor	r0, r0, #11
.LBB1_20:
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	eor.w	r0, r0, r0, lsr #15
	bx	lr
	.p2align	2
@ %bb.21:
.LCPI1_0:
	.long	bias-(.LPC1_0+4)
.LCPI1_1:
	.long	bias-(.LPC1_1+4)
.LCPI1_2:
	.long	bias-(.LPC1_2+4)
.LCPI1_3:
	.long	bias-(.LPC1_3+4)
.LCPI1_4:
	.long	bias-(.LPC1_4+4)
.LCPI1_5:
	.long	bias-(.LPC1_5+4)
.LCPI1_6:
	.long	bias-(.LPC1_6+4)
.LCPI1_7:
	.long	bias-(.LPC1_7+4)
.LCPI1_8:
	.long	bias-(.LPC1_8+4)
.LCPI1_9:
	.long	bias-(.LPC1_9+4)
.LCPI1_10:
	.long	bias-(.LPC1_10+4)
.LCPI1_11:
	.long	bias-(.LPC1_11+4)
.LCPI1_12:
	.long	bias-(.LPC1_12+4)
.LCPI1_13:
	.long	bias-(.LPC1_13+4)
.LCPI1_14:
	.long	bias-(.LPC1_14+4)
.LCPI1_15:
	.long	bias-(.LPC1_15+4)
.Lfunc_end1:
	.size	medium, .Lfunc_end1-medium
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	gaps                            @ -- Begin function gaps
	.p2align	2
	.type	gaps,%function
	.code	16                              @ @gaps
	.thumb_func
gaps:
	.fnstart
@ %bb.0:
	adds	r2, r0, #7
	cmp	r2, #10
	bhi	.LBB2_9
@ %bb.1:
.LCPI2_2:
	tbb	[pc, r2]
@ %bb.2:
.LJTI2_0:
	.byte	(.LBB2_3-(.LCPI2_2+4))/2
	.byte	(.LBB2_9-(.LCPI2_2+4))/2
	.byte	(.LBB2_4-(.LCPI2_2+4))/2
	.byte	(.LBB2_5-(.LCPI2_2+4))/2
	.byte	(.LBB2_9-(.LCPI2_2+4))/2
	.byte	(.LBB2_6-(.LCPI2_2+4))/2
	.byte	(.LBB2_9-(.LCPI2_2+4))/2
	.byte	(.LBB2_10-(.LCPI2_2+4))/2
	.byte	(.LBB2_7-(.LCPI2_2+4))/2
	.byte	(.LBB2_9-(.LCPI2_2+4))/2
	.byte	(.LBB2_8-(.LCPI2_2+4))/2
	.p2align	1
.LBB2_3:
	adds	r1, #3
.LBB2_4:
	add.w	r1, r1, r1, lsl #2
.LBB2_5:
	ldr	r2, .LCPI2_0
	movs	r3, #0
.LPC2_0:
	add	r2, pc
	str	r3, [r2]
.LBB2_6:
	eors	r0, r1
	bx	lr
.LBB2_7:
	ldr	r0, .LCPI2_1
.LPC2_1:
	add	r0, pc
	ldr	r0, [r0]
	subs	r1, r1, r0
.LBB2_8:
	mvns	r1, r1
.LBB2_9:
	mov	r0, r1
	bx	lr
.LBB2_10:
	movs	r0, #3
	b	medium
	.p2align	2
@ %bb.11:
.LCPI2_0:
	.long	hook-(.LPC2_0+4)
.LCPI2_1:
	.long	bias-(.LPC2_1+4)
.Lfunc_end2:
	.size	gaps, .Lfunc_end2-gaps
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	large                           @ -- Begin function large
	.p2align	2
	.type	large,%function
	.code	16                              @ @large
	.thumb_func
large:
	.fnstart
@ %bb.0:
	subs	r0, #100
	cmp	r0, #143
	bhi.w	.LBB3_10
@ %bb.1:
.LCPI3_6:
	tbh	[pc, r0, lsl #1]
@ %bb.2:
.LJTI3_0:
	.short	(.LBB3_3-(.LCPI3_6+4))/2
	.short	(.LBB3_7-(.LCPI3_6+4))/2
	.short	(.LBB3_5-(.LCPI3_6+4))/2
	.short	(.LBB3_6-(.LCPI3_6+4))/2
	.short	(.LBB3_4-(.LCPI3_6+4))/2
	.short	(.LBB3_8-(.LCPI3_6+4))/2
	.short	(.LBB3_3-(.LCPI3_6+4))/2
	.short	(.LBB3_7-(.LCPI3_6+4))/2
	.short	(.LBB3_5-(.LCPI3_6+4))/2
	.short	(.LBB3_6-(.LCPI3_6+4))/2
	.short	(.LBB3_4-(.LCPI3_6+4))/2
	.short	(.LBB3_8-(.LCPI3_6+4))/2
	.short	(.LBB3_3-(.LCPI3_6+4))/2
	.short	(.LBB3_7-(.LCPI3_6+4))/2
	.short	(.LBB3_5-(.LCPI3_6+4))/2
	.short	(.LBB3_6-(.LCPI3_6+4))/2
	.short	(.LBB3_4-(.LCPI3_6+4))/2
	.short	(.LBB3_8-(.LCPI3_6+4))/2
	.short	(.LBB3_3-(.LCPI3_6+4))/2
	.short	(.LBB3_7-(.LCPI3_6+4))/2
	.short	(.LBB3_5-(.LCPI3_6+4))/2
	.short	(.LBB3_6-(.LCPI3_6+4))/2
	.short	(.LBB3_4-(.LCPI3_6+4))/2
	.short	(.LBB3_8-(.LCPI3_6+4))/2
	.short	(.LBB3_3-(.LCPI3_6+4))/2
	.short	(.LBB3_7-(.LCPI3_6+4))/2
	.short	(.LBB3_5-(.LCPI3_6+4))/2
	.short	(.LBB3_6-(.LCPI3_6+4))/2
	.short	(.LBB3_4-(.LCPI3_6+4))/2
	.short	(.LBB3_8-(.LCPI3_6+4))/2
	.short	(.LBB3_3-(.LCPI3_6+4))/2
	.short	(.LBB3_7-(.LCPI3_6+4))/2
	.short	(.LBB3_5-(.LCPI3_6+4))/2
	.short	(.LBB3_6-(.LCPI3_6+4))/2
	.short	(.LBB3_4-(.LCPI3_6+4))/2
	.short	(.LBB3_8-(.LCPI3_6+4))/2
	.short	(.LBB3_3-(.LCPI3_6+4))/2
	.short	(.LBB3_7-(.LCPI3_6+4))/2
	.short	(.LBB3_5-(.LCPI3_6+4))/2
	.short	(.LBB3_6-(.LCPI3_6+4))/2
	.short	(.LBB3_4-(.LCPI3_6+4))/2
	.short	(.LBB3_8-(.LCPI3_6+4))/2
	.short	(.LBB3_3-(.LCPI3_6+4))/2
	.short	(.LBB3_7-(.LCPI3_6+4))/2
	.short	(.LBB3_5-(.LCPI3_6+4))/2
	.short	(.LBB3_6-(.LCPI3_6+4))/2
	.short	(.LBB3_4-(.LCPI3_6+4))/2
	.short	(.LBB3_8-(.LCPI3_6+4))/2
	.short	(.LBB3_3-(.LCPI3_6+4))/2
	.short	(.LBB3_7-(.LCPI3_6+4))/2
	.short	(.LBB3_5-(.LCPI3_6+4))/2
	.short	(.LBB3_6-(.LCPI3_6+4))/2
	.short	(.LBB3_4-(.LCPI3_6+4))/2
	.short	(.LBB3_8-(.LCPI3_6+4))/2
	.short	(.LBB3_3-(.LCPI3_6+4))/2
	.short	(.LBB3_7-(.LCPI3_6+4))/2
	.short	(.LBB3_5-(.LCPI3_6+4))/2
	.short	(.LBB3_6-(.LCPI3_6+4))/2
	.short	(.LBB3_4-(.LCPI3_6+4))/2
	.short	(.LBB3_8-(.LCPI3_6+4))/2
	.short	(.LBB3_3-(.LCPI3_6+4))/2
	.short	(.LBB3_7-(.LCPI3_6+4))/2
	.short	(.LBB3_5-(.LCPI3_6+4))/2
	.short	(.LBB3_6-(.LCPI3_6+4))/2
	.short	(.LBB3_4-(.LCPI3_6+4))/2
	.short	(.LBB3_8-(.LCPI3_6+4))/2
	.short	(.LBB3_3-(.LCPI3_6+4))/2
	.short	(.LBB3_7-(.LCPI3_6+4))/2
	.short	(.LBB3_5-(.LCPI3_6+4))/2
	.short	(.LBB3_6-(.LCPI3_6+4))/2
	.short	(.LBB3_4-(.LCPI3_6+4))/2
	.short	(.LBB3_8-(.LCPI3_6+4))/2
	.short	(.LBB3_3-(.LCPI3_6+4))/2
	.short	(.LBB3_7-(.LCPI3_6+4))/2
	.short	(.LBB3_5-(.LCPI3_6+4))/2
	.short	(.LBB3_6-(.LCPI3_6+4))/2
	.short	(.LBB3_4-(.LCPI3_6+4))/2
	.short	(.LBB3_8-(.LCPI3_6+4))/2
	.short	(.LBB3_3-(.LCPI3_6+4))/2
	.short	(.LBB3_7-(.LCPI3_6+4))/2
	.short	(.LBB3_5-(.LCPI3_6+4))/2
	.short	(.LBB3_6-(.LCPI3_6+4))/2
	.short	(.LBB3_4-(.LCPI3_6+4))/2
	.short	(.LBB3_8-(.LCPI3_6+4))/2
	.short	(.LBB3_3-(.LCPI3_6+4))/2
	.short	(.LBB3_7-(.LCPI3_6+4))/2
	.short	(.LBB3_5-(.LCPI3_6+4))/2
	.short	(.LBB3_6-(.LCPI3_6+4))/2
	.short	(.LBB3_4-(.LCPI3_6+4))/2
	.short	(.LBB3_8-(.LCPI3_6+4))/2
	.short	(.LBB3_3-(.LCPI3_6+4))/2
	.short	(.LBB3_7-(.LCPI3_6+4))/2
	.short	(.LBB3_5-(.LCPI3_6+4))/2
	.short	(.LBB3_6-(.LCPI3_6+4))/2
	.short	(.LBB3_4-(.LCPI3_6+4))/2
	.short	(.LBB3_8-(.LCPI3_6+4))/2
	.short	(.LBB3_3-(.LCPI3_6+4))/2
	.short	(.LBB3_7-(.LCPI3_6+4))/2
	.short	(.LBB3_5-(.LCPI3_6+4))/2
	.short	(.LBB3_6-(.LCPI3_6+4))/2
	.short	(.LBB3_4-(.LCPI3_6+4))/2
	.short	(.LBB3_8-(.LCPI3_6+4))/2
	.short	(.LBB3_3-(.LCPI3_6+4))/2
	.short	(.LBB3_7-(.LCPI3_6+4))/2
	.short	(.LBB3_5-(.LCPI3_6+4))/2
	.short	(.LBB3_6-(.LCPI3_6+4))/2
	.short	(.LBB3_4-(.LCPI3_6+4))/2
	.short	(.LBB3_8-(.LCPI3_6+4))/2
	.short	(.LBB3_3-(.LCPI3_6+4))/2
	.short	(.LBB3_7-(.LCPI3_6+4))/2
	.short	(.LBB3_5-(.LCPI3_6+4))/2
	.short	(.LBB3_6-(.LCPI3_6+4))/2
	.short	(.LBB3_4-(.LCPI3_6+4))/2
	.short	(.LBB3_8-(.LCPI3_6+4))/2
	.short	(.LBB3_3-(.LCPI3_6+4))/2
	.short	(.LBB3_7-(.LCPI3_6+4))/2
	.short	(.LBB3_5-(.LCPI3_6+4))/2
	.short	(.LBB3_6-(.LCPI3_6+4))/2
	.short	(.LBB3_4-(.LCPI3_6+4))/2
	.short	(.LBB3_8-(.LCPI3_6+4))/2
	.short	(.LBB3_3-(.LCPI3_6+4))/2
	.short	(.LBB3_7-(.LCPI3_6+4))/2
	.short	(.LBB3_5-(.LCPI3_6+4))/2
	.short	(.LBB3_6-(.LCPI3_6+4))/2
	.short	(.LBB3_4-(.LCPI3_6+4))/2
	.short	(.LBB3_8-(.LCPI3_6+4))/2
	.short	(.LBB3_3-(.LCPI3_6+4))/2
	.short	(.LBB3_7-(.LCPI3_6+4))/2
	.short	(.LBB3_5-(.LCPI3_6+4))/2
	.short	(.LBB3_6-(.LCPI3_6+4))/2
	.short	(.LBB3_4-(.LCPI3_6+4))/2
	.short	(.LBB3_8-(.LCPI3_6+4))/2
	.short	(.LBB3_3-(.LCPI3_6+4))/2
	.short	(.LBB3_7-(.LCPI3_6+4))/2
	.short	(.LBB3_5-(.LCPI3_6+4))/2
	.short	(.LBB3_6-(.LCPI3_6+4))/2
	.short	(.LBB3_4-(.LCPI3_6+4))/2
	.short	(.LBB3_8-(.LCPI3_6+4))/2
	.short	(.LBB3_3-(.LCPI3_6+4))/2
	.short	(.LBB3_7-(.LCPI3_6+4))/2
	.short	(.LBB3_5-(.LCPI3_6+4))/2
	.short	(.LBB3_6-(.LCPI3_6+4))/2
	.short	(.LBB3_4-(.LCPI3_6+4))/2
	.short	(.LBB3_8-(.LCPI3_6+4))/2
	.p2align	1
.LBB3_3:
	movw	r2, #17767
	add.w	r0, r1, r1, lsl #1
	movt	r2, #291
	ldr	r1, .LCPI3_0
	eors	r0, r2
	add.w	r0, r0, r0, lsl #5
.LPC3_0:
	add	r1, pc
	ldr	r1, [r1]
	eor.w	r0, r0, r0, lsr #7
	add	r0, r1
	add.w	r0, r0, r0, lsl #16
	eor.w	r0, r0, r0, lsr #11
	add.w	r0, r0, r0, lsl #3
	eor	r0, r0, #3
	b	.LBB3_9
.LBB3_4:
	movs	r0, #11
	movw	r2, #17767
	muls	r0, r1, r0
	movt	r2, #291
	ldr	r1, .LCPI3_4
.LPC3_4:
	add	r1, pc
	eors	r0, r2
	ldr	r1, [r1]
	add.w	r0, r0, r0, lsl #5
	eor.w	r0, r0, r0, lsr #7
	add	r0, r1
	add.w	r0, r0, r0, lsl #16
	eor.w	r0, r0, r0, lsr #11
	add.w	r0, r0, r0, lsl #3
	eor	r0, r0, #11
	b	.LBB3_9
.LBB3_5:
	movw	r2, #17767
	rsb	r0, r1, r1, lsl #3
	movt	r2, #291
	ldr	r1, .LCPI3_2
	eors	r0, r2
	add.w	r0, r0, r0, lsl #5
.LPC3_2:
	add	r1, pc
	ldr	r1, [r1]
	eor.w	r0, r0, r0, lsr #7
	add	r0, r1
	add.w	r0, r0, r0, lsl #16
	eor.w	r0, r0, r0, lsr #11
	add.w	r0, r0, r0, lsl #3
	eor	r0, r0, #7
	b	.LBB3_9
.LBB3_6:
	movw	r2, #17767
	add.w	r0, r1, r1, lsl #3
	movt	r2, #291
	ldr	r1, .LCPI3_3
	eors	r0, r2
	add.w	r0, r0, r0, lsl #5
.LPC3_3:
	add	r1, pc
	ldr	r1, [r1]
	eor.w	r0, r0, r0, lsr #7
	add	r0, r1
	add.w	r0, r0, r0, lsl #16
	eor.w	r0, r0, r0, lsr #11
	add.w	r0, r0, r0, lsl #3
	eor	r0, r0, #9
	b	.LBB3_9
.LBB3_7:
	movw	r2, #17767
	add.w	r0, r1, r1, lsl #2
	movt	r2, #291
	ldr	r1, .LCPI3_1
	eors	r0, r2
	add.w	r0, r0, r0, lsl #5
.LPC3_1:
	add	r1, pc
	ldr	r1, [r1]
	eor.w	r0, r0, r0, lsr #7
	add	r0, r1
	add.w	r0, r0, r0, lsl #16
	eor.w	r0, r0, r0, lsr #11
	add.w	r0, r0, r0, lsl #3
	eor	r0, r0, #5
	b	.LBB3_9
.LBB3_8:
	movs	r0, #13
	movw	r2, #17767
	muls	r0, r1, r0
	movt	r2, #291
	ldr	r1, .LCPI3_5
.LPC3_5:
	add	r1, pc
	eors	r0, r2
	ldr	r1, [r1]
	add.w	r0, r0, r0, lsl #5
	eor.w	r0, r0, r0, lsr #7
	add	r0, r1
	add.w	r0, r0, r0, lsl #16
	eor.w	r0, r0, r0, lsr #11
	add.w	r0, r0, r0, lsl #3
	eor	r0, r0, #13
.LBB3_9:
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	eor.w	r0, r0, r0, lsr #15
	bx	lr
.LBB3_10:
	movs	r0, #1
	bx	lr
	.p2align	2
@ %bb.11:
.LCPI3_0:
	.long	bias-(.LPC3_0+4)
.LCPI3_1:
	.long	bias-(.LPC3_1+4)
.LCPI3_2:
	.long	bias-(.LPC3_2+4)
.LCPI3_3:
	.long	bias-(.LPC3_3+4)
.LCPI3_4:
	.long	bias-(.LPC3_4+4)
.LCPI3_5:
	.long	bias-(.LPC3_5+4)
.Lfunc_end3:
	.size	large, .Lfunc_end3-large
	.cantunwind
	.fnend
                                        @ -- End function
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
	.pad	#28
	sub	sp, #28
	ldr	r4, .LCPI4_0
	movw	r11, #52429
	ldr	r0, .LCPI4_1
	mov.w	r8, #17
.LPC4_0:
	add	r4, pc
	mvn	r9, #8
.LPC4_1:
	add	r0, pc
	movt	r11, #52428
	str	r0, [r4]
	add	r0, sp, #4
	adds	r0, #23
	mov.w	r6, #-858993460
	mov.w	r10, #0
	str	r0, [sp]                        @ 4-byte Spill
	b	.LBB4_3
.LBB4_1:                                @   in Loop: Header=BB4_3 Depth=1
	ldr	r1, [sp]                        @ 4-byte Reload
	mov	r4, lr
	rsb.w	r2, r0, #1
	movs	r7, #4
	add	r1, r0
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
.LBB4_2:                                @   in Loop: Header=BB4_3 Depth=1
	add.w	r9, r9, #1
	cmp.w	r9, #260
	beq	.LBB4_9
.LBB4_3:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB4_8 Depth 2
	mov	r0, r9
	mov	r1, r8
	bl	small
	rsb	r1, r8, r8, lsl #5
	add	r1, r0
	mov	r0, r9
	rsb	r5, r1, r1, lsl #5
	bl	medium
	add	r5, r0
	mov	r0, r9
	mov	r1, r5
	bl	large
	ldr	r1, [r4]
	mov	r7, r0
	cbz	r1, .LBB4_5
@ %bb.4:                                @   in Loop: Header=BB4_3 Depth=1
	mov	r0, r9
	blx	r1
	b	.LBB4_6
.LBB4_5:                                @   in Loop: Header=BB4_3 Depth=1
	movs	r0, #5
.LBB4_6:                                @   in Loop: Header=BB4_3 Depth=1
	rsb	r1, r5, r5, lsl #5
	add	r1, r7
	add	r1, r0
	mov	r0, r9
	rsb	r5, r1, r1, lsl #5
	bl	gaps
	add.w	r8, r5, r0
	lsls.w	r0, r9, #28
	bne	.LBB4_2
@ %bb.7:                                @   in Loop: Header=BB4_3 Depth=1
	movs	r0, #10
	mov	lr, r4
	strb.w	r0, [sp, #27]
	movs	r0, #0
	mov	r1, r8
	movs	r2, #0
	add.w	r12, sp, #4
.LBB4_8:                                @   Parent Loop BB4_3 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	lsr.w	r3, r1, #1
	orr.w	r3, r3, r2, lsl #31
	adds.w	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r5, r4, r7, r11
	bic	r5, r4, #3
	add.w	r5, r5, r4, lsr #2
	lsr.w	r4, r2, #1
	subs	r7, r7, r5
	subs	r3, r3, r7
	umull	r7, r5, r3, r11
	sbc	r4, r4, #0
	mla	r3, r3, r6, r5
	add.w	r5, r7, r7, lsl #2
	sub.w	r5, r1, r5, lsl #1
	rsbs.w	r1, r1, #9
	add.w	r6, r12, r0
	mla	r3, r4, r11, r3
	orr	r5, r5, #48
	sbcs.w	r1, r10, r2
	strb	r5, [r6, #22]
	mov.w	r6, #-858993460
	sub.w	r0, r0, #1
	mov	r1, r7
	mov	r2, r3
	blo	.LBB4_8
	b	.LBB4_1
.LBB4_9:
	movs	r0, #10
	mov.w	r12, #0
	mov.w	lr, #-858993460
	movs	r2, #0
	movs	r3, #0
	add	r5, sp, #4
	strb.w	r0, [sp, #27]
.LBB4_10:                               @ =>This Inner Loop Header: Depth=1
	lsr.w	r7, r8, #1
	orr.w	r7, r7, r3, lsl #31
	adds.w	r4, r7, r3, lsr #1
	adc	r4, r4, #0
	umull	r0, r1, r4, r11
	bic	r0, r1, #3
	add.w	r0, r0, r1, lsr #2
	subs	r0, r4, r0
	subs	r0, r7, r0
	lsr.w	r7, r3, #1
	umull	r1, r4, r0, r11
	sbc	r7, r7, #0
	mla	r9, r0, lr, r4
	add.w	r4, r1, r1, lsl #2
	sub.w	r4, r8, r4, lsl #1
	adds	r0, r5, r2
	subs	r2, #1
	mla	r7, r7, r11, r9
	orr	r4, r4, #48
	strb	r4, [r0, #22]
	rsbs.w	r0, r8, #9
	sbcs.w	r0, r12, r3
	mov	r8, r1
	mov	r3, r7
	blo	.LBB4_10
@ %bb.11:
	adds	r0, r5, r2
	rsb.w	r2, r2, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #0
	add	sp, #28
	pop.w	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.12:
.LCPI4_0:
	.long	hook-(.LPC4_0+4)
.LCPI4_1:
	.long	twice-(.LPC4_1+4)
.Lfunc_end4:
	.size	main, .Lfunc_end4-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function twice
	.type	twice,%function
	.code	16                              @ @twice
	.thumb_func
twice:
	.fnstart
@ %bb.0:
	ldr	r1, .LCPI5_0
.LPC5_0:
	add	r1, pc
	ldr	r1, [r1]
	add.w	r0, r1, r0, lsl #1
	bx	lr
	.p2align	2
@ %bb.1:
.LCPI5_0:
	.long	bias-(.LPC5_0+4)
.Lfunc_end5:
	.size	twice, .Lfunc_end5-twice
	.cantunwind
	.fnend
                                        @ -- End function
	.type	bias,%object                    @ @bias
	.data
	.globl	bias
	.p2align	2, 0x0
bias:
	.long	3                               @ 0x3
	.size	bias, 4

	.type	hook,%object                    @ @hook
	.bss
	.globl	hook
	.p2align	2, 0x0
hook:
	.long	0
	.size	hook, 4

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym twice
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

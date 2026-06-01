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
	.pad	#16
	sub	sp, #16
	str	r0, [sp, #8]
	str	r1, [sp, #4]
	ldr	r0, [sp, #8]
	str	r0, [sp]                        @ 4-byte Spill
	cmp	r0, #7
	bhi	.LBB0_11
@ %bb.1:
	ldr	r1, [sp]                        @ 4-byte Reload
.LCPI0_8:
	tbb	[pc, r1]
@ %bb.2:
.LJTI0_0:
	.byte	(.LBB0_3-(.LCPI0_8+4))/2
	.byte	(.LBB0_4-(.LCPI0_8+4))/2
	.byte	(.LBB0_5-(.LCPI0_8+4))/2
	.byte	(.LBB0_6-(.LCPI0_8+4))/2
	.byte	(.LBB0_7-(.LCPI0_8+4))/2
	.byte	(.LBB0_8-(.LCPI0_8+4))/2
	.byte	(.LBB0_9-(.LCPI0_8+4))/2
	.byte	(.LBB0_10-(.LCPI0_8+4))/2
	.p2align	1
.LBB0_3:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	ldr	r1, .LCPI0_0
.LPC0_0:
	add	r1, pc
	ldr	r1, [r1]
	add	r0, r1
	str	r0, [sp, #12]
	b	.LBB0_12
.LBB0_4:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	ldr	r1, .LCPI0_1
.LPC0_1:
	add	r1, pc
	ldr	r1, [r1]
	add	r0, r1
	adds	r0, #7
	str	r0, [sp, #12]
	b	.LBB0_12
.LBB0_5:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	ldr	r1, .LCPI0_2
.LPC0_2:
	add	r1, pc
	ldr	r1, [r1]
	add	r0, r1
	adds	r0, #1
	str	r0, [sp, #12]
	b	.LBB0_12
.LBB0_6:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	ldr	r1, .LCPI0_3
.LPC0_3:
	add	r1, pc
	ldr	r1, [r1]
	add	r0, r1
	adds	r0, #9
	str	r0, [sp, #12]
	b	.LBB0_12
.LBB0_7:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	ldr	r1, .LCPI0_4
.LPC0_4:
	add	r1, pc
	ldr	r1, [r1]
	add	r0, r1
	str	r0, [sp, #12]
	b	.LBB0_12
.LBB0_8:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	ldr	r1, .LCPI0_5
.LPC0_5:
	add	r1, pc
	ldr	r1, [r1]
	add	r0, r1
	adds	r0, #7
	str	r0, [sp, #12]
	b	.LBB0_12
.LBB0_9:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	ldr	r1, .LCPI0_6
.LPC0_6:
	add	r1, pc
	ldr	r1, [r1]
	add	r0, r1
	adds	r0, #1
	str	r0, [sp, #12]
	b	.LBB0_12
.LBB0_10:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	ldr	r1, .LCPI0_7
.LPC0_7:
	add	r1, pc
	ldr	r1, [r1]
	add	r0, r1
	adds	r0, #9
	str	r0, [sp, #12]
	b	.LBB0_12
.LBB0_11:
	mov.w	r0, #-1
	str	r0, [sp, #12]
	b	.LBB0_12
.LBB0_12:
	ldr	r0, [sp, #12]
	add	sp, #16
	bx	lr
	.p2align	2
@ %bb.13:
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
	.pad	#16
	sub	sp, #16
	str	r0, [sp, #8]
	str	r1, [sp, #4]
	ldr	r0, [sp, #8]
	str	r0, [sp]                        @ 4-byte Spill
	cmp	r0, #15
	bhi.w	.LBB1_26
@ %bb.1:
	ldr	r1, [sp]                        @ 4-byte Reload
.LCPI1_16:
	tbh	[pc, r1, lsl #1]
@ %bb.2:
.LJTI1_0:
	.short	(.LBB1_3-(.LCPI1_16+4))/2
	.short	(.LBB1_4-(.LCPI1_16+4))/2
	.short	(.LBB1_5-(.LCPI1_16+4))/2
	.short	(.LBB1_6-(.LCPI1_16+4))/2
	.short	(.LBB1_7-(.LCPI1_16+4))/2
	.short	(.LBB1_8-(.LCPI1_16+4))/2
	.short	(.LBB1_9-(.LCPI1_16+4))/2
	.short	(.LBB1_10-(.LCPI1_16+4))/2
	.short	(.LBB1_11-(.LCPI1_16+4))/2
	.short	(.LBB1_19-(.LCPI1_16+4))/2
	.short	(.LBB1_20-(.LCPI1_16+4))/2
	.short	(.LBB1_21-(.LCPI1_16+4))/2
	.short	(.LBB1_22-(.LCPI1_16+4))/2
	.short	(.LBB1_23-(.LCPI1_16+4))/2
	.short	(.LBB1_24-(.LCPI1_16+4))/2
	.short	(.LBB1_25-(.LCPI1_16+4))/2
	.p2align	1
.LBB1_3:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_17
.LPC1_0:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_27
.LBB1_4:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	adds	r0, #7
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_18
.LPC1_1:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #10
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_27
.LBB1_5:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	adds	r0, #1
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_19
.LPC1_2:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #4
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_27
.LBB1_6:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	adds	r0, #9
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_20
.LPC1_3:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #12
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_27
.LBB1_7:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_21
.LPC1_4:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_27
.LBB1_8:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	adds	r0, #7
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_22
.LPC1_5:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #12
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_27
.LBB1_9:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	adds	r0, #1
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_23
.LPC1_6:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #6
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_27
.LBB1_10:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	adds	r0, #9
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_7
.LPC1_7:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #14
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_27
.LBB1_11:
	ldr	r0, [sp, #4]
	movs	r1, #11
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_8
.LPC1_8:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_27
	.p2align	2
@ %bb.12:
.LCPI1_17:
	.long	bias-(.LPC1_0+4)
	.p2align	2
@ %bb.13:
.LCPI1_18:
	.long	bias-(.LPC1_1+4)
	.p2align	2
@ %bb.14:
.LCPI1_19:
	.long	bias-(.LPC1_2+4)
	.p2align	2
@ %bb.15:
.LCPI1_20:
	.long	bias-(.LPC1_3+4)
	.p2align	2
@ %bb.16:
.LCPI1_21:
	.long	bias-(.LPC1_4+4)
	.p2align	2
@ %bb.17:
.LCPI1_22:
	.long	bias-(.LPC1_5+4)
	.p2align	2
@ %bb.18:
.LCPI1_23:
	.long	bias-(.LPC1_6+4)
	.p2align	1
.LBB1_19:
	ldr	r0, [sp, #4]
	movs	r1, #11
	muls	r0, r1, r0
	adds	r0, #7
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_9
.LPC1_9:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #18
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_27
.LBB1_20:
	ldr	r0, [sp, #4]
	movs	r1, #11
	muls	r0, r1, r0
	adds	r0, #1
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_10
.LPC1_10:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #12
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_27
.LBB1_21:
	ldr	r0, [sp, #4]
	movs	r1, #11
	muls	r0, r1, r0
	adds	r0, #9
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_11
.LPC1_11:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #20
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_27
.LBB1_22:
	ldr	r0, [sp, #4]
	movs	r1, #21
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_12
.LPC1_12:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #21
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_27
.LBB1_23:
	ldr	r0, [sp, #4]
	movs	r1, #21
	muls	r0, r1, r0
	adds	r0, #7
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_13
.LPC1_13:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #28
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_27
.LBB1_24:
	ldr	r0, [sp, #4]
	movs	r1, #21
	muls	r0, r1, r0
	adds	r0, #1
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_14
.LPC1_14:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #22
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_27
.LBB1_25:
	ldr	r0, [sp, #4]
	movs	r1, #21
	muls	r0, r1, r0
	adds	r0, #9
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_15
.LPC1_15:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #30
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_27
.LBB1_26:
	ldr	r0, [sp, #8]
	str	r0, [sp, #12]
	b	.LBB1_27
.LBB1_27:
	ldr	r0, [sp, #12]
	add	sp, #16
	bx	lr
	.p2align	2
@ %bb.28:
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
	.save	{r7, lr}
	push	{r7, lr}
	.pad	#16
	sub	sp, #16
	str	r0, [sp, #8]
	str	r1, [sp, #4]
	ldr	r0, [sp, #8]
	adds	r0, #7
	mov	r1, r0
	str	r1, [sp]                        @ 4-byte Spill
	cmp	r0, #10
	bhi	.LBB2_10
@ %bb.1:
	ldr	r1, [sp]                        @ 4-byte Reload
.LCPI2_2:
	tbb	[pc, r1]
@ %bb.2:
.LJTI2_0:
	.byte	(.LBB2_3-(.LCPI2_2+4))/2
	.byte	(.LBB2_10-(.LCPI2_2+4))/2
	.byte	(.LBB2_4-(.LCPI2_2+4))/2
	.byte	(.LBB2_5-(.LCPI2_2+4))/2
	.byte	(.LBB2_10-(.LCPI2_2+4))/2
	.byte	(.LBB2_6-(.LCPI2_2+4))/2
	.byte	(.LBB2_10-(.LCPI2_2+4))/2
	.byte	(.LBB2_7-(.LCPI2_2+4))/2
	.byte	(.LBB2_8-(.LCPI2_2+4))/2
	.byte	(.LBB2_10-(.LCPI2_2+4))/2
	.byte	(.LBB2_9-(.LCPI2_2+4))/2
	.p2align	1
.LBB2_3:
	ldr	r0, [sp, #4]
	adds	r0, #3
	str	r0, [sp, #4]
	b	.LBB2_4
.LBB2_4:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	str	r0, [sp, #4]
	b	.LBB2_5
.LBB2_5:
	ldr	r1, .LCPI2_0
.LPC2_0:
	add	r1, pc
	movs	r0, #0
	str	r0, [r1]
	b	.LBB2_6
.LBB2_6:
	ldr	r1, [sp, #8]
	ldr	r0, [sp, #4]
	eors	r0, r1
	str	r0, [sp, #4]
	b	.LBB2_10
.LBB2_7:
	ldr	r1, [sp, #4]
	movs	r0, #3
	bl	medium
	str	r0, [sp, #12]
	b	.LBB2_11
.LBB2_8:
	ldr	r0, .LCPI2_1
.LPC2_1:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	subs	r0, r0, r1
	str	r0, [sp, #4]
	b	.LBB2_9
.LBB2_9:
	ldr	r0, [sp, #4]
	mvns	r0, r0
	str	r0, [sp, #4]
	b	.LBB2_10
.LBB2_10:
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB2_11
.LBB2_11:
	ldr	r0, [sp, #12]
	add	sp, #16
	pop	{r7, pc}
	.p2align	2
@ %bb.12:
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
	.pad	#16
	sub	sp, #16
	str	r0, [sp, #8]
	str	r1, [sp, #4]
	ldr	r0, [sp, #8]
	subs	r0, #100
	mov	r1, r0
	str	r1, [sp]                        @ 4-byte Spill
	cmp	r0, #143
	bhi.w	.LBB3_282
@ %bb.1:
	ldr	r1, [sp]                        @ 4-byte Reload
.LCPI3_144:
	tbh	[pc, r1, lsl #1]
@ %bb.2:
.LJTI3_0:
	.short	(.LBB3_3-(.LCPI3_144+4))/2
	.short	(.LBB3_4-(.LCPI3_144+4))/2
	.short	(.LBB3_5-(.LCPI3_144+4))/2
	.short	(.LBB3_6-(.LCPI3_144+4))/2
	.short	(.LBB3_7-(.LCPI3_144+4))/2
	.short	(.LBB3_8-(.LCPI3_144+4))/2
	.short	(.LBB3_9-(.LCPI3_144+4))/2
	.short	(.LBB3_10-(.LCPI3_144+4))/2
	.short	(.LBB3_11-(.LCPI3_144+4))/2
	.short	(.LBB3_21-(.LCPI3_144+4))/2
	.short	(.LBB3_22-(.LCPI3_144+4))/2
	.short	(.LBB3_23-(.LCPI3_144+4))/2
	.short	(.LBB3_24-(.LCPI3_144+4))/2
	.short	(.LBB3_25-(.LCPI3_144+4))/2
	.short	(.LBB3_26-(.LCPI3_144+4))/2
	.short	(.LBB3_27-(.LCPI3_144+4))/2
	.short	(.LBB3_28-(.LCPI3_144+4))/2
	.short	(.LBB3_29-(.LCPI3_144+4))/2
	.short	(.LBB3_39-(.LCPI3_144+4))/2
	.short	(.LBB3_40-(.LCPI3_144+4))/2
	.short	(.LBB3_41-(.LCPI3_144+4))/2
	.short	(.LBB3_42-(.LCPI3_144+4))/2
	.short	(.LBB3_43-(.LCPI3_144+4))/2
	.short	(.LBB3_44-(.LCPI3_144+4))/2
	.short	(.LBB3_45-(.LCPI3_144+4))/2
	.short	(.LBB3_46-(.LCPI3_144+4))/2
	.short	(.LBB3_47-(.LCPI3_144+4))/2
	.short	(.LBB3_57-(.LCPI3_144+4))/2
	.short	(.LBB3_58-(.LCPI3_144+4))/2
	.short	(.LBB3_59-(.LCPI3_144+4))/2
	.short	(.LBB3_60-(.LCPI3_144+4))/2
	.short	(.LBB3_61-(.LCPI3_144+4))/2
	.short	(.LBB3_62-(.LCPI3_144+4))/2
	.short	(.LBB3_63-(.LCPI3_144+4))/2
	.short	(.LBB3_64-(.LCPI3_144+4))/2
	.short	(.LBB3_65-(.LCPI3_144+4))/2
	.short	(.LBB3_75-(.LCPI3_144+4))/2
	.short	(.LBB3_76-(.LCPI3_144+4))/2
	.short	(.LBB3_77-(.LCPI3_144+4))/2
	.short	(.LBB3_78-(.LCPI3_144+4))/2
	.short	(.LBB3_79-(.LCPI3_144+4))/2
	.short	(.LBB3_80-(.LCPI3_144+4))/2
	.short	(.LBB3_81-(.LCPI3_144+4))/2
	.short	(.LBB3_82-(.LCPI3_144+4))/2
	.short	(.LBB3_83-(.LCPI3_144+4))/2
	.short	(.LBB3_93-(.LCPI3_144+4))/2
	.short	(.LBB3_94-(.LCPI3_144+4))/2
	.short	(.LBB3_95-(.LCPI3_144+4))/2
	.short	(.LBB3_96-(.LCPI3_144+4))/2
	.short	(.LBB3_97-(.LCPI3_144+4))/2
	.short	(.LBB3_98-(.LCPI3_144+4))/2
	.short	(.LBB3_99-(.LCPI3_144+4))/2
	.short	(.LBB3_100-(.LCPI3_144+4))/2
	.short	(.LBB3_101-(.LCPI3_144+4))/2
	.short	(.LBB3_111-(.LCPI3_144+4))/2
	.short	(.LBB3_112-(.LCPI3_144+4))/2
	.short	(.LBB3_113-(.LCPI3_144+4))/2
	.short	(.LBB3_114-(.LCPI3_144+4))/2
	.short	(.LBB3_115-(.LCPI3_144+4))/2
	.short	(.LBB3_116-(.LCPI3_144+4))/2
	.short	(.LBB3_117-(.LCPI3_144+4))/2
	.short	(.LBB3_118-(.LCPI3_144+4))/2
	.short	(.LBB3_119-(.LCPI3_144+4))/2
	.short	(.LBB3_129-(.LCPI3_144+4))/2
	.short	(.LBB3_130-(.LCPI3_144+4))/2
	.short	(.LBB3_131-(.LCPI3_144+4))/2
	.short	(.LBB3_132-(.LCPI3_144+4))/2
	.short	(.LBB3_133-(.LCPI3_144+4))/2
	.short	(.LBB3_134-(.LCPI3_144+4))/2
	.short	(.LBB3_135-(.LCPI3_144+4))/2
	.short	(.LBB3_136-(.LCPI3_144+4))/2
	.short	(.LBB3_137-(.LCPI3_144+4))/2
	.short	(.LBB3_147-(.LCPI3_144+4))/2
	.short	(.LBB3_148-(.LCPI3_144+4))/2
	.short	(.LBB3_149-(.LCPI3_144+4))/2
	.short	(.LBB3_150-(.LCPI3_144+4))/2
	.short	(.LBB3_151-(.LCPI3_144+4))/2
	.short	(.LBB3_152-(.LCPI3_144+4))/2
	.short	(.LBB3_153-(.LCPI3_144+4))/2
	.short	(.LBB3_154-(.LCPI3_144+4))/2
	.short	(.LBB3_155-(.LCPI3_144+4))/2
	.short	(.LBB3_165-(.LCPI3_144+4))/2
	.short	(.LBB3_166-(.LCPI3_144+4))/2
	.short	(.LBB3_167-(.LCPI3_144+4))/2
	.short	(.LBB3_168-(.LCPI3_144+4))/2
	.short	(.LBB3_169-(.LCPI3_144+4))/2
	.short	(.LBB3_170-(.LCPI3_144+4))/2
	.short	(.LBB3_171-(.LCPI3_144+4))/2
	.short	(.LBB3_172-(.LCPI3_144+4))/2
	.short	(.LBB3_173-(.LCPI3_144+4))/2
	.short	(.LBB3_183-(.LCPI3_144+4))/2
	.short	(.LBB3_184-(.LCPI3_144+4))/2
	.short	(.LBB3_185-(.LCPI3_144+4))/2
	.short	(.LBB3_186-(.LCPI3_144+4))/2
	.short	(.LBB3_187-(.LCPI3_144+4))/2
	.short	(.LBB3_188-(.LCPI3_144+4))/2
	.short	(.LBB3_189-(.LCPI3_144+4))/2
	.short	(.LBB3_190-(.LCPI3_144+4))/2
	.short	(.LBB3_191-(.LCPI3_144+4))/2
	.short	(.LBB3_201-(.LCPI3_144+4))/2
	.short	(.LBB3_202-(.LCPI3_144+4))/2
	.short	(.LBB3_203-(.LCPI3_144+4))/2
	.short	(.LBB3_204-(.LCPI3_144+4))/2
	.short	(.LBB3_205-(.LCPI3_144+4))/2
	.short	(.LBB3_206-(.LCPI3_144+4))/2
	.short	(.LBB3_207-(.LCPI3_144+4))/2
	.short	(.LBB3_208-(.LCPI3_144+4))/2
	.short	(.LBB3_209-(.LCPI3_144+4))/2
	.short	(.LBB3_219-(.LCPI3_144+4))/2
	.short	(.LBB3_220-(.LCPI3_144+4))/2
	.short	(.LBB3_221-(.LCPI3_144+4))/2
	.short	(.LBB3_222-(.LCPI3_144+4))/2
	.short	(.LBB3_223-(.LCPI3_144+4))/2
	.short	(.LBB3_224-(.LCPI3_144+4))/2
	.short	(.LBB3_225-(.LCPI3_144+4))/2
	.short	(.LBB3_226-(.LCPI3_144+4))/2
	.short	(.LBB3_227-(.LCPI3_144+4))/2
	.short	(.LBB3_237-(.LCPI3_144+4))/2
	.short	(.LBB3_238-(.LCPI3_144+4))/2
	.short	(.LBB3_239-(.LCPI3_144+4))/2
	.short	(.LBB3_240-(.LCPI3_144+4))/2
	.short	(.LBB3_241-(.LCPI3_144+4))/2
	.short	(.LBB3_242-(.LCPI3_144+4))/2
	.short	(.LBB3_243-(.LCPI3_144+4))/2
	.short	(.LBB3_244-(.LCPI3_144+4))/2
	.short	(.LBB3_245-(.LCPI3_144+4))/2
	.short	(.LBB3_255-(.LCPI3_144+4))/2
	.short	(.LBB3_256-(.LCPI3_144+4))/2
	.short	(.LBB3_257-(.LCPI3_144+4))/2
	.short	(.LBB3_258-(.LCPI3_144+4))/2
	.short	(.LBB3_259-(.LCPI3_144+4))/2
	.short	(.LBB3_260-(.LCPI3_144+4))/2
	.short	(.LBB3_261-(.LCPI3_144+4))/2
	.short	(.LBB3_262-(.LCPI3_144+4))/2
	.short	(.LBB3_263-(.LCPI3_144+4))/2
	.short	(.LBB3_273-(.LCPI3_144+4))/2
	.short	(.LBB3_274-(.LCPI3_144+4))/2
	.short	(.LBB3_275-(.LCPI3_144+4))/2
	.short	(.LBB3_276-(.LCPI3_144+4))/2
	.short	(.LBB3_277-(.LCPI3_144+4))/2
	.short	(.LBB3_278-(.LCPI3_144+4))/2
	.short	(.LBB3_279-(.LCPI3_144+4))/2
	.short	(.LBB3_280-(.LCPI3_144+4))/2
	.short	(.LBB3_281-(.LCPI3_144+4))/2
	.p2align	1
.LBB3_3:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_145
.LPC3_0:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_4:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_146
.LPC3_1:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_5:
	ldr	r0, [sp, #4]
	rsb	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_147
.LPC3_2:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_6:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_148
.LPC3_3:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_7:
	ldr	r0, [sp, #4]
	movs	r1, #11
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_149
.LPC3_4:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_8:
	ldr	r0, [sp, #4]
	movs	r1, #13
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_150
.LPC3_5:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_9:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_151
.LPC3_6:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_10:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_152
.LPC3_7:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_11:
	ldr	r0, [sp, #4]
	rsb	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_153
.LPC3_8:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
	.p2align	2
@ %bb.12:
.LCPI3_145:
	.long	bias-(.LPC3_0+4)
	.p2align	2
@ %bb.13:
.LCPI3_146:
	.long	bias-(.LPC3_1+4)
	.p2align	2
@ %bb.14:
.LCPI3_147:
	.long	bias-(.LPC3_2+4)
	.p2align	2
@ %bb.15:
.LCPI3_148:
	.long	bias-(.LPC3_3+4)
	.p2align	2
@ %bb.16:
.LCPI3_149:
	.long	bias-(.LPC3_4+4)
	.p2align	2
@ %bb.17:
.LCPI3_150:
	.long	bias-(.LPC3_5+4)
	.p2align	2
@ %bb.18:
.LCPI3_151:
	.long	bias-(.LPC3_6+4)
	.p2align	2
@ %bb.19:
.LCPI3_152:
	.long	bias-(.LPC3_7+4)
	.p2align	2
@ %bb.20:
.LCPI3_153:
	.long	bias-(.LPC3_8+4)
	.p2align	1
.LBB3_21:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_154
.LPC3_9:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_22:
	ldr	r0, [sp, #4]
	movs	r1, #11
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_155
.LPC3_10:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_23:
	ldr	r0, [sp, #4]
	movs	r1, #13
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_156
.LPC3_11:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_24:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_157
.LPC3_12:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_25:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_158
.LPC3_13:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_26:
	ldr	r0, [sp, #4]
	rsb	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_159
.LPC3_14:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_27:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_160
.LPC3_15:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_28:
	ldr	r0, [sp, #4]
	movs	r1, #11
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_161
.LPC3_16:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_29:
	ldr	r0, [sp, #4]
	movs	r1, #13
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_162
.LPC3_17:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
	.p2align	2
@ %bb.30:
.LCPI3_154:
	.long	bias-(.LPC3_9+4)
	.p2align	2
@ %bb.31:
.LCPI3_155:
	.long	bias-(.LPC3_10+4)
	.p2align	2
@ %bb.32:
.LCPI3_156:
	.long	bias-(.LPC3_11+4)
	.p2align	2
@ %bb.33:
.LCPI3_157:
	.long	bias-(.LPC3_12+4)
	.p2align	2
@ %bb.34:
.LCPI3_158:
	.long	bias-(.LPC3_13+4)
	.p2align	2
@ %bb.35:
.LCPI3_159:
	.long	bias-(.LPC3_14+4)
	.p2align	2
@ %bb.36:
.LCPI3_160:
	.long	bias-(.LPC3_15+4)
	.p2align	2
@ %bb.37:
.LCPI3_161:
	.long	bias-(.LPC3_16+4)
	.p2align	2
@ %bb.38:
.LCPI3_162:
	.long	bias-(.LPC3_17+4)
	.p2align	1
.LBB3_39:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_163
.LPC3_18:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_40:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_164
.LPC3_19:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_41:
	ldr	r0, [sp, #4]
	rsb	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_165
.LPC3_20:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_42:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_166
.LPC3_21:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_43:
	ldr	r0, [sp, #4]
	movs	r1, #11
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_167
.LPC3_22:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_44:
	ldr	r0, [sp, #4]
	movs	r1, #13
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_168
.LPC3_23:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_45:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_169
.LPC3_24:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_46:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_170
.LPC3_25:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_47:
	ldr	r0, [sp, #4]
	rsb	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_171
.LPC3_26:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
	.p2align	2
@ %bb.48:
.LCPI3_163:
	.long	bias-(.LPC3_18+4)
	.p2align	2
@ %bb.49:
.LCPI3_164:
	.long	bias-(.LPC3_19+4)
	.p2align	2
@ %bb.50:
.LCPI3_165:
	.long	bias-(.LPC3_20+4)
	.p2align	2
@ %bb.51:
.LCPI3_166:
	.long	bias-(.LPC3_21+4)
	.p2align	2
@ %bb.52:
.LCPI3_167:
	.long	bias-(.LPC3_22+4)
	.p2align	2
@ %bb.53:
.LCPI3_168:
	.long	bias-(.LPC3_23+4)
	.p2align	2
@ %bb.54:
.LCPI3_169:
	.long	bias-(.LPC3_24+4)
	.p2align	2
@ %bb.55:
.LCPI3_170:
	.long	bias-(.LPC3_25+4)
	.p2align	2
@ %bb.56:
.LCPI3_171:
	.long	bias-(.LPC3_26+4)
	.p2align	1
.LBB3_57:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_172
.LPC3_27:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_58:
	ldr	r0, [sp, #4]
	movs	r1, #11
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_173
.LPC3_28:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_59:
	ldr	r0, [sp, #4]
	movs	r1, #13
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_174
.LPC3_29:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_60:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_175
.LPC3_30:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_61:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_176
.LPC3_31:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_62:
	ldr	r0, [sp, #4]
	rsb	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_177
.LPC3_32:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_63:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_178
.LPC3_33:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_64:
	ldr	r0, [sp, #4]
	movs	r1, #11
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_179
.LPC3_34:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_65:
	ldr	r0, [sp, #4]
	movs	r1, #13
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_180
.LPC3_35:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
	.p2align	2
@ %bb.66:
.LCPI3_172:
	.long	bias-(.LPC3_27+4)
	.p2align	2
@ %bb.67:
.LCPI3_173:
	.long	bias-(.LPC3_28+4)
	.p2align	2
@ %bb.68:
.LCPI3_174:
	.long	bias-(.LPC3_29+4)
	.p2align	2
@ %bb.69:
.LCPI3_175:
	.long	bias-(.LPC3_30+4)
	.p2align	2
@ %bb.70:
.LCPI3_176:
	.long	bias-(.LPC3_31+4)
	.p2align	2
@ %bb.71:
.LCPI3_177:
	.long	bias-(.LPC3_32+4)
	.p2align	2
@ %bb.72:
.LCPI3_178:
	.long	bias-(.LPC3_33+4)
	.p2align	2
@ %bb.73:
.LCPI3_179:
	.long	bias-(.LPC3_34+4)
	.p2align	2
@ %bb.74:
.LCPI3_180:
	.long	bias-(.LPC3_35+4)
	.p2align	1
.LBB3_75:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_181
.LPC3_36:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_76:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_182
.LPC3_37:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_77:
	ldr	r0, [sp, #4]
	rsb	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_183
.LPC3_38:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_78:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_184
.LPC3_39:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_79:
	ldr	r0, [sp, #4]
	movs	r1, #11
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_185
.LPC3_40:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_80:
	ldr	r0, [sp, #4]
	movs	r1, #13
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_186
.LPC3_41:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_81:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_187
.LPC3_42:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_82:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_188
.LPC3_43:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_83:
	ldr	r0, [sp, #4]
	rsb	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_189
.LPC3_44:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
	.p2align	2
@ %bb.84:
.LCPI3_181:
	.long	bias-(.LPC3_36+4)
	.p2align	2
@ %bb.85:
.LCPI3_182:
	.long	bias-(.LPC3_37+4)
	.p2align	2
@ %bb.86:
.LCPI3_183:
	.long	bias-(.LPC3_38+4)
	.p2align	2
@ %bb.87:
.LCPI3_184:
	.long	bias-(.LPC3_39+4)
	.p2align	2
@ %bb.88:
.LCPI3_185:
	.long	bias-(.LPC3_40+4)
	.p2align	2
@ %bb.89:
.LCPI3_186:
	.long	bias-(.LPC3_41+4)
	.p2align	2
@ %bb.90:
.LCPI3_187:
	.long	bias-(.LPC3_42+4)
	.p2align	2
@ %bb.91:
.LCPI3_188:
	.long	bias-(.LPC3_43+4)
	.p2align	2
@ %bb.92:
.LCPI3_189:
	.long	bias-(.LPC3_44+4)
	.p2align	1
.LBB3_93:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_190
.LPC3_45:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_94:
	ldr	r0, [sp, #4]
	movs	r1, #11
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_191
.LPC3_46:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_95:
	ldr	r0, [sp, #4]
	movs	r1, #13
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_192
.LPC3_47:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_96:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_193
.LPC3_48:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_97:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_194
.LPC3_49:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_98:
	ldr	r0, [sp, #4]
	rsb	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_195
.LPC3_50:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_99:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_196
.LPC3_51:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_100:
	ldr	r0, [sp, #4]
	movs	r1, #11
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_197
.LPC3_52:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_101:
	ldr	r0, [sp, #4]
	movs	r1, #13
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_198
.LPC3_53:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
	.p2align	2
@ %bb.102:
.LCPI3_190:
	.long	bias-(.LPC3_45+4)
	.p2align	2
@ %bb.103:
.LCPI3_191:
	.long	bias-(.LPC3_46+4)
	.p2align	2
@ %bb.104:
.LCPI3_192:
	.long	bias-(.LPC3_47+4)
	.p2align	2
@ %bb.105:
.LCPI3_193:
	.long	bias-(.LPC3_48+4)
	.p2align	2
@ %bb.106:
.LCPI3_194:
	.long	bias-(.LPC3_49+4)
	.p2align	2
@ %bb.107:
.LCPI3_195:
	.long	bias-(.LPC3_50+4)
	.p2align	2
@ %bb.108:
.LCPI3_196:
	.long	bias-(.LPC3_51+4)
	.p2align	2
@ %bb.109:
.LCPI3_197:
	.long	bias-(.LPC3_52+4)
	.p2align	2
@ %bb.110:
.LCPI3_198:
	.long	bias-(.LPC3_53+4)
	.p2align	1
.LBB3_111:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_199
.LPC3_54:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_112:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_200
.LPC3_55:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_113:
	ldr	r0, [sp, #4]
	rsb	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_201
.LPC3_56:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_114:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_202
.LPC3_57:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_115:
	ldr	r0, [sp, #4]
	movs	r1, #11
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_203
.LPC3_58:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_116:
	ldr	r0, [sp, #4]
	movs	r1, #13
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_204
.LPC3_59:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_117:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_205
.LPC3_60:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_118:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_206
.LPC3_61:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_119:
	ldr	r0, [sp, #4]
	rsb	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_207
.LPC3_62:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
	.p2align	2
@ %bb.120:
.LCPI3_199:
	.long	bias-(.LPC3_54+4)
	.p2align	2
@ %bb.121:
.LCPI3_200:
	.long	bias-(.LPC3_55+4)
	.p2align	2
@ %bb.122:
.LCPI3_201:
	.long	bias-(.LPC3_56+4)
	.p2align	2
@ %bb.123:
.LCPI3_202:
	.long	bias-(.LPC3_57+4)
	.p2align	2
@ %bb.124:
.LCPI3_203:
	.long	bias-(.LPC3_58+4)
	.p2align	2
@ %bb.125:
.LCPI3_204:
	.long	bias-(.LPC3_59+4)
	.p2align	2
@ %bb.126:
.LCPI3_205:
	.long	bias-(.LPC3_60+4)
	.p2align	2
@ %bb.127:
.LCPI3_206:
	.long	bias-(.LPC3_61+4)
	.p2align	2
@ %bb.128:
.LCPI3_207:
	.long	bias-(.LPC3_62+4)
	.p2align	1
.LBB3_129:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_208
.LPC3_63:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_130:
	ldr	r0, [sp, #4]
	movs	r1, #11
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_209
.LPC3_64:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_131:
	ldr	r0, [sp, #4]
	movs	r1, #13
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_210
.LPC3_65:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_132:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_211
.LPC3_66:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_133:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_212
.LPC3_67:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_134:
	ldr	r0, [sp, #4]
	rsb	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_213
.LPC3_68:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_135:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_214
.LPC3_69:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_136:
	ldr	r0, [sp, #4]
	movs	r1, #11
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_215
.LPC3_70:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_137:
	ldr	r0, [sp, #4]
	movs	r1, #13
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_216
.LPC3_71:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
	.p2align	2
@ %bb.138:
.LCPI3_208:
	.long	bias-(.LPC3_63+4)
	.p2align	2
@ %bb.139:
.LCPI3_209:
	.long	bias-(.LPC3_64+4)
	.p2align	2
@ %bb.140:
.LCPI3_210:
	.long	bias-(.LPC3_65+4)
	.p2align	2
@ %bb.141:
.LCPI3_211:
	.long	bias-(.LPC3_66+4)
	.p2align	2
@ %bb.142:
.LCPI3_212:
	.long	bias-(.LPC3_67+4)
	.p2align	2
@ %bb.143:
.LCPI3_213:
	.long	bias-(.LPC3_68+4)
	.p2align	2
@ %bb.144:
.LCPI3_214:
	.long	bias-(.LPC3_69+4)
	.p2align	2
@ %bb.145:
.LCPI3_215:
	.long	bias-(.LPC3_70+4)
	.p2align	2
@ %bb.146:
.LCPI3_216:
	.long	bias-(.LPC3_71+4)
	.p2align	1
.LBB3_147:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_217
.LPC3_72:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_148:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_218
.LPC3_73:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_149:
	ldr	r0, [sp, #4]
	rsb	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_219
.LPC3_74:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_150:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_220
.LPC3_75:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_151:
	ldr	r0, [sp, #4]
	movs	r1, #11
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_221
.LPC3_76:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_152:
	ldr	r0, [sp, #4]
	movs	r1, #13
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_222
.LPC3_77:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_153:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_223
.LPC3_78:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_154:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_224
.LPC3_79:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_155:
	ldr	r0, [sp, #4]
	rsb	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_225
.LPC3_80:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
	.p2align	2
@ %bb.156:
.LCPI3_217:
	.long	bias-(.LPC3_72+4)
	.p2align	2
@ %bb.157:
.LCPI3_218:
	.long	bias-(.LPC3_73+4)
	.p2align	2
@ %bb.158:
.LCPI3_219:
	.long	bias-(.LPC3_74+4)
	.p2align	2
@ %bb.159:
.LCPI3_220:
	.long	bias-(.LPC3_75+4)
	.p2align	2
@ %bb.160:
.LCPI3_221:
	.long	bias-(.LPC3_76+4)
	.p2align	2
@ %bb.161:
.LCPI3_222:
	.long	bias-(.LPC3_77+4)
	.p2align	2
@ %bb.162:
.LCPI3_223:
	.long	bias-(.LPC3_78+4)
	.p2align	2
@ %bb.163:
.LCPI3_224:
	.long	bias-(.LPC3_79+4)
	.p2align	2
@ %bb.164:
.LCPI3_225:
	.long	bias-(.LPC3_80+4)
	.p2align	1
.LBB3_165:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_226
.LPC3_81:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_166:
	ldr	r0, [sp, #4]
	movs	r1, #11
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_227
.LPC3_82:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_167:
	ldr	r0, [sp, #4]
	movs	r1, #13
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_228
.LPC3_83:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_168:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_229
.LPC3_84:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_169:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_230
.LPC3_85:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_170:
	ldr	r0, [sp, #4]
	rsb	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_231
.LPC3_86:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_171:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_232
.LPC3_87:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_172:
	ldr	r0, [sp, #4]
	movs	r1, #11
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_233
.LPC3_88:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_173:
	ldr	r0, [sp, #4]
	movs	r1, #13
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_234
.LPC3_89:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
	.p2align	2
@ %bb.174:
.LCPI3_226:
	.long	bias-(.LPC3_81+4)
	.p2align	2
@ %bb.175:
.LCPI3_227:
	.long	bias-(.LPC3_82+4)
	.p2align	2
@ %bb.176:
.LCPI3_228:
	.long	bias-(.LPC3_83+4)
	.p2align	2
@ %bb.177:
.LCPI3_229:
	.long	bias-(.LPC3_84+4)
	.p2align	2
@ %bb.178:
.LCPI3_230:
	.long	bias-(.LPC3_85+4)
	.p2align	2
@ %bb.179:
.LCPI3_231:
	.long	bias-(.LPC3_86+4)
	.p2align	2
@ %bb.180:
.LCPI3_232:
	.long	bias-(.LPC3_87+4)
	.p2align	2
@ %bb.181:
.LCPI3_233:
	.long	bias-(.LPC3_88+4)
	.p2align	2
@ %bb.182:
.LCPI3_234:
	.long	bias-(.LPC3_89+4)
	.p2align	1
.LBB3_183:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_235
.LPC3_90:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_184:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_236
.LPC3_91:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_185:
	ldr	r0, [sp, #4]
	rsb	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_237
.LPC3_92:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_186:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_238
.LPC3_93:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_187:
	ldr	r0, [sp, #4]
	movs	r1, #11
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_239
.LPC3_94:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_188:
	ldr	r0, [sp, #4]
	movs	r1, #13
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_240
.LPC3_95:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_189:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_241
.LPC3_96:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_190:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_242
.LPC3_97:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_191:
	ldr	r0, [sp, #4]
	rsb	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_243
.LPC3_98:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
	.p2align	2
@ %bb.192:
.LCPI3_235:
	.long	bias-(.LPC3_90+4)
	.p2align	2
@ %bb.193:
.LCPI3_236:
	.long	bias-(.LPC3_91+4)
	.p2align	2
@ %bb.194:
.LCPI3_237:
	.long	bias-(.LPC3_92+4)
	.p2align	2
@ %bb.195:
.LCPI3_238:
	.long	bias-(.LPC3_93+4)
	.p2align	2
@ %bb.196:
.LCPI3_239:
	.long	bias-(.LPC3_94+4)
	.p2align	2
@ %bb.197:
.LCPI3_240:
	.long	bias-(.LPC3_95+4)
	.p2align	2
@ %bb.198:
.LCPI3_241:
	.long	bias-(.LPC3_96+4)
	.p2align	2
@ %bb.199:
.LCPI3_242:
	.long	bias-(.LPC3_97+4)
	.p2align	2
@ %bb.200:
.LCPI3_243:
	.long	bias-(.LPC3_98+4)
	.p2align	1
.LBB3_201:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_244
.LPC3_99:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_202:
	ldr	r0, [sp, #4]
	movs	r1, #11
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_245
.LPC3_100:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_203:
	ldr	r0, [sp, #4]
	movs	r1, #13
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_246
.LPC3_101:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_204:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_247
.LPC3_102:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_205:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_248
.LPC3_103:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_206:
	ldr	r0, [sp, #4]
	rsb	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_249
.LPC3_104:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_207:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_250
.LPC3_105:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_208:
	ldr	r0, [sp, #4]
	movs	r1, #11
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_251
.LPC3_106:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_209:
	ldr	r0, [sp, #4]
	movs	r1, #13
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_252
.LPC3_107:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
	.p2align	2
@ %bb.210:
.LCPI3_244:
	.long	bias-(.LPC3_99+4)
	.p2align	2
@ %bb.211:
.LCPI3_245:
	.long	bias-(.LPC3_100+4)
	.p2align	2
@ %bb.212:
.LCPI3_246:
	.long	bias-(.LPC3_101+4)
	.p2align	2
@ %bb.213:
.LCPI3_247:
	.long	bias-(.LPC3_102+4)
	.p2align	2
@ %bb.214:
.LCPI3_248:
	.long	bias-(.LPC3_103+4)
	.p2align	2
@ %bb.215:
.LCPI3_249:
	.long	bias-(.LPC3_104+4)
	.p2align	2
@ %bb.216:
.LCPI3_250:
	.long	bias-(.LPC3_105+4)
	.p2align	2
@ %bb.217:
.LCPI3_251:
	.long	bias-(.LPC3_106+4)
	.p2align	2
@ %bb.218:
.LCPI3_252:
	.long	bias-(.LPC3_107+4)
	.p2align	1
.LBB3_219:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_253
.LPC3_108:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_220:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_254
.LPC3_109:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_221:
	ldr	r0, [sp, #4]
	rsb	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_255
.LPC3_110:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_222:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_256
.LPC3_111:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_223:
	ldr	r0, [sp, #4]
	movs	r1, #11
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_257
.LPC3_112:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_224:
	ldr	r0, [sp, #4]
	movs	r1, #13
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_258
.LPC3_113:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_225:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_259
.LPC3_114:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_226:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_260
.LPC3_115:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_227:
	ldr	r0, [sp, #4]
	rsb	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_261
.LPC3_116:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
	.p2align	2
@ %bb.228:
.LCPI3_253:
	.long	bias-(.LPC3_108+4)
	.p2align	2
@ %bb.229:
.LCPI3_254:
	.long	bias-(.LPC3_109+4)
	.p2align	2
@ %bb.230:
.LCPI3_255:
	.long	bias-(.LPC3_110+4)
	.p2align	2
@ %bb.231:
.LCPI3_256:
	.long	bias-(.LPC3_111+4)
	.p2align	2
@ %bb.232:
.LCPI3_257:
	.long	bias-(.LPC3_112+4)
	.p2align	2
@ %bb.233:
.LCPI3_258:
	.long	bias-(.LPC3_113+4)
	.p2align	2
@ %bb.234:
.LCPI3_259:
	.long	bias-(.LPC3_114+4)
	.p2align	2
@ %bb.235:
.LCPI3_260:
	.long	bias-(.LPC3_115+4)
	.p2align	2
@ %bb.236:
.LCPI3_261:
	.long	bias-(.LPC3_116+4)
	.p2align	1
.LBB3_237:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_262
.LPC3_117:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_238:
	ldr	r0, [sp, #4]
	movs	r1, #11
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_263
.LPC3_118:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_239:
	ldr	r0, [sp, #4]
	movs	r1, #13
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_264
.LPC3_119:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_240:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_265
.LPC3_120:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_241:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_266
.LPC3_121:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_242:
	ldr	r0, [sp, #4]
	rsb	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_267
.LPC3_122:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_243:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_268
.LPC3_123:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_244:
	ldr	r0, [sp, #4]
	movs	r1, #11
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_269
.LPC3_124:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b.w	.LBB3_283
.LBB3_245:
	ldr	r0, [sp, #4]
	movs	r1, #13
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_270
.LPC3_125:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_283
	.p2align	2
@ %bb.246:
.LCPI3_262:
	.long	bias-(.LPC3_117+4)
	.p2align	2
@ %bb.247:
.LCPI3_263:
	.long	bias-(.LPC3_118+4)
	.p2align	2
@ %bb.248:
.LCPI3_264:
	.long	bias-(.LPC3_119+4)
	.p2align	2
@ %bb.249:
.LCPI3_265:
	.long	bias-(.LPC3_120+4)
	.p2align	2
@ %bb.250:
.LCPI3_266:
	.long	bias-(.LPC3_121+4)
	.p2align	2
@ %bb.251:
.LCPI3_267:
	.long	bias-(.LPC3_122+4)
	.p2align	2
@ %bb.252:
.LCPI3_268:
	.long	bias-(.LPC3_123+4)
	.p2align	2
@ %bb.253:
.LCPI3_269:
	.long	bias-(.LPC3_124+4)
	.p2align	2
@ %bb.254:
.LCPI3_270:
	.long	bias-(.LPC3_125+4)
	.p2align	1
.LBB3_255:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_271
.LPC3_126:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_283
.LBB3_256:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_272
.LPC3_127:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_283
.LBB3_257:
	ldr	r0, [sp, #4]
	rsb	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_273
.LPC3_128:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_283
.LBB3_258:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_274
.LPC3_129:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_283
.LBB3_259:
	ldr	r0, [sp, #4]
	movs	r1, #11
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_275
.LPC3_130:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_283
.LBB3_260:
	ldr	r0, [sp, #4]
	movs	r1, #13
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_276
.LPC3_131:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_283
.LBB3_261:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_277
.LPC3_132:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_283
.LBB3_262:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_278
.LPC3_133:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_283
.LBB3_263:
	ldr	r0, [sp, #4]
	rsb	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_279
.LPC3_134:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_283
	.p2align	2
@ %bb.264:
.LCPI3_271:
	.long	bias-(.LPC3_126+4)
	.p2align	2
@ %bb.265:
.LCPI3_272:
	.long	bias-(.LPC3_127+4)
	.p2align	2
@ %bb.266:
.LCPI3_273:
	.long	bias-(.LPC3_128+4)
	.p2align	2
@ %bb.267:
.LCPI3_274:
	.long	bias-(.LPC3_129+4)
	.p2align	2
@ %bb.268:
.LCPI3_275:
	.long	bias-(.LPC3_130+4)
	.p2align	2
@ %bb.269:
.LCPI3_276:
	.long	bias-(.LPC3_131+4)
	.p2align	2
@ %bb.270:
.LCPI3_277:
	.long	bias-(.LPC3_132+4)
	.p2align	2
@ %bb.271:
.LCPI3_278:
	.long	bias-(.LPC3_133+4)
	.p2align	2
@ %bb.272:
.LCPI3_279:
	.long	bias-(.LPC3_134+4)
	.p2align	1
.LBB3_273:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_135
.LPC3_135:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_283
.LBB3_274:
	ldr	r0, [sp, #4]
	movs	r1, #11
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_136
.LPC3_136:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_283
.LBB3_275:
	ldr	r0, [sp, #4]
	movs	r1, #13
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_137
.LPC3_137:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_283
.LBB3_276:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_138
.LPC3_138:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_283
.LBB3_277:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_139
.LPC3_139:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_283
.LBB3_278:
	ldr	r0, [sp, #4]
	rsb	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_140
.LPC3_140:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_283
.LBB3_279:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_141
.LPC3_141:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_283
.LBB3_280:
	ldr	r0, [sp, #4]
	movs	r1, #11
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_142
.LPC3_142:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_283
.LBB3_281:
	ldr	r0, [sp, #4]
	movs	r1, #13
	muls	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eors	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #7
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_143
.LPC3_143:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #16
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	movw	r1, #31153
	movt	r1, #40503
	muls	r0, r1, r0
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor.w	r0, r0, r0, lsr #15
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_283
.LBB3_282:
	movs	r0, #1
	str	r0, [sp, #12]
	b	.LBB3_283
.LBB3_283:
	ldr	r0, [sp, #12]
	add	sp, #16
	bx	lr
	.p2align	2
@ %bb.284:
.LCPI3_135:
	.long	bias-(.LPC3_135+4)
.LCPI3_136:
	.long	bias-(.LPC3_136+4)
.LCPI3_137:
	.long	bias-(.LPC3_137+4)
.LCPI3_138:
	.long	bias-(.LPC3_138+4)
.LCPI3_139:
	.long	bias-(.LPC3_139+4)
.LCPI3_140:
	.long	bias-(.LPC3_140+4)
.LCPI3_141:
	.long	bias-(.LPC3_141+4)
.LCPI3_142:
	.long	bias-(.LPC3_142+4)
.LCPI3_143:
	.long	bias-(.LPC3_143+4)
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
	.save	{r7, lr}
	push	{r7, lr}
	.pad	#32
	sub	sp, #32
	movs	r0, #17
	str	r0, [sp, #28]
	ldr	r1, .LCPI4_0
.LPC4_0:
	add	r1, pc
	ldr	r0, .LCPI4_1
.LPC4_1:
	add	r0, pc
	str	r0, [r1]
	mvn	r0, #8
	str	r0, [sp, #24]
	b	.LBB4_1
.LBB4_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #24]
	cmp.w	r0, #260
	bge	.LBB4_9
	b	.LBB4_2
.LBB4_2:                                @   in Loop: Header=BB4_1 Depth=1
	ldr	r1, [sp, #28]
	rsb	r0, r1, r1, lsl #5
	str	r0, [sp, #12]                   @ 4-byte Spill
	ldr	r0, [sp, #24]
	bl	small
	mov	r1, r0
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	add	r0, r1
	str	r0, [sp, #28]
	ldr	r1, [sp, #28]
	rsb	r0, r1, r1, lsl #5
	str	r0, [sp, #16]                   @ 4-byte Spill
	ldr	r0, [sp, #24]
	bl	medium
	mov	r1, r0
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	add	r0, r1
	str	r0, [sp, #28]
	ldr	r1, [sp, #28]
	rsb	r0, r1, r1, lsl #5
	str	r0, [sp, #20]                   @ 4-byte Spill
	ldr	r0, [sp, #24]
	bl	large
	mov	r1, r0
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	add	r0, r1
	str	r0, [sp, #28]
	ldr	r0, .LCPI4_2
.LPC4_2:
	add	r0, pc
	ldr	r0, [r0]
	cbz	r0, .LBB4_4
	b	.LBB4_3
.LBB4_3:                                @   in Loop: Header=BB4_1 Depth=1
	ldr	r0, .LCPI4_3
.LPC4_3:
	add	r0, pc
	ldr	r1, [r0]
	ldr	r0, [sp, #24]
	blx	r1
	str	r0, [sp, #8]                    @ 4-byte Spill
	b	.LBB4_5
.LBB4_4:                                @   in Loop: Header=BB4_1 Depth=1
	movs	r0, #5
	str	r0, [sp, #8]                    @ 4-byte Spill
	b	.LBB4_5
.LBB4_5:                                @   in Loop: Header=BB4_1 Depth=1
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	ldr	r0, [sp, #28]
	add	r0, r1
	str	r0, [sp, #28]
	ldr	r1, [sp, #28]
	rsb	r0, r1, r1, lsl #5
	str	r0, [sp, #4]                    @ 4-byte Spill
	ldr	r0, [sp, #24]
	bl	gaps
	mov	r1, r0
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	add	r0, r1
	str	r0, [sp, #28]
	ldr	r0, [sp, #24]
	asrs	r1, r0, #31
	add.w	r1, r0, r1, lsr #28
	bic	r1, r1, #15
	subs	r0, r0, r1
	cbnz	r0, .LBB4_7
	b	.LBB4_6
.LBB4_6:                                @   in Loop: Header=BB4_1 Depth=1
	ldr	r0, [sp, #28]
	movs	r1, #0
	bl	print_num
	b	.LBB4_7
.LBB4_7:                                @   in Loop: Header=BB4_1 Depth=1
	b	.LBB4_8
.LBB4_8:                                @   in Loop: Header=BB4_1 Depth=1
	ldr	r0, [sp, #24]
	adds	r0, #1
	str	r0, [sp, #24]
	b	.LBB4_1
.LBB4_9:
	ldr	r0, [sp, #28]
	movs	r1, #0
	str	r1, [sp]                        @ 4-byte Spill
	bl	print_num
	ldr	r0, [sp]                        @ 4-byte Reload
	add	sp, #32
	pop	{r7, pc}
	.p2align	2
@ %bb.10:
.LCPI4_0:
	.long	hook-(.LPC4_0+4)
.LCPI4_1:
	.long	twice-(.LPC4_1+4)
.LCPI4_2:
	.long	hook-(.LPC4_2+4)
.LCPI4_3:
	.long	hook-(.LPC4_3+4)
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
	.pad	#4
	sub	sp, #4
	str	r0, [sp]
	ldr	r1, [sp]
	ldr	r0, .LCPI5_0
.LPC5_0:
	add	r0, pc
	ldr	r0, [r0]
	add.w	r0, r0, r1, lsl #1
	add	sp, #4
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
	b	.LBB6_1
.LBB6_1:                                @ =>This Inner Loop Header: Depth=1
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
	b	.LBB6_2
.LBB6_2:                                @   in Loop: Header=BB6_1 Depth=1
	ldr	r0, [sp, #32]
	ldr	r1, [sp, #36]
	orrs	r0, r1
	cmp	r0, #0
	bne	.LBB6_1
	b	.LBB6_3
.LBB6_3:
	ldr	r1, [sp, #4]
	add	r0, sp, #8
	add	r0, r1
	rsb.w	r1, r1, #24
	bl	print
	add	sp, #40
	pop	{r7, pc}
.Lfunc_end6:
	.size	print_num, .Lfunc_end6-print_num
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
.Lfunc_end7:
	.size	print, .Lfunc_end7-print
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
.Lfunc_end8:
	.size	sys3, .Lfunc_end8-sys3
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
	.addrsig_sym small
	.addrsig_sym medium
	.addrsig_sym gaps
	.addrsig_sym large
	.addrsig_sym twice
	.addrsig_sym print_num
	.addrsig_sym print
	.addrsig_sym sys3
	.addrsig_sym bias
	.addrsig_sym hook
	.eabi_attribute	30, 6	@ Tag_ABI_optimization_goals

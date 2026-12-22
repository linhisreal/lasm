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
	.code	32                              @ @small
small:
	.fnstart
@ %bb.0:
	cmp	r0, #7
	mvnhi	r0, #0
	bxhi	lr
.LBB0_1:
	adr	r2, .LJTI0_0
	ldr	r0, [r2, r0, lsl #2]
	add	pc, r2, r0
@ %bb.2:
	.p2align	2
.LJTI0_0:
	.long	.LBB0_3-.LJTI0_0
	.long	.LBB0_10-.LJTI0_0
	.long	.LBB0_6-.LJTI0_0
	.long	.LBB0_7-.LJTI0_0
	.long	.LBB0_4-.LJTI0_0
	.long	.LBB0_11-.LJTI0_0
	.long	.LBB0_13-.LJTI0_0
	.long	.LBB0_8-.LJTI0_0
.LBB0_3:
	add	r0, r1, r1, lsl #1
	b	.LBB0_5
.LBB0_4:
	add	r0, r1, r1, lsl #2
.LBB0_5:
	ldr	r1, .LCPI0_0
.LPC0_0:
	ldr	r1, [pc, r1]
	add	r0, r1, r0
	bx	lr
.LBB0_6:
	add	r0, r1, r1, lsl #1
	b	.LBB0_14
.LBB0_7:
	add	r0, r1, r1, lsl #1
	b	.LBB0_9
.LBB0_8:
	add	r0, r1, r1, lsl #2
.LBB0_9:
	ldr	r1, .LCPI0_3
.LPC0_3:
	ldr	r1, [pc, r1]
	add	r0, r0, r1
	add	r0, r0, #9
	bx	lr
.LBB0_10:
	add	r0, r1, r1, lsl #1
	b	.LBB0_12
.LBB0_11:
	add	r0, r1, r1, lsl #2
.LBB0_12:
	ldr	r1, .LCPI0_1
.LPC0_1:
	ldr	r1, [pc, r1]
	add	r0, r0, r1
	add	r0, r0, #7
	bx	lr
.LBB0_13:
	add	r0, r1, r1, lsl #2
.LBB0_14:
	ldr	r1, .LCPI0_2
.LPC0_2:
	ldr	r1, [pc, r1]
	add	r0, r0, r1
	add	r0, r0, #1
	bx	lr
	.p2align	2
@ %bb.15:
.LCPI0_0:
	.long	bias-(.LPC0_0+8)
.LCPI0_1:
	.long	bias-(.LPC0_1+8)
.LCPI0_2:
	.long	bias-(.LPC0_2+8)
.LCPI0_3:
	.long	bias-(.LPC0_3+8)
.Lfunc_end0:
	.size	small, .Lfunc_end0-small
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	medium                          @ -- Begin function medium
	.p2align	2
	.type	medium,%function
	.code	32                              @ @medium
medium:
	.fnstart
@ %bb.0:
	cmp	r0, #15
	bxhi	lr
.LBB1_1:
	adr	r2, .LJTI1_0
	ldr	r0, [r2, r0, lsl #2]
	add	pc, r2, r0
@ %bb.2:
	.p2align	2
.LJTI1_0:
	.long	.LBB1_3-.LJTI1_0
	.long	.LBB1_13-.LJTI1_0
	.long	.LBB1_9-.LJTI1_0
	.long	.LBB1_11-.LJTI1_0
	.long	.LBB1_6-.LJTI1_0
	.long	.LBB1_14-.LJTI1_0
	.long	.LBB1_16-.LJTI1_0
	.long	.LBB1_12-.LJTI1_0
	.long	.LBB1_19-.LJTI1_0
	.long	.LBB1_8-.LJTI1_0
	.long	.LBB1_17-.LJTI1_0
	.long	.LBB1_5-.LJTI1_0
	.long	.LBB1_7-.LJTI1_0
	.long	.LBB1_15-.LJTI1_0
	.long	.LBB1_4-.LJTI1_0
	.long	.LBB1_10-.LJTI1_0
.LBB1_3:
	add	r0, r1, r1, lsl #1
	movw	r1, #17767
	movt	r1, #291
	eor	r0, r0, r1
	ldr	r1, .LCPI1_0
	add	r0, r0, r0, lsl #5
.LPC1_0:
	ldr	r1, [pc, r1]
	eor	r0, r0, r0, lsr #7
	add	r0, r1, r0
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #3
	b	.LBB1_20
.LBB1_4:
	mov	r0, #21
	mul	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	add	r0, r0, #1
	eor	r0, r0, r1
	ldr	r1, .LCPI1_12
	add	r0, r0, r0, lsl #5
.LPC1_12:
	ldr	r1, [pc, r1]
	eor	r0, r0, r0, lsr #7
	add	r0, r1, r0
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #22
	b	.LBB1_20
.LBB1_5:
	mov	r0, #11
	mul	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	add	r0, r0, #9
	eor	r0, r0, r1
	ldr	r1, .LCPI1_9
	add	r0, r0, r0, lsl #5
.LPC1_9:
	ldr	r1, [pc, r1]
	eor	r0, r0, r0, lsr #7
	add	r0, r1, r0
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #20
	b	.LBB1_20
.LBB1_6:
	add	r0, r1, r1, lsl #2
	movw	r1, #17767
	movt	r1, #291
	eor	r0, r0, r1
	ldr	r1, .LCPI1_4
	add	r0, r0, r0, lsl #5
.LPC1_4:
	ldr	r1, [pc, r1]
	eor	r0, r0, r0, lsr #7
	add	r0, r1, r0
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #5
	b	.LBB1_20
.LBB1_7:
	mov	r0, #21
	mul	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eor	r0, r0, r1
	ldr	r1, .LCPI1_10
	add	r0, r0, r0, lsl #5
.LPC1_10:
	ldr	r1, [pc, r1]
	eor	r0, r0, r0, lsr #7
	add	r0, r1, r0
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #21
	b	.LBB1_20
.LBB1_8:
	mov	r0, #11
	mul	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	add	r0, r0, #7
	eor	r0, r0, r1
	ldr	r1, .LCPI1_8
	add	r0, r0, r0, lsl #5
.LPC1_8:
	ldr	r1, [pc, r1]
	eor	r0, r0, r0, lsr #7
	add	r0, r1, r0
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #18
	b	.LBB1_20
.LBB1_9:
	add	r0, r1, r1, lsl #1
	movw	r1, #17767
	movt	r1, #291
	add	r0, r0, #1
	eor	r0, r0, r1
	ldr	r1, .LCPI1_2
	add	r0, r0, r0, lsl #5
.LPC1_2:
	ldr	r1, [pc, r1]
	eor	r0, r0, r0, lsr #7
	add	r0, r1, r0
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #4
	b	.LBB1_20
.LBB1_10:
	mov	r0, #21
	mul	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	add	r0, r0, #9
	eor	r0, r0, r1
	ldr	r1, .LCPI1_13
	add	r0, r0, r0, lsl #5
.LPC1_13:
	ldr	r1, [pc, r1]
	eor	r0, r0, r0, lsr #7
	add	r0, r1, r0
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #30
	b	.LBB1_20
.LBB1_11:
	add	r0, r1, r1, lsl #1
	add	r0, r0, #9
	b	.LBB1_18
.LBB1_12:
	add	r0, r1, r1, lsl #2
	movw	r1, #17767
	movt	r1, #291
	add	r0, r0, #9
	eor	r0, r0, r1
	ldr	r1, .LCPI1_6
	add	r0, r0, r0, lsl #5
.LPC1_6:
	ldr	r1, [pc, r1]
	eor	r0, r0, r0, lsr #7
	add	r0, r1, r0
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #14
	b	.LBB1_20
.LBB1_13:
	add	r0, r1, r1, lsl #1
	movw	r1, #17767
	movt	r1, #291
	add	r0, r0, #7
	eor	r0, r0, r1
	ldr	r1, .LCPI1_1
	add	r0, r0, r0, lsl #5
.LPC1_1:
	ldr	r1, [pc, r1]
	eor	r0, r0, r0, lsr #7
	add	r0, r1, r0
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #10
	b	.LBB1_20
.LBB1_14:
	add	r0, r1, r1, lsl #2
	add	r0, r0, #7
	b	.LBB1_18
.LBB1_15:
	mov	r0, #21
	mul	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	add	r0, r0, #7
	eor	r0, r0, r1
	ldr	r1, .LCPI1_11
	add	r0, r0, r0, lsl #5
.LPC1_11:
	ldr	r1, [pc, r1]
	eor	r0, r0, r0, lsr #7
	add	r0, r1, r0
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #28
	b	.LBB1_20
.LBB1_16:
	add	r0, r1, r1, lsl #2
	movw	r1, #17767
	movt	r1, #291
	add	r0, r0, #1
	eor	r0, r0, r1
	ldr	r1, .LCPI1_5
	add	r0, r0, r0, lsl #5
.LPC1_5:
	ldr	r1, [pc, r1]
	eor	r0, r0, r0, lsr #7
	add	r0, r1, r0
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #6
	b	.LBB1_20
.LBB1_17:
	mov	r0, #11
	mul	r0, r1, r0
	add	r0, r0, #1
.LBB1_18:
	movw	r1, #17767
	movt	r1, #291
	eor	r0, r0, r1
	ldr	r1, .LCPI1_3
	add	r0, r0, r0, lsl #5
.LPC1_3:
	ldr	r1, [pc, r1]
	eor	r0, r0, r0, lsr #7
	add	r0, r1, r0
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #12
	b	.LBB1_20
.LBB1_19:
	mov	r0, #11
	mul	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eor	r0, r0, r1
	ldr	r1, .LCPI1_7
	add	r0, r0, r0, lsl #5
.LPC1_7:
	ldr	r1, [pc, r1]
	eor	r0, r0, r0, lsr #7
	add	r0, r1, r0
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #11
.LBB1_20:
	movw	r1, #31153
	movt	r1, #40503
	mul	r0, r0, r1
	eor	r0, r0, r0, lsr #15
	bx	lr
	.p2align	2
@ %bb.21:
.LCPI1_0:
	.long	bias-(.LPC1_0+8)
.LCPI1_1:
	.long	bias-(.LPC1_1+8)
.LCPI1_2:
	.long	bias-(.LPC1_2+8)
.LCPI1_3:
	.long	bias-(.LPC1_3+8)
.LCPI1_4:
	.long	bias-(.LPC1_4+8)
.LCPI1_5:
	.long	bias-(.LPC1_5+8)
.LCPI1_6:
	.long	bias-(.LPC1_6+8)
.LCPI1_7:
	.long	bias-(.LPC1_7+8)
.LCPI1_8:
	.long	bias-(.LPC1_8+8)
.LCPI1_9:
	.long	bias-(.LPC1_9+8)
.LCPI1_10:
	.long	bias-(.LPC1_10+8)
.LCPI1_11:
	.long	bias-(.LPC1_11+8)
.LCPI1_12:
	.long	bias-(.LPC1_12+8)
.LCPI1_13:
	.long	bias-(.LPC1_13+8)
.Lfunc_end1:
	.size	medium, .Lfunc_end1-medium
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	gaps                            @ -- Begin function gaps
	.p2align	2
	.type	gaps,%function
	.code	32                              @ @gaps
gaps:
	.fnstart
@ %bb.0:
	add	r2, r0, #7
	cmp	r2, #10
	bhi	.LBB2_9
@ %bb.1:
	adr	r3, .LJTI2_0
	ldr	r2, [r3, r2, lsl #2]
	add	pc, r3, r2
@ %bb.2:
	.p2align	2
.LJTI2_0:
	.long	.LBB2_3-.LJTI2_0
	.long	.LBB2_9-.LJTI2_0
	.long	.LBB2_4-.LJTI2_0
	.long	.LBB2_5-.LJTI2_0
	.long	.LBB2_9-.LJTI2_0
	.long	.LBB2_6-.LJTI2_0
	.long	.LBB2_9-.LJTI2_0
	.long	.LBB2_10-.LJTI2_0
	.long	.LBB2_7-.LJTI2_0
	.long	.LBB2_9-.LJTI2_0
	.long	.LBB2_8-.LJTI2_0
.LBB2_3:
	add	r1, r1, #3
.LBB2_4:
	add	r1, r1, r1, lsl #2
.LBB2_5:
	ldr	r2, .LCPI2_0
	mov	r3, #0
.LPC2_0:
	add	r2, pc, r2
	str	r3, [r2]
.LBB2_6:
	eor	r0, r1, r0
	bx	lr
.LBB2_7:
	ldr	r0, .LCPI2_1
.LPC2_1:
	ldr	r0, [pc, r0]
	sub	r1, r1, r0
.LBB2_8:
	mvn	r1, r1
.LBB2_9:
	mov	r0, r1
	bx	lr
.LBB2_10:
	mov	r0, #3
	b	medium
	.p2align	2
@ %bb.11:
.LCPI2_0:
	.long	hook-(.LPC2_0+8)
.LCPI2_1:
	.long	bias-(.LPC2_1+8)
.Lfunc_end2:
	.size	gaps, .Lfunc_end2-gaps
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	large                           @ -- Begin function large
	.p2align	2
	.type	large,%function
	.code	32                              @ @large
large:
	.fnstart
@ %bb.0:
	sub	r0, r0, #100
	cmp	r0, #143
	bhi	.LBB3_10
@ %bb.1:
	adr	r2, .LJTI3_0
	ldr	r0, [r2, r0, lsl #2]
	add	pc, r2, r0
@ %bb.2:
	.p2align	2
.LJTI3_0:
	.long	.LBB3_3-.LJTI3_0
	.long	.LBB3_7-.LJTI3_0
	.long	.LBB3_5-.LJTI3_0
	.long	.LBB3_6-.LJTI3_0
	.long	.LBB3_4-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_3-.LJTI3_0
	.long	.LBB3_7-.LJTI3_0
	.long	.LBB3_5-.LJTI3_0
	.long	.LBB3_6-.LJTI3_0
	.long	.LBB3_4-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_3-.LJTI3_0
	.long	.LBB3_7-.LJTI3_0
	.long	.LBB3_5-.LJTI3_0
	.long	.LBB3_6-.LJTI3_0
	.long	.LBB3_4-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_3-.LJTI3_0
	.long	.LBB3_7-.LJTI3_0
	.long	.LBB3_5-.LJTI3_0
	.long	.LBB3_6-.LJTI3_0
	.long	.LBB3_4-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_3-.LJTI3_0
	.long	.LBB3_7-.LJTI3_0
	.long	.LBB3_5-.LJTI3_0
	.long	.LBB3_6-.LJTI3_0
	.long	.LBB3_4-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_3-.LJTI3_0
	.long	.LBB3_7-.LJTI3_0
	.long	.LBB3_5-.LJTI3_0
	.long	.LBB3_6-.LJTI3_0
	.long	.LBB3_4-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_3-.LJTI3_0
	.long	.LBB3_7-.LJTI3_0
	.long	.LBB3_5-.LJTI3_0
	.long	.LBB3_6-.LJTI3_0
	.long	.LBB3_4-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_3-.LJTI3_0
	.long	.LBB3_7-.LJTI3_0
	.long	.LBB3_5-.LJTI3_0
	.long	.LBB3_6-.LJTI3_0
	.long	.LBB3_4-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_3-.LJTI3_0
	.long	.LBB3_7-.LJTI3_0
	.long	.LBB3_5-.LJTI3_0
	.long	.LBB3_6-.LJTI3_0
	.long	.LBB3_4-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_3-.LJTI3_0
	.long	.LBB3_7-.LJTI3_0
	.long	.LBB3_5-.LJTI3_0
	.long	.LBB3_6-.LJTI3_0
	.long	.LBB3_4-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_3-.LJTI3_0
	.long	.LBB3_7-.LJTI3_0
	.long	.LBB3_5-.LJTI3_0
	.long	.LBB3_6-.LJTI3_0
	.long	.LBB3_4-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_3-.LJTI3_0
	.long	.LBB3_7-.LJTI3_0
	.long	.LBB3_5-.LJTI3_0
	.long	.LBB3_6-.LJTI3_0
	.long	.LBB3_4-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_3-.LJTI3_0
	.long	.LBB3_7-.LJTI3_0
	.long	.LBB3_5-.LJTI3_0
	.long	.LBB3_6-.LJTI3_0
	.long	.LBB3_4-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_3-.LJTI3_0
	.long	.LBB3_7-.LJTI3_0
	.long	.LBB3_5-.LJTI3_0
	.long	.LBB3_6-.LJTI3_0
	.long	.LBB3_4-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_3-.LJTI3_0
	.long	.LBB3_7-.LJTI3_0
	.long	.LBB3_5-.LJTI3_0
	.long	.LBB3_6-.LJTI3_0
	.long	.LBB3_4-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_3-.LJTI3_0
	.long	.LBB3_7-.LJTI3_0
	.long	.LBB3_5-.LJTI3_0
	.long	.LBB3_6-.LJTI3_0
	.long	.LBB3_4-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_3-.LJTI3_0
	.long	.LBB3_7-.LJTI3_0
	.long	.LBB3_5-.LJTI3_0
	.long	.LBB3_6-.LJTI3_0
	.long	.LBB3_4-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_3-.LJTI3_0
	.long	.LBB3_7-.LJTI3_0
	.long	.LBB3_5-.LJTI3_0
	.long	.LBB3_6-.LJTI3_0
	.long	.LBB3_4-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_3-.LJTI3_0
	.long	.LBB3_7-.LJTI3_0
	.long	.LBB3_5-.LJTI3_0
	.long	.LBB3_6-.LJTI3_0
	.long	.LBB3_4-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_3-.LJTI3_0
	.long	.LBB3_7-.LJTI3_0
	.long	.LBB3_5-.LJTI3_0
	.long	.LBB3_6-.LJTI3_0
	.long	.LBB3_4-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_3-.LJTI3_0
	.long	.LBB3_7-.LJTI3_0
	.long	.LBB3_5-.LJTI3_0
	.long	.LBB3_6-.LJTI3_0
	.long	.LBB3_4-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_3-.LJTI3_0
	.long	.LBB3_7-.LJTI3_0
	.long	.LBB3_5-.LJTI3_0
	.long	.LBB3_6-.LJTI3_0
	.long	.LBB3_4-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_3-.LJTI3_0
	.long	.LBB3_7-.LJTI3_0
	.long	.LBB3_5-.LJTI3_0
	.long	.LBB3_6-.LJTI3_0
	.long	.LBB3_4-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_3-.LJTI3_0
	.long	.LBB3_7-.LJTI3_0
	.long	.LBB3_5-.LJTI3_0
	.long	.LBB3_6-.LJTI3_0
	.long	.LBB3_4-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
.LBB3_3:
	add	r0, r1, r1, lsl #1
	movw	r1, #17767
	movt	r1, #291
	eor	r0, r0, r1
	ldr	r1, .LCPI3_0
	add	r0, r0, r0, lsl #5
.LPC3_0:
	ldr	r1, [pc, r1]
	eor	r0, r0, r0, lsr #7
	add	r0, r1, r0
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #3
	b	.LBB3_9
.LBB3_4:
	mov	r0, #11
	mul	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eor	r0, r0, r1
	ldr	r1, .LCPI3_4
	add	r0, r0, r0, lsl #5
.LPC3_4:
	ldr	r1, [pc, r1]
	eor	r0, r0, r0, lsr #7
	add	r0, r1, r0
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #11
	b	.LBB3_9
.LBB3_5:
	rsb	r0, r1, r1, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eor	r0, r0, r1
	ldr	r1, .LCPI3_2
	add	r0, r0, r0, lsl #5
.LPC3_2:
	ldr	r1, [pc, r1]
	eor	r0, r0, r0, lsr #7
	add	r0, r1, r0
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #7
	b	.LBB3_9
.LBB3_6:
	add	r0, r1, r1, lsl #3
	movw	r1, #17767
	movt	r1, #291
	eor	r0, r0, r1
	ldr	r1, .LCPI3_3
	add	r0, r0, r0, lsl #5
.LPC3_3:
	ldr	r1, [pc, r1]
	eor	r0, r0, r0, lsr #7
	add	r0, r1, r0
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #9
	b	.LBB3_9
.LBB3_7:
	add	r0, r1, r1, lsl #2
	movw	r1, #17767
	movt	r1, #291
	eor	r0, r0, r1
	ldr	r1, .LCPI3_1
	add	r0, r0, r0, lsl #5
.LPC3_1:
	ldr	r1, [pc, r1]
	eor	r0, r0, r0, lsr #7
	add	r0, r1, r0
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #5
	b	.LBB3_9
.LBB3_8:
	mov	r0, #13
	mul	r0, r1, r0
	movw	r1, #17767
	movt	r1, #291
	eor	r0, r0, r1
	ldr	r1, .LCPI3_5
	add	r0, r0, r0, lsl #5
.LPC3_5:
	ldr	r1, [pc, r1]
	eor	r0, r0, r0, lsr #7
	add	r0, r1, r0
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #13
.LBB3_9:
	movw	r1, #31153
	movt	r1, #40503
	mul	r0, r0, r1
	eor	r0, r0, r0, lsr #15
	bx	lr
.LBB3_10:
	mov	r0, #1
	bx	lr
	.p2align	2
@ %bb.11:
.LCPI3_0:
	.long	bias-(.LPC3_0+8)
.LCPI3_1:
	.long	bias-(.LPC3_1+8)
.LCPI3_2:
	.long	bias-(.LPC3_2+8)
.LCPI3_3:
	.long	bias-(.LPC3_3+8)
.LCPI3_4:
	.long	bias-(.LPC3_4+8)
.LCPI3_5:
	.long	bias-(.LPC3_5+8)
.Lfunc_end3:
	.size	large, .Lfunc_end3-large
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#28
	sub	sp, sp, #28
	ldr	r0, .LCPI4_0
	movw	r9, #52429
	ldr	r1, .LCPI4_1
	movw	lr, #52428
.LPC4_0:
	add	r0, pc, r0
	add	r6, sp, #4
.LPC4_1:
	add	r1, pc, r1
	mov	r10, #17
	str	r1, [r0]
	add	r0, r6, #23
	mvn	r8, #8
	movt	r9, #52428
	mov	r11, #0
	movt	lr, #52428
	str	r0, [sp]                        @ 4-byte Spill
	b	.LBB4_3
.LBB4_1:                                @   in Loop: Header=BB4_3 Depth=1
	ldr	r1, [sp]                        @ 4-byte Reload
	add	r2, r0, #1
	mov	r7, #4
	sub	r1, r1, r0
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
.LBB4_2:                                @   in Loop: Header=BB4_3 Depth=1
	add	r8, r8, #1
	cmp	r8, #260
	beq	.LBB4_9
.LBB4_3:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB4_8 Depth 2
	mov	r0, r8
	mov	r1, r10
	mov	r4, lr
	bl	small
	rsb	r1, r10, r10, lsl #5
	add	r1, r0, r1
	mov	r0, r8
	rsb	r5, r1, r1, lsl #5
	bl	medium
	add	r5, r5, r0
	mov	r0, r8
	mov	r1, r5
	bl	large
	ldr	r1, .LCPI4_2
	mov	r7, r0
.LPC4_2:
	ldr	r1, [pc, r1]
	cmp	r1, #0
	beq	.LBB4_5
@ %bb.4:                                @   in Loop: Header=BB4_3 Depth=1
	mov	r0, r8
	blx	r1
	b	.LBB4_6
.LBB4_5:                                @   in Loop: Header=BB4_3 Depth=1
	mov	r0, #5
.LBB4_6:                                @   in Loop: Header=BB4_3 Depth=1
	rsb	r1, r5, r5, lsl #5
	add	r1, r1, r7
	add	r1, r1, r0
	mov	r0, r8
	rsb	r5, r1, r1, lsl #5
	bl	gaps
	add	r10, r5, r0
	tst	r8, #15
	mov	lr, r4
	bne	.LBB4_2
@ %bb.7:                                @   in Loop: Header=BB4_3 Depth=1
	mov	r0, #10
	mov	r1, r10
	strb	r0, [sp, #27]
	mov	r0, #0
	mov	r2, #0
.LBB4_8:                                @   Parent Loop BB4_3 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	lsr	r3, r1, #1
	orr	r3, r3, r2, lsl #31
	adds	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r5, r4, r7, r9
	bic	r5, r4, #3
	add	r5, r5, r4, lsr #2
	sub	r7, r7, r5
	subs	r3, r3, r7
	umull	r7, r5, r3, r9
	rsc	r4, r11, r2, lsr #1
	mla	r3, r3, lr, r5
	add	r5, r7, r7, lsl #2
	sub	r5, r1, r5, lsl #1
	rsbs	r1, r1, #9
	mla	r3, r4, r9, r3
	rscs	r1, r2, #0
	sub	r4, r6, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r1, r7
	mov	r2, r3
	strb	r5, [r4, #22]
	blo	.LBB4_8
	b	.LBB4_1
.LBB4_9:
	mov	r0, #10
	mov	r12, #0
	strb	r0, [sp, #27]
	mov	r0, #0
	mov	r2, #0
.LBB4_10:                               @ =>This Inner Loop Header: Depth=1
	lsr	r3, r10, #1
	orr	r3, r3, r2, lsl #31
	adds	r7, r3, r2, lsr #1
	adc	r7, r7, #0
	umull	r4, r1, r7, r9
	bic	r4, r1, #3
	add	r1, r4, r1, lsr #2
	sub	r1, r7, r1
	subs	r1, r3, r1
	umull	r3, r7, r1, r9
	rsc	r4, r12, r2, lsr #1
	mla	r1, r1, lr, r7
	add	r7, r3, r3, lsl #2
	sub	r7, r10, r7, lsl #1
	mla	r1, r4, r9, r1
	sub	r4, r6, r0
	orr	r7, r7, #48
	strb	r7, [r4, #22]
	rsbs	r7, r10, #9
	rscs	r2, r2, #0
	add	r0, r0, #1
	mov	r10, r3
	mov	r2, r1
	blo	.LBB4_10
@ %bb.11:
	sub	r1, r6, r0
	add	r2, r0, #1
	add	r1, r1, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #0
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.12:
.LCPI4_0:
	.long	hook-(.LPC4_0+8)
.LCPI4_1:
	.long	twice-(.LPC4_1+8)
.LCPI4_2:
	.long	hook-(.LPC4_2+8)
.Lfunc_end4:
	.size	main, .Lfunc_end4-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function twice
	.type	twice,%function
	.code	32                              @ @twice
twice:
	.fnstart
@ %bb.0:
	ldr	r1, .LCPI5_0
.LPC5_0:
	ldr	r1, [pc, r1]
	add	r0, r1, r0, lsl #1
	bx	lr
	.p2align	2
@ %bb.1:
.LCPI5_0:
	.long	bias-(.LPC5_0+8)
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

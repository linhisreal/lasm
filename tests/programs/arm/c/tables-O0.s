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
	.pad	#16
	sub	sp, sp, #16
	str	r0, [sp, #8]
	str	r1, [sp, #4]
	ldr	r0, [sp, #8]
	str	r0, [sp]                        @ 4-byte Spill
	cmp	r0, #7
	bhi	.LBB0_11
@ %bb.1:
	ldr	r1, [sp]                        @ 4-byte Reload
	adr	r0, .LJTI0_0
	ldr	r1, [r0, r1, lsl #2]
	add	pc, r0, r1
@ %bb.2:
	.p2align	2
.LJTI0_0:
	.long	.LBB0_3-.LJTI0_0
	.long	.LBB0_4-.LJTI0_0
	.long	.LBB0_5-.LJTI0_0
	.long	.LBB0_6-.LJTI0_0
	.long	.LBB0_7-.LJTI0_0
	.long	.LBB0_8-.LJTI0_0
	.long	.LBB0_9-.LJTI0_0
	.long	.LBB0_10-.LJTI0_0
.LBB0_3:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	ldr	r1, .LCPI0_7
.LPC0_7:
	add	r1, pc, r1
	ldr	r1, [r1]
	add	r0, r0, r1
	str	r0, [sp, #12]
	b	.LBB0_12
.LBB0_4:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	add	r0, r0, #7
	ldr	r1, .LCPI0_6
.LPC0_6:
	add	r1, pc, r1
	ldr	r1, [r1]
	add	r0, r0, r1
	str	r0, [sp, #12]
	b	.LBB0_12
.LBB0_5:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	add	r0, r0, #1
	ldr	r1, .LCPI0_5
.LPC0_5:
	add	r1, pc, r1
	ldr	r1, [r1]
	add	r0, r0, r1
	str	r0, [sp, #12]
	b	.LBB0_12
.LBB0_6:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	add	r0, r0, #9
	ldr	r1, .LCPI0_4
.LPC0_4:
	add	r1, pc, r1
	ldr	r1, [r1]
	add	r0, r0, r1
	str	r0, [sp, #12]
	b	.LBB0_12
.LBB0_7:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	ldr	r1, .LCPI0_3
.LPC0_3:
	add	r1, pc, r1
	ldr	r1, [r1]
	add	r0, r0, r1
	str	r0, [sp, #12]
	b	.LBB0_12
.LBB0_8:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	add	r0, r0, #7
	ldr	r1, .LCPI0_2
.LPC0_2:
	add	r1, pc, r1
	ldr	r1, [r1]
	add	r0, r0, r1
	str	r0, [sp, #12]
	b	.LBB0_12
.LBB0_9:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	add	r0, r0, #1
	ldr	r1, .LCPI0_1
.LPC0_1:
	add	r1, pc, r1
	ldr	r1, [r1]
	add	r0, r0, r1
	str	r0, [sp, #12]
	b	.LBB0_12
.LBB0_10:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	add	r0, r0, #9
	ldr	r1, .LCPI0_0
.LPC0_0:
	add	r1, pc, r1
	ldr	r1, [r1]
	add	r0, r0, r1
	str	r0, [sp, #12]
	b	.LBB0_12
.LBB0_11:
	mvn	r0, #0
	str	r0, [sp, #12]
.LBB0_12:
	ldr	r0, [sp, #12]
	add	sp, sp, #16
	bx	lr
	.p2align	2
@ %bb.13:
.LCPI0_0:
	.long	bias-(.LPC0_0+8)
.LCPI0_1:
	.long	bias-(.LPC0_1+8)
.LCPI0_2:
	.long	bias-(.LPC0_2+8)
.LCPI0_3:
	.long	bias-(.LPC0_3+8)
.LCPI0_4:
	.long	bias-(.LPC0_4+8)
.LCPI0_5:
	.long	bias-(.LPC0_5+8)
.LCPI0_6:
	.long	bias-(.LPC0_6+8)
.LCPI0_7:
	.long	bias-(.LPC0_7+8)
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
	.pad	#16
	sub	sp, sp, #16
	str	r0, [sp, #8]
	str	r1, [sp, #4]
	ldr	r0, [sp, #8]
	str	r0, [sp]                        @ 4-byte Spill
	cmp	r0, #15
	bhi	.LBB1_19
@ %bb.1:
	ldr	r1, [sp]                        @ 4-byte Reload
	adr	r0, .LJTI1_0
	ldr	r1, [r0, r1, lsl #2]
	add	pc, r0, r1
@ %bb.2:
	.p2align	2
.LJTI1_0:
	.long	.LBB1_3-.LJTI1_0
	.long	.LBB1_4-.LJTI1_0
	.long	.LBB1_5-.LJTI1_0
	.long	.LBB1_6-.LJTI1_0
	.long	.LBB1_7-.LJTI1_0
	.long	.LBB1_8-.LJTI1_0
	.long	.LBB1_9-.LJTI1_0
	.long	.LBB1_10-.LJTI1_0
	.long	.LBB1_11-.LJTI1_0
	.long	.LBB1_12-.LJTI1_0
	.long	.LBB1_13-.LJTI1_0
	.long	.LBB1_14-.LJTI1_0
	.long	.LBB1_15-.LJTI1_0
	.long	.LBB1_16-.LJTI1_0
	.long	.LBB1_17-.LJTI1_0
	.long	.LBB1_18-.LJTI1_0
.LBB1_3:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	ldr	r1, .LCPI1_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_18
.LPC1_15:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_4:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	add	r0, r0, #7
	ldr	r1, .LCPI1_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_17
.LPC1_14:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #10
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_5:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	add	r0, r0, #1
	ldr	r1, .LCPI1_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_16
.LPC1_13:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #4
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_6:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	add	r0, r0, #9
	ldr	r1, .LCPI1_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_15
.LPC1_12:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #12
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_7:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	ldr	r1, .LCPI1_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_14
.LPC1_11:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_8:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	add	r0, r0, #7
	ldr	r1, .LCPI1_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_13
.LPC1_10:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #12
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_9:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	add	r0, r0, #1
	ldr	r1, .LCPI1_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_12
.LPC1_9:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #6
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_10:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	add	r0, r0, #9
	ldr	r1, .LCPI1_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_11
.LPC1_8:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #14
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_11:
	ldr	r0, [sp, #4]
	movw	r1, #11
	mul	r0, r0, r1
	ldr	r1, .LCPI1_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_10
.LPC1_7:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_12:
	ldr	r0, [sp, #4]
	movw	r1, #11
	mul	r0, r0, r1
	add	r0, r0, #7
	ldr	r1, .LCPI1_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_9
.LPC1_6:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #18
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_13:
	ldr	r0, [sp, #4]
	movw	r1, #11
	mul	r0, r0, r1
	add	r0, r0, #1
	ldr	r1, .LCPI1_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_8
.LPC1_5:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #12
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_14:
	ldr	r0, [sp, #4]
	movw	r1, #11
	mul	r0, r0, r1
	add	r0, r0, #9
	ldr	r1, .LCPI1_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_7
.LPC1_4:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #20
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_15:
	ldr	r0, [sp, #4]
	movw	r1, #21
	mul	r0, r0, r1
	ldr	r1, .LCPI1_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_6
.LPC1_3:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #21
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_16:
	ldr	r0, [sp, #4]
	movw	r1, #21
	mul	r0, r0, r1
	add	r0, r0, #7
	ldr	r1, .LCPI1_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_5
.LPC1_2:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #28
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_17:
	ldr	r0, [sp, #4]
	movw	r1, #21
	mul	r0, r0, r1
	add	r0, r0, #1
	ldr	r1, .LCPI1_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_4
.LPC1_1:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #22
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_18:
	ldr	r0, [sp, #4]
	movw	r1, #21
	mul	r0, r0, r1
	add	r0, r0, #9
	ldr	r1, .LCPI1_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI1_2
.LPC1_0:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #30
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI1_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_19:
	ldr	r0, [sp, #8]
	str	r0, [sp, #12]
.LBB1_20:
	ldr	r0, [sp, #12]
	add	sp, sp, #16
	bx	lr
	.p2align	2
@ %bb.21:
.LCPI1_0:
	.long	2654435761                      @ 0x9e3779b1
.LCPI1_1:
	.long	65537                           @ 0x10001
.LCPI1_2:
	.long	bias-(.LPC1_0+8)
.LCPI1_3:
	.long	19088743                        @ 0x1234567
.LCPI1_4:
	.long	bias-(.LPC1_1+8)
.LCPI1_5:
	.long	bias-(.LPC1_2+8)
.LCPI1_6:
	.long	bias-(.LPC1_3+8)
.LCPI1_7:
	.long	bias-(.LPC1_4+8)
.LCPI1_8:
	.long	bias-(.LPC1_5+8)
.LCPI1_9:
	.long	bias-(.LPC1_6+8)
.LCPI1_10:
	.long	bias-(.LPC1_7+8)
.LCPI1_11:
	.long	bias-(.LPC1_8+8)
.LCPI1_12:
	.long	bias-(.LPC1_9+8)
.LCPI1_13:
	.long	bias-(.LPC1_10+8)
.LCPI1_14:
	.long	bias-(.LPC1_11+8)
.LCPI1_15:
	.long	bias-(.LPC1_12+8)
.LCPI1_16:
	.long	bias-(.LPC1_13+8)
.LCPI1_17:
	.long	bias-(.LPC1_14+8)
.LCPI1_18:
	.long	bias-(.LPC1_15+8)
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
	.save	{r11, lr}
	push	{r11, lr}
	.setfp	r11, sp
	mov	r11, sp
	.pad	#16
	sub	sp, sp, #16
	str	r0, [sp, #8]
	str	r1, [sp, #4]
	ldr	r0, [sp, #8]
	add	r0, r0, #7
	str	r0, [sp]                        @ 4-byte Spill
	cmp	r0, #10
	bhi	.LBB2_10
@ %bb.1:
	ldr	r1, [sp]                        @ 4-byte Reload
	adr	r0, .LJTI2_0
	ldr	r1, [r0, r1, lsl #2]
	add	pc, r0, r1
@ %bb.2:
	.p2align	2
.LJTI2_0:
	.long	.LBB2_3-.LJTI2_0
	.long	.LBB2_10-.LJTI2_0
	.long	.LBB2_4-.LJTI2_0
	.long	.LBB2_5-.LJTI2_0
	.long	.LBB2_10-.LJTI2_0
	.long	.LBB2_6-.LJTI2_0
	.long	.LBB2_10-.LJTI2_0
	.long	.LBB2_7-.LJTI2_0
	.long	.LBB2_8-.LJTI2_0
	.long	.LBB2_10-.LJTI2_0
	.long	.LBB2_9-.LJTI2_0
.LBB2_3:
	ldr	r0, [sp, #4]
	add	r0, r0, #3
	str	r0, [sp, #4]
.LBB2_4:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	str	r0, [sp, #4]
.LBB2_5:
	movw	r0, #0
	ldr	r1, .LCPI2_1
.LPC2_1:
	add	r1, pc, r1
	str	r0, [r1]
.LBB2_6:
	ldr	r1, [sp, #8]
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	b	.LBB2_10
.LBB2_7:
	ldr	r1, [sp, #4]
	movw	r0, #3
	bl	medium
	str	r0, [r11, #-4]
	b	.LBB2_11
.LBB2_8:
	ldr	r0, .LCPI2_0
.LPC2_0:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	sub	r0, r0, r1
	str	r0, [sp, #4]
.LBB2_9:
	ldr	r0, [sp, #4]
	mvn	r1, #0
	eor	r0, r0, r1
	str	r0, [sp, #4]
.LBB2_10:
	ldr	r0, [sp, #4]
	str	r0, [r11, #-4]
.LBB2_11:
	ldr	r0, [r11, #-4]
	mov	sp, r11
	pop	{r11, pc}
	.p2align	2
@ %bb.12:
.LCPI2_0:
	.long	bias-(.LPC2_0+8)
.LCPI2_1:
	.long	hook-(.LPC2_1+8)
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
	.pad	#16
	sub	sp, sp, #16
	str	r0, [sp, #8]
	str	r1, [sp, #4]
	ldr	r0, [sp, #8]
	sub	r0, r0, #100
	str	r0, [sp]                        @ 4-byte Spill
	cmp	r0, #143
	bhi	.LBB3_284
@ %bb.1:
	ldr	r1, [sp]                        @ 4-byte Reload
	adr	r0, .LJTI3_0
	ldr	r1, [r0, r1, lsl #2]
	add	pc, r0, r1
@ %bb.2:
	.p2align	2
.LJTI3_0:
	.long	.LBB3_3-.LJTI3_0
	.long	.LBB3_4-.LJTI3_0
	.long	.LBB3_5-.LJTI3_0
	.long	.LBB3_6-.LJTI3_0
	.long	.LBB3_7-.LJTI3_0
	.long	.LBB3_8-.LJTI3_0
	.long	.LBB3_9-.LJTI3_0
	.long	.LBB3_10-.LJTI3_0
	.long	.LBB3_11-.LJTI3_0
	.long	.LBB3_12-.LJTI3_0
	.long	.LBB3_13-.LJTI3_0
	.long	.LBB3_14-.LJTI3_0
	.long	.LBB3_15-.LJTI3_0
	.long	.LBB3_16-.LJTI3_0
	.long	.LBB3_17-.LJTI3_0
	.long	.LBB3_18-.LJTI3_0
	.long	.LBB3_19-.LJTI3_0
	.long	.LBB3_20-.LJTI3_0
	.long	.LBB3_21-.LJTI3_0
	.long	.LBB3_22-.LJTI3_0
	.long	.LBB3_27-.LJTI3_0
	.long	.LBB3_29-.LJTI3_0
	.long	.LBB3_31-.LJTI3_0
	.long	.LBB3_33-.LJTI3_0
	.long	.LBB3_35-.LJTI3_0
	.long	.LBB3_37-.LJTI3_0
	.long	.LBB3_39-.LJTI3_0
	.long	.LBB3_41-.LJTI3_0
	.long	.LBB3_43-.LJTI3_0
	.long	.LBB3_45-.LJTI3_0
	.long	.LBB3_47-.LJTI3_0
	.long	.LBB3_49-.LJTI3_0
	.long	.LBB3_51-.LJTI3_0
	.long	.LBB3_53-.LJTI3_0
	.long	.LBB3_55-.LJTI3_0
	.long	.LBB3_57-.LJTI3_0
	.long	.LBB3_59-.LJTI3_0
	.long	.LBB3_61-.LJTI3_0
	.long	.LBB3_64-.LJTI3_0
	.long	.LBB3_65-.LJTI3_0
	.long	.LBB3_67-.LJTI3_0
	.long	.LBB3_69-.LJTI3_0
	.long	.LBB3_71-.LJTI3_0
	.long	.LBB3_73-.LJTI3_0
	.long	.LBB3_75-.LJTI3_0
	.long	.LBB3_77-.LJTI3_0
	.long	.LBB3_79-.LJTI3_0
	.long	.LBB3_81-.LJTI3_0
	.long	.LBB3_83-.LJTI3_0
	.long	.LBB3_85-.LJTI3_0
	.long	.LBB3_87-.LJTI3_0
	.long	.LBB3_89-.LJTI3_0
	.long	.LBB3_91-.LJTI3_0
	.long	.LBB3_93-.LJTI3_0
	.long	.LBB3_95-.LJTI3_0
	.long	.LBB3_97-.LJTI3_0
	.long	.LBB3_99-.LJTI3_0
	.long	.LBB3_101-.LJTI3_0
	.long	.LBB3_103-.LJTI3_0
	.long	.LBB3_107-.LJTI3_0
	.long	.LBB3_111-.LJTI3_0
	.long	.LBB3_113-.LJTI3_0
	.long	.LBB3_115-.LJTI3_0
	.long	.LBB3_117-.LJTI3_0
	.long	.LBB3_119-.LJTI3_0
	.long	.LBB3_121-.LJTI3_0
	.long	.LBB3_123-.LJTI3_0
	.long	.LBB3_125-.LJTI3_0
	.long	.LBB3_127-.LJTI3_0
	.long	.LBB3_129-.LJTI3_0
	.long	.LBB3_131-.LJTI3_0
	.long	.LBB3_133-.LJTI3_0
	.long	.LBB3_135-.LJTI3_0
	.long	.LBB3_137-.LJTI3_0
	.long	.LBB3_139-.LJTI3_0
	.long	.LBB3_141-.LJTI3_0
	.long	.LBB3_143-.LJTI3_0
	.long	.LBB3_145-.LJTI3_0
	.long	.LBB3_146-.LJTI3_0
	.long	.LBB3_148-.LJTI3_0
	.long	.LBB3_150-.LJTI3_0
	.long	.LBB3_152-.LJTI3_0
	.long	.LBB3_154-.LJTI3_0
	.long	.LBB3_156-.LJTI3_0
	.long	.LBB3_158-.LJTI3_0
	.long	.LBB3_160-.LJTI3_0
	.long	.LBB3_162-.LJTI3_0
	.long	.LBB3_164-.LJTI3_0
	.long	.LBB3_166-.LJTI3_0
	.long	.LBB3_168-.LJTI3_0
	.long	.LBB3_170-.LJTI3_0
	.long	.LBB3_172-.LJTI3_0
	.long	.LBB3_174-.LJTI3_0
	.long	.LBB3_176-.LJTI3_0
	.long	.LBB3_178-.LJTI3_0
	.long	.LBB3_180-.LJTI3_0
	.long	.LBB3_182-.LJTI3_0
	.long	.LBB3_184-.LJTI3_0
	.long	.LBB3_188-.LJTI3_0
	.long	.LBB3_190-.LJTI3_0
	.long	.LBB3_194-.LJTI3_0
	.long	.LBB3_196-.LJTI3_0
	.long	.LBB3_198-.LJTI3_0
	.long	.LBB3_200-.LJTI3_0
	.long	.LBB3_202-.LJTI3_0
	.long	.LBB3_204-.LJTI3_0
	.long	.LBB3_206-.LJTI3_0
	.long	.LBB3_208-.LJTI3_0
	.long	.LBB3_210-.LJTI3_0
	.long	.LBB3_212-.LJTI3_0
	.long	.LBB3_214-.LJTI3_0
	.long	.LBB3_216-.LJTI3_0
	.long	.LBB3_218-.LJTI3_0
	.long	.LBB3_220-.LJTI3_0
	.long	.LBB3_222-.LJTI3_0
	.long	.LBB3_224-.LJTI3_0
	.long	.LBB3_226-.LJTI3_0
	.long	.LBB3_227-.LJTI3_0
	.long	.LBB3_229-.LJTI3_0
	.long	.LBB3_231-.LJTI3_0
	.long	.LBB3_233-.LJTI3_0
	.long	.LBB3_235-.LJTI3_0
	.long	.LBB3_237-.LJTI3_0
	.long	.LBB3_239-.LJTI3_0
	.long	.LBB3_241-.LJTI3_0
	.long	.LBB3_243-.LJTI3_0
	.long	.LBB3_245-.LJTI3_0
	.long	.LBB3_247-.LJTI3_0
	.long	.LBB3_249-.LJTI3_0
	.long	.LBB3_251-.LJTI3_0
	.long	.LBB3_253-.LJTI3_0
	.long	.LBB3_255-.LJTI3_0
	.long	.LBB3_257-.LJTI3_0
	.long	.LBB3_259-.LJTI3_0
	.long	.LBB3_261-.LJTI3_0
	.long	.LBB3_263-.LJTI3_0
	.long	.LBB3_265-.LJTI3_0
	.long	.LBB3_269-.LJTI3_0
	.long	.LBB3_271-.LJTI3_0
	.long	.LBB3_273-.LJTI3_0
	.long	.LBB3_277-.LJTI3_0
	.long	.LBB3_279-.LJTI3_0
	.long	.LBB3_281-.LJTI3_0
	.long	.LBB3_283-.LJTI3_0
.LBB3_3:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_149
.LPC3_143:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
.LBB3_4:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_152
.LPC3_142:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
.LBB3_5:
	ldr	r0, [sp, #4]
	movw	r1, #7
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_153
.LPC3_141:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
.LBB3_6:
	ldr	r0, [sp, #4]
	movw	r1, #9
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_154
.LPC3_140:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
.LBB3_7:
	ldr	r0, [sp, #4]
	movw	r1, #11
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_155
.LPC3_139:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
.LBB3_8:
	ldr	r0, [sp, #4]
	movw	r1, #13
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_156
.LPC3_138:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
.LBB3_9:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_157
.LPC3_137:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
.LBB3_10:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_158
.LPC3_136:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
.LBB3_11:
	ldr	r0, [sp, #4]
	movw	r1, #7
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_159
.LPC3_135:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
.LBB3_12:
	ldr	r0, [sp, #4]
	movw	r1, #9
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_160
.LPC3_134:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
.LBB3_13:
	ldr	r0, [sp, #4]
	movw	r1, #11
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_161
.LPC3_133:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
.LBB3_14:
	ldr	r0, [sp, #4]
	movw	r1, #13
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_162
.LPC3_132:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
.LBB3_15:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_163
.LPC3_131:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
.LBB3_16:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_164
.LPC3_130:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
.LBB3_17:
	ldr	r0, [sp, #4]
	movw	r1, #7
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_165
.LPC3_129:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
.LBB3_18:
	ldr	r0, [sp, #4]
	movw	r1, #9
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_166
.LPC3_128:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
.LBB3_19:
	ldr	r0, [sp, #4]
	movw	r1, #11
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_167
.LPC3_127:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
.LBB3_20:
	ldr	r0, [sp, #4]
	movw	r1, #13
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_168
.LPC3_126:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
.LBB3_21:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_169
.LPC3_125:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
.LBB3_22:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_170
.LPC3_124:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.23:
.LCPI3_148:
	.long	19088743                        @ 0x1234567
	.p2align	2
@ %bb.24:
.LCPI3_149:
	.long	bias-(.LPC3_143+8)
	.p2align	2
@ %bb.25:
.LCPI3_150:
	.long	65537                           @ 0x10001
	.p2align	2
@ %bb.26:
.LCPI3_151:
	.long	2654435761                      @ 0x9e3779b1
	.p2align	2
.LBB3_27:
	ldr	r0, [sp, #4]
	movw	r1, #7
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_171
.LPC3_123:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.28:
.LCPI3_152:
	.long	bias-(.LPC3_142+8)
	.p2align	2
.LBB3_29:
	ldr	r0, [sp, #4]
	movw	r1, #9
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_172
.LPC3_122:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.30:
.LCPI3_153:
	.long	bias-(.LPC3_141+8)
	.p2align	2
.LBB3_31:
	ldr	r0, [sp, #4]
	movw	r1, #11
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_173
.LPC3_121:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.32:
.LCPI3_154:
	.long	bias-(.LPC3_140+8)
	.p2align	2
.LBB3_33:
	ldr	r0, [sp, #4]
	movw	r1, #13
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_174
.LPC3_120:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.34:
.LCPI3_155:
	.long	bias-(.LPC3_139+8)
	.p2align	2
.LBB3_35:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_175
.LPC3_119:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.36:
.LCPI3_156:
	.long	bias-(.LPC3_138+8)
	.p2align	2
.LBB3_37:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_176
.LPC3_118:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.38:
.LCPI3_157:
	.long	bias-(.LPC3_137+8)
	.p2align	2
.LBB3_39:
	ldr	r0, [sp, #4]
	movw	r1, #7
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_177
.LPC3_117:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.40:
.LCPI3_158:
	.long	bias-(.LPC3_136+8)
	.p2align	2
.LBB3_41:
	ldr	r0, [sp, #4]
	movw	r1, #9
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_178
.LPC3_116:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.42:
.LCPI3_159:
	.long	bias-(.LPC3_135+8)
	.p2align	2
.LBB3_43:
	ldr	r0, [sp, #4]
	movw	r1, #11
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_179
.LPC3_115:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.44:
.LCPI3_160:
	.long	bias-(.LPC3_134+8)
	.p2align	2
.LBB3_45:
	ldr	r0, [sp, #4]
	movw	r1, #13
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_180
.LPC3_114:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.46:
.LCPI3_161:
	.long	bias-(.LPC3_133+8)
	.p2align	2
.LBB3_47:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_181
.LPC3_113:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.48:
.LCPI3_162:
	.long	bias-(.LPC3_132+8)
	.p2align	2
.LBB3_49:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_182
.LPC3_112:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.50:
.LCPI3_163:
	.long	bias-(.LPC3_131+8)
	.p2align	2
.LBB3_51:
	ldr	r0, [sp, #4]
	movw	r1, #7
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_183
.LPC3_111:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.52:
.LCPI3_164:
	.long	bias-(.LPC3_130+8)
	.p2align	2
.LBB3_53:
	ldr	r0, [sp, #4]
	movw	r1, #9
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_184
.LPC3_110:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.54:
.LCPI3_165:
	.long	bias-(.LPC3_129+8)
	.p2align	2
.LBB3_55:
	ldr	r0, [sp, #4]
	movw	r1, #11
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_185
.LPC3_109:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.56:
.LCPI3_166:
	.long	bias-(.LPC3_128+8)
	.p2align	2
.LBB3_57:
	ldr	r0, [sp, #4]
	movw	r1, #13
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_186
.LPC3_108:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.58:
.LCPI3_167:
	.long	bias-(.LPC3_127+8)
	.p2align	2
.LBB3_59:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_187
.LPC3_107:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.60:
.LCPI3_168:
	.long	bias-(.LPC3_126+8)
	.p2align	2
.LBB3_61:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_188
.LPC3_106:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.62:
.LCPI3_169:
	.long	bias-(.LPC3_125+8)
	.p2align	2
@ %bb.63:
.LCPI3_170:
	.long	bias-(.LPC3_124+8)
	.p2align	2
.LBB3_64:
	ldr	r0, [sp, #4]
	movw	r1, #7
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_189
.LPC3_105:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_151
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
.LBB3_65:
	ldr	r0, [sp, #4]
	movw	r1, #9
	mul	r0, r0, r1
	ldr	r1, .LCPI3_148
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_190
.LPC3_104:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_150
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.66:
.LCPI3_171:
	.long	bias-(.LPC3_123+8)
	.p2align	2
.LBB3_67:
	ldr	r0, [sp, #4]
	movw	r1, #11
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_193
.LPC3_103:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.68:
.LCPI3_172:
	.long	bias-(.LPC3_122+8)
	.p2align	2
.LBB3_69:
	ldr	r0, [sp, #4]
	movw	r1, #13
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_195
.LPC3_102:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.70:
.LCPI3_173:
	.long	bias-(.LPC3_121+8)
	.p2align	2
.LBB3_71:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_196
.LPC3_101:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.72:
.LCPI3_174:
	.long	bias-(.LPC3_120+8)
	.p2align	2
.LBB3_73:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_197
.LPC3_100:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.74:
.LCPI3_175:
	.long	bias-(.LPC3_119+8)
	.p2align	2
.LBB3_75:
	ldr	r0, [sp, #4]
	movw	r1, #7
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_198
.LPC3_99:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.76:
.LCPI3_176:
	.long	bias-(.LPC3_118+8)
	.p2align	2
.LBB3_77:
	ldr	r0, [sp, #4]
	movw	r1, #9
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_199
.LPC3_98:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.78:
.LCPI3_177:
	.long	bias-(.LPC3_117+8)
	.p2align	2
.LBB3_79:
	ldr	r0, [sp, #4]
	movw	r1, #11
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_200
.LPC3_97:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.80:
.LCPI3_178:
	.long	bias-(.LPC3_116+8)
	.p2align	2
.LBB3_81:
	ldr	r0, [sp, #4]
	movw	r1, #13
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_201
.LPC3_96:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.82:
.LCPI3_179:
	.long	bias-(.LPC3_115+8)
	.p2align	2
.LBB3_83:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_202
.LPC3_95:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.84:
.LCPI3_180:
	.long	bias-(.LPC3_114+8)
	.p2align	2
.LBB3_85:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_203
.LPC3_94:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.86:
.LCPI3_181:
	.long	bias-(.LPC3_113+8)
	.p2align	2
.LBB3_87:
	ldr	r0, [sp, #4]
	movw	r1, #7
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_204
.LPC3_93:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.88:
.LCPI3_182:
	.long	bias-(.LPC3_112+8)
	.p2align	2
.LBB3_89:
	ldr	r0, [sp, #4]
	movw	r1, #9
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_205
.LPC3_92:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.90:
.LCPI3_183:
	.long	bias-(.LPC3_111+8)
	.p2align	2
.LBB3_91:
	ldr	r0, [sp, #4]
	movw	r1, #11
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_206
.LPC3_91:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.92:
.LCPI3_184:
	.long	bias-(.LPC3_110+8)
	.p2align	2
.LBB3_93:
	ldr	r0, [sp, #4]
	movw	r1, #13
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_207
.LPC3_90:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.94:
.LCPI3_185:
	.long	bias-(.LPC3_109+8)
	.p2align	2
.LBB3_95:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_208
.LPC3_89:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.96:
.LCPI3_186:
	.long	bias-(.LPC3_108+8)
	.p2align	2
.LBB3_97:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_209
.LPC3_88:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.98:
.LCPI3_187:
	.long	bias-(.LPC3_107+8)
	.p2align	2
.LBB3_99:
	ldr	r0, [sp, #4]
	movw	r1, #7
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_210
.LPC3_87:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.100:
.LCPI3_188:
	.long	bias-(.LPC3_106+8)
	.p2align	2
.LBB3_101:
	ldr	r0, [sp, #4]
	movw	r1, #9
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_211
.LPC3_86:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.102:
.LCPI3_189:
	.long	bias-(.LPC3_105+8)
	.p2align	2
.LBB3_103:
	ldr	r0, [sp, #4]
	movw	r1, #11
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_212
.LPC3_85:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.104:
.LCPI3_190:
	.long	bias-(.LPC3_104+8)
	.p2align	2
@ %bb.105:
.LCPI3_191:
	.long	2654435761                      @ 0x9e3779b1
	.p2align	2
@ %bb.106:
.LCPI3_192:
	.long	19088743                        @ 0x1234567
	.p2align	2
.LBB3_107:
	ldr	r0, [sp, #4]
	movw	r1, #13
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_213
.LPC3_84:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.108:
.LCPI3_193:
	.long	bias-(.LPC3_103+8)
	.p2align	2
@ %bb.109:
.LCPI3_194:
	.long	65537                           @ 0x10001
	.p2align	2
@ %bb.110:
.LCPI3_195:
	.long	bias-(.LPC3_102+8)
	.p2align	2
.LBB3_111:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_214
.LPC3_83:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.112:
.LCPI3_196:
	.long	bias-(.LPC3_101+8)
	.p2align	2
.LBB3_113:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_215
.LPC3_82:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.114:
.LCPI3_197:
	.long	bias-(.LPC3_100+8)
	.p2align	2
.LBB3_115:
	ldr	r0, [sp, #4]
	movw	r1, #7
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_216
.LPC3_81:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.116:
.LCPI3_198:
	.long	bias-(.LPC3_99+8)
	.p2align	2
.LBB3_117:
	ldr	r0, [sp, #4]
	movw	r1, #9
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_217
.LPC3_80:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.118:
.LCPI3_199:
	.long	bias-(.LPC3_98+8)
	.p2align	2
.LBB3_119:
	ldr	r0, [sp, #4]
	movw	r1, #11
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_218
.LPC3_79:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.120:
.LCPI3_200:
	.long	bias-(.LPC3_97+8)
	.p2align	2
.LBB3_121:
	ldr	r0, [sp, #4]
	movw	r1, #13
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_219
.LPC3_78:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.122:
.LCPI3_201:
	.long	bias-(.LPC3_96+8)
	.p2align	2
.LBB3_123:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_220
.LPC3_77:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.124:
.LCPI3_202:
	.long	bias-(.LPC3_95+8)
	.p2align	2
.LBB3_125:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_221
.LPC3_76:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.126:
.LCPI3_203:
	.long	bias-(.LPC3_94+8)
	.p2align	2
.LBB3_127:
	ldr	r0, [sp, #4]
	movw	r1, #7
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_222
.LPC3_75:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.128:
.LCPI3_204:
	.long	bias-(.LPC3_93+8)
	.p2align	2
.LBB3_129:
	ldr	r0, [sp, #4]
	movw	r1, #9
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_223
.LPC3_74:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.130:
.LCPI3_205:
	.long	bias-(.LPC3_92+8)
	.p2align	2
.LBB3_131:
	ldr	r0, [sp, #4]
	movw	r1, #11
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_224
.LPC3_73:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.132:
.LCPI3_206:
	.long	bias-(.LPC3_91+8)
	.p2align	2
.LBB3_133:
	ldr	r0, [sp, #4]
	movw	r1, #13
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_225
.LPC3_72:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.134:
.LCPI3_207:
	.long	bias-(.LPC3_90+8)
	.p2align	2
.LBB3_135:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_226
.LPC3_71:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.136:
.LCPI3_208:
	.long	bias-(.LPC3_89+8)
	.p2align	2
.LBB3_137:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_227
.LPC3_70:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.138:
.LCPI3_209:
	.long	bias-(.LPC3_88+8)
	.p2align	2
.LBB3_139:
	ldr	r0, [sp, #4]
	movw	r1, #7
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_228
.LPC3_69:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.140:
.LCPI3_210:
	.long	bias-(.LPC3_87+8)
	.p2align	2
.LBB3_141:
	ldr	r0, [sp, #4]
	movw	r1, #9
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_229
.LPC3_68:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.142:
.LCPI3_211:
	.long	bias-(.LPC3_86+8)
	.p2align	2
.LBB3_143:
	ldr	r0, [sp, #4]
	movw	r1, #11
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_230
.LPC3_67:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.144:
.LCPI3_212:
	.long	bias-(.LPC3_85+8)
	.p2align	2
.LBB3_145:
	ldr	r0, [sp, #4]
	movw	r1, #13
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_231
.LPC3_66:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_191
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
.LBB3_146:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	ldr	r1, .LCPI3_192
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_232
.LPC3_65:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.147:
.LCPI3_213:
	.long	bias-(.LPC3_84+8)
	.p2align	2
.LBB3_148:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_235
.LPC3_64:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_194
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.149:
.LCPI3_214:
	.long	bias-(.LPC3_83+8)
	.p2align	2
.LBB3_150:
	ldr	r0, [sp, #4]
	movw	r1, #7
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_236
.LPC3_63:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.151:
.LCPI3_215:
	.long	bias-(.LPC3_82+8)
	.p2align	2
.LBB3_152:
	ldr	r0, [sp, #4]
	movw	r1, #9
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_238
.LPC3_62:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.153:
.LCPI3_216:
	.long	bias-(.LPC3_81+8)
	.p2align	2
.LBB3_154:
	ldr	r0, [sp, #4]
	movw	r1, #11
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_239
.LPC3_61:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.155:
.LCPI3_217:
	.long	bias-(.LPC3_80+8)
	.p2align	2
.LBB3_156:
	ldr	r0, [sp, #4]
	movw	r1, #13
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_240
.LPC3_60:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.157:
.LCPI3_218:
	.long	bias-(.LPC3_79+8)
	.p2align	2
.LBB3_158:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_241
.LPC3_59:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.159:
.LCPI3_219:
	.long	bias-(.LPC3_78+8)
	.p2align	2
.LBB3_160:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_242
.LPC3_58:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.161:
.LCPI3_220:
	.long	bias-(.LPC3_77+8)
	.p2align	2
.LBB3_162:
	ldr	r0, [sp, #4]
	movw	r1, #7
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_243
.LPC3_57:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.163:
.LCPI3_221:
	.long	bias-(.LPC3_76+8)
	.p2align	2
.LBB3_164:
	ldr	r0, [sp, #4]
	movw	r1, #9
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_244
.LPC3_56:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.165:
.LCPI3_222:
	.long	bias-(.LPC3_75+8)
	.p2align	2
.LBB3_166:
	ldr	r0, [sp, #4]
	movw	r1, #11
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_245
.LPC3_55:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.167:
.LCPI3_223:
	.long	bias-(.LPC3_74+8)
	.p2align	2
.LBB3_168:
	ldr	r0, [sp, #4]
	movw	r1, #13
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_246
.LPC3_54:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.169:
.LCPI3_224:
	.long	bias-(.LPC3_73+8)
	.p2align	2
.LBB3_170:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_247
.LPC3_53:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.171:
.LCPI3_225:
	.long	bias-(.LPC3_72+8)
	.p2align	2
.LBB3_172:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_248
.LPC3_52:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.173:
.LCPI3_226:
	.long	bias-(.LPC3_71+8)
	.p2align	2
.LBB3_174:
	ldr	r0, [sp, #4]
	movw	r1, #7
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_249
.LPC3_51:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.175:
.LCPI3_227:
	.long	bias-(.LPC3_70+8)
	.p2align	2
.LBB3_176:
	ldr	r0, [sp, #4]
	movw	r1, #9
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_250
.LPC3_50:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.177:
.LCPI3_228:
	.long	bias-(.LPC3_69+8)
	.p2align	2
.LBB3_178:
	ldr	r0, [sp, #4]
	movw	r1, #11
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_251
.LPC3_49:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.179:
.LCPI3_229:
	.long	bias-(.LPC3_68+8)
	.p2align	2
.LBB3_180:
	ldr	r0, [sp, #4]
	movw	r1, #13
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_252
.LPC3_48:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.181:
.LCPI3_230:
	.long	bias-(.LPC3_67+8)
	.p2align	2
.LBB3_182:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_253
.LPC3_47:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.183:
.LCPI3_231:
	.long	bias-(.LPC3_66+8)
	.p2align	2
.LBB3_184:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_254
.LPC3_46:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.185:
.LCPI3_232:
	.long	bias-(.LPC3_65+8)
	.p2align	2
@ %bb.186:
.LCPI3_233:
	.long	2654435761                      @ 0x9e3779b1
	.p2align	2
@ %bb.187:
.LCPI3_234:
	.long	19088743                        @ 0x1234567
	.p2align	2
.LBB3_188:
	ldr	r0, [sp, #4]
	movw	r1, #7
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_255
.LPC3_45:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.189:
.LCPI3_235:
	.long	bias-(.LPC3_64+8)
	.p2align	2
.LBB3_190:
	ldr	r0, [sp, #4]
	movw	r1, #9
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_256
.LPC3_44:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.191:
.LCPI3_236:
	.long	bias-(.LPC3_63+8)
	.p2align	2
@ %bb.192:
.LCPI3_237:
	.long	65537                           @ 0x10001
	.p2align	2
@ %bb.193:
.LCPI3_238:
	.long	bias-(.LPC3_62+8)
	.p2align	2
.LBB3_194:
	ldr	r0, [sp, #4]
	movw	r1, #11
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_257
.LPC3_43:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.195:
.LCPI3_239:
	.long	bias-(.LPC3_61+8)
	.p2align	2
.LBB3_196:
	ldr	r0, [sp, #4]
	movw	r1, #13
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_258
.LPC3_42:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.197:
.LCPI3_240:
	.long	bias-(.LPC3_60+8)
	.p2align	2
.LBB3_198:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_259
.LPC3_41:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.199:
.LCPI3_241:
	.long	bias-(.LPC3_59+8)
	.p2align	2
.LBB3_200:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_260
.LPC3_40:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.201:
.LCPI3_242:
	.long	bias-(.LPC3_58+8)
	.p2align	2
.LBB3_202:
	ldr	r0, [sp, #4]
	movw	r1, #7
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_261
.LPC3_39:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.203:
.LCPI3_243:
	.long	bias-(.LPC3_57+8)
	.p2align	2
.LBB3_204:
	ldr	r0, [sp, #4]
	movw	r1, #9
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_262
.LPC3_38:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.205:
.LCPI3_244:
	.long	bias-(.LPC3_56+8)
	.p2align	2
.LBB3_206:
	ldr	r0, [sp, #4]
	movw	r1, #11
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_263
.LPC3_37:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.207:
.LCPI3_245:
	.long	bias-(.LPC3_55+8)
	.p2align	2
.LBB3_208:
	ldr	r0, [sp, #4]
	movw	r1, #13
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_264
.LPC3_36:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.209:
.LCPI3_246:
	.long	bias-(.LPC3_54+8)
	.p2align	2
.LBB3_210:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_265
.LPC3_35:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.211:
.LCPI3_247:
	.long	bias-(.LPC3_53+8)
	.p2align	2
.LBB3_212:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_266
.LPC3_34:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.213:
.LCPI3_248:
	.long	bias-(.LPC3_52+8)
	.p2align	2
.LBB3_214:
	ldr	r0, [sp, #4]
	movw	r1, #7
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_267
.LPC3_33:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.215:
.LCPI3_249:
	.long	bias-(.LPC3_51+8)
	.p2align	2
.LBB3_216:
	ldr	r0, [sp, #4]
	movw	r1, #9
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_268
.LPC3_32:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.217:
.LCPI3_250:
	.long	bias-(.LPC3_50+8)
	.p2align	2
.LBB3_218:
	ldr	r0, [sp, #4]
	movw	r1, #11
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_269
.LPC3_31:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.219:
.LCPI3_251:
	.long	bias-(.LPC3_49+8)
	.p2align	2
.LBB3_220:
	ldr	r0, [sp, #4]
	movw	r1, #13
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_270
.LPC3_30:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.221:
.LCPI3_252:
	.long	bias-(.LPC3_48+8)
	.p2align	2
.LBB3_222:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_271
.LPC3_29:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.223:
.LCPI3_253:
	.long	bias-(.LPC3_47+8)
	.p2align	2
.LBB3_224:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_272
.LPC3_28:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.225:
.LCPI3_254:
	.long	bias-(.LPC3_46+8)
	.p2align	2
.LBB3_226:
	ldr	r0, [sp, #4]
	movw	r1, #7
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_273
.LPC3_27:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_233
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
.LBB3_227:
	ldr	r0, [sp, #4]
	movw	r1, #9
	mul	r0, r0, r1
	ldr	r1, .LCPI3_234
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_274
.LPC3_26:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_275
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.228:
.LCPI3_255:
	.long	bias-(.LPC3_45+8)
	.p2align	2
.LBB3_229:
	ldr	r0, [sp, #4]
	movw	r1, #11
	mul	r0, r0, r1
	ldr	r1, .LCPI3_276
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_277
.LPC3_25:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_275
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.230:
.LCPI3_256:
	.long	bias-(.LPC3_44+8)
	.p2align	2
.LBB3_231:
	ldr	r0, [sp, #4]
	movw	r1, #13
	mul	r0, r0, r1
	ldr	r1, .LCPI3_276
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_278
.LPC3_24:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_237
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_275
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.232:
.LCPI3_257:
	.long	bias-(.LPC3_43+8)
	.p2align	2
.LBB3_233:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	ldr	r1, .LCPI3_276
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_279
.LPC3_23:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_280
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_275
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.234:
.LCPI3_258:
	.long	bias-(.LPC3_42+8)
	.p2align	2
.LBB3_235:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	ldr	r1, .LCPI3_276
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_281
.LPC3_22:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_280
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_275
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.236:
.LCPI3_259:
	.long	bias-(.LPC3_41+8)
	.p2align	2
.LBB3_237:
	ldr	r0, [sp, #4]
	movw	r1, #7
	mul	r0, r0, r1
	ldr	r1, .LCPI3_276
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_282
.LPC3_21:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_280
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_275
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.238:
.LCPI3_260:
	.long	bias-(.LPC3_40+8)
	.p2align	2
.LBB3_239:
	ldr	r0, [sp, #4]
	movw	r1, #9
	mul	r0, r0, r1
	ldr	r1, .LCPI3_276
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_283
.LPC3_20:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_280
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_275
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.240:
.LCPI3_261:
	.long	bias-(.LPC3_39+8)
	.p2align	2
.LBB3_241:
	ldr	r0, [sp, #4]
	movw	r1, #11
	mul	r0, r0, r1
	ldr	r1, .LCPI3_276
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_284
.LPC3_19:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_280
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.242:
.LCPI3_262:
	.long	bias-(.LPC3_38+8)
	.p2align	2
.LBB3_243:
	ldr	r0, [sp, #4]
	movw	r1, #13
	mul	r0, r0, r1
	ldr	r1, .LCPI3_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_21
.LPC3_18:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.244:
.LCPI3_263:
	.long	bias-(.LPC3_37+8)
	.p2align	2
.LBB3_245:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	ldr	r1, .LCPI3_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_20
.LPC3_17:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.246:
.LCPI3_264:
	.long	bias-(.LPC3_36+8)
	.p2align	2
.LBB3_247:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	ldr	r1, .LCPI3_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_19
.LPC3_16:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.248:
.LCPI3_265:
	.long	bias-(.LPC3_35+8)
	.p2align	2
.LBB3_249:
	ldr	r0, [sp, #4]
	movw	r1, #7
	mul	r0, r0, r1
	ldr	r1, .LCPI3_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_18
.LPC3_15:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.250:
.LCPI3_266:
	.long	bias-(.LPC3_34+8)
	.p2align	2
.LBB3_251:
	ldr	r0, [sp, #4]
	movw	r1, #9
	mul	r0, r0, r1
	ldr	r1, .LCPI3_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_17
.LPC3_14:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.252:
.LCPI3_267:
	.long	bias-(.LPC3_33+8)
	.p2align	2
.LBB3_253:
	ldr	r0, [sp, #4]
	movw	r1, #11
	mul	r0, r0, r1
	ldr	r1, .LCPI3_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_16
.LPC3_13:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.254:
.LCPI3_268:
	.long	bias-(.LPC3_32+8)
	.p2align	2
.LBB3_255:
	ldr	r0, [sp, #4]
	movw	r1, #13
	mul	r0, r0, r1
	ldr	r1, .LCPI3_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_15
.LPC3_12:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.256:
.LCPI3_269:
	.long	bias-(.LPC3_31+8)
	.p2align	2
.LBB3_257:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	ldr	r1, .LCPI3_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_14
.LPC3_11:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.258:
.LCPI3_270:
	.long	bias-(.LPC3_30+8)
	.p2align	2
.LBB3_259:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	ldr	r1, .LCPI3_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_13
.LPC3_10:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.260:
.LCPI3_271:
	.long	bias-(.LPC3_29+8)
	.p2align	2
.LBB3_261:
	ldr	r0, [sp, #4]
	movw	r1, #7
	mul	r0, r0, r1
	ldr	r1, .LCPI3_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_12
.LPC3_9:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.262:
.LCPI3_272:
	.long	bias-(.LPC3_28+8)
	.p2align	2
.LBB3_263:
	ldr	r0, [sp, #4]
	movw	r1, #9
	mul	r0, r0, r1
	ldr	r1, .LCPI3_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_11
.LPC3_8:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.264:
.LCPI3_273:
	.long	bias-(.LPC3_27+8)
	.p2align	2
.LBB3_265:
	ldr	r0, [sp, #4]
	movw	r1, #11
	mul	r0, r0, r1
	ldr	r1, .LCPI3_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_10
.LPC3_7:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.266:
.LCPI3_274:
	.long	bias-(.LPC3_26+8)
	.p2align	2
@ %bb.267:
.LCPI3_275:
	.long	2654435761                      @ 0x9e3779b1
	.p2align	2
@ %bb.268:
.LCPI3_276:
	.long	19088743                        @ 0x1234567
	.p2align	2
.LBB3_269:
	ldr	r0, [sp, #4]
	movw	r1, #13
	mul	r0, r0, r1
	ldr	r1, .LCPI3_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_9
.LPC3_6:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.270:
.LCPI3_277:
	.long	bias-(.LPC3_25+8)
	.p2align	2
.LBB3_271:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	ldr	r1, .LCPI3_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_8
.LPC3_5:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #3
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.272:
.LCPI3_278:
	.long	bias-(.LPC3_24+8)
	.p2align	2
.LBB3_273:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	ldr	r1, .LCPI3_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_7
.LPC3_4:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.274:
.LCPI3_279:
	.long	bias-(.LPC3_23+8)
	.p2align	2
@ %bb.275:
.LCPI3_280:
	.long	65537                           @ 0x10001
	.p2align	2
@ %bb.276:
.LCPI3_281:
	.long	bias-(.LPC3_22+8)
	.p2align	2
.LBB3_277:
	ldr	r0, [sp, #4]
	movw	r1, #7
	mul	r0, r0, r1
	ldr	r1, .LCPI3_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_6
.LPC3_3:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #7
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.278:
.LCPI3_282:
	.long	bias-(.LPC3_21+8)
	.p2align	2
.LBB3_279:
	ldr	r0, [sp, #4]
	movw	r1, #9
	mul	r0, r0, r1
	ldr	r1, .LCPI3_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_5
.LPC3_2:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #9
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.280:
.LCPI3_283:
	.long	bias-(.LPC3_20+8)
	.p2align	2
.LBB3_281:
	ldr	r0, [sp, #4]
	movw	r1, #11
	mul	r0, r0, r1
	ldr	r1, .LCPI3_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_4
.LPC3_1:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #11
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
	.p2align	2
@ %bb.282:
.LCPI3_284:
	.long	bias-(.LPC3_19+8)
	.p2align	2
.LBB3_283:
	ldr	r0, [sp, #4]
	movw	r1, #13
	mul	r0, r0, r1
	ldr	r1, .LCPI3_3
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #5
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #7
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, .LCPI3_2
.LPC3_0:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_1
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #11
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsl	r1, r0, #3
	ldr	r0, [sp, #4]
	add	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	eor	r0, r0, #13
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, .LCPI3_0
	mul	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	lsr	r1, r0, #15
	ldr	r0, [sp, #4]
	eor	r0, r0, r1
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB3_285
.LBB3_284:
	movw	r0, #1
	str	r0, [sp, #12]
.LBB3_285:
	ldr	r0, [sp, #12]
	add	sp, sp, #16
	bx	lr
	.p2align	2
@ %bb.286:
.LCPI3_0:
	.long	2654435761                      @ 0x9e3779b1
.LCPI3_1:
	.long	65537                           @ 0x10001
.LCPI3_2:
	.long	bias-(.LPC3_0+8)
.LCPI3_3:
	.long	19088743                        @ 0x1234567
.LCPI3_4:
	.long	bias-(.LPC3_1+8)
.LCPI3_5:
	.long	bias-(.LPC3_2+8)
.LCPI3_6:
	.long	bias-(.LPC3_3+8)
.LCPI3_7:
	.long	bias-(.LPC3_4+8)
.LCPI3_8:
	.long	bias-(.LPC3_5+8)
.LCPI3_9:
	.long	bias-(.LPC3_6+8)
.LCPI3_10:
	.long	bias-(.LPC3_7+8)
.LCPI3_11:
	.long	bias-(.LPC3_8+8)
.LCPI3_12:
	.long	bias-(.LPC3_9+8)
.LCPI3_13:
	.long	bias-(.LPC3_10+8)
.LCPI3_14:
	.long	bias-(.LPC3_11+8)
.LCPI3_15:
	.long	bias-(.LPC3_12+8)
.LCPI3_16:
	.long	bias-(.LPC3_13+8)
.LCPI3_17:
	.long	bias-(.LPC3_14+8)
.LCPI3_18:
	.long	bias-(.LPC3_15+8)
.LCPI3_19:
	.long	bias-(.LPC3_16+8)
.LCPI3_20:
	.long	bias-(.LPC3_17+8)
.LCPI3_21:
	.long	bias-(.LPC3_18+8)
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
	.save	{r11, lr}
	push	{r11, lr}
	.setfp	r11, sp
	mov	r11, sp
	.pad	#32
	sub	sp, sp, #32
	movw	r0, #17
	str	r0, [r11, #-4]
	ldr	r0, .LCPI4_0
.LPC4_0:
	add	r0, pc, r0
	ldr	r1, .LCPI4_1
.LPC4_1:
	add	r1, pc, r1
	str	r0, [r1]
	mvn	r0, #8
	str	r0, [r11, #-8]
.LBB4_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r11, #-8]
	cmp	r0, #260
	bge	.LBB4_9
@ %bb.2:                                @   in Loop: Header=BB4_1 Depth=1
	ldr	r0, [r11, #-4]
	movw	r1, #31
	mul	r0, r0, r1
	str	r0, [sp, #12]                   @ 4-byte Spill
	ldr	r0, [r11, #-8]
	ldr	r1, [r11, #-4]
	bl	small
	mov	r1, r0
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	add	r0, r0, r1
	str	r0, [r11, #-4]
	ldr	r0, [r11, #-4]
	movw	r1, #31
	mul	r0, r0, r1
	str	r0, [sp, #16]                   @ 4-byte Spill
	ldr	r0, [r11, #-8]
	ldr	r1, [r11, #-4]
	bl	medium
	mov	r1, r0
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	add	r0, r0, r1
	str	r0, [r11, #-4]
	ldr	r0, [r11, #-4]
	movw	r1, #31
	mul	r0, r0, r1
	str	r0, [r11, #-12]                 @ 4-byte Spill
	ldr	r0, [r11, #-8]
	ldr	r1, [r11, #-4]
	bl	large
	mov	r1, r0
	ldr	r0, [r11, #-12]                 @ 4-byte Reload
	add	r0, r0, r1
	str	r0, [r11, #-4]
	ldr	r0, .LCPI4_2
.LPC4_2:
	add	r0, pc, r0
	ldr	r0, [r0]
	movw	r1, #0
	cmp	r0, r1
	beq	.LBB4_4
@ %bb.3:                                @   in Loop: Header=BB4_1 Depth=1
	ldr	r0, .LCPI4_3
.LPC4_3:
	add	r0, pc, r0
	ldr	r1, [r0]
	ldr	r0, [r11, #-8]
	blx	r1
	str	r0, [sp, #8]                    @ 4-byte Spill
	b	.LBB4_5
.LBB4_4:                                @   in Loop: Header=BB4_1 Depth=1
	movw	r0, #5
	str	r0, [sp, #8]                    @ 4-byte Spill
	b	.LBB4_5
.LBB4_5:                                @   in Loop: Header=BB4_1 Depth=1
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	ldr	r0, [r11, #-4]
	add	r0, r0, r1
	str	r0, [r11, #-4]
	ldr	r1, [r11, #-4]
	rsb	r0, r1, r1, lsl #5
	str	r0, [sp, #4]                    @ 4-byte Spill
	ldr	r0, [r11, #-8]
	bl	gaps
	mov	r1, r0
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	add	r0, r0, r1
	str	r0, [r11, #-4]
	ldr	r0, [r11, #-8]
	asr	r1, r0, #31
	add	r1, r0, r1, lsr #28
	bic	r1, r1, #15
	sub	r0, r0, r1
	cmp	r0, #0
	bne	.LBB4_7
@ %bb.6:                                @   in Loop: Header=BB4_1 Depth=1
	ldr	r0, [r11, #-4]
	mov	r1, #0
	bl	print_num
.LBB4_7:                                @   in Loop: Header=BB4_1 Depth=1
	b	.LBB4_8
.LBB4_8:                                @   in Loop: Header=BB4_1 Depth=1
	ldr	r0, [r11, #-8]
	add	r0, r0, #1
	str	r0, [r11, #-8]
	b	.LBB4_1
.LBB4_9:
	ldr	r0, [r11, #-4]
	mov	r1, #0
	bl	print_num
	movw	r0, #0
	mov	sp, r11
	pop	{r11, pc}
	.p2align	2
@ %bb.10:
.LCPI4_0:
	.long	twice-(.LPC4_0+8)
.LCPI4_1:
	.long	hook-(.LPC4_1+8)
.LCPI4_2:
	.long	hook-(.LPC4_2+8)
.LCPI4_3:
	.long	hook-(.LPC4_3+8)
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
	.pad	#4
	sub	sp, sp, #4
	str	r0, [sp]
	ldr	r0, [sp]
	lsl	r0, r0, #1
	ldr	r1, .LCPI5_0
.LPC5_0:
	add	r1, pc, r1
	ldr	r1, [r1]
	add	r0, r0, r1
	add	sp, sp, #4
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
.LBB6_1:                                @ =>This Inner Loop Header: Depth=1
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
@ %bb.2:                                @   in Loop: Header=BB6_1 Depth=1
	ldr	r0, [r11, #-8]
	ldr	r1, [r11, #-4]
	orr	r0, r0, r1
	cmp	r0, #0
	bne	.LBB6_1
	b	.LBB6_3
.LBB6_3:
	add	r0, sp, #8
	ldr	r1, [sp, #4]
	add	r0, r0, r1
	ldr	r2, [sp, #4]
	movw	r1, #24
	sub	r1, r1, r2
	bl	print
	mov	sp, r11
	pop	{r11, pc}
.Lfunc_end6:
	.size	print_num, .Lfunc_end6-print_num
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
.Lfunc_end7:
	.size	print, .Lfunc_end7-print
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

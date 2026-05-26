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
	.file	"jumps.c"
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
	.pad	#16
	sub	sp, #16
	movs	r0, #80
	str	r0, [sp, #12]
	movs	r0, #1
	str	r0, [sp, #8]
	movs	r0, #0
	str	r0, [sp, #4]
	b	.LBB0_1
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #4]
	ldr	r1, [sp, #12]
	cmp	r0, r1
	bge	.LBB0_6
	b	.LBB0_2
.LBB0_2:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #4]
	movw	r1, #30841
	movt	r1, #30840
	smmul	r2, r0, r1
	asrs	r1, r2, #3
	add.w	r1, r1, r2, lsr #31
	add.w	r1, r1, r1, lsl #4
	subs	r0, r0, r1
	ldr	r1, [sp, #8]
	bl	step
	str	r0, [sp, #8]
	ldr	r0, [sp, #4]
	asrs	r1, r0, #31
	add.w	r1, r0, r1, lsr #29
	bic	r1, r1, #7
	subs	r0, r0, r1
	cmp	r0, #7
	bne	.LBB0_4
	b	.LBB0_3
.LBB0_3:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #8]
	movs	r1, #0
	bl	print_num
	b	.LBB0_4
.LBB0_4:                                @   in Loop: Header=BB0_1 Depth=1
	b	.LBB0_5
.LBB0_5:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #4]
	adds	r0, #1
	str	r0, [sp, #4]
	b	.LBB0_1
.LBB0_6:
	movs	r0, #0
	add	sp, #16
	pop	{r7, pc}
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function step
	.type	step,%function
	.code	16                              @ @step
	.thumb_func
step:
	.fnstart
@ %bb.0:
	.pad	#16
	sub	sp, #16
	str	r0, [sp, #8]
	str	r1, [sp, #4]
	ldr	r0, [sp, #8]
	str	r0, [sp]                        @ 4-byte Spill
	cmp	r0, #15
	bhi.w	.LBB1_19
@ %bb.1:
	ldr	r1, [sp]                        @ 4-byte Reload
.LCPI1_0:
	tbb	[pc, r1]
@ %bb.2:
.LJTI1_0:
	.byte	(.LBB1_3-(.LCPI1_0+4))/2
	.byte	(.LBB1_4-(.LCPI1_0+4))/2
	.byte	(.LBB1_5-(.LCPI1_0+4))/2
	.byte	(.LBB1_6-(.LCPI1_0+4))/2
	.byte	(.LBB1_7-(.LCPI1_0+4))/2
	.byte	(.LBB1_8-(.LCPI1_0+4))/2
	.byte	(.LBB1_9-(.LCPI1_0+4))/2
	.byte	(.LBB1_10-(.LCPI1_0+4))/2
	.byte	(.LBB1_11-(.LCPI1_0+4))/2
	.byte	(.LBB1_12-(.LCPI1_0+4))/2
	.byte	(.LBB1_13-(.LCPI1_0+4))/2
	.byte	(.LBB1_14-(.LCPI1_0+4))/2
	.byte	(.LBB1_15-(.LCPI1_0+4))/2
	.byte	(.LBB1_16-(.LCPI1_0+4))/2
	.byte	(.LBB1_17-(.LCPI1_0+4))/2
	.byte	(.LBB1_18-(.LCPI1_0+4))/2
	.p2align	1
.LBB1_3:
	ldr	r0, [sp, #4]
	adds	r0, #7
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_4:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #1
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_5:
	ldr	r0, [sp, #4]
	eor	r0, r0, #85
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_6:
	ldr	r0, [sp, #4]
	lsrs	r0, r0, #1
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_7:
	ldr	r0, [sp, #4]
	subs	r0, #11
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_8:
	ldr	r0, [sp, #4]
	lsls	r0, r0, #2
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_9:
	ldrh.w	r0, [sp, #4]
	movw	r1, #65535
	eors	r0, r1
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_10:
	ldr	r2, [sp, #4]
	movw	r0, #19923
	movt	r0, #4194
	umull	r1, r0, r2, r0
	lsrs	r0, r0, #6
	mov.w	r1, #1000
	mls	r0, r0, r1, r2
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_11:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsr #3
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_12:
	ldr	r0, [sp, #4]
	orr	r0, r0, #256
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_13:
	ldr	r0, [sp, #4]
	add.w	r0, r0, r0, lsl #2
	adds	r0, #1
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_14:
	ldr	r0, [sp, #4]
	bfc	r0, #12, #20
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_15:
	ldr	r0, [sp, #4]
	addw	r0, r0, #1234
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_16:
	ldr	r1, [sp, #4]
	movs	r0, #99
	add.w	r0, r0, r1, lsr #2
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_17:
	ldr	r0, [sp, #4]
	rsb	r0, r0, r0, lsl #3
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_18:
	ldr	r0, [sp, #4]
	sub.w	r0, r0, r0, lsr #4
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_19:
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_20:
	ldr	r0, [sp, #12]
	add	sp, #16
	bx	lr
.Lfunc_end1:
	.size	step, .Lfunc_end1-step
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
	b	.LBB2_1
.LBB2_1:                                @ =>This Inner Loop Header: Depth=1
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
	b	.LBB2_2
.LBB2_2:                                @   in Loop: Header=BB2_1 Depth=1
	ldr	r0, [sp, #32]
	ldr	r1, [sp, #36]
	orrs	r0, r1
	cmp	r0, #0
	bne	.LBB2_1
	b	.LBB2_3
.LBB2_3:
	ldr	r1, [sp, #4]
	add	r0, sp, #8
	add	r0, r1
	rsb.w	r1, r1, #24
	bl	print
	add	sp, #40
	pop	{r7, pc}
.Lfunc_end2:
	.size	print_num, .Lfunc_end2-print_num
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
.Lfunc_end3:
	.size	print, .Lfunc_end3-print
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
.Lfunc_end4:
	.size	sys3, .Lfunc_end4-sys3
	.cantunwind
	.fnend
                                        @ -- End function
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym step
	.addrsig_sym print_num
	.addrsig_sym print
	.addrsig_sym sys3
	.eabi_attribute	30, 6	@ Tag_ABI_optimization_goals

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
	.file	"fib.c"
	.globl	main                            @ -- Begin function main
	.p2align	1
	.type	main,%function
	.code	16                              @ @main
	.thumb_func
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, lr}
	push.w	{r4, r5, r6, r7, r8, r9, lr}
	.pad	#28
	sub	sp, #28
	movs	r0, #20
	bl	fib
	movw	r9, #52429
	movs	r1, #10
	asr.w	r2, r0, #31
	mov.w	r12, #0
	movt	r9, #52428
	mov.w	r8, #-858993460
	add.w	lr, sp, #4
	movs	r3, #0
	strb.w	r1, [sp, #27]
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	lsr.w	r5, r0, #1
	add.w	r1, lr, r3
	orr.w	r5, r5, r2, lsl #31
	subs	r3, #1
	adds.w	r6, r5, r2, lsr #1
	adc	r6, r6, #0
	umull	r7, r4, r6, r9
	bic	r7, r4, #3
	add.w	r4, r7, r4, lsr #2
	lsr.w	r7, r2, #1
	subs	r4, r6, r4
	subs	r4, r5, r4
	umull	r5, r6, r4, r9
	sbc	r7, r7, #0
	mla	r4, r4, r8, r6
	add.w	r6, r5, r5, lsl #2
	sub.w	r6, r0, r6, lsl #1
	rsbs.w	r0, r0, #9
	sbcs.w	r0, r12, r2
	mla	r4, r7, r9, r4
	orr	r6, r6, #48
	mov	r0, r5
	strb	r6, [r1, #22]
	mov	r2, r4
	blo	.LBB0_1
@ %bb.2:
	add.w	r0, lr, r3
	rsb.w	r2, r3, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r0, #0
	add	sp, #28
	pop.w	{r4, r5, r6, r7, r8, r9, pc}
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	1                               @ -- Begin function fib
	.type	fib,%function
	.code	16                              @ @fib
	.thumb_func
fib:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r7, lr}
	push	{r4, r5, r7, lr}
	movs	r4, #0
	cmp	r0, #2
	blt	.LBB1_3
@ %bb.1:
	mov	r5, r0
.LBB1_2:                                @ =>This Inner Loop Header: Depth=1
	subs	r0, r5, #1
	bl	fib
	add	r4, r0
	subs	r0, r5, #2
	cmp	r5, #3
	mov	r5, r0
	bhi	.LBB1_2
.LBB1_3:
	add	r0, r4
	pop	{r4, r5, r7, pc}
.Lfunc_end1:
	.size	fib, .Lfunc_end1-fib
	.cantunwind
	.fnend
                                        @ -- End function
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

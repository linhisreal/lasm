# exit: 4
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
	.file	"sum.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	.pad	#24
	sub	sp, sp, #24
	mov	r0, #10
	strb	r0, [sp, #23]
	mov	r12, #0
	movw	r0, #52498
	movt	r0, #1883
	movw	r1, #52429
	movt	r1, #52428
	movw	lr, #52428
	movt	lr, #52428
	mov	r8, sp
	mov	r2, #0
	mov	r4, #0
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	lsr	r5, r0, #1
	orr	r5, r5, r4, lsl #31
	adds	r6, r5, r4, lsr #1
	adc	r6, r6, #0
	umull	r7, r3, r6, r1
	bic	r7, r3, #3
	add	r3, r7, r3, lsr #2
	sub	r3, r6, r3
	subs	r3, r5, r3
	umull	r5, r6, r3, r1
	rsc	r7, r12, r4, lsr #1
	mla	r3, r3, lr, r6
	add	r6, r5, r5, lsl #2
	sub	r6, r0, r6, lsl #1
	mla	r3, r7, r1, r3
	orr	r6, r6, #48
	sub	r7, r8, r2
	strb	r6, [r7, #22]
	add	r2, r2, #1
	rsbs	r0, r0, #9
	rscs	r0, r4, #0
	mov	r0, r5
	mov	r4, r3
	blo	.LBB0_1
@ %bb.2:
	sub	r0, r8, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #4
	add	sp, sp, #24
	pop	{r4, r5, r6, r7, r8, pc}
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

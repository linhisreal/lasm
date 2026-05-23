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
	mov	r0, #20
	bl	fib
	mov	r1, #10
	movw	r3, #52429
	movw	r8, #52428
	strb	r1, [sp, #23]
	asr	r1, r0, #31
	mov	r12, #0
	movt	r3, #52428
	movt	r8, #52428
	mov	lr, sp
	mov	r2, #0
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	lsr	r5, r0, #1
	orr	r5, r5, r1, lsl #31
	adds	r6, r5, r1, lsr #1
	adc	r6, r6, #0
	umull	r7, r4, r6, r3
	bic	r7, r4, #3
	add	r4, r7, r4, lsr #2
	sub	r4, r6, r4
	subs	r4, r5, r4
	umull	r5, r6, r4, r3
	rsc	r7, r12, r1, lsr #1
	mla	r4, r4, r8, r6
	add	r6, r5, r5, lsl #2
	sub	r6, r0, r6, lsl #1
	rsbs	r0, r0, #9
	mla	r4, r7, r3, r4
	rscs	r0, r1, #0
	sub	r7, lr, r2
	orr	r6, r6, #48
	add	r2, r2, #1
	mov	r0, r5
	mov	r1, r4
	strb	r6, [r7, #22]
	blo	.LBB0_1
@ %bb.2:
	sub	r0, lr, r2
	add	r2, r2, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #0
	add	sp, sp, #24
	pop	{r4, r5, r6, r7, r8, pc}
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function fib
	.type	fib,%function
	.code	32                              @ @fib
fib:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	mov	r4, r0
	mov	r5, #0
	cmp	r0, #2
	bge	.LBB1_2
@ %bb.1:
	add	r0, r4, r5
	pop	{r4, r5, r11, pc}
.LBB1_2:                                @ =>This Inner Loop Header: Depth=1
	sub	r0, r4, #1
	bl	fib
	add	r5, r0, r5
	sub	r0, r4, #2
	cmp	r4, #3
	mov	r4, r0
	bhi	.LBB1_2
@ %bb.3:
	add	r0, r0, r5
	pop	{r4, r5, r11, pc}
.Lfunc_end1:
	.size	fib, .Lfunc_end1-fib
	.cantunwind
	.fnend
                                        @ -- End function
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 2	@ Tag_ABI_optimization_goals

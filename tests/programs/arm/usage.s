	.text
	.syntax unified
	.eabi_attribute	67, "2.09"	@ Tag_conformance
	.eabi_attribute	6, 10	@ Tag_CPU_arch
	.eabi_attribute	7, 65	@ Tag_CPU_arch_profile
	.eabi_attribute	8, 1	@ Tag_ARM_ISA_use
	.eabi_attribute	9, 2	@ Tag_THUMB_ISA_use
	.fpu	vfpv3-d16
	.eabi_attribute	34, 1	@ Tag_CPU_unaligned_access
	.eabi_attribute	17, 1	@ Tag_ABI_PCS_GOT_use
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
	.file	"usage.c"
	.globl	argc_of                         @ -- Begin function argc_of
	.p2align	2
	.type	argc_of,%function
	.code	32                              @ @argc_of
argc_of:
	.fnstart
@ %bb.0:
	ldr	r1, [r1, r0, lsl #2]
	cmp	r1, #0
	addne	r0, r0, #1
	bx	lr
.Lfunc_end0:
	.size	argc_of, .Lfunc_end0-argc_of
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
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	mov	r5, r2
	mov	r6, r1
	mov	r4, r0
	cmp	r0, #1
	bgt	.LBB1_2
@ %bb.1:
	ldr	r1, [r6]
	movw	r0, :lower16:.L.str
	movt	r0, :upper16:.L.str
	bl	printf
.LBB1_2:
	ldr	r0, [r6, r4, lsl #2]
	ldr	r1, [r5]
	cmp	r0, #0
	addne	r4, r4, #1
	clz	r0, r1
	lsr	r2, r0, #5
	movw	r0, :lower16:.L.str.1
	movt	r0, :upper16:.L.str.1
	mov	r1, r4
	bl	printf
	mov	r0, #0
	pop	{r4, r5, r6, pc}
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"usage: %s <name>\n"
	.size	.L.str, 18

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"%d %d\n"
	.size	.L.str.1, 7

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

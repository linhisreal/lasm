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
	.file	"register_names.c"
	.globl	d1                              @ -- Begin function d1
	.p2align	2
	.type	d1,%function
	.code	32                              @ @d1
d1:
	.fnstart
@ %bb.0:
	movw	r1, :lower16:x1
	movt	r1, :upper16:x1
	ldr	r1, [r1]
	mul	r0, r1, r0
	bx	lr
.Lfunc_end0:
	.size	d1, .Lfunc_end0-d1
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
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	.vsave	{d8}
	vpush	{d8}
	.pad	#24
	sub	sp, sp, #24
	movw	r0, :lower16:x1
	movt	r0, :upper16:x1
	movw	r1, :lower16:w3
	movt	r1, :upper16:w3
	movw	r2, :lower16:lr
	movt	r2, :upper16:lr
	ldr	r8, [r2]
	movw	r2, :lower16:x7
	movt	r2, :upper16:x7
	ldr	r2, [r2]
	ldr	r1, [r1]
	movw	r3, :lower16:s0
	movt	r3, :upper16:s0
	ldr	r4, [r3]
	ldr	r3, [r0]
	movw	r5, :lower16:v2
	movt	r5, :upper16:v2
	ldr	r6, [r5]
	add	r5, r3, r4
	movw	r3, :lower16:d0
	movt	r3, :upper16:d0
	vldr	d0, [r3]
	vadd.f64	d8, d0, d0
	str	r5, [r0]
	add	r0, r6, r1
	movw	r1, :lower16:q1
	movt	r1, :upper16:q1
	ldr	r6, [r1, #4]
	add	r6, r0, r6
	str	r6, [r1, #4]
	ldr	r7, [r2]
	vstr	d8, [r3]
	mov	r0, #3
	bl	d1
	str	r6, [sp, #8]
	str	r8, [sp, #12]
	str	r7, [sp, #16]
	str	r0, [sp, #20]
	vstr	d8, [sp]
	movw	r0, :lower16:.L.str
	movt	r0, :upper16:.L.str
	mov	r1, r5
	mov	r2, r4
	bl	printf
	mov	r0, #0
	add	sp, sp, #24
	vpop	{d8}
	pop	{r4, r5, r6, r7, r8, pc}
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	x1,%object                      @ @x1
	.data
	.globl	x1
	.p2align	2, 0x0
x1:
	.long	4                               @ 0x4
	.size	x1, 4

	.type	s0,%object                      @ @s0
	.globl	s0
	.p2align	2, 0x0
s0:
	.long	5                               @ 0x5
	.size	s0, 4

	.type	w3,%object                      @ @w3
	.globl	w3
	.p2align	2, 0x0
w3:
	.long	7                               @ 0x7
	.size	w3, 4

	.type	v2,%object                      @ @v2
	.globl	v2
	.p2align	2, 0x0
v2:
	.long	9                               @ 0x9
	.size	v2, 4

	.type	lr,%object                      @ @lr
	.globl	lr
	.p2align	2, 0x0
lr:
	.long	8                               @ 0x8
	.size	lr, 4

	.type	d0,%object                      @ @d0
	.globl	d0
	.p2align	3, 0x0
d0:
	.long	0                               @ double 2.5
	.long	1074003968
	.size	d0, 8

	.type	q1,%object                      @ @q1
	.globl	q1
	.p2align	2, 0x0
q1:
	.long	1                               @ 0x1
	.long	2                               @ 0x2
	.long	3                               @ 0x3
	.size	q1, 12

	.type	x7,%object                      @ @x7
	.globl	x7
	.p2align	2, 0x0
x7:
	.long	q1+8
	.size	x7, 4

	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"%d %d %.1f %d %d %d %d\n"
	.size	.L.str, 24

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym q1
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

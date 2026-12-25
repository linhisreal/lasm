# exit: 0
	.text
	.syntax unified
	.eabi_attribute	67, "2.09"	@ Tag_conformance
	.eabi_attribute	6, 10	@ Tag_CPU_arch
	.eabi_attribute	7, 65	@ Tag_CPU_arch_profile
	.eabi_attribute	8, 1	@ Tag_ARM_ISA_use
	.eabi_attribute	9, 2	@ Tag_THUMB_ISA_use
	.fpu	vfpv3-d16
	.eabi_attribute	34, 1	@ Tag_CPU_unaligned_access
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
	.file	"register_names.c"
	.globl	set                             @ -- Begin function set
	.p2align	2
	.type	set,%function
	.code	32                              @ @set
set:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	ldr	r1, .LCPI0_0
	add	r12, r0, #3
	ldr	r2, .LCPI0_1
	add	r3, r0, #2
.LPC0_0:
	add	r1, pc, r1
	add	r4, r0, #1
.LPC0_1:
	add	r2, pc, r2
	stmib	r1, {r0, r4}
	ldr	lr, [r2, #4]
	str	r3, [r1, #12]
	str	r12, [r1, #16]
	strb	r0, [r2, #13]
	strb	r0, [r2, #2]
	add	r0, lr, r0
	str	r0, [r2, #4]
	str	r0, [r2, #8]
	pop	{r4, pc}
	.p2align	2
@ %bb.1:
.LCPI0_0:
	.long	.L_MergedGlobals-(.LPC0_0+8)
.LCPI0_1:
	.long	.L_MergedGlobals.1-(.LPC0_1+8)
.Lfunc_end0:
	.size	set, .Lfunc_end0-set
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
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	.pad	#24
	sub	sp, sp, #24
	ldr	r1, .LCPI1_0
	mov	r12, #7
	ldr	r2, .LCPI1_1
	mov	lr, #6
	ldr	r0, .LCPI1_2
.LPC1_0:
	add	r1, pc, r1
.LPC1_1:
	add	r2, pc, r2
	mov	r5, #4
	mov	r3, #5
	str	r5, [r1, #4]
	ldr	r4, [r2, #4]
.LPC1_2:
	add	r0, pc, r0
	str	r3, [r1, #8]
	str	lr, [r1, #12]
	str	r12, [r1, #16]
	add	r1, r4, #4
	strb	r5, [r2, #13]
	strb	r5, [r2, #2]
	str	r1, [r2, #4]
	str	r1, [r2, #8]
	mov	r2, #4
	ldr	r3, .LCPI1_3
.LPC1_3:
	ldr	r3, [pc, r3]
	str	r1, [sp, #8]
	mov	r1, #6
	str	r5, [sp]
	str	r5, [sp, #4]
	str	r5, [sp, #12]
	str	r5, [sp, #16]
	bl	printf
	mov	r0, #0
	add	sp, sp, #24
	pop	{r4, r5, r11, pc}
	.p2align	2
@ %bb.1:
.LCPI1_0:
	.long	.L_MergedGlobals-(.LPC1_0+8)
.LCPI1_1:
	.long	.L_MergedGlobals.1-(.LPC1_1+8)
.LCPI1_2:
	.long	.L.str-(.LPC1_2+8)
.LCPI1_3:
	.long	.L_MergedGlobals-(.LPC1_3+8)
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"%d %d %d %d %d %d %d %d\n"
	.size	.L.str, 25

	.type	.L_MergedGlobals,%object        @ @_MergedGlobals
	.data
	.p2align	2, 0x0
.L_MergedGlobals:
	.long	3                               @ 0x3
	.long	1                               @ 0x1
	.long	2                               @ 0x2
	.long	3                               @ 0x3
	.long	4                               @ 0x4
	.size	.L_MergedGlobals, 20

	.type	.L_MergedGlobals.1,%object      @ @_MergedGlobals.1
	.local	.L_MergedGlobals.1
	.comm	.L_MergedGlobals.1,21,4
	.globl	x1
.set x1, .L_MergedGlobals
	.size	x1, 4
	.globl	s0
.set s0, .L_MergedGlobals+4
	.size	s0, 16
	.globl	h0
.set h0, .L_MergedGlobals.1
	.size	h0, 3
	.globl	v0
.set v0, .L_MergedGlobals.1+4
	.size	v0, 4
	.globl	w0
.set w0, .L_MergedGlobals.1+8
	.size	w0, 4
	.globl	b0
.set b0, .L_MergedGlobals.1+12
	.size	b0, 9
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym .L_MergedGlobals
	.addrsig_sym .L_MergedGlobals.1
	.eabi_attribute	30, 2	@ Tag_ABI_optimization_goals

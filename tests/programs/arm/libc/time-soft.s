	.text
	.syntax unified
	.eabi_attribute	67, "2.09"	@ Tag_conformance
	.eabi_attribute	6, 10	@ Tag_CPU_arch
	.eabi_attribute	7, 65	@ Tag_CPU_arch_profile
	.eabi_attribute	8, 1	@ Tag_ARM_ISA_use
	.eabi_attribute	9, 2	@ Tag_THUMB_ISA_use
	.eabi_attribute	34, 1	@ Tag_CPU_unaligned_access
	.eabi_attribute	15, 1	@ Tag_ABI_PCS_RW_data
	.eabi_attribute	16, 1	@ Tag_ABI_PCS_RO_data
	.eabi_attribute	17, 2	@ Tag_ABI_PCS_GOT_use
	.eabi_attribute	20, 1	@ Tag_ABI_FP_denormal
	.eabi_attribute	21, 0	@ Tag_ABI_FP_exceptions
	.eabi_attribute	23, 3	@ Tag_ABI_FP_number_model
	.eabi_attribute	24, 1	@ Tag_ABI_align_needed
	.eabi_attribute	25, 1	@ Tag_ABI_align_preserved
	.eabi_attribute	38, 1	@ Tag_ABI_FP_16bit_format
	.eabi_attribute	18, 4	@ Tag_ABI_PCS_wchar_t
	.eabi_attribute	26, 2	@ Tag_ABI_enum_size
	.eabi_attribute	14, 0	@ Tag_ABI_PCS_R9_use
	.file	"time.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	.pad	#32
	sub	sp, sp, #32
	add	r0, sp, #4
	mov	r4, #0
	str	r4, [sp, #4]
	bl	time
	ldr	r3, [sp, #4]
	movw	r1, #61696
	movt	r1, #25939
	mov	r2, #0
	sub	r0, r3, r0
	cmp	r3, r1
	clz	r0, r0
	movwgt	r2, #1
	lsr	r1, r0, #5
	ldr	r0, .LCPI0_0
.LPC0_0:
	add	r0, pc, r0
	bl	printf
	add	r5, sp, #24
	mov	r0, #0
	mov	r1, r5
	bl	clock_gettime
	ldr	r6, .LCPI0_1
	mov	r1, r0
.LPC0_1:
	add	r6, pc, r6
	mov	r0, r6
	bl	printf
	ldr	r0, [sp, #4]
	mov	r3, #0
	ldr	r1, [sp, #24]
	ldr	r2, [sp, #28]
	cmp	r1, r0
	add	r0, r0, #5
	ldr	r7, .LCPI0_2
	movwge	r3, #1
	cmp	r1, r0
	mov	r0, #0
	movwle	r0, #1
	and	r1, r3, r0
	movw	r0, #51712
.LPC0_2:
	add	r7, pc, r7
	movt	r0, #15258
	cmp	r2, r0
	mov	r2, #0
	mov	r0, r7
	movwlo	r2, #1
	bl	printf
	add	r0, sp, #8
	mov	r1, #0
	bl	gettimeofday
	mov	r1, r0
	mov	r0, r6
	bl	printf
	ldr	r0, [sp, #24]
	mov	r3, #0
	ldr	r1, [sp, #8]
	movw	r8, #16960
	ldr	r2, [sp, #12]
	movt	r8, #15
	cmp	r1, r0
	add	r0, r0, #5
	movwge	r3, #1
	cmp	r1, r0
	mov	r0, #0
	movwle	r0, #1
	and	r1, r3, r0
	cmp	r2, r8
	mov	r2, #0
	movwlo	r2, #1
	mov	r0, r7
	bl	printf
	mov	r0, #1
	mov	r1, r5
	bl	clock_gettime
	add	r5, sp, #16
	mov	r6, #200
	b	.LBB0_2
.LBB0_1:                                @   in Loop: Header=BB0_2 Depth=1
	add	r4, r4, r2
	subs	r6, r6, #1
	ldr	r0, [sp, #16]
	ldr	r1, [sp, #20]
	str	r1, [sp, #28]
	str	r0, [sp, #24]
	beq	.LBB0_4
.LBB0_2:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, #1
	mov	r1, r5
	bl	clock_gettime
	ldr	r0, [sp, #24]
	mov	r2, #1
	ldr	r1, [sp, #16]
	cmp	r1, r0
	blt	.LBB0_1
@ %bb.3:                                @   in Loop: Header=BB0_2 Depth=1
	ldr	r2, [sp, #28]
	sub	r0, r1, r0
	ldr	r3, [sp, #20]
	clz	r0, r0
	cmp	r3, r2
	mov	r2, #0
	movwlt	r2, #1
	lsr	r0, r0, #5
	and	r2, r0, r2
	b	.LBB0_1
.LBB0_4:
	add	r5, sp, #24
	mov	r0, #99
	mov	r1, r5
	bl	clock_gettime
	ldr	r6, .LCPI0_3
	mov	r2, r0
	mov	r1, r4
.LPC0_3:
	add	r6, pc, r6
	mov	r0, r6
	bl	printf
	bl	clock
	mov	r4, r0
	bl	clock
	sub	r0, r0, r4
	mov	r2, #0
	cmp	r0, r8
	mvn	r0, r4
	lsr	r1, r0, #31
	movwlt	r2, #1
	mov	r0, r6
	bl	printf
	mov	r0, r5
	mov	r1, #1
	bl	timespec_get
	ldr	r1, [sp, #4]
	mov	r4, r0
	add	r0, r1, #90
	bl	difftime
	mov	r2, r0
	ldr	r0, .LCPI0_4
	mov	r3, r1
	mov	r1, r4
.LPC0_4:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	add	sp, sp, #32
	pop	{r4, r5, r6, r7, r8, pc}
	.p2align	2
@ %bb.5:
.LCPI0_0:
	.long	.L.str-(.LPC0_0+8)
.LCPI0_1:
	.long	.L.str.1-(.LPC0_1+8)
.LCPI0_2:
	.long	.L.str.2-(.LPC0_2+8)
.LCPI0_3:
	.long	.L.str-(.LPC0_3+8)
.LCPI0_4:
	.long	.L.str.3-(.LPC0_4+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"%d %d\n"
	.size	.L.str, 7

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"%d"
	.size	.L.str.1, 3

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	" %d %d\n"
	.size	.L.str.2, 8

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"%d %g\n"
	.size	.L.str.3, 7

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

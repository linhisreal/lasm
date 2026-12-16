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
	.file	"variadic.c"
	.globl	sum                             @ -- Begin function sum
	.p2align	2
	.type	sum,%function
	.code	32                              @ @sum
sum:
	.fnstart
@ %bb.0:
	.pad	#12
	sub	sp, sp, #12
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	.pad	#4
	sub	sp, sp, #4
	mov	r4, r0
	add	r0, sp, #20
	stm	r0, {r1, r2, r3}
	add	r0, sp, #20
	cmp	r4, #1
	str	r0, [sp]
	mov	r0, #0
	blt	.LBB0_4
@ %bb.1:
	ldr	r5, [sp]
	mov	r1, #0
.LBB0_2:                                @ =>This Inner Loop Header: Depth=1
	add	r2, r5, #7
	bic	r3, r2, #7
	mov	r5, r3
	ldr	r3, [r3, #4]
	ldr	r2, [r5], #8
	bl	__aeabi_dadd
	subs	r4, r4, #1
	bne	.LBB0_2
@ %bb.3:
	str	r5, [sp]
	b	.LBB0_5
.LBB0_4:
	mov	r1, #0
.LBB0_5:
	add	sp, sp, #4
	pop	{r4, r5, r11, lr}
	add	sp, sp, #12
	bx	lr
.Lfunc_end0:
	.size	sum, .Lfunc_end0-sum
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	mixed                           @ -- Begin function mixed
	.p2align	2
	.type	mixed,%function
	.code	32                              @ @mixed
mixed:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldrb	r5, [r0]
	cmp	r5, #0
	beq	.LBB1_9
@ %bb.1:
	add	r4, r0, #1
	mov	r8, r1
	mov	r9, #0
	mov	r6, #1
	mov	r7, #0
	b	.LBB1_4
.LBB1_2:                                @   in Loop: Header=BB1_4 Depth=1
	add	r2, r8, #7
	bic	r8, r2, #7
	ldr	r3, [r8, #4]
	ldr	r2, [r8], #8
.LBB1_3:                                @   in Loop: Header=BB1_4 Depth=1
	bl	__aeabi_dmul
	mov	r2, r9
	mov	r3, r7
	bl	__aeabi_dadd
	ldrb	r5, [r4], #1
	add	r6, r6, r6, lsl #1
	mov	r9, r0
	mov	r7, r1
	cmp	r5, #0
	beq	.LBB1_10
.LBB1_4:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	bl	__aeabi_i2d
	cmp	r5, #108
	beq	.LBB1_7
@ %bb.5:                                @   in Loop: Header=BB1_4 Depth=1
	cmp	r5, #100
	beq	.LBB1_2
@ %bb.6:                                @   in Loop: Header=BB1_4 Depth=1
	mov	r5, r0
	ldr	r0, [r8], #4
	mov	r10, r1
	asr	r1, r0, #31
	b	.LBB1_8
.LBB1_7:                                @   in Loop: Header=BB1_4 Depth=1
	mov	r5, r0
	add	r0, r8, #7
	bic	r8, r0, #7
	mov	r10, r1
	ldr	r1, [r8, #4]
	ldr	r0, [r8], #8
.LBB1_8:                                @   in Loop: Header=BB1_4 Depth=1
	bl	__aeabi_l2d
	mov	r2, r0
	mov	r3, r1
	mov	r0, r5
	mov	r1, r10
	b	.LBB1_3
.LBB1_9:
	mov	r9, #0
	mov	r7, #0
.LBB1_10:
	mov	r0, r9
	mov	r1, r7
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.Lfunc_end1:
	.size	mixed, .Lfunc_end1-mixed
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	told                            @ -- Begin function told
	.p2align	2
	.type	told,%function
	.code	32                              @ @told
told:
	.fnstart
@ %bb.0:
	.pad	#12
	sub	sp, sp, #12
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	.pad	#12
	sub	sp, sp, #12
	add	r12, sp, #28
	mov	r4, r0
	stm	r12, {r1, r2, r3}
	add	r1, sp, #28
	str	r1, [sp, #8]
	str	r1, [sp, #4]
	bl	mixed
	mov	r6, r1
	ldr	r1, [sp, #4]
	mov	r5, r0
	mov	r0, r4
	bl	mixed
	mov	r2, r0
	mov	r3, r1
	bl	__aeabi_dadd
	mov	r2, r0
	mov	r3, r1
	mov	r0, r5
	mov	r1, r6
	bl	__aeabi_dsub
	add	sp, sp, #12
	pop	{r4, r5, r6, lr}
	add	sp, sp, #12
	bx	lr
.Lfunc_end2:
	.size	told, .Lfunc_end2-told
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
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	.pad	#88
	sub	sp, sp, #88
	movw	r0, #32768
	movw	r8, #0
	movw	r1, #0
	movt	r0, #49168
	movt	r8, #16376
	mov	r7, #0
	movt	r1, #16386
	str	r0, [sp, #12]
	mov	r0, #3
	mov	r2, #0
	mov	r3, r8
	str	r7, [sp]
	stmib	sp, {r1, r7}
	mov	r9, #3
	bl	sum
	ldr	r5, .LCPI3_0
	mov	r2, r0
	mov	r3, r1
.LPC3_0:
	add	r5, pc, r5
	mov	r0, r5
	bl	printf
	movw	r0, #0
	movw	r2, #0
	movw	r1, #0
	movt	r0, #16425
	movt	r2, #16420
	movw	r3, #0
	movt	r1, #16422
	str	r2, [sp, #68]
	movw	r2, #0
	str	r0, [sp, #84]
	movw	r0, #0
	str	r1, [sp, #76]
	movw	r1, #0
	movt	r0, #16418
	movt	r2, #16412
	movt	r3, #16408
	movt	r1, #16416
	str	r3, [sp, #36]
	str	r2, [sp, #44]
	movw	r2, #0
	str	r0, [sp, #60]
	movw	r0, #0
	mov	r3, #1073741824
	str	r1, [sp, #52]
	movw	r1, #0
	movt	r0, #16404
	movt	r2, #16392
	stmib	sp, {r3, r7}
	movw	r3, #0
	movt	r1, #16400
	str	r2, [sp, #12]
	str	r0, [sp, #28]
	movt	r3, #16368
	mov	r0, #12
	mov	r2, #0
	str	r7, [sp, #64]
	str	r7, [sp, #72]
	str	r7, [sp, #80]
	str	r7, [sp, #32]
	str	r7, [sp, #40]
	str	r7, [sp, #48]
	str	r7, [sp, #56]
	str	r7, [sp]
	str	r7, [sp, #16]
	str	r1, [sp, #20]
	str	r7, [sp, #24]
	bl	sum
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
	movw	r4, #0
	str	r9, [sp]
	movt	r4, #16402
	str	r7, [sp, #4]
	str	r7, [sp, #8]
	movw	r6, #0
	str	r4, [sp, #12]
	movt	r6, #16388
	ldr	r0, .LCPI3_1
	mov	r1, #1
	mov	r2, #0
	mov	r3, r6
.LPC3_1:
	add	r0, pc, r0
	bl	told
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
	movw	r0, #32768
	movw	r1, #0
	movt	r0, #16424
	movw	r3, #0
	str	r0, [sp, #84]
	mov	r0, #10
	str	r0, [sp, #64]
	movw	r0, #0
	movt	r1, #16423
	movt	r0, #16419
	str	r1, [sp, #76]
	mov	r1, #8
	mov	r2, #7
	movt	r3, #16410
	str	r0, [sp, #60]
	mov	r0, #5
	str	r3, [sp, #36]
	mov	r3, r8
	str	r2, [sp, #40]
	mov	r2, #0
	str	r7, [sp, #72]
	str	r7, [sp, #80]
	str	r7, [sp, #32]
	str	r7, [sp, #44]
	str	r1, [sp, #48]
	str	r7, [sp, #52]
	str	r7, [sp, #56]
	str	r7, [sp, #16]
	str	r4, [sp, #20]
	str	r0, [sp, #24]
	str	r7, [sp]
	stmib	sp, {r6, r9}
	ldr	r0, .LCPI3_2
.LPC3_2:
	add	r0, pc, r0
	bl	told
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	printf
	mov	r0, #0
	add	sp, sp, #88
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
	.p2align	2
@ %bb.1:
.LCPI3_0:
	.long	.L.str-(.LPC3_0+8)
.LCPI3_1:
	.long	.L.str.1-(.LPC3_1+8)
.LCPI3_2:
	.long	.L.str.2-(.LPC3_2+8)
.Lfunc_end3:
	.size	main, .Lfunc_end3-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"%.3f\n"
	.size	.L.str, 6

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"idld"
	.size	.L.str.1, 5

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"ddididlldidd"
	.size	.L.str.2, 13

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

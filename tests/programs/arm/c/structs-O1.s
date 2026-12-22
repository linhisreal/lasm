# exit: 0
	.text
	.syntax unified
	.eabi_attribute	67, "2.09"	@ Tag_conformance
	.cpu	cortex-a15
	.eabi_attribute	6, 10	@ Tag_CPU_arch
	.eabi_attribute	7, 65	@ Tag_CPU_arch_profile
	.eabi_attribute	8, 1	@ Tag_ARM_ISA_use
	.eabi_attribute	9, 2	@ Tag_THUMB_ISA_use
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
	.eabi_attribute	38, 1	@ Tag_ABI_FP_16bit_format
	.eabi_attribute	18, 4	@ Tag_ABI_PCS_wchar_t
	.eabi_attribute	26, 2	@ Tag_ABI_enum_size
	.eabi_attribute	14, 0	@ Tag_ABI_PCS_R9_use
	.file	"structs.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	.pad	#96
	sub	sp, sp, #96
	ldr	r0, .LCPI0_0
.LPC0_0:
	add	r0, pc, r0
	add	r0, r0, #32
	add	r5, sp, #40
	mov	r1, r5
	ldm	r0!, {r2, r3, r4, r6}
	stm	r1!, {r2, r3, r4, r6}
	ldm	r0, {r2, r3, r4, r6}
	stm	r1, {r2, r3, r4, r6}
	ldr	r1, [sp, #40]
	ldr	r2, [sp, #44]
	mov	r0, r5
	bl	swap
	mov	r0, #32
	str	r0, [sp, #36]
	ldr	r2, [sp, #36]
	add	r8, sp, #4
	mov	r0, r8
	mov	r1, r5
	bl	copy
	ldmib	sp, {r0, r1, r2, r3}
	mov	r6, #10
	strb	r6, [sp, #95]
	mov	r6, #1000
	mul	r0, r0, r6
	mov	r6, #100
	mla	r0, r1, r6, r0
	add	r1, r2, r2, lsl #2
	add	r0, r0, r1, lsl #1
	add	r5, r0, r3
	asr	r4, r5, #31
	mov	r12, #0
	movw	r10, #52429
	movt	r10, #52428
	add	lr, sp, #72
	movw	r9, #52428
	movt	r9, #52428
	mov	r2, #0
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	lsr	r0, r5, #1
	orr	r0, r0, r4, lsl #31
	adds	r1, r0, r4, lsr #1
	adc	r1, r1, #0
	umull	r7, r6, r1, r10
	bic	r7, r6, #3
	add	r6, r7, r6, lsr #2
	sub	r1, r1, r6
	subs	r0, r0, r1
	umull	r1, r6, r0, r10
	add	r7, r1, r1, lsl #2
	sub	r7, r5, r7, lsl #1
	orr	r7, r7, #48
	sub	r3, lr, r2
	strb	r7, [r3, #22]
	mla	r0, r0, r9, r6
	rsc	r3, r12, r4, lsr #1
	mla	r0, r3, r10, r0
	add	r2, r2, #1
	rsbs	r3, r5, #9
	rscs	r3, r4, #0
	mov	r5, r1
	mov	r4, r0
	blo	.LBB0_1
@ %bb.2:
	sub	r0, lr, r2
	add	r1, r0, #23
	add	r2, r2, #1
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	add	r1, r8, #16
	mov	r2, #6
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	ldr	r1, .LCPI0_1
.LPC0_1:
	add	r1, pc, r1
	mov	r2, #1
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #0
	add	sp, sp, #96
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
	.p2align	2
@ %bb.3:
.LCPI0_0:
	.long	shapes-(.LPC0_0+8)
.LCPI0_1:
	.long	.L.str-(.LPC0_1+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function swap
	.type	swap,%function
	.code	32                              @ @swap
swap:
	.fnstart
@ %bb.0:
	mov	r3, r1
	strd	r2, r3, [r0]
	bx	lr
.Lfunc_end1:
	.size	swap, .Lfunc_end1-swap
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function copy
	.type	copy,%function
	.code	32                              @ @copy
copy:
	.fnstart
@ %bb.0:
	b	memcpy
.Lfunc_end2:
	.size	copy, .Lfunc_end2-copy
	.cantunwind
	.fnend
                                        @ -- End function
	.type	shapes,%object                  @ @shapes
	.section	.rodata,"a",%progbits
	.p2align	3, 0x0
shapes:
	.long	1                               @ 0x1
	.long	2                               @ 0x2
	.long	3                               @ 0x3
	.long	4                               @ 0x4
	.asciz	"first\000\000\000\000\000\000\000\000\000\000"
	.long	5                               @ 0x5
	.long	6                               @ 0x6
	.long	7                               @ 0x7
	.long	8                               @ 0x8
	.asciz	"second\000\000\000\000\000\000\000\000\000"
	.size	shapes, 64

	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"\n"
	.size	.L.str, 2

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

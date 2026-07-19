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
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#36
	sub	sp, sp, #36
	mov	r0, #80
	str	r0, [sp, #8]
	ldr	r0, [sp, #8]
	cmp	r0, #1
	blt	.LBB0_7
@ %bb.1:
	movw	r4, #61681
	movw	r11, #52429
	movw	r10, #52428
	add	r7, sp, #12
	add	r0, r7, #23
	mov	r12, #1
	mov	r8, #0
	movt	r4, #61680
	movt	r11, #52428
	movt	r10, #52428
	mov	r9, #0
	str	r0, [sp, #4]                    @ 4-byte Spill
	b	.LBB0_3
.LBB0_2:                                @   in Loop: Header=BB0_3 Depth=1
	ldr	r0, [sp, #8]
	add	r9, r9, #1
	cmp	r9, r0
	bge	.LBB0_7
.LBB0_3:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_5 Depth 2
	umull	r0, r1, r9, r4
	lsr	r0, r1, #4
	mov	r1, r12
	add	r0, r0, r0, lsl #4
	sub	r0, r9, r0
	bl	step
	mov	r12, r0
	and	r0, r9, #7
	cmp	r0, #7
	bne	.LBB0_2
@ %bb.4:                                @   in Loop: Header=BB0_3 Depth=1
	mov	r0, #10
	mov	lr, r4
	strb	r0, [sp, #35]
	mov	r0, #0
	mov	r1, r12
	mov	r2, #0
.LBB0_5:                                @   Parent Loop BB0_3 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	lsr	r3, r1, #1
	orr	r3, r3, r2, lsl #31
	adds	r6, r3, r2, lsr #1
	adc	r6, r6, #0
	umull	r4, r5, r6, r11
	bic	r4, r5, #3
	add	r5, r4, r5, lsr #2
	sub	r6, r6, r5
	subs	r3, r3, r6
	umull	r6, r5, r3, r11
	rsc	r4, r8, r2, lsr #1
	mla	r3, r3, r10, r5
	add	r5, r6, r6, lsl #2
	sub	r5, r1, r5, lsl #1
	rsbs	r1, r1, #9
	mla	r3, r4, r11, r3
	rscs	r1, r2, #0
	sub	r4, r7, r0
	orr	r5, r5, #48
	add	r0, r0, #1
	mov	r1, r6
	mov	r2, r3
	strb	r5, [r4, #22]
	blo	.LBB0_5
@ %bb.6:                                @   in Loop: Header=BB0_3 Depth=1
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	mov	r3, r7
	add	r2, r0, #1
	mov	r7, #4
	sub	r1, r1, r0
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r7, r3
	mov	r4, lr
	b	.LBB0_2
.LBB0_7:
	mov	r0, #0
	add	sp, sp, #36
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function step
	.type	step,%function
	.code	32                              @ @step
step:
	.fnstart
@ %bb.0:
	cmp	r0, #15
	bhi	.LBB1_11
@ %bb.1:
	adr	r2, .LJTI1_0
	ldr	r0, [r2, r0, lsl #2]
	add	pc, r2, r0
@ %bb.2:
	.p2align	2
.LJTI1_0:
	.long	.LBB1_3-.LJTI1_0
	.long	.LBB1_14-.LJTI1_0
	.long	.LBB1_9-.LJTI1_0
	.long	.LBB1_12-.LJTI1_0
	.long	.LBB1_6-.LJTI1_0
	.long	.LBB1_15-.LJTI1_0
	.long	.LBB1_17-.LJTI1_0
	.long	.LBB1_13-.LJTI1_0
	.long	.LBB1_19-.LJTI1_0
	.long	.LBB1_8-.LJTI1_0
	.long	.LBB1_18-.LJTI1_0
	.long	.LBB1_5-.LJTI1_0
	.long	.LBB1_7-.LJTI1_0
	.long	.LBB1_16-.LJTI1_0
	.long	.LBB1_4-.LJTI1_0
	.long	.LBB1_10-.LJTI1_0
.LBB1_3:
	add	r0, r1, #7
	bx	lr
.LBB1_4:
	rsb	r0, r1, r1, lsl #3
	bx	lr
.LBB1_5:
	bfc	r1, #12, #20
	mov	r0, r1
	bx	lr
.LBB1_6:
	sub	r0, r1, #11
	bx	lr
.LBB1_7:
	movw	r0, #1234
	add	r0, r1, r0
	bx	lr
.LBB1_8:
	orr	r0, r1, #256
	bx	lr
.LBB1_9:
	eor	r0, r1, #85
	bx	lr
.LBB1_10:
	sub	r1, r1, r1, lsr #4
.LBB1_11:
	mov	r0, r1
	bx	lr
.LBB1_12:
	lsr	r0, r1, #1
	bx	lr
.LBB1_13:
	movw	r0, #19923
	movt	r0, #4194
	umull	r0, r2, r1, r0
	lsr	r0, r2, #6
	mov	r2, #1000
	mls	r0, r0, r2, r1
	bx	lr
.LBB1_14:
	add	r0, r1, r1, lsl #1
	bx	lr
.LBB1_15:
	lsl	r0, r1, #2
	bx	lr
.LBB1_16:
	mov	r0, #99
	add	r0, r0, r1, lsr #2
	bx	lr
.LBB1_17:
	mvn	r0, r1
	uxth	r0, r0
	bx	lr
.LBB1_18:
	add	r0, r1, r1, lsl #2
	add	r0, r0, #1
	bx	lr
.LBB1_19:
	add	r0, r1, r1, lsr #3
	bx	lr
.Lfunc_end1:
	.size	step, .Lfunc_end1-step
	.cantunwind
	.fnend
                                        @ -- End function
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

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
	.save	{r11, lr}
	push	{r11, lr}
	.setfp	r11, sp
	mov	r11, sp
	.pad	#16
	sub	sp, sp, #16
	movw	r0, #80
	str	r0, [r11, #-4]
	movw	r0, #1
	str	r0, [sp, #8]
	movw	r0, #0
	str	r0, [sp, #4]
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #4]
	ldr	r1, [r11, #-4]
	cmp	r0, r1
	bge	.LBB0_6
@ %bb.2:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #4]
	movw	r1, #30841
	movt	r1, #30840
	smmul	r2, r0, r1
	asr	r1, r2, #3
	add	r1, r1, r2, lsr #31
	add	r1, r1, r1, lsl #4
	sub	r0, r0, r1
	ldr	r1, [sp, #8]
	bl	step
	str	r0, [sp, #8]
	ldr	r0, [sp, #4]
	asr	r1, r0, #31
	add	r1, r0, r1, lsr #29
	bic	r1, r1, #7
	sub	r0, r0, r1
	cmp	r0, #7
	bne	.LBB0_4
@ %bb.3:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #8]
	mov	r1, #0
	bl	print_num
.LBB0_4:                                @   in Loop: Header=BB0_1 Depth=1
	b	.LBB0_5
.LBB0_5:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #4]
	add	r0, r0, #1
	str	r0, [sp, #4]
	b	.LBB0_1
.LBB0_6:
	movw	r0, #0
	mov	sp, r11
	pop	{r11, pc}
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
	.pad	#16
	sub	sp, sp, #16
	str	r0, [sp, #8]
	str	r1, [sp, #4]
	ldr	r0, [sp, #8]
	str	r0, [sp]                        @ 4-byte Spill
	cmp	r0, #15
	bhi	.LBB1_19
@ %bb.1:
	ldr	r1, [sp]                        @ 4-byte Reload
	adr	r0, .LJTI1_0
	ldr	r1, [r0, r1, lsl #2]
	add	pc, r0, r1
@ %bb.2:
	.p2align	2
.LJTI1_0:
	.long	.LBB1_3-.LJTI1_0
	.long	.LBB1_4-.LJTI1_0
	.long	.LBB1_5-.LJTI1_0
	.long	.LBB1_6-.LJTI1_0
	.long	.LBB1_7-.LJTI1_0
	.long	.LBB1_8-.LJTI1_0
	.long	.LBB1_9-.LJTI1_0
	.long	.LBB1_10-.LJTI1_0
	.long	.LBB1_11-.LJTI1_0
	.long	.LBB1_12-.LJTI1_0
	.long	.LBB1_13-.LJTI1_0
	.long	.LBB1_14-.LJTI1_0
	.long	.LBB1_15-.LJTI1_0
	.long	.LBB1_16-.LJTI1_0
	.long	.LBB1_17-.LJTI1_0
	.long	.LBB1_18-.LJTI1_0
.LBB1_3:
	ldr	r0, [sp, #4]
	add	r0, r0, #7
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_4:
	ldr	r0, [sp, #4]
	movw	r1, #3
	mul	r0, r0, r1
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_5:
	ldr	r0, [sp, #4]
	eor	r0, r0, #85
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_6:
	ldr	r0, [sp, #4]
	lsr	r0, r0, #1
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_7:
	ldr	r0, [sp, #4]
	sub	r0, r0, #11
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_8:
	ldr	r0, [sp, #4]
	lsl	r0, r0, #2
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_9:
	ldr	r0, [sp, #4]
	mvn	r1, #0
	eor	r0, r0, r1
	movw	r1, #65535
	and	r0, r0, r1
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_10:
	ldr	r2, [sp, #4]
	movw	r0, #19923
	movt	r0, #4194
	umull	r1, r0, r2, r0
	lsr	r0, r0, #6
	mov	r1, #1000
	mls	r0, r0, r1, r2
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_11:
	ldr	r0, [sp, #4]
	ldr	r1, [sp, #4]
	lsr	r1, r1, #3
	add	r0, r0, r1
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_12:
	ldr	r0, [sp, #4]
	orr	r0, r0, #256
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_13:
	ldr	r0, [sp, #4]
	movw	r1, #5
	mul	r0, r0, r1
	add	r0, r0, #1
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_14:
	ldr	r0, [sp, #4]
	movw	r1, #4095
	and	r0, r0, r1
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_15:
	ldr	r0, [sp, #4]
	movw	r1, #1234
	add	r0, r0, r1
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_16:
	ldr	r0, [sp, #4]
	lsr	r0, r0, #2
	add	r0, r0, #99
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_17:
	ldr	r0, [sp, #4]
	movw	r1, #7
	mul	r0, r0, r1
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_18:
	ldr	r0, [sp, #4]
	ldr	r1, [sp, #4]
	lsr	r1, r1, #4
	sub	r0, r0, r1
	str	r0, [sp, #12]
	b	.LBB1_20
.LBB1_19:
	ldr	r0, [sp, #4]
	str	r0, [sp, #12]
.LBB1_20:
	ldr	r0, [sp, #12]
	add	sp, sp, #16
	bx	lr
.Lfunc_end1:
	.size	step, .Lfunc_end1-step
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function print_num
	.type	print_num,%function
	.code	32                              @ @print_num
print_num:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	.setfp	r11, sp
	mov	r11, sp
	.pad	#40
	sub	sp, sp, #40
	str	r0, [r11, #-8]
	str	r1, [r11, #-4]
	movw	r0, #23
	str	r0, [sp, #4]
	ldr	r1, [sp, #4]
	add	r0, sp, #8
	add	r1, r0, r1
	movw	r0, #10
	strb	r0, [r1]
.LBB2_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r11, #-8]
	ldr	r2, [r11, #-4]
	lsr	r1, r0, #1
	orr	r1, r1, r2, lsl #31
	adds	r1, r1, r2, lsr #1
	adc	r1, r1, #0
	movw	r2, #52429
	movt	r2, #52428
	umull	r3, r12, r1, r2
	bic	r3, r12, #3
	add	r3, r3, r12, lsr #2
	sub	r1, r1, r3
	and	r0, r0, #1
	orr	r0, r0, r1, lsl #1
	orr	r0, r0, #48
	ldr	r1, [sp, #4]
	sub	r3, r1, #1
	str	r3, [sp, #4]
	add	r1, sp, #8
	strb	r0, [r1, r3]
	ldr	r0, [r11, #-8]
	ldr	r12, [r11, #-4]
	lsr	r0, r0, #1
	orr	r0, r0, r12, lsl #31
	adds	r1, r0, r12, lsr #1
	adc	r1, r1, #0
	umull	r3, lr, r1, r2
	bic	r3, lr, #3
	add	r3, r3, lr, lsr #2
	sub	r1, r1, r3
	subs	r0, r0, r1
	umull	r1, lr, r0, r2
	movw	r3, #52428
	movt	r3, #52428
	mla	r3, r0, r3, lr
	mov	r0, #0
	rsc	r0, r0, r12, lsr #1
	mla	r0, r0, r2, r3
	str	r1, [r11, #-8]
	str	r0, [r11, #-4]
@ %bb.2:                                @   in Loop: Header=BB2_1 Depth=1
	ldr	r0, [r11, #-8]
	ldr	r1, [r11, #-4]
	orr	r0, r0, r1
	cmp	r0, #0
	bne	.LBB2_1
	b	.LBB2_3
.LBB2_3:
	add	r0, sp, #8
	ldr	r1, [sp, #4]
	add	r0, r0, r1
	ldr	r2, [sp, #4]
	movw	r1, #24
	sub	r1, r1, r2
	bl	print
	mov	sp, r11
	pop	{r11, pc}
.Lfunc_end2:
	.size	print_num, .Lfunc_end2-print_num
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function print
	.type	print,%function
	.code	32                              @ @print
print:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	.setfp	r11, sp
	mov	r11, sp
	.pad	#8
	sub	sp, sp, #8
	str	r0, [sp, #4]
	str	r1, [sp]
	ldr	r2, [sp, #4]
	ldr	r3, [sp]
	movw	r0, #4
	movw	r1, #1
	bl	sys3
	mov	sp, r11
	pop	{r11, pc}
.Lfunc_end3:
	.size	print, .Lfunc_end3-print
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function sys3
	.type	sys3,%function
	.code	32                              @ @sys3
sys3:
	.fnstart
@ %bb.0:
	.save	{r7, r10, r11, lr}
	push	{r7, r10, r11, lr}
	.setfp	r11, sp, #8
	add	r11, sp, #8
	.pad	#32
	sub	sp, sp, #32
	str	r0, [r11, #-12]
	str	r1, [r11, #-16]
	str	r2, [sp, #20]
	str	r3, [sp, #16]
	ldr	r0, [r11, #-12]
	str	r0, [sp, #12]
	ldr	r0, [r11, #-16]
	str	r0, [sp, #8]
	ldr	r0, [sp, #20]
	str	r0, [sp, #4]
	ldr	r0, [sp, #16]
	str	r0, [sp]
	ldr	r0, [sp, #8]
	ldr	r7, [sp, #12]
	ldr	r1, [sp, #4]
	ldr	r2, [sp]
	@APP
	svc	#0
	@NO_APP
	str	r0, [sp, #8]
	ldr	r0, [sp, #8]
	sub	sp, r11, #8
	pop	{r7, r10, r11, pc}
.Lfunc_end4:
	.size	sys3, .Lfunc_end4-sys3
	.cantunwind
	.fnend
                                        @ -- End function
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym step
	.addrsig_sym print_num
	.addrsig_sym print
	.addrsig_sym sys3
	.eabi_attribute	30, 6	@ Tag_ABI_optimization_goals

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
	.file	"bigcopy.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	.pad	#328
	sub	sp, sp, #328
	ldr	r9, .LCPI0_0
	add	r5, sp, #144
	mov	r0, r5
	mov	r2, #156
.LPC0_0:
	add	r9, pc, r9
	mov	r1, r9
	bl	memcpy
	mov	r0, #7
	add	r3, sp, #144
	str	r0, [sp, #300]
	add	r7, r5, #16
	ldm	r3, {r0, r1, r2, r3}
	movw	r6, #144
	mov	r5, sp
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r4, [r7], #4
	subs	r6, r6, #4
	str	r4, [r5], #4
	bne	.LBB0_1
@ %bb.2:
	bl	ends
	mov	r5, r0
	mov	r0, #10
	asr	r6, r5, #31
	mov	r7, #0
	add	r8, sp, #304
	strb	r0, [sp, #327]
.LBB0_3:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r6
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r7
	add	r7, r7, #1
	sub	r2, r5, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r5, #9
	rscs	r2, r6, #0
	mov	r5, r0
	mov	r6, r1
	blo	.LBB0_3
@ %bb.4:
	sub	r0, r8, r7
	add	r2, r7, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	add	r0, r9, #16
	ldmib	r9, {r1, r2, r3}
	movw	r7, #144
	mov	r6, sp
.LBB0_5:                                @ =>This Inner Loop Header: Depth=1
	ldr	r5, [r0], #4
	subs	r7, r7, #4
	str	r5, [r6], #4
	bne	.LBB0_5
@ %bb.6:
	ldr	r0, .LCPI0_1
.LPC0_1:
	ldr	r0, [pc, r0]
	bl	ends
	mov	r4, r0
	mov	r0, #10
	asr	r5, r4, #31
	mov	r6, #0
	strb	r0, [sp, #327]
.LBB0_7:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #10
	mov	r3, #0
	bl	__aeabi_uldivmod
	add	r2, r0, r0, lsl #2
	sub	r3, r8, r6
	add	r6, r6, #1
	sub	r2, r4, r2, lsl #1
	orr	r2, r2, #48
	strb	r2, [r3, #22]
	rsbs	r2, r4, #9
	rscs	r2, r5, #0
	mov	r4, r0
	mov	r5, r1
	blo	.LBB0_7
@ %bb.8:
	sub	r0, r8, r6
	add	r2, r6, #1
	add	r1, r0, #23
	mov	r7, #4
	mov	r0, #1
	@APP
	svc	#0
	@NO_APP
	mov	r0, #0
	add	sp, sp, #328
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
	.p2align	2
@ %bb.9:
.LCPI0_0:
	.long	g-(.LPC0_0+8)
.LCPI0_1:
	.long	g-(.LPC0_1+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function ends
	.type	ends,%function
	.code	32                              @ @ends
ends:
	.fnstart
@ %bb.0:
	.pad	#16
	sub	sp, sp, #16
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	ldr	r12, [sp, #92]
	mov	r4, #100
	mul	r5, r0, r4
	str	r0, [sp, #16]
	ldr	lr, [sp, #172]
	add	r4, r12, r12, lsl #2
	add	r12, sp, #20
	stm	r12, {r1, r2, r3}
	add	r0, r5, r4, lsl #1
	add	r0, r0, lr
	pop	{r4, r5, r11, lr}
	add	sp, sp, #16
	bx	lr
.Lfunc_end1:
	.size	ends, .Lfunc_end1-ends
	.cantunwind
	.fnend
                                        @ -- End function
	.type	g,%object                       @ @g
	.data
	.p2align	3, 0x0
g:
	.long	3                               @ 0x3
	.long	1                               @ 0x1
	.long	4                               @ 0x4
	.long	1                               @ 0x1
	.long	5                               @ 0x5
	.long	9                               @ 0x9
	.long	2                               @ 0x2
	.long	6                               @ 0x6
	.long	5                               @ 0x5
	.long	3                               @ 0x3
	.long	5                               @ 0x5
	.long	8                               @ 0x8
	.long	9                               @ 0x9
	.long	7                               @ 0x7
	.long	9                               @ 0x9
	.long	3                               @ 0x3
	.long	2                               @ 0x2
	.long	3                               @ 0x3
	.long	8                               @ 0x8
	.long	4                               @ 0x4
	.zero	80
	.size	g, 160

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym g
	.eabi_attribute	30, 3	@ Tag_ABI_optimization_goals

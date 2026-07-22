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
	.file	"structs.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	16                              @ @main
	.thumb_func
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, lr}
	push.w	{r4, r5, r6, r7, r8, r9, r10, lr}
	.pad	#96
	sub	sp, #96
	ldr	r0, .LCPI0_0
	add	r5, sp, #40
	movs	r1, #5
	movs	r2, #6
.LPC0_0:
	add	r0, pc
	adds	r0, #32
	vld1.64	{d16, d17}, [r0]!
	vld1.64	{d18, d19}, [r0]
	mov	r0, r5
	vst1.64	{d16, d17}, [r0]!
	vst1.64	{d18, d19}, [r0]
	mov	r0, r5
	bl	swap
	movs	r0, #32
	add.w	r8, sp, #4
	str	r0, [sp, #36]
	mov	r0, r8
	ldr	r2, [sp, #36]
	mov	r1, r5
	bl	copy
	add	r3, sp, #4
	mov.w	r6, #1000
	ldm	r3, {r0, r1, r2, r3}
	movw	r10, #52429
	mov.w	r12, #0
	movt	r10, #52428
	mov.w	lr, #-858993460
	add.w	r9, sp, #72
	muls	r0, r6, r0
	mov.w	r6, #100
	mla	r0, r1, r6, r0
	mov.w	r1, #10
	strb.w	r1, [sp, #95]
	add.w	r1, r2, r2, lsl #2
	add.w	r0, r0, r1, lsl #1
	adds	r1, r0, r3
	movs	r3, #0
	asr.w	r2, r1, #31
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	lsr.w	r0, r1, #1
	add.w	r5, r9, r3
	orr.w	r0, r0, r2, lsl #31
	subs	r3, #1
	adds.w	r6, r0, r2, lsr #1
	adc	r6, r6, #0
	umull	r7, r4, r6, r10
	bic	r7, r4, #3
	add.w	r4, r7, r4, lsr #2
	lsr.w	r7, r2, #1
	subs	r4, r6, r4
	subs	r0, r0, r4
	umull	r4, r6, r0, r10
	sbc	r7, r7, #0
	mla	r0, r0, lr, r6
	add.w	r6, r4, r4, lsl #2
	sub.w	r6, r1, r6, lsl #1
	rsbs.w	r1, r1, #9
	sbcs.w	r1, r12, r2
	mla	r0, r7, r10, r0
	orr	r6, r6, #48
	mov	r1, r4
	strb	r6, [r5, #22]
	mov	r2, r0
	blo	.LBB0_1
@ %bb.2:
	add.w	r0, r9, r3
	rsb.w	r2, r3, #1
	add.w	r1, r0, #23
	movs	r7, #4
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	add.w	r1, r8, #16
	movs	r2, #6
	movs	r0, #1
	@APP
	svc	#0
	@NO_APP
	movs	r2, #1
	movs	r0, #1
	ldr	r1, .LCPI0_1
.LPC0_1:
	add	r1, pc
	@APP
	svc	#0
	@NO_APP
	movs	r0, #0
	add	sp, #96
	pop.w	{r4, r5, r6, r7, r8, r9, r10, pc}
	.p2align	2
@ %bb.3:
.LCPI0_0:
	.long	shapes-(.LPC0_0+4)
.LCPI0_1:
	.long	.L.str-(.LPC0_1+4)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	1                               @ -- Begin function swap
	.type	swap,%function
	.code	16                              @ @swap
	.thumb_func
swap:
	.fnstart
@ %bb.0:
	strd	r2, r1, [r0]
	bx	lr
.Lfunc_end1:
	.size	swap, .Lfunc_end1-swap
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	1                               @ -- Begin function copy
	.type	copy,%function
	.code	16                              @ @copy
	.thumb_func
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

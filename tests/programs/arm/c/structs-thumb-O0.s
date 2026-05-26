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
	.save	{r7, lr}
	push	{r7, lr}
	.pad	#88
	sub	sp, #88
	ldr	r0, .LCPI0_0
.LPC0_0:
	add	r0, pc
	add.w	r1, r0, #32
	vld1.32	{d16, d17}, [r1]!
	add	r0, sp, #56
	str	r0, [sp, #4]                    @ 4-byte Spill
	vst1.64	{d16, d17}, [r0]!
	vld1.32	{d16, d17}, [r1]
	vst1.64	{d16, d17}, [r0]
	ldr	r1, [sp, #56]
	ldr	r2, [sp, #60]
	add	r0, sp, #48
	bl	swap
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	vldr	d16, [sp, #48]
	vstr	d16, [sp, #56]
	movs	r0, #32
	str	r0, [sp, #44]
	ldr	r2, [sp, #44]
	add	r0, sp, #12
	str	r0, [sp, #8]                    @ 4-byte Spill
	bl	copy
	ldr	r0, [sp, #12]
	ldr	r3, [sp, #16]
	ldr	r2, [sp, #20]
	ldr	r1, [sp, #24]
	mov.w	r12, #100
	mul	r12, r3, r12
	mov.w	r3, #1000
	mla	r0, r0, r3, r12
	add.w	r2, r2, r2, lsl #2
	add.w	r0, r0, r2, lsl #1
	add	r0, r1
	asrs	r1, r0, #31
	bl	print_num
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	adds	r0, #16
	movs	r1, #6
	bl	print
	ldr	r0, .LCPI0_1
.LPC0_1:
	add	r0, pc
	movs	r1, #1
	bl	print
	movs	r0, #0
	add	sp, #88
	pop	{r7, pc}
	.p2align	2
@ %bb.1:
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
	.pad	#12
	sub	sp, #12
	str	r1, [sp]                        @ 4-byte Spill
	mov	r1, r0
	ldr	r0, [sp]                        @ 4-byte Reload
                                        @ kill: def $r3 killed $r2
                                        @ kill: def $r3 killed $r0
	str	r2, [sp, #8]
	str	r0, [sp, #4]
	ldr	r0, [sp, #8]
	str	r0, [r1]
	ldr	r0, [sp, #4]
	str	r0, [r1, #4]
	add	sp, #12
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
	.save	{r7, lr}
	push	{r7, lr}
	.pad	#16
	sub	sp, #16
	str	r0, [sp, #12]
	str	r1, [sp, #8]
	str	r2, [sp, #4]
	ldr	r0, [sp, #12]
	ldr	r1, [sp, #8]
	ldr	r2, [sp, #4]
	bl	memcpy
	add	sp, #16
	pop	{r7, pc}
.Lfunc_end2:
	.size	copy, .Lfunc_end2-copy
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	1                               @ -- Begin function print_num
	.type	print_num,%function
	.code	16                              @ @print_num
	.thumb_func
print_num:
	.fnstart
@ %bb.0:
	.save	{r7, lr}
	push	{r7, lr}
	.pad	#40
	sub	sp, #40
                                        @ kill: def $r2 killed $r1
                                        @ kill: def $r2 killed $r0
	str	r1, [sp, #36]
	str	r0, [sp, #32]
	movs	r0, #23
	str	r0, [sp, #4]
	ldr	r2, [sp, #4]
	add	r1, sp, #8
	movs	r0, #10
	strb	r0, [r1, r2]
	b	.LBB3_1
.LBB3_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #32]
	ldr	r2, [sp, #36]
	lsrs	r1, r0, #1
	orr.w	r1, r1, r2, lsl #31
	adds.w	r1, r1, r2, lsr #1
	adc	r1, r1, #0
	movw	r2, #52429
	movt	r2, #52428
	umull	r3, r12, r1, r2
	bic	r3, r12, #3
	add.w	r3, r3, r12, lsr #2
	subs	r1, r1, r3
	and	r0, r0, #1
	orr.w	r0, r0, r1, lsl #1
	orr	r0, r0, #48
	ldr	r1, [sp, #4]
	subs	r3, r1, #1
	str	r3, [sp, #4]
	add	r1, sp, #8
	strb	r0, [r1, r3]
	ldr	r1, [sp, #32]
	ldr	r0, [sp, #36]
	lsr.w	r1, r1, #1
	orr.w	r1, r1, r0, lsl #31
	adds.w	r3, r1, r0, lsr #1
	adc	r3, r3, #0
	umull	r12, lr, r3, r2
	bic	r12, lr, #3
	add.w	r12, r12, lr, lsr #2
	sub.w	r3, r3, r12
	subs	r3, r1, r3
	umull	r1, lr, r3, r2
	mov.w	r12, #-858993460
	mla	r3, r3, r12, lr
	lsr.w	r0, r0, #1
	sbc	r0, r0, #0
	mla	r0, r0, r2, r3
	str	r1, [sp, #32]
	str	r0, [sp, #36]
	b	.LBB3_2
.LBB3_2:                                @   in Loop: Header=BB3_1 Depth=1
	ldr	r0, [sp, #32]
	ldr	r1, [sp, #36]
	orrs	r0, r1
	cmp	r0, #0
	bne	.LBB3_1
	b	.LBB3_3
.LBB3_3:
	ldr	r1, [sp, #4]
	add	r0, sp, #8
	add	r0, r1
	rsb.w	r1, r1, #24
	bl	print
	add	sp, #40
	pop	{r7, pc}
.Lfunc_end3:
	.size	print_num, .Lfunc_end3-print_num
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	1                               @ -- Begin function print
	.type	print,%function
	.code	16                              @ @print
	.thumb_func
print:
	.fnstart
@ %bb.0:
	.save	{r7, lr}
	push	{r7, lr}
	.pad	#8
	sub	sp, #8
	str	r0, [sp, #4]
	str	r1, [sp]
	ldr	r2, [sp, #4]
	ldr	r3, [sp]
	movs	r0, #4
	movs	r1, #1
	bl	sys3
	add	sp, #8
	pop	{r7, pc}
.Lfunc_end4:
	.size	print, .Lfunc_end4-print
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	1                               @ -- Begin function sys3
	.type	sys3,%function
	.code	16                              @ @sys3
	.thumb_func
sys3:
	.fnstart
@ %bb.0:
	.save	{r7, lr}
	push	{r7, lr}
	.pad	#32
	sub	sp, #32
	str	r0, [sp, #28]
	str	r1, [sp, #24]
	str	r2, [sp, #20]
	str	r3, [sp, #16]
	ldr	r0, [sp, #28]
	str	r0, [sp, #12]
	ldr	r0, [sp, #24]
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
	add	sp, #32
	pop	{r7, pc}
.Lfunc_end5:
	.size	sys3, .Lfunc_end5-sys3
	.cantunwind
	.fnend
                                        @ -- End function
	.type	shapes,%object                  @ @shapes
	.data
	.p2align	2, 0x0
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
	.addrsig_sym swap
	.addrsig_sym copy
	.addrsig_sym print_num
	.addrsig_sym print
	.addrsig_sym sys3
	.addrsig_sym shapes
	.eabi_attribute	30, 6	@ Tag_ABI_optimization_goals

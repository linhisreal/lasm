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
	.file	"heap.c"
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
	.pad	#112
	sub	sp, sp, #112
	mov	r0, #0
	str	r0, [r11, #-40]                 @ 4-byte Spill
	mov	r1, #12288
	str	r1, [sp, #56]                   @ 4-byte Spill
	mov	r2, #34
	str	r2, [r11, #-48]                 @ 4-byte Spill
	bl	map
	ldr	r1, [r11, #-40]                 @ 4-byte Reload
	str	r0, [r11, #-4]
	ldr	r0, [r11, #-4]
	bfc	r0, #12, #20
	bl	print_num
	ldr	r1, [sp, #56]                   @ 4-byte Reload
	ldr	r0, [r11, #-4]
	bl	sum
	ldr	r1, [r11, #-40]                 @ 4-byte Reload
	bl	print_num
	ldr	r1, [sp, #56]                   @ 4-byte Reload
	ldr	r0, [r11, #-4]
	mov	r2, #1
	str	r2, [r11, #-36]                 @ 4-byte Spill
	bl	fill
	ldr	r3, [r11, #-40]                 @ 4-byte Reload
	ldr	r2, [r11, #-36]                 @ 4-byte Reload
	ldr	r0, [r11, #-4]
	add	r1, r0, #4096
	mov	r0, #91
	str	r0, [r11, #-44]                 @ 4-byte Spill
	bl	sys3
	asr	r1, r0, #31
	bl	print_num
	ldr	r0, [r11, #-4]
	add	r0, r0, #4096
	mov	r1, #4096
	str	r1, [r11, #-28]                 @ 4-byte Spill
	mov	r2, #50
	str	r2, [r11, #-52]                 @ 4-byte Spill
	bl	map
	ldr	r1, [r11, #-4]
	sub	r0, r0, r1
	asr	r1, r0, #31
	bl	print_num
	ldr	r1, [sp, #56]                   @ 4-byte Reload
	ldr	r0, [r11, #-4]
	bl	sum
	ldr	r1, [r11, #-40]                 @ 4-byte Reload
	bl	print_num
	ldr	r1, [r11, #-28]                 @ 4-byte Reload
	ldr	r0, [r11, #-4]
	add	r0, r0, #4096
	movw	r2, #34
	movt	r2, #16
	bl	map
	rsb	r0, r0, #0
	asr	r1, r0, #31
	bl	print_num
	ldr	r2, [r11, #-52]                 @ 4-byte Reload
	ldr	r1, [r11, #-28]                 @ 4-byte Reload
	ldr	r0, [r11, #-4]
	add	r0, r0, #1
	bl	map
	rsb	r0, r0, #0
	asr	r1, r0, #31
	bl	print_num
	ldr	r2, [r11, #-48]                 @ 4-byte Reload
	ldr	r1, [r11, #-40]                 @ 4-byte Reload
	mov	r0, r1
	bl	map
	rsb	r0, r0, #0
	asr	r1, r0, #31
	bl	print_num
	ldr	r0, [r11, #-40]                 @ 4-byte Reload
	ldr	r1, [r11, #-28]                 @ 4-byte Reload
	mov	r2, #32
	bl	map
	rsb	r0, r0, #0
	asr	r1, r0, #31
	bl	print_num
	ldr	r0, [r11, #-40]                 @ 4-byte Reload
	ldr	r1, [r11, #-28]                 @ 4-byte Reload
	mov	r2, #2
	bl	map
	rsb	r0, r0, #0
	asr	r1, r0, #31
	bl	print_num
	ldr	r0, [r11, #-44]                 @ 4-byte Reload
	ldr	r3, [r11, #-40]                 @ 4-byte Reload
	ldr	r2, [r11, #-28]                 @ 4-byte Reload
	ldr	r1, [r11, #-4]
	add	r1, r1, #1
	bl	sys3
	rsb	r0, r0, #0
	asr	r1, r0, #31
	bl	print_num
	ldr	r0, [r11, #-44]                 @ 4-byte Reload
	ldr	r3, [r11, #-40]                 @ 4-byte Reload
	ldr	r1, [r11, #-4]
	mov	r2, r3
	bl	sys3
	rsb	r0, r0, #0
	asr	r1, r0, #31
	bl	print_num
	ldr	r3, [r11, #-36]                 @ 4-byte Reload
	ldr	r2, [r11, #-28]                 @ 4-byte Reload
	ldr	r1, [r11, #-4]
	mov	r0, #125
	str	r0, [r11, #-32]                 @ 4-byte Spill
	bl	sys3
	asr	r1, r0, #31
	bl	print_num
	ldr	r0, [r11, #-32]                 @ 4-byte Reload
	ldr	r2, [r11, #-28]                 @ 4-byte Reload
	ldr	r1, [r11, #-4]
	mov	r3, #3
	bl	sys3
                                        @ kill: def $r1 killed $r0
	asr	r1, r0, #31
	bl	print_num
	bl	heap
	movw	r0, #0
	str	r0, [r11, #-8]
	movw	r0, #0
	str	r0, [r11, #-12]
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r11, #-12]
	cmp	r0, #40
	bge	.LBB0_4
@ %bb.2:                                @   in Loop: Header=BB0_1 Depth=1
	mov	r0, #0
	str	r0, [sp, #52]                   @ 4-byte Spill
	movw	r1, #34464
	movt	r1, #1
	str	r1, [sp, #48]                   @ 4-byte Spill
	mov	r2, #33
	bl	map
	str	r0, [r11, #-16]
	ldr	r0, [r11, #-16]
	mov	r1, #100
	str	r1, [sp, #32]                   @ 4-byte Spill
	bl	sum
	str	r0, [sp, #36]                   @ 4-byte Spill
	ldr	r0, [r11, #-16]
	movw	r1, #33464
	movt	r1, #1
	str	r1, [sp, #40]                   @ 4-byte Spill
	add	r0, r0, r1
	mov	r1, #1000
	str	r1, [sp, #44]                   @ 4-byte Spill
	bl	sum
	ldr	r1, [sp, #32]                   @ 4-byte Reload
	mov	r2, r0
	ldr	r0, [sp, #36]                   @ 4-byte Reload
	add	r2, r0, r2
	ldr	r0, [r11, #-8]
	add	r0, r0, r2
	str	r0, [r11, #-8]
	ldr	r0, [r11, #-16]
	ldr	r2, [r11, #-12]
	bl	fill
	ldr	r2, [sp, #40]                   @ 4-byte Reload
	ldr	r1, [sp, #44]                   @ 4-byte Reload
	ldr	r0, [r11, #-16]
	add	r0, r0, r2
	ldr	r2, [r11, #-12]
	bl	fill
	ldr	r1, [sp, #48]                   @ 4-byte Reload
	ldr	r0, [r11, #-16]
	bl	sum
	ldr	r2, [sp, #48]                   @ 4-byte Reload
	ldr	r3, [sp, #52]                   @ 4-byte Reload
	mov	r1, r0
	ldr	r0, [r11, #-8]
	add	r0, r0, r1
	str	r0, [r11, #-8]
	ldr	r1, [r11, #-16]
	mov	r0, #91
	bl	sys3
                                        @ kill: def $r1 killed $r0
	asr	r1, r0, #31
	bl	print_num
@ %bb.3:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [r11, #-12]
	add	r0, r0, #1
	str	r0, [r11, #-12]
	b	.LBB0_1
.LBB0_4:
	ldr	r0, [r11, #-8]
	mov	r1, #0
	str	r1, [sp, #28]                   @ 4-byte Spill
	bl	print_num
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	mov	r1, #8192
	str	r1, [sp, #12]                   @ 4-byte Spill
	mov	r2, #34
	bl	map
	ldr	r1, [sp, #12]                   @ 4-byte Reload
	str	r0, [r11, #-20]
	ldr	r0, [r11, #-20]
	mov	r2, #9
	bl	fill
	ldr	r1, [sp, #12]                   @ 4-byte Reload
	ldr	r0, [r11, #-20]
	bl	sum
	ldr	r2, [sp, #12]                   @ 4-byte Reload
	mov	r1, r0
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	str	r1, [r11, #-24]
	ldr	r1, [r11, #-20]
	mov	r3, sp
	str	r0, [r3, #8]
	str	r0, [r3, #4]
	mov	r0, #1
	str	r0, [r3]
	mov	r0, #163
	str	r0, [sp, #16]                   @ 4-byte Spill
	mov	r3, #81920
	str	r3, [sp, #20]                   @ 4-byte Spill
	bl	sys6
	ldr	r1, [sp, #12]                   @ 4-byte Reload
	str	r0, [r11, #-20]
	ldr	r0, [r11, #-20]
	bl	sum
	ldr	r1, [sp, #28]                   @ 4-byte Reload
	ldr	r2, [r11, #-24]
	sub	r0, r0, r2
	clz	r0, r0
	lsr	r0, r0, #5
	bl	print_num
	ldr	r0, [r11, #-20]
	add	r0, r0, #8192
	mov	r1, #73728
	bl	sum
	ldr	r1, [sp, #28]                   @ 4-byte Reload
	bl	print_num
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	ldr	r2, [sp, #20]                   @ 4-byte Reload
	ldr	r3, [sp, #28]                   @ 4-byte Reload
	ldr	r1, [r11, #-20]
	mov	r12, sp
	str	r3, [r12, #8]
	str	r3, [r12, #4]
	str	r3, [r12]
	mov	r3, #4096
	str	r3, [sp, #24]                   @ 4-byte Spill
	bl	sys6
	ldr	r1, [r11, #-20]
	sub	r0, r0, r1
	asr	r1, r0, #31
	bl	print_num
	ldr	r1, [sp, #24]                   @ 4-byte Reload
	ldr	r0, [r11, #-20]
	bl	sum
	ldr	r1, [sp, #28]                   @ 4-byte Reload
	bl	print_num
	ldr	r0, [r11, #-4]
	mov	r1, #12288
	bl	sum
	ldr	r1, [sp, #28]                   @ 4-byte Reload
                                        @ kill: def $r2 killed $r0
	bl	print_num
	movw	r0, #0
	mov	sp, r11
	pop	{r11, pc}
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function map
	.type	map,%function
	.code	32                              @ @map
map:
	.fnstart
@ %bb.0:
	.save	{r4, r10, r11, lr}
	push	{r4, r10, r11, lr}
	.setfp	r11, sp, #8
	add	r11, sp, #8
	.pad	#24
	sub	sp, sp, #24
	str	r0, [r11, #-12]
	str	r1, [sp, #16]
	str	r2, [sp, #12]
	ldr	r1, [r11, #-12]
	ldr	r2, [sp, #16]
	ldr	r4, [sp, #12]
	movw	r0, #192
	movw	r3, #3
	mvn	lr, #0
	movw	r12, #0
	str	r4, [sp]
	str	lr, [sp, #4]
	str	r12, [sp, #8]
	bl	sys6
	sub	sp, r11, #8
	pop	{r4, r10, r11, pc}
.Lfunc_end1:
	.size	map, .Lfunc_end1-map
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
	.p2align	2                               @ -- Begin function sum
	.type	sum,%function
	.code	32                              @ @sum
sum:
	.fnstart
@ %bb.0:
	.pad	#16
	sub	sp, sp, #16
	str	r0, [sp, #12]
	str	r1, [sp, #8]
	movw	r0, #0
	str	r0, [sp, #4]
	movw	r0, #0
	str	r0, [sp]
.LBB3_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp]
	ldr	r1, [sp, #8]
	cmp	r0, r1
	bge	.LBB3_4
@ %bb.2:                                @   in Loop: Header=BB3_1 Depth=1
	ldr	r0, [sp, #4]
	movw	r1, #31
	mul	r0, r0, r1
	ldr	r1, [sp, #12]
	ldr	r2, [sp]
	add	r1, r1, r2
	ldrb	r1, [r1]
	add	r0, r0, r1
	str	r0, [sp, #4]
@ %bb.3:                                @   in Loop: Header=BB3_1 Depth=1
	ldr	r0, [sp]
	add	r0, r0, #1
	str	r0, [sp]
	b	.LBB3_1
.LBB3_4:
	ldr	r0, [sp, #4]
	add	sp, sp, #16
	bx	lr
.Lfunc_end3:
	.size	sum, .Lfunc_end3-sum
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function fill
	.type	fill,%function
	.code	32                              @ @fill
fill:
	.fnstart
@ %bb.0:
	.pad	#16
	sub	sp, sp, #16
	str	r0, [sp, #12]
	str	r1, [sp, #8]
	str	r2, [sp, #4]
	movw	r0, #0
	str	r0, [sp]
.LBB4_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp]
	ldr	r1, [sp, #8]
	cmp	r0, r1
	bge	.LBB4_4
@ %bb.2:                                @   in Loop: Header=BB4_1 Depth=1
	ldr	r0, [sp, #4]
	ldr	r1, [sp]
	movw	r2, #7
	mul	r1, r1, r2
	add	r0, r0, r1
	ldr	r1, [sp, #12]
	ldr	r2, [sp]
	add	r1, r1, r2
	strb	r0, [r1]
@ %bb.3:                                @   in Loop: Header=BB4_1 Depth=1
	ldr	r0, [sp]
	add	r0, r0, #1
	str	r0, [sp]
	b	.LBB4_1
.LBB4_4:
	add	sp, sp, #16
	bx	lr
.Lfunc_end4:
	.size	fill, .Lfunc_end4-fill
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
.Lfunc_end5:
	.size	sys3, .Lfunc_end5-sys3
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function heap
	.type	heap,%function
	.code	32                              @ @heap
heap:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	.setfp	r11, sp
	mov	r11, sp
	.pad	#72
	sub	sp, sp, #72
	mov	r0, #0
	str	r0, [sp, #16]                   @ 4-byte Spill
	bl	brk
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	str	r0, [r11, #-4]
	ldr	r0, [r11, #-4]
	bfc	r0, #12, #20
	bl	print_num
	ldr	r0, [r11, #-4]
	movw	r1, #10000
	str	r1, [sp, #8]                    @ 4-byte Spill
	add	r0, r0, r1
	bl	brk
	ldr	r1, [r11, #-4]
	sub	r0, r0, r1
	asr	r1, r0, #31
	bl	print_num
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	ldr	r0, [r11, #-4]
	bl	sum
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	bl	print_num
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	ldr	r0, [r11, #-4]
	mov	r2, #3
	bl	fill
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	ldr	r0, [r11, #-4]
	bl	sum
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	bl	print_num
	ldr	r0, [r11, #-4]
	movw	r1, #5000
	str	r1, [sp, #12]                   @ 4-byte Spill
	add	r0, r0, r1
	bl	brk
	ldr	r1, [r11, #-4]
	sub	r0, r0, r1
	asr	r1, r0, #31
	bl	print_num
	ldr	r0, [r11, #-4]
	movw	r1, #20000
	add	r0, r0, r1
	bl	brk
	ldr	r1, [r11, #-4]
	sub	r0, r0, r1
	asr	r1, r0, #31
	bl	print_num
	ldr	r1, [sp, #12]                   @ 4-byte Reload
	ldr	r0, [r11, #-4]
	bl	sum
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	bl	print_num
	ldr	r0, [r11, #-4]
	add	r0, r0, #8192
	movw	r1, #11808
	bl	sum
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	bl	print_num
	mov	r0, #4096
	bl	brk
	ldr	r1, [r11, #-4]
	sub	r0, r0, r1
	asr	r1, r0, #31
	bl	print_num
	ldr	r0, [r11, #-4]
	bl	brk
	ldr	r1, [r11, #-4]
	sub	r0, r0, r1
                                        @ kill: def $r1 killed $r0
	asr	r1, r0, #31
	bl	print_num
	movw	r0, #0
	str	r0, [r11, #-8]
	add	r0, sp, #32
	movw	r1, #0
	movw	r2, #32
	and	r1, r1, #255
	bl	memset
	movw	r0, #0
	str	r0, [sp, #28]
.LBB6_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #28]
	cmp	r0, #400
	bge	.LBB6_6
@ %bb.2:                                @   in Loop: Header=BB6_1 Depth=1
	ldr	r0, [sp, #28]
	add	r0, r0, r0, lsl #2
	asr	r1, r0, #31
	add	r1, r0, r1, lsr #29
	bic	r1, r1, #7
	sub	r0, r0, r1
	str	r0, [sp, #24]
	ldr	r0, [sp, #28]
	mov	r1, #37
	mul	r2, r0, r1
	movw	r0, #19923
	movt	r0, #4194
	smmul	r1, r2, r0
	asr	r0, r1, #5
	add	r0, r0, r1, lsr #31
	mov	r1, #500
	mls	r0, r0, r1, r2
	add	r0, r0, #40
	str	r0, [sp, #20]
	ldr	r1, [sp, #24]
	add	r0, sp, #32
	add	r0, r0, r1, lsl #2
	ldr	r0, [r0]
	movw	r1, #0
	cmp	r0, r1
	beq	.LBB6_4
@ %bb.3:                                @   in Loop: Header=BB6_1 Depth=1
	ldr	r1, [sp, #24]
	add	r0, sp, #32
	add	r0, r0, r1, lsl #2
	ldr	r0, [r0]
	bl	give
.LBB6_4:                                @   in Loop: Header=BB6_1 Depth=1
	ldr	r0, [sp, #20]
	bl	take
	mov	r1, r0
	ldr	r2, [sp, #24]
	add	r0, sp, #32
	str	r0, [sp, #4]                    @ 4-byte Spill
	str	r1, [r0, r2, lsl #2]
	ldr	r1, [sp, #24]
	ldr	r0, [r0, r1, lsl #2]
	ldr	r1, [sp, #20]
	ldr	r2, [sp, #28]
	bl	fill
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	ldr	r1, [sp, #24]
	add	r0, r0, r1, lsl #2
	ldr	r0, [r0]
	ldr	r1, [sp, #20]
	bl	sum
	mov	r1, r0
	ldr	r0, [r11, #-8]
	add	r0, r0, r1
	str	r0, [r11, #-8]
@ %bb.5:                                @   in Loop: Header=BB6_1 Depth=1
	ldr	r0, [sp, #28]
	add	r0, r0, #1
	str	r0, [sp, #28]
	b	.LBB6_1
.LBB6_6:
	ldr	r0, [r11, #-8]
	mov	r1, #0
	bl	print_num
	mov	sp, r11
	pop	{r11, pc}
.Lfunc_end6:
	.size	heap, .Lfunc_end6-heap
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function sys6
	.type	sys6,%function
	.code	32                              @ @sys6
sys6:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r7, r10, r11, lr}
	push	{r4, r5, r7, r10, r11, lr}
	.setfp	r11, sp, #16
	add	r11, sp, #16
	.pad	#44
	sub	sp, sp, #44
	ldr	r12, [r11, #16]
	ldr	r12, [r11, #12]
	ldr	r12, [r11, #8]
	str	r0, [r11, #-20]
	str	r1, [r11, #-24]
	str	r2, [r11, #-28]
	str	r3, [sp, #28]
	ldr	r0, [r11, #-20]
	str	r0, [sp, #24]
	ldr	r0, [r11, #-24]
	str	r0, [sp, #20]
	ldr	r0, [r11, #-28]
	str	r0, [sp, #16]
	ldr	r0, [sp, #28]
	str	r0, [sp, #12]
	ldr	r0, [r11, #8]
	str	r0, [sp, #8]
	ldr	r0, [r11, #12]
	str	r0, [sp, #4]
	ldr	r0, [r11, #16]
	str	r0, [sp]
	ldr	r0, [sp, #20]
	ldr	r7, [sp, #24]
	ldr	r1, [sp, #16]
	ldr	r2, [sp, #12]
	ldr	r3, [sp, #8]
	ldr	r4, [sp, #4]
	ldr	r5, [sp]
	@APP
	svc	#0
	@NO_APP
	str	r0, [sp, #20]
	ldr	r0, [sp, #20]
	sub	sp, r11, #16
	pop	{r4, r5, r7, r10, r11, pc}
.Lfunc_end7:
	.size	sys6, .Lfunc_end7-sys6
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
.Lfunc_end8:
	.size	print, .Lfunc_end8-print
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function brk
	.type	brk,%function
	.code	32                              @ @brk
brk:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	.setfp	r11, sp
	mov	r11, sp
	.pad	#8
	sub	sp, sp, #8
	str	r0, [sp, #4]
	ldr	r1, [sp, #4]
	movw	r0, #45
	movw	r3, #0
	mov	r2, r3
	bl	sys3
	mov	sp, r11
	pop	{r11, pc}
.Lfunc_end9:
	.size	brk, .Lfunc_end9-brk
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function give
	.type	give,%function
	.code	32                              @ @give
give:
	.fnstart
@ %bb.0:
	.pad	#8
	sub	sp, sp, #8
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	mvn	r1, #7
	add	r0, r0, r1
	str	r0, [sp]
	ldr	r0, .LCPI10_1
.LPC10_1:
	add	r0, pc, r0
	ldr	r0, [r0]
	ldr	r1, [sp]
	str	r0, [r1]
	ldr	r0, [sp]
	ldr	r1, .LCPI10_0
.LPC10_0:
	add	r1, pc, r1
	str	r0, [r1]
	add	sp, sp, #8
	bx	lr
	.p2align	2
@ %bb.1:
.LCPI10_0:
	.long	unused-(.LPC10_0+8)
.LCPI10_1:
	.long	unused-(.LPC10_1+8)
.Lfunc_end10:
	.size	give, .Lfunc_end10-give
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function take
	.type	take,%function
	.code	32                              @ @take
take:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	.setfp	r11, sp
	mov	r11, sp
	.pad	#24
	sub	sp, sp, #24
	str	r0, [r11, #-8]
	ldr	r0, [r11, #-8]
	add	r0, r0, #15
	mvn	r1, #15
	and	r0, r0, r1
	str	r0, [r11, #-8]
	ldr	r0, .LCPI11_0
.LPC11_0:
	add	r0, pc, r0
	str	r0, [sp, #12]
.LBB11_1:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #12]
	ldr	r0, [r0]
	movw	r1, #0
	cmp	r0, r1
	beq	.LBB11_6
@ %bb.2:                                @   in Loop: Header=BB11_1 Depth=1
	ldr	r0, [sp, #12]
	ldr	r0, [r0]
	ldr	r0, [r0, #4]
	ldr	r1, [r11, #-8]
	cmp	r0, r1
	blt	.LBB11_4
@ %bb.3:
	ldr	r0, [sp, #12]
	ldr	r0, [r0]
	str	r0, [sp, #8]
	ldr	r0, [sp, #8]
	ldr	r0, [r0]
	ldr	r1, [sp, #12]
	str	r0, [r1]
	ldr	r0, [sp, #8]
	add	r0, r0, #8
	str	r0, [r11, #-4]
	b	.LBB11_9
.LBB11_4:                               @   in Loop: Header=BB11_1 Depth=1
	b	.LBB11_5
.LBB11_5:                               @   in Loop: Header=BB11_1 Depth=1
	ldr	r0, [sp, #12]
	ldr	r0, [r0]
	str	r0, [sp, #12]
	b	.LBB11_1
.LBB11_6:
	movw	r0, #0
	bl	brk
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	add	r0, r0, #8
	ldr	r1, [r11, #-8]
	add	r0, r0, r1
	bl	brk
	ldr	r1, [sp, #4]
	add	r1, r1, #8
	ldr	r2, [r11, #-8]
	add	r1, r1, r2
	cmp	r0, r1
	beq	.LBB11_8
@ %bb.7:
	movw	r0, #0
	str	r0, [r11, #-4]
	b	.LBB11_9
.LBB11_8:
	ldr	r0, [r11, #-8]
	ldr	r1, [sp, #4]
	str	r0, [r1, #4]
	ldr	r0, [sp, #4]
	add	r0, r0, #8
	str	r0, [r11, #-4]
.LBB11_9:
	ldr	r0, [r11, #-4]
	mov	sp, r11
	pop	{r11, pc}
	.p2align	2
@ %bb.10:
.LCPI11_0:
	.long	unused-(.LPC11_0+8)
.Lfunc_end11:
	.size	take, .Lfunc_end11-take
	.cantunwind
	.fnend
                                        @ -- End function
	.type	unused,%object                  @ @unused
	.local	unused
	.comm	unused,4,4
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym map
	.addrsig_sym print_num
	.addrsig_sym sum
	.addrsig_sym fill
	.addrsig_sym sys3
	.addrsig_sym heap
	.addrsig_sym sys6
	.addrsig_sym print
	.addrsig_sym brk
	.addrsig_sym give
	.addrsig_sym take
	.addrsig_sym unused
	.eabi_attribute	30, 6	@ Tag_ABI_optimization_goals

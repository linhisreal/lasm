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
	.p2align	1
	.type	main,%function
	.code	16                              @ @main
	.thumb_func
main:
	.fnstart
@ %bb.0:
	.save	{r7, lr}
	push	{r7, lr}
	.pad	#112
	sub	sp, #112
	movs	r0, #0
	str	r0, [sp, #84]                   @ 4-byte Spill
	mov.w	r1, #12288
	str	r1, [sp, #56]                   @ 4-byte Spill
	movs	r2, #34
	str	r2, [sp, #64]                   @ 4-byte Spill
	bl	map
	ldr	r1, [sp, #84]                   @ 4-byte Reload
	str	r0, [sp, #108]
	ldr	r0, [sp, #108]
	bfc	r0, #12, #20
	bl	print_num
	ldr	r1, [sp, #56]                   @ 4-byte Reload
	ldr	r0, [sp, #108]
	bl	sum
	ldr	r1, [sp, #84]                   @ 4-byte Reload
	bl	print_num
	ldr	r1, [sp, #56]                   @ 4-byte Reload
	ldr	r0, [sp, #108]
	movs	r2, #1
	str	r2, [sp, #72]                   @ 4-byte Spill
	bl	fill
	ldr	r2, [sp, #72]                   @ 4-byte Reload
	ldr	r3, [sp, #84]                   @ 4-byte Reload
	ldr	r0, [sp, #108]
	add.w	r1, r0, #4096
	movs	r0, #91
	str	r0, [sp, #68]                   @ 4-byte Spill
	bl	sys3
	asrs	r1, r0, #31
	bl	print_num
	ldr	r0, [sp, #108]
	add.w	r0, r0, #4096
	mov.w	r1, #4096
	str	r1, [sp, #80]                   @ 4-byte Spill
	movs	r2, #50
	str	r2, [sp, #60]                   @ 4-byte Spill
	bl	map
	ldr	r1, [sp, #108]
	subs	r0, r0, r1
	asrs	r1, r0, #31
	bl	print_num
	ldr	r1, [sp, #56]                   @ 4-byte Reload
	ldr	r0, [sp, #108]
	bl	sum
	ldr	r1, [sp, #84]                   @ 4-byte Reload
	bl	print_num
	ldr	r1, [sp, #80]                   @ 4-byte Reload
	ldr	r0, [sp, #108]
	add.w	r0, r0, #4096
	movs	r2, #34
	movt	r2, #16
	bl	map
	rsbs	r0, r0, #0
	asrs	r1, r0, #31
	bl	print_num
	ldr	r2, [sp, #60]                   @ 4-byte Reload
	ldr	r1, [sp, #80]                   @ 4-byte Reload
	ldr	r0, [sp, #108]
	adds	r0, #1
	bl	map
	rsbs	r0, r0, #0
	asrs	r1, r0, #31
	bl	print_num
	ldr	r2, [sp, #64]                   @ 4-byte Reload
	ldr	r1, [sp, #84]                   @ 4-byte Reload
	mov	r0, r1
	bl	map
	rsbs	r0, r0, #0
	asrs	r1, r0, #31
	bl	print_num
	ldr	r1, [sp, #80]                   @ 4-byte Reload
	ldr	r0, [sp, #84]                   @ 4-byte Reload
	movs	r2, #32
	bl	map
	rsbs	r0, r0, #0
	asrs	r1, r0, #31
	bl	print_num
	ldr	r1, [sp, #80]                   @ 4-byte Reload
	ldr	r0, [sp, #84]                   @ 4-byte Reload
	movs	r2, #2
	bl	map
	rsbs	r0, r0, #0
	asrs	r1, r0, #31
	bl	print_num
	ldr	r0, [sp, #68]                   @ 4-byte Reload
	ldr	r2, [sp, #80]                   @ 4-byte Reload
	ldr	r3, [sp, #84]                   @ 4-byte Reload
	ldr	r1, [sp, #108]
	adds	r1, #1
	bl	sys3
	rsbs	r0, r0, #0
	asrs	r1, r0, #31
	bl	print_num
	ldr	r0, [sp, #68]                   @ 4-byte Reload
	ldr	r3, [sp, #84]                   @ 4-byte Reload
	ldr	r1, [sp, #108]
	mov	r2, r3
	bl	sys3
	rsbs	r0, r0, #0
	asrs	r1, r0, #31
	bl	print_num
	ldr	r3, [sp, #72]                   @ 4-byte Reload
	ldr	r2, [sp, #80]                   @ 4-byte Reload
	ldr	r1, [sp, #108]
	movs	r0, #125
	str	r0, [sp, #76]                   @ 4-byte Spill
	bl	sys3
	asrs	r1, r0, #31
	bl	print_num
	ldr	r0, [sp, #76]                   @ 4-byte Reload
	ldr	r2, [sp, #80]                   @ 4-byte Reload
	ldr	r1, [sp, #108]
	movs	r3, #3
	bl	sys3
	asrs	r1, r0, #31
	bl	print_num
	bl	heap
	ldr	r0, [sp, #84]                   @ 4-byte Reload
	str	r0, [sp, #104]
	str	r0, [sp, #100]
	b	.LBB0_1
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #100]
	cmp	r0, #39
	bgt	.LBB0_4
	b	.LBB0_2
.LBB0_2:                                @   in Loop: Header=BB0_1 Depth=1
	movs	r0, #0
	str	r0, [sp, #52]                   @ 4-byte Spill
	movw	r1, #34464
	movt	r1, #1
	str	r1, [sp, #48]                   @ 4-byte Spill
	movs	r2, #33
	bl	map
	str	r0, [sp, #96]
	ldr	r0, [sp, #96]
	movs	r1, #100
	str	r1, [sp, #32]                   @ 4-byte Spill
	bl	sum
	str	r0, [sp, #36]                   @ 4-byte Spill
	ldr	r0, [sp, #96]
	movw	r1, #33464
	movt	r1, #1
	str	r1, [sp, #40]                   @ 4-byte Spill
	add	r0, r1
	mov.w	r1, #1000
	str	r1, [sp, #44]                   @ 4-byte Spill
	bl	sum
	ldr	r1, [sp, #32]                   @ 4-byte Reload
	mov	r2, r0
	ldr	r0, [sp, #36]                   @ 4-byte Reload
	add	r2, r0
	ldr	r0, [sp, #104]
	add	r0, r2
	str	r0, [sp, #104]
	ldr	r0, [sp, #96]
	ldr	r2, [sp, #100]
	bl	fill
	ldr	r2, [sp, #40]                   @ 4-byte Reload
	ldr	r1, [sp, #44]                   @ 4-byte Reload
	ldr	r0, [sp, #96]
	add	r0, r2
	ldr	r2, [sp, #100]
	bl	fill
	ldr	r1, [sp, #48]                   @ 4-byte Reload
	ldr	r0, [sp, #96]
	bl	sum
	ldr	r2, [sp, #48]                   @ 4-byte Reload
	ldr	r3, [sp, #52]                   @ 4-byte Reload
	mov	r1, r0
	ldr	r0, [sp, #104]
	add	r0, r1
	str	r0, [sp, #104]
	ldr	r1, [sp, #96]
	movs	r0, #91
	bl	sys3
	asrs	r1, r0, #31
	bl	print_num
	b	.LBB0_3
.LBB0_3:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, [sp, #100]
	adds	r0, #1
	str	r0, [sp, #100]
	b	.LBB0_1
.LBB0_4:
	ldr	r0, [sp, #104]
	movs	r1, #0
	str	r1, [sp, #28]                   @ 4-byte Spill
	bl	print_num
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	mov.w	r1, #8192
	str	r1, [sp, #12]                   @ 4-byte Spill
	movs	r2, #34
	bl	map
	ldr	r1, [sp, #12]                   @ 4-byte Reload
	str	r0, [sp, #92]
	ldr	r0, [sp, #92]
	movs	r2, #9
	bl	fill
	ldr	r1, [sp, #12]                   @ 4-byte Reload
	ldr	r0, [sp, #92]
	bl	sum
	ldr	r2, [sp, #12]                   @ 4-byte Reload
	mov	r1, r0
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	str	r1, [sp, #88]
	ldr	r1, [sp, #92]
	mov	r3, sp
	str	r0, [r3, #8]
	str	r0, [r3, #4]
	movs	r0, #1
	str	r0, [r3]
	movs	r0, #163
	str	r0, [sp, #16]                   @ 4-byte Spill
	mov.w	r3, #81920
	str	r3, [sp, #20]                   @ 4-byte Spill
	bl	sys6
	ldr	r1, [sp, #12]                   @ 4-byte Reload
	str	r0, [sp, #92]
	ldr	r0, [sp, #92]
	bl	sum
	ldr	r1, [sp, #28]                   @ 4-byte Reload
	ldr	r2, [sp, #88]
	subs	r0, r0, r2
	clz	r0, r0
	lsrs	r0, r0, #5
	bl	print_num
	ldr	r0, [sp, #92]
	add.w	r0, r0, #8192
	mov.w	r1, #73728
	bl	sum
	ldr	r1, [sp, #28]                   @ 4-byte Reload
	bl	print_num
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	ldr	r2, [sp, #20]                   @ 4-byte Reload
	ldr	r3, [sp, #28]                   @ 4-byte Reload
	ldr	r1, [sp, #92]
	mov	r12, sp
	str.w	r3, [r12, #8]
	str.w	r3, [r12, #4]
	str.w	r3, [r12]
	mov.w	r3, #4096
	str	r3, [sp, #24]                   @ 4-byte Spill
	bl	sys6
	ldr	r1, [sp, #92]
	subs	r0, r0, r1
	asrs	r1, r0, #31
	bl	print_num
	ldr	r1, [sp, #24]                   @ 4-byte Reload
	ldr	r0, [sp, #92]
	bl	sum
	ldr	r1, [sp, #28]                   @ 4-byte Reload
	bl	print_num
	ldr	r0, [sp, #108]
	mov.w	r1, #12288
	bl	sum
	ldr	r1, [sp, #28]                   @ 4-byte Reload
	bl	print_num
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	add	sp, #112
	pop	{r7, pc}
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	1                               @ -- Begin function map
	.type	map,%function
	.code	16                              @ @map
	.thumb_func
map:
	.fnstart
@ %bb.0:
	.save	{r7, lr}
	push	{r7, lr}
	.pad	#24
	sub	sp, #24
	str	r0, [sp, #20]
	str	r1, [sp, #16]
	str	r2, [sp, #12]
	ldr	r1, [sp, #20]
	ldr	r2, [sp, #16]
	ldr	r0, [sp, #12]
	mov	r3, sp
	mov.w	r12, #0
	str.w	r12, [r3, #8]
	mov.w	r12, #-1
	str.w	r12, [r3, #4]
	str	r0, [r3]
	movs	r0, #192
	movs	r3, #3
	bl	sys6
	add	sp, #24
	pop	{r7, pc}
.Lfunc_end1:
	.size	map, .Lfunc_end1-map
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
	b	.LBB2_1
.LBB2_1:                                @ =>This Inner Loop Header: Depth=1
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
	b	.LBB2_2
.LBB2_2:                                @   in Loop: Header=BB2_1 Depth=1
	ldr	r0, [sp, #32]
	ldr	r1, [sp, #36]
	orrs	r0, r1
	cmp	r0, #0
	bne	.LBB2_1
	b	.LBB2_3
.LBB2_3:
	ldr	r1, [sp, #4]
	add	r0, sp, #8
	add	r0, r1
	rsb.w	r1, r1, #24
	bl	print
	add	sp, #40
	pop	{r7, pc}
.Lfunc_end2:
	.size	print_num, .Lfunc_end2-print_num
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	1                               @ -- Begin function sum
	.type	sum,%function
	.code	16                              @ @sum
	.thumb_func
sum:
	.fnstart
@ %bb.0:
	.pad	#16
	sub	sp, #16
	str	r0, [sp, #12]
	str	r1, [sp, #8]
	movs	r0, #0
	str	r0, [sp, #4]
	str	r0, [sp]
	b	.LBB3_1
.LBB3_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp]
	ldr	r1, [sp, #8]
	cmp	r0, r1
	bge	.LBB3_4
	b	.LBB3_2
.LBB3_2:                                @   in Loop: Header=BB3_1 Depth=1
	ldr	r0, [sp, #4]
	rsb	r0, r0, r0, lsl #5
	ldr	r1, [sp, #12]
	ldr	r2, [sp]
	ldrb	r1, [r1, r2]
	add	r0, r1
	str	r0, [sp, #4]
	b	.LBB3_3
.LBB3_3:                                @   in Loop: Header=BB3_1 Depth=1
	ldr	r0, [sp]
	adds	r0, #1
	str	r0, [sp]
	b	.LBB3_1
.LBB3_4:
	ldr	r0, [sp, #4]
	add	sp, #16
	bx	lr
.Lfunc_end3:
	.size	sum, .Lfunc_end3-sum
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	1                               @ -- Begin function fill
	.type	fill,%function
	.code	16                              @ @fill
	.thumb_func
fill:
	.fnstart
@ %bb.0:
	.pad	#16
	sub	sp, #16
	str	r0, [sp, #12]
	str	r1, [sp, #8]
	str	r2, [sp, #4]
	movs	r0, #0
	str	r0, [sp]
	b	.LBB4_1
.LBB4_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp]
	ldr	r1, [sp, #8]
	cmp	r0, r1
	bge	.LBB4_4
	b	.LBB4_2
.LBB4_2:                                @   in Loop: Header=BB4_1 Depth=1
	ldr	r0, [sp, #4]
	ldr	r2, [sp]
	rsb	r1, r2, r2, lsl #3
	add	r0, r1
	ldr	r1, [sp, #12]
	strb	r0, [r1, r2]
	b	.LBB4_3
.LBB4_3:                                @   in Loop: Header=BB4_1 Depth=1
	ldr	r0, [sp]
	adds	r0, #1
	str	r0, [sp]
	b	.LBB4_1
.LBB4_4:
	add	sp, #16
	bx	lr
.Lfunc_end4:
	.size	fill, .Lfunc_end4-fill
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
	.p2align	1                               @ -- Begin function heap
	.type	heap,%function
	.code	16                              @ @heap
	.thumb_func
heap:
	.fnstart
@ %bb.0:
	.save	{r7, lr}
	push	{r7, lr}
	.pad	#72
	sub	sp, #72
	movs	r0, #0
	str	r0, [sp, #16]                   @ 4-byte Spill
	bl	brk
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	str	r0, [sp, #68]
	ldr	r0, [sp, #68]
	bfc	r0, #12, #20
	bl	print_num
	ldr	r0, [sp, #68]
	movw	r1, #10000
	str	r1, [sp, #8]                    @ 4-byte Spill
	add	r0, r1
	bl	brk
	ldr	r1, [sp, #68]
	subs	r0, r0, r1
	asrs	r1, r0, #31
	bl	print_num
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	ldr	r0, [sp, #68]
	bl	sum
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	bl	print_num
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	ldr	r0, [sp, #68]
	movs	r2, #3
	bl	fill
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	ldr	r0, [sp, #68]
	bl	sum
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	bl	print_num
	ldr	r0, [sp, #68]
	movw	r1, #5000
	str	r1, [sp, #12]                   @ 4-byte Spill
	add	r0, r1
	bl	brk
	ldr	r1, [sp, #68]
	subs	r0, r0, r1
	asrs	r1, r0, #31
	bl	print_num
	ldr	r0, [sp, #68]
	movw	r1, #20000
	add	r0, r1
	bl	brk
	ldr	r1, [sp, #68]
	subs	r0, r0, r1
	asrs	r1, r0, #31
	bl	print_num
	ldr	r1, [sp, #12]                   @ 4-byte Reload
	ldr	r0, [sp, #68]
	bl	sum
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	bl	print_num
	ldr	r0, [sp, #68]
	add.w	r0, r0, #8192
	movw	r1, #11808
	bl	sum
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	bl	print_num
	mov.w	r0, #4096
	bl	brk
	ldr	r1, [sp, #68]
	subs	r0, r0, r1
	asrs	r1, r0, #31
	bl	print_num
	ldr	r0, [sp, #68]
	bl	brk
	ldr	r1, [sp, #68]
	subs	r0, r0, r1
	asrs	r1, r0, #31
	bl	print_num
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	str	r0, [sp, #64]
	vmov.i32	q8, #0x0
	add	r1, sp, #32
	vst1.64	{d16, d17}, [r1]!
	vst1.64	{d16, d17}, [r1]
	str	r0, [sp, #28]
	b	.LBB6_1
.LBB6_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #28]
	cmp.w	r0, #400
	bge	.LBB6_6
	b	.LBB6_2
.LBB6_2:                                @   in Loop: Header=BB6_1 Depth=1
	ldr	r0, [sp, #28]
	add.w	r0, r0, r0, lsl #2
	asrs	r1, r0, #31
	add.w	r1, r0, r1, lsr #29
	bic	r1, r1, #7
	subs	r0, r0, r1
	str	r0, [sp, #24]
	ldr	r0, [sp, #28]
	movs	r1, #37
	mul	r2, r0, r1
	movw	r0, #19923
	movt	r0, #4194
	smmul	r1, r2, r0
	asrs	r0, r1, #5
	add.w	r0, r0, r1, lsr #31
	mov.w	r1, #500
	mls	r0, r0, r1, r2
	adds	r0, #40
	str	r0, [sp, #20]
	ldr	r1, [sp, #24]
	add	r0, sp, #32
	ldr.w	r0, [r0, r1, lsl #2]
	cbz	r0, .LBB6_4
	b	.LBB6_3
.LBB6_3:                                @   in Loop: Header=BB6_1 Depth=1
	ldr	r1, [sp, #24]
	add	r0, sp, #32
	ldr.w	r0, [r0, r1, lsl #2]
	bl	give
	b	.LBB6_4
.LBB6_4:                                @   in Loop: Header=BB6_1 Depth=1
	ldr	r0, [sp, #20]
	bl	take
	mov	r1, r0
	ldr	r2, [sp, #24]
	add	r0, sp, #32
	str	r0, [sp, #4]                    @ 4-byte Spill
	str.w	r1, [r0, r2, lsl #2]
	ldr	r1, [sp, #24]
	ldr.w	r0, [r0, r1, lsl #2]
	ldr	r1, [sp, #20]
	ldr	r2, [sp, #28]
	bl	fill
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	ldr	r1, [sp, #24]
	ldr.w	r0, [r0, r1, lsl #2]
	ldr	r1, [sp, #20]
	bl	sum
	mov	r1, r0
	ldr	r0, [sp, #64]
	add	r0, r1
	str	r0, [sp, #64]
	b	.LBB6_5
.LBB6_5:                                @   in Loop: Header=BB6_1 Depth=1
	ldr	r0, [sp, #28]
	adds	r0, #1
	str	r0, [sp, #28]
	b	.LBB6_1
.LBB6_6:
	ldr	r0, [sp, #64]
	movs	r1, #0
	bl	print_num
	add	sp, #72
	pop	{r7, pc}
.Lfunc_end6:
	.size	heap, .Lfunc_end6-heap
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	1                               @ -- Begin function sys6
	.type	sys6,%function
	.code	16                              @ @sys6
	.thumb_func
sys6:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r7, lr}
	push	{r4, r5, r7, lr}
	.pad	#44
	sub	sp, #44
	ldr.w	r12, [sp, #68]
	ldr.w	r12, [sp, #64]
	ldr.w	r12, [sp, #60]
	str	r0, [sp, #40]
	str	r1, [sp, #36]
	str	r2, [sp, #32]
	str	r3, [sp, #28]
	ldr	r0, [sp, #40]
	str	r0, [sp, #24]
	ldr	r0, [sp, #36]
	str	r0, [sp, #20]
	ldr	r0, [sp, #32]
	str	r0, [sp, #16]
	ldr	r0, [sp, #28]
	str	r0, [sp, #12]
	ldr	r0, [sp, #60]
	str	r0, [sp, #8]
	ldr	r0, [sp, #64]
	str	r0, [sp, #4]
	ldr	r0, [sp, #68]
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
	add	sp, #44
	pop	{r4, r5, r7, pc}
.Lfunc_end7:
	.size	sys6, .Lfunc_end7-sys6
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
.Lfunc_end8:
	.size	print, .Lfunc_end8-print
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	1                               @ -- Begin function brk
	.type	brk,%function
	.code	16                              @ @brk
	.thumb_func
brk:
	.fnstart
@ %bb.0:
	.save	{r7, lr}
	push	{r7, lr}
	.pad	#8
	sub	sp, #8
	str	r0, [sp, #4]
	ldr	r1, [sp, #4]
	movs	r0, #45
	movs	r3, #0
	mov	r2, r3
	bl	sys3
	add	sp, #8
	pop	{r7, pc}
.Lfunc_end9:
	.size	brk, .Lfunc_end9-brk
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function give
	.type	give,%function
	.code	16                              @ @give
	.thumb_func
give:
	.fnstart
@ %bb.0:
	.pad	#8
	sub	sp, #8
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	subs	r0, #8
	str	r0, [sp]
	ldr	r1, .LCPI10_0
.LPC10_0:
	add	r1, pc
	ldr	r0, [r1]
	ldr	r2, [sp]
	str	r0, [r2]
	ldr	r0, [sp]
	str	r0, [r1]
	add	sp, #8
	bx	lr
	.p2align	2
@ %bb.1:
.LCPI10_0:
	.long	unused-(.LPC10_0+4)
.Lfunc_end10:
	.size	give, .Lfunc_end10-give
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function take
	.type	take,%function
	.code	16                              @ @take
	.thumb_func
take:
	.fnstart
@ %bb.0:
	.save	{r7, lr}
	push	{r7, lr}
	.pad	#24
	sub	sp, #24
	str	r0, [sp, #16]
	ldr	r0, [sp, #16]
	adds	r0, #15
	bic	r0, r0, #15
	str	r0, [sp, #16]
	ldr	r0, .LCPI11_0
.LPC11_0:
	add	r0, pc
	str	r0, [sp, #12]
	b	.LBB11_1
.LBB11_1:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #12]
	ldr	r0, [r0]
	cbz	r0, .LBB11_6
	b	.LBB11_2
.LBB11_2:                               @   in Loop: Header=BB11_1 Depth=1
	ldr	r0, [sp, #12]
	ldr	r0, [r0]
	ldr	r0, [r0, #4]
	ldr	r1, [sp, #16]
	cmp	r0, r1
	blt	.LBB11_4
	b	.LBB11_3
.LBB11_3:
	ldr	r0, [sp, #12]
	ldr	r0, [r0]
	str	r0, [sp, #8]
	ldr	r0, [sp, #8]
	ldr	r0, [r0]
	ldr	r1, [sp, #12]
	str	r0, [r1]
	ldr	r0, [sp, #8]
	adds	r0, #8
	str	r0, [sp, #20]
	b	.LBB11_9
.LBB11_4:                               @   in Loop: Header=BB11_1 Depth=1
	b	.LBB11_5
.LBB11_5:                               @   in Loop: Header=BB11_1 Depth=1
	ldr	r0, [sp, #12]
	ldr	r0, [r0]
	str	r0, [sp, #12]
	b	.LBB11_1
.LBB11_6:
	movs	r0, #0
	bl	brk
	str	r0, [sp, #4]
	ldr	r0, [sp, #4]
	ldr	r1, [sp, #16]
	add	r0, r1
	adds	r0, #8
	bl	brk
	ldr	r1, [sp, #4]
	ldr	r2, [sp, #16]
	add	r1, r2
	adds	r1, #8
	cmp	r0, r1
	beq	.LBB11_8
	b	.LBB11_7
.LBB11_7:
	movs	r0, #0
	str	r0, [sp, #20]
	b	.LBB11_9
.LBB11_8:
	ldr	r0, [sp, #16]
	ldr	r1, [sp, #4]
	str	r0, [r1, #4]
	ldr	r0, [sp, #4]
	adds	r0, #8
	str	r0, [sp, #20]
	b	.LBB11_9
.LBB11_9:
	ldr	r0, [sp, #20]
	add	sp, #24
	pop	{r7, pc}
	.p2align	2
@ %bb.10:
.LCPI11_0:
	.long	unused-(.LPC11_0+4)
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

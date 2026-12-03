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
	.file	"constants.cpp"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	.pad	#16
	sub	sp, sp, #16
	ldr	r1, .LCPI0_0
	mov	r0, #11
.LPC0_0:
	add	r1, pc, r1
	bl	signal
	ldr	r0, .LCPI0_1
	add	r4, sp, #12
.LPC0_1:
	add	r0, pc, r0
	str	r0, [sp, #12]
	ldr	r0, .LCPI0_2
.LPC0_2:
	add	r0, pc, r0
	str	r0, [sp, #8]
	ldr	r0, .LCPI0_3
.LPC0_3:
	add	r0, pc, r0
	str	r0, [sp, #4]
	mov	r0, r4
	bl	_ZL7attemptIZ4mainE3$_0EvPKcT_
	add	r0, sp, #4
	bl	_ZL7attemptIZ4mainE3$_1EvPKcT_
	add	r5, sp, #8
	mov	r0, r4
	mov	r1, r5
	bl	_ZL7attemptIZ4mainE3$_2EvPKcT_
	mov	r0, r5
	mov	r1, r4
	bl	_ZL7attemptIZ4mainE3$_3EvPKcT_
	ldr	r0, [sp, #12]
	ldr	r1, [r0, #8]
	ldr	r2, [sp, #4]
	ldr	r0, [sp, #8]
	ldr	r3, [r0, #8]
	ldr	r0, .LCPI0_4
.LPC0_4:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [sp, #12]
	mov	r1, #4096
	mov	r2, #3
	bl	mprotect
	ldr	r5, .LCPI0_5
	mov	r1, r0
.LPC0_5:
	add	r5, pc, r5
	mov	r0, r5
	bl	printf
	ldr	r0, .LCPI0_6
.LPC0_6:
	add	r0, pc, r0
	str	r0, [sp]
	mov	r0, r4
	bl	_ZL7attemptIZ4mainE3$_4EvPKcT_
	mov	r0, sp
	bl	_ZL7attemptIZ4mainE3$_5EvPKcT_
	ldr	r0, [sp, #12]
	ldr	r1, [r0, #8]
	ldr	r0, [sp]
	ldr	r2, [r0, #4]
	ldr	r0, .LCPI0_7
.LPC0_7:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [sp, #12]
	mov	r1, #4096
	mov	r2, #1
	bl	mprotect
	mov	r1, r0
	mov	r0, r5
	bl	printf
	mov	r0, r4
	bl	_ZL7attemptIZ4mainE3$_6EvPKcT_
	mov	r0, #0
	add	sp, sp, #16
	pop	{r4, r5, r11, pc}
	.p2align	2
@ %bb.1:
.LCPI0_0:
	.long	_ZL6caughti-(.LPC0_0+8)
.LCPI0_1:
	.long	_ZL5table-(.LPC0_1+8)
.LCPI0_2:
	.long	_ZL4kept-(.LPC0_2+8)
.LCPI0_3:
	.long	.L.str-(.LPC0_3+8)
.LCPI0_4:
	.long	.L.str.5-(.LPC0_4+8)
.LCPI0_5:
	.long	.L.str.6-(.LPC0_5+8)
.LCPI0_6:
	.long	_ZL5other-(.LPC0_6+8)
.LCPI0_7:
	.long	.L.str.8-(.LPC0_7+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL6caughti
	.type	_ZL6caughti,%function
	.code	32                              @ @_ZL6caughti
_ZL6caughti:
	.fnstart
@ %bb.0:
	ldr	r0, .LCPI1_0
	mov	r1, #1
.LPC1_0:
	add	r0, pc, r0
	bl	siglongjmp
	.p2align	2
@ %bb.1:
.LCPI1_0:
	.long	_ZL4back-(.LPC1_0+8)
.Lfunc_end1:
	.size	_ZL6caughti, .Lfunc_end1-_ZL6caughti
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL7attemptIZ4mainE3$_0EvPKcT_
	.type	_ZL7attemptIZ4mainE3$_0EvPKcT_,%function
	.code	32                              @ @"_ZL7attemptIZ4mainE3$_0EvPKcT_"
_ZL7attemptIZ4mainE3$_0EvPKcT_:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, .LCPI2_0
	mov	r1, #1
.LPC2_0:
	add	r0, pc, r0
	bl	__sigsetjmp
	cmp	r0, #0
	beq	.LBB2_2
@ %bb.1:
	ldr	r0, .LCPI2_1
.LPC2_1:
	add	r0, pc, r0
	b	.LBB2_3
.LBB2_2:
	ldr	r0, [r4]
	mov	r1, #9
	str	r1, [r0, #8]
	ldr	r0, .LCPI2_2
.LPC2_2:
	add	r0, pc, r0
.LBB2_3:
	ldr	r1, .LCPI2_3
.LPC2_3:
	add	r1, pc, r1
	bl	printf
	pop	{r4, pc}
	.p2align	2
@ %bb.4:
.LCPI2_0:
	.long	_ZL4back-(.LPC2_0+8)
.LCPI2_1:
	.long	.L.str.12-(.LPC2_1+8)
.LCPI2_2:
	.long	.L.str.11-(.LPC2_2+8)
.LCPI2_3:
	.long	.L.str.1-(.LPC2_3+8)
.Lfunc_end2:
	.size	_ZL7attemptIZ4mainE3$_0EvPKcT_, .Lfunc_end2-_ZL7attemptIZ4mainE3$_0EvPKcT_
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL7attemptIZ4mainE3$_1EvPKcT_
	.type	_ZL7attemptIZ4mainE3$_1EvPKcT_,%function
	.code	32                              @ @"_ZL7attemptIZ4mainE3$_1EvPKcT_"
_ZL7attemptIZ4mainE3$_1EvPKcT_:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, .LCPI3_0
	mov	r1, #1
.LPC3_0:
	add	r0, pc, r0
	bl	__sigsetjmp
	cmp	r0, #0
	beq	.LBB3_2
@ %bb.1:
	ldr	r0, .LCPI3_1
.LPC3_1:
	add	r0, pc, r0
	b	.LBB3_3
.LBB3_2:
	ldr	r0, [r4]
	mov	r1, #87
	strb	r1, [r0]
	ldr	r0, .LCPI3_2
.LPC3_2:
	add	r0, pc, r0
.LBB3_3:
	ldr	r1, .LCPI3_3
.LPC3_3:
	add	r1, pc, r1
	bl	printf
	pop	{r4, pc}
	.p2align	2
@ %bb.4:
.LCPI3_0:
	.long	_ZL4back-(.LPC3_0+8)
.LCPI3_1:
	.long	.L.str.12-(.LPC3_1+8)
.LCPI3_2:
	.long	.L.str.11-(.LPC3_2+8)
.LCPI3_3:
	.long	.L.str.2-(.LPC3_3+8)
.Lfunc_end3:
	.size	_ZL7attemptIZ4mainE3$_1EvPKcT_, .Lfunc_end3-_ZL7attemptIZ4mainE3$_1EvPKcT_
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL7attemptIZ4mainE3$_2EvPKcT_
	.type	_ZL7attemptIZ4mainE3$_2EvPKcT_,%function
	.code	32                              @ @"_ZL7attemptIZ4mainE3$_2EvPKcT_"
_ZL7attemptIZ4mainE3$_2EvPKcT_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	mov	r4, r0
	ldr	r0, .LCPI4_0
	mov	r5, r1
	mov	r1, #1
.LPC4_0:
	add	r0, pc, r0
	bl	__sigsetjmp
	cmp	r0, #0
	beq	.LBB4_2
@ %bb.1:
	ldr	r0, .LCPI4_1
.LPC4_1:
	add	r0, pc, r0
	b	.LBB4_3
.LBB4_2:
	ldr	r0, [r4]
	ldr	r1, [r5]
	ldm	r1, {r2, r3, r5}
	ldr	r1, [r1, #12]
	stm	r0, {r2, r3, r5}
	str	r1, [r0, #12]
	ldr	r0, .LCPI4_2
.LPC4_2:
	add	r0, pc, r0
.LBB4_3:
	ldr	r1, .LCPI4_3
.LPC4_3:
	add	r1, pc, r1
	bl	printf
	pop	{r4, r5, r11, pc}
	.p2align	2
@ %bb.4:
.LCPI4_0:
	.long	_ZL4back-(.LPC4_0+8)
.LCPI4_1:
	.long	.L.str.12-(.LPC4_1+8)
.LCPI4_2:
	.long	.L.str.11-(.LPC4_2+8)
.LCPI4_3:
	.long	.L.str.3-(.LPC4_3+8)
.Lfunc_end4:
	.size	_ZL7attemptIZ4mainE3$_2EvPKcT_, .Lfunc_end4-_ZL7attemptIZ4mainE3$_2EvPKcT_
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL7attemptIZ4mainE3$_3EvPKcT_
	.type	_ZL7attemptIZ4mainE3$_3EvPKcT_,%function
	.code	32                              @ @"_ZL7attemptIZ4mainE3$_3EvPKcT_"
_ZL7attemptIZ4mainE3$_3EvPKcT_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	mov	r4, r0
	ldr	r0, .LCPI5_0
	mov	r5, r1
	mov	r1, #1
.LPC5_0:
	add	r0, pc, r0
	bl	__sigsetjmp
	cmp	r0, #0
	beq	.LBB5_2
@ %bb.1:
	ldr	r0, .LCPI5_1
.LPC5_1:
	add	r0, pc, r0
	b	.LBB5_3
.LBB5_2:
	ldr	r0, [r5]
	ldr	r0, [r0, #8]
	ldr	r1, [r4]
	ldr	r2, [r1, #8]
	add	r0, r2, r0
	str	r0, [r1, #8]
	ldr	r0, .LCPI5_2
.LPC5_2:
	add	r0, pc, r0
.LBB5_3:
	ldr	r1, .LCPI5_3
.LPC5_3:
	add	r1, pc, r1
	bl	printf
	pop	{r4, r5, r11, pc}
	.p2align	2
@ %bb.4:
.LCPI5_0:
	.long	_ZL4back-(.LPC5_0+8)
.LCPI5_1:
	.long	.L.str.12-(.LPC5_1+8)
.LCPI5_2:
	.long	.L.str.11-(.LPC5_2+8)
.LCPI5_3:
	.long	.L.str.4-(.LPC5_3+8)
.Lfunc_end5:
	.size	_ZL7attemptIZ4mainE3$_3EvPKcT_, .Lfunc_end5-_ZL7attemptIZ4mainE3$_3EvPKcT_
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL7attemptIZ4mainE3$_4EvPKcT_
	.type	_ZL7attemptIZ4mainE3$_4EvPKcT_,%function
	.code	32                              @ @"_ZL7attemptIZ4mainE3$_4EvPKcT_"
_ZL7attemptIZ4mainE3$_4EvPKcT_:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, .LCPI6_0
	mov	r1, #1
.LPC6_0:
	add	r0, pc, r0
	bl	__sigsetjmp
	cmp	r0, #0
	beq	.LBB6_2
@ %bb.1:
	ldr	r0, .LCPI6_1
.LPC6_1:
	add	r0, pc, r0
	b	.LBB6_3
.LBB6_2:
	ldr	r0, [r4]
	mov	r1, #9
	str	r1, [r0, #8]
	ldr	r0, .LCPI6_2
.LPC6_2:
	add	r0, pc, r0
.LBB6_3:
	ldr	r1, .LCPI6_3
.LPC6_3:
	add	r1, pc, r1
	bl	printf
	pop	{r4, pc}
	.p2align	2
@ %bb.4:
.LCPI6_0:
	.long	_ZL4back-(.LPC6_0+8)
.LCPI6_1:
	.long	.L.str.12-(.LPC6_1+8)
.LCPI6_2:
	.long	.L.str.11-(.LPC6_2+8)
.LCPI6_3:
	.long	.L.str.1-(.LPC6_3+8)
.Lfunc_end6:
	.size	_ZL7attemptIZ4mainE3$_4EvPKcT_, .Lfunc_end6-_ZL7attemptIZ4mainE3$_4EvPKcT_
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL7attemptIZ4mainE3$_5EvPKcT_
	.type	_ZL7attemptIZ4mainE3$_5EvPKcT_,%function
	.code	32                              @ @"_ZL7attemptIZ4mainE3$_5EvPKcT_"
_ZL7attemptIZ4mainE3$_5EvPKcT_:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, .LCPI7_0
	mov	r1, #1
.LPC7_0:
	add	r0, pc, r0
	bl	__sigsetjmp
	cmp	r0, #0
	beq	.LBB7_2
@ %bb.1:
	ldr	r0, .LCPI7_1
.LPC7_1:
	add	r0, pc, r0
	b	.LBB7_3
.LBB7_2:
	ldr	r0, [r4]
	mov	r1, #9
	str	r1, [r0, #4]
	ldr	r0, .LCPI7_2
.LPC7_2:
	add	r0, pc, r0
.LBB7_3:
	ldr	r1, .LCPI7_3
.LPC7_3:
	add	r1, pc, r1
	bl	printf
	pop	{r4, pc}
	.p2align	2
@ %bb.4:
.LCPI7_0:
	.long	_ZL4back-(.LPC7_0+8)
.LCPI7_1:
	.long	.L.str.12-(.LPC7_1+8)
.LCPI7_2:
	.long	.L.str.11-(.LPC7_2+8)
.LCPI7_3:
	.long	.L.str.7-(.LPC7_3+8)
.Lfunc_end7:
	.size	_ZL7attemptIZ4mainE3$_5EvPKcT_, .Lfunc_end7-_ZL7attemptIZ4mainE3$_5EvPKcT_
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL7attemptIZ4mainE3$_6EvPKcT_
	.type	_ZL7attemptIZ4mainE3$_6EvPKcT_,%function
	.code	32                              @ @"_ZL7attemptIZ4mainE3$_6EvPKcT_"
_ZL7attemptIZ4mainE3$_6EvPKcT_:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, .LCPI8_0
	mov	r1, #1
.LPC8_0:
	add	r0, pc, r0
	bl	__sigsetjmp
	cmp	r0, #0
	beq	.LBB8_2
@ %bb.1:
	ldr	r0, .LCPI8_1
.LPC8_1:
	add	r0, pc, r0
	b	.LBB8_3
.LBB8_2:
	ldr	r0, [r4]
	mov	r1, #10
	str	r1, [r0, #8]
	ldr	r0, .LCPI8_2
.LPC8_2:
	add	r0, pc, r0
.LBB8_3:
	ldr	r1, .LCPI8_3
.LPC8_3:
	add	r1, pc, r1
	bl	printf
	pop	{r4, pc}
	.p2align	2
@ %bb.4:
.LCPI8_0:
	.long	_ZL4back-(.LPC8_0+8)
.LCPI8_1:
	.long	.L.str.12-(.LPC8_1+8)
.LCPI8_2:
	.long	.L.str.11-(.LPC8_2+8)
.LCPI8_3:
	.long	.L.str.1-(.LPC8_3+8)
.Lfunc_end8:
	.size	_ZL7attemptIZ4mainE3$_6EvPKcT_, .Lfunc_end8-_ZL7attemptIZ4mainE3$_6EvPKcT_
	.cantunwind
	.fnend
                                        @ -- End function
	.type	_ZL4kept,%object                @ @_ZL4kept
	.data
	.p2align	2, 0x0
_ZL4kept:
	.long	5                               @ 0x5
	.long	6                               @ 0x6
	.long	7                               @ 0x7
	.long	8                               @ 0x8
	.size	_ZL4kept, 16

	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"words"
	.size	.L.str, 6

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"table"
	.size	.L.str.1, 6

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"text"
	.size	.L.str.2, 5

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"memcpy"
	.size	.L.str.3, 7

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"data"
	.size	.L.str.4, 5

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"%d %s %d\n"
	.size	.L.str.5, 10

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"%d\n"
	.size	.L.str.6, 4

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"other"
	.size	.L.str.7, 6

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"%d %d\n"
	.size	.L.str.8, 7

	.type	_ZL4back,%object                @ @_ZL4back
	.local	_ZL4back
	.comm	_ZL4back,392,8
	.type	_ZL5table,%object               @ @_ZL5table
	.section	.rodata,"a",%progbits
	.p2align	12, 0x0
_ZL5table:
	.long	1                               @ 0x1
	.long	2                               @ 0x2
	.long	3                               @ 0x3
	.long	4                               @ 0x4
	.zero	4080
	.size	_ZL5table, 4096

	.type	_ZL5other,%object               @ @_ZL5other
	.p2align	12, 0x0
_ZL5other:
	.long	10                              @ 0xa
	.long	20                              @ 0x14
	.zero	4088
	.size	_ZL5other, 4096

	.type	.L.str.11,%object               @ @.str.11
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.11:
	.asciz	"%s: written\n"
	.size	.L.str.11, 13

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"%s: fault\n"
	.size	.L.str.12, 11

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym _ZL6caughti
	.addrsig_sym _ZL4kept
	.addrsig_sym _ZL4back
	.addrsig_sym _ZL5table
	.addrsig_sym _ZL5other
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

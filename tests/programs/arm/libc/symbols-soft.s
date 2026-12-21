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
	.file	"symbols.c"
	.p2align	2                               @ -- Begin function add
	.type	add,%function
	.code	32                              @ @add
add:
	.fnstart
@ %bb.0:
	add	r0, r0, #1
	bx	lr
.Lfunc_end0:
	.size	add, .Lfunc_end0-add
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function twice
	.type	twice,%function
	.code	32                              @ @twice
twice:
	.fnstart
@ %bb.0:
	lsl	r0, r0, #1
	bx	lr
.Lfunc_end1:
	.size	twice, .Lfunc_end1-twice
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function square
	.type	square,%function
	.code	32                              @ @square
square:
	.fnstart
@ %bb.0:
	mul	r0, r0, r0
	bx	lr
.Lfunc_end2:
	.size	square, .Lfunc_end2-square
	.cantunwind
	.fnend
                                        @ -- End function
	.weak	given                           @ -- Begin function given
	.p2align	2
	.type	given,%function
	.code	32                              @ @given
given:
	.fnstart
@ %bb.0:
	mov	r0, #7
	bx	lr
.Lfunc_end3:
	.size	given, .Lfunc_end3-given
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function choose
	.type	choose,%function
	.code	32                              @ @choose
choose:
	.fnstart
@ %bb.0:
	ldr	r0, .LCPI4_0
.LPC4_0:
	add	r0, pc, r0
	bx	lr
	.p2align	2
@ %bb.1:
.LCPI4_0:
	.long	second-(.LPC4_0+8)
.Lfunc_end4:
	.size	choose, .Lfunc_end4-choose
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function early
	.type	early,%function
	.code	32                              @ @early
early:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	.pad	#8
	sub	sp, sp, #8
	ldr	r0, .LCPI5_0
	mov	r2, #0
	mov	r3, #1073741824
.LPC5_0:
	add	r0, pc, r0
	str	r0, [sp]
	mov	r0, #1
	bl	chosen
	mov	r2, r0
	ldr	r0, .LCPI5_1
	mov	r3, r1
.LPC5_1:
	add	r0, pc, r0
	add	sp, sp, #8
	pop	{r11, lr}
	b	printf
	.p2align	2
@ %bb.1:
.LCPI5_0:
	.long	.L.str.4-(.LPC5_0+8)
.LCPI5_1:
	.long	.L.str.3-(.LPC5_1+8)
.Lfunc_end5:
	.size	early, .Lfunc_end5-early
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
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	ldr	r5, .LCPI6_0
	mov	r4, #0
.LPC6_0:
	ldr	r5, [pc, r5]
	ldr	r6, .LCPI6_1
.LPC6_1:
	ldr	r6, [pc, r6]
	cmp	r6, r5
	bhs	.LBB6_3
@ %bb.1:
	ldr	r7, .LCPI6_2
.LPC6_2:
	add	r7, pc, r7
.LBB6_2:                                @ =>This Inner Loop Header: Depth=1
	ldr	r1, [r6, #4]
	mov	r0, #3
	blx	r1
	ldr	r1, .LCPI6_3
	add	r6, r6, #32
	add	r4, r4, #1
	cmp	r6, r5
.LPC6_3:
	ldr	r1, [pc, r1]
	add	r2, r0, r1
	str	r2, [r7]
	blo	.LBB6_2
	b	.LBB6_4
.LBB6_3:
	ldr	r2, .LCPI6_4
.LPC6_4:
	ldr	r2, [pc, r2]
.LBB6_4:
	ldr	r0, .LCPI6_5
.LPC6_5:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI6_6
.LPC6_6:
	ldr	r1, [pc, r1]
	sub	r0, r1, r0
	mov	r1, r4
	asr	r3, r0, #5
	ldr	r0, .LCPI6_7
.LPC6_7:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI6_8
.LPC6_8:
	ldr	r4, [pc, r4]
	bl	given
	str	r0, [sp]
	ldr	r5, .LCPI6_9
.LPC6_9:
	ldr	r5, [pc, r5]
	clz	r0, r5
	lsr	r1, r0, #5
	ldr	r0, .LCPI6_10
.LPC6_10:
	ldr	r0, [pc, r0]
	clz	r0, r0
	lsr	r2, r0, #5
	clz	r0, r4
	lsr	r3, r0, #5
	ldr	r0, .LCPI6_11
.LPC6_11:
	add	r0, pc, r0
	bl	printf
	cmp	r5, #0
	beq	.LBB6_6
@ %bb.5:
	mov	r0, #1
	bl	missing
	mov	r1, r0
	ldr	r0, .LCPI6_12
.LPC6_12:
	add	r0, pc, r0
	bl	printf
.LBB6_6:
	ldr	r0, .LCPI6_13
	movw	r3, #0
	movt	r3, #16388
	mov	r2, #0
.LPC6_13:
	add	r0, pc, r0
	str	r0, [sp]
	mov	r0, #3
	bl	chosen
	mov	r5, r1
	ldr	r1, .LCPI6_14
	mov	r4, r0
	movw	r3, #0
	movt	r3, #16352
	mov	r2, #0
.LPC6_14:
	ldr	r1, [pc, r1]
	ldr	r0, .LCPI6_15
.LPC6_15:
	add	r0, pc, r0
	str	r0, [sp]
	mov	r0, #4
	blx	r1
	strd	r0, r1, [sp]
	mov	r2, r4
	ldr	r0, .LCPI6_16
	mov	r3, r5
.LPC6_16:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r11, pc}
	.p2align	2
@ %bb.7:
.LCPI6_0:
.Ltmp0:
	.long	__stop_commands(GOT_PREL)-((.LPC6_0+8)-.Ltmp0)
.LCPI6_1:
.Ltmp1:
	.long	__start_commands(GOT_PREL)-((.LPC6_1+8)-.Ltmp1)
.LCPI6_2:
	.long	between-(.LPC6_2+8)
.LCPI6_3:
	.long	between-(.LPC6_3+8)
.LCPI6_4:
	.long	between-(.LPC6_4+8)
.LCPI6_5:
.Ltmp2:
	.long	__start_nothing(GOT_PREL)-((.LPC6_5+8)-.Ltmp2)
.LCPI6_6:
.Ltmp3:
	.long	__stop_nothing(GOT_PREL)-((.LPC6_6+8)-.Ltmp3)
.LCPI6_7:
	.long	.L.str.5-(.LPC6_7+8)
.LCPI6_8:
	.long	kept-(.LPC6_8+8)
.LCPI6_9:
.Ltmp4:
	.long	missing(GOT_PREL)-((.LPC6_9+8)-.Ltmp4)
.LCPI6_10:
.Ltmp5:
	.long	absent(GOT_PREL)-((.LPC6_10+8)-.Ltmp5)
.LCPI6_11:
	.long	.L.str.6-(.LPC6_11+8)
.LCPI6_12:
	.long	.L.str.7-(.LPC6_12+8)
.LCPI6_13:
	.long	.L.str.9-(.LPC6_13+8)
.LCPI6_14:
	.long	pointer-(.LPC6_14+8)
.LCPI6_15:
	.long	.L.str.10-(.LPC6_15+8)
.LCPI6_16:
	.long	.L.str.8-(.LPC6_16+8)
.Lfunc_end6:
	.size	main, .Lfunc_end6-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function second
	.type	second,%function
	.code	32                              @ @second
second:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	mov	r8, r3
	mov	r9, r2
	bl	__aeabi_i2d
	mov	r6, r0
	ldr	r0, [sp, #32]
	mov	r7, r1
	bl	strlen
	bl	__aeabi_ui2d
	mov	r4, r0
	mov	r5, r1
	mov	r0, r6
	mov	r1, r7
	mov	r2, r9
	mov	r3, r8
	bl	__aeabi_dmul
	mov	r2, r4
	mov	r3, r5
	bl	__aeabi_dadd
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.Lfunc_end7:
	.size	second, .Lfunc_end7-second
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"add"
	.size	.L.str, 4

	.type	add_entry,%object               @ @add_entry
	.section	commands,"aw",%progbits
	.p2align	5, 0x0
add_entry:
	.long	.L.str
	.long	add
	.zero	24
	.size	add_entry, 32

	.type	between,%object                 @ @between
	.data
	.globl	between
	.p2align	2, 0x0
between:
	.long	5                               @ 0x5
	.size	between, 4

	.type	.L.str.1,%object                @ @.str.1
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.1:
	.asciz	"twice"
	.size	.L.str.1, 6

	.type	twice_entry,%object             @ @twice_entry
	.section	commands,"aw",%progbits
	.p2align	5, 0x0
twice_entry:
	.long	.L.str.1
	.long	twice
	.zero	24
	.size	twice_entry, 32

	.type	.L.str.2,%object                @ @.str.2
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.2:
	.asciz	"square"
	.size	.L.str.2, 7

	.type	square_entry,%object            @ @square_entry
	.section	commands,"aw",%progbits
	.p2align	5, 0x0
square_entry:
	.long	.L.str.2
	.long	square
	.zero	24
	.size	square_entry, 32

	.type	kept,%object                    @ @kept
	.data
	.globl	kept
	.p2align	2, 0x0
kept:
	.long	missing
	.size	kept, 4

	.type	pointer,%object                 @ @pointer
	.globl	pointer
	.p2align	2, 0x0
pointer:
	.long	chosen
	.size	pointer, 4

	.type	.L.str.3,%object                @ @.str.3
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.3:
	.asciz	"early %g\n"
	.size	.L.str.3, 10

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"a"
	.size	.L.str.4, 2

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"%d %d %d\n"
	.size	.L.str.5, 10

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"%d %d %d %d\n"
	.size	.L.str.6, 13

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"%d\n"
	.size	.L.str.7, 4

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"%g %g\n"
	.size	.L.str.8, 7

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"ab"
	.size	.L.str.9, 3

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"abc"
	.size	.L.str.10, 4

	.section	.init_array,"aw",%init_array
	.p2align	2, 0x0
	.long	early(target1)
	.globl	chosen
	.type	chosen,%gnu_indirect_function
.set chosen, choose
	.weak	missing
	.weak	__stop_nothing
	.weak	__start_nothing
	.weak	absent
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym add
	.addrsig_sym twice
	.addrsig_sym square
	.addrsig_sym missing
	.addrsig_sym choose
	.addrsig_sym early
	.addrsig_sym second
	.addrsig_sym add_entry
	.addrsig_sym twice_entry
	.addrsig_sym square_entry
	.addrsig_sym kept
	.addrsig_sym pointer
	.addrsig_sym __start_commands
	.addrsig_sym __stop_commands
	.addrsig_sym __stop_nothing
	.addrsig_sym __start_nothing
	.addrsig_sym absent
	.addrsig_sym chosen
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

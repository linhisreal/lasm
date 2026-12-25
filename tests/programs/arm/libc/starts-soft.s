# exit: 3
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
	.file	"starts.c"
	.p2align	2                               @ -- Begin function plain
	.type	plain,%function
	.code	32                              @ @plain
plain:
	.fnstart
@ %bb.0:
	mov	r3, r0
	ldr	r0, [r1]
	cmp	r0, #0
	beq	.LBB0_2
@ %bb.1:
	ldr	r0, [r1, #4]
	clz	r0, r0
	lsr	r2, r0, #5
	b	.LBB0_3
.LBB0_2:
	mov	r2, #0
.LBB0_3:
	ldr	r0, .LCPI0_0
	mov	r1, r3
.LPC0_0:
	add	r0, pc, r0
	b	printf
	.p2align	2
@ %bb.4:
.LCPI0_0:
	.long	.L.str-(.LPC0_0+8)
.Lfunc_end0:
	.size	plain, .Lfunc_end0-plain
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function second
	.type	second,%function
	.code	32                              @ @second
second:
	.fnstart
@ %bb.0:
	ldr	r0, .LCPI1_0
	ldr	r1, .LCPI1_1
.LPC1_0:
	add	r0, pc, r0
.LPC1_1:
	ldr	r1, [pc, r1]
	b	printf
	.p2align	2
@ %bb.1:
.LCPI1_0:
	.long	.L.str.1-(.LPC1_0+8)
.LCPI1_1:
	.long	ready-(.LPC1_1+8)
.Lfunc_end1:
	.size	second, .Lfunc_end1-second
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function first
	.type	first,%function
	.code	32                              @ @first
first:
	.fnstart
@ %bb.0:
	ldr	r0, .LCPI2_0
	mov	r1, #1
.LPC2_0:
	add	r0, pc, r0
	str	r1, [r0]
	ldr	r0, .LCPI2_1
.LPC2_1:
	add	r0, pc, r0
	b	puts
	.p2align	2
@ %bb.1:
.LCPI2_0:
	.long	ready-(.LPC2_0+8)
.LCPI2_1:
	.long	.Lstr-(.LPC2_1+8)
.Lfunc_end2:
	.size	first, .Lfunc_end2-first
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function bye
	.type	bye,%function
	.code	32                              @ @bye
bye:
	.fnstart
@ %bb.0:
	ldr	r0, .LCPI3_0
	ldr	r1, .LCPI3_1
.LPC3_0:
	add	r0, pc, r0
.LPC3_1:
	ldr	r1, [pc, r1]
	b	printf
	.p2align	2
@ %bb.1:
.LCPI3_0:
	.long	.L.str.3-(.LPC3_0+8)
.LCPI3_1:
	.long	many-(.LPC3_1+8)
.Lfunc_end3:
	.size	bye, .Lfunc_end3-bye
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function last
	.type	last,%function
	.code	32                              @ @last
last:
	.fnstart
@ %bb.0:
	ldr	r0, .LCPI4_0
.LPC4_0:
	add	r0, pc, r0
	b	puts
	.p2align	2
@ %bb.1:
.LCPI4_0:
	.long	.Lstr.8-(.LPC4_0+8)
.Lfunc_end4:
	.size	last, .Lfunc_end4-last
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
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	ldr	r0, .LCPI5_0
.LPC5_0:
	add	r0, pc, r0
	bl	atexit
	ldr	r4, .LCPI5_1
	mov	r5, #100
.LPC5_1:
	add	r4, pc, r4
.LBB5_1:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	bl	atexit
	cmp	r0, #0
	bne	.LBB5_4
@ %bb.2:                                @   in Loop: Header=BB5_1 Depth=1
	subs	r5, r5, #1
	bne	.LBB5_1
@ %bb.3:
	ldr	r1, .LCPI5_2
.LPC5_2:
	ldr	r1, [pc, r1]
	ldr	r0, .LCPI5_3
.LPC5_3:
	add	r0, pc, r0
	bl	printf
	mov	r0, #3
	pop	{r4, r5, r11, pc}
.LBB5_4:
	mov	r0, #1
	pop	{r4, r5, r11, pc}
	.p2align	2
@ %bb.5:
.LCPI5_0:
	.long	hook-(.LPC5_0+8)
.LCPI5_1:
	.long	count-(.LPC5_1+8)
.LCPI5_2:
	.long	ready-(.LPC5_2+8)
.LCPI5_3:
	.long	.L.str.5-(.LPC5_3+8)
.Lfunc_end5:
	.size	main, .Lfunc_end5-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function hook
	.type	hook,%function
	.code	32                              @ @hook
hook:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	ldr	r0, .LCPI6_0
.LPC6_0:
	add	r0, pc, r0
	bl	puts
	ldr	r0, .LCPI6_1
.LPC6_1:
	add	r0, pc, r0
	pop	{r11, lr}
	b	atexit
	.p2align	2
@ %bb.1:
.LCPI6_0:
	.long	.Lstr.9-(.LPC6_0+8)
.LCPI6_1:
	.long	late-(.LPC6_1+8)
.Lfunc_end6:
	.size	hook, .Lfunc_end6-hook
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function count
	.type	count,%function
	.code	32                              @ @count
count:
	.fnstart
@ %bb.0:
	ldr	r0, .LCPI7_0
.LPC7_0:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI7_1
	add	r0, r0, #1
.LPC7_1:
	add	r1, pc, r1
	str	r0, [r1]
	bx	lr
	.p2align	2
@ %bb.1:
.LCPI7_0:
	.long	many-(.LPC7_0+8)
.LCPI7_1:
	.long	many-(.LPC7_1+8)
.Lfunc_end7:
	.size	count, .Lfunc_end7-count
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function late
	.type	late,%function
	.code	32                              @ @late
late:
	.fnstart
@ %bb.0:
	ldr	r0, .LCPI8_0
.LPC8_0:
	add	r0, pc, r0
	b	puts
	.p2align	2
@ %bb.1:
.LCPI8_0:
	.long	.Lstr.10-(.LPC8_0+8)
.Lfunc_end8:
	.size	late, .Lfunc_end8-late
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"plain %d %d\n"
	.size	.L.str, 13

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"second %d\n"
	.size	.L.str.1, 11

	.type	ready,%object                   @ @ready
	.bss
	.globl	ready
	.p2align	2, 0x0
ready:
	.long	0                               @ 0x0
	.size	ready, 4

	.type	.L.str.3,%object                @ @.str.3
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.3:
	.asciz	"bye %d\n"
	.size	.L.str.3, 8

	.type	many,%object                    @ @many
	.bss
	.globl	many
	.p2align	2, 0x0
many:
	.long	0                               @ 0x0
	.size	many, 4

	.type	.L.str.5,%object                @ @.str.5
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.5:
	.asciz	"main %d\n"
	.size	.L.str.5, 9

	.section	.init_array.101,"aw",%init_array
	.p2align	2, 0x0
	.long	first(target1)
	.section	.init_array.200,"aw",%init_array
	.p2align	2, 0x0
	.long	second(target1)
	.section	.init_array,"aw",%init_array
	.p2align	2, 0x0
	.long	plain(target1)
	.section	.fini_array.101,"aw",%fini_array
	.p2align	2, 0x0
	.long	last(target1)
	.section	.fini_array,"aw",%fini_array
	.p2align	2, 0x0
	.long	bye(target1)
	.type	.Lstr,%object                   @ @str
	.section	.rodata.str1.1,"aMS",%progbits,1
.Lstr:
	.asciz	"first"
	.size	.Lstr, 6

	.type	.Lstr.8,%object                 @ @str.8
.Lstr.8:
	.asciz	"last"
	.size	.Lstr.8, 5

	.type	.Lstr.9,%object                 @ @str.9
.Lstr.9:
	.asciz	"hook"
	.size	.Lstr.9, 5

	.type	.Lstr.10,%object                @ @str.10
.Lstr.10:
	.asciz	"late"
	.size	.Lstr.10, 5

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym plain
	.addrsig_sym second
	.addrsig_sym first
	.addrsig_sym bye
	.addrsig_sym last
	.addrsig_sym hook
	.addrsig_sym count
	.addrsig_sym late
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

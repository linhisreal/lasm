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
	.file	"threads.c"
	.globl	address                         @ -- Begin function address
	.p2align	2
	.type	address,%function
	.code	32                              @ @address
address:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	ldr	r1, .LCPI0_0
	bl	__aeabi_read_tp
	add	r0, r0, r1
	pop	{r11, pc}
	.p2align	2
@ %bb.1:
.LCPI0_0:
	.long	counter(TPOFF)
.Lfunc_end0:
	.size	address, .Lfunc_end0-address
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	bump                            @ -- Begin function bump
	.p2align	2
	.type	bump,%function
	.code	32                              @ @bump
bump:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	ldr	r1, .LCPI1_0
	bl	__aeabi_read_tp
	ldr	r2, [r0, r1]
	add	r2, r2, #1
	str	r2, [r0, r1]
	ldr	r1, .LCPI1_1
	ldr	r3, [r0, r1]
	add	r3, r3, #1
	str	r3, [r0, r1]
	mov	r0, #100
	mla	r0, r2, r0, r3
	pop	{r11, pc}
	.p2align	2
@ %bb.1:
.LCPI1_0:
	.long	bump.calls(TPOFF)
.LCPI1_1:
	.long	later(TPOFF)
.Lfunc_end1:
	.size	bump, .Lfunc_end1-bump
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
	.save	{r4, r5, r6, r7, r8, r9, r10, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	.pad	#8
	sub	sp, sp, #8
	ldr	r8, .LCPI2_0
	bl	__aeabi_read_tp
	ldr	r1, .LCPI2_1
	mov	r4, r0
	ldr	r0, [r0, r8]
	mov	r7, r4
	add	r1, r4, r1
	ldr	r12, .LCPI2_2
	ldr	r2, [r1, #8]
	add	r0, r0, #2
	str	r0, [r4, r8]
	umull	r6, r5, r2, r0
	ldrb	r3, [r7, r12]!
	ldr	r10, .LCPI2_3
	ldr	r9, [r1, #12]
	add	r3, r6, r3
	add	r3, r3, #9
	str	r3, [r4, r10]
	mov	r3, #9
	strb	r3, [r7, #39]
	asr	r3, r0, #31
	mla	r2, r2, r3, r5
	str	r6, [r1, #8]
	mla	r3, r9, r0, r2
	str	r3, [r1, #12]
	bl	address
	ldr	r1, [r0]
	mov	r2, r6
	add	r1, r1, #1
	str	r1, [r0]
	ldr	r0, [r4, r10]
	ldr	r1, [r4, r8]
	ldrb	r3, [r7, #39]
	str	r0, [sp]
	ldr	r0, .LCPI2_6
.LPC2_0:
	add	r0, pc, r0
	bl	printf
	bl	bump
	mov	r5, r0
	bl	bump
	mov	r2, r0
	ldr	r0, .LCPI2_4
	mov	r1, r5
	ldr	r3, [r4, r0]
	ldr	r0, .LCPI2_7
.LPC2_1:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI2_5
	ldr	r0, [r4, r0]!
	ldr	r1, [r4, #4]
	mov	r2, r0
	mov	r3, r1
	bl	__aeabi_dadd
	mov	r2, r0
	mov	r0, #0
	str	r0, [sp]
	mov	r3, r1
	ldr	r0, .LCPI2_8
.LPC2_2:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI2_9
.LPC2_3:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI2_10
.LPC2_4:
	ldr	r1, [pc, r1]
	add	r0, r1, r0
	ldr	r1, .LCPI2_11
.LPC2_5:
	add	r1, pc, r1
	str	r0, [r1]
	ldr	r0, .LCPI2_12
.LPC2_6:
	add	r0, pc, r0
	ldrd	r0, r1, [r0, #8]
	ldr	r2, .LCPI2_13
.LPC2_7:
	ldr	r2, [pc, r2]
	ldr	r2, [r2]
	add	r2, r1, r2
	ldr	r1, [r0]
	ldr	r0, .LCPI2_14
.LPC2_8:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
	.p2align	2
@ %bb.1:
.LCPI2_0:
	.long	counter(TPOFF)
.LCPI2_1:
	.long	table(TPOFF)
.LCPI2_2:
	.long	blank(TPOFF)
.LCPI2_3:
	.long	total(TPOFF)
.LCPI2_4:
	.long	later(TPOFF)
.LCPI2_5:
	.long	wide(TPOFF)
.LCPI2_6:
	.long	.L.str-(.LPC2_0+8)
.LCPI2_7:
	.long	.L.str.1-(.LPC2_1+8)
.LCPI2_8:
	.long	.L.str.2-(.LPC2_2+8)
.LCPI2_9:
	.long	lr-(.LPC2_3+8)
.LCPI2_10:
	.long	fp-(.LPC2_4+8)
.LCPI2_11:
	.long	fp-(.LPC2_5+8)
.LCPI2_12:
	.long	pairs-(.LPC2_6+8)
.LCPI2_13:
	.long	pairs-(.LPC2_7+8)
.LCPI2_14:
	.long	.L.str.3-(.LPC2_8+8)
.Lfunc_end2:
	.size	main, .Lfunc_end2-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	table,%object                   @ @table
	.section	.tdata,"awT",%progbits
	.globl	table
	.p2align	3, 0x0
table:
	.long	1                               @ 0x1
	.long	0
	.long	2                               @ 0x2
	.long	0
	.long	3                               @ 0x3
	.long	0
	.size	table, 24

	.type	wide,%object                    @ @wide
	.globl	wide
	.p2align	6, 0x0
wide:
	.long	0                               @ double 1.5
	.long	1073217536
	.size	wide, 8

	.type	fp,%object                      @ @fp
	.data
	.globl	fp
	.p2align	2, 0x0
fp:
	.long	40                              @ 0x28
	.size	fp, 4

	.type	lr,%object                      @ @lr
	.globl	lr
	.p2align	2, 0x0
lr:
	.long	2                               @ 0x2
	.size	lr, 4

	.type	shared,%object                  @ @shared
	.p2align	2, 0x0
shared:
	.long	7                               @ 0x7
	.size	shared, 4

	.type	pairs,%object                   @ @pairs
	.globl	pairs
	.p2align	2, 0x0
pairs:
	.long	shared
	.long	1                               @ 0x1
	.long	fp
	.long	2                               @ 0x2
	.size	pairs, 16

	.type	counter,%object                 @ @counter
	.section	.tdata,"awT",%progbits
	.p2align	2, 0x0
counter:
	.long	5                               @ 0x5
	.size	counter, 4

	.type	bump.calls,%object              @ @bump.calls
	.section	.tbss,"awT",%nobits
	.p2align	2, 0x0
bump.calls:
	.long	0                               @ 0x0
	.size	bump.calls, 4

	.type	later,%object                   @ @later
	.section	.tdata,"awT",%progbits
	.globl	later
	.p2align	2, 0x0
later:
	.long	30                              @ 0x1e
	.size	later, 4

	.type	blank,%object                   @ @blank
	.section	.tbss,"awT",%nobits
blank:
	.zero	40
	.size	blank, 40

	.type	total,%object                   @ @total
	.globl	total
	.p2align	2, 0x0
total:
	.long	0                               @ 0x0
	.size	total, 4

	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"%d %d %d %d\n"
	.size	.L.str, 13

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"%d %d %d\n"
	.size	.L.str.1, 10

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"%g %d\n"
	.size	.L.str.2, 7

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"%d %d\n"
	.size	.L.str.3, 7

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym fp
	.addrsig_sym shared
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

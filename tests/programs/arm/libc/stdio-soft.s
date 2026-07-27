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
	.file	"stdio.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#220
	sub	sp, sp, #220
	ldr	r7, .LCPI0_0
	movw	r4, #53191
	mov	r6, #0
	movt	r4, #65535
.LPC0_0:
	add	r7, pc, r7
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r5, [r7, -r6, lsl #2]
	mov	r1, #0
	mov	r0, r5
	bl	printf
	mov	r0, r5
	mov	r1, #1
	bl	printf
	mov	r0, r5
	mvn	r1, #0
	bl	printf
	mov	r0, r5
	mov	r1, #42
	bl	printf
	mov	r0, r5
	mov	r1, r4
	bl	printf
	mov	r0, r5
	mvn	r1, #-2147483648
	bl	printf
	mov	r0, r5
	mov	r1, #-2147483648
	bl	printf
	mov	r0, #10
	bl	putchar
	sub	r6, r6, #1
	cmn	r6, #14
	bne	.LBB0_1
@ %bb.2:
	movw	r8, #0
	movw	r9, #17197
	movw	r10, #14050
	movw	r11, #33919
	movw	r4, #2621
	movw	r5, #64880
	mov	r7, #0
	movt	r8, #65520
	movt	r9, #60188
	movt	r10, #16154
	movt	r11, #16686
	movt	r4, #41943
	movt	r5, #16419
.LBB0_3:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, .LCPI0_1
	mov	r2, #0
	mov	r3, #0
.LPC0_1:
	add	r0, pc, r0
	ldr	r6, [r0, -r7, lsl #2]
	mov	r0, r6
	bl	printf
	mov	r0, r6
	mov	r2, #0
	mov	r3, #-2147483648
	bl	printf
	movw	r3, #0
	mov	r0, r6
	mov	r2, #0
	movt	r3, #16368
	bl	printf
	movw	r2, #39322
	movw	r3, #39321
	mov	r0, r6
	movt	r2, #39321
	movt	r3, #16313
	bl	printf
	movw	r3, #0
	mov	r0, r6
	mov	r2, #0
	movt	r3, #16388
	bl	printf
	movw	r3, #0
	mov	r0, r6
	mov	r2, #0
	movt	r3, #16396
	bl	printf
	movw	r2, #21845
	movw	r3, #21845
	mov	r0, r6
	movt	r2, #21845
	movt	r3, #49109
	bl	printf
	movw	r3, #41055
	mov	r0, r6
	mov	r2, #536870912
	movt	r3, #16898
	bl	printf
	movw	r2, #0
	movw	r3, #28468
	mov	r0, r6
	movt	r2, #21632
	movt	r3, #16797
	bl	printf
	movw	r2, #26865
	movw	r3, #63669
	mov	r0, r6
	movt	r2, #35043
	movt	r3, #16100
	bl	printf
	movw	r2, #50455
	movw	r3, #57733
	mov	r0, r6
	movt	r2, #51799
	movt	r3, #17631
	bl	printf
	mov	r0, r6
	mov	r2, #1
	mov	r3, #0
	bl	printf
	movw	r3, #65535
	mov	r0, r6
	mvn	r2, #0
	movt	r3, #32751
	bl	printf
	movw	r3, #0
	mov	r0, r6
	mov	r2, #0
	movt	r3, #32752
	bl	printf
	mov	r0, r6
	mov	r2, #0
	mov	r3, r8
	bl	printf
	mov	r0, r6
	mov	r2, r9
	mov	r3, r10
	bl	printf
	mov	r0, r6
	mov	r2, #0
	mov	r3, r11
	bl	printf
	mov	r0, r6
	mov	r2, r4
	mov	r3, r5
	bl	printf
	mov	r0, #10
	bl	putchar
	sub	r7, r7, #1
	cmn	r7, #14
	bne	.LBB0_3
@ %bb.4:
	movw	r3, #17767
	movw	r7, #52719
	movw	r0, #4660
	mov	r1, #88
	mov	r2, #77
	movt	r3, #291
	mvn	r6, #0
	movt	r7, #35243
	str	r3, [sp, #12]
	mov	r3, #-2147483648
	str	r2, [sp, #16]
	mov	r2, #0
	str	r6, [sp]
	mov	r4, #0
	stmib	sp, {r6, r7}
	str	r1, [sp, #20]
	str	r0, [sp, #24]
	ldr	r0, .LCPI0_2
.LPC0_2:
	add	r0, pc, r0
	bl	printf
	movw	r1, #8697
	movw	r0, #34414
	movt	r1, #16393
	movt	r0, #61467
	strd	r0, r1, [sp, #32]
	mov	r5, #2
	ldr	r1, .LCPI0_3
	mov	r7, #7
	mov	r6, #5
	mov	r0, #120
.LPC0_3:
	add	r1, pc, r1
	str	r1, [sp]
	stmib	sp, {r0, r6, r7}
	mov	r2, r1
	str	r6, [sp, #16]
	mov	r3, r1
	str	r7, [sp, #20]
	str	r5, [sp, #24]
	ldr	r0, .LCPI0_4
.LPC0_4:
	add	r0, pc, r0
	bl	printf
	movw	r1, #0
	str	r4, [sp, #136]
	movt	r1, #16421
	mov	r0, #10
	str	r1, [sp, #140]
	movw	r1, #0
	movt	r1, #16419
	str	r0, [sp, #128]
	str	r1, [sp, #124]
	movw	r1, #0
	mov	r0, #9
	movt	r1, #16417
	str	r1, [sp, #108]
	movw	r1, #0
	str	r0, [sp, #112]
	mov	r0, #8
	movt	r1, #16414
	str	r0, [sp, #96]
	movw	r0, #0
	str	r1, [sp, #92]
	movw	r1, #0
	movt	r0, #16410
	str	r0, [sp, #76]
	mov	r0, #6
	movt	r1, #16406
	str	r0, [sp, #64]
	movw	r0, #0
	str	r1, [sp, #60]
	movw	r1, #0
	movt	r0, #16402
	movt	r1, #16396
	str	r0, [sp, #44]
	mov	r0, #4
	str	r1, [sp, #28]
	movw	r1, #0
	str	r0, [sp, #32]
	mov	r0, #3
	movt	r1, #16388
	str	r1, [sp, #12]
	movw	r3, #0
	str	r4, [sp, #120]
	movt	r3, #16376
	str	r4, [sp, #104]
	mov	r1, #1
	str	r4, [sp, #88]
	mov	r2, #0
	str	r4, [sp, #72]
	str	r7, [sp, #80]
	str	r4, [sp, #56]
	str	r4, [sp, #40]
	str	r6, [sp, #48]
	str	r4, [sp, #24]
	str	r4, [sp, #8]
	str	r0, [sp, #16]
	str	r5, [sp]
	ldr	r0, .LCPI0_5
.LPC0_5:
	add	r0, pc, r0
	bl	printf
	ldr	r1, .LCPI0_6
	add	r4, sp, #156
	ldr	r2, .LCPI0_7
	movw	r3, #54919
.LPC0_6:
	add	r1, pc, r1
	movt	r3, #18
.LPC0_7:
	add	r2, pc, r2
	mov	r0, r4
	bl	rest
	ldr	r1, .LCPI0_8
	mov	r0, r4
	mov	r2, #5
.LPC0_8:
	add	r1, pc, r1
	bl	rest
	ldr	r0, .LCPI0_9
	mov	r1, #7
.LPC0_9:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_10
	add	r1, sp, #152
.LPC0_10:
	add	r0, pc, r0
	bl	printf
	ldr	r1, [sp, #152]
	ldr	r0, .LCPI0_11
.LPC0_11:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_12
.LPC0_12:
	add	r0, pc, r0
	bl	puts
	mov	r0, #0
	add	sp, sp, #220
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.5:
.LCPI0_0:
	.long	main.ints-(.LPC0_0+8)
.LCPI0_1:
	.long	main.floats-(.LPC0_1+8)
.LCPI0_2:
	.long	.L.str.28-(.LPC0_2+8)
.LCPI0_3:
	.long	.L.str.30-(.LPC0_3+8)
.LCPI0_4:
	.long	.L.str.29-(.LPC0_4+8)
.LCPI0_5:
	.long	.L.str.31-(.LPC0_5+8)
.LCPI0_6:
	.long	.L.str.32-(.LPC0_6+8)
.LCPI0_7:
	.long	.L.str.33-(.LPC0_7+8)
.LCPI0_8:
	.long	.L.str.34-(.LPC0_8+8)
.LCPI0_9:
	.long	.L.str.35-(.LPC0_9+8)
.LCPI0_10:
	.long	.L.str.38-(.LPC0_10+8)
.LCPI0_11:
	.long	.L.str.39-(.LPC0_11+8)
.LCPI0_12:
	.long	.L.str.40-(.LPC0_12+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function rest
	.type	rest,%function
	.code	32                              @ @rest
rest:
	.fnstart
@ %bb.0:
	.pad	#8
	sub	sp, sp, #8
	.save	{r4, lr}
	push	{r4, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r12, r1
	str	r3, [sp, #20]
	add	r3, sp, #16
	str	r2, [sp, #16]
	mov	r1, #12
	mov	r2, r12
	mov	r4, r0
	str	r3, [sp, #4]
	bl	vsnprintf
	mov	r1, r0
	ldr	r0, .LCPI1_0
	mov	r2, r4
.LPC1_0:
	add	r0, pc, r0
	bl	printf
	add	sp, sp, #8
	pop	{r4, lr}
	add	sp, sp, #8
	bx	lr
	.p2align	2
@ %bb.1:
.LCPI1_0:
	.long	.L.str.41-(.LPC1_0+8)
.Lfunc_end1:
	.size	rest, .Lfunc_end1-rest
	.cantunwind
	.fnend
                                        @ -- End function
	.type	main.ints,%object               @ @main.ints
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
main.ints:
	.long	.L.str
	.long	.L.str.1
	.long	.L.str.2
	.long	.L.str.3
	.long	.L.str.4
	.long	.L.str.5
	.long	.L.str.6
	.long	.L.str.7
	.long	.L.str.8
	.long	.L.str.9
	.long	.L.str.10
	.long	.L.str.11
	.long	.L.str.12
	.long	.L.str.13
	.size	main.ints, 56

	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"[%d]"
	.size	.L.str, 5

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"[%8d]"
	.size	.L.str.1, 6

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"[%-8d]"
	.size	.L.str.2, 7

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"[%08d]"
	.size	.L.str.3, 7

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"[%+d]"
	.size	.L.str.4, 6

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"[% d]"
	.size	.L.str.5, 6

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"[%.5d]"
	.size	.L.str.6, 7

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"[%10.4d]"
	.size	.L.str.7, 9

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"[%u]"
	.size	.L.str.8, 5

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"[%x]"
	.size	.L.str.9, 5

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"[%#X]"
	.size	.L.str.10, 6

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"[%#o]"
	.size	.L.str.11, 6

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"[%hhd]"
	.size	.L.str.12, 7

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"[%hu]"
	.size	.L.str.13, 6

	.type	main.floats,%object             @ @main.floats
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
main.floats:
	.long	.L.str.14
	.long	.L.str.15
	.long	.L.str.16
	.long	.L.str.17
	.long	.L.str.18
	.long	.L.str.19
	.long	.L.str.20
	.long	.L.str.21
	.long	.L.str.22
	.long	.L.str.23
	.long	.L.str.24
	.long	.L.str.25
	.long	.L.str.26
	.long	.L.str.27
	.size	main.floats, 56

	.type	.L.str.14,%object               @ @.str.14
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.14:
	.asciz	"[%f]"
	.size	.L.str.14, 5

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"[%.0f]"
	.size	.L.str.15, 7

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"[%12.3f]"
	.size	.L.str.16, 9

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"[%-12.1f]"
	.size	.L.str.17, 10

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"[%+012.2f]"
	.size	.L.str.18, 11

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"[%e]"
	.size	.L.str.19, 5

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"[%.12e]"
	.size	.L.str.20, 8

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"[%g]"
	.size	.L.str.21, 5

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"[%.3g]"
	.size	.L.str.22, 7

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	"[%#.9g]"
	.size	.L.str.23, 8

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"[%.17g]"
	.size	.L.str.24, 8

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"[%a]"
	.size	.L.str.25, 5

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.asciz	"[%.2A]"
	.size	.L.str.26, 7

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	"[%G]"
	.size	.L.str.27, 5

	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	"%lld %llu %llx %zu %ld %p\n"
	.size	.L.str.28, 27

	.type	.L.str.29,%object               @ @.str.29
.L.str.29:
	.asciz	"%s|%10s|%-10s|%.2s|%c|%%|%*d|%-*d|%.*f\n"
	.size	.L.str.29, 40

	.type	.L.str.30,%object               @ @.str.30
.L.str.30:
	.asciz	"abc"
	.size	.L.str.30, 4

	.type	.L.str.31,%object               @ @.str.31
.L.str.31:
	.asciz	"%d %f %d %f %d %f %d %f %d %f %d %f %d %f %d %f %d %f %d %f\n"
	.size	.L.str.31, 61

	.type	.L.str.32,%object               @ @.str.32
.L.str.32:
	.asciz	"%s and %d"
	.size	.L.str.32, 10

	.type	.L.str.33,%object               @ @.str.33
.L.str.33:
	.asciz	"some"
	.size	.L.str.33, 5

	.type	.L.str.34,%object               @ @.str.34
.L.str.34:
	.asciz	"%d"
	.size	.L.str.34, 3

	.type	.L.str.35,%object               @ @.str.35
.L.str.35:
	.asciz	"%d\n"
	.size	.L.str.35, 4

	.type	.L.str.38,%object               @ @.str.38
.L.str.38:
	.asciz	"1234%n"
	.size	.L.str.38, 7

	.type	.L.str.39,%object               @ @.str.39
.L.str.39:
	.asciz	" %d\n"
	.size	.L.str.39, 5

	.type	.L.str.40,%object               @ @.str.40
.L.str.40:
	.asciz	"a line longer than the buffer that printf collects its output in, so that it goes out on its own: .............................................................................................................................................................................."
	.size	.L.str.40, 273

	.type	.L.str.41,%object               @ @.str.41
.L.str.41:
	.asciz	"%d [%s]\n"
	.size	.L.str.41, 9

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

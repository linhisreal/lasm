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
	.file	"formats.c"
	.globl	shown                           @ -- Begin function shown
	.p2align	2
	.type	shown,%function
	.code	32                              @ @shown
shown:
	.fnstart
@ %bb.0:
	.pad	#12
	sub	sp, sp, #12
	.save	{r4, lr}
	push	{r4, lr}
	.pad	#12
	sub	sp, sp, #12
	add	r12, sp, #20
	mov	r4, r0
	stm	r12, {r1, r2, r3}
	add	r1, sp, #20
	str	r1, [sp, #8]
	str	r1, [sp, #4]
	bl	vprintf
	ldr	r1, [sp, #4]
	mov	r0, r4
	bl	vprintf
	add	sp, sp, #12
	pop	{r4, lr}
	add	sp, sp, #12
	bx	lr
.Lfunc_end0:
	.size	shown, .Lfunc_end0-shown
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
	.pad	#392
	sub	sp, sp, #392
	mov	r8, #0
	str	r8, [sp, #188]
	ldr	r0, .LCPI1_0
	ldr	r1, .LCPI1_1
	ldr	r2, .LCPI1_2
.LPC1_0:
	add	r0, pc, r0
.LPC1_1:
	add	r1, pc, r1
.LPC1_2:
	add	r2, pc, r2
	bl	printf
	ldr	r0, .LCPI1_3
	mov	r1, #1
	mov	r2, #2
	mov	r3, #3
.LPC1_3:
	add	r0, pc, r0
	mov	r4, #1
	mov	r10, #2
	mov	r5, #3
	bl	printf
	ldr	r0, .LCPI1_4
	mov	r1, #42
	mov	r2, #8
	mov	r6, #8
.LPC1_4:
	add	r0, pc, r0
	bl	printf
	movw	r0, #0
	str	r8, [sp]
	movt	r0, #16388
	movw	r2, #11537
	stmib	sp, {r0, r5}
	movw	r3, #8699
	movt	r2, #21572
	ldr	r0, .LCPI1_5
	movt	r3, #16393
	mov	r1, #6
	mov	r7, #6
.LPC1_5:
	add	r0, pc, r0
	bl	printf
	movw	r2, #0
	mov	r0, #16
	mov	r1, #256
	movt	r2, #16376
	str	r1, [sp, #12]
	mov	r1, #99
	str	r8, [sp]
	stmib	sp, {r2, r8}
	str	r0, [sp, #16]
	ldr	r0, .LCPI1_6
	ldr	r2, .LCPI1_7
.LPC1_6:
	add	r0, pc, r0
.LPC1_7:
	add	r2, pc, r2
	bl	printf
	mov	r0, #9
	mov	r1, #7
	mov	r2, #5
	mov	r3, #4
	str	r3, [sp, #4]
	mov	r3, #2
	str	r2, [sp, #8]
	mov	r2, #1
	str	r1, [sp, #16]
	mov	r1, #0
	str	r5, [sp]
	str	r7, [sp, #12]
	str	r6, [sp, #20]
	str	r0, [sp, #24]
	ldr	r0, .LCPI1_8
.LPC1_8:
	add	r0, pc, r0
	bl	printf
	movw	r1, #55282
	movw	r2, #44872
	mov	r0, #255
	movt	r1, #15994
	movt	r2, #39612
	str	r1, [sp, #4]
	str	r2, [sp]
	movw	r3, #49152
	str	r0, [sp, #8]
	movt	r3, #16419
	ldr	r0, .LCPI1_9
	mov	r2, #0
.LPC1_9:
	add	r0, pc, r0
	bl	printf
	movw	r9, #0
	mov	r1, #7
	movt	r9, #16352
	strd	r8, r9, [sp]
	ldr	r0, .LCPI1_10
	ldr	r2, .LCPI1_11
.LPC1_10:
	add	r0, pc, r0
.LPC1_11:
	add	r2, pc, r2
	bl	shown
	str	r8, [sp, #184]
	add	r1, sp, #184
	ldr	r0, .LCPI1_12
	mov	r2, #5
.LPC1_12:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI1_13
	add	r5, sp, #192
	mov	r1, #8
.LPC1_13:
	add	r0, pc, r0
	str	r0, [sp]
	ldr	r2, .LCPI1_14
	mov	r0, r5
	ldr	r3, .LCPI1_15
.LPC1_14:
	add	r2, pc, r2
.LPC1_15:
	add	r3, pc, r3
	bl	snprintf
	ldr	r2, [sp, #184]
	mov	r1, r0
	ldr	r9, .LCPI1_16
.LPC1_16:
	add	r9, pc, r9
	mov	r0, r9
	bl	printf
	mov	r0, r5
	bl	puts
	ldr	r1, .LCPI1_17
	add	r0, sp, #188
	ldr	r5, .LCPI1_18
	ldr	r6, .LCPI1_19
.LPC1_17:
	add	r1, pc, r1
.LPC1_18:
	add	r5, pc, r5
.LPC1_19:
	add	r6, pc, r6
	mov	r2, r5
	mov	r3, r6
	bl	asprintf
	ldr	r0, [sp, #188]
	bl	puts
	ldr	r0, .LCPI1_20
	add	r7, sp, #64
	mov	r1, #30
	mov	r3, #12
.LPC1_20:
	add	r0, pc, r0
	str	r0, [sp]
	ldr	r2, .LCPI1_21
	mov	r0, r7
.LPC1_21:
	add	r2, pc, r2
	bl	swprintf
	mov	r1, r0
	ldr	r0, .LCPI1_22
.LPC1_22:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI1_23
	mov	r1, r7
.LPC1_23:
	add	r0, pc, r0
	bl	printf
	bl	__errno_location
	str	r10, [r0]
	ldr	r0, .LCPI1_24
.LPC1_24:
	add	r0, pc, r0
	bl	printf
	bl	__errno_location
	mov	r1, #13
	str	r1, [r0]
	mov	r1, #9
	ldr	r0, .LCPI1_25
.LPC1_25:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI1_26
	mov	r1, r6
	mov	r2, r5
.LPC1_26:
	add	r0, pc, r0
	bl	printf
	add	r5, sp, #44
	str	r4, [sp, #60]
	str	r4, [sp, #56]
	add	r6, sp, #60
	str	r4, [sp, #52]
	add	r4, sp, #52
	str	r8, [sp, #48]
	add	r7, sp, #56
	str	r8, [sp, #44]
	mov	r2, r6
	strd	r4, r5, [sp]
	mov	r3, r7
	ldr	r0, .LCPI1_27
	ldr	r1, .LCPI1_28
.LPC1_27:
	add	r0, pc, r0
.LPC1_28:
	add	r1, pc, r1
	bl	sscanf
	ldr	r5, .LCPI1_29
	mov	r1, r0
.LPC1_29:
	add	r5, pc, r5
	mov	r0, r5
	bl	printf
	ldr	r0, [sp, #44]
	str	r0, [sp]
	ldr	r1, [sp, #60]
	ldr	r2, [sp, #56]
	ldr	r3, [sp, #52]
	ldr	r0, .LCPI1_30
.LPC1_30:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [sp, #60]
	bl	free
	ldr	r0, [sp, #56]
	bl	free
	ldr	r0, [sp, #52]
	bl	free
	ldr	r0, .LCPI1_31
	mov	r2, r6
	ldr	r1, .LCPI1_32
	mov	r3, r7
.LPC1_31:
	add	r0, pc, r0
.LPC1_32:
	add	r1, pc, r1
	bl	sscanf
	mov	r1, r0
	mov	r0, r5
	bl	printf
	ldr	r0, [sp, #60]
	ldrb	r1, [r0]
	ldrb	r2, [r0, #1]
	ldrb	r3, [r0, #2]
	ldr	r0, [sp, #56]
	str	r0, [sp]
	ldr	r0, .LCPI1_33
.LPC1_33:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI1_34
	add	r2, sp, #48
	ldr	r1, .LCPI1_35
	mov	r3, r4
.LPC1_34:
	add	r0, pc, r0
.LPC1_35:
	add	r1, pc, r1
	bl	sscanf
	mov	r1, r0
	mov	r0, r5
	bl	printf
	ldr	r0, [sp, #48]
	bl	wcslen
	mov	r1, r0
	ldr	r0, [sp, #52]
	clz	r0, r0
	lsr	r2, r0, #5
	mov	r0, r9
	bl	printf
	movw	r0, #1001
	bl	malloc
	mov	r4, r0
	movw	r0, #20165
	mov	r1, #26
.LBB1_1:                                @ =>This Inner Loop Header: Depth=1
	uxth	r2, r8
	mul	r2, r2, r0
	lsr	r2, r2, #19
	mls	r2, r2, r1, r8
	add	r2, r2, #97
	strb	r2, [r4, r8]
	add	r8, r8, #1
	cmp	r8, #1000
	bne	.LBB1_1
@ %bb.2:
	mov	r5, #0
	add	r2, sp, #60
	strb	r5, [r4, #1000]
	mov	r0, r4
	ldr	r1, .LCPI1_36
.LPC1_36:
	add	r1, pc, r1
	bl	sscanf
	mov	r1, r0
	ldr	r0, .LCPI1_37
.LPC1_37:
	add	r0, pc, r0
	bl	printf
	ldr	r2, [sp, #60]
	mov	r1, #1
	mvn	r0, #1000
.LBB1_3:                                @ =>This Inner Loop Header: Depth=1
	add	r3, r4, r0
	add	r7, r2, r0
	ldrb	r3, [r3, #1001]
	ldrb	r7, [r7, #1001]
	cmp	r7, r3
	movne	r1, r5
	adds	r0, r0, #1
	blo	.LBB1_3
@ %bb.4:
	ldr	r0, .LCPI1_38
.LPC1_38:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	add	r2, sp, #40
	str	r0, [sp, #40]
	add	r3, sp, #36
	str	r0, [sp, #36]
	ldr	r0, .LCPI1_39
	ldr	r1, .LCPI1_40
.LPC1_39:
	add	r0, pc, r0
.LPC1_40:
	add	r1, pc, r1
	bl	sscanf
	mov	r1, r0
	ldr	r0, .LCPI1_41
.LPC1_41:
	add	r0, pc, r0
	bl	printf
	ldr	r1, [sp, #40]
	ldr	r2, [sp, #36]
	ldr	r0, .LCPI1_42
.LPC1_42:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	add	sp, sp, #392
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
	.p2align	2
@ %bb.5:
.LCPI1_0:
	.long	.L.str-(.LPC1_0+8)
.LCPI1_1:
	.long	.L.str.1-(.LPC1_1+8)
.LCPI1_2:
	.long	.L.str.2-(.LPC1_2+8)
.LCPI1_3:
	.long	.L.str.3-(.LPC1_3+8)
.LCPI1_4:
	.long	.L.str.4-(.LPC1_4+8)
.LCPI1_5:
	.long	.L.str.5-(.LPC1_5+8)
.LCPI1_6:
	.long	.L.str.6-(.LPC1_6+8)
.LCPI1_7:
	.long	.L.str.7-(.LPC1_7+8)
.LCPI1_8:
	.long	.L.str.8-(.LPC1_8+8)
.LCPI1_9:
	.long	.L.str.9-(.LPC1_9+8)
.LCPI1_10:
	.long	.L.str.10-(.LPC1_10+8)
.LCPI1_11:
	.long	.L.str.11-(.LPC1_11+8)
.LCPI1_12:
	.long	.L.str.12-(.LPC1_12+8)
.LCPI1_13:
	.long	.L.str.16-(.LPC1_13+8)
.LCPI1_14:
	.long	.L.str.14-(.LPC1_14+8)
.LCPI1_15:
	.long	.L.str.15-(.LPC1_15+8)
.LCPI1_16:
	.long	.L.str.13-(.LPC1_16+8)
.LCPI1_17:
	.long	.L.str.17-(.LPC1_17+8)
.LCPI1_18:
	.long	.L.str.18-(.LPC1_18+8)
.LCPI1_19:
	.long	.L.str.19-(.LPC1_19+8)
.LCPI1_20:
	.long	.L.str.22-(.LPC1_20+8)
.LCPI1_21:
	.long	.L.str.21-(.LPC1_21+8)
.LCPI1_22:
	.long	.L.str.20-(.LPC1_22+8)
.LCPI1_23:
	.long	.L.str.23-(.LPC1_23+8)
.LCPI1_24:
	.long	.L.str.24-(.LPC1_24+8)
.LCPI1_25:
	.long	.L.str.25-(.LPC1_25+8)
.LCPI1_26:
	.long	.L.str.26-(.LPC1_26+8)
.LCPI1_27:
	.long	.L.str.28-(.LPC1_27+8)
.LCPI1_28:
	.long	.L.str.29-(.LPC1_28+8)
.LCPI1_29:
	.long	.L.str.27-(.LPC1_29+8)
.LCPI1_30:
	.long	.L.str.30-(.LPC1_30+8)
.LCPI1_31:
	.long	.L.str.31-(.LPC1_31+8)
.LCPI1_32:
	.long	.L.str.32-(.LPC1_32+8)
.LCPI1_33:
	.long	.L.str.33-(.LPC1_33+8)
.LCPI1_34:
	.long	.L.str.34-(.LPC1_34+8)
.LCPI1_35:
	.long	.L.str.35-(.LPC1_35+8)
.LCPI1_36:
	.long	.L.str.36-(.LPC1_36+8)
.LCPI1_37:
	.long	.L.str.27-(.LPC1_37+8)
.LCPI1_38:
	.long	.L.str.20-(.LPC1_38+8)
.LCPI1_39:
	.long	.L.str.37-(.LPC1_39+8)
.LCPI1_40:
	.long	.L.str.38-(.LPC1_40+8)
.LCPI1_41:
	.long	.L.str.27-(.LPC1_41+8)
.LCPI1_42:
	.long	.L.str.13-(.LPC1_42+8)
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"%2$s, %1$s!\n"
	.size	.L.str, 13

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"world"
	.size	.L.str.1, 6

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"hello"
	.size	.L.str.2, 6

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"%3$d %1$d %2$d %1$d\n"
	.size	.L.str.3, 21

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"[%1$*2$d] [%1$-*2$d] [%1$0*2$d]\n"
	.size	.L.str.4, 33

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"[%2$.*1$f] [%3$*1$.*4$Lf]\n"
	.size	.L.str.5, 27

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"%4$lld %3$g %2$s %1$c %5$p\n"
	.size	.L.str.6, 28

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"text"
	.size	.L.str.7, 5

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"%10$d%9$d%8$d%7$d%6$d%5$d%4$d%3$d%2$d%1$d\n"
	.size	.L.str.8, 43

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"%1$5.2f|%2$e|%3$x|%3$#o|%3$'d\n"
	.size	.L.str.9, 31

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"%2$s=%1$ld;%3$.1f\n"
	.size	.L.str.10, 19

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"seven"
	.size	.L.str.11, 6

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"abc%1$n%2$d\n"
	.size	.L.str.12, 13

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"%d %d\n"
	.size	.L.str.13, 7

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"%2$s%1$s"
	.size	.L.str.14, 9

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"tail"
	.size	.L.str.15, 5

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"front"
	.size	.L.str.16, 6

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"%2$s-%1$s"
	.size	.L.str.17, 10

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"b"
	.size	.L.str.18, 2

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"a"
	.size	.L.str.19, 2

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"%d\n"
	.size	.L.str.20, 4

	.type	.L.str.21,%object               @ @.str.21
	.section	.rodata.str4.4,"aMS",%progbits,4
	.p2align	2, 0x0
.L.str.21:
	.long	37                              @ 0x25
	.long	50                              @ 0x32
	.long	36                              @ 0x24
	.long	108                             @ 0x6c
	.long	115                             @ 0x73
	.long	124                             @ 0x7c
	.long	37                              @ 0x25
	.long	49                              @ 0x31
	.long	36                              @ 0x24
	.long	100                             @ 0x64
	.long	0                               @ 0x0
	.size	.L.str.21, 44

	.type	.L.str.22,%object               @ @.str.22
	.p2align	2, 0x0
.L.str.22:
	.long	119                             @ 0x77
	.long	105                             @ 0x69
	.long	100                             @ 0x64
	.long	101                             @ 0x65
	.long	0                               @ 0x0
	.size	.L.str.22, 20

	.type	.L.str.23,%object               @ @.str.23
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.23:
	.asciz	"%ls\n"
	.size	.L.str.23, 5

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"%m\n"
	.size	.L.str.24, 4

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"[%25m] [%-20m] [%.4m] %d\n"
	.size	.L.str.25, 26

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.asciz	"%s: %m: %s\n"
	.size	.L.str.26, 12

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	"%d "
	.size	.L.str.27, 4

	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	"  first second:third 42"
	.size	.L.str.28, 24

	.type	.L.str.29,%object               @ @.str.29
.L.str.29:
	.asciz	"%ms %m[^:]:%ms %d"
	.size	.L.str.29, 18

	.type	.L.str.30,%object               @ @.str.30
.L.str.30:
	.asciz	"%s|%s|%s|%d\n"
	.size	.L.str.30, 13

	.type	.L.str.31,%object               @ @.str.31
.L.str.31:
	.asciz	"abcdef"
	.size	.L.str.31, 7

	.type	.L.str.32,%object               @ @.str.32
.L.str.32:
	.asciz	"%3mc%ms"
	.size	.L.str.32, 8

	.type	.L.str.33,%object               @ @.str.33
.L.str.33:
	.asciz	"%c%c%c|%s\n"
	.size	.L.str.33, 11

	.type	.L.str.34,%object               @ @.str.34
.L.str.34:
	.asciz	"wide text"
	.size	.L.str.34, 10

	.type	.L.str.35,%object               @ @.str.35
.L.str.35:
	.asciz	"%mls%*[ ]%m[a-s]"
	.size	.L.str.35, 17

	.type	.L.str.36,%object               @ @.str.36
.L.str.36:
	.asciz	"%ms"
	.size	.L.str.36, 4

	.type	.L.str.37,%object               @ @.str.37
.L.str.37:
	.asciz	"10 20"
	.size	.L.str.37, 6

	.type	.L.str.38,%object               @ @.str.38
.L.str.38:
	.asciz	"%2$d %1$d"
	.size	.L.str.38, 10

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

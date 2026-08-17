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
	.file	"locale.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	ldr	r6, .LCPI0_0
	mov	r2, #0
	ldr	r1, .LCPI0_1
.LPC0_0:
	add	r6, pc, r6
.LPC0_1:
	add	r1, pc, r1
	mov	r0, r6
	bl	setenv
	ldr	r4, .LCPI0_2
	mov	r1, r0
.LPC0_2:
	add	r4, pc, r4
	mov	r0, r4
	bl	printf
	mov	r0, r6
	bl	getenv
	ldr	r5, .LCPI0_3
	mov	r1, r0
.LPC0_3:
	add	r5, pc, r5
	mov	r0, r5
	bl	printf
	ldr	r1, .LCPI0_4
	mov	r0, r6
	mov	r2, #0
.LPC0_4:
	add	r1, pc, r1
	bl	setenv
	ldr	r7, .LCPI0_5
	mov	r1, r0
.LPC0_5:
	add	r7, pc, r7
	mov	r0, r7
	bl	printf
	mov	r0, r6
	bl	getenv
	mov	r1, r0
	mov	r0, r5
	bl	printf
	ldr	r1, .LCPI0_6
	mov	r0, r6
	mov	r2, #1
.LPC0_6:
	add	r1, pc, r1
	bl	setenv
	mov	r1, r0
	mov	r0, r7
	bl	printf
	mov	r0, r6
	bl	getenv
	ldr	r9, .LCPI0_7
	mov	r1, r0
.LPC0_7:
	add	r9, pc, r9
	mov	r0, r9
	bl	printf
	ldr	r0, .LCPI0_8
	mov	r2, #1
	ldr	r8, .LCPI0_9
.LPC0_8:
	add	r0, pc, r0
.LPC0_9:
	add	r8, pc, r8
	mov	r1, r8
	bl	setenv
	mov	r1, r0
	mov	r0, r4
	bl	printf
	ldr	r0, .LCPI0_10
.LPC0_10:
	add	r0, pc, r0
	bl	getenv
	clz	r0, r0
	lsr	r1, r0, #5
	mov	r0, r7
	bl	printf
	ldr	r4, .LCPI0_11
.LPC0_11:
	add	r4, pc, r4
	mov	r0, r4
	bl	putenv
	mov	r0, #70
	strb	r0, [r4, #4]
	ldr	r4, .LCPI0_12
.LPC0_12:
	add	r4, pc, r4
	mov	r0, r4
	bl	getenv
	mov	r1, r0
	mov	r0, r5
	bl	printf
	mov	r0, r6
	bl	unsetenv
	mov	r1, r0
	mov	r0, r7
	bl	printf
	mov	r0, r6
	bl	getenv
	clz	r0, r0
	lsr	r1, r0, #5
	mov	r0, r7
	bl	printf
	mov	r0, r4
	bl	getenv
	mov	r1, r0
	mov	r0, r9
	bl	printf
	mov	r0, #6
	mov	r1, #0
	bl	setlocale
	ldr	r5, .LCPI0_13
	mov	r1, r0
.LPC0_13:
	add	r5, pc, r5
	mov	r0, r5
	bl	printf
	ldr	r1, .LCPI0_14
	mov	r0, #6
.LPC0_14:
	add	r1, pc, r1
	bl	setlocale
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI0_15
.LPC0_15:
	add	r0, pc, r0
	bl	printf
	bl	classes
	ldr	r6, .LCPI0_16
	mov	r0, #0
.LPC0_16:
	add	r6, pc, r6
	mov	r1, r6
	bl	setlocale
	mov	r1, r0
	mov	r0, r5
	bl	printf
	mov	r0, #6
	mov	r1, #0
	bl	setlocale
	mov	r1, r0
	mov	r0, r9
	bl	printf
	bl	classes
	ldr	r1, .LCPI0_17
	mov	r0, #6
.LPC0_17:
	add	r1, pc, r1
	bl	setlocale
	ldr	r2, .LCPI0_18
	cmp	r0, #0
	ldr	r1, .LCPI0_19
	mov	r0, r5
.LPC0_18:
	add	r2, pc, r2
.LPC0_19:
	add	r1, pc, r1
	moveq	r1, r2
	bl	printf
	ldr	r4, .LCPI0_20
	mov	r0, #1
.LPC0_20:
	add	r4, pc, r4
	mov	r1, r4
	bl	setlocale
	mov	r1, r0
	mov	r0, r9
	bl	printf
	ldr	r7, .LCPI0_21
	mov	r1, r4
	mov	r2, #1
.LPC0_21:
	add	r7, pc, r7
	mov	r0, r7
	bl	setenv
	mov	r0, #6
	mov	r1, r8
	bl	setlocale
	mov	r1, r0
	mov	r0, r5
	bl	printf
	mov	r0, r7
	bl	unsetenv
	ldr	r0, .LCPI0_22
	mov	r1, r6
	mov	r2, #1
.LPC0_22:
	add	r0, pc, r0
	bl	setenv
	mov	r0, #6
	mov	r1, r8
	bl	setlocale
	mov	r1, r0
	mov	r0, r9
	bl	printf
	mov	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
	.p2align	2
@ %bb.1:
.LCPI0_0:
	.long	.L.str.13-(.LPC0_0+8)
.LCPI0_1:
	.long	.L.str.14-(.LPC0_1+8)
.LCPI0_2:
	.long	.L.str.12-(.LPC0_2+8)
.LCPI0_3:
	.long	.L.str.15-(.LPC0_3+8)
.LCPI0_4:
	.long	.L.str.17-(.LPC0_4+8)
.LCPI0_5:
	.long	.L.str.16-(.LPC0_5+8)
.LCPI0_6:
	.long	.L.str.18-(.LPC0_6+8)
.LCPI0_7:
	.long	.L.str.4-(.LPC0_7+8)
.LCPI0_8:
	.long	.L.str.19-(.LPC0_8+8)
.LCPI0_9:
	.long	.L.str.10-(.LPC0_9+8)
.LCPI0_10:
	.long	.L.str.20-(.LPC0_10+8)
.LCPI0_11:
	.long	environment.own-(.LPC0_11+8)
.LCPI0_12:
	.long	.L.str.21-(.LPC0_12+8)
.LCPI0_13:
	.long	.L.str-(.LPC0_13+8)
.LCPI0_14:
	.long	.L.str.2-(.LPC0_14+8)
.LCPI0_15:
	.long	.L.str.1-(.LPC0_15+8)
.LCPI0_16:
	.long	.L.str.3-(.LPC0_16+8)
.LCPI0_17:
	.long	.L.str.5-(.LPC0_17+8)
.LCPI0_18:
	.long	.L.str.7-(.LPC0_18+8)
.LCPI0_19:
	.long	.L.str.6-(.LPC0_19+8)
.LCPI0_20:
	.long	.L.str.8-(.LPC0_20+8)
.LCPI0_21:
	.long	.L.str.9-(.LPC0_21+8)
.LCPI0_22:
	.long	.L.str.11-(.LPC0_22+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function classes
	.type	classes,%function
	.code	32                              @ @classes
classes:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#44
	sub	sp, sp, #44
	mov	r9, #0
.LBB1_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, .LCPI1_0
.LPC1_0:
	add	r0, pc, r0
	ldr	r5, [r0, -r9, lsl #2]
	mov	r0, r5
	bl	iswalpha
	mov	r6, r0
	mov	r0, r5
	bl	iswupper
	str	r0, [sp, #40]                   @ 4-byte Spill
	mov	r0, r5
	bl	iswlower
	str	r0, [sp, #36]                   @ 4-byte Spill
	mov	r0, r5
	bl	iswalnum
	str	r0, [sp, #32]                   @ 4-byte Spill
	mov	r0, r5
	bl	iswdigit
	str	r0, [sp, #28]                   @ 4-byte Spill
	mov	r0, r5
	bl	iswspace
	str	r0, [sp, #24]                   @ 4-byte Spill
	mov	r0, r5
	bl	iswblank
	str	r0, [sp, #20]                   @ 4-byte Spill
	mov	r0, r5
	bl	iswcntrl
	str	r0, [sp, #16]                   @ 4-byte Spill
	mov	r0, r5
	bl	iswgraph
	str	r0, [sp, #12]                   @ 4-byte Spill
	mov	r0, r5
	bl	iswprint
	mov	r11, r0
	mov	r0, r5
	bl	iswpunct
	mov	r10, r0
	mov	r0, r5
	bl	iswxdigit
	mov	r8, r0
	mov	r0, r5
	bl	towupper
	mov	r7, r0
	mov	r0, r5
	bl	towlower
	mov	r4, r0
	mov	r0, r5
	bl	wcwidth
	mov	r1, r0
	str	r4, [sp]
	str	r1, [sp, #4]
	cmp	r6, #0
	ldr	r0, [sp, #40]                   @ 4-byte Reload
	movwne	r6, #1
	mov	r1, r5
	mov	r3, r7
	cmp	r0, #0
	ldr	r0, [sp, #36]                   @ 4-byte Reload
	orrne	r6, r6, #2
	cmp	r0, #0
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	orrne	r6, r6, #4
	cmp	r0, #0
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	orrne	r6, r6, #8
	cmp	r0, #0
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	orrne	r6, r6, #16
	cmp	r0, #0
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	orrne	r6, r6, #32
	cmp	r0, #0
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	orrne	r6, r6, #64
	cmp	r0, #0
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	orrne	r6, r6, #128
	cmp	r0, #0
	ldr	r0, .LCPI1_1
	orrne	r6, r6, #256
	cmp	r11, #0
	orrne	r6, r6, #512
	cmp	r10, #0
	orrne	r6, r6, #1024
	cmp	r8, #0
	orrne	r6, r6, #2048
.LPC1_1:
	add	r0, pc, r0
	mov	r2, r6
	bl	printf
	sub	r9, r9, #1
	cmn	r9, #50
	bne	.LBB1_1
@ %bb.2:
	ldr	r9, .LCPI1_2
	mov	r4, #0
	mov	r10, #31
	mov	r7, #0
.LPC1_2:
	add	r9, pc, r9
	mov	r5, #0
.LBB1_3:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, .LCPI1_3
	rsb	r11, r5, r5, lsl #5
	mov	r6, #3
.LPC1_3:
	add	r0, pc, r0
	mov	r5, r11
	umlal	r6, r5, r7, r10
	umull	r7, r8, r7, r10
	bl	wctype
	mov	r1, r0
	mov	r0, r4
	bl	iswctype
	cmp	r0, #0
	mov	r0, r9
	addeq	r5, r8, r11
	movne	r7, r6
	adds	r6, r7, #1
	adc	r8, r5, #0
	bl	wctype
	mov	r1, r0
	mov	r0, r4
	bl	iswctype
	cmp	r0, #0
	mov	r0, r4
	moveq	r8, r5
	moveq	r6, r7
	bl	towupper
	adds	r7, r6, r0
	add	r4, r4, #1
	adc	r5, r8, #0
	cmp	r4, #592
	bne	.LBB1_3
@ %bb.4:
	ldr	r0, .LCPI1_4
.LPC1_4:
	add	r0, pc, r0
	bl	wctype
	mov	r1, r0
	mov	r0, #97
	bl	iswctype
	mov	r1, r0
	ldr	r0, .LCPI1_5
	mov	r2, r7
	mov	r3, r5
.LPC1_5:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI1_6
	ldr	r1, .LCPI1_7
.LPC1_6:
	add	r0, pc, r0
.LPC1_7:
	add	r1, pc, r1
	bl	wcscasecmp
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI1_8
.LPC1_8:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI1_9
	mov	r1, #9
.LPC1_9:
	add	r0, pc, r0
	bl	wcswidth
	mov	r1, r0
	ldr	r0, .LCPI1_10
.LPC1_10:
	add	r0, pc, r0
	add	sp, sp, #44
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	b	printf
	.p2align	2
@ %bb.5:
.LCPI1_0:
	.long	picked-(.LPC1_0+8)
.LCPI1_1:
	.long	.L.str.22-(.LPC1_1+8)
.LCPI1_2:
	.long	.L.str.24-(.LPC1_2+8)
.LCPI1_3:
	.long	.L.str.23-(.LPC1_3+8)
.LCPI1_4:
	.long	.L.str.26-(.LPC1_4+8)
.LCPI1_5:
	.long	.L.str.25-(.LPC1_5+8)
.LCPI1_6:
	.long	.L.str.27-(.LPC1_6+8)
.LCPI1_7:
	.long	.L.str.28-(.LPC1_7+8)
.LCPI1_8:
	.long	.L.str.12-(.LPC1_8+8)
.LCPI1_9:
	.long	.L.str.29-(.LPC1_9+8)
.LCPI1_10:
	.long	.L.str.1-(.LPC1_10+8)
.Lfunc_end1:
	.size	classes, .Lfunc_end1-classes
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"%s"
	.size	.L.str, 3

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	" %d\n"
	.size	.L.str.1, 5

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"xx_XX"
	.size	.L.str.2, 6

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"C.UTF-8"
	.size	.L.str.3, 8

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	" %s\n"
	.size	.L.str.4, 5

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"C.utf8"
	.size	.L.str.5, 7

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"set"
	.size	.L.str.6, 4

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"not"
	.size	.L.str.7, 4

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"C"
	.size	.L.str.8, 2

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"LC_ALL"
	.size	.L.str.9, 7

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.zero	1
	.size	.L.str.10, 1

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"LANG"
	.size	.L.str.11, 5

	.type	environment.own,%object         @ @environment.own
	.data
environment.own:
	.asciz	"OWN=first"
	.size	environment.own, 10

	.type	.L.str.12,%object               @ @.str.12
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.12:
	.asciz	"%d"
	.size	.L.str.12, 3

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"LASM_A"
	.size	.L.str.13, 7

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"one"
	.size	.L.str.14, 4

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	" %s"
	.size	.L.str.15, 4

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	" %d"
	.size	.L.str.16, 4

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"two"
	.size	.L.str.17, 4

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"three"
	.size	.L.str.18, 6

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"a=b"
	.size	.L.str.19, 4

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"LASM"
	.size	.L.str.20, 5

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"OWN"
	.size	.L.str.21, 4

	.type	picked,%object                  @ @picked
	.section	.rodata,"a",%progbits
	.p2align	2, 0x0
picked:
	.long	0                               @ 0x0
	.long	9                               @ 0x9
	.long	32                              @ 0x20
	.long	48                              @ 0x30
	.long	65                              @ 0x41
	.long	122                             @ 0x7a
	.long	126                             @ 0x7e
	.long	127                             @ 0x7f
	.long	133                             @ 0x85
	.long	160                             @ 0xa0
	.long	170                             @ 0xaa
	.long	201                             @ 0xc9
	.long	223                             @ 0xdf
	.long	233                             @ 0xe9
	.long	255                             @ 0xff
	.long	304                             @ 0x130
	.long	305                             @ 0x131
	.long	376                             @ 0x178
	.long	452                             @ 0x1c4
	.long	453                             @ 0x1c5
	.long	454                             @ 0x1c6
	.long	768                             @ 0x300
	.long	913                             @ 0x391
	.long	962                             @ 0x3c2
	.long	969                             @ 0x3c9
	.long	1046                            @ 0x416
	.long	1078                            @ 0x436
	.long	1488                            @ 0x5d0
	.long	1632                            @ 0x660
	.long	4256                            @ 0x10a0
	.long	7838                            @ 0x1e9e
	.long	8199                            @ 0x2007
	.long	8201                            @ 0x2009
	.long	8232                            @ 0x2028
	.long	8364                            @ 0x20ac
	.long	8544                            @ 0x2160
	.long	11264                           @ 0x2c00
	.long	12288                           @ 0x3000
	.long	20013                           @ 0x4e2d
	.long	42570                           @ 0xa64a
	.long	44032                           @ 0xac00
	.long	57344                           @ 0xe000
	.long	65534                           @ 0xfffe
	.long	66560                           @ 0x10400
	.long	66600                           @ 0x10428
	.long	119808                          @ 0x1d400
	.long	125251                          @ 0x1e943
	.long	128512                          @ 0x1f600
	.long	131072                          @ 0x20000
	.long	1114112                         @ 0x110000
	.size	picked, 200

	.type	.L.str.22,%object               @ @.str.22
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.22:
	.asciz	"%x %x %x %x %d\n"
	.size	.L.str.22, 16

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	"upper"
	.size	.L.str.23, 6

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"punct"
	.size	.L.str.24, 6

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"%d %llx\n"
	.size	.L.str.25, 9

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.asciz	"none"
	.size	.L.str.26, 5

	.type	.L.str.27,%object               @ @.str.27
	.section	.rodata.str4.4,"aMS",%progbits,4
	.p2align	2, 0x0
.L.str.27:
	.long	201                             @ 0xc9
	.long	84                              @ 0x54
	.long	201                             @ 0xc9
	.long	0                               @ 0x0
	.size	.L.str.27, 16

	.type	.L.str.28,%object               @ @.str.28
	.p2align	2, 0x0
.L.str.28:
	.long	233                             @ 0xe9
	.long	116                             @ 0x74
	.long	233                             @ 0xe9
	.long	0                               @ 0x0
	.size	.L.str.28, 16

	.type	.L.str.29,%object               @ @.str.29
	.p2align	2, 0x0
.L.str.29:
	.long	97                              @ 0x61
	.long	20013                           @ 0x4e2d
	.long	101                             @ 0x65
	.long	769                             @ 0x301
	.long	0                               @ 0x0
	.size	.L.str.29, 20

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym environment.own
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

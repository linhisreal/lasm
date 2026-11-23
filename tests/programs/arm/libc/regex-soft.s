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
	.file	"regex.c"
	.globl	try                             @ -- Begin function try
	.p2align	2
	.type	try,%function
	.code	32                              @ @try
try:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	.pad	#80
	sub	sp, sp, #80
	mov	r4, r0
	mov	r6, r1
	add	r0, sp, #48
	mov	r8, r2
	mov	r1, r4
	mov	r2, r6
	mov	r5, r3
	bl	regcomp
	mov	r7, r0
	ldr	r0, .LCPI0_0
	mov	r1, r4
	mov	r2, r6
.LPC0_0:
	add	r0, pc, r0
	bl	printf
	cmp	r7, #0
	beq	.LBB0_2
@ %bb.1:
	add	r4, sp, #8
	add	r1, sp, #48
	mov	r0, r7
	mov	r3, #24
	mov	r2, r4
	bl	regerror
	mov	r2, r0
	ldr	r0, .LCPI0_1
	mov	r1, r7
	mov	r3, r4
.LPC0_1:
	add	r0, pc, r0
	bl	printf
	add	sp, sp, #80
	pop	{r4, r5, r6, r7, r8, pc}
.LBB0_2:
	tst	r5, #4
	beq	.LBB0_4
@ %bb.3:
	mov	r0, #2
	str	r0, [sp, #8]
	mov	r0, r8
	bl	strlen
	sub	r0, r0, #1
	str	r0, [sp, #12]
.LBB0_4:
	str	r5, [sp]
	ands	r5, r6, #8
	mov	r2, #0
	add	r0, sp, #48
	add	r3, sp, #8
	movweq	r2, #5
	mov	r1, r8
	bl	regexec
	mov	r4, r0
	ldr	r1, [sp, #72]
	ldr	r0, .LCPI0_2
	mov	r2, r8
	mov	r3, r4
.LPC0_2:
	add	r0, pc, r0
	bl	printf
	orrs	r0, r4, r5
	bne	.LBB0_15
@ %bb.5:
	ldr	r2, [sp, #8]
	cmp	r2, #0
	bmi	.LBB0_7
@ %bb.6:
	ldr	r3, [sp, #12]
	mov	r1, #0
	ldr	r0, .LCPI0_3
.LPC0_3:
	add	r0, pc, r0
	bl	printf
.LBB0_7:
	ldr	r2, [sp, #16]
	cmp	r2, #0
	bmi	.LBB0_9
@ %bb.8:
	ldr	r3, [sp, #20]
	mov	r1, #1
	ldr	r0, .LCPI0_4
.LPC0_4:
	add	r0, pc, r0
	bl	printf
.LBB0_9:
	ldr	r2, [sp, #24]
	cmp	r2, #0
	bmi	.LBB0_11
@ %bb.10:
	ldr	r3, [sp, #28]
	mov	r1, #2
	ldr	r0, .LCPI0_5
.LPC0_5:
	add	r0, pc, r0
	bl	printf
.LBB0_11:
	ldr	r2, [sp, #32]
	cmp	r2, #0
	bmi	.LBB0_13
@ %bb.12:
	ldr	r3, [sp, #36]
	mov	r1, #3
	ldr	r0, .LCPI0_6
.LPC0_6:
	add	r0, pc, r0
	bl	printf
.LBB0_13:
	ldr	r2, [sp, #40]
	cmp	r2, #0
	bmi	.LBB0_15
@ %bb.14:
	ldr	r3, [sp, #44]
	mov	r1, #4
	ldr	r0, .LCPI0_7
.LPC0_7:
	add	r0, pc, r0
	bl	printf
.LBB0_15:
	mov	r0, #10
	bl	putchar
	add	r0, sp, #48
	bl	regfree
	add	sp, sp, #80
	pop	{r4, r5, r6, r7, r8, pc}
	.p2align	2
@ %bb.16:
.LCPI0_0:
	.long	.L.str-(.LPC0_0+8)
.LCPI0_1:
	.long	.L.str.1-(.LPC0_1+8)
.LCPI0_2:
	.long	.L.str.2-(.LPC0_2+8)
.LCPI0_3:
	.long	.L.str.3-(.LPC0_3+8)
.LCPI0_4:
	.long	.L.str.3-(.LPC0_4+8)
.LCPI0_5:
	.long	.L.str.3-(.LPC0_5+8)
.LCPI0_6:
	.long	.L.str.3-(.LPC0_6+8)
.LCPI0_7:
	.long	.L.str.3-(.LPC0_7+8)
.Lfunc_end0:
	.size	try, .Lfunc_end0-try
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
	ldr	r5, .LCPI1_0
	mov	r4, #0
.LPC1_0:
	add	r5, pc, r5
.LBB1_1:                                @ =>This Inner Loop Header: Depth=1
	mov	r1, r5
	mov	r3, #0
	ldr	r0, [r1, -r4, lsl #3]!
	ldr	r2, [r1, #4]
	mov	r1, #1
	bl	try
	sub	r4, r4, #1
	cmn	r4, #30
	bne	.LBB1_1
@ %bb.2:
	ldr	r0, .LCPI1_1
	mov	r1, #0
	ldr	r2, .LCPI1_2
	mov	r3, #0
.LPC1_1:
	add	r0, pc, r0
.LPC1_2:
	add	r2, pc, r2
	bl	try
	ldr	r0, .LCPI1_3
	mov	r1, #0
	ldr	r2, .LCPI1_4
	mov	r3, #0
.LPC1_3:
	add	r0, pc, r0
.LPC1_4:
	add	r2, pc, r2
	bl	try
	ldr	r0, .LCPI1_5
	mov	r1, #0
	ldr	r2, .LCPI1_6
	mov	r3, #0
.LPC1_5:
	add	r0, pc, r0
.LPC1_6:
	add	r2, pc, r2
	bl	try
	ldr	r0, .LCPI1_7
	mov	r1, #0
	ldr	r2, .LCPI1_8
	mov	r3, #0
.LPC1_7:
	add	r0, pc, r0
.LPC1_8:
	add	r2, pc, r2
	bl	try
	ldr	r0, .LCPI1_9
	mov	r1, #0
	ldr	r2, .LCPI1_10
	mov	r3, #0
.LPC1_9:
	add	r0, pc, r0
.LPC1_10:
	add	r2, pc, r2
	bl	try
	ldr	r0, .LCPI1_11
	mov	r1, #3
	ldr	r2, .LCPI1_12
	mov	r3, #0
.LPC1_11:
	add	r0, pc, r0
.LPC1_12:
	add	r2, pc, r2
	bl	try
	ldr	r0, .LCPI1_13
	mov	r1, #5
	ldr	r2, .LCPI1_14
	mov	r3, #0
.LPC1_13:
	add	r0, pc, r0
.LPC1_14:
	add	r2, pc, r2
	bl	try
	ldr	r0, .LCPI1_15
	mov	r1, #5
	ldr	r2, .LCPI1_16
	mov	r3, #0
.LPC1_15:
	add	r0, pc, r0
.LPC1_16:
	add	r2, pc, r2
	bl	try
	ldr	r0, .LCPI1_17
	mov	r1, #9
	ldr	r4, .LCPI1_18
	mov	r3, #0
.LPC1_17:
	add	r0, pc, r0
.LPC1_18:
	add	r4, pc, r4
	mov	r2, r4
	bl	try
	ldr	r0, .LCPI1_19
	mov	r1, #1
	mov	r2, r4
	mov	r3, #1
.LPC1_19:
	add	r0, pc, r0
	bl	try
	ldr	r0, .LCPI1_20
	mov	r1, #1
	mov	r2, r4
	mov	r3, #2
.LPC1_20:
	add	r0, pc, r0
	bl	try
	ldr	r0, .LCPI1_21
	mov	r1, #1
	ldr	r2, .LCPI1_22
	mov	r3, #4
.LPC1_21:
	add	r0, pc, r0
.LPC1_22:
	add	r2, pc, r2
	bl	try
	ldr	r0, .LCPI1_23
	mov	r1, #1
	ldr	r2, .LCPI1_24
	mov	r3, #0
.LPC1_23:
	add	r0, pc, r0
.LPC1_24:
	add	r2, pc, r2
	bl	try
	ldr	r4, .LCPI1_25
	mov	r1, #1
	ldr	r5, .LCPI1_26
	mov	r3, #0
.LPC1_25:
	add	r4, pc, r4
.LPC1_26:
	add	r5, pc, r5
	mov	r0, r4
	mov	r2, r5
	bl	try
	ldr	r1, .LCPI1_27
	mov	r0, #6
.LPC1_27:
	add	r1, pc, r1
	bl	setlocale
	mov	r0, r4
	mov	r1, #1
	mov	r2, r5
	mov	r3, #0
	bl	try
	ldr	r0, .LCPI1_28
	mov	r1, #1
	ldr	r2, .LCPI1_29
	mov	r3, #0
.LPC1_28:
	add	r0, pc, r0
.LPC1_29:
	add	r2, pc, r2
	bl	try
	ldr	r0, .LCPI1_30
	mov	r1, #3
	ldr	r2, .LCPI1_31
	mov	r3, #0
.LPC1_30:
	add	r0, pc, r0
.LPC1_31:
	add	r2, pc, r2
	bl	try
	mov	r0, #0
	pop	{r4, r5, r11, pc}
	.p2align	2
@ %bb.3:
.LCPI1_0:
	.long	.L__const.main.cases-(.LPC1_0+8)
.LCPI1_1:
	.long	.L.str.53-(.LPC1_1+8)
.LCPI1_2:
	.long	.L.str.54-(.LPC1_2+8)
.LCPI1_3:
	.long	.L.str.55-(.LPC1_3+8)
.LCPI1_4:
	.long	.L.str.56-(.LPC1_4+8)
.LCPI1_5:
	.long	.L.str.57-(.LPC1_5+8)
.LCPI1_6:
	.long	.L.str.58-(.LPC1_6+8)
.LCPI1_7:
	.long	.L.str.59-(.LPC1_7+8)
.LCPI1_8:
	.long	.L.str.60-(.LPC1_8+8)
.LCPI1_9:
	.long	.L.str.61-(.LPC1_9+8)
.LCPI1_10:
	.long	.L.str.4-(.LPC1_10+8)
.LCPI1_11:
	.long	.L.str.62-(.LPC1_11+8)
.LCPI1_12:
	.long	.L.str.63-(.LPC1_12+8)
.LCPI1_13:
	.long	.L.str.64-(.LPC1_13+8)
.LCPI1_14:
	.long	.L.str.65-(.LPC1_14+8)
.LCPI1_15:
	.long	.L.str.66-(.LPC1_15+8)
.LCPI1_16:
	.long	.L.str.67-(.LPC1_16+8)
.LCPI1_17:
	.long	.L.str.68-(.LPC1_17+8)
.LCPI1_18:
	.long	.L.str.5-(.LPC1_18+8)
.LCPI1_19:
	.long	.L.str.69-(.LPC1_19+8)
.LCPI1_20:
	.long	.L.str.70-(.LPC1_20+8)
.LCPI1_21:
	.long	.L.str.71-(.LPC1_21+8)
.LCPI1_22:
	.long	.L.str.72-(.LPC1_22+8)
.LCPI1_23:
	.long	.L.str.73-(.LPC1_23+8)
.LCPI1_24:
	.long	.L.str.74-(.LPC1_24+8)
.LCPI1_25:
	.long	.L.str.75-(.LPC1_25+8)
.LCPI1_26:
	.long	.L.str.76-(.LPC1_26+8)
.LCPI1_27:
	.long	.L.str.77-(.LPC1_27+8)
.LCPI1_28:
	.long	.L.str.78-(.LPC1_28+8)
.LCPI1_29:
	.long	.L.str.79-(.LPC1_29+8)
.LCPI1_30:
	.long	.L.str.80-(.LPC1_30+8)
.LCPI1_31:
	.long	.L.str.81-(.LPC1_31+8)
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"/%s/ %d"
	.size	.L.str, 8

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	" error %d %d %s\n"
	.size	.L.str.1, 17

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	" (%d) '%s' %d"
	.size	.L.str.2, 14

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	" %d:%d-%d"
	.size	.L.str.3, 10

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.zero	1
	.size	.L.str.4, 1

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"abc"
	.size	.L.str.5, 4

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"xxabcabc"
	.size	.L.str.6, 9

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"a*b"
	.size	.L.str.7, 4

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"caaab"
	.size	.L.str.8, 6

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"(a|ab)(c|bcd)(d*)"
	.size	.L.str.9, 18

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"abcd"
	.size	.L.str.10, 5

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"(a*)*"
	.size	.L.str.11, 6

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"aab"
	.size	.L.str.12, 4

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"(a*)+"
	.size	.L.str.13, 6

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"b"
	.size	.L.str.14, 2

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"x{2,3}"
	.size	.L.str.15, 7

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"axxxxb"
	.size	.L.str.16, 7

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"(foo|foobar|bar)+"
	.size	.L.str.17, 18

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"a foobarfoo"
	.size	.L.str.18, 12

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"^[^@]+@[^@]+\\.com$"
	.size	.L.str.19, 19

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"me@there.com"
	.size	.L.str.20, 13

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"([0-9]+)-([0-9]+)"
	.size	.L.str.21, 18

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"tel 555-1234"
	.size	.L.str.22, 13

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	"[[:space:]]+$"
	.size	.L.str.23, 14

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"ends  "
	.size	.L.str.24, 7

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"(a)|(b)"
	.size	.L.str.25, 8

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.asciz	"\\bword\\b"
	.size	.L.str.26, 9

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	"a word."
	.size	.L.str.27, 8

	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	"([a-c]+)\\1"
	.size	.L.str.28, 11

	.type	.L.str.29,%object               @ @.str.29
.L.str.29:
	.asciz	"xabcabc"
	.size	.L.str.29, 8

	.type	.L.str.30,%object               @ @.str.30
.L.str.30:
	.asciz	"()"
	.size	.L.str.30, 3

	.type	.L.str.31,%object               @ @.str.31
.L.str.31:
	.asciz	"z"
	.size	.L.str.31, 2

	.type	.L.str.32,%object               @ @.str.32
.L.str.32:
	.asciz	"a{0}b"
	.size	.L.str.32, 6

	.type	.L.str.33,%object               @ @.str.33
.L.str.33:
	.asciz	"ab"
	.size	.L.str.33, 3

	.type	.L.str.34,%object               @ @.str.34
.L.str.34:
	.asciz	"[]a-]+"
	.size	.L.str.34, 7

	.type	.L.str.35,%object               @ @.str.35
.L.str.35:
	.asciz	"x]-a"
	.size	.L.str.35, 5

	.type	.L.str.36,%object               @ @.str.36
.L.str.36:
	.asciz	"(((a)b)?c)*"
	.size	.L.str.36, 12

	.type	.L.str.37,%object               @ @.str.37
.L.str.37:
	.asciz	"abcc"
	.size	.L.str.37, 5

	.type	.L.str.38,%object               @ @.str.38
.L.str.38:
	.asciz	".*"
	.size	.L.str.38, 3

	.type	.L.str.39,%object               @ @.str.39
.L.str.39:
	.asciz	"all\nof it"
	.size	.L.str.39, 10

	.type	.L.str.40,%object               @ @.str.40
.L.str.40:
	.asciz	"(a?){3}b"
	.size	.L.str.40, 9

	.type	.L.str.41,%object               @ @.str.41
.L.str.41:
	.asciz	"((a|b)*c)*d"
	.size	.L.str.41, 12

	.type	.L.str.42,%object               @ @.str.42
.L.str.42:
	.asciz	"abcacd"
	.size	.L.str.42, 7

	.type	.L.str.43,%object               @ @.str.43
.L.str.43:
	.asciz	"("
	.size	.L.str.43, 2

	.type	.L.str.44,%object               @ @.str.44
.L.str.44:
	.asciz	"a)"
	.size	.L.str.44, 3

	.type	.L.str.45,%object               @ @.str.45
.L.str.45:
	.asciz	"[a"
	.size	.L.str.45, 3

	.type	.L.str.46,%object               @ @.str.46
.L.str.46:
	.asciz	"a{2"
	.size	.L.str.46, 4

	.type	.L.str.47,%object               @ @.str.47
.L.str.47:
	.asciz	"*a"
	.size	.L.str.47, 3

	.type	.L.str.48,%object               @ @.str.48
.L.str.48:
	.asciz	"[[:none:]]"
	.size	.L.str.48, 11

	.type	.L.str.49,%object               @ @.str.49
.L.str.49:
	.asciz	"\\"
	.size	.L.str.49, 2

	.type	.L.str.50,%object               @ @.str.50
.L.str.50:
	.asciz	"[b-a]"
	.size	.L.str.50, 6

	.type	.L.str.51,%object               @ @.str.51
.L.str.51:
	.asciz	"a{3,2}"
	.size	.L.str.51, 7

	.type	.L.str.52,%object               @ @.str.52
.L.str.52:
	.asciz	"(a)\\2"
	.size	.L.str.52, 6

	.type	.L__const.main.cases,%object    @ @__const.main.cases
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
.L__const.main.cases:
	.long	.L.str.5
	.long	.L.str.6
	.long	.L.str.7
	.long	.L.str.8
	.long	.L.str.9
	.long	.L.str.10
	.long	.L.str.11
	.long	.L.str.12
	.long	.L.str.13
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
	.long	.L.str.14
	.long	.L.str.26
	.long	.L.str.27
	.long	.L.str.28
	.long	.L.str.29
	.long	.L.str.30
	.long	.L.str.31
	.long	.L.str.32
	.long	.L.str.33
	.long	.L.str.34
	.long	.L.str.35
	.long	.L.str.36
	.long	.L.str.37
	.long	.L.str.38
	.long	.L.str.39
	.long	.L.str.40
	.long	.L.str.12
	.long	.L.str.41
	.long	.L.str.42
	.long	.L.str.43
	.long	.L.str.4
	.long	.L.str.44
	.long	.L.str.44
	.long	.L.str.45
	.long	.L.str.4
	.long	.L.str.46
	.long	.L.str.4
	.long	.L.str.47
	.long	.L.str.4
	.long	.L.str.48
	.long	.L.str.4
	.long	.L.str.49
	.long	.L.str.4
	.long	.L.str.50
	.long	.L.str.4
	.long	.L.str.51
	.long	.L.str.4
	.long	.L.str.52
	.long	.L.str.4
	.size	.L__const.main.cases, 240

	.type	.L.str.53,%object               @ @.str.53
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.53:
	.asciz	"\\(a\\+\\)b\\|c"
	.size	.L.str.53, 12

	.type	.L.str.54,%object               @ @.str.54
.L.str.54:
	.asciz	"xaab"
	.size	.L.str.54, 5

	.type	.L.str.55,%object               @ @.str.55
.L.str.55:
	.asciz	"*a\\{1,2\\}"
	.size	.L.str.55, 10

	.type	.L.str.56,%object               @ @.str.56
.L.str.56:
	.asciz	"x*aaa"
	.size	.L.str.56, 6

	.type	.L.str.57,%object               @ @.str.57
.L.str.57:
	.asciz	"a+(b)"
	.size	.L.str.57, 6

	.type	.L.str.58,%object               @ @.str.58
.L.str.58:
	.asciz	"aa+(b)"
	.size	.L.str.58, 7

	.type	.L.str.59,%object               @ @.str.59
.L.str.59:
	.asciz	"x\\(^a\\|b$\\)"
	.size	.L.str.59, 12

	.type	.L.str.60,%object               @ @.str.60
.L.str.60:
	.asciz	"xb"
	.size	.L.str.60, 3

	.type	.L.str.61,%object               @ @.str.61
.L.str.61:
	.asciz	"\\(x"
	.size	.L.str.61, 4

	.type	.L.str.62,%object               @ @.str.62
.L.str.62:
	.asciz	"HeLLo [w-z]+"
	.size	.L.str.62, 13

	.type	.L.str.63,%object               @ @.str.63
.L.str.63:
	.asciz	"say HEllO WYz"
	.size	.L.str.63, 14

	.type	.L.str.64,%object               @ @.str.64
.L.str.64:
	.asciz	"^b.*$"
	.size	.L.str.64, 6

	.type	.L.str.65,%object               @ @.str.65
.L.str.65:
	.asciz	"abc\nbcd\nb"
	.size	.L.str.65, 10

	.type	.L.str.66,%object               @ @.str.66
.L.str.66:
	.asciz	"b.c"
	.size	.L.str.66, 4

	.type	.L.str.67,%object               @ @.str.67
.L.str.67:
	.asciz	"b\nc bxc"
	.size	.L.str.67, 8

	.type	.L.str.68,%object               @ @.str.68
.L.str.68:
	.asciz	"(b)"
	.size	.L.str.68, 4

	.type	.L.str.69,%object               @ @.str.69
.L.str.69:
	.asciz	"^a"
	.size	.L.str.69, 3

	.type	.L.str.70,%object               @ @.str.70
.L.str.70:
	.asciz	"c$"
	.size	.L.str.70, 3

	.type	.L.str.71,%object               @ @.str.71
.L.str.71:
	.asciz	"b*"
	.size	.L.str.71, 3

	.type	.L.str.72,%object               @ @.str.72
.L.str.72:
	.asciz	"abbbbb"
	.size	.L.str.72, 7

	.type	.L.str.73,%object               @ @.str.73
.L.str.73:
	.asciz	"(x+x+)+y"
	.size	.L.str.73, 9

	.type	.L.str.74,%object               @ @.str.74
.L.str.74:
	.asciz	"xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"
	.size	.L.str.74, 41

	.type	.L.str.75,%object               @ @.str.75
.L.str.75:
	.asciz	"^.\303\251"
	.size	.L.str.75, 5

	.type	.L.str.76,%object               @ @.str.76
.L.str.76:
	.asciz	"\303\251\303\251"
	.size	.L.str.76, 5

	.type	.L.str.77,%object               @ @.str.77
.L.str.77:
	.asciz	"C.UTF-8"
	.size	.L.str.77, 8

	.type	.L.str.78,%object               @ @.str.78
.L.str.78:
	.asciz	"[^\303\251]+"
	.size	.L.str.78, 7

	.type	.L.str.79,%object               @ @.str.79
.L.str.79:
	.asciz	"\303\251ab\303\274"
	.size	.L.str.79, 7

	.type	.L.str.80,%object               @ @.str.80
.L.str.80:
	.asciz	"\303\211\\w"
	.size	.L.str.80, 5

	.type	.L.str.81,%object               @ @.str.81
.L.str.81:
	.asciz	"a\303\251\303\274"
	.size	.L.str.81, 6

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

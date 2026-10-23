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
	.file	"scan.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#108
	sub	sp, sp, #108
	ldr	r11, .LCPI0_0
	add	r10, sp, #72
	ldr	r7, .LCPI0_1
	mov	r9, #0
.LPC0_0:
	add	r11, pc, r11
.LPC0_1:
	add	r7, pc, r7
	b	.LBB0_3
.LBB0_1:                                @   in Loop: Header=BB0_3 Depth=1
	mov	r0, r6
	mov	r1, #0
	bl	strtold
	mov	r2, r0
	ldr	r0, .LCPI0_4
	mov	r3, r1
.LPC0_4:
	add	r0, pc, r0
	bl	printf
.LBB0_2:                                @   in Loop: Header=BB0_3 Depth=1
	sub	r9, r9, #1
	cmn	r9, #29
	beq	.LBB0_7
.LBB0_3:                                @ =>This Inner Loop Header: Depth=1
	bl	__errno_location
	mov	r1, #0
	str	r1, [r0]
	mov	r1, r10
	ldr	r0, .LCPI0_2
.LPC0_2:
	add	r0, pc, r0
	ldr	r6, [r0, -r9, lsl #2]
	mov	r0, r6
	bl	strtod
	mov	r4, r0
	mov	r5, r1
	bl	__errno_location
	ldr	r8, [r0]
	mov	r0, r11
	ldr	r1, [sp, #72]
	sub	r2, r1, r6
	mov	r1, r6
	mov	r3, r8
	bl	printf
	mov	r0, r4
	mov	r1, r5
	mov	r2, r4
	mov	r3, r5
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_6
@ %bb.4:                                @   in Loop: Header=BB0_3 Depth=1
	mov	r0, r6
	mov	r1, #0
	bl	strtof
	bl	__aeabi_f2d
	str	r0, [sp, #8]
	mov	r0, r7
	mov	r2, r4
	mov	r3, r5
	stm	sp, {r4, r5}
	str	r1, [sp, #12]
	bl	printf
	cmp	r8, #0
	beq	.LBB0_1
@ %bb.5:                                @   in Loop: Header=BB0_3 Depth=1
	mov	r0, #10
	bl	putchar
	b	.LBB0_2
.LBB0_6:                                @   in Loop: Header=BB0_3 Depth=1
	ldr	r0, .LCPI0_3
.LPC0_3:
	add	r0, pc, r0
	bl	puts
	b	.LBB0_2
.LBB0_7:
	ldr	r0, .LCPI0_5
.LPC0_5:
	add	r0, pc, r0
	bl	atof
	mov	r2, r0
	ldr	r0, .LCPI0_6
	mov	r3, r1
.LPC0_6:
	add	r0, pc, r0
	bl	printf
	mov	r8, #0
	add	r0, sp, #96
	str	r8, [sp, #104]
	add	r7, sp, #104
	str	r8, [sp, #100]
	add	r5, sp, #100
	str	r8, [sp, #96]
	mov	r2, r7
	str	r8, [sp, #84]
	mov	r3, r5
	str	r8, [sp, #80]
	str	r8, [sp, #76]
	str	r8, [sp, #72]
	str	r8, [sp, #68]
	str	r8, [sp, #64]
	str	r8, [sp, #60]
	str	r8, [sp, #56]
	str	r0, [sp]
	ldr	r0, .LCPI0_7
	ldr	r1, .LCPI0_8
.LPC0_7:
	add	r0, pc, r0
.LPC0_8:
	add	r1, pc, r1
	bl	sscanf
	ldr	r4, .LCPI0_9
	mov	r1, r0
.LPC0_9:
	add	r4, pc, r4
	mov	r0, r4
	bl	printf
	ldr	r1, [sp, #104]
	ldr	r2, [sp, #100]
	ldr	r3, [sp, #96]
	ldr	r0, .LCPI0_10
.LPC0_10:
	add	r0, pc, r0
	bl	printf
	add	r0, sp, #92
	add	r9, sp, #56
	add	r1, sp, #36
	str	r1, [sp]
	stmib	sp, {r0, r9}
	add	r10, sp, #72
	mov	r3, r7
	ldr	r0, .LCPI0_11
	mov	r2, r10
	ldr	r1, .LCPI0_12
.LPC0_11:
	add	r0, pc, r0
.LPC0_12:
	add	r1, pc, r1
	bl	sscanf
	mov	r1, r0
	mov	r0, r4
	bl	printf
	ldr	r0, [sp, #36]
	bl	__aeabi_f2d
	ldr	r3, [sp, #92]
	stm	sp, {r0, r1, r3, r9}
	mov	r1, r10
	ldr	r2, [sp, #104]
	ldr	r0, .LCPI0_13
.LPC0_13:
	add	r0, pc, r0
	bl	printf
	add	r0, sp, #48
	add	r1, sp, #53
	add	r2, sp, #54
	str	r2, [sp]
	str	r1, [sp, #4]
	mov	r2, r7
	str	r0, [sp, #8]
	mov	r3, r5
	ldr	r0, .LCPI0_14
	ldr	r1, .LCPI0_15
.LPC0_14:
	add	r0, pc, r0
.LPC0_15:
	add	r1, pc, r1
	bl	sscanf
	mov	r1, r0
	mov	r0, r4
	bl	printf
	ldrsb	r0, [sp, #53]
	ldr	r5, [sp, #48]
	stm	sp, {r0, r5}
	ldr	r1, [sp, #104]
	ldr	r2, [sp, #100]
	ldrsh	r3, [sp, #54]
	ldr	r0, .LCPI0_16
.LPC0_16:
	add	r0, pc, r0
	bl	printf
	add	r0, sp, #16
	str	r0, [sp]
	ldr	r0, .LCPI0_17
	add	r11, sp, #24
	ldr	r1, .LCPI0_18
	add	r2, sp, #40
.LPC0_17:
	add	r0, pc, r0
	mov	r3, r11
.LPC0_18:
	add	r1, pc, r1
	bl	sscanf
	mov	r1, r0
	mov	r0, r4
	bl	printf
	ldr	r0, [sp, #24]
	ldr	r5, [sp, #20]
	ldr	r1, [sp, #28]
	ldr	r6, [sp, #16]
	stm	sp, {r0, r1, r6}
	str	r5, [sp, #12]
	ldr	r2, [sp, #40]
	ldr	r3, [sp, #44]
	ldr	r0, .LCPI0_19
.LPC0_19:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_20
	mov	r1, r4
	mov	r2, r7
.LPC0_20:
	add	r0, pc, r0
	bl	sscanf
	mov	r6, r0
	ldr	r0, .LCPI0_21
	mov	r1, r4
	mov	r2, r7
.LPC0_21:
	add	r0, pc, r0
	bl	sscanf
	mov	r5, r0
	ldr	r0, .LCPI0_22
	ldr	r1, .LCPI0_23
	add	r3, sp, #100
.LPC0_22:
	add	r0, pc, r0
	mov	r2, r7
.LPC0_23:
	add	r1, pc, r1
	bl	sscanf
	mov	r7, r0
	ldr	r0, .LCPI0_24
	ldr	r1, .LCPI0_25
	mov	r2, r11
.LPC0_24:
	add	r0, pc, r0
.LPC0_25:
	add	r1, pc, r1
	bl	sscanf
	str	r0, [sp]
	mov	r1, r6
	ldr	r0, .LCPI0_26
	mov	r2, r5
	mov	r3, r7
.LPC0_26:
	add	r0, pc, r0
	bl	printf
	strb	r8, [sp, #75]
	mov	r2, r10
	ldr	r0, .LCPI0_27
	ldr	r1, .LCPI0_28
.LPC0_27:
	add	r0, pc, r0
.LPC0_28:
	add	r1, pc, r1
	bl	sscanf
	mov	r1, r0
	mov	r0, r4
	bl	printf
	ldr	r0, .LCPI0_29
	mov	r1, r10
.LPC0_29:
	add	r0, pc, r0
	bl	printf
	add	r5, r9, #8
	str	r5, [sp]
	ldr	r0, .LCPI0_30
	mov	r2, r10
	ldr	r1, .LCPI0_31
	mov	r3, r9
.LPC0_30:
	add	r0, pc, r0
.LPC0_31:
	add	r1, pc, r1
	bl	sscanf
	mov	r1, r0
	mov	r0, r4
	bl	printf
	ldr	r0, .LCPI0_32
	mov	r1, r10
	mov	r2, r9
	mov	r3, r5
.LPC0_32:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	add	sp, sp, #108
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.8:
.LCPI0_0:
	.long	.L.str-(.LPC0_0+8)
.LCPI0_1:
	.long	.L.str.2-(.LPC0_1+8)
.LCPI0_2:
	.long	numbers-(.LPC0_2+8)
.LCPI0_3:
	.long	.L.str.1-(.LPC0_3+8)
.LCPI0_4:
	.long	.L.str.4-(.LPC0_4+8)
.LCPI0_5:
	.long	.L.str.6-(.LPC0_5+8)
.LCPI0_6:
	.long	.L.str.5-(.LPC0_6+8)
.LCPI0_7:
	.long	.L.str.8-(.LPC0_7+8)
.LCPI0_8:
	.long	.L.str.9-(.LPC0_8+8)
.LCPI0_9:
	.long	.L.str.7-(.LPC0_9+8)
.LCPI0_10:
	.long	.L.str.10-(.LPC0_10+8)
.LCPI0_11:
	.long	.L.str.11-(.LPC0_11+8)
.LCPI0_12:
	.long	.L.str.12-(.LPC0_12+8)
.LCPI0_13:
	.long	.L.str.13-(.LPC0_13+8)
.LCPI0_14:
	.long	.L.str.14-(.LPC0_14+8)
.LCPI0_15:
	.long	.L.str.15-(.LPC0_15+8)
.LCPI0_16:
	.long	.L.str.16-(.LPC0_16+8)
.LCPI0_17:
	.long	.L.str.17-(.LPC0_17+8)
.LCPI0_18:
	.long	.L.str.18-(.LPC0_18+8)
.LCPI0_19:
	.long	.L.str.19-(.LPC0_19+8)
.LCPI0_20:
	.long	.L.str.3-(.LPC0_20+8)
.LCPI0_21:
	.long	.L.str.21-(.LPC0_21+8)
.LCPI0_22:
	.long	.L.str.22-(.LPC0_22+8)
.LCPI0_23:
	.long	.L.str.23-(.LPC0_23+8)
.LCPI0_24:
	.long	.L.str.24-(.LPC0_24+8)
.LCPI0_25:
	.long	.L.str.25-(.LPC0_25+8)
.LCPI0_26:
	.long	.L.str.20-(.LPC0_26+8)
.LCPI0_27:
	.long	.L.str.26-(.LPC0_27+8)
.LCPI0_28:
	.long	.L.str.27-(.LPC0_28+8)
.LCPI0_29:
	.long	.L.str.28-(.LPC0_29+8)
.LCPI0_30:
	.long	.L.str.29-(.LPC0_30+8)
.LCPI0_31:
	.long	.L.str.30-(.LPC0_31+8)
.LCPI0_32:
	.long	.L.str.31-(.LPC0_32+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	numbers,%object                 @ @numbers
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
numbers:
	.long	.L.str.32
	.long	.L.str.33
	.long	.L.str.34
	.long	.L.str.24
	.long	.L.str.35
	.long	.L.str.36
	.long	.L.str.37
	.long	.L.str.38
	.long	.L.str.39
	.long	.L.str.40
	.long	.L.str.41
	.long	.L.str.42
	.long	.L.str.43
	.long	.L.str.44
	.long	.L.str.45
	.long	.L.str.46
	.long	.L.str.47
	.long	.L.str.48
	.long	.L.str.49
	.long	.L.str.50
	.long	.L.str.51
	.long	.L.str.52
	.long	.L.str.53
	.long	.L.str.54
	.long	.L.str.55
	.long	.L.str.56
	.long	.L.str.57
	.long	.L.str.58
	.long	.L.str.59
	.size	numbers, 116

	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"%s: %d %d"
	.size	.L.str, 10

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	" nan"
	.size	.L.str.1, 5

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	" %.17g %a %.9g"
	.size	.L.str.2, 15

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.zero	1
	.size	.L.str.3, 1

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	" %.15Lg\n"
	.size	.L.str.4, 9

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"%g\n"
	.size	.L.str.5, 4

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"-12.75abc"
	.size	.L.str.6, 10

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"%d"
	.size	.L.str.7, 3

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"12, -34 0x1f"
	.size	.L.str.8, 13

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"%d, %d %i"
	.size	.L.str.9, 10

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	" %d %d %d\n"
	.size	.L.str.10, 11

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"part-07: 98.5% done"
	.size	.L.str.11, 20

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"%[a-z]-%2d: %f%% %n%15s"
	.size	.L.str.12, 24

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	" %s %d %g %d %s\n"
	.size	.L.str.13, 17

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"077 ff 70000 300 -5"
	.size	.L.str.14, 20

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"%o %x %hd %hhd %ld"
	.size	.L.str.15, 19

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	" %d %d %d %d %ld\n"
	.size	.L.str.16, 18

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"-9223372036854775808 1e-3 2.5e10 7"
	.size	.L.str.17, 35

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"%lld%lf%Lf%*d"
	.size	.L.str.18, 14

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	" %lld %g %Lg\n"
	.size	.L.str.19, 14

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"%d %d %d %d\n"
	.size	.L.str.20, 13

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"x"
	.size	.L.str.21, 2

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"5 x"
	.size	.L.str.22, 4

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	"%d %d"
	.size	.L.str.23, 6

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"1e+"
	.size	.L.str.24, 4

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"%lf"
	.size	.L.str.25, 4

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.asciz	"a b"
	.size	.L.str.26, 4

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	"%3c"
	.size	.L.str.27, 4

	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	" %s\n"
	.size	.L.str.28, 5

	.type	.L.str.29,%object               @ @.str.29
.L.str.29:
	.asciz	"key=[v]alue"
	.size	.L.str.29, 12

	.type	.L.str.30,%object               @ @.str.30
.L.str.30:
	.asciz	"%[^=]=%[][v]%s"
	.size	.L.str.30, 15

	.type	.L.str.31,%object               @ @.str.31
.L.str.31:
	.asciz	" %s %s %s\n"
	.size	.L.str.31, 11

	.type	.L.str.32,%object               @ @.str.32
.L.str.32:
	.asciz	"0"
	.size	.L.str.32, 2

	.type	.L.str.33,%object               @ @.str.33
.L.str.33:
	.asciz	"-0"
	.size	.L.str.33, 3

	.type	.L.str.34,%object               @ @.str.34
.L.str.34:
	.asciz	" 1.5x"
	.size	.L.str.34, 6

	.type	.L.str.35,%object               @ @.str.35
.L.str.35:
	.asciz	"0x1.8p3"
	.size	.L.str.35, 8

	.type	.L.str.36,%object               @ @.str.36
.L.str.36:
	.asciz	"0x.p1"
	.size	.L.str.36, 6

	.type	.L.str.37,%object               @ @.str.37
.L.str.37:
	.asciz	"infinity"
	.size	.L.str.37, 9

	.type	.L.str.38,%object               @ @.str.38
.L.str.38:
	.asciz	"-inF"
	.size	.L.str.38, 5

	.type	.L.str.39,%object               @ @.str.39
.L.str.39:
	.asciz	"nan"
	.size	.L.str.39, 4

	.type	.L.str.40,%object               @ @.str.40
.L.str.40:
	.asciz	"."
	.size	.L.str.40, 2

	.type	.L.str.41,%object               @ @.str.41
.L.str.41:
	.asciz	"-.5e2"
	.size	.L.str.41, 6

	.type	.L.str.42,%object               @ @.str.42
.L.str.42:
	.asciz	"1e400"
	.size	.L.str.42, 6

	.type	.L.str.43,%object               @ @.str.43
.L.str.43:
	.asciz	"1e-400"
	.size	.L.str.43, 7

	.type	.L.str.44,%object               @ @.str.44
.L.str.44:
	.asciz	"2.4703282292062327e-324"
	.size	.L.str.44, 24

	.type	.L.str.45,%object               @ @.str.45
.L.str.45:
	.asciz	"2.4703282292062328e-324"
	.size	.L.str.45, 24

	.type	.L.str.46,%object               @ @.str.46
.L.str.46:
	.asciz	"2.2250738585072011e-308"
	.size	.L.str.46, 24

	.type	.L.str.47,%object               @ @.str.47
.L.str.47:
	.asciz	"1.7976931348623157e308"
	.size	.L.str.47, 23

	.type	.L.str.48,%object               @ @.str.48
.L.str.48:
	.asciz	"9007199254740993"
	.size	.L.str.48, 17

	.type	.L.str.49,%object               @ @.str.49
.L.str.49:
	.asciz	"9007199254740993.00000000000000000000000000000001"
	.size	.L.str.49, 50

	.type	.L.str.50,%object               @ @.str.50
.L.str.50:
	.asciz	"3.1415926535897932384626433832795"
	.size	.L.str.50, 34

	.type	.L.str.51,%object               @ @.str.51
.L.str.51:
	.asciz	"16777217"
	.size	.L.str.51, 9

	.type	.L.str.52,%object               @ @.str.52
.L.str.52:
	.asciz	"16777217.0000000000001"
	.size	.L.str.52, 23

	.type	.L.str.53,%object               @ @.str.53
.L.str.53:
	.asciz	"3.4028235677973366e38"
	.size	.L.str.53, 22

	.type	.L.str.54,%object               @ @.str.54
.L.str.54:
	.asciz	"1.4e-45"
	.size	.L.str.54, 8

	.type	.L.str.55,%object               @ @.str.55
.L.str.55:
	.asciz	"0x1.fffffefp0"
	.size	.L.str.55, 14

	.type	.L.str.56,%object               @ @.str.56
.L.str.56:
	.asciz	"123456789012345678901234567890"
	.size	.L.str.56, 31

	.type	.L.str.57,%object               @ @.str.57
.L.str.57:
	.asciz	"0.1"
	.size	.L.str.57, 4

	.type	.L.str.58,%object               @ @.str.58
.L.str.58:
	.asciz	"1e23"
	.size	.L.str.58, 5

	.type	.L.str.59,%object               @ @.str.59
.L.str.59:
	.asciz	"8.5e-5"
	.size	.L.str.59, 7

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

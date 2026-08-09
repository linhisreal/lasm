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
	.file	"special.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#76
	sub	sp, sp, #76
	ldr	r0, .LCPI0_0
.LPC0_0:
	add	r0, pc, r0
	bl	printf
	ldr	r8, .LCPI0_1
	mov	r9, #0
	ldr	r10, .LCPI0_2
	ldr	r11, .LCPI0_3
.LPC0_1:
	add	r8, pc, r8
.LPC0_2:
	add	r10, pc, r10
.LPC0_3:
	add	r11, pc, r11
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r8
	ldr	r4, [r0, r9]!
	ldr	r5, [r0, #4]
	mov	r0, r4
	mov	r1, r5
	bl	erf
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_6
@ %bb.2:                                @   in Loop: Header=BB0_1 Depth=1
	mov	r0, r11
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_3:                                @   in Loop: Header=BB0_1 Depth=1
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_d2f
	bl	erff
	mov	r1, r0
	mov	r4, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_7
@ %bb.4:                                @   in Loop: Header=BB0_1 Depth=1
	mov	r0, r4
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r10
	mov	r3, r1
	bl	printf
.LBB0_5:                                @   in Loop: Header=BB0_1 Depth=1
	add	r9, r9, #8
	cmp	r9, #216
	bne	.LBB0_1
	b	.LBB0_8
.LBB0_6:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, .LCPI0_4
.LPC0_4:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_3
.LBB0_7:                                @   in Loop: Header=BB0_1 Depth=1
	ldr	r0, .LCPI0_5
.LPC0_5:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_5
.LBB0_8:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_6
.LPC0_6:
	add	r0, pc, r0
	bl	printf
	ldr	r10, .LCPI0_7
	mov	r9, #0
	ldr	r11, .LCPI0_8
.LPC0_7:
	add	r10, pc, r10
.LPC0_8:
	add	r11, pc, r11
.LBB0_9:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r8
	ldr	r4, [r0, r9]!
	ldr	r5, [r0, #4]
	mov	r0, r4
	mov	r1, r5
	bl	erfc
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_14
@ %bb.10:                               @   in Loop: Header=BB0_9 Depth=1
	mov	r0, r11
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_11:                               @   in Loop: Header=BB0_9 Depth=1
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_d2f
	bl	erfcf
	mov	r1, r0
	mov	r4, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_15
@ %bb.12:                               @   in Loop: Header=BB0_9 Depth=1
	mov	r0, r4
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r10
	mov	r3, r1
	bl	printf
.LBB0_13:                               @   in Loop: Header=BB0_9 Depth=1
	add	r9, r9, #8
	cmp	r9, #216
	bne	.LBB0_9
	b	.LBB0_16
.LBB0_14:                               @   in Loop: Header=BB0_9 Depth=1
	ldr	r0, .LCPI0_9
.LPC0_9:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_11
.LBB0_15:                               @   in Loop: Header=BB0_9 Depth=1
	ldr	r0, .LCPI0_10
.LPC0_10:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_13
.LBB0_16:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_11
.LPC0_11:
	add	r0, pc, r0
	bl	printf
	ldr	r10, .LCPI0_12
	mov	r9, #0
	ldr	r11, .LCPI0_13
.LPC0_12:
	add	r10, pc, r10
.LPC0_13:
	add	r11, pc, r11
.LBB0_17:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r8
	ldr	r4, [r0, r9]!
	ldr	r5, [r0, #4]
	mov	r0, r4
	mov	r1, r5
	bl	tgamma
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_22
@ %bb.18:                               @   in Loop: Header=BB0_17 Depth=1
	mov	r0, r11
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_19:                               @   in Loop: Header=BB0_17 Depth=1
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_d2f
	bl	tgammaf
	mov	r1, r0
	mov	r4, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_23
@ %bb.20:                               @   in Loop: Header=BB0_17 Depth=1
	mov	r0, r4
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r10
	mov	r3, r1
	bl	printf
.LBB0_21:                               @   in Loop: Header=BB0_17 Depth=1
	add	r9, r9, #8
	cmp	r9, #216
	bne	.LBB0_17
	b	.LBB0_24
.LBB0_22:                               @   in Loop: Header=BB0_17 Depth=1
	ldr	r0, .LCPI0_14
.LPC0_14:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_19
.LBB0_23:                               @   in Loop: Header=BB0_17 Depth=1
	ldr	r0, .LCPI0_15
.LPC0_15:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_21
.LBB0_24:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_16
.LPC0_16:
	add	r0, pc, r0
	bl	printf
	ldr	r10, .LCPI0_17
	mov	r9, #0
	ldr	r11, .LCPI0_18
.LPC0_17:
	add	r10, pc, r10
.LPC0_18:
	add	r11, pc, r11
.LBB0_25:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r8
	ldr	r4, [r0, r9]!
	ldr	r5, [r0, #4]
	mov	r0, r4
	mov	r1, r5
	bl	lgamma
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r7, r1
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.LBB0_30
@ %bb.26:                               @   in Loop: Header=BB0_25 Depth=1
	mov	r0, r11
	mov	r2, r6
	mov	r3, r7
	bl	printf
.LBB0_27:                               @   in Loop: Header=BB0_25 Depth=1
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_d2f
	bl	lgammaf
	mov	r1, r0
	mov	r4, r0
	bl	__aeabi_fcmpun
	cmp	r0, #0
	bne	.LBB0_31
@ %bb.28:                               @   in Loop: Header=BB0_25 Depth=1
	mov	r0, r4
	bl	__aeabi_f2d
	mov	r2, r0
	mov	r0, r10
	mov	r3, r1
	bl	printf
.LBB0_29:                               @   in Loop: Header=BB0_25 Depth=1
	add	r9, r9, #8
	cmp	r9, #216
	bne	.LBB0_25
	b	.LBB0_32
.LBB0_30:                               @   in Loop: Header=BB0_25 Depth=1
	ldr	r0, .LCPI0_19
.LPC0_19:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_27
.LBB0_31:                               @   in Loop: Header=BB0_25 Depth=1
	ldr	r0, .LCPI0_20
.LPC0_20:
	add	r0, pc, r0
	bl	printf
	b	.LBB0_29
.LBB0_32:
	mov	r0, #10
	bl	putchar
	mov	r9, #0
.LBB0_33:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, .LCPI0_21
.LPC0_21:
	add	r0, pc, r0
	ldr	r6, [r0, r9]!
	ldr	r7, [r0, #4]
	mov	r0, r6
	mov	r1, r7
	bl	j0
	str	r1, [sp, #56]                   @ 4-byte Spill
	eor	r1, r7, #-2147483648
	str	r0, [sp, #60]                   @ 4-byte Spill
	mov	r0, r6
	bl	j1
	str	r0, [sp, #52]                   @ 4-byte Spill
	mov	r0, r6
	str	r1, [sp, #48]                   @ 4-byte Spill
	mov	r1, r7
	bl	y0
	str	r0, [sp, #44]                   @ 4-byte Spill
	mov	r0, r6
	str	r1, [sp, #40]                   @ 4-byte Spill
	mov	r1, r7
	bl	y1
	mov	r10, r0
	mov	r11, r1
	mov	r0, r6
	mov	r1, r7
	bl	__aeabi_d2f
	mov	r4, r0
	bl	j0f
	bl	__aeabi_f2d
	mov	r5, r0
	mov	r0, r4
	mov	r8, r1
	bl	y1f
	bl	__aeabi_f2d
	strd	r0, r1, [sp, #32]
	add	r1, sp, #12
	ldr	r0, [sp, #52]                   @ 4-byte Reload
	str	r0, [sp]
	ldr	r0, [sp, #48]                   @ 4-byte Reload
	str	r0, [sp, #4]
	ldr	r0, [sp, #44]                   @ 4-byte Reload
	str	r0, [sp, #8]
	ldr	r0, [sp, #40]                   @ 4-byte Reload
	str	r5, [sp, #24]
	stm	r1, {r0, r10, r11}
	str	r8, [sp, #28]
	ldr	r0, .LCPI0_22
	ldr	r2, [sp, #60]                   @ 4-byte Reload
	ldr	r3, [sp, #56]                   @ 4-byte Reload
.LPC0_22:
	add	r0, pc, r0
	bl	printf
	mov	r0, #3
	mov	r2, r6
	mov	r3, r7
	bl	jn
	mov	r8, r0
	mvn	r0, #19
	mov	r2, r6
	mov	r3, r7
	str	r1, [sp, #60]                   @ 4-byte Spill
	bl	jn
	mov	r10, r0
	mov	r0, #2
	mov	r2, r6
	mov	r3, r7
	mov	r11, r1
	bl	yn
	mov	r4, r0
	mvn	r0, #14
	mov	r2, r6
	mov	r3, r7
	mov	r5, r1
	bl	yn
	stm	sp, {r10, r11}
	mov	r2, r8
	str	r4, [sp, #8]
	str	r5, [sp, #12]
	str	r0, [sp, #16]
	str	r1, [sp, #20]
	ldr	r0, .LCPI0_23
	ldr	r3, [sp, #60]                   @ 4-byte Reload
.LPC0_23:
	add	r0, pc, r0
	bl	printf
	add	r9, r9, #8
	cmp	r9, #88
	bne	.LBB0_33
@ %bb.34:
	mov	r0, #0
	mov	r1, #0
	bl	j0
	mov	r4, r0
	mov	r5, r1
	mov	r0, #0
	mov	r1, #0
	bl	y0
	mov	r6, r0
	mov	r0, #5
	mov	r2, #0
	mov	r3, #0
	mov	r7, r1
	bl	jn
	stm	sp, {r6, r7}
	mov	r2, r4
	mov	r3, r5
	str	r0, [sp, #8]
	str	r1, [sp, #12]
	ldr	r0, .LCPI0_24
.LPC0_24:
	add	r0, pc, r0
	bl	printf
	movw	r1, #0
	add	r2, sp, #72
	movt	r1, #49120
	mov	r0, #0
	bl	lgamma_r
	movw	r1, #0
	add	r2, sp, #68
	movt	r1, #49144
	mov	r0, #0
	bl	lgamma_r
	movw	r1, #0
	add	r2, sp, #64
	movt	r1, #16400
	mov	r0, #0
	bl	lgamma_r
	ldr	r1, [sp, #72]
	ldr	r2, [sp, #68]
	ldr	r3, [sp, #64]
	ldr	r0, .LCPI0_25
.LPC0_25:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	add	sp, sp, #76
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.35:
.LCPI0_0:
	.long	.L.str-(.LPC0_0+8)
.LCPI0_1:
	.long	values-(.LPC0_1+8)
.LCPI0_2:
	.long	.L.str.4-(.LPC0_2+8)
.LCPI0_3:
	.long	.L.str.2-(.LPC0_3+8)
.LCPI0_4:
	.long	.L.str.1-(.LPC0_4+8)
.LCPI0_5:
	.long	.L.str.3-(.LPC0_5+8)
.LCPI0_6:
	.long	.L.str.6-(.LPC0_6+8)
.LCPI0_7:
	.long	.L.str.4-(.LPC0_7+8)
.LCPI0_8:
	.long	.L.str.2-(.LPC0_8+8)
.LCPI0_9:
	.long	.L.str.1-(.LPC0_9+8)
.LCPI0_10:
	.long	.L.str.3-(.LPC0_10+8)
.LCPI0_11:
	.long	.L.str.7-(.LPC0_11+8)
.LCPI0_12:
	.long	.L.str.4-(.LPC0_12+8)
.LCPI0_13:
	.long	.L.str.2-(.LPC0_13+8)
.LCPI0_14:
	.long	.L.str.1-(.LPC0_14+8)
.LCPI0_15:
	.long	.L.str.3-(.LPC0_15+8)
.LCPI0_16:
	.long	.L.str.8-(.LPC0_16+8)
.LCPI0_17:
	.long	.L.str.4-(.LPC0_17+8)
.LCPI0_18:
	.long	.L.str.2-(.LPC0_18+8)
.LCPI0_19:
	.long	.L.str.1-(.LPC0_19+8)
.LCPI0_20:
	.long	.L.str.3-(.LPC0_20+8)
.LCPI0_21:
	.long	main.at-(.LPC0_21+8)
.LCPI0_22:
	.long	.L.str.9-(.LPC0_22+8)
.LCPI0_23:
	.long	.L.str.10-(.LPC0_23+8)
.LCPI0_24:
	.long	.L.str.11-(.LPC0_24+8)
.LCPI0_25:
	.long	.L.str.12-(.LPC0_25+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"erf"
	.size	.L.str, 4

	.type	values,%object                  @ @values
	.section	.rodata,"a",%progbits
	.p2align	3, 0x0
values:
	.long	0                               @ double 0
	.long	0
	.long	0                               @ double -0
	.long	2147483648
	.long	0                               @ double 0.25
	.long	1070596096
	.long	2576980378                      @ double -0.40000000000000002
	.long	3218708889
	.long	0                               @ double 0.5
	.long	1071644672
	.long	0                               @ double 0.75
	.long	1072168960
	.long	0                               @ double 1
	.long	1072693248
	.long	2473901162                      @ double 1.0009999999999999
	.long	1072694296
	.long	0                               @ double 1.5
	.long	1073217536
	.long	0                               @ double 2
	.long	1073741824
	.long	1717986918                      @ double -2.2999999999999998
	.long	3221382758
	.long	0                               @ double 3.75
	.long	1074659328
	.long	0                               @ double 5
	.long	1075052544
	.long	0                               @ double 6.5
	.long	1075445760
	.long	2576980378                      @ double 12.300000000000001
	.long	1076402585
	.long	0                               @ double 27
	.long	1077608448
	.long	0                               @ double 30
	.long	1077805056
	.long	0                               @ double 170.5
	.long	1080381440
	.long	1717986918                      @ double 171.69999999999999
	.long	1080391270
	.long	0                               @ double -5.5
	.long	3222667264
	.long	0                               @ double -40.25
	.long	3225690112
	.long	0                               @ double -185.5
	.long	3227987968
	.long	210911779                       @ double 9.9999999999999995E-21
	.long	1002937505
	.long	536870912                       @ double 1.0E+10
	.long	1107468383
	.long	0                               @ double -3
	.long	3221749760
	.long	0                               @ double +Inf
	.long	2146435072
	.long	0                               @ double NaN
	.long	2146959360
	.size	values, 216

	.type	.L.str.1,%object                @ @.str.1
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.1:
	.asciz	" nan"
	.size	.L.str.1, 5

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	" %.14g"
	.size	.L.str.2, 7

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"/nan"
	.size	.L.str.3, 5

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"/%.5g"
	.size	.L.str.4, 6

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"erfc"
	.size	.L.str.6, 5

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"tgamma"
	.size	.L.str.7, 7

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"lgamma"
	.size	.L.str.8, 7

	.type	main.at,%object                 @ @main.at
	.section	.rodata,"a",%progbits
	.p2align	3, 0x0
main.at:
	.long	0                               @ double 0.25
	.long	1070596096
	.long	0                               @ double 1
	.long	1072693248
	.long	0                               @ double 2
	.long	1073741824
	.long	0                               @ double 3.75
	.long	1074659328
	.long	0                               @ double 6.5
	.long	1075445760
	.long	0                               @ double 12.25
	.long	1076396032
	.long	0                               @ double 24
	.long	1077411840
	.long	0                               @ double 25.5
	.long	1077510144
	.long	0                               @ double 30
	.long	1077805056
	.long	0                               @ double 99.75
	.long	1079570432
	.long	0                               @ double 1000.5
	.long	1083130880
	.size	main.at, 88

	.type	.L.str.9,%object                @ @.str.9
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.9:
	.asciz	"%.12g %.12g %.12g %.12g %.5g %.5g"
	.size	.L.str.9, 34

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	" %.12g %.12g %.12g %.12g\n"
	.size	.L.str.10, 26

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"%g %g %g\n"
	.size	.L.str.11, 10

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"%d %d %d\n"
	.size	.L.str.12, 10

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

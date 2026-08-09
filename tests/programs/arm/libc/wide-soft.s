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
	.file	"wide.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#692
	sub	sp, sp, #692
	ldr	r1, .LCPI0_0
	mov	r0, #6
.LPC0_0:
	add	r1, pc, r1
	bl	setlocale
	bl	puts
	ldr	r1, .LCPI0_1
	add	r9, sp, #436
	mov	r2, #64
.LPC0_1:
	add	r1, pc, r1
	mov	r0, r9
	bl	mbstowcs
	mov	r1, r0
	ldr	r0, [sp, #468]
	str	r0, [sp]
	ldr	r2, [sp, #440]
	ldr	r3, [sp, #460]
	ldr	r0, .LCPI0_2
.LPC0_2:
	add	r0, pc, r0
	bl	printf
	add	r8, sp, #48
	mov	r1, r9
	mov	r2, #128
	mov	r0, r8
	bl	wcstombs
	mov	r4, r0
	str	r0, [sp, #44]
	mov	r0, r9
	bl	wcslen
	mov	r3, r0
	ldr	r0, .LCPI0_3
	mov	r1, r4
	mov	r2, r8
.LPC0_3:
	add	r0, pc, r0
	bl	printf
	ldr	r1, .LCPI0_4
	add	r4, sp, #180
	mov	r2, #2
.LPC0_4:
	add	r1, pc, r1
	mov	r0, r4
	bl	mbtowc
	ldr	r1, .LCPI0_5
	mov	r5, r0
	mov	r0, r4
	mov	r2, #3
.LPC0_5:
	add	r1, pc, r1
	bl	mbtowc
	ldr	r1, .LCPI0_6
	mov	r6, r0
	mov	r0, r4
	mov	r2, #4
.LPC0_6:
	add	r1, pc, r1
	bl	mbtowc
	ldr	r1, .LCPI0_7
	mov	r7, r0
	mov	r0, r4
	mov	r2, #2
.LPC0_7:
	add	r1, pc, r1
	bl	mbtowc
	str	r0, [sp]
	mov	r1, r5
	ldr	r0, .LCPI0_8
	mov	r2, r6
	mov	r3, r7
.LPC0_8:
	add	r0, pc, r0
	bl	printf
	mov	r10, #0
	add	r5, sp, #32
	str	r10, [sp, #36]
	mov	r0, r4
	str	r10, [sp, #32]
	mov	r2, #1
	ldr	r1, .LCPI0_9
	mov	r3, r5
.LPC0_9:
	add	r1, pc, r1
	bl	mbrtowc
	mov	r1, r0
	ldr	r0, .LCPI0_10
.LPC0_10:
	add	r0, pc, r0
	bl	printf
	ldr	r1, .LCPI0_11
	mov	r0, r4
	mov	r2, #2
	mov	r3, r5
.LPC0_11:
	add	r1, pc, r1
	bl	mbrtowc
	mov	r1, r0
	ldr	r2, [sp, #180]
	ldr	r0, .LCPI0_12
.LPC0_12:
	add	r0, pc, r0
	bl	printf
	mov	r0, r8
	movw	r1, #57343
	bl	wctomb
	mov	r5, r0
	mov	r0, r8
	movw	r1, #2047
	bl	wctomb
	mov	r2, r0
	ldr	r0, .LCPI0_13
	mov	r1, r5
.LPC0_13:
	add	r0, pc, r0
	bl	printf
	ldr	r1, .LCPI0_14
	mov	r0, r4
.LPC0_14:
	add	r1, pc, r1
	bl	wcscpy
	ldr	r1, .LCPI0_15
	mov	r0, r4
.LPC0_15:
	add	r1, pc, r1
	bl	wcscat
	ldr	r1, .LCPI0_16
	add	r2, sp, #176
	mov	r0, r4
.LPC0_16:
	add	r1, pc, r1
	bl	wcstok
	cmp	r0, #0
	beq	.LBB0_3
@ %bb.1:
	ldr	r5, .LCPI0_17
	add	r7, sp, #176
	ldr	r6, .LCPI0_18
	mov	r1, r0
.LPC0_17:
	add	r5, pc, r5
.LPC0_18:
	add	r6, pc, r6
.LBB0_2:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	bl	printf
	mov	r0, #0
	mov	r1, r6
	mov	r2, r7
	bl	wcstok
	mov	r1, r0
	cmp	r0, #0
	bne	.LBB0_2
.LBB0_3:
	ldr	r0, .LCPI0_19
	mov	r1, #120
.LPC0_19:
	add	r0, pc, r0
	bl	wcschr
	mov	r5, r0
	ldr	r0, .LCPI0_20
	mov	r1, #97
.LPC0_20:
	add	r0, pc, r0
	bl	wcsrchr
	mov	r6, r0
	ldr	r0, .LCPI0_21
	ldr	r1, .LCPI0_22
.LPC0_21:
	add	r0, pc, r0
.LPC0_22:
	add	r1, pc, r1
	bl	wcsstr
	str	r0, [sp]
	clz	r0, r5
	mov	r1, #1
	mov	r3, r6
	lsr	r2, r0, #5
	ldr	r0, .LCPI0_23
.LPC0_23:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_24
	add	r1, sp, #176
	mov	r2, #0
.LPC0_24:
	add	r0, pc, r0
	bl	wcstol
	str	r0, [sp, #44]
	mov	r5, r0
	ldr	r6, [sp, #176]
	mov	r1, #0
	ldr	r0, .LCPI0_25
.LPC0_25:
	add	r0, pc, r0
	bl	wcstod
	strd	r0, r1, [sp]
	mov	r1, r5
	ldr	r0, .LCPI0_26
	mov	r2, r6
.LPC0_26:
	add	r0, pc, r0
	bl	printf
	mov	r0, #113
	bl	towupper
	mov	r5, r0
	mov	r0, #49
	bl	iswalpha
	mov	r2, r0
	cmp	r0, #0
	ldr	r0, .LCPI0_27
	movwne	r2, #1
	mov	r1, r5
.LPC0_27:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_28
	mov	r2, #233
	mov	r5, #233
.LPC0_28:
	add	r0, pc, r0
	stm	sp, {r0, r9}
	ldr	r0, .LCPI0_29
	ldr	r1, .LCPI0_30
	ldr	r3, .LCPI0_31
.LPC0_29:
	add	r0, pc, r0
.LPC0_30:
	add	r1, pc, r1
.LPC0_31:
	add	r3, pc, r3
	bl	printf
	ldr	r6, .LCPI0_32
	mov	r1, r0
.LPC0_32:
	add	r6, pc, r6
	mov	r0, r6
	bl	printf
	mov	r0, #10
	bl	putchar
	ldr	r8, .LCPI0_33
	mvn	r0, #41
	ldr	r1, .LCPI0_34
	ldr	r2, .LCPI0_35
.LPC0_33:
	add	r8, pc, r8
.LPC0_34:
	add	r1, pc, r1
	str	r1, [sp, #8]
.LPC0_35:
	add	r2, pc, r2
	str	r0, [sp, #12]
	str	r5, [sp]
	mov	r0, r4
	str	r2, [sp, #4]
	mov	r1, #64
	str	r8, [sp, #16]
	ldr	r2, .LCPI0_36
	ldr	r11, .LCPI0_37
.LPC0_36:
	add	r2, pc, r2
.LPC0_37:
	add	r11, pc, r11
	mov	r3, r11
	bl	swprintf
	mov	r1, r0
	mov	r0, r6
	bl	printf
	mov	r0, r4
	bl	wcslen
	mov	r1, r0
	ldr	r0, .LCPI0_38
	mov	r2, r4
.LPC0_38:
	add	r0, pc, r0
	bl	printf
	ldr	r2, .LCPI0_39
	mov	r0, r4
	mov	r1, #4
	movw	r3, #12345
.LPC0_39:
	add	r2, pc, r2
	bl	swprintf
	mov	r1, r0
	ldr	r0, .LCPI0_40
.LPC0_40:
	add	r0, pc, r0
	bl	printf
	add	r0, sp, #24
	add	r1, sp, #44
	add	r7, sp, #48
	str	r10, [sp, #28]
	str	r10, [sp, #24]
	add	r10, sp, #28
	str	r1, [sp]
	mov	r3, r4
	str	r7, [sp, #4]
	mov	r2, r10
	str	r0, [sp, #8]
	ldr	r0, .LCPI0_41
	ldr	r1, .LCPI0_42
.LPC0_41:
	add	r0, pc, r0
.LPC0_42:
	add	r1, pc, r1
	bl	swscanf
	mov	r1, r0
	mov	r0, r6
	bl	printf
	ldr	r5, [sp, #24]
	mov	r2, r4
	str	r7, [sp]
	str	r5, [sp, #4]
	ldr	r1, [sp, #28]
	ldr	r3, [sp, #44]
	ldr	r0, .LCPI0_43
.LPC0_43:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_44
	mov	r2, r9
	ldr	r1, .LCPI0_45
	mov	r3, r4
.LPC0_44:
	add	r0, pc, r0
.LPC0_45:
	add	r1, pc, r1
	bl	sscanf
	mov	r1, r0
	mov	r0, r6
	bl	printf
	mov	r0, r9
	ldr	r5, [sp, #436]
	ldr	r7, [sp, #440]
	bl	wcslen
	str	r4, [sp]
	mov	r3, r0
	ldr	r0, .LCPI0_46
	mov	r1, r5
	mov	r2, r7
.LPC0_46:
	add	r0, pc, r0
	bl	printf
	ldr	r5, .LCPI0_47
	ldr	r1, .LCPI0_48
.LPC0_47:
	add	r5, pc, r5
.LPC0_48:
	add	r1, pc, r1
	mov	r0, r5
	bl	fopen
	str	r11, [sp]
	mov	r2, r8
	ldr	r1, .LCPI0_49
	mov	r3, #7
	mov	r7, r0
.LPC0_49:
	add	r1, pc, r1
	bl	fwprintf
	mov	r1, r0
	mov	r0, r6
	bl	printf
	ldr	r0, .LCPI0_50
	mov	r1, r7
.LPC0_50:
	add	r0, pc, r0
	bl	fputws
	movw	r0, #62976
	mov	r1, r7
	movt	r0, #1
	bl	fputwc
	mov	r0, r7
	bl	fclose
	ldr	r1, .LCPI0_51
	mov	r0, r5
.LPC0_51:
	add	r1, pc, r1
	bl	fopen
	mov	r6, r0
	mov	r0, r4
	mov	r1, #64
	mov	r2, r6
	bl	fgetws
	ldr	r1, .LCPI0_52
	cmp	r0, #0
	ldr	r7, .LCPI0_53
	mov	r0, r4
.LPC0_52:
	add	r1, pc, r1
.LPC0_53:
	add	r7, pc, r7
	moveq	r7, r1
	bl	wcslen
	mov	r2, r0
	ldr	r0, .LCPI0_54
	mov	r1, r7
	mov	r3, r4
.LPC0_54:
	add	r0, pc, r0
	bl	printf
	ldr	r1, .LCPI0_55
	mov	r0, r6
	mov	r2, r9
	mov	r3, r10
.LPC0_55:
	add	r1, pc, r1
	bl	fwscanf
	str	r0, [sp, #44]
	mov	r1, r0
	ldr	r3, [sp, #28]
	mov	r2, r9
	ldr	r0, .LCPI0_56
.LPC0_56:
	add	r0, pc, r0
	bl	printf
	mov	r0, r6
	bl	fgetwc
	str	r0, [sp, #44]
	mov	r1, r0
	ldr	r0, .LCPI0_57
.LPC0_57:
	add	r0, pc, r0
	bl	printf
	mov	r0, r6
	bl	fgetwc
	add	r0, r0, #1
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI0_58
.LPC0_58:
	add	r0, pc, r0
	bl	printf
	mov	r0, r6
	bl	fclose
	mov	r0, r5
	bl	remove
	mov	r0, #0
	add	sp, sp, #692
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.4:
.LCPI0_0:
	.long	.L.str.1-(.LPC0_0+8)
.LCPI0_1:
	.long	.L.str.2-(.LPC0_1+8)
.LCPI0_2:
	.long	.L.str.3-(.LPC0_2+8)
.LCPI0_3:
	.long	.L.str.4-(.LPC0_3+8)
.LCPI0_4:
	.long	.L.str.6-(.LPC0_4+8)
.LCPI0_5:
	.long	.L.str.7-(.LPC0_5+8)
.LCPI0_6:
	.long	.L.str.8-(.LPC0_6+8)
.LCPI0_7:
	.long	.L.str.9-(.LPC0_7+8)
.LCPI0_8:
	.long	.L.str.5-(.LPC0_8+8)
.LCPI0_9:
	.long	.L.str.10-(.LPC0_9+8)
.LCPI0_10:
	.long	.L.str.11-(.LPC0_10+8)
.LCPI0_11:
	.long	.L.str.12-(.LPC0_11+8)
.LCPI0_12:
	.long	.L.str.13-(.LPC0_12+8)
.LCPI0_13:
	.long	.L.str.14-(.LPC0_13+8)
.LCPI0_14:
	.long	.L.str.15-(.LPC0_14+8)
.LCPI0_15:
	.long	.L.str.16-(.LPC0_15+8)
.LCPI0_16:
	.long	.L.str.17-(.LPC0_16+8)
.LCPI0_17:
	.long	.L.str.18-(.LPC0_17+8)
.LCPI0_18:
	.long	.L.str.17-(.LPC0_18+8)
.LCPI0_19:
	.long	.L.str.20-(.LPC0_19+8)
.LCPI0_20:
	.long	.L.str.21-(.LPC0_20+8)
.LCPI0_21:
	.long	.L.str.22-(.LPC0_21+8)
.LCPI0_22:
	.long	.L.str.23-(.LPC0_22+8)
.LCPI0_23:
	.long	.L.str.19-(.LPC0_23+8)
.LCPI0_24:
	.long	.L.str.24-(.LPC0_24+8)
.LCPI0_25:
	.long	.L.str.26-(.LPC0_25+8)
.LCPI0_26:
	.long	.L.str.25-(.LPC0_26+8)
.LCPI0_27:
	.long	.L.str.27-(.LPC0_27+8)
.LCPI0_28:
	.long	.L.str.31-(.LPC0_28+8)
.LCPI0_29:
	.long	.L.str.28-(.LPC0_29+8)
.LCPI0_30:
	.long	.L.str.29-(.LPC0_30+8)
.LCPI0_31:
	.long	.L.str.30-(.LPC0_31+8)
.LCPI0_32:
	.long	.L.str.11-(.LPC0_32+8)
.LCPI0_33:
	.long	.L.str.37-(.LPC0_33+8)
.LCPI0_34:
	.long	.L.str.36-(.LPC0_34+8)
.LCPI0_35:
	.long	.L.str.35-(.LPC0_35+8)
.LCPI0_36:
	.long	.L.str.33-(.LPC0_36+8)
.LCPI0_37:
	.long	.L.str.34-(.LPC0_37+8)
.LCPI0_38:
	.long	.L.str.38-(.LPC0_38+8)
.LCPI0_39:
	.long	.L.str.40-(.LPC0_39+8)
.LCPI0_40:
	.long	.L.str.39-(.LPC0_40+8)
.LCPI0_41:
	.long	.L.str.41-(.LPC0_41+8)
.LCPI0_42:
	.long	.L.str.42-(.LPC0_42+8)
.LCPI0_43:
	.long	.L.str.43-(.LPC0_43+8)
.LCPI0_44:
	.long	.L.str.44-(.LPC0_44+8)
.LCPI0_45:
	.long	.L.str.45-(.LPC0_45+8)
.LCPI0_46:
	.long	.L.str.46-(.LPC0_46+8)
.LCPI0_47:
	.long	.L.str.47-(.LPC0_47+8)
.LCPI0_48:
	.long	.L.str.48-(.LPC0_48+8)
.LCPI0_49:
	.long	.L.str.49-(.LPC0_49+8)
.LCPI0_50:
	.long	.L.str.50-(.LPC0_50+8)
.LCPI0_51:
	.long	.L.str.51-(.LPC0_51+8)
.LCPI0_52:
	.long	.L.str.53-(.LPC0_52+8)
.LCPI0_53:
	.long	.L.str.52-(.LPC0_53+8)
.LCPI0_54:
	.long	.L.str.54-(.LPC0_54+8)
.LCPI0_55:
	.long	.L.str.55-(.LPC0_55+8)
.LCPI0_56:
	.long	.L.str.56-(.LPC0_56+8)
.LCPI0_57:
	.long	.L.str.57-(.LPC0_57+8)
.LCPI0_58:
	.long	.L.str.39-(.LPC0_58+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str.1,%object                @ @.str.1
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.1:
	.asciz	"C.UTF-8"
	.size	.L.str.1, 8

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"h\303\251llo \342\202\254 \360\237\230\200"
	.size	.L.str.2, 16

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"%d %x %x %x\n"
	.size	.L.str.3, 13

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"%d %s %d\n"
	.size	.L.str.4, 10

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"%d %d %d %d\n"
	.size	.L.str.5, 13

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"\300\200"
	.size	.L.str.6, 3

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"\355\240\200"
	.size	.L.str.7, 4

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"\364\220\200\200"
	.size	.L.str.8, 5

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"\342\202"
	.size	.L.str.9, 3

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"\342"
	.size	.L.str.10, 2

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"%d"
	.size	.L.str.11, 3

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"\202\254"
	.size	.L.str.12, 3

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	" %d %x\n"
	.size	.L.str.13, 8

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"%d %d\n"
	.size	.L.str.14, 7

	.type	.L.str.15,%object               @ @.str.15
	.section	.rodata.str4.4,"aMS",%progbits,4
	.p2align	2, 0x0
.L.str.15:
	.long	111                             @ 0x6f
	.long	110                             @ 0x6e
	.long	101                             @ 0x65
	.long	44                              @ 0x2c
	.long	32                              @ 0x20
	.long	116                             @ 0x74
	.long	119                             @ 0x77
	.long	111                             @ 0x6f
	.long	0                               @ 0x0
	.size	.L.str.15, 36

	.type	.L.str.16,%object               @ @.str.16
	.p2align	2, 0x0
.L.str.16:
	.long	59                              @ 0x3b
	.long	116                             @ 0x74
	.long	104                             @ 0x68
	.long	114                             @ 0x72
	.long	101                             @ 0x65
	.long	101                             @ 0x65
	.long	0                               @ 0x0
	.size	.L.str.16, 28

	.type	.L.str.17,%object               @ @.str.17
	.p2align	2, 0x0
.L.str.17:
	.long	44                              @ 0x2c
	.long	32                              @ 0x20
	.long	59                              @ 0x3b
	.long	0                               @ 0x0
	.size	.L.str.17, 16

	.type	.L.str.18,%object               @ @.str.18
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.18:
	.asciz	"[%ls]"
	.size	.L.str.18, 6

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	" %d %d %ls %ls\n"
	.size	.L.str.19, 16

	.type	.L.str.20,%object               @ @.str.20
	.section	.rodata.str4.4,"aMS",%progbits,4
	.p2align	2, 0x0
.L.str.20:
	.long	97                              @ 0x61
	.long	98                              @ 0x62
	.long	99                              @ 0x63
	.long	0                               @ 0x0
	.size	.L.str.20, 16

	.type	.L.str.21,%object               @ @.str.21
	.p2align	2, 0x0
.L.str.21:
	.long	97                              @ 0x61
	.long	98                              @ 0x62
	.long	97                              @ 0x61
	.long	98                              @ 0x62
	.long	0                               @ 0x0
	.size	.L.str.21, 20

	.type	.L.str.22,%object               @ @.str.22
	.p2align	2, 0x0
.L.str.22:
	.long	110                             @ 0x6e
	.long	101                             @ 0x65
	.long	101                             @ 0x65
	.long	100                             @ 0x64
	.long	108                             @ 0x6c
	.long	101                             @ 0x65
	.long	32                              @ 0x20
	.long	105                             @ 0x69
	.long	110                             @ 0x6e
	.long	32                              @ 0x20
	.long	104                             @ 0x68
	.long	97                              @ 0x61
	.long	121                             @ 0x79
	.long	0                               @ 0x0
	.size	.L.str.22, 56

	.type	.L.str.23,%object               @ @.str.23
	.p2align	2, 0x0
.L.str.23:
	.long	105                             @ 0x69
	.long	110                             @ 0x6e
	.long	0                               @ 0x0
	.size	.L.str.23, 12

	.type	.L.str.24,%object               @ @.str.24
	.p2align	2, 0x0
.L.str.24:
	.long	32                              @ 0x20
	.long	45                              @ 0x2d
	.long	48                              @ 0x30
	.long	120                             @ 0x78
	.long	49                              @ 0x31
	.long	102                             @ 0x66
	.long	122                             @ 0x7a
	.long	0                               @ 0x0
	.size	.L.str.24, 32

	.type	.L.str.25,%object               @ @.str.25
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.25:
	.asciz	"%d %ls %g\n"
	.size	.L.str.25, 11

	.type	.L.str.26,%object               @ @.str.26
	.section	.rodata.str4.4,"aMS",%progbits,4
	.p2align	2, 0x0
.L.str.26:
	.long	50                              @ 0x32
	.long	46                              @ 0x2e
	.long	53                              @ 0x35
	.long	101                             @ 0x65
	.long	51                              @ 0x33
	.long	0                               @ 0x0
	.size	.L.str.26, 24

	.type	.L.str.27,%object               @ @.str.27
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.27:
	.asciz	"%c %d\n"
	.size	.L.str.27, 7

	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	"[%5ls|%-4lc|%.4ls|%.6ls|%S]"
	.size	.L.str.28, 28

	.type	.L.str.29,%object               @ @.str.29
	.section	.rodata.str4.4,"aMS",%progbits,4
	.p2align	2, 0x0
.L.str.29:
	.long	233                             @ 0xe9
	.long	0                               @ 0x0
	.size	.L.str.29, 8

	.type	.L.str.30,%object               @ @.str.30
	.p2align	2, 0x0
.L.str.30:
	.long	97                              @ 0x61
	.long	8364                            @ 0x20ac
	.long	98                              @ 0x62
	.long	0                               @ 0x0
	.size	.L.str.30, 16

	.type	.L.str.31,%object               @ @.str.31
	.p2align	2, 0x0
.L.str.31:
	.long	97                              @ 0x61
	.long	8364                            @ 0x20ac
	.long	8364                            @ 0x20ac
	.long	0                               @ 0x0
	.size	.L.str.31, 16

	.type	.L.str.33,%object               @ @.str.33
	.p2align	2, 0x0
.L.str.33:
	.long	91                              @ 0x5b
	.long	37                              @ 0x25
	.long	53                              @ 0x35
	.long	115                             @ 0x73
	.long	124                             @ 0x7c
	.long	37                              @ 0x25
	.long	45                              @ 0x2d
	.long	52                              @ 0x34
	.long	108                             @ 0x6c
	.long	99                              @ 0x63
	.long	124                             @ 0x7c
	.long	37                              @ 0x25
	.long	46                              @ 0x2e
	.long	50                              @ 0x32
	.long	108                             @ 0x6c
	.long	115                             @ 0x73
	.long	124                             @ 0x7c
	.long	37                              @ 0x25
	.long	46                              @ 0x2e
	.long	51                              @ 0x33
	.long	115                             @ 0x73
	.long	124                             @ 0x7c
	.long	37                              @ 0x25
	.long	48                              @ 0x30
	.long	53                              @ 0x35
	.long	100                             @ 0x64
	.long	124                             @ 0x7c
	.long	37                              @ 0x25
	.long	108                             @ 0x6c
	.long	115                             @ 0x73
	.long	93                              @ 0x5d
	.long	0                               @ 0x0
	.size	.L.str.33, 128

	.type	.L.str.34,%object               @ @.str.34
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.34:
	.asciz	"\303\251"
	.size	.L.str.34, 3

	.type	.L.str.35,%object               @ @.str.35
	.section	.rodata.str4.4,"aMS",%progbits,4
	.p2align	2, 0x0
.L.str.35:
	.long	8364                            @ 0x20ac
	.long	8364                            @ 0x20ac
	.long	8364                            @ 0x20ac
	.long	0                               @ 0x0
	.size	.L.str.35, 16

	.type	.L.str.36,%object               @ @.str.36
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.36:
	.asciz	"\303\251\303\251\303\251\303\251"
	.size	.L.str.36, 9

	.type	.L.str.37,%object               @ @.str.37
	.section	.rodata.str4.4,"aMS",%progbits,4
	.p2align	2, 0x0
.L.str.37:
	.long	8364                            @ 0x20ac
	.long	0                               @ 0x0
	.size	.L.str.37, 8

	.type	.L.str.38,%object               @ @.str.38
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.38:
	.asciz	" %d %ls"
	.size	.L.str.38, 8

	.type	.L.str.39,%object               @ @.str.39
.L.str.39:
	.asciz	" %d\n"
	.size	.L.str.39, 5

	.type	.L.str.40,%object               @ @.str.40
	.section	.rodata.str4.4,"aMS",%progbits,4
	.p2align	2, 0x0
.L.str.40:
	.long	37                              @ 0x25
	.long	100                             @ 0x64
	.long	0                               @ 0x0
	.size	.L.str.40, 12

	.type	.L.str.41,%object               @ @.str.41
	.p2align	2, 0x0
.L.str.41:
	.long	49                              @ 0x31
	.long	50                              @ 0x32
	.long	32                              @ 0x20
	.long	8364                            @ 0x20ac
	.long	8364                            @ 0x20ac
	.long	8364                            @ 0x20ac
	.long	32                              @ 0x20
	.long	120                             @ 0x78
	.long	32                              @ 0x20
	.long	48                              @ 0x30
	.long	120                             @ 0x78
	.long	49                              @ 0x31
	.long	102                             @ 0x66
	.long	0                               @ 0x0
	.size	.L.str.41, 56

	.type	.L.str.42,%object               @ @.str.42
	.p2align	2, 0x0
.L.str.42:
	.long	37                              @ 0x25
	.long	100                             @ 0x64
	.long	32                              @ 0x20
	.long	37                              @ 0x25
	.long	50                              @ 0x32
	.long	108                             @ 0x6c
	.long	115                             @ 0x73
	.long	37                              @ 0x25
	.long	110                             @ 0x6e
	.long	37                              @ 0x25
	.long	115                             @ 0x73
	.long	32                              @ 0x20
	.long	37                              @ 0x25
	.long	42                              @ 0x2a
	.long	99                              @ 0x63
	.long	32                              @ 0x20
	.long	37                              @ 0x25
	.long	105                             @ 0x69
	.long	0                               @ 0x0
	.size	.L.str.42, 76

	.type	.L.str.43,%object               @ @.str.43
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.43:
	.asciz	" %d %ls %d %s %d\n"
	.size	.L.str.43, 18

	.type	.L.str.44,%object               @ @.str.44
.L.str.44:
	.asciz	"\303\251\303\250 abc"
	.size	.L.str.44, 9

	.type	.L.str.45,%object               @ @.str.45
.L.str.45:
	.asciz	"%ls %l[a-b]"
	.size	.L.str.45, 12

	.type	.L.str.46,%object               @ @.str.46
.L.str.46:
	.asciz	" %x %x %d %ls\n"
	.size	.L.str.46, 15

	.type	.L.str.47,%object               @ @.str.47
.L.str.47:
	.asciz	"lasm-wide.txt"
	.size	.L.str.47, 14

	.type	.L.str.48,%object               @ @.str.48
.L.str.48:
	.asciz	"w"
	.size	.L.str.48, 2

	.type	.L.str.49,%object               @ @.str.49
	.section	.rodata.str4.4,"aMS",%progbits,4
	.p2align	2, 0x0
.L.str.49:
	.long	37                              @ 0x25
	.long	108                             @ 0x6c
	.long	115                             @ 0x73
	.long	32                              @ 0x20
	.long	37                              @ 0x25
	.long	100                             @ 0x64
	.long	32                              @ 0x20
	.long	37                              @ 0x25
	.long	115                             @ 0x73
	.long	10                              @ 0xa
	.long	0                               @ 0x0
	.size	.L.str.49, 44

	.type	.L.str.50,%object               @ @.str.50
	.p2align	2, 0x0
.L.str.50:
	.long	116                             @ 0x74
	.long	119                             @ 0x77
	.long	111                             @ 0x6f
	.long	8364                            @ 0x20ac
	.long	32                              @ 0x20
	.long	56                              @ 0x38
	.long	0                               @ 0x0
	.size	.L.str.50, 28

	.type	.L.str.51,%object               @ @.str.51
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.51:
	.asciz	"r"
	.size	.L.str.51, 2

	.type	.L.str.52,%object               @ @.str.52
.L.str.52:
	.asciz	"read"
	.size	.L.str.52, 5

	.type	.L.str.53,%object               @ @.str.53
.L.str.53:
	.asciz	"none"
	.size	.L.str.53, 5

	.type	.L.str.54,%object               @ @.str.54
.L.str.54:
	.asciz	" %s %d %ls"
	.size	.L.str.54, 11

	.type	.L.str.55,%object               @ @.str.55
	.section	.rodata.str4.4,"aMS",%progbits,4
	.p2align	2, 0x0
.L.str.55:
	.long	37                              @ 0x25
	.long	108                             @ 0x6c
	.long	115                             @ 0x73
	.long	32                              @ 0x20
	.long	37                              @ 0x25
	.long	100                             @ 0x64
	.long	0                               @ 0x0
	.size	.L.str.55, 28

	.type	.L.str.56,%object               @ @.str.56
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.56:
	.asciz	"%d %ls %d"
	.size	.L.str.56, 10

	.type	.L.str.57,%object               @ @.str.57
.L.str.57:
	.asciz	" %x"
	.size	.L.str.57, 4

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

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
	.file	"files.c"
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
	mov	r0, #0
	mov	r6, #0
	bl	fflush
	ldr	r5, .LCPI0_0
	mov	r0, #4
	mov	r1, #1
	mov	r3, #13
.LPC0_0:
	add	r5, pc, r5
	mov	r2, r5
	bl	syscall
	ldr	r4, .LCPI0_1
	mov	r1, r0
.LPC0_1:
	add	r4, pc, r4
	mov	r0, r4
	bl	printf
	mov	r0, #4
	mov	r1, #99
	mov	r2, r5
	mov	r3, #1
	bl	syscall
	mov	r1, r0
	ldr	r0, .LCPI0_2
.LPC0_2:
	add	r0, pc, r0
	bl	printf
	str	r6, [sp, #12]
	add	r1, sp, #104
	str	r6, [sp, #8]
	add	r2, sp, #100
	str	r6, [sp, #96]
	add	r3, sp, #88
	str	r6, [sp, #84]
	ldr	r0, .LCPI0_3
.LPC0_3:
	add	r0, pc, r0
	bl	scanf
	mov	r1, r0
	mov	r0, r4
	bl	printf
	ldr	r0, [sp, #88]
	ldr	r3, [sp, #92]
	stm	sp, {r0, r3}
	ldr	r1, [sp, #104]
	ldr	r2, [sp, #100]
	ldr	r0, .LCPI0_4
.LPC0_4:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_5
	add	r5, sp, #16
.LPC0_5:
	add	r0, pc, r0
	mov	r1, r5
	bl	scanf
	mov	r1, r0
	mov	r0, r4
	bl	printf
	ldr	r0, .LCPI0_6
	mov	r1, r5
.LPC0_6:
	add	r0, pc, r0
	bl	printf
	bl	getchar
	mov	r1, r0
	ldr	r0, .LCPI0_7
.LPC0_7:
	add	r0, pc, r0
	bl	printf
	ldr	r6, .LCPI0_8
	mov	r0, #33
.LPC0_8:
	ldr	r6, [pc, r6]
	ldr	r1, [r6]
	bl	ungetc
	mov	r1, r0
	ldr	r0, .LCPI0_9
.LPC0_9:
	add	r0, pc, r0
	bl	printf
	bl	getchar
	mov	r1, r0
	ldr	r0, .LCPI0_10
.LPC0_10:
	add	r0, pc, r0
	bl	printf
	add	r4, sp, #96
	add	r5, sp, #84
	ldr	r2, [r6]
	mov	r0, r4
	mov	r1, r5
	bl	getline
	mov	r1, r0
	ldr	r2, [sp, #96]
	ldr	r0, .LCPI0_11
.LPC0_11:
	add	r0, pc, r0
	bl	printf
	ldr	r2, [r6]
	mov	r0, r4
	mov	r1, r5
	bl	getline
	mov	r1, r0
	ldr	r0, [sp, #96]
	add	r0, r0, r1
	ldrb	r0, [r0, #-1]
	sub	r0, r0, #121
	clz	r0, r0
	lsr	r2, r0, #5
	ldr	r0, .LCPI0_12
.LPC0_12:
	add	r0, pc, r0
	bl	printf
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	bl	getchar
	cmn	r0, #1
	beq	.LBB0_3
@ %bb.2:                                @   in Loop: Header=BB0_1 Depth=1
	bl	putchar
	b	.LBB0_1
.LBB0_3:
	ldr	r0, [r6]
	bl	feof
	ldr	r10, .LCPI0_13
	add	r1, sp, #104
	mov	r4, r0
.LPC0_13:
	add	r10, pc, r10
	mov	r0, r10
	bl	scanf
	mov	r2, r0
	ldr	r0, .LCPI0_14
	cmp	r4, #0
	movwne	r4, #1
.LPC0_14:
	add	r0, pc, r0
	mov	r1, r4
	bl	printf
	ldr	r0, [sp, #96]
	bl	free
	ldr	r11, .LCPI0_15
.LPC0_15:
	add	r11, pc, r11
	mov	r0, r11
	bl	remove
	ldr	r9, .LCPI0_16
	mov	r0, r11
.LPC0_16:
	add	r9, pc, r9
	mov	r1, r9
	bl	fopen
	clz	r0, r0
	lsr	r4, r0, #5
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_17
	mov	r1, r4
.LPC0_17:
	add	r0, pc, r0
	bl	printf
	ldr	r1, .LCPI0_18
	mov	r0, r11
.LPC0_18:
	add	r1, pc, r1
	bl	fopen
	ldr	r1, .LCPI0_19
	mov	r2, #42
	mov	r3, #255
	mov	r4, r0
.LPC0_19:
	add	r1, pc, r1
	bl	fprintf
	ldr	r8, .LCPI0_20
	mov	r1, r0
.LPC0_20:
	add	r8, pc, r8
	mov	r0, r8
	bl	printf
	mov	r0, r4
	bl	fflush
	mov	r0, r4
	bl	ftell
	mov	r7, r0
	mov	r0, r4
	bl	fgetc
	mov	r2, r0
	ldr	r0, .LCPI0_21
	mov	r1, r7
.LPC0_21:
	add	r0, pc, r0
	bl	printf
	mov	r0, r4
	bl	rewind
	add	r7, sp, #16
	mov	r1, #64
	mov	r2, r4
	mov	r0, r7
	bl	fgets
	mov	r1, r0
	ldr	r0, .LCPI0_22
.LPC0_22:
	add	r0, pc, r0
	bl	printf
	ldr	r1, .LCPI0_23
	add	r2, sp, #12
	add	r3, sp, #8
	mov	r0, r4
.LPC0_23:
	add	r1, pc, r1
	bl	fscanf
	mov	r1, r0
	mov	r0, r10
	bl	printf
	mov	r0, r4
	ldr	r6, [sp, #12]
	ldr	r5, [sp, #8]
	bl	ftell
	mov	r3, r0
	ldr	r0, .LCPI0_24
	mov	r1, r6
	mov	r2, r5
.LPC0_24:
	add	r0, pc, r0
	bl	printf
	mov	r0, r4
	mvn	r1, #3
	mov	r2, #2
	bl	fseek
	mov	r0, r7
	mov	r1, #0
	mov	r2, #64
	bl	memset
	mov	r0, r7
	mov	r1, #1
	mov	r2, #10
	mov	r3, r4
	bl	fread
	mov	r1, r0
	mov	r0, r10
	bl	printf
	mov	r0, r4
	bl	feof
	mov	r5, r0
	mov	r0, r4
	bl	ferror
	cmp	r5, #0
	mov	r3, r0
	movwne	r5, #1
	cmp	r0, #0
	ldr	r0, .LCPI0_25
	movwne	r3, #1
	mov	r1, r7
	mov	r2, r5
.LPC0_25:
	add	r0, pc, r0
	bl	printf
	mov	r0, r4
	mov	r1, #6
	mov	r2, #0
	bl	fseek
	ldr	r0, .LCPI0_26
	mov	r1, #1
	mov	r2, #4
	mov	r3, r4
.LPC0_26:
	add	r0, pc, r0
	bl	fwrite
	mov	r0, r4
	bl	fclose
	ldr	r1, .LCPI0_27
	mov	r0, r11
.LPC0_27:
	add	r1, pc, r1
	bl	fopen
	mov	r4, r0
	ldr	r0, .LCPI0_28
	mov	r1, #2
	mov	r2, #1
.LPC0_28:
	add	r0, pc, r0
	mov	r3, r4
	bl	fwrite
	mov	r0, r4
	bl	fflush
	mov	r0, r4
	bl	ftell
	mov	r1, r0
	ldr	r0, .LCPI0_29
.LPC0_29:
	add	r0, pc, r0
	bl	printf
	mov	r0, r4
	bl	fclose
	ldr	r4, .LCPI0_30
	mov	r0, r11
.LPC0_30:
	add	r4, pc, r4
	mov	r1, r4
	bl	rename
	mov	r0, r11
	mov	r1, r9
	bl	fopen
	clz	r0, r0
	lsr	r1, r0, #5
	mov	r0, r8
	bl	printf
	mov	r0, r4
	mov	r1, r9
	bl	fopen
	mov	r4, r0
	mov	r0, r7
	mov	r1, #8
	mov	r2, r4
	bl	fgets
	cmp	r0, #0
	beq	.LBB0_6
@ %bb.4:
	ldr	r5, .LCPI0_31
	add	r6, sp, #16
.LPC0_31:
	add	r5, pc, r5
.LBB0_5:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r6
	bl	printf
	mov	r0, r6
	mov	r1, #8
	mov	r2, r4
	bl	fgets
	cmp	r0, #0
	bne	.LBB0_5
.LBB0_6:
	ldr	r0, .LCPI0_32
	mov	r1, #1
	mov	r2, #1
	mov	r3, r4
.LPC0_32:
	add	r0, pc, r0
	bl	fwrite
	mov	r1, r0
	ldr	r0, .LCPI0_33
.LPC0_33:
	add	r0, pc, r0
	bl	printf
	mov	r0, r4
	bl	ferror
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI0_34
	movwne	r1, #1
.LPC0_34:
	add	r0, pc, r0
	bl	printf
	mov	r0, r4
	bl	clearerr
	mov	r0, r4
	bl	ferror
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI0_35
	movwne	r1, #1
.LPC0_35:
	add	r0, pc, r0
	bl	printf
	mov	r0, r4
	bl	fclose
	ldr	r4, .LCPI0_36
.LPC0_36:
	add	r4, pc, r4
	mov	r0, r4
	bl	remove
	mov	r5, r0
	str	r0, [sp, #12]
	mov	r0, r4
	bl	remove
	mov	r2, r0
	ldr	r0, .LCPI0_37
	mov	r1, r5
.LPC0_37:
	add	r0, pc, r0
	bl	printf
	mov	r0, #22
	bl	strerror
	mov	r4, r0
	mov	r0, #0
	bl	strerror
	mov	r5, r0
	movw	r0, #1234
	bl	strerror
	mov	r3, r0
	ldr	r0, .LCPI0_38
	mov	r1, r4
	mov	r2, r5
.LPC0_38:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	add	sp, sp, #108
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.7:
.LCPI0_0:
	.long	main.hello-(.LPC0_0+8)
.LCPI0_1:
	.long	.L.str-(.LPC0_1+8)
.LCPI0_2:
	.long	.L.str.1-(.LPC0_2+8)
.LCPI0_3:
	.long	.L.str.24-(.LPC0_3+8)
.LCPI0_4:
	.long	.L.str.25-(.LPC0_4+8)
.LCPI0_5:
	.long	.L.str.26-(.LPC0_5+8)
.LCPI0_6:
	.long	.L.str.27-(.LPC0_6+8)
.LCPI0_7:
	.long	.L.str.28-(.LPC0_7+8)
.LCPI0_8:
.Ltmp0:
	.long	stdin(GOT_PREL)-((.LPC0_8+8)-.Ltmp0)
.LCPI0_9:
	.long	.L.str.21-(.LPC0_9+8)
.LCPI0_10:
	.long	.L.str.29-(.LPC0_10+8)
.LCPI0_11:
	.long	.L.str.30-(.LPC0_11+8)
.LCPI0_12:
	.long	.L.str.8-(.LPC0_12+8)
.LCPI0_13:
	.long	.L.str-(.LPC0_13+8)
.LCPI0_14:
	.long	.L.str.22-(.LPC0_14+8)
.LCPI0_15:
	.long	.L.str.2-(.LPC0_15+8)
.LCPI0_16:
	.long	.L.str.3-(.LPC0_16+8)
.LCPI0_17:
	.long	.L.str.4-(.LPC0_17+8)
.LCPI0_18:
	.long	.L.str.5-(.LPC0_18+8)
.LCPI0_19:
	.long	.L.str.7-(.LPC0_19+8)
.LCPI0_20:
	.long	.L.str.6-(.LPC0_20+8)
.LCPI0_21:
	.long	.L.str.8-(.LPC0_21+8)
.LCPI0_22:
	.long	.L.str.9-(.LPC0_22+8)
.LCPI0_23:
	.long	.L.str.10-(.LPC0_23+8)
.LCPI0_24:
	.long	.L.str.11-(.LPC0_24+8)
.LCPI0_25:
	.long	.L.str.12-(.LPC0_25+8)
.LCPI0_26:
	.long	.L.str.13-(.LPC0_26+8)
.LCPI0_27:
	.long	.L.str.14-(.LPC0_27+8)
.LCPI0_28:
	.long	.L.str.15-(.LPC0_28+8)
.LCPI0_29:
	.long	.L.str.16-(.LPC0_29+8)
.LCPI0_30:
	.long	.L.str.17-(.LPC0_30+8)
.LCPI0_31:
	.long	.L.str.18-(.LPC0_31+8)
.LCPI0_32:
	.long	.L.str.20-(.LPC0_32+8)
.LCPI0_33:
	.long	.L.str.19-(.LPC0_33+8)
.LCPI0_34:
	.long	.L.str.21-(.LPC0_34+8)
.LCPI0_35:
	.long	.L.str.1-(.LPC0_35+8)
.LCPI0_36:
	.long	.L.str.17-(.LPC0_36+8)
.LCPI0_37:
	.long	.L.str.22-(.LPC0_37+8)
.LCPI0_38:
	.long	.L.str.23-(.LPC0_38+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	main.hello,%object              @ @main.hello
	.section	.rodata,"a",%progbits
main.hello:
	.asciz	"from syscall\n"
	.size	main.hello, 14

	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"%d"
	.size	.L.str, 3

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	" %d\n"
	.size	.L.str.1, 5

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"lasm-test.txt"
	.size	.L.str.2, 14

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"r"
	.size	.L.str.3, 2

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"%d %s\n"
	.size	.L.str.4, 7

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"w+"
	.size	.L.str.5, 3

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"%d\n"
	.size	.L.str.6, 4

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"first line\nsecond %d %x\nlast"
	.size	.L.str.7, 29

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"%ld %d\n"
	.size	.L.str.8, 8

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"%s"
	.size	.L.str.9, 3

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"second %d %x"
	.size	.L.str.10, 13

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	" %d %d %ld\n"
	.size	.L.str.11, 12

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	" %s %d %d\n"
	.size	.L.str.12, 11

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"LINE"
	.size	.L.str.13, 5

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"a"
	.size	.L.str.14, 2

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"!\n"
	.size	.L.str.15, 3

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"%ld\n"
	.size	.L.str.16, 5

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"lasm-test-2.txt"
	.size	.L.str.17, 16

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"[%s]"
	.size	.L.str.18, 5

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"\n%d"
	.size	.L.str.19, 4

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"x"
	.size	.L.str.20, 2

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	" %d"
	.size	.L.str.21, 4

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"%d %d\n"
	.size	.L.str.22, 7

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	"%s, %s, %s\n"
	.size	.L.str.23, 12

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"%d + %d = %lf"
	.size	.L.str.24, 14

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	" %d %d %g\n"
	.size	.L.str.25, 11

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.asciz	"%5s"
	.size	.L.str.26, 4

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	" %s"
	.size	.L.str.27, 4

	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	" %c"
	.size	.L.str.28, 4

	.type	.L.str.29,%object               @ @.str.29
.L.str.29:
	.asciz	" %c\n"
	.size	.L.str.29, 5

	.type	.L.str.30,%object               @ @.str.30
.L.str.30:
	.asciz	"%ld %s"
	.size	.L.str.30, 7

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym main.hello
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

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
	.file	"streams_c.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#164
	sub	sp, sp, #164
	mov	r0, #0
	movw	r1, #511
	str	r0, [sp, #60]
	str	r0, [sp, #56]
	ldr	r0, .LCPI0_0
.LPC0_0:
	add	r0, pc, r0
	bl	mkdir
	ldr	r0, .LCPI0_1
	ldr	r1, .LCPI0_2
.LPC0_1:
	add	r0, pc, r0
.LPC0_2:
	add	r1, pc, r1
	bl	fopen
	mov	r4, r0
	bl	flockfile
	mov	r0, r4
	bl	ftrylockfile
	mov	r2, r0
	ldr	r0, .LCPI0_3
	cmp	r4, #0
	mov	r1, r4
.LPC0_3:
	add	r0, pc, r0
	movwne	r1, #1
	bl	printf
	ldr	r6, .LCPI0_4
	mov	r1, #102
	mvn	r5, #0
.LPC0_4:
	add	r6, pc, r6
	b	.LBB0_3
.LBB0_1:                                @   in Loop: Header=BB0_3 Depth=1
	add	r2, r0, #1
	str	r2, [r4, #20]
	strb	r1, [r0]
.LBB0_2:                                @   in Loop: Header=BB0_3 Depth=1
	ldrb	r1, [r6, -r5]
	sub	r5, r5, #1
	cmn	r5, #19
	beq	.LBB0_5
.LBB0_3:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r4, #20]
	ldr	r3, [r4, #24]
	cmp	r0, r3
	blo	.LBB0_1
@ %bb.4:                                @   in Loop: Header=BB0_3 Depth=1
	mov	r0, r4
	bl	__overflow
	b	.LBB0_2
.LBB0_5:
	mov	r0, #116
	mov	r1, r4
	bl	putc_unlocked
	ldr	r0, .LCPI0_5
	mov	r1, r4
.LPC0_5:
	add	r0, pc, r0
	bl	fputs_unlocked
	ldr	r0, .LCPI0_6
	mov	r1, #1
	mov	r2, #3
	mov	r3, r4
.LPC0_6:
	add	r0, pc, r0
	bl	fwrite_unlocked
	mov	r0, r4
	bl	funlockfile
	mov	r0, r4
	bl	ftell
	mov	r1, r0
	ldr	r0, .LCPI0_7
.LPC0_7:
	add	r0, pc, r0
	bl	printf
	mov	r0, r4
	mov	r1, #0
	mov	r2, #0
	bl	fseek
	mov	r0, r4
	bl	getc_unlocked
	mov	r5, r0
	ldrd	r0, r1, [r4, #4]
	cmp	r0, r1
	bhs	.LBB0_7
@ %bb.6:
	add	r1, r0, #1
	str	r1, [r4, #4]
	ldrb	r2, [r0]
	b	.LBB0_8
.LBB0_7:
	mov	r0, r4
	bl	__uflow
	mov	r2, r0
.LBB0_8:
	ldr	r0, [r4]
	mov	r1, r5
	ubfx	r3, r0, #4, #1
	ldr	r0, .LCPI0_8
.LPC0_8:
	add	r0, pc, r0
	bl	printf
	add	r5, sp, #60
	add	r6, sp, #56
	mov	r2, #10
	mov	r3, r4
	mov	r0, r5
	mov	r1, r6
	bl	__getdelim
	ldr	r7, .LCPI0_9
	mov	r1, r0
.LPC0_9:
	add	r7, pc, r7
	mov	r0, r7
	bl	printf
	ldr	r1, [sp, #60]
	ldr	r0, .LCPI0_10
.LPC0_10:
	add	r0, pc, r0
	bl	printf
	mov	r0, r5
	mov	r1, r6
	mov	r2, #58
	mov	r3, r4
	bl	__getdelim
	mov	r1, r0
	mov	r0, r7
	bl	printf
	ldr	r0, [sp, #60]
	bl	puts
	add	r0, sp, #64
	mov	r1, #1
	mov	r2, #50
	mov	r3, r4
	bl	fread_unlocked
	mov	r1, r0
	ldr	r0, .LCPI0_11
.LPC0_11:
	add	r0, pc, r0
	bl	printf
	mov	r0, r4
	bl	feof_unlocked
	mov	r5, r0
	ldr	r0, [r4]
	cmp	r5, #0
	movwne	r5, #1
	ubfx	r6, r0, #4, #1
	mov	r0, r4
	bl	ferror_unlocked
	mov	r7, r0
	ldrd	r0, r1, [r4, #4]
	cmp	r0, r1
	bhs	.LBB0_10
@ %bb.9:
	add	r1, r0, #1
	str	r1, [r4, #4]
	ldrb	r0, [r0]
	b	.LBB0_11
.LBB0_10:
	mov	r0, r4
	bl	__uflow
.LBB0_11:
	str	r0, [sp]
	mov	r1, r5
	ldr	r0, .LCPI0_12
	mov	r2, r6
	mov	r3, r7
.LPC0_12:
	add	r0, pc, r0
	bl	printf
	mov	r0, r4
	bl	clearerr_unlocked
	ldr	r0, [r4]
	ubfx	r1, r0, #4, #1
	ubfx	r2, r0, #5, #1
	ldr	r0, .LCPI0_13
.LPC0_13:
	add	r0, pc, r0
	bl	printf
	mov	r0, #122
	mov	r1, r4
	bl	ungetc
	mov	r1, r0
	ldr	r0, .LCPI0_14
.LPC0_14:
	add	r0, pc, r0
	bl	printf
	ldrd	r0, r1, [r4, #4]
	cmp	r0, r1
	bhs	.LBB0_13
@ %bb.12:
	add	r1, r0, #1
	str	r1, [r4, #4]
	ldrb	r5, [r0]
	b	.LBB0_14
.LBB0_13:
	mov	r0, r4
	bl	__uflow
	mov	r5, r0
.LBB0_14:
	mov	r0, r4
	bl	fileno_unlocked
	mov	r6, r0
	mov	r0, r4
	bl	fileno
	sub	r0, r6, r0
	mov	r1, r5
	clz	r0, r0
	lsr	r2, r0, #5
	ldr	r0, .LCPI0_15
.LPC0_15:
	add	r0, pc, r0
	bl	printf
	mov	r0, r4
	bl	fclose
	ldr	r0, .LCPI0_16
	ldr	r10, .LCPI0_17
.LPC0_16:
	add	r0, pc, r0
.LPC0_17:
	add	r10, pc, r10
	mov	r1, r10
	bl	fopen
	mov	r4, r0
	mov	r0, #120
	mov	r1, r4
	bl	fputc
	ldr	r7, .LCPI0_18
	mov	r1, r0
.LPC0_18:
	add	r7, pc, r7
	mov	r0, r7
	bl	printf
	mov	r0, r4
	ldr	r5, [r4]
	bl	ferror
	mov	r2, r0
	cmp	r0, #0
	ubfx	r1, r5, #5, #1
	ldr	r0, .LCPI0_19
	movwne	r2, #1
.LPC0_19:
	add	r0, pc, r0
	bl	printf
	ldr	r5, .LCPI0_20
	mov	r2, r4
	ldr	r1, .LCPI0_21
.LPC0_20:
	add	r5, pc, r5
.LPC0_21:
	add	r1, pc, r1
	mov	r0, r5
	bl	freopen
	ldr	r1, .LCPI0_22
	mov	r2, #12
	ldr	r3, .LCPI0_23
	mov	r4, r0
.LPC0_22:
	add	r1, pc, r1
.LPC0_23:
	add	r3, pc, r3
	bl	fprintf
	mov	r0, r5
	mov	r1, r10
	mov	r2, r4
	bl	freopen
	mov	r4, #0
	add	r11, sp, #52
	str	r4, [sp, #52]
	add	r9, sp, #64
	ldr	r1, .LCPI0_24
	mov	r2, r11
	mov	r3, r9
	mov	r6, r0
.LPC0_24:
	add	r1, pc, r1
	bl	fscanf
	mov	r1, r0
	mov	r0, r7
	bl	printf
	ldr	r1, [sp, #52]
	mov	r2, r9
	ldr	r0, .LCPI0_25
.LPC0_25:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_26
	mov	r1, r10
	mov	r2, r6
.LPC0_26:
	add	r0, pc, r0
	bl	freopen
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI0_27
.LPC0_27:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_28
	add	r8, sp, #32
.LPC0_28:
	add	r0, pc, r0
	mov	r1, r8
	ldm	r0, {r2, r3, r5, r6, r7}
	mov	r0, r8
	stm	r1, {r2, r3, r5, r6, r7}
	mov	r1, #13
	mov	r2, r10
	bl	fmemopen
	ldr	r1, .LCPI0_29
	mov	r2, r11
	mov	r3, r9
	mov	r7, r0
.LPC0_29:
	add	r1, pc, r1
	bl	fscanf
	mov	r1, r0
	ldr	r0, .LCPI0_30
.LPC0_30:
	add	r0, pc, r0
	bl	printf
	ldr	r1, [sp, #52]
	mov	r2, r9
	ldr	r0, .LCPI0_31
.LPC0_31:
	add	r0, pc, r0
	bl	printf
	mov	r0, r9
	mov	r1, #100
	mov	r2, r7
	bl	fgets
	mov	r0, r7
	bl	fgetc
	mov	r6, r0
	mov	r0, r7
	bl	ftell
	mov	r3, r0
	ldr	r0, .LCPI0_32
	mov	r1, r9
	mov	r2, r6
.LPC0_32:
	add	r0, pc, r0
	bl	printf
	mov	r0, r7
	bl	fclose
	ldr	r2, .LCPI0_33
	mov	r0, r8
	mov	r1, #20
.LPC0_33:
	add	r2, pc, r2
	bl	fmemopen
	mov	r1, #0
	mov	r2, #2
	mov	r3, #0
	mov	r7, r0
	bl	setvbuf
	ldr	r1, .LCPI0_34
	mov	r0, r7
	mov	r2, #42
.LPC0_34:
	add	r1, pc, r1
	bl	fprintf
	mov	r0, r7
	bl	fflush
	mov	r0, r7
	bl	ftell
	mov	r2, r0
	ldr	r0, .LCPI0_35
	mov	r1, r8
.LPC0_35:
	add	r0, pc, r0
	bl	printf
	mov	r0, r7
	bl	fclose
	ldr	r2, .LCPI0_36
	mov	r0, r8
	mov	r1, #20
.LPC0_36:
	add	r2, pc, r2
	bl	fmemopen
	mov	r6, r0
	ldr	r0, .LCPI0_37
	mov	r1, #5
	mov	r2, #1
.LPC0_37:
	add	r0, pc, r0
	mov	r3, r6
	bl	fwrite
	mov	r0, r6
	mov	r1, #1
	mov	r2, #0
	bl	fseek
	mov	r0, r9
	mov	r1, #100
	mov	r2, r6
	bl	fgets
	mov	r0, r6
	bl	fclose
	ldr	r0, .LCPI0_38
	mov	r1, r8
	mov	r2, r9
.LPC0_38:
	add	r0, pc, r0
	bl	printf
	add	r0, sp, #28
	add	r1, sp, #24
	str	r4, [sp, #28]
	str	r4, [sp, #24]
	bl	open_memstream
	ldr	r6, .LCPI0_39
	mov	r5, r0
.LPC0_39:
	add	r6, pc, r6
.LBB0_15:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r6
	mov	r2, r4
	bl	fprintf
	add	r4, r4, #1
	cmp	r4, #100
	bne	.LBB0_15
@ %bb.16:
	mov	r0, r5
	bl	fflush
	ldr	r1, [sp, #24]
	ldr	r2, [sp, #28]
	add	r0, r2, r1
	sub	r3, r0, #6
	ldr	r0, .LCPI0_40
.LPC0_40:
	add	r0, pc, r0
	bl	printf
	mov	r0, r5
	mov	r1, #0
	mov	r2, #0
	mov	r10, #0
	bl	fseek
	ldr	r0, .LCPI0_41
	mov	r1, #2
	mov	r2, #1
	mov	r3, r5
.LPC0_41:
	add	r0, pc, r0
	bl	fwrite
	mov	r0, r5
	bl	fclose
	ldr	r1, [sp, #24]
	ldr	r2, [sp, #28]
	ldr	r0, .LCPI0_42
.LPC0_42:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [sp, #28]
	bl	free
	add	r0, sp, #20
	add	r1, sp, #24
	str	r10, [sp, #20]
	bl	open_wmemstream
	ldr	r1, .LCPI0_43
	mov	r2, #7
	ldr	r3, .LCPI0_44
	mov	r4, r0
.LPC0_43:
	add	r1, pc, r1
.LPC0_44:
	add	r3, pc, r3
	bl	fwprintf
	mov	r0, r4
	bl	fclose
	ldr	r1, [sp, #24]
	ldr	r2, [sp, #20]
	ldr	r0, .LCPI0_45
.LPC0_45:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [sp, #20]
	bl	free
	mov	r0, #97
	str	r10, [sp, #12]
	strb	r0, [sp, #19]
	add	r0, sp, #19
	str	r10, [sp, #8]
	mov	r3, #0
	str	r10, [sp]
	str	r10, [sp, #4]
	ldr	r8, .LCPI0_46
	ldr	r2, .LCPI0_47
.LPC0_46:
	add	r8, pc, r8
.LPC0_47:
	add	r2, pc, r2
	mov	r1, r8
	bl	fopencookie
	add	r4, sp, #64
	mov	r7, r0
	mov	r1, #100
	mov	r2, r7
	mov	r0, r4
	bl	fgets
	mov	r1, r0
	ldr	r0, .LCPI0_48
.LPC0_48:
	add	r0, pc, r0
	bl	printf
	mov	r0, r7
	bl	feof
	ldr	r6, .LCPI0_49
	mov	r1, r0
	cmp	r0, #0
.LPC0_49:
	add	r6, pc, r6
	movwne	r1, #1
	mov	r0, r6
	bl	printf
	mov	r0, r7
	bl	fclose
	ldr	r11, .LCPI0_50
	add	r0, sp, #8
	mov	r2, #0
.LPC0_50:
	add	r11, pc, r11
	strd	r10, r11, [sp]
	ldr	r7, .LCPI0_51
	ldr	r3, .LCPI0_52
.LPC0_51:
	add	r7, pc, r7
.LPC0_52:
	add	r3, pc, r3
	mov	r1, r7
	bl	fopencookie
	mov	r5, r0
	ldr	r0, .LCPI0_53
	mov	r1, #5
	mov	r2, #1
.LPC0_53:
	add	r0, pc, r0
	mov	r3, r5
	bl	fwrite
	mov	r0, r5
	bl	fclose
	ldr	r1, [sp, #8]
	ldr	r2, [sp, #12]
	ldr	r3, .LCPI0_54
.LPC0_54:
	ldr	r3, [pc, r3]
	ldr	r0, .LCPI0_55
.LPC0_55:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_56
.LPC0_56:
	ldr	r0, [pc, r0]
	ldr	r1, [r0]
	ldr	r0, .LCPI0_57
	cmp	r1, #0
.LPC0_57:
	add	r0, pc, r0
	movwne	r1, #1
	bl	printf
	mov	r0, #111
	bl	putchar_unlocked
	mov	r0, #107
	bl	putchar_unlocked
	mov	r0, #10
	bl	putchar_unlocked
	bl	getchar_unlocked
	mov	r1, r0
	mov	r0, r6
	bl	printf
	ldr	r5, .LCPI0_58
.LPC0_58:
	ldr	r5, [pc, r5]
	ldr	r0, [r5]
	bl	fflush
	ldr	r2, [r5]
	mov	r1, r7
	ldr	r6, .LCPI0_59
.LPC0_59:
	add	r6, pc, r6
	mov	r0, r6
	bl	freopen
	ldr	r0, .LCPI0_60
.LPC0_60:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_61
.LPC0_61:
	add	r0, pc, r0
	bl	puts
	ldr	r0, [r5]
	bl	fflush
	mov	r0, r6
	mov	r1, r8
	bl	fopen
	mov	r2, r0
	mov	r0, r4
	mov	r1, #100
	bl	fgets
	ldr	r0, .LCPI0_62
.LPC0_62:
	ldr	r0, [pc, r0]
	ldr	r1, [r0]
	mov	r0, r4
	bl	fputs
	ldrb	r0, [sp, #64]
	ldrb	r1, [sp, #78]
	eor	r0, r0, #105
	eor	r1, r1, #97
	orr	r0, r0, r1
	clz	r0, r0
	lsr	r0, r0, #5
	str	r0, [sp, #52]
	mov	r0, r6
	bl	unlink
	ldr	r0, .LCPI0_63
.LPC0_63:
	add	r0, pc, r0
	bl	unlink
	ldr	r0, .LCPI0_64
.LPC0_64:
	add	r0, pc, r0
	bl	rmdir
	ldr	r1, [sp, #52]
	mov	r0, #3
	cmp	r1, #0
	movweq	r0, #1
	add	sp, sp, #164
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.17:
.LCPI0_0:
	.long	.L.str-(.LPC0_0+8)
.LCPI0_1:
	.long	.L.str.1-(.LPC0_1+8)
.LCPI0_2:
	.long	.L.str.3-(.LPC0_2+8)
.LCPI0_3:
	.long	.L.str.4-(.LPC0_3+8)
.LCPI0_4:
	.long	.L.str.5-(.LPC0_4+8)
.LCPI0_5:
	.long	.L.str.6-(.LPC0_5+8)
.LCPI0_6:
	.long	.L.str.7-(.LPC0_6+8)
.LCPI0_7:
	.long	.L.str.8-(.LPC0_7+8)
.LCPI0_8:
	.long	.L.str.9-(.LPC0_8+8)
.LCPI0_9:
	.long	.L.str.10-(.LPC0_9+8)
.LCPI0_10:
	.long	.L.str.11-(.LPC0_10+8)
.LCPI0_11:
	.long	.L.str.13-(.LPC0_11+8)
.LCPI0_12:
	.long	.L.str.14-(.LPC0_12+8)
.LCPI0_13:
	.long	.L.str.4-(.LPC0_13+8)
.LCPI0_14:
	.long	.L.str.15-(.LPC0_14+8)
.LCPI0_15:
	.long	.L.str.16-(.LPC0_15+8)
.LCPI0_16:
	.long	.L.str.1-(.LPC0_16+8)
.LCPI0_17:
	.long	.L.str.17-(.LPC0_17+8)
.LCPI0_18:
	.long	.L.str.13-(.LPC0_18+8)
.LCPI0_19:
	.long	.L.str.4-(.LPC0_19+8)
.LCPI0_20:
	.long	.L.str.2-(.LPC0_20+8)
.LCPI0_21:
	.long	.L.str.18-(.LPC0_21+8)
.LCPI0_22:
	.long	.L.str.19-(.LPC0_22+8)
.LCPI0_23:
	.long	.L.str.20-(.LPC0_23+8)
.LCPI0_24:
	.long	.L.str.21-(.LPC0_24+8)
.LCPI0_25:
	.long	.L.str.22-(.LPC0_25+8)
.LCPI0_26:
	.long	.L.str.23-(.LPC0_26+8)
.LCPI0_27:
	.long	.L.str.15-(.LPC0_27+8)
.LCPI0_28:
	.long	.L__const.main.memory-(.LPC0_28+8)
.LCPI0_29:
	.long	.L.str.24-(.LPC0_29+8)
.LCPI0_30:
	.long	.L.str.13-(.LPC0_30+8)
.LCPI0_31:
	.long	.L.str.25-(.LPC0_31+8)
.LCPI0_32:
	.long	.L.str.26-(.LPC0_32+8)
.LCPI0_33:
	.long	.L.str.18-(.LPC0_33+8)
.LCPI0_34:
	.long	.L.str.27-(.LPC0_34+8)
.LCPI0_35:
	.long	.L.str.28-(.LPC0_35+8)
.LCPI0_36:
	.long	.L.str.29-(.LPC0_36+8)
.LCPI0_37:
	.long	.L.str.30-(.LPC0_37+8)
.LCPI0_38:
	.long	.L.str.31-(.LPC0_38+8)
.LCPI0_39:
	.long	.L.str.32-(.LPC0_39+8)
.LCPI0_40:
	.long	.L.str.33-(.LPC0_40+8)
.LCPI0_41:
	.long	.L.str.34-(.LPC0_41+8)
.LCPI0_42:
	.long	.L.str.35-(.LPC0_42+8)
.LCPI0_43:
	.long	.L.str.36-(.LPC0_43+8)
.LCPI0_44:
	.long	.L.str.37-(.LPC0_44+8)
.LCPI0_45:
	.long	.L.str.38-(.LPC0_45+8)
.LCPI0_46:
	.long	.L.str.17-(.LPC0_46+8)
.LCPI0_47:
	.long	give-(.LPC0_47+8)
.LCPI0_48:
	.long	.L.str.39-(.LPC0_48+8)
.LCPI0_49:
	.long	.L.str.15-(.LPC0_49+8)
.LCPI0_50:
	.long	end-(.LPC0_50+8)
.LCPI0_51:
	.long	.L.str.18-(.LPC0_51+8)
.LCPI0_52:
	.long	take-(.LPC0_52+8)
.LCPI0_53:
	.long	.L.str.40-(.LPC0_53+8)
.LCPI0_54:
	.long	closed-(.LPC0_54+8)
.LCPI0_55:
	.long	.L.str.41-(.LPC0_55+8)
.LCPI0_56:
.Ltmp0:
	.long	stdin(GOT_PREL)-((.LPC0_56+8)-.Ltmp0)
.LCPI0_57:
	.long	.L.str.13-(.LPC0_57+8)
.LCPI0_58:
.Ltmp1:
	.long	stdout(GOT_PREL)-((.LPC0_58+8)-.Ltmp1)
.LCPI0_59:
	.long	.L.str.1-(.LPC0_59+8)
.LCPI0_60:
	.long	.L.str.42-(.LPC0_60+8)
.LCPI0_61:
	.long	.L.str.43-(.LPC0_61+8)
.LCPI0_62:
.Ltmp2:
	.long	stderr(GOT_PREL)-((.LPC0_62+8)-.Ltmp2)
.LCPI0_63:
	.long	.L.str.2-(.LPC0_63+8)
.LCPI0_64:
	.long	.L.str-(.LPC0_64+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function give
	.type	give,%function
	.code	32                              @ @give
give:
	.fnstart
@ %bb.0:
	mov	r3, #0
	cmp	r2, #0
	beq	.LBB1_7
@ %bb.1:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	ldr	r4, .LCPI1_0
.LPC1_0:
	ldr	r4, [pc, r4]
	cmp	r4, #0
	beq	.LBB1_6
@ %bb.2:
	sub	lr, r4, #1
	mov	r3, #1
	mov	r12, #0
.LBB1_3:                                @ =>This Inner Loop Header: Depth=1
	ldrb	r5, [r0]
	add	r4, r1, r3
	add	r5, r5, lr
	subs	lr, lr, #1
	strb	r5, [r4, #-1]
	adc	r5, r12, #0
	add	r4, r3, #1
	cmp	r3, r2
	bhs	.LBB1_5
@ %bb.4:                                @   in Loop: Header=BB1_3 Depth=1
	cmp	r5, #0
	mov	r3, r4
	bne	.LBB1_3
.LBB1_5:
	ldr	r1, .LCPI1_1
	sub	r3, r4, #1
	add	r0, lr, #1
.LPC1_1:
	add	r1, pc, r1
	str	r0, [r1]
.LBB1_6:
	pop	{r4, r5, r11, lr}
.LBB1_7:
	mov	r0, r3
	bx	lr
	.p2align	2
@ %bb.8:
.LCPI1_0:
	.long	left-(.LPC1_0+8)
.LCPI1_1:
	.long	left-(.LPC1_1+8)
.Lfunc_end1:
	.size	give, .Lfunc_end1-give
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function take
	.type	take,%function
	.code	32                              @ @take
take:
	.fnstart
@ %bb.0:
	mov	r12, r2
	cmp	r2, #0
	beq	.LBB2_4
@ %bb.1:
	.save	{r11, lr}
	push	{r11, lr}
	mov	r3, r12
.LBB2_2:                                @ =>This Inner Loop Header: Depth=1
	ldrb	r2, [r1], #1
	subs	r3, r3, #1
	sub	r2, r2, #120
	clz	r2, r2
	lsr	lr, r2, #5
	ldr	r2, [r0, lr, lsl #2]
	add	r2, r2, #1
	str	r2, [r0, lr, lsl #2]
	bne	.LBB2_2
@ %bb.3:
	pop	{r11, lr}
.LBB2_4:
	mov	r0, r12
	bx	lr
.Lfunc_end2:
	.size	take, .Lfunc_end2-take
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function end
	.type	end,%function
	.code	32                              @ @end
end:
	.fnstart
@ %bb.0:
	ldr	r0, .LCPI3_0
.LPC3_0:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI3_1
	add	r0, r0, #1
.LPC3_1:
	add	r1, pc, r1
	str	r0, [r1]
	mov	r0, #0
	bx	lr
	.p2align	2
@ %bb.1:
.LCPI3_0:
	.long	closed-(.LPC3_0+8)
.LCPI3_1:
	.long	closed-(.LPC3_1+8)
.Lfunc_end3:
	.size	end, .Lfunc_end3-end
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"/tmp/lasm-streams"
	.size	.L.str, 18

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"/tmp/lasm-streams/a"
	.size	.L.str.1, 20

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"/tmp/lasm-streams/b"
	.size	.L.str.2, 20

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"w+"
	.size	.L.str.3, 3

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"%d %d\n"
	.size	.L.str.4, 7

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"first line\nsecond\n"
	.size	.L.str.5, 19

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"hird"
	.size	.L.str.6, 5

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	":4\n"
	.size	.L.str.7, 4

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"%ld\n"
	.size	.L.str.8, 5

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"%c%c %d\n"
	.size	.L.str.9, 9

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"%ld "
	.size	.L.str.10, 5

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"%s"
	.size	.L.str.11, 3

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"%d "
	.size	.L.str.13, 4

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"%d %d %d %d\n"
	.size	.L.str.14, 13

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"%d\n"
	.size	.L.str.15, 4

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"%c %d\n"
	.size	.L.str.16, 7

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"r"
	.size	.L.str.17, 2

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"w"
	.size	.L.str.18, 2

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"%d-%s"
	.size	.L.str.19, 6

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"other"
	.size	.L.str.20, 6

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"%d-%99s"
	.size	.L.str.21, 8

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"%d %s\n"
	.size	.L.str.22, 7

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	"/tmp/lasm-streams/none/x"
	.size	.L.str.23, 25

	.type	.L__const.main.memory,%object   @ @__const.main.memory
	.section	.rodata,"a",%progbits
	.p2align	3, 0x0
.L__const.main.memory:
	.asciz	"12 words here\000\000\000\000\000\000"
	.size	.L__const.main.memory, 20

	.type	.L.str.24,%object               @ @.str.24
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.24:
	.asciz	"%d %s"
	.size	.L.str.24, 6

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"%d %s "
	.size	.L.str.25, 7

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.asciz	"[%s] %d %ld\n"
	.size	.L.str.26, 13

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	"%05d"
	.size	.L.str.27, 5

	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	"%s %ld\n"
	.size	.L.str.28, 8

	.type	.L.str.29,%object               @ @.str.29
.L.str.29:
	.asciz	"a+"
	.size	.L.str.29, 3

	.type	.L.str.30,%object               @ @.str.30
.L.str.30:
	.asciz	"+more"
	.size	.L.str.30, 6

	.type	.L.str.31,%object               @ @.str.31
.L.str.31:
	.asciz	"%s %s\n"
	.size	.L.str.31, 7

	.type	.L.str.32,%object               @ @.str.32
.L.str.32:
	.asciz	"%d,"
	.size	.L.str.32, 4

	.type	.L.str.33,%object               @ @.str.33
.L.str.33:
	.asciz	"%d %.12s %s\n"
	.size	.L.str.33, 13

	.type	.L.str.34,%object               @ @.str.34
.L.str.34:
	.asciz	"AB"
	.size	.L.str.34, 3

	.type	.L.str.35,%object               @ @.str.35
.L.str.35:
	.asciz	"%d %.6s\n"
	.size	.L.str.35, 9

	.type	.L.str.36,%object               @ @.str.36
	.section	.rodata.str4.4,"aMS",%progbits,4
	.p2align	2, 0x0
.L.str.36:
	.long	37                              @ 0x25
	.long	100                             @ 0x64
	.long	32                              @ 0x20
	.long	37                              @ 0x25
	.long	108                             @ 0x6c
	.long	115                             @ 0x73
	.long	0                               @ 0x0
	.size	.L.str.36, 28

	.type	.L.str.37,%object               @ @.str.37
	.p2align	2, 0x0
.L.str.37:
	.long	119                             @ 0x77
	.long	105                             @ 0x69
	.long	100                             @ 0x64
	.long	101                             @ 0x65
	.long	0                               @ 0x0
	.size	.L.str.37, 20

	.type	.L.str.38,%object               @ @.str.38
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.38:
	.asciz	"%d %ls\n"
	.size	.L.str.38, 8

	.type	.L.str.39,%object               @ @.str.39
.L.str.39:
	.asciz	"%s "
	.size	.L.str.39, 4

	.type	.L.str.40,%object               @ @.str.40
.L.str.40:
	.asciz	"xaxbx"
	.size	.L.str.40, 6

	.type	.L.str.41,%object               @ @.str.41
.L.str.41:
	.asciz	"%d %d %d\n"
	.size	.L.str.41, 10

	.type	closed,%object                  @ @closed
	.local	closed
	.comm	closed,4,4
	.type	.L.str.42,%object               @ @.str.42
.L.str.42:
	.asciz	"into the file"
	.size	.L.str.42, 14

	.type	.L.str.43,%object               @ @.str.43
.L.str.43:
	.asciz	" and more"
	.size	.L.str.43, 10

	.type	left,%object                    @ @left
	.data
	.p2align	2, 0x0
left:
	.long	5                               @ 0x5
	.size	left, 4

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym give
	.addrsig_sym take
	.addrsig_sym end
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

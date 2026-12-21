# exit: 6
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
	.file	"host.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5}
	push	{r4, r5}
	.pad	#424
	sub	sp, sp, #424
	ldr	r0, .LCPI0_0
	ldr	r1, .LCPI0_1
.LPC0_0:
	add	r0, pc, r0
.LPC0_1:
	add	r1, pc, r1
	bl	show
	ldr	r0, .LCPI0_2
	ldr	r1, .LCPI0_3
.LPC0_2:
	add	r0, pc, r0
.LPC0_3:
	add	r1, pc, r1
	bl	show
	ldr	r0, .LCPI0_4
	ldr	r1, .LCPI0_5
.LPC0_4:
	add	r0, pc, r0
.LPC0_5:
	add	r1, pc, r1
	bl	show
	ldr	r0, .LCPI0_6
	ldr	r1, .LCPI0_7
.LPC0_6:
	add	r0, pc, r0
.LPC0_7:
	add	r1, pc, r1
	bl	show
	ldr	r0, .LCPI0_8
	ldr	r1, .LCPI0_9
.LPC0_8:
	add	r0, pc, r0
.LPC0_9:
	add	r1, pc, r1
	bl	show
	ldr	r0, .LCPI0_10
	ldr	r1, .LCPI0_11
.LPC0_10:
	add	r0, pc, r0
.LPC0_11:
	add	r1, pc, r1
	bl	show
	ldr	r0, .LCPI0_12
	ldr	r1, .LCPI0_13
.LPC0_12:
	add	r0, pc, r0
.LPC0_13:
	add	r1, pc, r1
	bl	show
	ldr	r0, .LCPI0_14
	ldr	r1, .LCPI0_15
.LPC0_14:
	add	r0, pc, r0
.LPC0_15:
	add	r1, pc, r1
	bl	show
	ldr	r0, .LCPI0_16
	ldr	r1, .LCPI0_17
.LPC0_16:
	add	r0, pc, r0
.LPC0_17:
	add	r1, pc, r1
	bl	show
	ldr	r0, .LCPI0_18
	ldr	r1, .LCPI0_19
.LPC0_18:
	add	r0, pc, r0
.LPC0_19:
	add	r1, pc, r1
	bl	show
	ldr	r0, .LCPI0_20
	ldr	r1, .LCPI0_21
.LPC0_20:
	add	r0, pc, r0
.LPC0_21:
	add	r1, pc, r1
	bl	show
	ldr	r0, .LCPI0_22
	ldr	r1, .LCPI0_23
.LPC0_22:
	add	r0, pc, r0
.LPC0_23:
	add	r1, pc, r1
	bl	show
	ldr	r0, .LCPI0_24
	ldr	r1, .LCPI0_25
.LPC0_24:
	add	r0, pc, r0
.LPC0_25:
	add	r1, pc, r1
	bl	show
	ldr	r4, .LCPI0_26
	ldr	r5, .LCPI0_27
.LPC0_26:
	add	r4, pc, r4
.LPC0_27:
	add	r5, pc, r5
	mov	r0, r4
	mov	r1, r5
	bl	show
	ldr	r0, .LCPI0_28
	mov	r1, #1
.LPC0_28:
	add	r0, pc, r0
	strb	r1, [r0]
	ldr	r0, .LCPI0_29
	ldr	r1, .LCPI0_30
.LPC0_29:
	add	r0, pc, r0
.LPC0_30:
	add	r1, pc, r1
	bl	show
	mov	r0, r4
	mov	r1, r5
	bl	show
	ldr	r0, .LCPI0_31
	ldr	r1, .LCPI0_32
.LPC0_31:
	add	r0, pc, r0
.LPC0_32:
	add	r1, pc, r1
	bl	show
	ldr	r0, .LCPI0_33
	ldr	r1, .LCPI0_34
.LPC0_33:
	add	r0, pc, r0
.LPC0_34:
	add	r1, pc, r1
	bl	show
	ldr	r0, .LCPI0_35
	ldr	r1, .LCPI0_36
.LPC0_35:
	add	r0, pc, r0
.LPC0_36:
	add	r1, pc, r1
	bl	show
	add	r4, sp, #34
	mov	r0, r4
	bl	uname
	mov	r1, r0
	ldr	r0, .LCPI0_37
	mov	r2, r4
.LPC0_37:
	add	r0, pc, r0
	bl	printf
	bl	getuid
	mov	r4, r0
	bl	geteuid
	mov	r5, r0
	bl	getgid
	mov	r3, r0
	ldr	r0, .LCPI0_38
	mov	r1, r4
	mov	r2, r5
.LPC0_38:
	add	r0, pc, r0
	bl	printf
	movw	r0, #772
	movt	r0, #258
	bl	htonl
	mov	r4, r0
	movw	r0, #4660
	bl	ntohs
	mov	r2, r0
	ldr	r0, .LCPI0_39
	mov	r1, r4
.LPC0_39:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_40
	mov	r1, #2
	mov	r11, #2
.LPC0_40:
	add	r0, pc, r0
	bl	open
	bl	isatty
	mov	r4, r0
	bl	__errno_location
	ldr	r2, [r0]
	mov	r1, r4
	ldr	r8, .LCPI0_41
.LPC0_41:
	add	r8, pc, r8
	mov	r0, r8
	bl	printf
	ldr	r9, .LCPI0_42
	mov	r1, #66
	mov	r2, #384
.LPC0_42:
	add	r9, pc, r9
	mov	r0, r9
	bl	open
	ldr	r1, .LCPI0_43
	mov	r2, #10
	mov	r7, r0
.LPC0_43:
	add	r1, pc, r1
	bl	write
	mov	r1, r0
	ldr	r0, .LCPI0_44
.LPC0_44:
	add	r0, pc, r0
	bl	printf
	add	r10, sp, #8
	mov	r0, #20
	mov	r5, #0
	str	r0, [sp]
	mov	r0, r7
	mov	r1, r10
	mov	r2, #4
	mov	r3, #3
	str	r5, [sp, #24]
	str	r5, [sp, #20]
	str	r5, [sp, #16]
	str	r5, [sp, #12]
	str	r5, [sp, #8]
	bl	__pread_chk
	mov	r6, r0
	mov	r0, r7
	bl	fsync
	mov	r4, r0
	mov	r0, r7
	mov	r1, #2
	bl	flock
	mov	r3, r0
	ldr	r0, .LCPI0_45
	mov	r1, r6
	mov	r2, r4
.LPC0_45:
	add	r0, pc, r0
	bl	printf
	mov	r0, r10
	bl	puts
	mov	r0, r7
	bl	close
	mov	r0, r9
	mov	r1, #4
	bl	truncate
	mov	r0, r9
	mov	r1, #0
	bl	__open_2
	mov	r1, r10
	mov	r2, #20
	mov	r3, #0
	mov	r4, r0
	bl	pread
	mov	r1, r0
	ldr	r0, .LCPI0_46
.LPC0_46:
	add	r0, pc, r0
	bl	printf
	mov	r0, r4
	bl	close
	mov	r0, r9
	bl	unlink
	ldr	r0, .LCPI0_47
	ldr	r1, .LCPI0_48
.LPC0_47:
	add	r0, pc, r0
.LPC0_48:
	add	r1, pc, r1
	bl	fopen
	mov	r4, r0
	bl	fileno
	bl	isatty
	cmp	r4, #0
	mov	r1, r4
	mov	r2, r0
	movwne	r1, #1
	mov	r0, r8
	bl	printf
	mov	r0, r4
	bl	fclose
	ldr	r0, .LCPI0_49
.LPC0_49:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.LBB0_2
@ %bb.1:
	ldr	r1, .LCPI0_50
.LPC0_50:
	ldr	r1, [pc, r1]
	ldr	r1, [r1]
	bl	strcmp
	clz	r0, r0
	lsr	r5, r0, #5
.LBB0_2:
	ldr	r0, .LCPI0_51
	mov	r1, r5
.LPC0_51:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	bl	fflush
	ldr	r0, .LCPI0_52
	mov	r1, #5
.LPC0_52:
	add	r0, pc, r0
	bl	warnx
	bl	__errno_location
	str	r11, [r0]
	ldr	r0, .LCPI0_53
.LPC0_53:
	add	r0, pc, r0
	bl	warn
	ldr	r1, .LCPI0_54
	mov	r0, #6
.LPC0_54:
	add	r1, pc, r1
	bl	errx
	.p2align	2
@ %bb.3:
.LCPI0_0:
	.long	.L.str-(.LPC0_0+8)
.LCPI0_1:
	.long	.L.str.1-(.LPC0_1+8)
.LCPI0_2:
	.long	.L.str.2-(.LPC0_2+8)
.LCPI0_3:
	.long	.L.str.3-(.LPC0_3+8)
.LCPI0_4:
	.long	.L.str.4-(.LPC0_4+8)
.LCPI0_5:
	.long	.L.str.5-(.LPC0_5+8)
.LCPI0_6:
	.long	.L.str.6-(.LPC0_6+8)
.LCPI0_7:
	.long	.L.str.7-(.LPC0_7+8)
.LCPI0_8:
	.long	.L.str.8-(.LPC0_8+8)
.LCPI0_9:
	.long	.L.str.9-(.LPC0_9+8)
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
	.long	.L.str.20-(.LPC0_20+8)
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
	.long	.L.str.26-(.LPC0_26+8)
.LCPI0_27:
	.long	.L.str.27-(.LPC0_27+8)
.LCPI0_28:
	.long	unset-(.LPC0_28+8)
.LCPI0_29:
	.long	.L.str.28-(.LPC0_29+8)
.LCPI0_30:
	.long	.L.str.29-(.LPC0_30+8)
.LCPI0_31:
	.long	.L.str.30-(.LPC0_31+8)
.LCPI0_32:
	.long	.L.str.31-(.LPC0_32+8)
.LCPI0_33:
	.long	.L.str.32-(.LPC0_33+8)
.LCPI0_34:
	.long	.L.str.33-(.LPC0_34+8)
.LCPI0_35:
	.long	.L.str.34-(.LPC0_35+8)
.LCPI0_36:
	.long	.L.str.35-(.LPC0_36+8)
.LCPI0_37:
	.long	.L.str.36-(.LPC0_37+8)
.LCPI0_38:
	.long	.L.str.37-(.LPC0_38+8)
.LCPI0_39:
	.long	.L.str.38-(.LPC0_39+8)
.LCPI0_40:
	.long	.L.str.39-(.LPC0_40+8)
.LCPI0_41:
	.long	.L.str.40-(.LPC0_41+8)
.LCPI0_42:
	.long	.L.str.41-(.LPC0_42+8)
.LCPI0_43:
	.long	.L.str.43-(.LPC0_43+8)
.LCPI0_44:
	.long	.L.str.42-(.LPC0_44+8)
.LCPI0_45:
	.long	.L.str.44-(.LPC0_45+8)
.LCPI0_46:
	.long	.L.str.45-(.LPC0_46+8)
.LCPI0_47:
	.long	.L.str.46-(.LPC0_47+8)
.LCPI0_48:
	.long	.L.str.47-(.LPC0_48+8)
.LCPI0_49:
.Ltmp0:
	.long	program_invocation_short_name(GOT_PREL)-((.LPC0_49+8)-.Ltmp0)
.LCPI0_50:
.Ltmp1:
	.long	__progname(GOT_PREL)-((.LPC0_50+8)-.Ltmp1)
.LCPI0_51:
	.long	.L.str.45-(.LPC0_51+8)
.LCPI0_52:
	.long	.L.str.48-(.LPC0_52+8)
.LCPI0_53:
	.long	.L.str.49-(.LPC0_53+8)
.LCPI0_54:
	.long	.L.str.50-(.LPC0_54+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function show
	.type	show,%function
	.code	32                              @ @show
show:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	.pad	#72
	sub	sp, sp, #72
	mov	r5, r1
	mov	r1, #0
	str	r1, [sp, #68]
	add	r2, sp, #28
	str	r1, [sp, #64]
	ldr	r1, .LCPI1_0
.LPC1_0:
	add	r1, pc, r1
	ldrb	r1, [r1]
	sub	r1, r1, #1
	str	r1, [sp, #60]
	str	r1, [sp, #56]
	str	r1, [sp, #52]
	str	r1, [sp, #48]
	str	r1, [sp, #44]
	str	r1, [sp, #40]
	str	r1, [sp, #36]
	str	r1, [sp, #32]
	str	r1, [sp, #28]
	mov	r1, r5
	bl	strptime
	mov	r4, r0
	ldr	r0, .LCPI1_1
	mov	r1, r5
.LPC1_1:
	add	r0, pc, r0
	bl	printf
	cmp	r4, #0
	beq	.LBB1_2
@ %bb.1:
	ldr	r0, [sp, #40]
	ldr	r12, [sp, #28]
	ldr	r1, [sp, #52]
	ldr	r6, [sp, #56]
	str	r1, [sp, #16]
	mov	r1, r4
	ldr	lr, [sp, #32]
	ldr	r5, [sp, #36]
	stm	sp, {r0, r5, lr}
	str	r12, [sp, #12]
	str	r6, [sp, #20]
	ldr	r3, [sp, #44]
	ldr	r2, [sp, #48]
	ldr	r0, .LCPI1_2
.LPC1_2:
	add	r0, pc, r0
	bl	printf
	add	sp, sp, #72
	pop	{r4, r5, r6, pc}
.LBB1_2:
	ldr	r0, .LCPI1_3
.LPC1_3:
	add	r0, pc, r0
	bl	puts
	add	sp, sp, #72
	pop	{r4, r5, r6, pc}
	.p2align	2
@ %bb.3:
.LCPI1_0:
	.long	unset-(.LPC1_0+8)
.LCPI1_1:
	.long	.L.str.51-(.LPC1_1+8)
.LCPI1_2:
	.long	.L.str.52-(.LPC1_2+8)
.LCPI1_3:
	.long	.Lstr-(.LPC1_3+8)
.Lfunc_end1:
	.size	show, .Lfunc_end1-show
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"2024-02-29 23:59:58 rest"
	.size	.L.str, 25

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"%Y-%m-%d %H:%M:%S"
	.size	.L.str.1, 18

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"2024-02-29T01:02"
	.size	.L.str.2, 17

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"%FT%R"
	.size	.L.str.3, 6

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"Tue, 05 Mar 2019 07:08:09"
	.size	.L.str.4, 26

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"%a, %d %b %Y %T"
	.size	.L.str.5, 16

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"Wednesday December 31 99"
	.size	.L.str.6, 25

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"%A %B %d %y"
	.size	.L.str.7, 12

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"12:30:15 AM"
	.size	.L.str.8, 12

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"%I:%M:%S %p"
	.size	.L.str.9, 12

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"11 pm"
	.size	.L.str.10, 6

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"%I %p"
	.size	.L.str.11, 6

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"60 2023"
	.size	.L.str.12, 8

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"%j %Y"
	.size	.L.str.13, 6

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"03/04/05"
	.size	.L.str.14, 9

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"%D"
	.size	.L.str.15, 3

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"  7%  8"
	.size	.L.str.16, 8

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	" %e%% %k"
	.size	.L.str.17, 9

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"Thu Jan  1 00:00:00 1970"
	.size	.L.str.18, 25

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"%c"
	.size	.L.str.19, 3

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"13"
	.size	.L.str.20, 3

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"%m"
	.size	.L.str.21, 3

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"2024/x"
	.size	.L.str.22, 7

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	"%Y/%d"
	.size	.L.str.23, 6

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"20 69"
	.size	.L.str.24, 6

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"%C %y"
	.size	.L.str.25, 6

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.asciz	"May 9"
	.size	.L.str.26, 6

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	"%h%n%d"
	.size	.L.str.27, 7

	.type	unset,%object                   @ @unset
	.local	unset
	.comm	unset,1,4
	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	"7"
	.size	.L.str.28, 2

	.type	.L.str.29,%object               @ @.str.29
.L.str.29:
	.asciz	"%e"
	.size	.L.str.29, 3

	.type	.L.str.30,%object               @ @.str.30
.L.str.30:
	.asciz	"30 1999"
	.size	.L.str.30, 8

	.type	.L.str.31,%object               @ @.str.31
.L.str.31:
	.asciz	"%U %Y"
	.size	.L.str.31, 6

	.type	.L.str.32,%object               @ @.str.32
.L.str.32:
	.asciz	"31"
	.size	.L.str.32, 3

	.type	.L.str.33,%object               @ @.str.33
.L.str.33:
	.asciz	"%y"
	.size	.L.str.33, 3

	.type	.L.str.34,%object               @ @.str.34
.L.str.34:
	.asciz	"2020 10 3"
	.size	.L.str.34, 10

	.type	.L.str.35,%object               @ @.str.35
.L.str.35:
	.asciz	"%Y %W %u"
	.size	.L.str.35, 9

	.type	.L.str.36,%object               @ @.str.36
.L.str.36:
	.asciz	"%d %s\n"
	.size	.L.str.36, 7

	.type	.L.str.37,%object               @ @.str.37
.L.str.37:
	.asciz	"%u %u %u\n"
	.size	.L.str.37, 10

	.type	.L.str.38,%object               @ @.str.38
.L.str.38:
	.asciz	"%x %x\n"
	.size	.L.str.38, 7

	.type	.L.str.39,%object               @ @.str.39
.L.str.39:
	.asciz	"/dev/null"
	.size	.L.str.39, 10

	.type	.L.str.40,%object               @ @.str.40
.L.str.40:
	.asciz	"%d %d\n"
	.size	.L.str.40, 7

	.type	.L.str.41,%object               @ @.str.41
.L.str.41:
	.asciz	"/tmp/lasm-host"
	.size	.L.str.41, 15

	.type	.L.str.42,%object               @ @.str.42
.L.str.42:
	.asciz	"%d "
	.size	.L.str.42, 4

	.type	.L.str.43,%object               @ @.str.43
.L.str.43:
	.asciz	"0123456789"
	.size	.L.str.43, 11

	.type	.L.str.44,%object               @ @.str.44
.L.str.44:
	.asciz	"%d %d %d\n"
	.size	.L.str.44, 10

	.type	.L.str.45,%object               @ @.str.45
.L.str.45:
	.asciz	"%d\n"
	.size	.L.str.45, 4

	.type	.L.str.46,%object               @ @.str.46
.L.str.46:
	.asciz	"/dev/full"
	.size	.L.str.46, 10

	.type	.L.str.47,%object               @ @.str.47
.L.str.47:
	.asciz	"w"
	.size	.L.str.47, 2

	.type	.L.str.48,%object               @ @.str.48
.L.str.48:
	.asciz	"%d"
	.size	.L.str.48, 3

	.type	.L.str.49,%object               @ @.str.49
.L.str.49:
	.asciz	"file"
	.size	.L.str.49, 5

	.type	.L.str.50,%object               @ @.str.50
.L.str.50:
	.asciz	"done"
	.size	.L.str.50, 5

	.type	.L.str.51,%object               @ @.str.51
.L.str.51:
	.asciz	"%s: "
	.size	.L.str.51, 5

	.type	.L.str.52,%object               @ @.str.52
.L.str.52:
	.asciz	"[%s] %d-%d-%d %d:%d:%d %d %d\n"
	.size	.L.str.52, 30

	.type	.Lstr,%object                   @ @str
.Lstr:
	.asciz	"no"
	.size	.Lstr, 3

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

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
	.file	"options.c"
	.globl	walk                            @ -- Begin function walk
	.p2align	2
	.type	walk,%function
	.code	32                              @ @walk
walk:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#20
	sub	sp, sp, #20
	mov	r4, r2
	mov	r10, r1
	mov	r11, r0
	mov	r5, #0
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r4, r5, lsl #2]
	add	r5, r5, #1
	cmp	r0, #0
	bne	.LBB0_1
@ %bb.2:
	ldr	r0, .LCPI0_0
	mov	r1, r10
.LPC0_0:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_1
	mov	r1, #0
	sub	r8, r5, #1
	mov	r6, #0
.LPC0_1:
	ldr	r0, [pc, r0]
	str	r1, [r0]
	ldr	r0, .LCPI0_2
.LPC0_2:
	add	r0, pc, r0
	str	r1, [r0]
	ldr	r9, .LCPI0_3
.LPC0_3:
	add	r9, pc, r9
	b	.LBB0_5
.LBB0_3:                                @   in Loop: Header=BB0_5 Depth=1
	add	r0, sp, #16
	str	r0, [sp]
	ldr	r3, .LCPI0_4
	mov	r0, r8
	mov	r1, r4
	mov	r2, r10
.LPC0_4:
	add	r3, pc, r3
	bl	getopt_long
.LBB0_4:                                @   in Loop: Header=BB0_5 Depth=1
	mov	r5, r0
	ldr	r0, .LCPI0_6
	cmp	r5, #63
.LPC0_6:
	ldr	r0, [pc, r0]
	ldr	r2, [r0]
	ldr	r0, .LCPI0_7
.LPC0_7:
	ldr	r0, [pc, r0]
	ldr	r3, [r0]
	ldr	r0, .LCPI0_8
.LPC0_8:
	ldr	r0, [pc, r0]
	ldr	r1, [sp, #16]
	ldr	r0, [r0]
	ldr	r7, .LCPI0_9
	movne	r0, r6
	cmp	r3, #0
.LPC0_9:
	ldr	r7, [pc, r7]
	stm	sp, {r0, r1, r7}
	mov	r1, r5
	ldr	r0, .LCPI0_10
.LPC0_10:
	add	r0, pc, r0
	moveq	r3, r0
	mov	r0, r9
	bl	printf
	cmn	r5, #1
	beq	.LBB0_9
.LBB0_5:                                @ =>This Inner Loop Header: Depth=1
	mvn	r0, #0
	str	r0, [sp, #16]
	mov	r0, #0
	bl	fflush
	cmp	r11, #1
	beq	.LBB0_3
@ %bb.6:                                @   in Loop: Header=BB0_5 Depth=1
	cmp	r11, #0
	bne	.LBB0_8
@ %bb.7:                                @   in Loop: Header=BB0_5 Depth=1
	mov	r0, r8
	mov	r1, r4
	mov	r2, r10
	bl	getopt
	b	.LBB0_4
.LBB0_8:                                @   in Loop: Header=BB0_5 Depth=1
	add	r0, sp, #16
	str	r0, [sp]
	ldr	r3, .LCPI0_5
	mov	r0, r8
	mov	r1, r4
	mov	r2, r10
.LPC0_5:
	add	r3, pc, r3
	bl	getopt_long_only
	b	.LBB0_4
.LBB0_9:
	cmp	r8, #2
	blo	.LBB0_12
@ %bb.10:
	ldr	r5, .LCPI0_11
	mov	r6, #1
.LPC0_11:
	add	r5, pc, r5
.LBB0_11:                               @ =>This Inner Loop Header: Depth=1
	ldr	r1, [r4, r6, lsl #2]
	mov	r0, r5
	bl	printf
	add	r6, r6, #1
	cmp	r8, r6
	bne	.LBB0_11
.LBB0_12:
	mov	r0, #10
	bl	putchar
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.13:
.LCPI0_0:
	.long	.L.str.5-(.LPC0_0+8)
.LCPI0_1:
.Ltmp0:
	.long	optind(GOT_PREL)-((.LPC0_1+8)-.Ltmp0)
.LCPI0_2:
	.long	loud-(.LPC0_2+8)
.LCPI0_3:
	.long	.L.str.6-(.LPC0_3+8)
.LCPI0_4:
	.long	names-(.LPC0_4+8)
.LCPI0_5:
	.long	names-(.LPC0_5+8)
.LCPI0_6:
.Ltmp1:
	.long	optind(GOT_PREL)-((.LPC0_6+8)-.Ltmp1)
.LCPI0_7:
.Ltmp2:
	.long	optarg(GOT_PREL)-((.LPC0_7+8)-.Ltmp2)
.LCPI0_8:
.Ltmp3:
	.long	optopt(GOT_PREL)-((.LPC0_8+8)-.Ltmp3)
.LCPI0_9:
	.long	loud-(.LPC0_9+8)
.LCPI0_10:
	.long	.L.str.7-(.LPC0_10+8)
.LCPI0_11:
	.long	.L.str.8-(.LPC0_11+8)
.Lfunc_end0:
	.size	walk, .Lfunc_end0-walk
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
	.pad	#256
	sub	sp, sp, #256
	mov	r0, #0
	mov	r8, #0
	bl	fflush
	mov	r0, #1
	mov	r1, #2
	bl	dup2
	ldr	r12, .LCPI1_0
	add	r2, sp, #208
.LPC1_0:
	add	r12, pc, r12
	mov	r1, r2
	ldm	r12!, {r0, r3, r4, r5, r6, r7}
	stm	r1!, {r0, r3, r4, r5, r6, r7}
	ldm	r12, {r0, r3, r4, r5, r6, r7}
	stm	r1, {r0, r3, r4, r5, r6, r7}
	mov	r0, #0
	ldr	r1, .LCPI1_1
.LPC1_1:
	add	r1, pc, r1
	bl	walk
	ldr	r0, .LCPI1_2
	add	r2, sp, #184
.LPC1_2:
	add	r0, pc, r0
	mov	r1, r2
	ldm	r0, {r3, r4, r5, r6, r7}
	mov	r0, #0
	stm	r1, {r3, r4, r5, r6, r7}
	ldr	r1, .LCPI1_3
.LPC1_3:
	add	r1, pc, r1
	bl	walk
	ldr	r0, .LCPI1_4
	add	r2, sp, #160
.LPC1_4:
	add	r0, pc, r0
	mov	r1, r2
	ldm	r0, {r3, r4, r5, r6, r7}
	mov	r0, #0
	stm	r1, {r3, r4, r5, r6, r7}
	ldr	r1, .LCPI1_5
.LPC1_5:
	add	r1, pc, r1
	bl	walk
	str	r8, [sp, #156]
	add	r2, sp, #144
	ldr	r4, .LCPI1_6
	mov	r0, #0
.LPC1_6:
	add	r4, pc, r4
	str	r4, [sp, #152]
	ldr	r5, .LCPI1_7
.LPC1_7:
	add	r5, pc, r5
	str	r5, [sp, #148]
	ldr	r6, .LCPI1_8
.LPC1_8:
	add	r6, pc, r6
	str	r6, [sp, #144]
	ldr	r1, .LCPI1_9
.LPC1_9:
	add	r1, pc, r1
	bl	walk
	str	r8, [sp, #140]
	add	r2, sp, #128
	str	r4, [sp, #136]
	mov	r0, #0
	str	r5, [sp, #132]
	str	r6, [sp, #128]
	ldr	r1, .LCPI1_10
.LPC1_10:
	add	r1, pc, r1
	bl	walk
	ldr	r0, .LCPI1_11
	add	r2, sp, #72
.LPC1_11:
	add	r0, pc, r0
	mov	r1, r2
	ldm	r0!, {r3, r5, r6, r7}
	stm	r1!, {r3, r5, r6, r7}
	ldm	r0!, {r3, r5, r6, r7}
	stm	r1!, {r3, r5, r6, r7}
	ldm	r0, {r3, r4, r5, r6, r7}
	mov	r0, #1
	stm	r1, {r3, r4, r5, r6, r7}
	ldr	r1, .LCPI1_12
.LPC1_12:
	add	r1, pc, r1
	bl	walk
	ldr	r0, .LCPI1_13
	add	r2, sp, #40
.LPC1_13:
	add	r0, pc, r0
	mov	r1, r2
	ldm	r0!, {r3, r6, r7}
	stm	r1!, {r3, r6, r7}
	ldm	r0, {r3, r5, r6, r7}
	mov	r0, #1
	stm	r1, {r3, r5, r6, r7}
	ldr	r1, .LCPI1_14
.LPC1_14:
	add	r1, pc, r1
	bl	walk
	ldr	r0, .LCPI1_15
	mov	r2, sp
	mov	r1, r2
.LPC1_15:
	add	r0, pc, r0
	ldm	r0!, {r3, r5, r6, r7}
	stm	r1!, {r3, r5, r6, r7}
	ldm	r0, {r3, r4, r5, r6, r7}
	mov	r0, #2
	stm	r1, {r3, r4, r5, r6, r7}
	ldr	r1, .LCPI1_16
.LPC1_16:
	add	r1, pc, r1
	bl	walk
	mov	r0, #0
	add	sp, sp, #256
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
	.p2align	2
@ %bb.1:
.LCPI1_0:
	.long	.Lconstinit-(.LPC1_0+8)
.LCPI1_1:
	.long	.L.str.9-(.LPC1_1+8)
.LCPI1_2:
	.long	.Lconstinit.21-(.LPC1_2+8)
.LCPI1_3:
	.long	.L.str.20-(.LPC1_3+8)
.LCPI1_4:
	.long	.Lconstinit.23-(.LPC1_4+8)
.LCPI1_5:
	.long	.L.str.22-(.LPC1_5+8)
.LCPI1_6:
	.long	.L.str.14-(.LPC1_6+8)
.LCPI1_7:
	.long	.L.str.25-(.LPC1_7+8)
.LCPI1_8:
	.long	.L.str.10-(.LPC1_8+8)
.LCPI1_9:
	.long	.L.str.24-(.LPC1_9+8)
.LCPI1_10:
	.long	.L.str.26-(.LPC1_10+8)
.LCPI1_11:
	.long	.Lconstinit.39-(.LPC1_11+8)
.LCPI1_12:
	.long	.L.str.27-(.LPC1_12+8)
.LCPI1_13:
	.long	.Lconstinit.45-(.LPC1_13+8)
.LCPI1_14:
	.long	.L.str.40-(.LPC1_14+8)
.LCPI1_15:
	.long	.Lconstinit.52-(.LPC1_15+8)
.LCPI1_16:
	.long	.L.str.46-(.LPC1_16+8)
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"all"
	.size	.L.str, 4

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"also"
	.size	.L.str.1, 5

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"file"
	.size	.L.str.2, 5

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"level"
	.size	.L.str.3, 6

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"loud"
	.size	.L.str.4, 5

	.type	loud,%object                    @ @loud
	.bss
	.globl	loud
	.p2align	2, 0x0
loud:
	.long	0                               @ 0x0
	.size	loud, 4

	.type	names,%object                   @ @names
	.section	.data.rel.ro,"aw",%progbits
	.globl	names
	.p2align	2, 0x0
names:
	.long	.L.str
	.long	0                               @ 0x0
	.long	0
	.long	97                              @ 0x61
	.long	.L.str.1
	.long	1                               @ 0x1
	.long	0
	.long	65                              @ 0x41
	.long	.L.str.2
	.long	1                               @ 0x1
	.long	0
	.long	102                             @ 0x66
	.long	.L.str.3
	.long	2                               @ 0x2
	.long	0
	.long	108                             @ 0x6c
	.long	.L.str.4
	.long	0                               @ 0x0
	.long	loud
	.long	7                               @ 0x7
	.zero	16
	.size	names, 96

	.type	.L.str.5,%object                @ @.str.5
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.5:
	.asciz	"-- %s\n"
	.size	.L.str.5, 7

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"%d %d '%s' %d %d %d\n"
	.size	.L.str.6, 21

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.zero	1
	.size	.L.str.7, 1

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"[%s]"
	.size	.L.str.8, 5

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"ab:c::"
	.size	.L.str.9, 7

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"prog"
	.size	.L.str.10, 5

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"-a"
	.size	.L.str.11, 3

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"one"
	.size	.L.str.12, 4

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"-bval"
	.size	.L.str.13, 6

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"-b"
	.size	.L.str.14, 3

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"val"
	.size	.L.str.15, 4

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"-c"
	.size	.L.str.16, 3

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"-cx"
	.size	.L.str.17, 4

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"two"
	.size	.L.str.18, 4

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"--"
	.size	.L.str.19, 3

	.type	.Lconstinit,%object             @ @constinit
	.section	.data.rel.ro,"aw",%progbits
	.p2align	3, 0x0
.Lconstinit:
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
	.long	.L.str.11
	.long	0
	.size	.Lconstinit, 48

	.type	.L.str.20,%object               @ @.str.20
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.20:
	.asciz	"+ab:"
	.size	.L.str.20, 5

	.type	.Lconstinit.21,%object          @ @constinit.21
	.section	.data.rel.ro,"aw",%progbits
	.p2align	3, 0x0
.Lconstinit.21:
	.long	.L.str.10
	.long	.L.str.11
	.long	.L.str.12
	.long	.L.str.11
	.long	0
	.size	.Lconstinit.21, 20

	.type	.L.str.22,%object               @ @.str.22
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.22:
	.asciz	"-ab:"
	.size	.L.str.22, 5

	.type	.Lconstinit.23,%object          @ @constinit.23
	.section	.data.rel.ro,"aw",%progbits
	.p2align	3, 0x0
.Lconstinit.23:
	.long	.L.str.10
	.long	.L.str.12
	.long	.L.str.11
	.long	.L.str.18
	.long	0
	.size	.Lconstinit.23, 20

	.type	.L.str.24,%object               @ @.str.24
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.24:
	.asciz	"ab:"
	.size	.L.str.24, 4

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"-x"
	.size	.L.str.25, 3

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.asciz	":ab:"
	.size	.L.str.26, 5

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	"af:l::"
	.size	.L.str.27, 7

	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	"rest"
	.size	.L.str.28, 5

	.type	.L.str.29,%object               @ @.str.29
.L.str.29:
	.asciz	"--all"
	.size	.L.str.29, 6

	.type	.L.str.30,%object               @ @.str.30
.L.str.30:
	.asciz	"--file"
	.size	.L.str.30, 7

	.type	.L.str.31,%object               @ @.str.31
.L.str.31:
	.asciz	"x"
	.size	.L.str.31, 2

	.type	.L.str.32,%object               @ @.str.32
.L.str.32:
	.asciz	"--file=y"
	.size	.L.str.32, 9

	.type	.L.str.33,%object               @ @.str.33
.L.str.33:
	.asciz	"--level"
	.size	.L.str.33, 8

	.type	.L.str.34,%object               @ @.str.34
.L.str.34:
	.asciz	"--level=3"
	.size	.L.str.34, 10

	.type	.L.str.35,%object               @ @.str.35
.L.str.35:
	.asciz	"--loud"
	.size	.L.str.35, 7

	.type	.L.str.36,%object               @ @.str.36
.L.str.36:
	.asciz	"-f"
	.size	.L.str.36, 3

	.type	.L.str.37,%object               @ @.str.37
.L.str.37:
	.asciz	"z"
	.size	.L.str.37, 2

	.type	.L.str.38,%object               @ @.str.38
.L.str.38:
	.asciz	"-l9"
	.size	.L.str.38, 4

	.type	.Lconstinit.39,%object          @ @constinit.39
	.section	.data.rel.ro,"aw",%progbits
	.p2align	3, 0x0
.Lconstinit.39:
	.long	.L.str.10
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
	.long	0
	.size	.Lconstinit.39, 52

	.type	.L.str.40,%object               @ @.str.40
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.40:
	.asciz	"a"
	.size	.L.str.40, 2

	.type	.L.str.41,%object               @ @.str.41
.L.str.41:
	.asciz	"--al"
	.size	.L.str.41, 5

	.type	.L.str.42,%object               @ @.str.42
.L.str.42:
	.asciz	"--fi=1"
	.size	.L.str.42, 7

	.type	.L.str.43,%object               @ @.str.43
.L.str.43:
	.asciz	"--none"
	.size	.L.str.43, 7

	.type	.L.str.44,%object               @ @.str.44
.L.str.44:
	.asciz	"--all=1"
	.size	.L.str.44, 8

	.type	.Lconstinit.45,%object          @ @constinit.45
	.section	.data.rel.ro,"aw",%progbits
	.p2align	3, 0x0
.Lconstinit.45:
	.long	.L.str.10
	.long	.L.str.41
	.long	.L.str.42
	.long	.L.str.43
	.long	.L.str.44
	.long	.L.str.30
	.long	0
	.size	.Lconstinit.45, 28

	.type	.L.str.46,%object               @ @.str.46
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.46:
	.asciz	"af:"
	.size	.L.str.46, 4

	.type	.L.str.47,%object               @ @.str.47
.L.str.47:
	.asciz	"-all"
	.size	.L.str.47, 5

	.type	.L.str.48,%object               @ @.str.48
.L.str.48:
	.asciz	"-file"
	.size	.L.str.48, 6

	.type	.L.str.49,%object               @ @.str.49
.L.str.49:
	.asciz	"-lo"
	.size	.L.str.49, 4

	.type	.L.str.50,%object               @ @.str.50
.L.str.50:
	.asciz	"-zz"
	.size	.L.str.50, 4

	.type	.L.str.51,%object               @ @.str.51
.L.str.51:
	.asciz	"end"
	.size	.L.str.51, 4

	.type	.Lconstinit.52,%object          @ @constinit.52
	.section	.data.rel.ro,"aw",%progbits
	.p2align	3, 0x0
.Lconstinit.52:
	.long	.L.str.10
	.long	.L.str.47
	.long	.L.str.48
	.long	.L.str.31
	.long	.L.str.11
	.long	.L.str.49
	.long	.L.str.50
	.long	.L.str.51
	.long	0
	.size	.Lconstinit.52, 36

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym loud
	.addrsig_sym names
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

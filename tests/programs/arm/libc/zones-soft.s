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
	.file	"zones.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#156
	sub	sp, sp, #156
	ldr	r5, .LCPI0_0
	add	r6, sp, #64
	ldr	r8, .LCPI0_1
	add	r7, sp, #16
	ldr	r11, .LCPI0_2
.LPC0_0:
	add	r5, pc, r5
	add	r9, sp, #72
.LPC0_1:
	add	r8, pc, r8
.LPC0_2:
	add	r11, pc, r11
	mov	r1, #0
.LBB0_1:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_2 Depth 2
	ldr	r0, .LCPI0_3
	mov	r2, #1
	str	r1, [sp, #12]                   @ 4-byte Spill
.LPC0_3:
	add	r0, pc, r0
	ldr	r4, [r0, r1, lsl #2]
	ldr	r0, .LCPI0_4
.LPC0_4:
	add	r0, pc, r0
	mov	r1, r4
	bl	setenv
	bl	tzset
	ldr	r0, .LCPI0_5
.LPC0_5:
	ldr	r0, [pc, r0]
	ldrd	r2, r3, [r0]
	ldr	r0, .LCPI0_6
.LPC0_6:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	ldr	r1, .LCPI0_7
.LPC0_7:
	ldr	r1, [pc, r1]
	ldr	r1, [r1]
	cmp	r1, #0
	movwne	r1, #1
	strd	r0, r1, [sp]
	mov	r1, r4
	ldr	r0, .LCPI0_8
.LPC0_8:
	add	r0, pc, r0
	bl	printf
	mov	r10, #0
.LBB0_2:                                @   Parent Loop BB0_1 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldr	r0, [r5, -r10, lsl #2]
	str	r0, [sp, #64]
	asr	r0, r0, #31
	str	r0, [sp, #68]
	mov	r0, r6
	bl	__localtime64
	mov	r12, r5
	mov	lr, r6
	ldm	r0!, {r2, r3, r4, r5, r6}
	mov	r1, r7
	stm	r1!, {r2, r3, r4, r5, r6}
	ldm	r0, {r2, r3, r4, r5, r6, r7}
	mov	r0, r9
	stm	r1, {r2, r3, r4, r5, r6, r7}
	add	r7, sp, #16
	mov	r1, #80
	mov	r2, r8
	mov	r3, r7
	mov	r6, lr
	mov	r5, r12
	mov	r4, #0
	bl	strftime
	ldr	r3, [sp, #48]
	mov	r0, r11
	ldr	r1, .LCPI0_9
	mov	r2, r9
.LPC0_9:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [sp, #32]
	str	r4, [sp, #48]
	add	r0, r0, #5
	str	r0, [sp, #32]
	mov	r0, r7
	bl	__mktime64
	mov	r2, r0
	ldr	r0, .LCPI0_10
	mov	r3, r1
.LPC0_10:
	add	r0, pc, r0
	bl	printf
	ldr	r1, [sp, #24]
	ldr	r2, [sp, #48]
	ldr	r0, .LCPI0_11
.LPC0_11:
	add	r0, pc, r0
	bl	printf
	sub	r10, r10, #1
	cmn	r10, #14
	bne	.LBB0_2
@ %bb.3:                                @   in Loop: Header=BB0_1 Depth=1
	mov	r0, r7
	mov	r1, #0
	mov	r2, #44
	bl	memset
	mvn	r0, #0
	str	r0, [sp, #48]
	mov	r0, #124
	str	r0, [sp, #36]
	mov	r0, #6
	str	r0, [sp, #32]
	mov	r0, #32
	str	r0, [sp, #28]
	mov	r0, #12
	str	r0, [sp, #24]
	mov	r0, #30
	str	r0, [sp, #20]
	mov	r0, r7
	bl	__mktime64
	mov	r2, r0
	ldr	r0, .LCPI0_12
	mov	r3, r1
.LPC0_12:
	add	r0, pc, r0
	bl	printf
	mov	r0, r9
	mov	r1, #80
	mov	r2, r8
	mov	r3, r7
	bl	strftime
	ldr	r3, [sp, #48]
	mov	r0, r11
	ldr	r1, .LCPI0_13
	mov	r2, r9
.LPC0_13:
	add	r1, pc, r1
	bl	printf
	movw	r0, #7680
	str	r4, [sp, #76]
	movt	r0, #26245
	str	r0, [sp, #72]
	mov	r0, r9
	bl	__gmtime64
	ldr	r1, [r0, #8]
	ldr	r0, .LCPI0_14
.LPC0_14:
	add	r0, pc, r0
	bl	printf
	ldr	r1, [sp, #12]                   @ 4-byte Reload
	add	r1, r1, #1
	cmp	r1, #12
	bne	.LBB0_1
@ %bb.4:
	mov	r0, #0
	add	sp, sp, #156
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.5:
.LCPI0_0:
	.long	times-(.LPC0_0+8)
.LCPI0_1:
	.long	.L.str.19-(.LPC0_1+8)
.LCPI0_2:
	.long	.L.str.20-(.LPC0_2+8)
.LCPI0_3:
	.long	zones-(.LPC0_3+8)
.LCPI0_4:
	.long	.L.str-(.LPC0_4+8)
.LCPI0_5:
.Ltmp0:
	.long	tzname(GOT_PREL)-((.LPC0_5+8)-.Ltmp0)
.LCPI0_6:
.Ltmp1:
	.long	timezone(GOT_PREL)-((.LPC0_6+8)-.Ltmp1)
.LCPI0_7:
.Ltmp2:
	.long	daylight(GOT_PREL)-((.LPC0_7+8)-.Ltmp2)
.LCPI0_8:
	.long	.L.str.1-(.LPC0_8+8)
.LCPI0_9:
	.long	.L.str.2-(.LPC0_9+8)
.LCPI0_10:
	.long	.L.str.3-(.LPC0_10+8)
.LCPI0_11:
	.long	.L.str.4-(.LPC0_11+8)
.LCPI0_12:
	.long	.L.str.3-(.LPC0_12+8)
.LCPI0_13:
	.long	.L.str.5-(.LPC0_13+8)
.LCPI0_14:
	.long	.L.str.6-(.LPC0_14+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"TZ"
	.size	.L.str, 3

	.type	zones,%object                   @ @zones
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
zones:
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
	.size	zones, 48

	.type	.L.str.1,%object                @ @.str.1
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.1:
	.asciz	"%s: %s %s %ld %d\n"
	.size	.L.str.1, 18

	.type	times,%object                   @ @times
	.section	.rodata,"a",%progbits
	.p2align	2, 0x0
times:
	.long	0                               @ 0x0
	.long	951782400                       @ 0x38bb0c00
	.long	1111885199                      @ 0x4246058f
	.long	1111885200                      @ 0x42460590
	.long	1711846799                      @ 0x6608b58f
	.long	1711846800                      @ 0x6608b590
	.long	1710053999                      @ 0x65ed5a6f
	.long	1710054000                      @ 0x65ed5a70
	.long	1730005200                      @ 0x671dc8d0
	.long	1730611799                      @ 0x67270a57
	.long	1730615400                      @ 0x67271868
	.long	1712415600                      @ 0x66116370
	.long	1728144000                      @ 0x67016280
	.long	2000000000                      @ 0x77359400
	.size	times, 56

	.type	.L.str.2,%object                @ @.str.2
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.2:
	.asciz	" "
	.size	.L.str.2, 2

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"  %lld"
	.size	.L.str.3, 7

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	" %d %d\n"
	.size	.L.str.4, 8

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.zero	1
	.size	.L.str.5, 1

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"  %d\n"
	.size	.L.str.6, 6

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"UTC0"
	.size	.L.str.7, 5

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"EST5EDT,M3.2.0,M11.1.0"
	.size	.L.str.8, 23

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"CET-1CEST,M3.5.0,M10.5.0/3"
	.size	.L.str.9, 27

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"AEST-10AEDT,M10.1.0,M4.1.0/3"
	.size	.L.str.10, 29

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"<+0330>-3:30"
	.size	.L.str.11, 13

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"NZST-12NZDT,M9.5.0,M4.1.0/3"
	.size	.L.str.12, 28

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"<-03>3<-02>,M3.5.0/-2,M10.5.0/-1"
	.size	.L.str.13, 33

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"GMT0BST,M3.5.0/1,M10.5.0"
	.size	.L.str.14, 25

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"ABC5:15:30DEF3,J60/0,300/12:30"
	.size	.L.str.15, 31

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	":IST-5:30"
	.size	.L.str.16, 10

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"9bad"
	.size	.L.str.17, 5

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"Foo/Bar"
	.size	.L.str.18, 8

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"%Y-%m-%d %H:%M:%S %Z %z %j"
	.size	.L.str.19, 27

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"%s %s %d\n"
	.size	.L.str.20, 10

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

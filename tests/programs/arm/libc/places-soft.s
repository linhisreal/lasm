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
	.file	"places.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#148
	sub	sp, sp, #148
	add	r0, sp, #24
	add	r6, sp, #68
	add	r0, r0, #24
	str	r0, [sp, #12]                   @ 4-byte Spill
	ldr	r9, .LCPI0_0
	mov	r7, #0
	mov	r1, #0
.LPC0_0:
	ldr	r9, [pc, r9]
	ldr	r10, .LCPI0_1
	ldr	r11, .LCPI0_2
.LPC0_1:
	add	r10, pc, r10
.LPC0_2:
	add	r11, pc, r11
	b	.LBB0_2
.LBB0_1:                                @   in Loop: Header=BB0_2 Depth=1
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	ldr	r9, .LCPI0_25
	add	r1, r1, #1
	cmp	r1, #16
.LPC0_25:
	ldr	r9, [pc, r9]
	ldr	r10, .LCPI0_26
.LPC0_26:
	add	r10, pc, r10
	beq	.LBB0_12
.LBB0_2:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_3 Depth 2
                                        @     Child Loop BB0_6 Depth 2
	ldr	r0, .LCPI0_3
	mov	r2, #1
	str	r1, [sp, #8]                    @ 4-byte Spill
.LPC0_3:
	add	r0, pc, r0
	ldr	r5, [r0, r1, lsl #2]
	ldr	r0, .LCPI0_4
.LPC0_4:
	add	r0, pc, r0
	mov	r1, r5
	bl	setenv
	bl	tzset
	ldr	r0, .LCPI0_5
.LPC0_5:
	ldr	r0, [pc, r0]
	ldrd	r2, r3, [r0]
	ldr	r0, [r9]
	ldr	r1, .LCPI0_6
.LPC0_6:
	ldr	r1, [pc, r1]
	ldr	r1, [r1]
	cmp	r1, #0
	movwne	r1, #1
	strd	r0, r1, [sp]
	mov	r1, r5
	ldr	r0, .LCPI0_7
.LPC0_7:
	add	r0, pc, r0
	bl	printf
	add	r8, sp, #24
	mov	r4, #0
.LBB0_3:                                @   Parent Loop BB0_2 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldr	r0, [r10, -r4, lsl #2]
	str	r0, [sp, #24]
	asr	r0, r0, #31
	str	r0, [sp, #28]
	mov	r0, r8
	bl	__localtime64
	mov	r5, r0
	mov	r0, r6
	mov	r1, #80
	mov	r2, r11
	mov	r3, r5
	bl	strftime
	ldr	r3, [r5, #32]
	mov	r2, r6
	ldr	r0, .LCPI0_8
	ldr	r1, .LCPI0_9
.LPC0_8:
	add	r0, pc, r0
.LPC0_9:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI0_10
.LPC0_10:
	ldr	r0, [pc, r0]
	ldr	r3, [r9]
	ldm	r0, {r2, r5}
	ldr	r0, .LCPI0_11
	mov	r1, r2
	mov	r2, r5
.LPC0_11:
	add	r0, pc, r0
	bl	printf
	sub	r4, r4, #1
	cmn	r4, #22
	bne	.LBB0_3
@ %bb.4:                                @   in Loop: Header=BB0_2 Depth=1
	mov	r8, #0
	b	.LBB0_6
.LBB0_5:                                @   in Loop: Header=BB0_6 Depth=2
	mov	r0, #10
	bl	putchar
	add	r8, r8, #24
	cmp	r8, #216
	beq	.LBB0_1
.LBB0_6:                                @   Parent Loop BB0_2 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	mov	r0, #0
	str	r7, [sp, #64]
	str	r7, [sp, #60]
	mvn	r7, #0
	str	r7, [sp, #56]
	movw	r2, #1900
	str	r0, [sp, #52]
	str	r0, [sp, #48]
	ldr	r0, .LCPI0_12
.LPC0_12:
	add	r0, pc, r0
	ldr	r1, [r0, r8]!
	sub	r1, r1, r2
	ldr	r9, [r0, #12]
	ldr	r11, [r0, #16]
	str	r1, [sp, #20]                   @ 4-byte Spill
	str	r1, [sp, #44]
	ldmib	r0, {r1, r10}
	ldr	r0, [r0, #20]
	sub	r4, r1, #1
	str	r0, [sp, #16]                   @ 4-byte Spill
	str	r0, [sp, #24]
	add	r0, sp, #24
	str	r10, [sp, #36]
	str	r9, [sp, #32]
	str	r11, [sp, #28]
	str	r4, [sp, #40]
	bl	__mktime64
	mov	r5, r0
	ldr	r0, .LCPI0_13
	mov	r2, r5
	mov	r3, r1
.LPC0_13:
	add	r0, pc, r0
	mov	r6, r1
	bl	printf
	eor	r0, r6, r7
	eor	r1, r5, r7
	add	r6, sp, #24
	orrs	r0, r1, r0
	beq	.LBB0_8
@ %bb.7:                                @   in Loop: Header=BB0_6 Depth=2
	ldr	r2, .LCPI0_14
	add	r5, sp, #68
	mov	r1, #80
	mov	r3, r6
.LPC0_14:
	add	r2, pc, r2
	mov	r0, r5
	bl	strftime
	ldr	r3, [sp, #56]
	mov	r2, r5
	ldr	r0, .LCPI0_15
	ldr	r1, .LCPI0_16
.LPC0_15:
	add	r0, pc, r0
.LPC0_16:
	add	r1, pc, r1
	bl	printf
.LBB0_8:                                @   in Loop: Header=BB0_6 Depth=2
	mov	r0, #10
	bl	putchar
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	mov	r7, #0
	str	r4, [sp, #40]
	str	r10, [sp, #36]
	str	r7, [r0]
	str	r7, [r0, #4]
	str	r7, [r0, #8]
	str	r7, [r0, #12]
	str	r7, [r0, #16]
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	str	r0, [sp, #44]
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	str	r0, [sp, #24]
	mov	r0, r6
	str	r9, [sp, #32]
	str	r11, [sp, #28]
	bl	__mktime64
	mov	r5, r0
	ldr	r0, .LCPI0_17
	mov	r2, r5
	mov	r3, r1
.LPC0_17:
	add	r0, pc, r0
	mov	r6, r1
	bl	printf
	mvn	r1, #0
	eor	r0, r6, r1
	eor	r1, r5, r1
	add	r6, sp, #24
	orrs	r0, r1, r0
	beq	.LBB0_10
@ %bb.9:                                @   in Loop: Header=BB0_6 Depth=2
	ldr	r2, .LCPI0_18
	add	r5, sp, #68
	mov	r1, #80
	mov	r3, r6
.LPC0_18:
	add	r2, pc, r2
	mov	r0, r5
	bl	strftime
	ldr	r3, [sp, #56]
	mov	r2, r5
	ldr	r0, .LCPI0_19
	ldr	r1, .LCPI0_20
.LPC0_19:
	add	r0, pc, r0
.LPC0_20:
	add	r1, pc, r1
	bl	printf
.LBB0_10:                               @   in Loop: Header=BB0_6 Depth=2
	mov	r0, #10
	bl	putchar
	mov	r0, #1
	str	r7, [sp, #64]
	str	r0, [sp, #56]
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	str	r0, [sp, #44]
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	str	r0, [sp, #24]
	mov	r0, r6
	str	r7, [sp, #60]
	str	r7, [sp, #52]
	str	r7, [sp, #48]
	str	r4, [sp, #40]
	str	r10, [sp, #36]
	str	r9, [sp, #32]
	str	r11, [sp, #28]
	bl	__mktime64
	mov	r5, r0
	ldr	r0, .LCPI0_21
	mov	r2, r5
	mov	r3, r1
.LPC0_21:
	add	r0, pc, r0
	mov	r6, r1
	bl	printf
	ldr	r11, .LCPI0_22
	mvn	r1, #0
	ldr	r4, .LCPI0_23
	eor	r0, r6, r1
	eor	r1, r5, r1
	add	r3, sp, #24
	add	r6, sp, #68
.LPC0_22:
	add	r11, pc, r11
.LPC0_23:
	add	r4, pc, r4
	orrs	r0, r1, r0
	beq	.LBB0_5
@ %bb.11:                               @   in Loop: Header=BB0_6 Depth=2
	mov	r0, r6
	mov	r1, #80
	mov	r2, r11
	bl	strftime
	ldr	r3, [sp, #56]
	mov	r0, r4
	ldr	r1, .LCPI0_24
	mov	r2, r6
.LPC0_24:
	add	r1, pc, r1
	bl	printf
	b	.LBB0_5
.LBB0_12:
	mov	r0, #0
	add	sp, sp, #148
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.13:
.LCPI0_0:
.Ltmp0:
	.long	timezone(GOT_PREL)-((.LPC0_0+8)-.Ltmp0)
.LCPI0_1:
	.long	times-(.LPC0_1+8)
.LCPI0_2:
	.long	.L.str.23-(.LPC0_2+8)
.LCPI0_3:
	.long	zones-(.LPC0_3+8)
.LCPI0_4:
	.long	.L.str-(.LPC0_4+8)
.LCPI0_5:
.Ltmp1:
	.long	tzname(GOT_PREL)-((.LPC0_5+8)-.Ltmp1)
.LCPI0_6:
.Ltmp2:
	.long	daylight(GOT_PREL)-((.LPC0_6+8)-.Ltmp2)
.LCPI0_7:
	.long	.L.str.1-(.LPC0_7+8)
.LCPI0_8:
	.long	.L.str.24-(.LPC0_8+8)
.LCPI0_9:
	.long	.L.str.2-(.LPC0_9+8)
.LCPI0_10:
.Ltmp3:
	.long	tzname(GOT_PREL)-((.LPC0_10+8)-.Ltmp3)
.LCPI0_11:
	.long	.L.str.3-(.LPC0_11+8)
.LCPI0_12:
	.long	dates-(.LPC0_12+8)
.LCPI0_13:
	.long	.L.str.4-(.LPC0_13+8)
.LCPI0_14:
	.long	.L.str.23-(.LPC0_14+8)
.LCPI0_15:
	.long	.L.str.24-(.LPC0_15+8)
.LCPI0_16:
	.long	.L.str.5-(.LPC0_16+8)
.LCPI0_17:
	.long	.L.str.4-(.LPC0_17+8)
.LCPI0_18:
	.long	.L.str.23-(.LPC0_18+8)
.LCPI0_19:
	.long	.L.str.24-(.LPC0_19+8)
.LCPI0_20:
	.long	.L.str.5-(.LPC0_20+8)
.LCPI0_21:
	.long	.L.str.4-(.LPC0_21+8)
.LCPI0_22:
	.long	.L.str.23-(.LPC0_22+8)
.LCPI0_23:
	.long	.L.str.24-(.LPC0_23+8)
.LCPI0_24:
	.long	.L.str.5-(.LPC0_24+8)
.LCPI0_25:
.Ltmp4:
	.long	timezone(GOT_PREL)-((.LPC0_25+8)-.Ltmp4)
.LCPI0_26:
	.long	times-(.LPC0_26+8)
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
	.long	.L.str.19
	.long	.L.str.20
	.long	.L.str.21
	.long	.L.str.22
	.size	zones, 64

	.type	.L.str.1,%object                @ @.str.1
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.1:
	.asciz	"%s: %s %s %ld %d\n"
	.size	.L.str.1, 18

	.type	times,%object                   @ @times
	.section	.rodata,"a",%progbits
	.p2align	2, 0x0
times:
	.long	2147483648                      @ 0x80000000
	.long	2661686896                      @ 0x9ea61e70
	.long	3294967296                      @ 0xc4653600
	.long	3414749296                      @ 0xcb88f070
	.long	0                               @ 0x0
	.long	9972000                         @ 0x982920
	.long	120000000                       @ 0x7270e00
	.long	467596800                       @ 0x1bdef600
	.long	828234000                       @ 0x315dd910
	.long	1000000000                      @ 0x3b9aca00
	.long	1111885199                      @ 0x4246058f
	.long	1325239200                      @ 0x4efd8ba0
	.long	1325325600                      @ 0x4efedd20
	.long	1552201199                      @ 0x5c84b5ef
	.long	1552201200                      @ 0x5c84b5f0
	.long	1583000000                      @ 0x5e5aa9c0
	.long	1711846800                      @ 0x6608b590
	.long	1720000000                      @ 0x66851e00
	.long	1730611799                      @ 0x67270a57
	.long	1730615400                      @ 0x67271868
	.long	2000000000                      @ 0x77359400
	.long	2147483647                      @ 0x7fffffff
	.size	times, 88

	.type	.L.str.2,%object                @ @.str.2
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.2:
	.asciz	" "
	.size	.L.str.2, 2

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	" %s %s %ld\n"
	.size	.L.str.3, 12

	.type	dates,%object                   @ @dates
	.section	.rodata,"a",%progbits
	.p2align	2, 0x0
dates:
	.long	2024                            @ 0x7e8
	.long	3                               @ 0x3
	.long	10                              @ 0xa
	.long	2                               @ 0x2
	.long	30                              @ 0x1e
	.long	0                               @ 0x0
	.long	2024                            @ 0x7e8
	.long	7                               @ 0x7
	.long	4                               @ 0x4
	.long	12                              @ 0xc
	.long	0                               @ 0x0
	.long	0                               @ 0x0
	.long	2024                            @ 0x7e8
	.long	1                               @ 0x1
	.long	31                              @ 0x1f
	.long	23                              @ 0x17
	.long	59                              @ 0x3b
	.long	59                              @ 0x3b
	.long	2011                            @ 0x7db
	.long	12                              @ 0xc
	.long	30                              @ 0x1e
	.long	12                              @ 0xc
	.long	0                               @ 0x0
	.long	0                               @ 0x0
	.long	1969                            @ 0x7b1
	.long	7                               @ 0x7
	.long	20                              @ 0x14
	.long	20                              @ 0x14
	.long	17                              @ 0x11
	.long	40                              @ 0x28
	.long	1995                            @ 0x7cb
	.long	14                              @ 0xe
	.long	40                              @ 0x28
	.long	25                              @ 0x19
	.long	61                              @ 0x3d
	.long	61                              @ 0x3d
	.long	1943                            @ 0x797
	.long	6                               @ 0x6
	.long	1                               @ 0x1
	.long	0                               @ 0x0
	.long	0                               @ 0x0
	.long	0                               @ 0x0
	.long	2024                            @ 0x7e8
	.long	3                               @ 0x3
	.long	31                              @ 0x1f
	.long	1                               @ 0x1
	.long	30                              @ 0x1e
	.long	0                               @ 0x0
	.long	2090                            @ 0x82a
	.long	7                               @ 0x7
	.long	1                               @ 0x1
	.long	0                               @ 0x0
	.long	0                               @ 0x0
	.long	0                               @ 0x0
	.size	dates, 216

	.type	.L.str.4,%object                @ @.str.4
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.4:
	.asciz	" %lld"
	.size	.L.str.4, 6

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.zero	1
	.size	.L.str.5, 1

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"America/New_York"
	.size	.L.str.7, 17

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"Europe/London"
	.size	.L.str.8, 14

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"Europe/Dublin"
	.size	.L.str.9, 14

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"Asia/Ho_Chi_Minh"
	.size	.L.str.10, 17

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"Asia/Kolkata"
	.size	.L.str.11, 13

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"Australia/Lord_Howe"
	.size	.L.str.12, 20

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"America/Sao_Paulo"
	.size	.L.str.13, 18

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"Africa/Casablanca"
	.size	.L.str.14, 18

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"Pacific/Apia"
	.size	.L.str.15, 13

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	":Asia/Tokyo"
	.size	.L.str.16, 12

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"EST5EDT"
	.size	.L.str.17, 8

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"UTC"
	.size	.L.str.18, 4

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"Etc/GMT+5"
	.size	.L.str.19, 10

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"Asia/Tehran"
	.size	.L.str.20, 12

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"America/St_Johns"
	.size	.L.str.21, 17

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"/no/such/file"
	.size	.L.str.22, 14

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	"%Y-%m-%d %H:%M:%S %Z %z %j"
	.size	.L.str.23, 27

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"%s %s %d"
	.size	.L.str.24, 9

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

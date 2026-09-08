	.text
	.file	"places.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #240
	.cfi_def_cfa_offset 240
	stp	x29, x30, [sp, #144]            // 16-byte Folded Spill
	stp	x28, x27, [sp, #160]            // 16-byte Folded Spill
	stp	x26, x25, [sp, #176]            // 16-byte Folded Spill
	stp	x24, x23, [sp, #192]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #208]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #224]            // 16-byte Folded Spill
	add	x29, sp, #144
	.cfi_def_cfa w29, 96
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w24, -48
	.cfi_offset w25, -56
	.cfi_offset w26, -64
	.cfi_offset w27, -72
	.cfi_offset w28, -80
	.cfi_offset w30, -88
	.cfi_offset w29, -96
	mov	x8, xzr
	adrp	x20, tzname
	add	x20, x20, :lo12:tzname
	adrp	x21, times
	add	x21, x21, :lo12:times
	adrp	x25, .L.str.23
	add	x25, x25, :lo12:.L.str.23
	adrp	x22, .L.str.24
	add	x22, x22, :lo12:.L.str.24
	add	x28, sp, #8
	adrp	x23, .L.str.2
	add	x23, x23, :lo12:.L.str.2
	adrp	x24, .L.str.3
	add	x24, x24, :lo12:.L.str.3
	adrp	x26, timezone
	b	.LBB0_2
.LBB0_1:                                //   in Loop: Header=BB0_2 Depth=1
	ldr	x8, [sp]                        // 8-byte Folded Reload
	adrp	x20, tzname
	add	x20, x20, :lo12:tzname
	adrp	x21, times
	add	x21, x21, :lo12:times
	adrp	x22, .L.str.24
	add	x22, x22, :lo12:.L.str.24
	add	x8, x8, #1
	adrp	x23, .L.str.2
	add	x23, x23, :lo12:.L.str.2
	cmp	x8, #16
	adrp	x24, .L.str.3
	add	x24, x24, :lo12:.L.str.3
	adrp	x26, timezone
	b.eq	.LBB0_12
.LBB0_2:                                // =>This Loop Header: Depth=1
                                        //     Child Loop BB0_3 Depth 2
                                        //     Child Loop BB0_6 Depth 2
	adrp	x9, zones
	add	x9, x9, :lo12:zones
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	ldr	x27, [x9, x8, lsl #3]
	mov	w2, #1                          // =0x1
	str	x8, [sp]                        // 8-byte Folded Spill
	mov	x1, x27
	bl	setenv
	bl	tzset
	adrp	x8, daylight
	ldp	x2, x3, [x20]
	ldr	w8, [x8, :lo12:daylight]
	ldr	x4, [x26, :lo12:timezone]
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	mov	x1, x27
	cmp	w8, #0
	cset	w5, ne
	bl	printf
	mov	x19, xzr
.LBB0_3:                                //   Parent Loop BB0_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	ldr	x8, [x21, x19]
	add	x0, sp, #8
	str	x8, [sp, #8]
	bl	localtime
	mov	x27, x0
	add	x0, sp, #64
	mov	w1, #80                         // =0x50
	mov	x2, x25
	mov	x3, x27
	bl	strftime
	ldr	w3, [x27, #32]
	add	x2, sp, #64
	mov	x0, x22
	mov	x1, x23
	bl	printf
	ldp	x1, x2, [x20]
	mov	x0, x24
	ldr	x3, [x26, :lo12:timezone]
	bl	printf
	add	x19, x19, #8
	cmp	x19, #176
	b.ne	.LBB0_3
// %bb.4:                               //   in Loop: Header=BB0_2 Depth=1
	mov	x24, xzr
	b	.LBB0_6
.LBB0_5:                                //   in Loop: Header=BB0_6 Depth=2
	mov	w0, #10                         // =0xa
	bl	putchar
	add	x24, x24, #24
	cmp	x24, #216
	b.eq	.LBB0_1
.LBB0_6:                                //   Parent Loop BB0_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	adrp	x8, dates
	add	x8, x8, :lo12:dates
	add	x0, sp, #8
	add	x8, x8, x24
	str	xzr, [sp, #32]
	ldp	w20, w23, [x8, #16]
	ldp	w19, w26, [x8, #8]
	ldp	w8, w9, [x8]
	stp	w23, w20, [sp, #8]
	stp	w26, w19, [sp, #16]
	sub	w21, w9, #1
	sub	w22, w8, #1900
	mov	w8, #-1                         // =0xffffffff
	stp	w21, w22, [sp, #24]
	str	w8, [sp, #40]
	stp	xzr, xzr, [x28, #40]
	bl	mktime
	mov	x27, x0
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	mov	x1, x27
	bl	printf
	cmn	x27, #1
	b.eq	.LBB0_8
// %bb.7:                               //   in Loop: Header=BB0_6 Depth=2
	add	x0, sp, #64
	add	x3, sp, #8
	mov	w1, #80                         // =0x50
	mov	x2, x25
	bl	strftime
	ldr	w3, [sp, #40]
	add	x2, sp, #64
	adrp	x0, .L.str.24
	add	x0, x0, :lo12:.L.str.24
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	bl	printf
.LBB0_8:                                //   in Loop: Header=BB0_6 Depth=2
	mov	w0, #10                         // =0xa
	bl	putchar
	add	x0, sp, #8
	stp	w23, w20, [sp, #8]
	stp	w26, w19, [sp, #16]
	stp	w21, w22, [sp, #24]
	str	xzr, [sp, #32]
	str	wzr, [sp, #40]
	stp	xzr, xzr, [x28, #40]
	bl	mktime
	mov	x27, x0
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	mov	x1, x27
	bl	printf
	cmn	x27, #1
	b.eq	.LBB0_10
// %bb.9:                               //   in Loop: Header=BB0_6 Depth=2
	add	x0, sp, #64
	add	x3, sp, #8
	mov	w1, #80                         // =0x50
	mov	x2, x25
	bl	strftime
	ldr	w3, [sp, #40]
	add	x2, sp, #64
	adrp	x0, .L.str.24
	add	x0, x0, :lo12:.L.str.24
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	bl	printf
.LBB0_10:                               //   in Loop: Header=BB0_6 Depth=2
	mov	w0, #10                         // =0xa
	bl	putchar
	mov	w8, #1                          // =0x1
	add	x0, sp, #8
	stp	w23, w20, [sp, #8]
	stp	w26, w19, [sp, #16]
	stp	w21, w22, [sp, #24]
	str	xzr, [sp, #32]
	str	w8, [sp, #40]
	stp	xzr, xzr, [x28, #40]
	bl	mktime
	mov	x27, x0
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	mov	x1, x27
	bl	printf
	cmn	x27, #1
	b.eq	.LBB0_5
// %bb.11:                              //   in Loop: Header=BB0_6 Depth=2
	add	x0, sp, #64
	add	x3, sp, #8
	mov	w1, #80                         // =0x50
	mov	x2, x25
	bl	strftime
	ldr	w3, [sp, #40]
	add	x2, sp, #64
	adrp	x0, .L.str.24
	add	x0, x0, :lo12:.L.str.24
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	bl	printf
	b	.LBB0_5
.LBB0_12:
	mov	w0, wzr
	.cfi_def_cfa wsp, 240
	ldp	x20, x19, [sp, #224]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #208]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #192]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #176]            // 16-byte Folded Reload
	ldp	x28, x27, [sp, #160]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #144]            // 16-byte Folded Reload
	add	sp, sp, #240
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w24
	.cfi_restore w25
	.cfi_restore w26
	.cfi_restore w27
	.cfi_restore w28
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"TZ"
	.size	.L.str, 3

	.type	zones,@object                   // @zones
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
zones:
	.xword	.L.str.7
	.xword	.L.str.8
	.xword	.L.str.9
	.xword	.L.str.10
	.xword	.L.str.11
	.xword	.L.str.12
	.xword	.L.str.13
	.xword	.L.str.14
	.xword	.L.str.15
	.xword	.L.str.16
	.xword	.L.str.17
	.xword	.L.str.18
	.xword	.L.str.19
	.xword	.L.str.20
	.xword	.L.str.21
	.xword	.L.str.22
	.size	zones, 128

	.type	.L.str.1,@object                // @.str.1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.asciz	"%s: %s %s %ld %d\n"
	.size	.L.str.1, 18

	.type	times,@object                   // @times
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
times:
	.xword	-2147483648                     // 0xffffffff80000000
	.xword	-1633280400                     // 0xffffffff9ea61e70
	.xword	-1000000000                     // 0xffffffffc4653600
	.xword	-880218000                      // 0xffffffffcb88f070
	.xword	0                               // 0x0
	.xword	9972000                         // 0x982920
	.xword	120000000                       // 0x7270e00
	.xword	467596800                       // 0x1bdef600
	.xword	828234000                       // 0x315dd910
	.xword	1000000000                      // 0x3b9aca00
	.xword	1111885199                      // 0x4246058f
	.xword	1325239200                      // 0x4efd8ba0
	.xword	1325325600                      // 0x4efedd20
	.xword	1552201199                      // 0x5c84b5ef
	.xword	1552201200                      // 0x5c84b5f0
	.xword	1583000000                      // 0x5e5aa9c0
	.xword	1711846800                      // 0x6608b590
	.xword	1720000000                      // 0x66851e00
	.xword	1730611799                      // 0x67270a57
	.xword	1730615400                      // 0x67271868
	.xword	2000000000                      // 0x77359400
	.xword	2147483647                      // 0x7fffffff
	.size	times, 176

	.type	.L.str.2,@object                // @.str.2
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.2:
	.asciz	" "
	.size	.L.str.2, 2

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	" %s %s %ld\n"
	.size	.L.str.3, 12

	.type	dates,@object                   // @dates
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
dates:
	.word	2024                            // 0x7e8
	.word	3                               // 0x3
	.word	10                              // 0xa
	.word	2                               // 0x2
	.word	30                              // 0x1e
	.word	0                               // 0x0
	.word	2024                            // 0x7e8
	.word	7                               // 0x7
	.word	4                               // 0x4
	.word	12                              // 0xc
	.word	0                               // 0x0
	.word	0                               // 0x0
	.word	2024                            // 0x7e8
	.word	1                               // 0x1
	.word	31                              // 0x1f
	.word	23                              // 0x17
	.word	59                              // 0x3b
	.word	59                              // 0x3b
	.word	2011                            // 0x7db
	.word	12                              // 0xc
	.word	30                              // 0x1e
	.word	12                              // 0xc
	.word	0                               // 0x0
	.word	0                               // 0x0
	.word	1969                            // 0x7b1
	.word	7                               // 0x7
	.word	20                              // 0x14
	.word	20                              // 0x14
	.word	17                              // 0x11
	.word	40                              // 0x28
	.word	1995                            // 0x7cb
	.word	14                              // 0xe
	.word	40                              // 0x28
	.word	25                              // 0x19
	.word	61                              // 0x3d
	.word	61                              // 0x3d
	.word	1943                            // 0x797
	.word	6                               // 0x6
	.word	1                               // 0x1
	.word	0                               // 0x0
	.word	0                               // 0x0
	.word	0                               // 0x0
	.word	2024                            // 0x7e8
	.word	3                               // 0x3
	.word	31                              // 0x1f
	.word	1                               // 0x1
	.word	30                              // 0x1e
	.word	0                               // 0x0
	.word	2090                            // 0x82a
	.word	7                               // 0x7
	.word	1                               // 0x1
	.word	0                               // 0x0
	.word	0                               // 0x0
	.word	0                               // 0x0
	.size	dates, 216

	.type	.L.str.4,@object                // @.str.4
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.4:
	.asciz	" %lld"
	.size	.L.str.4, 6

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.zero	1
	.size	.L.str.5, 1

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"America/New_York"
	.size	.L.str.7, 17

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"Europe/London"
	.size	.L.str.8, 14

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"Europe/Dublin"
	.size	.L.str.9, 14

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"Asia/Ho_Chi_Minh"
	.size	.L.str.10, 17

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"Asia/Kolkata"
	.size	.L.str.11, 13

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"Australia/Lord_Howe"
	.size	.L.str.12, 20

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"America/Sao_Paulo"
	.size	.L.str.13, 18

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"Africa/Casablanca"
	.size	.L.str.14, 18

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"Pacific/Apia"
	.size	.L.str.15, 13

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	":Asia/Tokyo"
	.size	.L.str.16, 12

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"EST5EDT"
	.size	.L.str.17, 8

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"UTC"
	.size	.L.str.18, 4

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"Etc/GMT+5"
	.size	.L.str.19, 10

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"Asia/Tehran"
	.size	.L.str.20, 12

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"America/St_Johns"
	.size	.L.str.21, 17

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"/no/such/file"
	.size	.L.str.22, 14

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"%Y-%m-%d %H:%M:%S %Z %z %j"
	.size	.L.str.23, 27

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"%s %s %d"
	.size	.L.str.24, 9

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig

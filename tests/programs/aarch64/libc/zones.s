	.text
	.file	"zones.c"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          // -- Begin function main
.LCPI0_0:
	.word	30                              // 0x1e
	.word	12                              // 0xc
	.word	32                              // 0x20
	.word	6                               // 0x6
	.text
	.globl	main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #256
	.cfi_def_cfa_offset 256
	stp	x29, x30, [sp, #160]            // 16-byte Folded Spill
	stp	x28, x27, [sp, #176]            // 16-byte Folded Spill
	stp	x26, x25, [sp, #192]            // 16-byte Folded Spill
	stp	x24, x23, [sp, #208]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #224]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #240]            // 16-byte Folded Spill
	add	x29, sp, #160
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
	adrp	x8, .LCPI0_0
	mov	x19, xzr
	adrp	x20, tzname
	add	x20, x20, :lo12:tzname
	ldr	q0, [x8, :lo12:.LCPI0_0]
	adrp	x26, times
	add	x26, x26, :lo12:times
	adrp	x21, .L.str.19
	add	x21, x21, :lo12:.L.str.19
	adrp	x22, .L.str.20
	add	x22, x22, :lo12:.L.str.20
	adrp	x23, .L.str.2
	add	x23, x23, :lo12:.L.str.2
	adrp	x24, .L.str.3
	add	x24, x24, :lo12:.L.str.3
	adrp	x25, .L.str.4
	add	x25, x25, :lo12:.L.str.4
	adrp	x27, .L.str.6
	add	x27, x27, :lo12:.L.str.6
	str	q0, [sp]                        // 16-byte Folded Spill
.LBB0_1:                                // =>This Loop Header: Depth=1
                                        //     Child Loop BB0_2 Depth 2
	adrp	x8, zones
	add	x8, x8, :lo12:zones
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	ldr	x28, [x8, x19, lsl #3]
	mov	w2, #1                          // =0x1
	mov	x1, x28
	bl	setenv
	bl	tzset
	adrp	x8, daylight
	ldp	x2, x3, [x20]
	ldr	w8, [x8, :lo12:daylight]
	adrp	x9, timezone
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	ldr	x4, [x9, :lo12:timezone]
	mov	x1, x28
	cmp	w8, #0
	cset	w5, ne
	bl	printf
	mov	x28, xzr
.LBB0_2:                                //   Parent Loop BB0_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	ldr	x8, [x26, x28]
	add	x0, sp, #72
	str	x8, [sp, #72]
	bl	localtime
	ldp	q1, q0, [x0, #16]
	add	x3, sp, #16
	ldr	x8, [x0, #48]
	ldr	q2, [x0]
	add	x0, sp, #80
	mov	w1, #80                         // =0x50
	mov	x2, x21
	str	x8, [sp, #64]
	stp	q1, q0, [sp, #32]
	str	q2, [sp, #16]
	bl	strftime
	ldr	w3, [sp, #48]
	add	x2, sp, #80
	mov	x0, x22
	mov	x1, x23
	bl	printf
	ldr	w8, [sp, #32]
	add	x0, sp, #16
	str	wzr, [sp, #48]
	add	w8, w8, #5
	str	w8, [sp, #32]
	bl	mktime
	mov	x1, x0
	mov	x0, x24
	bl	printf
	ldr	w1, [sp, #24]
	ldr	w2, [sp, #48]
	mov	x0, x25
	bl	printf
	add	x28, x28, #8
	cmp	x28, #112
	b.ne	.LBB0_2
// %bb.3:                               //   in Loop: Header=BB0_1 Depth=1
	movi	v0.2d, #0000000000000000
	mov	w8, #124                        // =0x7c
	add	x0, sp, #16
	str	xzr, [sp, #64]
	stp	q0, q0, [sp, #16]
	str	q0, [sp, #48]
	ldr	q0, [sp]                        // 16-byte Folded Reload
	str	w8, [sp, #36]
	mov	w8, #-1                         // =0xffffffff
	stur	q0, [sp, #20]
	str	w8, [sp, #48]
	bl	mktime
	mov	x1, x0
	mov	x0, x24
	bl	printf
	add	x0, sp, #80
	add	x3, sp, #16
	mov	w1, #80                         // =0x50
	mov	x2, x21
	bl	strftime
	ldr	w3, [sp, #48]
	add	x2, sp, #80
	mov	x0, x22
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	bl	printf
	mov	w8, #7680                       // =0x1e00
	add	x0, sp, #80
	movk	w8, #26245, lsl #16
	str	x8, [sp, #80]
	bl	gmtime
	ldr	w1, [x0, #8]
	mov	x0, x27
	bl	printf
	add	x19, x19, #1
	cmp	x19, #12
	b.ne	.LBB0_1
// %bb.4:
	mov	w0, wzr
	.cfi_def_cfa wsp, 256
	ldp	x20, x19, [sp, #240]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #224]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #208]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #192]            // 16-byte Folded Reload
	ldp	x28, x27, [sp, #176]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #160]            // 16-byte Folded Reload
	add	sp, sp, #256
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
	.size	zones, 96

	.type	.L.str.1,@object                // @.str.1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.asciz	"%s: %s %s %ld %d\n"
	.size	.L.str.1, 18

	.type	times,@object                   // @times
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
times:
	.xword	0                               // 0x0
	.xword	951782400                       // 0x38bb0c00
	.xword	1111885199                      // 0x4246058f
	.xword	1111885200                      // 0x42460590
	.xword	1711846799                      // 0x6608b58f
	.xword	1711846800                      // 0x6608b590
	.xword	1710053999                      // 0x65ed5a6f
	.xword	1710054000                      // 0x65ed5a70
	.xword	1730005200                      // 0x671dc8d0
	.xword	1730611799                      // 0x67270a57
	.xword	1730615400                      // 0x67271868
	.xword	1712415600                      // 0x66116370
	.xword	1728144000                      // 0x67016280
	.xword	2000000000                      // 0x77359400
	.size	times, 112

	.type	.L.str.2,@object                // @.str.2
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.2:
	.asciz	" "
	.size	.L.str.2, 2

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"  %lld"
	.size	.L.str.3, 7

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	" %d %d\n"
	.size	.L.str.4, 8

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.zero	1
	.size	.L.str.5, 1

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"  %d\n"
	.size	.L.str.6, 6

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"UTC0"
	.size	.L.str.7, 5

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"EST5EDT,M3.2.0,M11.1.0"
	.size	.L.str.8, 23

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"CET-1CEST,M3.5.0,M10.5.0/3"
	.size	.L.str.9, 27

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"AEST-10AEDT,M10.1.0,M4.1.0/3"
	.size	.L.str.10, 29

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"<+0330>-3:30"
	.size	.L.str.11, 13

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"NZST-12NZDT,M9.5.0,M4.1.0/3"
	.size	.L.str.12, 28

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"<-03>3<-02>,M3.5.0/-2,M10.5.0/-1"
	.size	.L.str.13, 33

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"GMT0BST,M3.5.0/1,M10.5.0"
	.size	.L.str.14, 25

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"ABC5:15:30DEF3,J60/0,300/12:30"
	.size	.L.str.15, 31

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	":IST-5:30"
	.size	.L.str.16, 10

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"9bad"
	.size	.L.str.17, 5

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"Foo/Bar"
	.size	.L.str.18, 8

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"%Y-%m-%d %H:%M:%S %Z %z %j"
	.size	.L.str.19, 27

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"%s %s %d\n"
	.size	.L.str.20, 10

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig

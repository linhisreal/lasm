	.text
	.file	"stdio.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #288
	.cfi_def_cfa_offset 288
	stp	x29, x30, [sp, #192]            // 16-byte Folded Spill
	stp	x28, x27, [sp, #208]            // 16-byte Folded Spill
	stp	x26, x25, [sp, #224]            // 16-byte Folded Spill
	stp	x24, x23, [sp, #240]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #256]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #272]            // 16-byte Folded Spill
	add	x29, sp, #192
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
	mov	x20, xzr
	adrp	x21, main.ints
	add	x21, x21, :lo12:main.ints
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	ldr	x19, [x21, x20]
	mov	w1, wzr
	mov	x0, x19
	bl	printf
	mov	x0, x19
	mov	w1, #1                          // =0x1
	bl	printf
	mov	x0, x19
	mov	w1, #-1                         // =0xffffffff
	bl	printf
	mov	x0, x19
	mov	w1, #42                         // =0x2a
	bl	printf
	mov	x0, x19
	mov	w1, #-12345                     // =0xffffcfc7
	bl	printf
	mov	x0, x19
	mov	w1, #2147483647                 // =0x7fffffff
	bl	printf
	mov	x0, x19
	mov	w1, #-2147483648                // =0x80000000
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	add	x20, x20, #8
	cmp	x20, #112
	b.ne	.LBB0_1
// %bb.2:
	mov	x22, #26865                     // =0x68f1
	mov	x23, #50455                     // =0xc517
	mov	x24, #17197                     // =0x432d
	mov	x25, #2621                      // =0xa3d
	mov	x19, #-7378697629483820647      // =0x9999999999999999
	mov	x20, #536870912                 // =0x20000000
	mov	x21, #1417674752                // =0x54800000
	movk	x22, #35043, lsl #16
	movk	x23, #51799, lsl #16
	movk	x24, #60188, lsl #16
	movk	x25, #41943, lsl #16
	movk	x19, #39322
	movk	x20, #41055, lsl #32
	movk	x21, #28468, lsl #32
	movk	x22, #63669, lsl #32
	movk	x23, #57733, lsl #32
	movk	x24, #14050, lsl #32
	movk	x25, #64880, lsl #32
	mov	x27, xzr
	adrp	x28, main.floats
	add	x28, x28, :lo12:main.floats
	movk	x19, #16313, lsl #48
	movk	x20, #16898, lsl #48
	movk	x21, #16797, lsl #48
	movk	x22, #16100, lsl #48
	movk	x23, #17631, lsl #48
	movk	x24, #16154, lsl #48
	movk	x25, #16419, lsl #48
.LBB0_3:                                // =>This Inner Loop Header: Depth=1
	ldr	x26, [x28, x27]
	mov	x1, xzr
	mov	x0, x26
	bl	printf
	mov	x0, x26
	mov	x1, #-9223372036854775808       // =0x8000000000000000
	bl	printf
	mov	x0, x26
	mov	x1, #4607182418800017408        // =0x3ff0000000000000
	bl	printf
	mov	x0, x26
	mov	x1, x19
	bl	printf
	mov	x0, x26
	mov	x1, #4612811918334230528        // =0x4004000000000000
	bl	printf
	mov	x0, x26
	mov	x1, #4615063718147915776        // =0x400c000000000000
	bl	printf
	mov	x1, #6148914691236517205        // =0x5555555555555555
	mov	x0, x26
	movk	x1, #49109, lsl #48
	bl	printf
	mov	x0, x26
	mov	x1, x20
	bl	printf
	mov	x0, x26
	mov	x1, x21
	bl	printf
	mov	x0, x26
	mov	x1, x22
	bl	printf
	mov	x0, x26
	mov	x1, x23
	bl	printf
	mov	x0, x26
	mov	w1, #1                          // =0x1
	bl	printf
	mov	x0, x26
	mov	x1, #9218868437227405311        // =0x7fefffffffffffff
	bl	printf
	mov	x0, x26
	mov	x1, #9218868437227405312        // =0x7ff0000000000000
	bl	printf
	mov	x0, x26
	mov	x1, #-4503599627370496          // =0xfff0000000000000
	bl	printf
	mov	x0, x26
	mov	x1, x24
	bl	printf
	mov	x1, #145680995713024            // =0x847f00000000
	mov	x0, x26
	movk	x1, #16686, lsl #48
	bl	printf
	mov	x0, x26
	mov	x1, x25
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	add	x27, x27, #8
	cmp	x27, #112
	b.ne	.LBB0_3
// %bb.4:
	mov	x3, #52719                      // =0xcdef
	adrp	x0, .L.str.28
	add	x0, x0, :lo12:.L.str.28
	movk	x3, #35243, lsl #16
	mov	x1, #-9223372036854775808       // =0x8000000000000000
	mov	x2, #-1                         // =0xffffffffffffffff
	movk	x3, #17767, lsl #32
	mov	w4, #77                         // =0x4d
	mov	w5, #88                         // =0x58
	movk	x3, #291, lsl #48
	mov	w6, #4660                       // =0x1234
	bl	printf
	mov	x8, #34414                      // =0x866e
	adrp	x1, .L.str.30
	add	x1, x1, :lo12:.L.str.30
	movk	x8, #61467, lsl #16
	mov	w9, #2                          // =0x2
	mov	w19, #7                         // =0x7
	movk	x8, #8697, lsl #32
	adrp	x0, .L.str.29
	add	x0, x0, :lo12:.L.str.29
	movk	x8, #16393, lsl #48
	mov	w20, #5                         // =0x5
	mov	x2, x1
	mov	x3, x1
	mov	x4, x1
	mov	w5, #120                        // =0x78
	mov	w6, #5                          // =0x5
	mov	w7, #7                          // =0x7
	str	x8, [sp, #24]
	str	w9, [sp, #16]
	str	w19, [sp, #8]
	str	w20, [sp]
	bl	printf
	mov	x8, #4622100592565682176        // =0x4025000000000000
	mov	w9, #10                         // =0xa
	mov	x10, #4616752568008179712       // =0x4012000000000000
	str	x8, [sp, #96]
	mov	x8, #4621537642612260864        // =0x4023000000000000
	adrp	x0, .L.str.31
	add	x0, x0, :lo12:.L.str.31
	str	x8, [sp, #80]
	mov	w8, #9                          // =0x9
	str	w8, [sp, #72]
	mov	x8, #4620974692658839552        // =0x4021000000000000
	mov	w1, #1                          // =0x1
	str	x8, [sp, #64]
	mov	w8, #8                          // =0x8
	mov	x2, #4609434218613702656        // =0x3ff8000000000000
	str	w9, [sp, #88]
	mov	x9, #4620130267728707584        // =0x401e000000000000
	mov	w3, #2                          // =0x2
	str	w8, [sp, #56]
	mov	x8, #4619004367821864960        // =0x401a000000000000
	mov	x4, #4612811918334230528        // =0x4004000000000000
	str	x9, [sp, #48]
	mov	w9, #6                          // =0x6
	mov	w5, #3                          // =0x3
	str	x8, [sp, #32]
	mov	x8, #4617878467915022336        // =0x4016000000000000
	mov	x6, #4615063718147915776        // =0x400c000000000000
	mov	w7, #4                          // =0x4
	str	w19, [sp, #40]
	str	w9, [sp, #24]
	str	x8, [sp, #16]
	str	w20, [sp, #8]
	str	x10, [sp]
	bl	printf
	mov	w3, #54919                      // =0xd687
	adrp	x1, .L.str.32
	add	x1, x1, :lo12:.L.str.32
	adrp	x2, .L.str.33
	add	x2, x2, :lo12:.L.str.33
	sub	x0, x29, #72
	movk	w3, #18, lsl #16
	bl	rest
	adrp	x1, .L.str.34
	add	x1, x1, :lo12:.L.str.34
	sub	x0, x29, #72
	mov	w2, #5                          // =0x5
	bl	rest
	adrp	x0, .L.str.35
	add	x0, x0, :lo12:.L.str.35
	mov	w1, #7                          // =0x7
	bl	printf
	adrp	x0, .L.str.38
	add	x0, x0, :lo12:.L.str.38
	sub	x1, x29, #76
	bl	printf
	ldur	w1, [x29, #-76]
	adrp	x0, .L.str.39
	add	x0, x0, :lo12:.L.str.39
	bl	printf
	adrp	x0, .L.str.40
	add	x0, x0, :lo12:.L.str.40
	bl	puts
	mov	w0, wzr
	.cfi_def_cfa wsp, 288
	ldp	x20, x19, [sp, #272]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #256]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #240]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #224]            // 16-byte Folded Reload
	ldp	x28, x27, [sp, #208]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #192]            // 16-byte Folded Reload
	add	sp, sp, #288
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
	.p2align	2                               // -- Begin function rest
	.type	rest,@function
rest:                                   // @rest
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #144
	.cfi_def_cfa_offset 144
	stp	x29, x30, [sp, #112]            // 16-byte Folded Spill
	str	x19, [sp, #128]                 // 8-byte Folded Spill
	add	x29, sp, #112
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	mov	x8, x1
	mov	x10, sp
	ldur	x12, [x29, #-16]
	stp	x2, x3, [sp]
	mov	w9, #-48                        // =0xffffffd0
	add	x10, x10, #48
	add	x11, x29, #32
	add	x3, sp, #48
	mov	w1, #12                         // =0xc
	mov	x2, x8
	mov	x19, x0
	stp	x4, x5, [sp, #16]
	stp	x6, x7, [sp, #32]
	stur	x9, [x29, #-8]
	stp	x11, x10, [x29, #-32]
	stp	x11, x10, [sp, #48]
	stp	x12, x9, [sp, #64]
	bl	vsnprintf
	mov	w1, w0
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	mov	x2, x19
	bl	printf
	.cfi_def_cfa wsp, 144
	ldp	x29, x30, [sp, #112]            // 16-byte Folded Reload
	ldr	x19, [sp, #128]                 // 8-byte Folded Reload
	add	sp, sp, #144
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end1:
	.size	rest, .Lfunc_end1-rest
	.cfi_endproc
                                        // -- End function
	.type	main.ints,@object               // @main.ints
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
main.ints:
	.xword	.L.str
	.xword	.L.str.1
	.xword	.L.str.2
	.xword	.L.str.3
	.xword	.L.str.4
	.xword	.L.str.5
	.xword	.L.str.6
	.xword	.L.str.7
	.xword	.L.str.8
	.xword	.L.str.9
	.xword	.L.str.10
	.xword	.L.str.11
	.xword	.L.str.12
	.xword	.L.str.13
	.size	main.ints, 112

	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"[%d]"
	.size	.L.str, 5

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"[%8d]"
	.size	.L.str.1, 6

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"[%-8d]"
	.size	.L.str.2, 7

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"[%08d]"
	.size	.L.str.3, 7

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"[%+d]"
	.size	.L.str.4, 6

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"[% d]"
	.size	.L.str.5, 6

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"[%.5d]"
	.size	.L.str.6, 7

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"[%10.4d]"
	.size	.L.str.7, 9

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"[%u]"
	.size	.L.str.8, 5

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"[%x]"
	.size	.L.str.9, 5

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"[%#X]"
	.size	.L.str.10, 6

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"[%#o]"
	.size	.L.str.11, 6

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"[%hhd]"
	.size	.L.str.12, 7

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"[%hu]"
	.size	.L.str.13, 6

	.type	main.floats,@object             // @main.floats
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
main.floats:
	.xword	.L.str.14
	.xword	.L.str.15
	.xword	.L.str.16
	.xword	.L.str.17
	.xword	.L.str.18
	.xword	.L.str.19
	.xword	.L.str.20
	.xword	.L.str.21
	.xword	.L.str.22
	.xword	.L.str.23
	.xword	.L.str.24
	.xword	.L.str.25
	.xword	.L.str.26
	.xword	.L.str.27
	.size	main.floats, 112

	.type	.L.str.14,@object               // @.str.14
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.14:
	.asciz	"[%f]"
	.size	.L.str.14, 5

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"[%.0f]"
	.size	.L.str.15, 7

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"[%12.3f]"
	.size	.L.str.16, 9

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"[%-12.1f]"
	.size	.L.str.17, 10

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"[%+012.2f]"
	.size	.L.str.18, 11

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"[%e]"
	.size	.L.str.19, 5

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"[%.12e]"
	.size	.L.str.20, 8

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"[%g]"
	.size	.L.str.21, 5

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"[%.3g]"
	.size	.L.str.22, 7

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"[%#.9g]"
	.size	.L.str.23, 8

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"[%.17g]"
	.size	.L.str.24, 8

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"[%a]"
	.size	.L.str.25, 5

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	"[%.2A]"
	.size	.L.str.26, 7

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"[%G]"
	.size	.L.str.27, 5

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"%lld %llu %llx %zu %ld %p\n"
	.size	.L.str.28, 27

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"%s|%10s|%-10s|%.2s|%c|%%|%*d|%-*d|%.*f\n"
	.size	.L.str.29, 40

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"abc"
	.size	.L.str.30, 4

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	"%d %f %d %f %d %f %d %f %d %f %d %f %d %f %d %f %d %f %d %f\n"
	.size	.L.str.31, 61

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	"%s and %d"
	.size	.L.str.32, 10

	.type	.L.str.33,@object               // @.str.33
.L.str.33:
	.asciz	"some"
	.size	.L.str.33, 5

	.type	.L.str.34,@object               // @.str.34
.L.str.34:
	.asciz	"%d"
	.size	.L.str.34, 3

	.type	.L.str.35,@object               // @.str.35
.L.str.35:
	.asciz	"%d\n"
	.size	.L.str.35, 4

	.type	.L.str.38,@object               // @.str.38
.L.str.38:
	.asciz	"1234%n"
	.size	.L.str.38, 7

	.type	.L.str.39,@object               // @.str.39
.L.str.39:
	.asciz	" %d\n"
	.size	.L.str.39, 5

	.type	.L.str.40,@object               // @.str.40
.L.str.40:
	.asciz	"a line longer than the buffer that printf collects its output in, so that it goes out on its own: .............................................................................................................................................................................."
	.size	.L.str.40, 273

	.type	.L.str.41,@object               // @.str.41
.L.str.41:
	.asciz	"%d [%s]\n"
	.size	.L.str.41, 9

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig

	.text
	.file	"regex.c"
	.globl	try                             // -- Begin function try
	.p2align	2
	.type	try,@function
try:                                    // @try
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #176
	.cfi_def_cfa_offset 176
	stp	x29, x30, [sp, #112]            // 16-byte Folded Spill
	str	x23, [sp, #128]                 // 8-byte Folded Spill
	stp	x22, x21, [sp, #144]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #160]            // 16-byte Folded Spill
	add	x29, sp, #112
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	mov	w21, w1
	mov	x23, x0
	mov	x19, x2
	add	x0, sp, #48
	mov	x1, x23
	mov	w2, w21
	mov	w20, w3
	bl	regcomp
	mov	w22, w0
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	mov	x1, x23
	mov	w2, w21
	bl	printf
	cbz	w22, .LBB0_2
// %bb.1:
	add	x1, sp, #48
	add	x2, sp, #8
	mov	w0, w22
	mov	w3, #24                         // =0x18
	bl	regerror
	mov	x2, x0
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	add	x3, sp, #8
	mov	w1, w22
                                        // kill: def $w2 killed $w2 killed $x2
	bl	printf
	b	.LBB0_16
.LBB0_2:
	tbz	w20, #2, .LBB0_4
// %bb.3:
	mov	w8, #2                          // =0x2
	mov	x0, x19
	str	w8, [sp, #8]
	bl	strlen
	sub	w8, w0, #1
	str	w8, [sp, #12]
.LBB0_4:
	ands	w21, w21, #0x8
	mov	w8, #5                          // =0x5
	add	x0, sp, #48
	csel	x2, x8, xzr, eq
	add	x3, sp, #8
	mov	x1, x19
	mov	w4, w20
	bl	regexec
	ldr	w1, [sp, #96]
	mov	w20, w0
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	mov	x2, x19
	mov	w3, w20
	bl	printf
	orr	w8, w20, w21
	cbnz	w8, .LBB0_15
// %bb.5:
	ldr	w2, [sp, #8]
	tbnz	w2, #31, .LBB0_7
// %bb.6:
	ldr	w3, [sp, #12]
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	mov	w1, wzr
	bl	printf
.LBB0_7:
	ldr	w2, [sp, #16]
	tbnz	w2, #31, .LBB0_9
// %bb.8:
	ldr	w3, [sp, #20]
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	mov	w1, #1                          // =0x1
	bl	printf
.LBB0_9:
	ldr	w2, [sp, #24]
	tbnz	w2, #31, .LBB0_11
// %bb.10:
	ldr	w3, [sp, #28]
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	mov	w1, #2                          // =0x2
	bl	printf
.LBB0_11:
	ldr	w2, [sp, #32]
	tbnz	w2, #31, .LBB0_13
// %bb.12:
	ldr	w3, [sp, #36]
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	mov	w1, #3                          // =0x3
	bl	printf
.LBB0_13:
	ldr	w2, [sp, #40]
	tbnz	w2, #31, .LBB0_15
// %bb.14:
	ldr	w3, [sp, #44]
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	mov	w1, #4                          // =0x4
	bl	printf
.LBB0_15:
	mov	w0, #10                         // =0xa
	bl	putchar
	add	x0, sp, #48
	bl	regfree
.LBB0_16:
	.cfi_def_cfa wsp, 176
	ldp	x20, x19, [sp, #160]            // 16-byte Folded Reload
	ldr	x23, [sp, #128]                 // 8-byte Folded Reload
	ldp	x22, x21, [sp, #144]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #112]            // 16-byte Folded Reload
	add	sp, sp, #176
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end0:
	.size	try, .Lfunc_end0-try
	.cfi_endproc
                                        // -- End function
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	mov	x19, xzr
	adrp	x20, .L__const.main.cases
	add	x20, x20, :lo12:.L__const.main.cases
.LBB1_1:                                // =>This Inner Loop Header: Depth=1
	add	x8, x20, x19
	mov	w1, #1                          // =0x1
	mov	w3, wzr
	ldp	x0, x2, [x8]
	bl	try
	add	x19, x19, #16
	cmp	x19, #480
	b.ne	.LBB1_1
// %bb.2:
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x2, .L.str.54
	add	x2, x2, :lo12:.L.str.54
	mov	w1, wzr
	mov	w3, wzr
	bl	try
	adrp	x0, .L.str.55
	add	x0, x0, :lo12:.L.str.55
	adrp	x2, .L.str.56
	add	x2, x2, :lo12:.L.str.56
	mov	w1, wzr
	mov	w3, wzr
	bl	try
	adrp	x0, .L.str.57
	add	x0, x0, :lo12:.L.str.57
	adrp	x2, .L.str.58
	add	x2, x2, :lo12:.L.str.58
	mov	w1, wzr
	mov	w3, wzr
	bl	try
	adrp	x0, .L.str.59
	add	x0, x0, :lo12:.L.str.59
	adrp	x2, .L.str.60
	add	x2, x2, :lo12:.L.str.60
	mov	w1, wzr
	mov	w3, wzr
	bl	try
	adrp	x0, .L.str.61
	add	x0, x0, :lo12:.L.str.61
	adrp	x2, .L.str.4
	add	x2, x2, :lo12:.L.str.4
	mov	w1, wzr
	mov	w3, wzr
	bl	try
	adrp	x0, .L.str.62
	add	x0, x0, :lo12:.L.str.62
	adrp	x2, .L.str.63
	add	x2, x2, :lo12:.L.str.63
	mov	w1, #3                          // =0x3
	mov	w3, wzr
	bl	try
	adrp	x0, .L.str.64
	add	x0, x0, :lo12:.L.str.64
	adrp	x2, .L.str.65
	add	x2, x2, :lo12:.L.str.65
	mov	w1, #5                          // =0x5
	mov	w3, wzr
	bl	try
	adrp	x0, .L.str.66
	add	x0, x0, :lo12:.L.str.66
	adrp	x2, .L.str.67
	add	x2, x2, :lo12:.L.str.67
	mov	w1, #5                          // =0x5
	mov	w3, wzr
	bl	try
	adrp	x19, .L.str.5
	add	x19, x19, :lo12:.L.str.5
	adrp	x0, .L.str.68
	add	x0, x0, :lo12:.L.str.68
	mov	w1, #9                          // =0x9
	mov	x2, x19
	mov	w3, wzr
	bl	try
	adrp	x0, .L.str.69
	add	x0, x0, :lo12:.L.str.69
	mov	w1, #1                          // =0x1
	mov	x2, x19
	mov	w3, #1                          // =0x1
	bl	try
	adrp	x0, .L.str.70
	add	x0, x0, :lo12:.L.str.70
	mov	w1, #1                          // =0x1
	mov	x2, x19
	mov	w3, #2                          // =0x2
	bl	try
	adrp	x0, .L.str.71
	add	x0, x0, :lo12:.L.str.71
	adrp	x2, .L.str.72
	add	x2, x2, :lo12:.L.str.72
	mov	w1, #1                          // =0x1
	mov	w3, #4                          // =0x4
	bl	try
	adrp	x0, .L.str.73
	add	x0, x0, :lo12:.L.str.73
	adrp	x2, .L.str.74
	add	x2, x2, :lo12:.L.str.74
	mov	w1, #1                          // =0x1
	mov	w3, wzr
	bl	try
	adrp	x19, .L.str.75
	add	x19, x19, :lo12:.L.str.75
	adrp	x20, .L.str.76
	add	x20, x20, :lo12:.L.str.76
	mov	x0, x19
	mov	w1, #1                          // =0x1
	mov	x2, x20
	mov	w3, wzr
	bl	try
	adrp	x1, .L.str.77
	add	x1, x1, :lo12:.L.str.77
	mov	w0, #6                          // =0x6
	bl	setlocale
	mov	x0, x19
	mov	w1, #1                          // =0x1
	mov	x2, x20
	mov	w3, wzr
	bl	try
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x2, .L.str.79
	add	x2, x2, :lo12:.L.str.79
	mov	w1, #1                          // =0x1
	mov	w3, wzr
	bl	try
	adrp	x0, .L.str.80
	add	x0, x0, :lo12:.L.str.80
	adrp	x2, .L.str.81
	add	x2, x2, :lo12:.L.str.81
	mov	w1, #3                          // =0x3
	mov	w3, wzr
	bl	try
	mov	w0, wzr
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"/%s/ %d"
	.size	.L.str, 8

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	" error %d %d %s\n"
	.size	.L.str.1, 17

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	" (%d) '%s' %d"
	.size	.L.str.2, 14

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	" %d:%d-%d"
	.size	.L.str.3, 10

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.zero	1
	.size	.L.str.4, 1

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"abc"
	.size	.L.str.5, 4

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"xxabcabc"
	.size	.L.str.6, 9

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"a*b"
	.size	.L.str.7, 4

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"caaab"
	.size	.L.str.8, 6

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"(a|ab)(c|bcd)(d*)"
	.size	.L.str.9, 18

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"abcd"
	.size	.L.str.10, 5

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"(a*)*"
	.size	.L.str.11, 6

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"aab"
	.size	.L.str.12, 4

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"(a*)+"
	.size	.L.str.13, 6

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"b"
	.size	.L.str.14, 2

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"x{2,3}"
	.size	.L.str.15, 7

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"axxxxb"
	.size	.L.str.16, 7

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"(foo|foobar|bar)+"
	.size	.L.str.17, 18

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"a foobarfoo"
	.size	.L.str.18, 12

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"^[^@]+@[^@]+\\.com$"
	.size	.L.str.19, 19

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"me@there.com"
	.size	.L.str.20, 13

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"([0-9]+)-([0-9]+)"
	.size	.L.str.21, 18

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"tel 555-1234"
	.size	.L.str.22, 13

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"[[:space:]]+$"
	.size	.L.str.23, 14

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"ends  "
	.size	.L.str.24, 7

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"(a)|(b)"
	.size	.L.str.25, 8

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	"\\bword\\b"
	.size	.L.str.26, 9

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"a word."
	.size	.L.str.27, 8

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"([a-c]+)\\1"
	.size	.L.str.28, 11

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"xabcabc"
	.size	.L.str.29, 8

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"()"
	.size	.L.str.30, 3

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	"z"
	.size	.L.str.31, 2

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	"a{0}b"
	.size	.L.str.32, 6

	.type	.L.str.33,@object               // @.str.33
.L.str.33:
	.asciz	"ab"
	.size	.L.str.33, 3

	.type	.L.str.34,@object               // @.str.34
.L.str.34:
	.asciz	"[]a-]+"
	.size	.L.str.34, 7

	.type	.L.str.35,@object               // @.str.35
.L.str.35:
	.asciz	"x]-a"
	.size	.L.str.35, 5

	.type	.L.str.36,@object               // @.str.36
.L.str.36:
	.asciz	"(((a)b)?c)*"
	.size	.L.str.36, 12

	.type	.L.str.37,@object               // @.str.37
.L.str.37:
	.asciz	"abcc"
	.size	.L.str.37, 5

	.type	.L.str.38,@object               // @.str.38
.L.str.38:
	.asciz	".*"
	.size	.L.str.38, 3

	.type	.L.str.39,@object               // @.str.39
.L.str.39:
	.asciz	"all\nof it"
	.size	.L.str.39, 10

	.type	.L.str.40,@object               // @.str.40
.L.str.40:
	.asciz	"(a?){3}b"
	.size	.L.str.40, 9

	.type	.L.str.41,@object               // @.str.41
.L.str.41:
	.asciz	"((a|b)*c)*d"
	.size	.L.str.41, 12

	.type	.L.str.42,@object               // @.str.42
.L.str.42:
	.asciz	"abcacd"
	.size	.L.str.42, 7

	.type	.L.str.43,@object               // @.str.43
.L.str.43:
	.asciz	"("
	.size	.L.str.43, 2

	.type	.L.str.44,@object               // @.str.44
.L.str.44:
	.asciz	"a)"
	.size	.L.str.44, 3

	.type	.L.str.45,@object               // @.str.45
.L.str.45:
	.asciz	"[a"
	.size	.L.str.45, 3

	.type	.L.str.46,@object               // @.str.46
.L.str.46:
	.asciz	"a{2"
	.size	.L.str.46, 4

	.type	.L.str.47,@object               // @.str.47
.L.str.47:
	.asciz	"*a"
	.size	.L.str.47, 3

	.type	.L.str.48,@object               // @.str.48
.L.str.48:
	.asciz	"[[:none:]]"
	.size	.L.str.48, 11

	.type	.L.str.49,@object               // @.str.49
.L.str.49:
	.asciz	"\\"
	.size	.L.str.49, 2

	.type	.L.str.50,@object               // @.str.50
.L.str.50:
	.asciz	"[b-a]"
	.size	.L.str.50, 6

	.type	.L.str.51,@object               // @.str.51
.L.str.51:
	.asciz	"a{3,2}"
	.size	.L.str.51, 7

	.type	.L.str.52,@object               // @.str.52
.L.str.52:
	.asciz	"(a)\\2"
	.size	.L.str.52, 6

	.type	.L__const.main.cases,@object    // @__const.main.cases
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.L__const.main.cases:
	.xword	.L.str.5
	.xword	.L.str.6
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
	.xword	.L.str.23
	.xword	.L.str.24
	.xword	.L.str.25
	.xword	.L.str.14
	.xword	.L.str.26
	.xword	.L.str.27
	.xword	.L.str.28
	.xword	.L.str.29
	.xword	.L.str.30
	.xword	.L.str.31
	.xword	.L.str.32
	.xword	.L.str.33
	.xword	.L.str.34
	.xword	.L.str.35
	.xword	.L.str.36
	.xword	.L.str.37
	.xword	.L.str.38
	.xword	.L.str.39
	.xword	.L.str.40
	.xword	.L.str.12
	.xword	.L.str.41
	.xword	.L.str.42
	.xword	.L.str.43
	.xword	.L.str.4
	.xword	.L.str.44
	.xword	.L.str.44
	.xword	.L.str.45
	.xword	.L.str.4
	.xword	.L.str.46
	.xword	.L.str.4
	.xword	.L.str.47
	.xword	.L.str.4
	.xword	.L.str.48
	.xword	.L.str.4
	.xword	.L.str.49
	.xword	.L.str.4
	.xword	.L.str.50
	.xword	.L.str.4
	.xword	.L.str.51
	.xword	.L.str.4
	.xword	.L.str.52
	.xword	.L.str.4
	.size	.L__const.main.cases, 480

	.type	.L.str.53,@object               // @.str.53
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.53:
	.asciz	"\\(a\\+\\)b\\|c"
	.size	.L.str.53, 12

	.type	.L.str.54,@object               // @.str.54
.L.str.54:
	.asciz	"xaab"
	.size	.L.str.54, 5

	.type	.L.str.55,@object               // @.str.55
.L.str.55:
	.asciz	"*a\\{1,2\\}"
	.size	.L.str.55, 10

	.type	.L.str.56,@object               // @.str.56
.L.str.56:
	.asciz	"x*aaa"
	.size	.L.str.56, 6

	.type	.L.str.57,@object               // @.str.57
.L.str.57:
	.asciz	"a+(b)"
	.size	.L.str.57, 6

	.type	.L.str.58,@object               // @.str.58
.L.str.58:
	.asciz	"aa+(b)"
	.size	.L.str.58, 7

	.type	.L.str.59,@object               // @.str.59
.L.str.59:
	.asciz	"x\\(^a\\|b$\\)"
	.size	.L.str.59, 12

	.type	.L.str.60,@object               // @.str.60
.L.str.60:
	.asciz	"xb"
	.size	.L.str.60, 3

	.type	.L.str.61,@object               // @.str.61
.L.str.61:
	.asciz	"\\(x"
	.size	.L.str.61, 4

	.type	.L.str.62,@object               // @.str.62
.L.str.62:
	.asciz	"HeLLo [w-z]+"
	.size	.L.str.62, 13

	.type	.L.str.63,@object               // @.str.63
.L.str.63:
	.asciz	"say HEllO WYz"
	.size	.L.str.63, 14

	.type	.L.str.64,@object               // @.str.64
.L.str.64:
	.asciz	"^b.*$"
	.size	.L.str.64, 6

	.type	.L.str.65,@object               // @.str.65
.L.str.65:
	.asciz	"abc\nbcd\nb"
	.size	.L.str.65, 10

	.type	.L.str.66,@object               // @.str.66
.L.str.66:
	.asciz	"b.c"
	.size	.L.str.66, 4

	.type	.L.str.67,@object               // @.str.67
.L.str.67:
	.asciz	"b\nc bxc"
	.size	.L.str.67, 8

	.type	.L.str.68,@object               // @.str.68
.L.str.68:
	.asciz	"(b)"
	.size	.L.str.68, 4

	.type	.L.str.69,@object               // @.str.69
.L.str.69:
	.asciz	"^a"
	.size	.L.str.69, 3

	.type	.L.str.70,@object               // @.str.70
.L.str.70:
	.asciz	"c$"
	.size	.L.str.70, 3

	.type	.L.str.71,@object               // @.str.71
.L.str.71:
	.asciz	"b*"
	.size	.L.str.71, 3

	.type	.L.str.72,@object               // @.str.72
.L.str.72:
	.asciz	"abbbbb"
	.size	.L.str.72, 7

	.type	.L.str.73,@object               // @.str.73
.L.str.73:
	.asciz	"(x+x+)+y"
	.size	.L.str.73, 9

	.type	.L.str.74,@object               // @.str.74
.L.str.74:
	.asciz	"xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"
	.size	.L.str.74, 41

	.type	.L.str.75,@object               // @.str.75
.L.str.75:
	.asciz	"^.\303\251"
	.size	.L.str.75, 5

	.type	.L.str.76,@object               // @.str.76
.L.str.76:
	.asciz	"\303\251\303\251"
	.size	.L.str.76, 5

	.type	.L.str.77,@object               // @.str.77
.L.str.77:
	.asciz	"C.UTF-8"
	.size	.L.str.77, 8

	.type	.L.str.78,@object               // @.str.78
.L.str.78:
	.asciz	"[^\303\251]+"
	.size	.L.str.78, 7

	.type	.L.str.79,@object               // @.str.79
.L.str.79:
	.asciz	"\303\251ab\303\274"
	.size	.L.str.79, 7

	.type	.L.str.80,@object               // @.str.80
.L.str.80:
	.asciz	"\303\211\\w"
	.size	.L.str.80, 5

	.type	.L.str.81,@object               // @.str.81
.L.str.81:
	.asciz	"a\303\251\303\274"
	.size	.L.str.81, 6

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig

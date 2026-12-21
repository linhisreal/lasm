# exit: 6
	.text
	.file	"host.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #496
	.cfi_def_cfa_offset 496
	stp	x29, x30, [sp, #416]            // 16-byte Folded Spill
	str	x28, [sp, #432]                 // 8-byte Folded Spill
	stp	x24, x23, [sp, #448]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #464]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #480]            // 16-byte Folded Spill
	add	x29, sp, #416
	.cfi_def_cfa w29, 80
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w24, -48
	.cfi_offset w28, -64
	.cfi_offset w30, -72
	.cfi_offset w29, -80
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	adrp	x1, .L.str.1
	add	x1, x1, :lo12:.L.str.1
	bl	show
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	bl	show
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	bl	show
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	adrp	x1, .L.str.7
	add	x1, x1, :lo12:.L.str.7
	bl	show
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	adrp	x1, .L.str.9
	add	x1, x1, :lo12:.L.str.9
	bl	show
	adrp	x0, .L.str.10
	add	x0, x0, :lo12:.L.str.10
	adrp	x1, .L.str.11
	add	x1, x1, :lo12:.L.str.11
	bl	show
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.13
	add	x1, x1, :lo12:.L.str.13
	bl	show
	adrp	x0, .L.str.14
	add	x0, x0, :lo12:.L.str.14
	adrp	x1, .L.str.15
	add	x1, x1, :lo12:.L.str.15
	bl	show
	adrp	x0, .L.str.16
	add	x0, x0, :lo12:.L.str.16
	adrp	x1, .L.str.17
	add	x1, x1, :lo12:.L.str.17
	bl	show
	adrp	x0, .L.str.18
	add	x0, x0, :lo12:.L.str.18
	adrp	x1, .L.str.19
	add	x1, x1, :lo12:.L.str.19
	bl	show
	adrp	x0, .L.str.20
	add	x0, x0, :lo12:.L.str.20
	adrp	x1, .L.str.21
	add	x1, x1, :lo12:.L.str.21
	bl	show
	adrp	x0, .L.str.22
	add	x0, x0, :lo12:.L.str.22
	adrp	x1, .L.str.23
	add	x1, x1, :lo12:.L.str.23
	bl	show
	adrp	x0, .L.str.24
	add	x0, x0, :lo12:.L.str.24
	adrp	x1, .L.str.25
	add	x1, x1, :lo12:.L.str.25
	bl	show
	adrp	x19, .L.str.26
	add	x19, x19, :lo12:.L.str.26
	adrp	x20, .L.str.27
	add	x20, x20, :lo12:.L.str.27
	mov	x0, x19
	mov	x1, x20
	bl	show
	adrp	x8, unset
	mov	w9, #1                          // =0x1
	adrp	x0, .L.str.28
	add	x0, x0, :lo12:.L.str.28
	adrp	x1, .L.str.29
	add	x1, x1, :lo12:.L.str.29
	strb	w9, [x8, :lo12:unset]
	bl	show
	mov	x0, x19
	mov	x1, x20
	bl	show
	adrp	x0, .L.str.30
	add	x0, x0, :lo12:.L.str.30
	adrp	x1, .L.str.31
	add	x1, x1, :lo12:.L.str.31
	bl	show
	adrp	x0, .L.str.32
	add	x0, x0, :lo12:.L.str.32
	adrp	x1, .L.str.33
	add	x1, x1, :lo12:.L.str.33
	bl	show
	adrp	x0, .L.str.34
	add	x0, x0, :lo12:.L.str.34
	adrp	x1, .L.str.35
	add	x1, x1, :lo12:.L.str.35
	bl	show
	add	x0, sp, #26
	bl	uname
	mov	w1, w0
	adrp	x0, .L.str.36
	add	x0, x0, :lo12:.L.str.36
	add	x2, sp, #26
	bl	printf
	bl	getuid
	mov	w19, w0
	bl	geteuid
	mov	w20, w0
	bl	getgid
	mov	w3, w0
	adrp	x0, .L.str.37
	add	x0, x0, :lo12:.L.str.37
	mov	w1, w19
	mov	w2, w20
	bl	printf
	mov	w0, #772                        // =0x304
	movk	w0, #258, lsl #16
	bl	htonl
	mov	w19, w0
	mov	w0, #4660                       // =0x1234
	bl	ntohs
	adrp	x8, .L.str.38
	add	x8, x8, :lo12:.L.str.38
	and	w2, w0, #0xffff
	mov	x0, x8
	mov	w1, w19
	bl	printf
	adrp	x0, .L.str.39
	add	x0, x0, :lo12:.L.str.39
	mov	w1, #2                          // =0x2
	mov	w24, #2                         // =0x2
	bl	open
	bl	isatty
	mov	w20, w0
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x19, .L.str.40
	add	x19, x19, :lo12:.L.str.40
	mov	x0, x19
	mov	w1, w20
	bl	printf
	adrp	x20, .L.str.41
	add	x20, x20, :lo12:.L.str.41
	mov	w1, #66                         // =0x42
	mov	x0, x20
	mov	w2, #384                        // =0x180
	bl	open
	adrp	x1, .L.str.43
	add	x1, x1, :lo12:.L.str.43
	mov	w2, #10                         // =0xa
	mov	w21, w0
	bl	write
	mov	x1, x0
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	mov	x1, sp
	mov	w0, w21
	mov	w2, #4                          // =0x4
	mov	w3, #3                          // =0x3
	mov	w4, #20                         // =0x14
	stp	xzr, xzr, [sp]
	str	wzr, [sp, #16]
	bl	__pread_chk
	mov	x22, x0
	mov	w0, w21
	bl	fsync
	mov	w23, w0
	mov	w0, w21
	mov	w1, #2                          // =0x2
	bl	flock
	mov	w3, w0
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	mov	w1, w22
	mov	w2, w23
	bl	printf
	mov	x0, sp
	bl	puts
	mov	w0, w21
	bl	close
	mov	x0, x20
	mov	w1, #4                          // =0x4
	bl	truncate
	mov	x0, x20
	mov	w1, wzr
	bl	__open_2
	mov	x1, sp
	mov	w2, #20                         // =0x14
	mov	x3, xzr
	mov	w21, w0
	bl	pread
	mov	x1, x0
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	mov	w0, w21
	bl	close
	mov	x0, x20
	bl	unlink
	adrp	x0, .L.str.46
	add	x0, x0, :lo12:.L.str.46
	adrp	x1, .L.str.47
	add	x1, x1, :lo12:.L.str.47
	bl	fopen
	cmp	x0, #0
	mov	x20, x0
	cset	w21, ne
	bl	fileno
	bl	isatty
	mov	w2, w0
	mov	x0, x19
	mov	w1, w21
	bl	printf
	mov	x0, x20
	bl	fclose
	adrp	x8, program_invocation_short_name
	mov	w1, wzr
	ldr	x0, [x8, :lo12:program_invocation_short_name]
	cbz	x0, .LBB0_2
// %bb.1:
	adrp	x8, __progname
	ldr	x1, [x8, :lo12:__progname]
	bl	strcmp
	cmp	w0, #0
	cset	w1, eq
.LBB0_2:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	mov	x0, xzr
	bl	fflush
	adrp	x0, .L.str.48
	add	x0, x0, :lo12:.L.str.48
	mov	w1, #5                          // =0x5
	bl	warnx
	bl	__errno_location
	str	w24, [x0]
	adrp	x0, .L.str.49
	add	x0, x0, :lo12:.L.str.49
	bl	warn
	adrp	x1, .L.str.50
	add	x1, x1, :lo12:.L.str.50
	mov	w0, #6                          // =0x6
	bl	errx
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function show
	.type	show,@function
show:                                   // @show
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	stp	x29, x30, [sp, #80]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             // 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	adrp	x8, unset
	add	x2, sp, #16
	mov	x20, x1
	ldrb	w8, [x8, :lo12:unset]
	stp	xzr, xzr, [sp, #56]
	sub	w8, w8, #1
	dup	v0.4s, w8
	str	w8, [sp, #48]
	stp	q0, q0, [sp, #16]
	bl	strptime
	mov	x19, x0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	mov	x1, x20
	bl	printf
	cbz	x19, .LBB1_2
// %bb.1:
	ldp	w3, w2, [sp, #32]
	ldp	w5, w4, [sp, #24]
	ldp	w7, w6, [sp, #16]
	ldp	w8, w9, [sp, #40]
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	mov	x1, x19
	str	w9, [sp, #8]
	str	w8, [sp]
	bl	printf
	b	.LBB1_3
.LBB1_2:
	adrp	x0, .Lstr
	add	x0, x0, :lo12:.Lstr
	bl	puts
.LBB1_3:
	.cfi_def_cfa wsp, 112
	ldp	x20, x19, [sp, #96]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #80]             // 16-byte Folded Reload
	add	sp, sp, #112
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end1:
	.size	show, .Lfunc_end1-show
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"2024-02-29 23:59:58 rest"
	.size	.L.str, 25

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"%Y-%m-%d %H:%M:%S"
	.size	.L.str.1, 18

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"2024-02-29T01:02"
	.size	.L.str.2, 17

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"%FT%R"
	.size	.L.str.3, 6

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"Tue, 05 Mar 2019 07:08:09"
	.size	.L.str.4, 26

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"%a, %d %b %Y %T"
	.size	.L.str.5, 16

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"Wednesday December 31 99"
	.size	.L.str.6, 25

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"%A %B %d %y"
	.size	.L.str.7, 12

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"12:30:15 AM"
	.size	.L.str.8, 12

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"%I:%M:%S %p"
	.size	.L.str.9, 12

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"11 pm"
	.size	.L.str.10, 6

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"%I %p"
	.size	.L.str.11, 6

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"60 2023"
	.size	.L.str.12, 8

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"%j %Y"
	.size	.L.str.13, 6

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"03/04/05"
	.size	.L.str.14, 9

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"%D"
	.size	.L.str.15, 3

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"  7%  8"
	.size	.L.str.16, 8

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	" %e%% %k"
	.size	.L.str.17, 9

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"Thu Jan  1 00:00:00 1970"
	.size	.L.str.18, 25

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"%c"
	.size	.L.str.19, 3

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"13"
	.size	.L.str.20, 3

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"%m"
	.size	.L.str.21, 3

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"2024/x"
	.size	.L.str.22, 7

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"%Y/%d"
	.size	.L.str.23, 6

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"20 69"
	.size	.L.str.24, 6

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"%C %y"
	.size	.L.str.25, 6

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	"May 9"
	.size	.L.str.26, 6

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"%h%n%d"
	.size	.L.str.27, 7

	.type	unset,@object                   // @unset
	.local	unset
	.comm	unset,1,4
	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"7"
	.size	.L.str.28, 2

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"%e"
	.size	.L.str.29, 3

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"30 1999"
	.size	.L.str.30, 8

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	"%U %Y"
	.size	.L.str.31, 6

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	"31"
	.size	.L.str.32, 3

	.type	.L.str.33,@object               // @.str.33
.L.str.33:
	.asciz	"%y"
	.size	.L.str.33, 3

	.type	.L.str.34,@object               // @.str.34
.L.str.34:
	.asciz	"2020 10 3"
	.size	.L.str.34, 10

	.type	.L.str.35,@object               // @.str.35
.L.str.35:
	.asciz	"%Y %W %u"
	.size	.L.str.35, 9

	.type	.L.str.36,@object               // @.str.36
.L.str.36:
	.asciz	"%d %s\n"
	.size	.L.str.36, 7

	.type	.L.str.37,@object               // @.str.37
.L.str.37:
	.asciz	"%u %u %u\n"
	.size	.L.str.37, 10

	.type	.L.str.38,@object               // @.str.38
.L.str.38:
	.asciz	"%x %x\n"
	.size	.L.str.38, 7

	.type	.L.str.39,@object               // @.str.39
.L.str.39:
	.asciz	"/dev/null"
	.size	.L.str.39, 10

	.type	.L.str.40,@object               // @.str.40
.L.str.40:
	.asciz	"%d %d\n"
	.size	.L.str.40, 7

	.type	.L.str.41,@object               // @.str.41
.L.str.41:
	.asciz	"/tmp/lasm-host"
	.size	.L.str.41, 15

	.type	.L.str.42,@object               // @.str.42
.L.str.42:
	.asciz	"%d "
	.size	.L.str.42, 4

	.type	.L.str.43,@object               // @.str.43
.L.str.43:
	.asciz	"0123456789"
	.size	.L.str.43, 11

	.type	.L.str.44,@object               // @.str.44
.L.str.44:
	.asciz	"%d %d %d\n"
	.size	.L.str.44, 10

	.type	.L.str.45,@object               // @.str.45
.L.str.45:
	.asciz	"%d\n"
	.size	.L.str.45, 4

	.type	.L.str.46,@object               // @.str.46
.L.str.46:
	.asciz	"/dev/full"
	.size	.L.str.46, 10

	.type	.L.str.47,@object               // @.str.47
.L.str.47:
	.asciz	"w"
	.size	.L.str.47, 2

	.type	.L.str.48,@object               // @.str.48
.L.str.48:
	.asciz	"%d"
	.size	.L.str.48, 3

	.type	.L.str.49,@object               // @.str.49
.L.str.49:
	.asciz	"file"
	.size	.L.str.49, 5

	.type	.L.str.50,@object               // @.str.50
.L.str.50:
	.asciz	"done"
	.size	.L.str.50, 5

	.type	.L.str.51,@object               // @.str.51
.L.str.51:
	.asciz	"%s: "
	.size	.L.str.51, 5

	.type	.L.str.52,@object               // @.str.52
.L.str.52:
	.asciz	"[%s] %d-%d-%d %d:%d:%d %d %d\n"
	.size	.L.str.52, 30

	.type	.Lstr,@object                   // @str
.Lstr:
	.asciz	"no"
	.size	.Lstr, 3

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig

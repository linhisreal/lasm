# exit: 0
	.text
	.file	"arguments.cpp"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-48]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	str	x21, [sp, #16]                  // 8-byte Folded Spill
	stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	adrp	x8, stderr
	mov	w19, w0
	adrp	x0, .L.str.50
	add	x0, x0, :lo12:.L.str.50
	ldr	x2, [x8, :lo12:stderr]
	adrp	x1, .L.str.51
	add	x1, x1, :lo12:.L.str.51
	bl	freopen
	mov	x20, xzr
	adrp	x21, .L__const.main.all
	add	x21, x21, :lo12:.L__const.main.all
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	ldr	x0, [x21, x20]
	bl	_ZL5wordsPKc
	add	x20, x20, #8
	cmp	x20, #400
	b.ne	.LBB0_1
// %bb.2:
	cmp	w19, #1
	b.le	.LBB0_4
// %bb.3:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	_ZL5wordsPKc
	adrp	x0, .L.str.54
	add	x0, x0, :lo12:.L.str.54
	bl	getenv
	cmp	x0, #0
	adrp	x8, .L.str.55
	add	x8, x8, :lo12:.L.str.55
	csel	x0, x8, x0, eq
	bl	puts
	b	.LBB0_5
.LBB0_4:
	adrp	x8, stdout
	ldr	x0, [x8, :lo12:stdout]
	bl	fflush
	adrp	x0, .L.str.54
	add	x0, x0, :lo12:.L.str.54
	bl	unsetenv
	adrp	x0, .L.str.56
	add	x0, x0, :lo12:.L.str.56
	adrp	x1, .L.str.57
	add	x1, x1, :lo12:.L.str.57
	adrp	x2, .L.str.58
	add	x2, x2, :lo12:.L.str.58
	adrp	x3, .L.str.59
	add	x3, x3, :lo12:.L.str.59
	adrp	x4, .L.str.60
	add	x4, x4, :lo12:.L.str.60
	adrp	x5, .L.str.61
	add	x5, x5, :lo12:.L.str.61
	mov	x6, xzr
	bl	execl
.LBB0_5:
	mov	w0, wzr
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldr	x21, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #48             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL5wordsPKc
	.type	_ZL5wordsPKc,@function
_ZL5wordsPKc:                           // @_ZL5wordsPKc
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #80
	.cfi_def_cfa_offset 80
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	str	x21, [sp, #48]                  // 8-byte Folded Spill
	stp	x20, x19, [sp, #64]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	add	x1, sp, #8
	mov	w2, wzr
	mov	x20, x0
	stp	xzr, xzr, [sp, #8]
	str	xzr, [sp, #24]
	bl	wordexp
	mov	w19, w0
	adrp	x0, .L.str.62
	add	x0, x0, :lo12:.L.str.62
	mov	x1, x20
	mov	w2, w19
	bl	printf
	cbnz	w19, .LBB1_4
// %bb.1:
	ldr	x8, [sp, #8]
	cbz	x8, .LBB1_4
// %bb.2:
	mov	x21, xzr
	adrp	x20, .L.str.63
	add	x20, x20, :lo12:.L.str.63
.LBB1_3:                                // =>This Inner Loop Header: Depth=1
	ldr	x8, [sp, #16]
	mov	x0, x20
	ldr	x1, [x8, x21, lsl #3]
	bl	printf
	ldr	x8, [sp, #8]
	add	x21, x21, #1
	cmp	x21, x8
	b.lo	.LBB1_3
.LBB1_4:
	mov	w0, #10                         // =0xa
	bl	putchar
	cbnz	w19, .LBB1_6
// %bb.5:
	add	x0, sp, #8
	bl	wordfree
.LBB1_6:
	.cfi_def_cfa wsp, 80
	ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
	ldr	x21, [sp, #48]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #80
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end1:
	.size	_ZL5wordsPKc, .Lfunc_end1-_ZL5wordsPKc
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"$1"
	.size	.L.str, 3

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"$2"
	.size	.L.str.1, 3

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"$9"
	.size	.L.str.2, 3

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"$#"
	.size	.L.str.3, 3

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"$@"
	.size	.L.str.4, 3

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"$*"
	.size	.L.str.5, 3

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"\"$@\""
	.size	.L.str.6, 5

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"\"a$@b\""
	.size	.L.str.7, 7

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"${1}"
	.size	.L.str.8, 5

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"${#1}"
	.size	.L.str.9, 6

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"${#@}"
	.size	.L.str.10, 6

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"${#*}"
	.size	.L.str.11, 6

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"${##}"
	.size	.L.str.12, 6

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"${2:-x}"
	.size	.L.str.13, 8

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"${9:-x}"
	.size	.L.str.14, 8

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"${1#o}"
	.size	.L.str.15, 7

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"${@:-q}"
	.size	.L.str.16, 8

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"${10}"
	.size	.L.str.17, 6

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"\"${@}\""
	.size	.L.str.18, 7

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"a$@b"
	.size	.L.str.19, 5

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"${1:=z}"
	.size	.L.str.20, 8

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"${9:=z}"
	.size	.L.str.21, 8

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"${#}"
	.size	.L.str.22, 5

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"${*}"
	.size	.L.str.23, 5

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"${1+y}"
	.size	.L.str.24, 7

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"${#9}"
	.size	.L.str.25, 6

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	"\"\"$9"
	.size	.L.str.26, 5

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"\"$9\""
	.size	.L.str.27, 5

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"${3%t*}"
	.size	.L.str.28, 8

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"${@:=z}"
	.size	.L.str.29, 8

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"${*=z}"
	.size	.L.str.30, 7

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	"${#:-x}"
	.size	.L.str.31, 8

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	"${#%4}"
	.size	.L.str.32, 7

	.type	.L.str.33,@object               // @.str.33
.L.str.33:
	.asciz	"${@#o}"
	.size	.L.str.33, 7

	.type	.L.str.34,@object               // @.str.34
.L.str.34:
	.asciz	"\"${@#o}\""
	.size	.L.str.34, 9

	.type	.L.str.35,@object               // @.str.35
.L.str.35:
	.asciz	"\"${@:-x}\""
	.size	.L.str.35, 10

	.type	.L.str.36,@object               // @.str.36
.L.str.36:
	.asciz	"${@%t}"
	.size	.L.str.36, 7

	.type	.L.str.37,@object               // @.str.37
.L.str.37:
	.asciz	"${##4}"
	.size	.L.str.37, 7

	.type	.L.str.38,@object               // @.str.38
.L.str.38:
	.asciz	"${1:?m}"
	.size	.L.str.38, 8

	.type	.L.str.39,@object               // @.str.39
.L.str.39:
	.asciz	"${9:?m}"
	.size	.L.str.39, 8

	.type	.L.str.40,@object               // @.str.40
.L.str.40:
	.asciz	"${@+k}"
	.size	.L.str.40, 7

	.type	.L.str.41,@object               // @.str.41
.L.str.41:
	.asciz	"${9=q}"
	.size	.L.str.41, 7

	.type	.L.str.42,@object               // @.str.42
.L.str.42:
	.asciz	"${09}"
	.size	.L.str.42, 6

	.type	.L.str.43,@object               // @.str.43
.L.str.43:
	.asciz	"${01}"
	.size	.L.str.43, 6

	.type	.L.str.44,@object               // @.str.44
.L.str.44:
	.asciz	"\"${1}\""
	.size	.L.str.44, 7

	.type	.L.str.45,@object               // @.str.45
.L.str.45:
	.asciz	"${#1:-x}"
	.size	.L.str.45, 9

	.type	.L.str.46,@object               // @.str.46
.L.str.46:
	.asciz	"${@:?m}"
	.size	.L.str.46, 8

	.type	.L.str.47,@object               // @.str.47
.L.str.47:
	.asciz	"${1"
	.size	.L.str.47, 4

	.type	.L.str.48,@object               // @.str.48
.L.str.48:
	.asciz	"${#*%x}"
	.size	.L.str.48, 8

	.type	.L.str.49,@object               // @.str.49
.L.str.49:
	.asciz	"$1$2"
	.size	.L.str.49, 5

	.type	.L__const.main.all,@object      // @__const.main.all
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.L__const.main.all:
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
	.xword	.L.str.41
	.xword	.L.str.42
	.xword	.L.str.43
	.xword	.L.str.44
	.xword	.L.str.45
	.xword	.L.str.46
	.xword	.L.str.47
	.xword	.L.str.48
	.xword	.L.str.49
	.size	.L__const.main.all, 400

	.type	.L.str.50,@object               // @.str.50
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.50:
	.asciz	"/dev/null"
	.size	.L.str.50, 10

	.type	.L.str.51,@object               // @.str.51
.L.str.51:
	.asciz	"w"
	.size	.L.str.51, 2

	.type	.L.str.52,@object               // @.str.52
.L.str.52:
	.asciz	"\"$*\""
	.size	.L.str.52, 5

	.type	.L.str.54,@object               // @.str.54
.L.str.54:
	.asciz	"9"
	.size	.L.str.54, 2

	.type	.L.str.55,@object               // @.str.55
.L.str.55:
	.asciz	"unset"
	.size	.L.str.55, 6

	.type	.L.str.56,@object               // @.str.56
.L.str.56:
	.asciz	"/proc/self/exe"
	.size	.L.str.56, 15

	.type	.L.str.57,@object               // @.str.57
.L.str.57:
	.asciz	"again"
	.size	.L.str.57, 6

	.type	.L.str.58,@object               // @.str.58
.L.str.58:
	.asciz	"one"
	.size	.L.str.58, 4

	.type	.L.str.59,@object               // @.str.59
.L.str.59:
	.asciz	"two  words"
	.size	.L.str.59, 11

	.type	.L.str.60,@object               // @.str.60
.L.str.60:
	.zero	1
	.size	.L.str.60, 1

	.type	.L.str.61,@object               // @.str.61
.L.str.61:
	.asciz	"t*st"
	.size	.L.str.61, 5

	.type	.L.str.62,@object               // @.str.62
.L.str.62:
	.asciz	"%s %d:"
	.size	.L.str.62, 7

	.type	.L.str.63,@object               // @.str.63
.L.str.63:
	.asciz	" [%s]"
	.size	.L.str.63, 6

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig

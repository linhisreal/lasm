	.text
	.file	"process.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #128
	.cfi_def_cfa_offset 128
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	stp	x28, x27, [sp, #48]             // 16-byte Folded Spill
	stp	x26, x25, [sp, #64]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #80]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #96]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #112]            // 16-byte Folded Spill
	add	x29, sp, #32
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
	adrp	x8, .L__const.main.words
	add	x8, x8, :lo12:.L__const.main.words
	mov	w9, #5                          // =0x5
	ldr	q0, [x8]
	mov	w8, #7                          // =0x7
	stp	w8, w9, [sp, #8]
	str	q0, [sp, #16]
	bl	__errno_location
	adrp	x23, .L.str.1
	add	x23, x23, :lo12:.L.str.1
	str	wzr, [x0]
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	mov	x0, x23
	bl	popen
	cmp	x0, #0
	cset	w20, ne
	bl	__errno_location
	ldr	w3, [x0]
	adrp	x19, .L.str.3
	add	x19, x19, :lo12:.L.str.3
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	mov	x0, x19
	mov	w2, w20
	bl	printf
	mov	x0, xzr
	bl	fflush
	bl	__errno_location
	adrp	x22, .L.str.5
	add	x22, x22, :lo12:.L.str.5
	str	wzr, [x0]
	mov	x0, x23
	mov	x1, x22
	bl	popen
	cmp	x0, #0
	cset	w20, ne
	bl	__errno_location
	ldr	w3, [x0]
	adrp	x1, .L.str.6
	add	x1, x1, :lo12:.L.str.6
	mov	x0, x19
	mov	w2, w20
	bl	printf
	mov	x0, xzr
	bl	fflush
	bl	__errno_location
	str	wzr, [x0]
	adrp	x1, .L.str.7
	add	x1, x1, :lo12:.L.str.7
	mov	x0, x23
	bl	popen
	cmp	x0, #0
	cset	w20, ne
	bl	__errno_location
	ldr	w3, [x0]
	adrp	x1, .L.str.8
	add	x1, x1, :lo12:.L.str.8
	mov	x0, x19
	mov	w2, w20
	bl	printf
	mov	x0, xzr
	bl	fflush
	bl	__errno_location
	str	wzr, [x0]
	adrp	x1, .L.str.9
	add	x1, x1, :lo12:.L.str.9
	mov	x0, x23
	bl	popen
	cmp	x0, #0
	cset	w20, ne
	bl	__errno_location
	ldr	w3, [x0]
	adrp	x1, .L.str.10
	add	x1, x1, :lo12:.L.str.10
	mov	x0, x19
	mov	w2, w20
	bl	printf
	mov	x0, xzr
	bl	fflush
	bl	__errno_location
	str	wzr, [x0]
	adrp	x1, .L.str.11
	add	x1, x1, :lo12:.L.str.11
	mov	x0, x23
	bl	popen
	cmp	x0, #0
	cset	w21, ne
	bl	__errno_location
	ldr	w3, [x0]
	adrp	x1, .L.str.12
	add	x1, x1, :lo12:.L.str.12
	mov	x0, x19
	mov	w2, w21
	bl	printf
	mov	x0, xzr
	bl	fflush
	bl	__errno_location
	adrp	x21, .L.str
	add	x21, x21, :lo12:.L.str
	str	wzr, [x0]
	mov	x0, x23
	mov	x1, x21
	bl	popen
	cmp	x0, #0
	cset	w24, ne
	bl	__errno_location
	ldr	w3, [x0]
	adrp	x1, .L.str.13
	add	x1, x1, :lo12:.L.str.13
	mov	x0, x19
	mov	w2, w24
	bl	printf
	mov	x0, xzr
	bl	fflush
	bl	__errno_location
	str	wzr, [x0]
	mov	x0, x23
	bl	system
	mov	w23, w0
	bl	__errno_location
	ldr	w3, [x0]
	adrp	x1, .L.str.14
	add	x1, x1, :lo12:.L.str.14
	mov	x0, x19
	mov	w2, w23
	bl	printf
	mov	x0, xzr
	bl	fflush
	bl	__errno_location
	str	wzr, [x0]
	mov	x0, xzr
	bl	system
	mov	w23, w0
	bl	__errno_location
	ldr	w3, [x0]
	adrp	x1, .L.str.15
	add	x1, x1, :lo12:.L.str.15
	mov	x0, x19
	mov	w2, w23
	bl	printf
	mov	x0, xzr
	bl	fflush
	bl	__errno_location
	str	wzr, [x0]
	add	x0, sp, #12
	bl	wait
	mov	w23, w0
	bl	__errno_location
	ldr	w3, [x0]
	adrp	x1, .L.str.16
	add	x1, x1, :lo12:.L.str.16
	mov	x0, x19
	mov	w2, w23
	bl	printf
	mov	x0, xzr
	bl	fflush
	bl	__errno_location
	str	wzr, [x0]
	add	x1, sp, #12
	mov	w0, #-1                         // =0xffffffff
	mov	w2, #1                          // =0x1
	bl	waitpid
	mov	w23, w0
	bl	__errno_location
	ldr	w3, [x0]
	adrp	x1, .L.str.17
	add	x1, x1, :lo12:.L.str.17
	mov	x0, x19
	mov	w2, w23
	bl	printf
	mov	x0, xzr
	bl	fflush
	bl	__errno_location
	str	wzr, [x0]
	mov	w0, #1                          // =0x1
	mov	x1, xzr
	mov	w2, wzr
	bl	waitpid
	mov	w23, w0
	bl	__errno_location
	ldr	w3, [x0]
	adrp	x1, .L.str.18
	add	x1, x1, :lo12:.L.str.18
	mov	x0, x19
	mov	w2, w23
	bl	printf
	mov	x0, xzr
	bl	fflush
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	mov	w1, #493                        // =0x1ed
	bl	mkdir
	adrp	x24, .L.str.20
	add	x24, x24, :lo12:.L.str.20
	mov	x1, x22
	mov	x0, x24
	bl	fopen
	mov	x23, x0
	adrp	x25, .L.str.52
	add	x25, x25, :lo12:.L.str.52
	mov	x0, x25
	mov	w1, #9                          // =0x9
	mov	w2, #1                          // =0x1
	mov	x3, x23
	bl	fwrite
	mov	x0, x23
	bl	pclose
	adrp	x23, .L.str.53
	add	x23, x23, :lo12:.L.str.53
	mov	w1, w0
	mov	x0, x23
	bl	printf
	mov	x0, x24
	mov	w1, #493                        // =0x1ed
	bl	chmod
	adrp	x27, .L.str.21
	add	x27, x27, :lo12:.L.str.21
	mov	x1, x22
	mov	x0, x27
	bl	fopen
	mov	x22, x0
	mov	x0, x25
	mov	w1, #9                          // =0x9
	mov	w2, #1                          // =0x1
	mov	x3, x22
	bl	fwrite
	mov	x0, x22
	bl	pclose
	mov	w1, w0
	mov	x0, x23
	bl	printf
	mov	x0, x27
	mov	w1, #420                        // =0x1a4
	bl	chmod
	bl	__errno_location
	adrp	x22, .L.str.22
	add	x22, x22, :lo12:.L.str.22
	str	wzr, [x0]
	add	x1, sp, #16
	mov	x0, x22
	bl	execv
	mov	w23, w0
	bl	__errno_location
	ldr	w3, [x0]
	adrp	x1, .L.str.23
	add	x1, x1, :lo12:.L.str.23
	mov	x0, x19
	mov	w2, w23
	bl	printf
	mov	x0, xzr
	bl	fflush
	bl	__errno_location
	str	wzr, [x0]
	adrp	x0, .L.str.24
	add	x0, x0, :lo12:.L.str.24
	add	x1, sp, #16
	bl	execv
	mov	w23, w0
	bl	__errno_location
	ldr	w3, [x0]
	adrp	x1, .L.str.25
	add	x1, x1, :lo12:.L.str.25
	mov	x0, x19
	mov	w2, w23
	bl	printf
	mov	x0, xzr
	bl	fflush
	bl	__errno_location
	adrp	x23, .L.str.26
	add	x23, x23, :lo12:.L.str.26
	str	wzr, [x0]
	add	x1, sp, #16
	mov	x0, x23
	bl	execv
	mov	w25, w0
	bl	__errno_location
	ldr	w3, [x0]
	adrp	x1, .L.str.27
	add	x1, x1, :lo12:.L.str.27
	mov	x0, x19
	mov	w2, w25
	bl	printf
	mov	x0, xzr
	bl	fflush
	bl	__errno_location
	str	wzr, [x0]
	adrp	x0, .L.str.28
	add	x0, x0, :lo12:.L.str.28
	add	x1, sp, #16
	bl	execv
	mov	w25, w0
	bl	__errno_location
	ldr	w3, [x0]
	adrp	x1, .L.str.29
	add	x1, x1, :lo12:.L.str.29
	mov	x0, x19
	mov	w2, w25
	bl	printf
	mov	x0, xzr
	bl	fflush
	bl	__errno_location
	str	wzr, [x0]
	adrp	x0, .L.str.30
	add	x0, x0, :lo12:.L.str.30
	add	x1, sp, #16
	bl	execv
	mov	w25, w0
	bl	__errno_location
	ldr	w3, [x0]
	adrp	x1, .L.str.31
	add	x1, x1, :lo12:.L.str.31
	mov	x0, x19
	mov	w2, w25
	bl	printf
	mov	x0, xzr
	bl	fflush
	bl	__errno_location
	str	wzr, [x0]
	mov	x0, x22
	mov	x1, x21
	mov	x2, xzr
	bl	execl
	mov	w25, w0
	bl	__errno_location
	ldr	w3, [x0]
	adrp	x1, .L.str.32
	add	x1, x1, :lo12:.L.str.32
	mov	x0, x19
	mov	w2, w25
	bl	printf
	mov	x0, xzr
	bl	fflush
	bl	__errno_location
	adrp	x20, environ
	str	wzr, [x0]
	mov	x0, x23
	ldr	x3, [x20, :lo12:environ]
	mov	x1, x21
	mov	x2, xzr
	bl	execle
	mov	w25, w0
	bl	__errno_location
	ldr	w3, [x0]
	adrp	x1, .L.str.33
	add	x1, x1, :lo12:.L.str.33
	mov	x0, x19
	mov	w2, w25
	bl	printf
	mov	x0, xzr
	bl	fflush
	bl	__errno_location
	str	wzr, [x0]
	add	x1, sp, #16
	mov	x0, x21
	bl	execvp
	mov	w25, w0
	bl	__errno_location
	ldr	w3, [x0]
	adrp	x1, .L.str.34
	add	x1, x1, :lo12:.L.str.34
	mov	x0, x19
	mov	w2, w25
	bl	printf
	mov	x0, xzr
	bl	fflush
	bl	__errno_location
	adrp	x25, .L.str.35
	add	x25, x25, :lo12:.L.str.35
	str	wzr, [x0]
	add	x1, sp, #16
	mov	x0, x25
	bl	execvp
	mov	w28, w0
	bl	__errno_location
	ldr	w3, [x0]
	adrp	x26, .L.str.36
	add	x26, x26, :lo12:.L.str.36
	mov	x0, x19
	mov	x1, x26
	mov	w2, w28
	bl	printf
	mov	x0, xzr
	bl	fflush
	bl	__errno_location
	str	wzr, [x0]
	add	x1, sp, #16
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	bl	execvp
	mov	w28, w0
	bl	__errno_location
	ldr	w3, [x0]
	adrp	x1, .L.str.37
	add	x1, x1, :lo12:.L.str.37
	mov	x0, x19
	mov	w2, w28
	bl	printf
	mov	x0, xzr
	bl	fflush
	bl	__errno_location
	str	wzr, [x0]
	add	x1, sp, #16
	mov	x0, x27
	bl	execvp
	mov	w27, w0
	bl	__errno_location
	ldr	w3, [x0]
	adrp	x1, .L.str.38
	add	x1, x1, :lo12:.L.str.38
	mov	x0, x19
	mov	w2, w27
	bl	printf
	mov	x0, xzr
	bl	fflush
	bl	__errno_location
	str	wzr, [x0]
	add	x1, sp, #16
	mov	x0, x24
	bl	execvp
	mov	w24, w0
	bl	__errno_location
	ldr	w3, [x0]
	adrp	x1, .L.str.39
	add	x1, x1, :lo12:.L.str.39
	mov	x0, x19
	mov	w2, w24
	bl	printf
	mov	x0, xzr
	bl	fflush
	bl	__errno_location
	adrp	x24, .L.str.40
	add	x24, x24, :lo12:.L.str.40
	str	wzr, [x0]
	add	x1, sp, #16
	mov	x0, x24
	bl	execvp
	mov	w28, w0
	bl	__errno_location
	ldr	w3, [x0]
	adrp	x27, .L.str.41
	add	x27, x27, :lo12:.L.str.41
	mov	x0, x19
	mov	x1, x27
	mov	w2, w28
	bl	printf
	mov	x0, xzr
	bl	fflush
	bl	__errno_location
	str	wzr, [x0]
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	mov	x1, x21
	mov	x2, xzr
	bl	execlp
	mov	w28, w0
	bl	__errno_location
	ldr	w3, [x0]
	adrp	x1, .L.str.43
	add	x1, x1, :lo12:.L.str.43
	mov	x0, x19
	mov	w2, w28
	bl	printf
	mov	x0, xzr
	bl	fflush
	bl	__errno_location
	ldr	x5, [x20, :lo12:environ]
	str	wzr, [x0]
	add	x0, sp, #8
	add	x4, sp, #16
	mov	x1, x22
	mov	x2, xzr
	mov	x3, xzr
	bl	posix_spawn
	mov	w22, w0
	bl	__errno_location
	ldr	w3, [x0]
	adrp	x1, .L.str.44
	add	x1, x1, :lo12:.L.str.44
	mov	x0, x19
	mov	w2, w22
	bl	printf
	mov	x0, xzr
	bl	fflush
	bl	__errno_location
	ldr	x5, [x20, :lo12:environ]
	str	wzr, [x0]
	add	x0, sp, #8
	add	x4, sp, #16
	mov	x1, x23
	mov	x2, xzr
	mov	x3, xzr
	bl	posix_spawn
	mov	w22, w0
	bl	__errno_location
	ldr	w3, [x0]
	adrp	x1, .L.str.45
	add	x1, x1, :lo12:.L.str.45
	mov	x0, x19
	mov	w2, w22
	bl	printf
	mov	x0, xzr
	bl	fflush
	bl	__errno_location
	ldr	x5, [x20, :lo12:environ]
	str	wzr, [x0]
	add	x0, sp, #8
	add	x4, sp, #16
	mov	x1, x21
	mov	x2, xzr
	mov	x3, xzr
	bl	posix_spawnp
	mov	w21, w0
	bl	__errno_location
	ldr	w3, [x0]
	adrp	x1, .L.str.46
	add	x1, x1, :lo12:.L.str.46
	mov	x0, x19
	mov	w2, w21
	bl	printf
	mov	x0, xzr
	bl	fflush
	bl	__errno_location
	ldr	x5, [x20, :lo12:environ]
	str	wzr, [x0]
	add	x0, sp, #8
	add	x4, sp, #16
	mov	x1, x24
	mov	x2, xzr
	mov	x3, xzr
	bl	posix_spawnp
	mov	w21, w0
	bl	__errno_location
	ldr	w3, [x0]
	adrp	x1, .L.str.47
	add	x1, x1, :lo12:.L.str.47
	mov	x0, x19
	mov	w2, w21
	bl	printf
	mov	x0, xzr
	bl	fflush
	adrp	x21, .L.str.48
	add	x21, x21, :lo12:.L.str.48
	adrp	x1, .L.str.49
	add	x1, x1, :lo12:.L.str.49
	mov	x0, x21
	mov	w2, #1                          // =0x1
	bl	setenv
	bl	__errno_location
	str	wzr, [x0]
	add	x1, sp, #16
	mov	x0, x25
	bl	execvp
	mov	w22, w0
	bl	__errno_location
	ldr	w3, [x0]
	mov	x0, x19
	mov	x1, x26
	mov	w2, w22
	bl	printf
	mov	x0, xzr
	bl	fflush
	bl	__errno_location
	str	wzr, [x0]
	add	x1, sp, #16
	mov	x0, x24
	bl	execvp
	mov	w22, w0
	bl	__errno_location
	ldr	w3, [x0]
	mov	x0, x19
	mov	x1, x27
	mov	w2, w22
	bl	printf
	mov	x0, xzr
	bl	fflush
	mov	x0, x21
	adrp	x1, .L.str.11
	add	x1, x1, :lo12:.L.str.11
	mov	w2, #1                          // =0x1
	bl	setenv
	bl	__errno_location
	str	wzr, [x0]
	add	x1, sp, #16
	mov	x0, x25
	bl	execvp
	mov	w20, w0
	bl	__errno_location
	ldr	w3, [x0]
	mov	x0, x19
	mov	x1, x26
	mov	w2, w20
	bl	printf
	mov	x0, xzr
	bl	fflush
	ldp	w2, w1, [sp, #8]
	adrp	x0, .L.str.50
	add	x0, x0, :lo12:.L.str.50
	bl	printf
	bl	__errno_location
	str	wzr, [x0]
	bl	fork
	mov	w20, w0
	bl	__errno_location
	ldr	w3, [x0]
	adrp	x1, .L.str.51
	add	x1, x1, :lo12:.L.str.51
	mov	x0, x19
	mov	w2, w20
	bl	printf
	mov	x0, xzr
	bl	fflush
	mov	w0, wzr
	.cfi_def_cfa wsp, 128
	ldp	x20, x19, [sp, #112]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             // 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             // 16-byte Folded Reload
	ldp	x28, x27, [sp, #48]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #128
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
	.asciz	"x"
	.size	.L.str, 2

	.type	.L__const.main.words,@object    // @__const.main.words
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.L__const.main.words:
	.xword	.L.str
	.xword	0
	.size	.L__const.main.words, 16

	.type	.L.str.1,@object                // @.str.1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.asciz	"ls"
	.size	.L.str.1, 3

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"r"
	.size	.L.str.2, 2

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"%s = %d, errno %d\n"
	.size	.L.str.3, 19

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"popen(\"ls\", \"r\") != 0"
	.size	.L.str.4, 22

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"w"
	.size	.L.str.5, 2

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"popen(\"ls\", \"w\") != 0"
	.size	.L.str.6, 22

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"re"
	.size	.L.str.7, 3

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"popen(\"ls\", \"re\") != 0"
	.size	.L.str.8, 23

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"rw"
	.size	.L.str.9, 3

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"popen(\"ls\", \"rw\") != 0"
	.size	.L.str.10, 23

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.zero	1
	.size	.L.str.11, 1

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"popen(\"ls\", \"\") != 0"
	.size	.L.str.12, 21

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"popen(\"ls\", \"x\") != 0"
	.size	.L.str.13, 22

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"system(\"ls\")"
	.size	.L.str.14, 13

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"system(0)"
	.size	.L.str.15, 10

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"wait(&status)"
	.size	.L.str.16, 14

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"waitpid(-1, &status, 1)"
	.size	.L.str.17, 24

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"waitpid(1, 0, 0)"
	.size	.L.str.18, 17

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"bin"
	.size	.L.str.19, 4

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"bin/script"
	.size	.L.str.20, 11

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"bin/text"
	.size	.L.str.21, 9

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"/bin/x"
	.size	.L.str.22, 7

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"execv(\"/bin/x\", words)"
	.size	.L.str.23, 23

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"/bin/text"
	.size	.L.str.24, 10

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"execv(\"/bin/text\", words)"
	.size	.L.str.25, 26

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	"/bin/script"
	.size	.L.str.26, 12

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"execv(\"/bin/script\", words)"
	.size	.L.str.27, 28

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"/bin"
	.size	.L.str.28, 5

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"execv(\"/bin\", words)"
	.size	.L.str.29, 21

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"/bin/text/x"
	.size	.L.str.30, 12

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	"execv(\"/bin/text/x\", words)"
	.size	.L.str.31, 28

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	"execl(\"/bin/x\", \"x\", (char *)0)"
	.size	.L.str.32, 32

	.type	.L.str.33,@object               // @.str.33
.L.str.33:
	.asciz	"execle(\"/bin/script\", \"x\", (char *)0, environ)"
	.size	.L.str.33, 47

	.type	.L.str.34,@object               // @.str.34
.L.str.34:
	.asciz	"execvp(\"x\", words)"
	.size	.L.str.34, 19

	.type	.L.str.35,@object               // @.str.35
.L.str.35:
	.asciz	"text"
	.size	.L.str.35, 5

	.type	.L.str.36,@object               // @.str.36
.L.str.36:
	.asciz	"execvp(\"text\", words)"
	.size	.L.str.36, 22

	.type	.L.str.37,@object               // @.str.37
.L.str.37:
	.asciz	"execvp(\"\", words)"
	.size	.L.str.37, 18

	.type	.L.str.38,@object               // @.str.38
.L.str.38:
	.asciz	"execvp(\"bin/text\", words)"
	.size	.L.str.38, 26

	.type	.L.str.39,@object               // @.str.39
.L.str.39:
	.asciz	"execvp(\"bin/script\", words)"
	.size	.L.str.39, 28

	.type	.L.str.40,@object               // @.str.40
.L.str.40:
	.asciz	"script"
	.size	.L.str.40, 7

	.type	.L.str.41,@object               // @.str.41
.L.str.41:
	.asciz	"execvp(\"script\", words)"
	.size	.L.str.41, 24

	.type	.L.str.42,@object               // @.str.42
.L.str.42:
	.asciz	"./x"
	.size	.L.str.42, 4

	.type	.L.str.43,@object               // @.str.43
.L.str.43:
	.asciz	"execlp(\"./x\", \"x\", (char *)0)"
	.size	.L.str.43, 30

	.type	.L.str.44,@object               // @.str.44
.L.str.44:
	.asciz	"posix_spawn(&id, \"/bin/x\", 0, 0, words, environ)"
	.size	.L.str.44, 49

	.type	.L.str.45,@object               // @.str.45
.L.str.45:
	.asciz	"posix_spawn(&id, \"/bin/script\", 0, 0, words, environ)"
	.size	.L.str.45, 54

	.type	.L.str.46,@object               // @.str.46
.L.str.46:
	.asciz	"posix_spawnp(&id, \"x\", 0, 0, words, environ)"
	.size	.L.str.46, 45

	.type	.L.str.47,@object               // @.str.47
.L.str.47:
	.asciz	"posix_spawnp(&id, \"script\", 0, 0, words, environ)"
	.size	.L.str.47, 50

	.type	.L.str.48,@object               // @.str.48
.L.str.48:
	.asciz	"PATH"
	.size	.L.str.48, 5

	.type	.L.str.49,@object               // @.str.49
.L.str.49:
	.asciz	"/none::bin/"
	.size	.L.str.49, 12

	.type	.L.str.50,@object               // @.str.50
.L.str.50:
	.asciz	"%d %d\n"
	.size	.L.str.50, 7

	.type	.L.str.51,@object               // @.str.51
.L.str.51:
	.asciz	"fork()"
	.size	.L.str.51, 7

	.type	.L.str.52,@object               // @.str.52
.L.str.52:
	.asciz	"a script\n"
	.size	.L.str.52, 10

	.type	.L.str.53,@object               // @.str.53
.L.str.53:
	.asciz	"pclose %d\n"
	.size	.L.str.53, 11

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig

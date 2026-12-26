	.text
	.file	"options.c"
	.globl	walk                            // -- Begin function walk
	.p2align	2
	.type	walk,@function
walk:                                   // @walk
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	stp	x28, x27, [sp, #32]             // 16-byte Folded Spill
	stp	x26, x25, [sp, #48]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #64]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #80]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             // 16-byte Folded Spill
	add	x29, sp, #16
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
	mov	x19, x2
	mov	x21, x1
	mov	w22, w0
	mov	x8, xzr
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	ldr	x9, [x19, x8, lsl #3]
	add	x8, x8, #1
	cbnz	x9, .LBB0_1
// %bb.2:
	adrp	x0, .L.str.5
	add	x0, x0, :lo12:.L.str.5
	mov	x1, x21
	sub	x20, x8, #1
	bl	printf
	adrp	x9, loud
	adrp	x8, optind
	adrp	x23, optarg
	mov	x27, x9
	adrp	x26, .L.str.7
	add	x26, x26, :lo12:.L.str.7
	adrp	x28, optopt
	adrp	x24, .L.str.6
	add	x24, x24, :lo12:.L.str.6
	str	wzr, [x8, :lo12:optind]
	str	wzr, [x9, :lo12:loud]
	b	.LBB0_5
.LBB0_3:                                //   in Loop: Header=BB0_5 Depth=1
	sub	x4, x29, #4
	mov	w0, w20
	mov	x1, x19
	mov	x2, x21
	adrp	x3, names
	add	x3, x3, :lo12:names
	bl	getopt_long
.LBB0_4:                                //   in Loop: Header=BB0_5 Depth=1
	ldr	x8, [x23, :lo12:optarg]
	adrp	x9, optind
	mov	w25, w0
	ldr	w2, [x9, :lo12:optind]
	ldr	w9, [x28, :lo12:optopt]
	ldur	w5, [x29, #-4]
	cmp	x8, #0
	ldr	w6, [x27, :lo12:loud]
	mov	w1, w25
	csel	x3, x26, x8, eq
	cmp	w0, #63
	mov	x0, x24
	csel	w4, w9, wzr, eq
	bl	printf
	cmn	w25, #1
	b.eq	.LBB0_9
.LBB0_5:                                // =>This Inner Loop Header: Depth=1
	mov	w8, #-1                         // =0xffffffff
	mov	x0, xzr
	stur	w8, [x29, #-4]
	bl	fflush
	cmp	w22, #1
	b.eq	.LBB0_3
// %bb.6:                               //   in Loop: Header=BB0_5 Depth=1
	cbnz	w22, .LBB0_8
// %bb.7:                               //   in Loop: Header=BB0_5 Depth=1
	mov	w0, w20
	mov	x1, x19
	mov	x2, x21
	bl	getopt
	b	.LBB0_4
.LBB0_8:                                //   in Loop: Header=BB0_5 Depth=1
	sub	x4, x29, #4
	mov	w0, w20
	mov	x1, x19
	mov	x2, x21
	adrp	x3, names
	add	x3, x3, :lo12:names
	bl	getopt_long_only
	b	.LBB0_4
.LBB0_9:
	cmp	w20, #2
	b.lo	.LBB0_12
// %bb.10:
	mov	w22, #1                         // =0x1
	adrp	x21, .L.str.8
	add	x21, x21, :lo12:.L.str.8
.LBB0_11:                               // =>This Inner Loop Header: Depth=1
	ldr	x1, [x19, x22, lsl #3]
	mov	x0, x21
	bl	printf
	add	x22, x22, #1
	cmp	x20, x22
	b.ne	.LBB0_11
.LBB0_12:
	mov	w0, #10                         // =0xa
	bl	putchar
	.cfi_def_cfa wsp, 112
	ldp	x20, x19, [sp, #96]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             // 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             // 16-byte Folded Reload
	ldp	x28, x27, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #112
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
	.size	walk, .Lfunc_end0-walk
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
	str	x28, [sp, #16]                  // 8-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 32
	.cfi_offset w28, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	sub	sp, sp, #544
	mov	x0, xzr
	bl	fflush
	mov	w0, #1                          // =0x1
	mov	w1, #2                          // =0x2
	bl	dup2
	adrp	x8, .Lconstinit
	add	x8, x8, :lo12:.Lconstinit
	adrp	x1, .L.str.9
	add	x1, x1, :lo12:.L.str.9
	ldp	q0, q1, [x8, #32]
	sub	x2, x29, #96
	mov	w0, wzr
	stp	q0, q1, [x29, #-64]
	ldp	q0, q2, [x8, #64]
	stp	q0, q2, [x29, #-32]
	ldp	q1, q0, [x8]
	stp	q1, q0, [x29, #-96]
	bl	walk
	adrp	x8, .Lconstinit.21
	add	x8, x8, :lo12:.Lconstinit.21
	adrp	x1, .L.str.20
	add	x1, x1, :lo12:.L.str.20
	ldp	q0, q1, [x8]
	ldr	x8, [x8, #32]
	sub	x2, x29, #144
	mov	w0, wzr
	stp	q0, q1, [x29, #-144]
	stur	x8, [x29, #-112]
	bl	walk
	adrp	x8, .Lconstinit.23
	add	x8, x8, :lo12:.Lconstinit.23
	adrp	x1, .L.str.22
	add	x1, x1, :lo12:.L.str.22
	ldp	q0, q1, [x8]
	ldr	x8, [x8, #32]
	sub	x2, x29, #192
	mov	w0, wzr
	stp	q0, q1, [x29, #-192]
	stur	x8, [x29, #-160]
	bl	walk
	adrp	x8, .Lconstinit.28
	add	x8, x8, :lo12:.Lconstinit.28
	adrp	x1, .L.str.24
	add	x1, x1, :lo12:.L.str.24
	ldp	q0, q1, [x8]
	sub	x2, x29, #224
	mov	w0, wzr
	stp	q1, q0, [sp]                    // 32-byte Folded Spill
	stp	q0, q1, [x29, #-224]
	bl	walk
	ldp	q0, q1, [sp]                    // 32-byte Folded Reload
	adrp	x1, .L.str.27
	add	x1, x1, :lo12:.L.str.27
	sub	x2, x29, #256
	mov	w0, wzr
	stp	q1, q0, [x29, #-256]
	bl	walk
	adrp	x8, .Lconstinit.41
	add	x8, x8, :lo12:.Lconstinit.41
	adrp	x1, .L.str.29
	add	x1, x1, :lo12:.L.str.29
	ldp	q0, q1, [x8, #64]
	ldr	x9, [x8, #96]
	add	x2, sp, #176
	mov	w0, #1                          // =0x1
	stp	q0, q1, [sp, #240]
	ldp	q0, q1, [x8]
	str	x9, [sp, #272]
	stp	q0, q1, [sp, #176]
	ldp	q0, q2, [x8, #32]
	stp	q0, q2, [sp, #208]
	bl	walk
	adrp	x8, .Lconstinit.47
	add	x8, x8, :lo12:.Lconstinit.47
	adrp	x1, .L.str.42
	add	x1, x1, :lo12:.L.str.42
	ldp	q0, q1, [x8]
	ldr	q2, [x8, #32]
	ldr	x8, [x8, #48]
	add	x2, sp, #112
	mov	w0, #1                          // =0x1
	stp	q0, q1, [sp, #112]
	str	q2, [sp, #144]
	str	x8, [sp, #160]
	bl	walk
	adrp	x8, .Lconstinit.54
	add	x8, x8, :lo12:.Lconstinit.54
	adrp	x1, .L.str.48
	add	x1, x1, :lo12:.L.str.48
	ldp	q0, q1, [x8, #32]
	ldr	x9, [x8, #64]
	add	x2, sp, #32
	mov	w0, #2                          // =0x2
	stp	q0, q1, [sp, #64]
	ldp	q1, q0, [x8]
	str	x9, [sp, #96]
	stp	q1, q0, [sp, #32]
	bl	walk
	mov	w0, wzr
	add	sp, sp, #544
	.cfi_def_cfa wsp, 32
	ldr	x28, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w28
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
	.asciz	"all"
	.size	.L.str, 4

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"also"
	.size	.L.str.1, 5

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"file"
	.size	.L.str.2, 5

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"level"
	.size	.L.str.3, 6

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"loud"
	.size	.L.str.4, 5

	.type	loud,@object                    // @loud
	.bss
	.globl	loud
	.p2align	2, 0x0
loud:
	.word	0                               // 0x0
	.size	loud, 4

	.type	names,@object                   // @names
	.section	.rodata,"a",@progbits
	.globl	names
	.p2align	3, 0x0
names:
	.xword	.L.str
	.word	0                               // 0x0
	.zero	4
	.xword	0
	.word	97                              // 0x61
	.zero	4
	.xword	.L.str.1
	.word	1                               // 0x1
	.zero	4
	.xword	0
	.word	65                              // 0x41
	.zero	4
	.xword	.L.str.2
	.word	1                               // 0x1
	.zero	4
	.xword	0
	.word	102                             // 0x66
	.zero	4
	.xword	.L.str.3
	.word	2                               // 0x2
	.zero	4
	.xword	0
	.word	108                             // 0x6c
	.zero	4
	.xword	.L.str.4
	.word	0                               // 0x0
	.zero	4
	.xword	loud
	.word	7                               // 0x7
	.zero	4
	.zero	32
	.size	names, 192

	.type	.L.str.5,@object                // @.str.5
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.5:
	.asciz	"-- %s\n"
	.size	.L.str.5, 7

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"%d %d '%s' %d %d %d\n"
	.size	.L.str.6, 21

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.zero	1
	.size	.L.str.7, 1

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"[%s]"
	.size	.L.str.8, 5

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"ab:c::"
	.size	.L.str.9, 7

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"prog"
	.size	.L.str.10, 5

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"-a"
	.size	.L.str.11, 3

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"one"
	.size	.L.str.12, 4

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"-bval"
	.size	.L.str.13, 6

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"-b"
	.size	.L.str.14, 3

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"val"
	.size	.L.str.15, 4

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"-c"
	.size	.L.str.16, 3

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"-cx"
	.size	.L.str.17, 4

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"two"
	.size	.L.str.18, 4

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"--"
	.size	.L.str.19, 3

	.type	.Lconstinit,@object             // @constinit
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.Lconstinit:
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
	.xword	.L.str.11
	.xword	0
	.size	.Lconstinit, 96

	.type	.L.str.20,@object               // @.str.20
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.20:
	.asciz	"+ab:"
	.size	.L.str.20, 5

	.type	.Lconstinit.21,@object          // @constinit.21
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.Lconstinit.21:
	.xword	.L.str.10
	.xword	.L.str.11
	.xword	.L.str.12
	.xword	.L.str.11
	.xword	0
	.size	.Lconstinit.21, 40

	.type	.L.str.22,@object               // @.str.22
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.22:
	.asciz	"-ab:"
	.size	.L.str.22, 5

	.type	.Lconstinit.23,@object          // @constinit.23
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.Lconstinit.23:
	.xword	.L.str.10
	.xword	.L.str.12
	.xword	.L.str.11
	.xword	.L.str.18
	.xword	0
	.size	.Lconstinit.23, 40

	.type	.L.str.24,@object               // @.str.24
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.24:
	.asciz	"ab:"
	.size	.L.str.24, 4

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"-x"
	.size	.L.str.25, 3

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	":ab:"
	.size	.L.str.27, 5

	.type	.Lconstinit.28,@object          // @constinit.28
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.Lconstinit.28:
	.xword	.L.str.10
	.xword	.L.str.25
	.xword	.L.str.14
	.xword	0
	.size	.Lconstinit.28, 32

	.type	.L.str.29,@object               // @.str.29
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.29:
	.asciz	"af:l::"
	.size	.L.str.29, 7

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"rest"
	.size	.L.str.30, 5

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	"--all"
	.size	.L.str.31, 6

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	"--file"
	.size	.L.str.32, 7

	.type	.L.str.33,@object               // @.str.33
.L.str.33:
	.asciz	"x"
	.size	.L.str.33, 2

	.type	.L.str.34,@object               // @.str.34
.L.str.34:
	.asciz	"--file=y"
	.size	.L.str.34, 9

	.type	.L.str.35,@object               // @.str.35
.L.str.35:
	.asciz	"--level"
	.size	.L.str.35, 8

	.type	.L.str.36,@object               // @.str.36
.L.str.36:
	.asciz	"--level=3"
	.size	.L.str.36, 10

	.type	.L.str.37,@object               // @.str.37
.L.str.37:
	.asciz	"--loud"
	.size	.L.str.37, 7

	.type	.L.str.38,@object               // @.str.38
.L.str.38:
	.asciz	"-f"
	.size	.L.str.38, 3

	.type	.L.str.39,@object               // @.str.39
.L.str.39:
	.asciz	"z"
	.size	.L.str.39, 2

	.type	.L.str.40,@object               // @.str.40
.L.str.40:
	.asciz	"-l9"
	.size	.L.str.40, 4

	.type	.Lconstinit.41,@object          // @constinit.41
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.Lconstinit.41:
	.xword	.L.str.10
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
	.xword	0
	.size	.Lconstinit.41, 104

	.type	.L.str.42,@object               // @.str.42
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.42:
	.asciz	"a"
	.size	.L.str.42, 2

	.type	.L.str.43,@object               // @.str.43
.L.str.43:
	.asciz	"--al"
	.size	.L.str.43, 5

	.type	.L.str.44,@object               // @.str.44
.L.str.44:
	.asciz	"--fi=1"
	.size	.L.str.44, 7

	.type	.L.str.45,@object               // @.str.45
.L.str.45:
	.asciz	"--none"
	.size	.L.str.45, 7

	.type	.L.str.46,@object               // @.str.46
.L.str.46:
	.asciz	"--all=1"
	.size	.L.str.46, 8

	.type	.Lconstinit.47,@object          // @constinit.47
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.Lconstinit.47:
	.xword	.L.str.10
	.xword	.L.str.43
	.xword	.L.str.44
	.xword	.L.str.45
	.xword	.L.str.46
	.xword	.L.str.32
	.xword	0
	.size	.Lconstinit.47, 56

	.type	.L.str.48,@object               // @.str.48
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.48:
	.asciz	"af:"
	.size	.L.str.48, 4

	.type	.L.str.49,@object               // @.str.49
.L.str.49:
	.asciz	"-all"
	.size	.L.str.49, 5

	.type	.L.str.50,@object               // @.str.50
.L.str.50:
	.asciz	"-file"
	.size	.L.str.50, 6

	.type	.L.str.51,@object               // @.str.51
.L.str.51:
	.asciz	"-lo"
	.size	.L.str.51, 4

	.type	.L.str.52,@object               // @.str.52
.L.str.52:
	.asciz	"-zz"
	.size	.L.str.52, 4

	.type	.L.str.53,@object               // @.str.53
.L.str.53:
	.asciz	"end"
	.size	.L.str.53, 4

	.type	.Lconstinit.54,@object          // @constinit.54
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.Lconstinit.54:
	.xword	.L.str.10
	.xword	.L.str.49
	.xword	.L.str.50
	.xword	.L.str.33
	.xword	.L.str.11
	.xword	.L.str.51
	.xword	.L.str.52
	.xword	.L.str.53
	.xword	0
	.size	.Lconstinit.54, 72

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym loud
	.addrsig_sym names

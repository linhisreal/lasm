# exit: 0
	.text
	.file	"late.cpp"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	str	x19, [sp, #16]                  // 8-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	.cfi_remember_state
	adrp	x19, _ZL3onePv
	add	x19, x19, :lo12:_ZL3onePv
	add	x0, x29, #24
	mov	x1, xzr
	mov	x2, x19
	mov	x3, xzr
	bl	pthread_create
	ldr	x0, [x29, #24]
	mov	x1, xzr
	bl	pthread_join
	add	x0, x29, #24
	mov	x1, xzr
	mov	x2, x19
	mov	w3, #1                          // =0x1
	bl	pthread_create
	ldr	x0, [x29, #24]
	mov	x1, xzr
	bl	pthread_join
	add	x0, x29, #24
	mov	x1, xzr
	mov	x2, x19
	mov	w3, #2                          // =0x2
	bl	pthread_create
	ldr	x0, [x29, #24]
	mov	x1, xzr
	bl	pthread_join
	add	x0, x29, #24
	mov	x1, xzr
	mov	x2, x19
	mov	w3, #3                          // =0x3
	bl	pthread_create
	ldr	x0, [x29, #24]
	mov	x1, xzr
	bl	pthread_join
	add	x0, x29, #24
	mov	x1, xzr
	mov	x2, x19
	mov	w3, #4                          // =0x4
	bl	pthread_create
	ldr	x0, [x29, #24]
	mov	x1, xzr
	bl	pthread_join
	bl	fork
	cbz	w0, .LBB0_6
// %bb.1:
	mov	x0, xzr
	bl	wait
	bl	fork
	cbz	w0, .LBB0_7
// %bb.2:
	mov	x0, xzr
	bl	wait
	bl	fork
	cbz	w0, .LBB0_8
// %bb.3:
	mov	x0, xzr
	bl	wait
	bl	fork
	cbz	w0, .LBB0_9
// %bb.4:
	mov	x0, xzr
	bl	wait
	bl	fork
	cbz	w0, .LBB0_10
// %bb.5:
	mov	x0, xzr
	bl	wait
	mov	w0, wzr
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB0_6:
	.cfi_restore_state
	mov	x0, xzr
	b	.LBB0_11
.LBB0_7:
	mov	w0, #1                          // =0x1
	b	.LBB0_11
.LBB0_8:
	mov	w0, #2                          // =0x2
	b	.LBB0_11
.LBB0_9:
	mov	w0, #3                          // =0x3
	b	.LBB0_11
.LBB0_10:
	mov	w0, #4                          // =0x4
.LBB0_11:
	bl	_ZL3onePv
	mov	w0, wzr
	bl	_exit
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL3onePv
	.type	_ZL3onePv,@function
_ZL3onePv:                              // @_ZL3onePv
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #176
	.cfi_def_cfa_offset 176
	stp	x29, x30, [sp, #144]            // 16-byte Folded Spill
	str	x19, [sp, #160]                 // 8-byte Folded Spill
	add	x29, sp, #144
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	movi	v0.2d, #0000000000000000
	sub	x8, x29, #64
	cmp	x0, #1
	str	x8, [x29, #24]
	mov	w8, #63                         // =0x3f
	str	x8, [sp, #72]
	stp	q0, q0, [x29, #-64]
	stp	q0, q0, [x29, #-32]
	b.le	.LBB1_8
// %bb.1:
	cmp	x0, #2
	b.eq	.LBB1_11
// %bb.2:
	cmp	x0, #3
	b.eq	.LBB1_12
// %bb.3:
	cmp	x0, #4
	b.ne	.LBB1_15
// %bb.4:
	adrp	x0, .L.str.14
	add	x0, x0, :lo12:.L.str.14
	adrp	x1, .L.str.15
	add	x1, x1, :lo12:.L.str.15
	bl	popen
	cbz	x0, .LBB1_15
// %bb.5:
	mov	x19, x0
	sub	x0, x29, #64
	mov	w1, #60                         // =0x3c
	mov	x2, x19
	bl	fgets
	cbz	x0, .LBB1_7
// %bb.6:
	adrp	x0, .L.str.16
	add	x0, x0, :lo12:.L.str.16
	sub	x1, x29, #64
	bl	printf
.LBB1_7:
	mov	x0, x19
	bl	pclose
	b	.LBB1_15
.LBB1_8:
	cbz	x0, .LBB1_13
// %bb.9:
	cmp	x0, #1
	b.ne	.LBB1_15
// %bb.10:
	mov	w8, #33251                      // =0x81e3
	add	x9, sp, #68
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	movk	w8, #130, lsl #16
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	str	w8, [sp, #68]
	mov	w8, #3                          // =0x3
	str	x9, [sp]
	str	x8, [sp, #56]
	bl	iconv_open
	mov	x1, sp
	add	x2, sp, #56
	add	x3, x29, #24
	add	x4, sp, #72
	bl	iconv
	ldurb	w1, [x29, #-64]
	ldurb	w2, [x29, #-63]
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	bl	printf
	b	.LBB1_15
.LBB1_11:
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	mov	w0, #6                          // =0x6
	bl	setlocale
	adrp	x8, .L.str.6
	add	x8, x8, :lo12:.L.str.6
	cmp	x0, #0
	adrp	x9, .L.str.7
	add	x9, x9, :lo12:.L.str.7
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	csel	x1, x9, x8, eq
	bl	printf
	adrp	x0, .L.str.9
	add	x0, x0, :lo12:.L.str.9
	adrp	x1, .L.str.10
	add	x1, x1, :lo12:.L.str.10
	bl	strcoll
	fmov	d0, #1.50000000
	lsr	w1, w0, #31
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	bl	printf
	b	.LBB1_15
.LBB1_12:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.12
	add	x1, x1, :lo12:.L.str.12
	mov	w2, #1                          // =0x1
	bl	setenv
	bl	tzset
	add	x0, sp, #56
	mov	x1, sp
	str	xzr, [sp, #56]
	bl	localtime_r
	ldr	w1, [sp, #8]
	adrp	x0, .L.str.13
	add	x0, x0, :lo12:.L.str.13
	b	.LBB1_14
.LBB1_13:
	mov	w0, #3                          // =0x3
	mov	w1, wzr
	str	xzr, [sp]
	bl	eventfd
	mov	x1, sp
	bl	eventfd_read
	ldr	w1, [sp]
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
.LBB1_14:
	bl	printf
.LBB1_15:
	adrp	x8, stdout
	ldr	x0, [x8, :lo12:stdout]
	bl	fflush
	mov	x0, xzr
	.cfi_def_cfa wsp, 176
	ldp	x29, x30, [sp, #144]            // 16-byte Folded Reload
	ldr	x19, [sp, #160]                 // 8-byte Folded Reload
	add	sp, sp, #176
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end1:
	.size	_ZL3onePv, .Lfunc_end1-_ZL3onePv
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"event %d\n"
	.size	.L.str, 10

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"SHIFT_JIS"
	.size	.L.str.1, 10

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"UTF-8"
	.size	.L.str.2, 6

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"iconv %02x%02x\n"
	.size	.L.str.3, 16

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"locale %s\n"
	.size	.L.str.4, 11

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"de_DE.UTF-8"
	.size	.L.str.5, 12

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"ok"
	.size	.L.str.6, 3

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"no"
	.size	.L.str.7, 3

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"%.2f %d\n"
	.size	.L.str.8, 9

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"a"
	.size	.L.str.9, 2

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"B"
	.size	.L.str.10, 2

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"TZ"
	.size	.L.str.11, 3

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"Asia/Tokyo"
	.size	.L.str.12, 11

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"hour %d\n"
	.size	.L.str.13, 9

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"echo hi | sed s/h/H/"
	.size	.L.str.14, 21

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"r"
	.size	.L.str.15, 2

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"pipe %s"
	.size	.L.str.16, 8

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _ZL3onePv

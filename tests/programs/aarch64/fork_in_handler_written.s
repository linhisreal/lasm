	.arch armv8-a
	.text
	.align	2
	.type	splits, %function
splits:
.LFB56:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	adrp	x0, .LANCHOR0
	mov	w1, 1
	str	w1, [x0, #:lo12:.LANCHOR0]
	adrp	x0, :got:stdout
	ldr	x0, [x0, :got_lo12:stdout]
	ldr	x0, [x0]
	bl	fflush
	bl	fork
	cbnz	w0, .L2
	adrp	x0, .LANCHOR0
	add	x0, x0, :lo12:.LANCHOR0
	mov	w1, 1
	str	w1, [x0, 4]
.L1:
	ldp	x29, x30, [sp], 16
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
.L2:
	.cfi_restore_state
	mov	w2, 0
	adrp	x1, .LANCHOR0
	add	x1, x1, :lo12:.LANCHOR0
	add	x1, x1, 8
	bl	waitpid
	b	.L1
	.cfi_endproc
.LFE56:
	.size	splits, .-splits
	.global	__clear_cache
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align	3
.LC2:
	.string	"jit %d, copy %d status %d\n"
	.text
	.align	2
	.global	main
	.type	main, %function
main:
.LFB57:
	.cfi_startproc
	sub	sp, sp, #256
	.cfi_def_cfa_offset 256
	stp	x29, x30, [sp, 208]
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	add	x29, sp, 208
	stp	x19, x20, [sp, 224]
	str	x21, [sp, 240]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	.cfi_offset 21, -16
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, :got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 200]
	mov	x1, 0
	add	x0, sp, 56
	movi	v0.4s, 0
	stp	q0, q0, [x0]
	stp	q0, q0, [x0, 32]
	stp	q0, q0, [x0, 64]
	stp	q0, q0, [x0, 96]
	str	q0, [x0, 128]
	adrp	x0, splits
	add	x0, x0, :lo12:splits
	str	x0, [sp, 48]
	mov	x2, 0
	add	x1, sp, 48
	mov	w0, 10
	bl	sigaction
	adrp	x0, .LANCHOR1
	add	x0, x0, :lo12:.LANCHOR1
	ldp	x2, x3, [x0]
	stp	x2, x3, [sp, 24]
	ldr	x0, [x0, 16]
	str	x0, [sp, 40]
	mov	x5, 0
	mov	w4, -1
	mov	w3, 34
	mov	w2, 7
	mov	x1, 4096
	mov	x0, 0
	bl	mmap
	mov	x19, x0
	ldp	x2, x3, [sp, 24]
	stp	x2, x3, [x0]
	ldr	x1, [sp, 40]
	str	x1, [x0, 16]
	add	x1, x0, 4096
	bl	__clear_cache
	bl	fork
	cbz	w0, .L10
	mov	w21, w0
	adrp	x20, .LANCHOR0
	add	x20, x20, :lo12:.LANCHOR0
	mov	x0, x20
	blr	x19
	ldr	w3, [x20, 4]
	ldr	w4, [x20, 8]
	cmp	x0, 10
	cset	w2, hi
	adrp	x1, .LC2
	add	x1, x1, :lo12:.LC2
	mov	w0, 2
	bl	__printf_chk
	ldr	w0, [x20, 4]
	cbnz	w0, .L11
	mov	x3, 0
	mov	w2, 0
	add	x1, sp, 8
	mov	w0, w21
	bl	wait4
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, :got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 200]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L12
	mov	w0, 0
	ldp	x19, x20, [sp, 224]
	ldr	x21, [sp, 240]
	ldp	x29, x30, [sp, 208]
	add	sp, sp, 256
	.cfi_remember_state
	.cfi_restore 29
	.cfi_restore 30
	.cfi_restore 21
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L10:
	.cfi_restore_state
	str	xzr, [sp, 8]
	mov	x0, 23040
	movk	x0, 0x262, lsl 16
	str	x0, [sp, 16]
	add	x19, sp, 8
	mov	x1, 0
	mov	x0, x19
	bl	nanosleep
	bl	getppid
	mov	w1, 10
	bl	kill
	str	xzr, [sp, 8]
	mov	x0, 38528
	movk	x0, 0x98, lsl 16
	str	x0, [sp, 16]
	mov	x1, 0
	mov	x0, x19
	bl	nanosleep
	mov	w0, 0
	bl	_exit
.L11:
	adrp	x0, :got:stdout
	ldr	x0, [x0, :got_lo12:stdout]
	ldr	x0, [x0]
	bl	fflush
	mov	w0, 3
	bl	_exit
.L12:
	bl	__stack_chk_fail
	.cfi_endproc
.LFE57:
	.size	main, .-main
	.section	.rodata
	.align	3
	.set	.LANCHOR1,. + 0
.LC0:
	.word	-763363327
	.word	-1862269919
	.word	-1186988030
	.word	889192386
	.word	-1442774048
	.word	-698416192
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	count, %object
	.size	count, 4
count:
	.zero	4
	.type	copy, %object
	.size	copy, 4
copy:
	.zero	4
	.type	status, %object
	.size	status, 4
status:
	.zero	4

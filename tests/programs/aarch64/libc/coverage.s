	.arch armv8-a
	.file	"coverage.c"
	.text
	.align	2
	.global	never
	.type	never, %function
never:
.LFB0:
	.cfi_startproc
	adrp	x2, .LANCHOR0
	ldr	x1, [x2, #:lo12:.LANCHOR0]
	add	x1, x1, 1
	str	x1, [x2, #:lo12:.LANCHOR0]
	lsl	w0, w0, 1
	ret
	.cfi_endproc
.LFE0:
	.size	never, .-never
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align	3
.LC0:
	.string	"one"
	.text
	.align	2
	.global	count
	.type	count, %function
count:
.LFB1:
	.cfi_startproc
	stp	x29, x30, [sp, -48]!
	.cfi_def_cfa_offset 48
	.cfi_offset 29, -48
	.cfi_offset 30, -40
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -32
	.cfi_offset 20, -24
	mov	w20, w0
	adrp	x0, .LANCHOR0
	add	x0, x0, :lo12:.LANCHOR0
	ldr	x1, [x0, 8]
	add	x1, x1, 1
	str	x1, [x0, 8]
	cmp	w20, 3
	bgt	.L3
	stp	x21, x22, [sp, 32]
	.cfi_offset 22, -8
	.cfi_offset 21, -16
	mov	w19, 0
	mov	x21, x0
	cmp	w20, 0
	ble	.L11
.L4:
	add	w19, w19, 1
	ldr	x1, [x21, 40]
	add	x1, x1, 1
	str	x1, [x21, 40]
	cmp	w20, w19
	beq	.L12
	cmp	w19, 1
	bne	.L4
	adrp	x22, .LANCHOR0
	add	x22, x22, :lo12:.LANCHOR0
	ldr	x0, [x22, 24]
	add	x0, x0, 1
	str	x0, [x22, 24]
	adrp	x0, .LC0
	add	x0, x0, :lo12:.LC0
	bl	puts
	ldr	x0, [x22, 32]
	add	x0, x0, 1
	str	x0, [x22, 32]
	b	.L4
.L11:
	mov	w0, 0
	ldp	x21, x22, [sp, 32]
	.cfi_restore 22
	.cfi_restore 21
	b	.L2
.L3:
	adrp	x0, .LANCHOR0
	add	x0, x0, :lo12:.LANCHOR0
	ldr	x1, [x0, 16]
	add	x1, x1, 1
	str	x1, [x0, 16]
	mov	w0, 1
	b	.L2
.L12:
	.cfi_offset 21, -16
	.cfi_offset 22, -8
	mov	w0, 0
	ldp	x21, x22, [sp, 32]
	.cfi_restore 22
	.cfi_restore 21
.L2:
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 48
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE1:
	.size	count, .-count
	.section	.rodata.str1.8
	.align	3
.LC1:
	.string	"/tmp/lasm/coverage.gcda"
	.align	3
.LC2:
	.string	"%d:%d "
	.text
	.align	2
	.global	show
	.type	show, %function
show:
.LFB2:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	stp	x21, x22, [sp, 32]
	sub	sp, sp, #1040
	.cfi_def_cfa_offset 1104
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	str	xzr, [sp, 1024]
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, :got_lo12:__stack_chk_guard]
	ldr	x1, [x0]
	str	x1, [sp, 1032]
	mov	x1, 0
	adrp	x0, .LANCHOR0
	add	x0, x0, :lo12:.LANCHOR0
	add	x20, x0, 48
	ldr	x1, [x0, 48]
	add	x1, x1, 1
	str	x1, [x0, 48]
	mov	w1, 0
	adrp	x0, .LC1
	add	x0, x0, :lo12:.LC1
	bl	open
	mov	w21, w0
	ldr	x1, [x20, 8]
	add	x1, x1, 1
	str	x1, [x20, 8]
	mov	x2, 1024
	add	x1, sp, 8
	bl	read
	ldr	x1, [x20, 16]
	add	x1, x1, 1
	str	x1, [x20, 16]
	add	x19, x0, 3
	cmp	x0, 0
	csel	x19, x19, x0, lt
	asr	x19, x19, 2
	mov	w0, w21
	bl	close
	ldr	x0, [x20, 24]
	add	x0, x0, 1
	str	x0, [x20, 24]
	cmp	w19, 3
	ble	.L14
	str	x23, [sp, 1088]
	.cfi_offset 23, -16
	str	x24, [sp, 1096]
	.cfi_offset 24, -8
	mov	w22, w19
	add	x20, sp, 20
	mov	w19, 3
	mov	x23, 32769
	adrp	x21, .LANCHOR0
	add	x21, x21, :lo12:.LANCHOR0
	adrp	x24, .LC2
	add	x24, x24, :lo12:.LC2
	b	.L16
.L15:
	add	w19, w19, 1
	ldr	x0, [x21, 88]
	add	x0, x0, 1
	str	x0, [x21, 88]
	add	x20, x20, 4
	cmp	w22, w19
	beq	.L20
.L16:
	ldr	w2, [x20]
	lsr	w0, w2, 28
	lsr	x0, x23, x0
	tbz	x0, 0, .L15
	ldr	x0, [x21, 80]
	add	x0, x0, 1
	str	x0, [x21, 80]
	mov	w1, w19
	mov	x0, x24
	bl	printf
	b	.L15
.L20:
	ldr	x23, [sp, 1088]
	.cfi_restore 23
	ldr	x24, [sp, 1096]
	.cfi_restore 24
.L14:
	adrp	x19, .LANCHOR0
	add	x19, x19, :lo12:.LANCHOR0
	add	x19, x19, 48
	ldr	x0, [x19, 48]
	add	x0, x0, 1
	str	x0, [x19, 48]
	mov	w0, 10
	bl	putchar
	ldr	x0, [x19, 56]
	add	x0, x0, 1
	str	x0, [x19, 56]
	adrp	x0, :got:__stack_chk_guard
	ldr	x0, [x0, :got_lo12:__stack_chk_guard]
	ldr	x2, [sp, 1032]
	ldr	x1, [x0]
	subs	x2, x2, x1
	mov	x1, 0
	bne	.L21
	add	sp, sp, 1040
	.cfi_remember_state
	.cfi_def_cfa_offset 64
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x29, x30, [sp], 64
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
.L21:
	.cfi_restore_state
	str	x23, [sp, 1088]
	.cfi_offset 23, -16
	str	x24, [sp, 1096]
	.cfi_offset 24, -8
	bl	__stack_chk_fail
	.cfi_endproc
.LFE2:
	.size	show, .-show
	.align	2
	.global	main
	.type	main, %function
main:
.LFB3:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -16
	.cfi_offset 20, -8
	adrp	x0, .LANCHOR0
	add	x0, x0, :lo12:.LANCHOR0
	add	x19, x0, 112
	ldr	x1, [x0, 112]
	add	x1, x1, 1
	str	x1, [x0, 112]
	adrp	x0, .LC1
	add	x0, x0, :lo12:.LC1
	bl	unlink
	ldr	x0, [x19, 8]
	add	x0, x0, 1
	str	x0, [x19, 8]
	mov	w19, 0
	adrp	x20, .LANCHOR0
	add	x20, x20, :lo12:.LANCHOR0
.L23:
	mov	w0, w19
	bl	count
	ldr	x0, [x20, 128]
	add	x0, x0, 1
	str	x0, [x20, 128]
	add	w19, w19, 1
	cmp	w19, 6
	bne	.L23
	adrp	x19, .LANCHOR0
	add	x19, x19, :lo12:.LANCHOR0
	ldr	x0, [x19, 136]
	add	x0, x0, 1
	str	x0, [x19, 136]
	bl	__gcov_dump
	ldr	x0, [x19, 144]
	add	x0, x0, 1
	str	x0, [x19, 144]
	bl	show
	ldr	x0, [x19, 152]
	add	x0, x0, 1
	str	x0, [x19, 152]
	bl	__gcov_reset
	ldr	x0, [x19, 160]
	add	x0, x0, 1
	str	x0, [x19, 160]
	mov	w0, 9
	bl	count
	ldr	x0, [x19, 168]
	add	x0, x0, 1
	str	x0, [x19, 168]
	bl	__gcov_dump
	ldr	x0, [x19, 176]
	add	x0, x0, 1
	str	x0, [x19, 176]
	bl	show
	ldr	x0, [x19, 184]
	add	x0, x0, 1
	str	x0, [x19, 184]
	mov	w0, 0
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_restore 20
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.align	2
	.type	_sub_I_00100_0, %function
_sub_I_00100_0:
.LFB4:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	adrp	x0, .LANCHOR1
	add	x0, x0, :lo12:.LANCHOR1
	bl	__gcov_init
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE4:
	.size	_sub_I_00100_0, .-_sub_I_00100_0
	.section	.init_array.00100,"aw"
	.align	3
	.xword	_sub_I_00100_0
	.text
	.align	2
	.type	_sub_D_00100_1, %function
_sub_D_00100_1:
.LFB5:
	.cfi_startproc
	stp	x29, x30, [sp, -16]!
	.cfi_def_cfa_offset 16
	.cfi_offset 29, -16
	.cfi_offset 30, -8
	mov	x29, sp
	bl	__gcov_exit
	ldp	x29, x30, [sp], 16
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
	.cfi_endproc
.LFE5:
	.size	_sub_D_00100_1, .-_sub_D_00100_1
	.section	.fini_array.00100,"aw"
	.align	3
	.xword	_sub_D_00100_1
	.section	.rodata.str1.8
	.align	3
.LC3:
	.string	"/tmp/lasm/coverage.gcda"
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	__gcov0.never, %object
	.size	__gcov0.never, 8
__gcov0.never:
	.zero	8
	.type	__gcov0.count, %object
	.size	__gcov0.count, 40
__gcov0.count:
	.zero	40
	.type	__gcov0.show, %object
	.size	__gcov0.show, 64
__gcov0.show:
	.zero	64
	.type	__gcov0.main, %object
	.size	__gcov0.main, 80
__gcov0.main:
	.zero	80
	.section	.data.rel,"aw"
	.align	3
	.set	.LANCHOR1,. + 0
	.type	.LPBX0, %object
	.size	.LPBX0, 112
.LPBX0:
	.word	1110651690
	.zero	4
	.xword	0
	.word	-1315626922
	.word	1909185125
	.xword	.LC3
	.xword	__gcov_merge_add
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.word	4
	.zero	4
	.xword	.LPBX1
	.section	.data.rel.local,"aw"
	.align	3
	.type	.LPBX1, %object
	.size	.LPBX1, 32
.LPBX1:
	.xword	__gcov_.main
	.xword	__gcov_.show
	.xword	__gcov_.count
	.xword	__gcov_.never
	.type	__gcov_.never, %object
	.size	__gcov_.never, 40
__gcov_.never:
	.xword	.LPBX0
	.word	1105352530
	.word	204243291
	.word	-1540324424
	.zero	4
	.word	1
	.zero	4
	.xword	__gcov0.never
	.type	__gcov_.count, %object
	.size	__gcov_.count, 40
__gcov_.count:
	.xword	.LPBX0
	.word	903106671
	.word	-1074968409
	.word	360320565
	.zero	4
	.word	5
	.zero	4
	.xword	__gcov0.count
	.type	__gcov_.show, %object
	.size	__gcov_.show, 40
__gcov_.show:
	.xword	.LPBX0
	.word	535938890
	.word	1469194411
	.word	-516645838
	.zero	4
	.word	8
	.zero	4
	.xword	__gcov0.show
	.type	__gcov_.main, %object
	.size	__gcov_.main, 40
__gcov_.main:
	.xword	.LPBX0
	.word	108032747
	.word	57757990
	.word	756687484
	.zero	4
	.word	10
	.zero	4
	.xword	__gcov0.main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits

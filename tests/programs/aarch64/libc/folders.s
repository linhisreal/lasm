	.text
	.file	"folders.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #368
	.cfi_def_cfa_offset 368
	stp	x29, x30, [sp, #304]            // 16-byte Folded Spill
	stp	x28, x23, [sp, #320]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #336]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #352]            // 16-byte Folded Spill
	add	x29, sp, #304
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w28, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	mov	w1, #511                        // =0x1ff
	bl	mkdir
	mov	w19, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w19
	adrp	x1, .L.str
	add	x1, x1, :lo12:.L.str
	bl	printf
	tbnz	w19, #31, .LBB0_2
// %bb.1:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_3
.LBB0_2:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_3:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	mov	w1, #511                        // =0x1ff
	bl	mkdir
	mov	w19, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w19
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	bl	printf
	tbnz	w19, #31, .LBB0_5
// %bb.4:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_6
.LBB0_5:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_6:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	mov	w1, #511                        // =0x1ff
	bl	mkdir
	mov	w19, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w19
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	bl	printf
	tbnz	w19, #31, .LBB0_8
// %bb.7:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_9
.LBB0_8:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_9:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	mov	w1, #488                        // =0x1e8
	bl	mkdir
	mov	w19, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w19
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	bl	printf
	tbnz	w19, #31, .LBB0_11
// %bb.10:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_12
.LBB0_11:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_12:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	adrp	x19, .L.str.55
	add	x19, x19, :lo12:.L.str.55
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	mov	x1, x19
	bl	fopen
	mov	x20, x0
	mov	w0, #49                         // =0x31
	mov	x1, x20
	bl	fputc
	mov	x0, x20
	bl	fclose
	adrp	x0, .L.str.9
	add	x0, x0, :lo12:.L.str.9
	mov	x1, x19
	bl	fopen
	mov	x19, x0
	adrp	x0, .L.str.10
	add	x0, x0, :lo12:.L.str.10
	mov	w1, #2                          // =0x2
	mov	w2, #1                          // =0x1
	mov	x3, x19
	bl	fwrite
	mov	x0, x19
	bl	fclose
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	mov	w1, #511                        // =0x1ff
	bl	mkdir
	mov	w19, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w19
	adrp	x1, .L.str.11
	add	x1, x1, :lo12:.L.str.11
	bl	printf
	adrp	x21, .L.str.54
	add	x21, x21, :lo12:.L.str.54
	mov	x1, x21
	mov	x2, x21
	tbz	w19, #31, .LBB0_14
// %bb.13:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_14:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	adrp	x20, .L.str.1
	add	x20, x20, :lo12:.L.str.1
	mov	x0, x20
	bl	list
	adrp	x2, late
	add	x2, x2, :lo12:late
	adrp	x3, alphasort
	add	x3, x3, :lo12:alphasort
	add	x1, sp, #8
	mov	x0, x20
	bl	scandir
	mov	w19, w0
	adrp	x0, .L.str.61
	add	x0, x0, :lo12:.L.str.61
	mov	x1, x20
	mov	w2, w19
	bl	printf
	cmp	w19, #1
	b.lt	.LBB0_17
// %bb.15:
	ubfiz	x22, x19, #3, #32
	mov	x20, xzr
	adrp	x23, .L.str.59
	add	x23, x23, :lo12:.L.str.59
	adrp	x19, .L.str.58
	add	x19, x19, :lo12:.L.str.58
.LBB0_16:                               // =>This Inner Loop Header: Depth=1
	ldr	x8, [sp, #8]
	mov	x0, x19
	ldr	x8, [x8, x20]
	ldrb	w9, [x8, #18]
	add	x1, x8, #19
	cmp	w9, #4
	csel	x2, x23, x21, eq
	bl	printf
	ldr	x8, [sp, #8]
	ldr	x0, [x8, x20]
	bl	free
	add	x20, x20, #8
	cmp	x22, x20
	b.ne	.LBB0_16
.LBB0_17:
	mov	w0, #10                         // =0xa
	bl	putchar
	ldr	x0, [sp, #8]
	bl	free
	adrp	x19, .L.str.1
	add	x19, x19, :lo12:.L.str.1
	mov	x0, x19
	bl	show
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	bl	show
	adrp	x0, .L.str.9
	add	x0, x0, :lo12:.L.str.9
	bl	show
	adrp	x0, .L.str.13
	add	x0, x0, :lo12:.L.str.13
	bl	show
	adrp	x0, .L.str.14
	add	x0, x0, :lo12:.L.str.14
	bl	show
	adrp	x0, .L.str.15
	add	x0, x0, :lo12:.L.str.15
	bl	show
	mov	x0, x19
	bl	rmdir
	mov	w19, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w19
	adrp	x1, .L.str.16
	add	x1, x1, :lo12:.L.str.16
	bl	printf
	tbnz	w19, #31, .LBB0_19
// %bb.18:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_20
.LBB0_19:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_20:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	bl	rmdir
	mov	w19, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w19
	adrp	x1, .L.str.17
	add	x1, x1, :lo12:.L.str.17
	bl	printf
	tbnz	w19, #31, .LBB0_22
// %bb.21:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_23
.LBB0_22:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_23:
	adrp	x20, .L.str.52
	add	x20, x20, :lo12:.L.str.52
	mov	x0, x20
	bl	printf
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	bl	unlink
	lsr	w2, w0, #31
	adrp	x21, .L.str.51
	add	x21, x21, :lo12:.L.str.51
	adrp	x1, .L.str.18
	add	x1, x1, :lo12:.L.str.18
	mov	x0, x21
	bl	printf
	adrp	x19, .L.str.54
	add	x19, x19, :lo12:.L.str.54
	mov	x0, x20
	mov	x1, x19
	mov	x2, x19
	bl	printf
	adrp	x0, .L.str.20
	add	x0, x0, :lo12:.L.str.20
	bl	rmdir
	mov	w20, w0
	adrp	x1, .L.str.19
	add	x1, x1, :lo12:.L.str.19
	sxtw	x2, w20
	mov	x0, x21
	bl	printf
	mov	x2, x19
	tbz	w20, #31, .LBB0_25
// %bb.24:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x19, .L.str.53
	add	x19, x19, :lo12:.L.str.53
.LBB0_25:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	mov	x1, x19
	bl	printf
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	mov	w1, wzr
	bl	open
	sub	x1, x29, #40
	mov	w2, #1                          // =0x1
	mov	w19, w0
	bl	read
	mov	x20, x0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	adrp	x1, .L.str.21
	add	x1, x1, :lo12:.L.str.21
	mov	x2, x20
	bl	printf
	tbnz	x20, #63, .LBB0_27
// %bb.26:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_28
.LBB0_27:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_28:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	mov	w1, #1                          // =0x1
	bl	open
	mov	w20, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w20
	adrp	x1, .L.str.22
	add	x1, x1, :lo12:.L.str.22
	bl	printf
	tbnz	w20, #31, .LBB0_30
// %bb.29:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_31
.LBB0_30:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_31:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	adrp	x1, .L.str.23
	add	x1, x1, :lo12:.L.str.23
	mov	w0, w19
	mov	w2, wzr
	bl	openat
	sub	x1, x29, #40
	mov	w2, #1                          // =0x1
	mov	w20, w0
	bl	read
	mov	x21, x0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	adrp	x1, .L.str.24
	add	x1, x1, :lo12:.L.str.24
	mov	x2, x21
	bl	printf
	tbnz	x21, #63, .LBB0_33
// %bb.32:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_34
.LBB0_33:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_34:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	adrp	x1, .L.str.26
	add	x1, x1, :lo12:.L.str.26
	mov	w0, w19
	mov	w2, #511                        // =0x1ff
	bl	mkdirat
	mov	w21, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w21
	adrp	x1, .L.str.25
	add	x1, x1, :lo12:.L.str.25
	bl	printf
	tbnz	w21, #31, .LBB0_36
// %bb.35:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_37
.LBB0_36:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_37:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	adrp	x1, .L.str.26
	add	x1, x1, :lo12:.L.str.26
	mov	w0, w19
	mov	w2, #512                        // =0x200
	bl	unlinkat
	mov	w21, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w21
	adrp	x1, .L.str.27
	add	x1, x1, :lo12:.L.str.27
	bl	printf
	tbnz	w21, #31, .LBB0_39
// %bb.38:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_40
.LBB0_39:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_40:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	adrp	x1, .L.str.23
	add	x1, x1, :lo12:.L.str.23
	mov	w0, w20
	mov	w2, wzr
	bl	openat
	mov	w21, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w21
	adrp	x1, .L.str.28
	add	x1, x1, :lo12:.L.str.28
	bl	printf
	tbnz	w21, #31, .LBB0_42
// %bb.41:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_43
.LBB0_42:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_43:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	adrp	x1, .L.str.23
	add	x1, x1, :lo12:.L.str.23
	mov	w0, #99                         // =0x63
	mov	w2, wzr
	bl	openat
	mov	w21, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w21
	adrp	x1, .L.str.29
	add	x1, x1, :lo12:.L.str.29
	bl	printf
	tbnz	w21, #31, .LBB0_45
// %bb.44:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_46
.LBB0_45:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_46:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	mov	w0, w20
	bl	close
	mov	w0, w19
	bl	close
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	opendir
	mov	x19, x0
	mov	x20, #-2                        // =0xfffffffffffffffe
.LBB0_47:                               // =>This Inner Loop Header: Depth=1
	mov	x0, x19
	bl	readdir64
	add	x20, x20, #1
	cbnz	x0, .LBB0_47
// %bb.48:
	mov	x0, x19
	bl	rewinddir
.LBB0_49:                               // =>This Inner Loop Header: Depth=1
	mov	x0, x19
	bl	readdir64
	add	x20, x20, #1
	cbnz	x0, .LBB0_49
// %bb.50:
	adrp	x21, .L.str.51
	add	x21, x21, :lo12:.L.str.51
	adrp	x1, .L.str.30
	add	x1, x1, :lo12:.L.str.30
	mov	x0, x21
	mov	x2, x20
	bl	printf
	adrp	x20, .L.str.54
	add	x20, x20, :lo12:.L.str.54
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	mov	x1, x20
	mov	x2, x20
	bl	printf
	mov	x0, x19
	bl	closedir
	mov	w19, w0
	adrp	x1, .L.str.31
	add	x1, x1, :lo12:.L.str.31
	sxtw	x2, w19
	mov	x0, x21
	bl	printf
	mov	x2, x20
	tbz	w19, #31, .LBB0_52
// %bb.51:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x20, .L.str.53
	add	x20, x20, :lo12:.L.str.53
.LBB0_52:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	mov	x1, x20
	bl	printf
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	bl	opendir
	cmp	x0, #0
	mov	x19, x0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	csetm	x2, eq
	adrp	x1, .L.str.32
	add	x1, x1, :lo12:.L.str.32
	bl	printf
	cbz	x19, .LBB0_54
// %bb.53:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_55
.LBB0_54:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_55:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	mov	x0, xzr
	mov	x1, xzr
	bl	getcwd
	mov	x19, x0
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	bl	chdir
	mov	w20, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w20
	adrp	x1, .L.str.33
	add	x1, x1, :lo12:.L.str.33
	bl	printf
	tbnz	w20, #31, .LBB0_57
// %bb.56:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_58
.LBB0_57:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_58:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	add	x0, sp, #8
	mov	w1, #256                        // =0x100
	bl	getcwd
	adrp	x1, .L.str.35
	add	x1, x1, :lo12:.L.str.35
	add	x0, sp, #8
	bl	strstr
	bl	puts
	add	x0, sp, #8
	mov	w1, #3                          // =0x3
	bl	getcwd
	cmp	x0, #0
	mov	x20, x0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	csetm	x2, eq
	adrp	x1, .L.str.36
	add	x1, x1, :lo12:.L.str.36
	bl	printf
	cbz	x20, .LBB0_60
// %bb.59:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_61
.LBB0_60:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_61:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	adrp	x0, .L.str.37
	add	x0, x0, :lo12:.L.str.37
	adrp	x1, .L.str.55
	add	x1, x1, :lo12:.L.str.55
	bl	fopen
	mov	x20, x0
	adrp	x0, .L.str.38
	add	x0, x0, :lo12:.L.str.38
	mov	w1, #3                          // =0x3
	mov	w2, #1                          // =0x1
	mov	x3, x20
	bl	fwrite
	mov	x0, x20
	bl	fclose
	adrp	x0, .L.str.39
	add	x0, x0, :lo12:.L.str.39
	bl	show
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	bl	chdir
	mov	w20, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w20
	adrp	x1, .L.str.40
	add	x1, x1, :lo12:.L.str.40
	bl	printf
	tbnz	w20, #31, .LBB0_63
// %bb.62:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_64
.LBB0_63:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_64:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	adrp	x20, .L.str.42
	add	x20, x20, :lo12:.L.str.42
	mov	x0, x20
	bl	chdir
	mov	w21, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w21
	mov	x1, x20
	bl	printf
	tbnz	w21, #31, .LBB0_66
// %bb.65:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_67
.LBB0_66:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_67:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	bl	list
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	adrp	x1, .L.str.44
	add	x1, x1, :lo12:.L.str.44
	bl	rename
	mov	w20, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w20
	adrp	x1, .L.str.43
	add	x1, x1, :lo12:.L.str.43
	bl	printf
	tbnz	w20, #31, .LBB0_69
// %bb.68:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_70
.LBB0_69:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_70:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	adrp	x1, .L.str.6
	add	x1, x1, :lo12:.L.str.6
	bl	rename
	mov	w20, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w20
	adrp	x1, .L.str.45
	add	x1, x1, :lo12:.L.str.45
	bl	printf
	tbnz	w20, #31, .LBB0_72
// %bb.71:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_73
.LBB0_72:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_73:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	adrp	x1, .L.str.7
	add	x1, x1, :lo12:.L.str.7
	bl	rename
	mov	w20, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w20
	adrp	x1, .L.str.46
	add	x1, x1, :lo12:.L.str.46
	bl	printf
	tbnz	w20, #31, .LBB0_75
// %bb.74:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_76
.LBB0_75:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_76:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	adrp	x1, .L.str.48
	add	x1, x1, :lo12:.L.str.48
	bl	rename
	mov	w20, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w20
	adrp	x1, .L.str.47
	add	x1, x1, :lo12:.L.str.47
	bl	printf
	tbnz	w20, #31, .LBB0_78
// %bb.77:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_79
.LBB0_78:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_79:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	list
	adrp	x0, .L.str.48
	add	x0, x0, :lo12:.L.str.48
	bl	list
	adrp	x0, .L.str.50
	add	x0, x0, :lo12:.L.str.50
	bl	remove
	mov	w20, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w20
	adrp	x1, .L.str.49
	add	x1, x1, :lo12:.L.str.49
	bl	printf
	tbnz	w20, #31, .LBB0_81
// %bb.80:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_82
.LBB0_81:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_82:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	adrp	x0, .L.str.48
	add	x0, x0, :lo12:.L.str.48
	bl	remove
	mov	w20, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w20
	adrp	x1, .L.str.49
	add	x1, x1, :lo12:.L.str.49
	bl	printf
	tbnz	w20, #31, .LBB0_84
// %bb.83:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_85
.LBB0_84:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_85:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	mov	x0, x19
	bl	free
	adrp	x19, .L.str.63
	add	x19, x19, :lo12:.L.str.63
	adrp	x1, .L.str.55
	add	x1, x1, :lo12:.L.str.55
	mov	x0, x19
	bl	fopen
	mov	x20, x0
	adrp	x0, .L.str.64
	add	x0, x0, :lo12:.L.str.64
	mov	w1, #4                          // =0x4
	mov	w2, #1                          // =0x1
	mov	x3, x20
	bl	fwrite
	mov	x0, x20
	bl	fclose
	mov	x0, x19
	mov	w1, #292                        // =0x124
	bl	chmod
	mov	w19, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w19
	adrp	x1, .L.str.65
	add	x1, x1, :lo12:.L.str.65
	bl	printf
	tbnz	w19, #31, .LBB0_87
// %bb.86:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_88
.LBB0_87:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_88:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	adrp	x0, .L.str.63
	add	x0, x0, :lo12:.L.str.63
	mov	w1, #1                          // =0x1
	bl	open
	mov	w19, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w19
	adrp	x1, .L.str.66
	add	x1, x1, :lo12:.L.str.66
	bl	printf
	tbnz	w19, #31, .LBB0_90
// %bb.89:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_91
.LBB0_90:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_91:
	adrp	x20, .L.str.52
	add	x20, x20, :lo12:.L.str.52
	mov	x0, x20
	bl	printf
	adrp	x21, .L.str.63
	add	x21, x21, :lo12:.L.str.63
	mov	w1, wzr
	mov	x0, x21
	bl	open
	lsr	w2, w0, #31
	adrp	x22, .L.str.51
	add	x22, x22, :lo12:.L.str.51
	adrp	x1, .L.str.67
	add	x1, x1, :lo12:.L.str.67
	mov	x0, x22
	bl	printf
	adrp	x19, .L.str.54
	add	x19, x19, :lo12:.L.str.54
	mov	x0, x20
	mov	x1, x19
	mov	x2, x19
	bl	printf
	mov	x0, x21
	mov	w1, #4                          // =0x4
	bl	access
	mov	w20, w0
	adrp	x1, .L.str.68
	add	x1, x1, :lo12:.L.str.68
	sxtw	x2, w20
	mov	x0, x22
	bl	printf
	mov	x2, x19
	tbz	w20, #31, .LBB0_93
// %bb.92:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x19, .L.str.53
	add	x19, x19, :lo12:.L.str.53
.LBB0_93:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	mov	x1, x19
	bl	printf
	adrp	x0, .L.str.63
	add	x0, x0, :lo12:.L.str.63
	mov	w1, #2                          // =0x2
	bl	access
	mov	w19, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w19
	adrp	x1, .L.str.68
	add	x1, x1, :lo12:.L.str.68
	bl	printf
	tbnz	w19, #31, .LBB0_95
// %bb.94:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_96
.LBB0_95:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_96:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	adrp	x19, .L.str.69
	add	x19, x19, :lo12:.L.str.69
	mov	w1, wzr
	mov	x0, x19
	bl	access
	mov	w20, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w20
	adrp	x1, .L.str.68
	add	x1, x1, :lo12:.L.str.68
	bl	printf
	tbnz	w20, #31, .LBB0_98
// %bb.97:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_99
.LBB0_98:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_99:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	mov	w1, #320                        // =0x140
	bl	chmod
	mov	w20, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w20
	adrp	x1, .L.str.70
	add	x1, x1, :lo12:.L.str.70
	bl	printf
	tbnz	w20, #31, .LBB0_101
// %bb.100:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_102
.LBB0_101:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_102:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	adrp	x0, .L.str.72
	add	x0, x0, :lo12:.L.str.72
	mov	w1, #65                         // =0x41
	mov	w2, #384                        // =0x180
	bl	open
	mov	w20, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w20
	adrp	x1, .L.str.71
	add	x1, x1, :lo12:.L.str.71
	bl	printf
	tbnz	w20, #31, .LBB0_104
// %bb.103:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_105
.LBB0_104:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_105:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	adrp	x0, .L.str.9
	add	x0, x0, :lo12:.L.str.9
	bl	unlink
	mov	w20, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w20
	adrp	x1, .L.str.73
	add	x1, x1, :lo12:.L.str.73
	bl	printf
	tbnz	w20, #31, .LBB0_107
// %bb.106:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_108
.LBB0_107:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_108:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	mov	w1, #384                        // =0x180
	bl	chmod
	adrp	x0, .L.str.9
	add	x0, x0, :lo12:.L.str.9
	mov	w1, wzr
	bl	open
	mov	w20, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w20
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	bl	printf
	tbnz	w20, #31, .LBB0_110
// %bb.109:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_111
.LBB0_110:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_111:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	adrp	x20, .L.str.1
	add	x20, x20, :lo12:.L.str.1
	mov	w1, #448                        // =0x1c0
	mov	x0, x20
	bl	chmod
	mov	w0, #63                         // =0x3f
	bl	umask
	mov	w1, w0
	adrp	x0, .L.str.74
	add	x0, x0, :lo12:.L.str.74
	bl	printf
	adrp	x21, .L.str.75
	add	x21, x21, :lo12:.L.str.75
	mov	w1, #65                         // =0x41
	mov	x0, x21
	mov	w2, #438                        // =0x1b6
	bl	open
	bl	close
	mov	w0, #18                         // =0x12
	bl	umask
	mov	w1, w0
	adrp	x0, .L.str.76
	add	x0, x0, :lo12:.L.str.76
	bl	printf
	mov	x0, x21
	bl	show
	mov	x0, x21
	bl	unlink
	adrp	x0, .L.str.63
	add	x0, x0, :lo12:.L.str.63
	bl	unlink
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	bl	unlink
	adrp	x0, .L.str.9
	add	x0, x0, :lo12:.L.str.9
	bl	unlink
	mov	x0, x20
	bl	rmdir
	mov	w20, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w20
	adrp	x1, .L.str.77
	add	x1, x1, :lo12:.L.str.77
	bl	printf
	tbnz	w20, #31, .LBB0_113
// %bb.112:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_114
.LBB0_113:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_114:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	mov	x21, #22644                     // =0x5874
	mov	w8, #22616                      // =0x5858
	stp	xzr, xzr, [x29, #-40]
	movk	x21, #22616, lsl #16
	movk	w8, #88, lsl #16
	movk	x21, #22616, lsl #32
	stur	w8, [x29, #-21]
	mov	w8, #22644                      // =0x5874
	movk	x21, #88, lsl #48
	movk	w8, #22616, lsl #16
	sub	x9, x21, #16
	stur	w8, [x29, #-24]
	stp	x9, x21, [x29, #-16]
	bl	tmpfile
	mov	x20, x0
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	mov	w1, #7                          // =0x7
	mov	w2, #1                          // =0x1
	mov	x3, x20
	bl	fwrite
	mov	x0, x20
	bl	rewind
	sub	x0, x29, #40
	mov	w1, #16                         // =0x10
	mov	x2, x20
	bl	fgets
	mov	x0, x20
	bl	ftell
	mov	x2, x0
	adrp	x0, .L.str.79
	add	x0, x0, :lo12:.L.str.79
	sub	x1, x29, #40
	bl	printf
	mov	w0, #99                         // =0x63
	mov	x1, x20
	bl	ungetc
	mov	w0, #98                         // =0x62
	mov	x1, x20
	bl	ungetc
	mov	w0, #97                         // =0x61
	mov	x1, x20
	bl	ungetc
	mov	x0, x20
	bl	ftell
	mov	x1, x0
	adrp	x0, .L.str.81
	add	x0, x0, :lo12:.L.str.81
	bl	printf
	mov	x0, x20
	bl	fgetc
	mov	w1, w0
	adrp	x0, .L.str.82
	add	x0, x0, :lo12:.L.str.82
	bl	printf
	mov	x0, x20
	bl	fgetc
	bl	putchar
	mov	x0, x20
	bl	fgetc
	bl	putchar
	mov	x0, x20
	bl	fgetc
	mov	w1, w0
	adrp	x0, .L.str.84
	add	x0, x0, :lo12:.L.str.84
	bl	printf
	mov	x0, x20
	bl	fclose
	sub	x0, x29, #8
	sub	x22, x29, #8
	bl	mkstemp
	ldur	x8, [x29, #-8]
	mov	w20, w0
	cmp	x8, x21
	csel	x0, x22, x19, eq
	bl	show
	add	x1, sp, #8
	mov	w0, w20
	bl	fstat
	ldr	w1, [sp, #24]
	ldr	w2, [sp, #56]
	adrp	x0, .L.str.86
	add	x0, x0, :lo12:.L.str.86
	bl	printf
	adrp	x1, .L.str.87
	add	x1, x1, :lo12:.L.str.87
	mov	w0, w20
	mov	w2, #10                         // =0xa
	bl	write
	mov	w0, w20
	mov	w1, #4                          // =0x4
	bl	ftruncate
	mov	w19, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w19
	adrp	x1, .L.str.88
	add	x1, x1, :lo12:.L.str.88
	bl	printf
	tbnz	w19, #31, .LBB0_116
// %bb.115:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_117
.LBB0_116:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_117:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	mov	w0, w20
	mov	w1, #6                          // =0x6
	bl	ftruncate
	mov	w19, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w19
	adrp	x1, .L.str.89
	add	x1, x1, :lo12:.L.str.89
	bl	printf
	tbnz	w19, #31, .LBB0_119
// %bb.118:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_120
.LBB0_119:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_120:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	mov	w0, w20
	bl	dup
	adrp	x1, .L.str.90
	add	x1, x1, :lo12:.L.str.90
	mov	w2, #1                          // =0x1
	mov	w19, w0
	bl	write
	add	x1, sp, #8
	mov	w0, w20
	bl	fstat
	ldr	w1, [sp, #56]
	adrp	x0, .L.str.91
	add	x0, x0, :lo12:.L.str.91
	bl	printf
	mov	w0, w20
	mov	w1, #20                         // =0x14
	bl	dup2
	mov	w1, w0
	adrp	x0, .L.str.84
	add	x0, x0, :lo12:.L.str.84
	bl	printf
	mov	w0, w20
	bl	close
	mov	w0, w19
	bl	close
	mov	w0, #20                         // =0x14
	mov	w1, #2                          // =0x2
	bl	ftruncate
	mov	w19, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w19
	adrp	x1, .L.str.92
	add	x1, x1, :lo12:.L.str.92
	bl	printf
	tbnz	w19, #31, .LBB0_122
// %bb.121:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_123
.LBB0_122:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_123:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	mov	w0, #20                         // =0x14
	bl	close
	mov	w0, #20                         // =0x14
	mov	w1, #2                          // =0x2
	bl	ftruncate
	mov	w19, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w19
	adrp	x1, .L.str.93
	add	x1, x1, :lo12:.L.str.93
	bl	printf
	tbnz	w19, #31, .LBB0_125
// %bb.124:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_126
.LBB0_125:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_126:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	sub	x0, x29, #8
	mov	w1, #1                          // =0x1
	bl	truncate
	mov	w19, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w19
	adrp	x1, .L.str.94
	add	x1, x1, :lo12:.L.str.94
	bl	printf
	tbnz	w19, #31, .LBB0_128
// %bb.127:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_129
.LBB0_128:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_129:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	sub	x0, x29, #8
	bl	unlink
	sub	x0, x29, #16
	bl	mkdtemp
	cmp	x0, #0
	mov	x19, x0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	csetm	x2, eq
	adrp	x1, .L.str.95
	add	x1, x1, :lo12:.L.str.95
	bl	printf
	cbz	x19, .LBB0_131
// %bb.130:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_132
.LBB0_131:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_132:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	sub	x0, x29, #16
	bl	rmdir
	mov	w19, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w19
	adrp	x1, .L.str.77
	add	x1, x1, :lo12:.L.str.77
	bl	printf
	tbnz	w19, #31, .LBB0_134
// %bb.133:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_135
.LBB0_134:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_135:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	sub	x0, x29, #24
	bl	mkstemp
	mov	w19, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	sxtw	x2, w19
	adrp	x1, .L.str.96
	add	x1, x1, :lo12:.L.str.96
	bl	printf
	tbnz	w19, #31, .LBB0_137
// %bb.136:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	mov	x2, x1
	b	.LBB0_138
.LBB0_137:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
.LBB0_138:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	printf
	mov	w0, wzr
	.cfi_def_cfa wsp, 368
	ldp	x20, x19, [sp, #352]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #336]            // 16-byte Folded Reload
	ldp	x28, x23, [sp, #320]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #304]            // 16-byte Folded Reload
	add	sp, sp, #368
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w28
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function list
	.type	list,@function
list:                                   // @list
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-64]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 64
	str	x23, [sp, #16]                  // 8-byte Folded Spill
	stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	adrp	x2, plain
	add	x2, x2, :lo12:plain
	adrp	x3, alphasort64
	add	x3, x3, :lo12:alphasort64
	add	x1, x29, #24
	mov	x20, x0
	bl	scandir64
	mov	w19, w0
	adrp	x0, .L.str.57
	add	x0, x0, :lo12:.L.str.57
	mov	x1, x20
	mov	w2, w19
	bl	printf
	cmp	w19, #1
	b.lt	.LBB1_3
// %bb.1:
	ubfiz	x22, x19, #3, #32
	mov	x20, xzr
	adrp	x21, .L.str.54
	add	x21, x21, :lo12:.L.str.54
	adrp	x23, .L.str.59
	add	x23, x23, :lo12:.L.str.59
	adrp	x19, .L.str.58
	add	x19, x19, :lo12:.L.str.58
.LBB1_2:                                // =>This Inner Loop Header: Depth=1
	ldr	x8, [x29, #24]
	mov	x0, x19
	ldr	x8, [x8, x20]
	ldrb	w9, [x8, #18]
	add	x1, x8, #19
	cmp	w9, #4
	csel	x2, x23, x21, eq
	bl	printf
	ldr	x8, [x29, #24]
	ldr	x0, [x8, x20]
	bl	free
	add	x20, x20, #8
	cmp	x22, x20
	b.ne	.LBB1_2
.LBB1_3:
	mov	w0, #10                         // =0xa
	bl	putchar
	ldr	x0, [x29, #24]
	bl	free
	.cfi_def_cfa wsp, 64
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	ldr	x23, [sp, #16]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #64             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end1:
	.size	list, .Lfunc_end1-list
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function show
	.type	show,@function
show:                                   // @show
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
	.cfi_remember_state
	mov	x1, sp
	mov	x19, x0
	bl	stat
                                        // kill: def $w0 killed $w0 def $x0
	tbnz	w0, #31, .LBB2_2
// %bb.1:
	ldp	w2, w3, [sp, #16]
	ldr	x8, [sp, #48]
	adrp	x0, .L.str.62
	add	x0, x0, :lo12:.L.str.62
	tst	w2, #0x8000
	csel	x4, xzr, x8, eq
	mov	x1, x19
	.cfi_def_cfa wsp, 176
	ldp	x29, x30, [sp, #144]            // 16-byte Folded Reload
	ldr	x19, [sp, #160]                 // 8-byte Folded Reload
	add	sp, sp, #176
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	printf
.LBB2_2:
	.cfi_restore_state
	sxtw	x2, w0
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	mov	x1, x19
	bl	printf
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
	.cfi_def_cfa wsp, 176
	ldp	x29, x30, [sp, #144]            // 16-byte Folded Reload
	ldr	x19, [sp, #160]                 // 8-byte Folded Reload
	add	sp, sp, #176
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	printf
.Lfunc_end2:
	.size	show, .Lfunc_end2-show
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function plain
	.type	plain,@function
plain:                                  // @plain
	.cfi_startproc
// %bb.0:
	ldrb	w8, [x0, #19]
	cmp	w8, #46
	cset	w0, ne
	ret
.Lfunc_end3:
	.size	plain, .Lfunc_end3-plain
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function late
	.type	late,@function
late:                                   // @late
	.cfi_startproc
// %bb.0:
	ldrb	w8, [x0, #19]
	cmp	w8, #97
	cset	w0, hi
	ret
.Lfunc_end4:
	.size	late, .Lfunc_end4-late
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"mkdir"
	.size	.L.str, 6

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"a"
	.size	.L.str.1, 2

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"again"
	.size	.L.str.2, 6

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"no parent"
	.size	.L.str.3, 10

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"x/y"
	.size	.L.str.4, 4

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"inside"
	.size	.L.str.5, 7

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"a/b"
	.size	.L.str.6, 4

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"a/one"
	.size	.L.str.7, 6

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"a/two"
	.size	.L.str.9, 6

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"22"
	.size	.L.str.10, 3

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"in a file"
	.size	.L.str.11, 10

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"a/one/c"
	.size	.L.str.12, 8

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"a/./b/../one"
	.size	.L.str.13, 13

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"a/three"
	.size	.L.str.14, 8

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"a/one/"
	.size	.L.str.15, 7

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"not empty"
	.size	.L.str.16, 10

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"a file"
	.size	.L.str.17, 7

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"a folder"
	.size	.L.str.18, 9

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"dot"
	.size	.L.str.19, 4

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"a/."
	.size	.L.str.20, 4

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"read a folder"
	.size	.L.str.21, 14

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"write to one"
	.size	.L.str.22, 13

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"one"
	.size	.L.str.23, 4

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"openat"
	.size	.L.str.24, 7

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"mkdirat"
	.size	.L.str.25, 8

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	"c"
	.size	.L.str.26, 2

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"unlinkat"
	.size	.L.str.27, 9

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"at a file"
	.size	.L.str.28, 10

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"no such"
	.size	.L.str.29, 8

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"entries"
	.size	.L.str.30, 8

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	"closedir"
	.size	.L.str.31, 9

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	"opendir"
	.size	.L.str.32, 8

	.type	.L.str.33,@object               // @.str.33
.L.str.33:
	.asciz	"chdir"
	.size	.L.str.33, 6

	.type	.L.str.35,@object               // @.str.35
.L.str.35:
	.asciz	"/a/b"
	.size	.L.str.35, 5

	.type	.L.str.36,@object               // @.str.36
.L.str.36:
	.asciz	"short"
	.size	.L.str.36, 6

	.type	.L.str.37,@object               // @.str.37
.L.str.37:
	.asciz	"three"
	.size	.L.str.37, 6

	.type	.L.str.38,@object               // @.str.38
.L.str.38:
	.asciz	"333"
	.size	.L.str.38, 4

	.type	.L.str.39,@object               // @.str.39
.L.str.39:
	.asciz	"../b/three"
	.size	.L.str.39, 11

	.type	.L.str.40,@object               // @.str.40
.L.str.40:
	.asciz	"up"
	.size	.L.str.40, 3

	.type	.L.str.41,@object               // @.str.41
.L.str.41:
	.asciz	"../.."
	.size	.L.str.41, 6

	.type	.L.str.42,@object               // @.str.42
.L.str.42:
	.asciz	"nowhere"
	.size	.L.str.42, 8

	.type	.L.str.43,@object               // @.str.43
.L.str.43:
	.asciz	"into itself"
	.size	.L.str.43, 12

	.type	.L.str.44,@object               // @.str.44
.L.str.44:
	.asciz	"a/b/a"
	.size	.L.str.44, 6

	.type	.L.str.45,@object               // @.str.45
.L.str.45:
	.asciz	"file to folder"
	.size	.L.str.45, 15

	.type	.L.str.46,@object               // @.str.46
.L.str.46:
	.asciz	"folder to file"
	.size	.L.str.46, 15

	.type	.L.str.47,@object               // @.str.47
.L.str.47:
	.asciz	"move"
	.size	.L.str.47, 5

	.type	.L.str.48,@object               // @.str.48
.L.str.48:
	.asciz	"moved"
	.size	.L.str.48, 6

	.type	.L.str.49,@object               // @.str.49
.L.str.49:
	.asciz	"remove"
	.size	.L.str.49, 7

	.type	.L.str.50,@object               // @.str.50
.L.str.50:
	.asciz	"moved/three"
	.size	.L.str.50, 12

	.type	.L.str.51,@object               // @.str.51
.L.str.51:
	.asciz	"%s %ld"
	.size	.L.str.51, 7

	.type	.L.str.52,@object               // @.str.52
.L.str.52:
	.asciz	"%s%s\n"
	.size	.L.str.52, 6

	.type	.L.str.53,@object               // @.str.53
.L.str.53:
	.asciz	" "
	.size	.L.str.53, 2

	.type	.L.str.54,@object               // @.str.54
.L.str.54:
	.zero	1
	.size	.L.str.54, 1

	.type	.L.str.55,@object               // @.str.55
.L.str.55:
	.asciz	"w"
	.size	.L.str.55, 2

	.type	.L.str.57,@object               // @.str.57
.L.str.57:
	.asciz	"%s has %d:"
	.size	.L.str.57, 11

	.type	.L.str.58,@object               // @.str.58
.L.str.58:
	.asciz	" %s%s"
	.size	.L.str.58, 6

	.type	.L.str.59,@object               // @.str.59
.L.str.59:
	.asciz	"/"
	.size	.L.str.59, 2

	.type	.L.str.61,@object               // @.str.61
.L.str.61:
	.asciz	"%s has %d late:"
	.size	.L.str.61, 16

	.type	.L.str.62,@object               // @.str.62
.L.str.62:
	.asciz	"%s %o %d %ld\n"
	.size	.L.str.62, 14

	.type	.L.str.63,@object               // @.str.63
.L.str.63:
	.asciz	"locked"
	.size	.L.str.63, 7

	.type	.L.str.64,@object               // @.str.64
.L.str.64:
	.asciz	"text"
	.size	.L.str.64, 5

	.type	.L.str.65,@object               // @.str.65
.L.str.65:
	.asciz	"chmod"
	.size	.L.str.65, 6

	.type	.L.str.66,@object               // @.str.66
.L.str.66:
	.asciz	"write"
	.size	.L.str.66, 6

	.type	.L.str.67,@object               // @.str.67
.L.str.67:
	.asciz	"read"
	.size	.L.str.67, 5

	.type	.L.str.68,@object               // @.str.68
.L.str.68:
	.asciz	"access"
	.size	.L.str.68, 7

	.type	.L.str.69,@object               // @.str.69
.L.str.69:
	.asciz	"missing"
	.size	.L.str.69, 8

	.type	.L.str.70,@object               // @.str.70
.L.str.70:
	.asciz	"shut"
	.size	.L.str.70, 5

	.type	.L.str.71,@object               // @.str.71
.L.str.71:
	.asciz	"create"
	.size	.L.str.71, 7

	.type	.L.str.72,@object               // @.str.72
.L.str.72:
	.asciz	"a/new"
	.size	.L.str.72, 6

	.type	.L.str.73,@object               // @.str.73
.L.str.73:
	.asciz	"unlink"
	.size	.L.str.73, 7

	.type	.L.str.74,@object               // @.str.74
.L.str.74:
	.asciz	"%o"
	.size	.L.str.74, 3

	.type	.L.str.75,@object               // @.str.75
.L.str.75:
	.asciz	"mine"
	.size	.L.str.75, 5

	.type	.L.str.76,@object               // @.str.76
.L.str.76:
	.asciz	" %o\n"
	.size	.L.str.76, 5

	.type	.L.str.77,@object               // @.str.77
.L.str.77:
	.asciz	"rmdir"
	.size	.L.str.77, 6

	.type	.L__const.temporary.bad,@object // @__const.temporary.bad
.L__const.temporary.bad:
	.asciz	"tXXXXX"
	.size	.L__const.temporary.bad, 7

	.type	.L.str.78,@object               // @.str.78
.L.str.78:
	.asciz	"scratch"
	.size	.L.str.78, 8

	.type	.L.str.79,@object               // @.str.79
.L.str.79:
	.asciz	"%s %ld\n"
	.size	.L.str.79, 8

	.type	.L.str.81,@object               // @.str.81
.L.str.81:
	.asciz	"%ld"
	.size	.L.str.81, 4

	.type	.L.str.82,@object               // @.str.82
.L.str.82:
	.asciz	" %c"
	.size	.L.str.82, 4

	.type	.L.str.84,@object               // @.str.84
.L.str.84:
	.asciz	" %d\n"
	.size	.L.str.84, 5

	.type	.L.str.86,@object               // @.str.86
.L.str.86:
	.asciz	"%o %d\n"
	.size	.L.str.86, 7

	.type	.L.str.87,@object               // @.str.87
.L.str.87:
	.asciz	"0123456789"
	.size	.L.str.87, 11

	.type	.L.str.88,@object               // @.str.88
.L.str.88:
	.asciz	"shorter"
	.size	.L.str.88, 8

	.type	.L.str.89,@object               // @.str.89
.L.str.89:
	.asciz	"longer"
	.size	.L.str.89, 7

	.type	.L.str.90,@object               // @.str.90
.L.str.90:
	.asciz	"z"
	.size	.L.str.90, 2

	.type	.L.str.91,@object               // @.str.91
.L.str.91:
	.asciz	"%d"
	.size	.L.str.91, 3

	.type	.L.str.92,@object               // @.str.92
.L.str.92:
	.asciz	"still open"
	.size	.L.str.92, 11

	.type	.L.str.93,@object               // @.str.93
.L.str.93:
	.asciz	"closed"
	.size	.L.str.93, 7

	.type	.L.str.94,@object               // @.str.94
.L.str.94:
	.asciz	"by name"
	.size	.L.str.94, 8

	.type	.L.str.95,@object               // @.str.95
.L.str.95:
	.asciz	"folder"
	.size	.L.str.95, 7

	.type	.L.str.96,@object               // @.str.96
.L.str.96:
	.asciz	"bad name"
	.size	.L.str.96, 9

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym plain
	.addrsig_sym alphasort64
	.addrsig_sym late
	.addrsig_sym alphasort

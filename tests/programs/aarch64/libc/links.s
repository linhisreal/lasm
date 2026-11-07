	.text
	.file	"links.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #160
	.cfi_def_cfa_offset 160
	stp	x29, x30, [sp, #112]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #128]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #144]            // 16-byte Folded Spill
	add	x29, sp, #112
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	mov	w19, #-1                        // =0xffffffff
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	mov	w0, w19
	bl	strerror
	bl	puts
	add	w19, w19, #1
	cmp	w19, #136
	b.ne	.LBB0_1
// %bb.2:
	adrp	x8, .L__const.main.name
	add	x8, x8, :lo12:.L__const.main.name
	add	x0, sp, #16
	ldr	q0, [x8]
	mov	w8, #11822                      // =0x2e2e
	strb	wzr, [sp, #32]
	movk	w8, #46, lsl #16
	str	q0, [sp, #16]
	str	w8, [sp, #12]
	bl	mkdtemp
	cbz	x0, .LBB0_7
// %bb.3:
	add	x0, sp, #16
	bl	chdir
	tbnz	w0, #31, .LBB0_7
// %bb.4:
	adrp	x0, base
	add	x0, x0, :lo12:base
	mov	w1, #4096                       // =0x1000
	bl	getcwd
	cbz	x0, .LBB0_7
// %bb.5:
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	adrp	x1, .L.str.77
	add	x1, x1, :lo12:.L.str.77
	bl	fopen
	cbz	x0, .LBB0_8
// %bb.6:
	mov	x19, x0
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	mov	w1, #5                          // =0x5
	mov	w2, #1                          // =0x1
	mov	x3, x19
	bl	fwrite
	mov	x0, x19
	bl	fclose
	b	.LBB0_9
.LBB0_7:
	mov	w0, #1                          // =0x1
	b	.LBB0_140
.LBB0_8:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str
	add	x1, x1, :lo12:.L.str
	mov	x2, #-1                         // =0xffffffffffffffff
	bl	printf
.LBB0_9:
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	bl	link
	tbnz	w0, #31, .LBB0_11
// %bb.10:
	mov	w2, w0
	adrp	x3, .L.str.19
	add	x3, x3, :lo12:.L.str.19
	b	.LBB0_12
.LBB0_11:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	mov	x2, #-1                         // =0xffffffffffffffff
.LBB0_12:
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	bl	printf
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	bl	link
	tbnz	w0, #31, .LBB0_14
// %bb.13:
	mov	w2, w0
	adrp	x3, .L.str.19
	add	x3, x3, :lo12:.L.str.19
	b	.LBB0_15
.LBB0_14:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	mov	x2, #-1                         // =0xffffffffffffffff
.LBB0_15:
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	bl	printf
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	bl	kind
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	adrp	x1, .L.str.77
	add	x1, x1, :lo12:.L.str.77
	bl	fopen
	cbz	x0, .LBB0_17
// %bb.16:
	mov	x19, x0
	adrp	x0, .L.str.5
	add	x0, x0, :lo12:.L.str.5
	mov	w1, #6                          // =0x6
	mov	w2, #1                          // =0x1
	mov	x3, x19
	bl	fwrite
	mov	x0, x19
	bl	fclose
	b	.LBB0_18
.LBB0_17:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	x2, #-1                         // =0xffffffffffffffff
	bl	printf
.LBB0_18:
	adrp	x19, .L.str
	add	x19, x19, :lo12:.L.str
	mov	x0, x19
	bl	get
	mov	x0, x19
	bl	unlink
	tbnz	w0, #31, .LBB0_20
// %bb.19:
	mov	w2, w0
	adrp	x3, .L.str.19
	add	x3, x3, :lo12:.L.str.19
	b	.LBB0_21
.LBB0_20:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	mov	x2, #-1                         // =0xffffffffffffffff
.LBB0_21:
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.6
	add	x1, x1, :lo12:.L.str.6
	bl	printf
	adrp	x19, .L.str.3
	add	x19, x19, :lo12:.L.str.3
	mov	x0, x19
	bl	kind
	mov	x0, x19
	bl	get
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	adrp	x1, .L.str.8
	add	x1, x1, :lo12:.L.str.8
	bl	link
	tbnz	w0, #31, .LBB0_23
// %bb.22:
	mov	w2, w0
	adrp	x3, .L.str.19
	add	x3, x3, :lo12:.L.str.19
	b	.LBB0_24
.LBB0_23:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	mov	x2, #-1                         // =0xffffffffffffffff
.LBB0_24:
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.7
	add	x1, x1, :lo12:.L.str.7
	bl	printf
	adrp	x19, .L.str.9
	add	x19, x19, :lo12:.L.str.9
	mov	w1, #493                        // =0x1ed
	mov	x0, x19
	bl	mkdir
	adrp	x1, .L.str.11
	add	x1, x1, :lo12:.L.str.11
	mov	x0, x19
	bl	link
	tbnz	w0, #31, .LBB0_26
// %bb.25:
	mov	w2, w0
	adrp	x3, .L.str.19
	add	x3, x3, :lo12:.L.str.19
	b	.LBB0_27
.LBB0_26:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	mov	x2, #-1                         // =0xffffffffffffffff
.LBB0_27:
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.10
	add	x1, x1, :lo12:.L.str.10
	bl	printf
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	w0, #-100                       // =0xffffff9c
	mov	w2, #-100                       // =0xffffff9c
	mov	w4, wzr
	bl	linkat
	tbnz	w0, #31, .LBB0_29
// %bb.28:
	mov	w2, w0
	adrp	x3, .L.str.19
	add	x3, x3, :lo12:.L.str.19
	b	.LBB0_30
.LBB0_29:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	mov	x2, #-1                         // =0xffffffffffffffff
.LBB0_30:
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.12
	add	x1, x1, :lo12:.L.str.12
	bl	printf
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	adrp	x1, .L.str.13
	add	x1, x1, :lo12:.L.str.13
	bl	rename
	tbnz	w0, #31, .LBB0_32
// %bb.31:
	mov	w2, w0
	adrp	x3, .L.str.19
	add	x3, x3, :lo12:.L.str.19
	b	.LBB0_33
.LBB0_32:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	mov	x2, #-1                         // =0xffffffffffffffff
.LBB0_33:
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.14
	add	x1, x1, :lo12:.L.str.14
	bl	printf
	adrp	x19, .L.str.3
	add	x19, x19, :lo12:.L.str.3
	mov	x0, x19
	bl	kind
	adrp	x1, .L.str.16
	add	x1, x1, :lo12:.L.str.16
	mov	x0, x19
	bl	symlink
	tbnz	w0, #31, .LBB0_35
// %bb.34:
	mov	w2, w0
	adrp	x3, .L.str.19
	add	x3, x3, :lo12:.L.str.19
	b	.LBB0_36
.LBB0_35:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	mov	x2, #-1                         // =0xffffffffffffffff
.LBB0_36:
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.15
	add	x1, x1, :lo12:.L.str.15
	bl	printf
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	adrp	x1, .L.str.16
	add	x1, x1, :lo12:.L.str.16
	bl	symlink
	tbnz	w0, #31, .LBB0_38
// %bb.37:
	mov	w2, w0
	adrp	x3, .L.str.19
	add	x3, x3, :lo12:.L.str.19
	b	.LBB0_39
.LBB0_38:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	mov	x2, #-1                         // =0xffffffffffffffff
.LBB0_39:
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.17
	add	x1, x1, :lo12:.L.str.17
	bl	printf
	adrp	x19, .L.str.19
	add	x19, x19, :lo12:.L.str.19
	adrp	x1, .L.str.20
	add	x1, x1, :lo12:.L.str.20
	mov	x0, x19
	bl	symlink
	tbnz	w0, #31, .LBB0_41
// %bb.40:
	mov	w2, w0
	b	.LBB0_42
.LBB0_41:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x19, x0
	mov	x2, #-1                         // =0xffffffffffffffff
.LBB0_42:
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.18
	add	x1, x1, :lo12:.L.str.18
	mov	x3, x19
	bl	printf
	adrp	x0, .L.str.9
	add	x0, x0, :lo12:.L.str.9
	adrp	x1, .L.str.22
	add	x1, x1, :lo12:.L.str.22
	bl	symlink
	tbnz	w0, #31, .LBB0_44
// %bb.43:
	mov	w2, w0
	adrp	x3, .L.str.19
	add	x3, x3, :lo12:.L.str.19
	b	.LBB0_45
.LBB0_44:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	mov	x2, #-1                         // =0xffffffffffffffff
.LBB0_45:
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.21
	add	x1, x1, :lo12:.L.str.21
	bl	printf
	adrp	x0, .L.str.24
	add	x0, x0, :lo12:.L.str.24
	adrp	x1, .L.str.25
	add	x1, x1, :lo12:.L.str.25
	bl	symlink
	tbnz	w0, #31, .LBB0_47
// %bb.46:
	mov	w2, w0
	adrp	x3, .L.str.19
	add	x3, x3, :lo12:.L.str.19
	b	.LBB0_48
.LBB0_47:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	mov	x2, #-1                         // =0xffffffffffffffff
.LBB0_48:
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.23
	add	x1, x1, :lo12:.L.str.23
	bl	printf
	adrp	x0, .L.str.27
	add	x0, x0, :lo12:.L.str.27
	mov	x1, x0
	bl	symlink
	tbnz	w0, #31, .LBB0_50
// %bb.49:
	mov	w2, w0
	adrp	x3, .L.str.19
	add	x3, x3, :lo12:.L.str.19
	b	.LBB0_51
.LBB0_50:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	mov	x2, #-1                         // =0xffffffffffffffff
.LBB0_51:
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.26
	add	x1, x1, :lo12:.L.str.26
	bl	printf
	adrp	x0, .L.str.29
	add	x0, x0, :lo12:.L.str.29
	adrp	x1, .L.str.30
	add	x1, x1, :lo12:.L.str.30
	bl	symlink
	tbnz	w0, #31, .LBB0_53
// %bb.52:
	mov	w2, w0
	adrp	x3, .L.str.19
	add	x3, x3, :lo12:.L.str.19
	b	.LBB0_54
.LBB0_53:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	mov	x2, #-1                         // =0xffffffffffffffff
.LBB0_54:
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.28
	add	x1, x1, :lo12:.L.str.28
	bl	printf
	adrp	x19, .L.str.16
	add	x19, x19, :lo12:.L.str.16
	mov	x0, x19
	bl	kind
	adrp	x0, .L.str.22
	add	x0, x0, :lo12:.L.str.22
	bl	kind
	adrp	x0, .L.str.31
	add	x0, x0, :lo12:.L.str.31
	bl	kind
	adrp	x0, .L.str.25
	add	x0, x0, :lo12:.L.str.25
	bl	kind
	adrp	x20, .L.str.27
	add	x20, x20, :lo12:.L.str.27
	mov	x0, x20
	bl	kind
	adrp	x21, .L.str.30
	add	x21, x21, :lo12:.L.str.30
	mov	x0, x21
	bl	kind
	mov	x0, x19
	bl	get
	adrp	x0, .L.str.32
	add	x0, x0, :lo12:.L.str.32
	bl	get
	adrp	x0, .L.str.33
	add	x0, x0, :lo12:.L.str.33
	bl	get
	mov	x0, x20
	bl	get
	mov	x0, x21
	bl	get
	add	x1, sp, #48
	mov	x0, x19
	mov	w2, #64                         // =0x40
	bl	readlink
	tbnz	x0, #63, .LBB0_56
// %bb.55:
	mov	x2, x0
	adrp	x0, .L.str.84
	add	x0, x0, :lo12:.L.str.84
	adrp	x1, .L.str.16
	add	x1, x1, :lo12:.L.str.16
	add	x3, sp, #48
                                        // kill: def $w2 killed $w2 killed $x2
	bl	printf
	b	.LBB0_57
.LBB0_56:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.16
	add	x1, x1, :lo12:.L.str.16
	mov	x2, #-1                         // =0xffffffffffffffff
	bl	printf
.LBB0_57:
	adrp	x0, .L.str.22
	add	x0, x0, :lo12:.L.str.22
	add	x1, sp, #48
	mov	w2, #64                         // =0x40
	bl	readlink
	tbnz	x0, #63, .LBB0_59
// %bb.58:
	mov	x2, x0
	adrp	x0, .L.str.84
	add	x0, x0, :lo12:.L.str.84
	adrp	x1, .L.str.22
	add	x1, x1, :lo12:.L.str.22
	add	x3, sp, #48
                                        // kill: def $w2 killed $w2 killed $x2
	bl	printf
	b	.LBB0_60
.LBB0_59:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.22
	add	x1, x1, :lo12:.L.str.22
	mov	x2, #-1                         // =0xffffffffffffffff
	bl	printf
.LBB0_60:
	adrp	x0, .L.str.25
	add	x0, x0, :lo12:.L.str.25
	add	x1, sp, #48
	mov	w2, #64                         // =0x40
	bl	readlink
	tbnz	x0, #63, .LBB0_62
// %bb.61:
	mov	x2, x0
	adrp	x0, .L.str.84
	add	x0, x0, :lo12:.L.str.84
	adrp	x1, .L.str.25
	add	x1, x1, :lo12:.L.str.25
	add	x3, sp, #48
                                        // kill: def $w2 killed $w2 killed $x2
	bl	printf
	b	.LBB0_63
.LBB0_62:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.25
	add	x1, x1, :lo12:.L.str.25
	mov	x2, #-1                         // =0xffffffffffffffff
	bl	printf
.LBB0_63:
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	add	x1, sp, #48
	mov	w2, #64                         // =0x40
	bl	readlink
	tbnz	x0, #63, .LBB0_65
// %bb.64:
	mov	x2, x0
	adrp	x0, .L.str.84
	add	x0, x0, :lo12:.L.str.84
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	add	x3, sp, #48
                                        // kill: def $w2 killed $w2 killed $x2
	bl	printf
	b	.LBB0_66
.LBB0_65:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	x2, #-1                         // =0xffffffffffffffff
	bl	printf
.LBB0_66:
	adrp	x0, .L.str.31
	add	x0, x0, :lo12:.L.str.31
	add	x1, sp, #48
	mov	w2, #64                         // =0x40
	bl	readlink
	tbnz	x0, #63, .LBB0_68
// %bb.67:
	mov	x2, x0
	adrp	x0, .L.str.84
	add	x0, x0, :lo12:.L.str.84
	adrp	x1, .L.str.31
	add	x1, x1, :lo12:.L.str.31
	add	x3, sp, #48
                                        // kill: def $w2 killed $w2 killed $x2
	bl	printf
	b	.LBB0_69
.LBB0_68:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.31
	add	x1, x1, :lo12:.L.str.31
	mov	x2, #-1                         // =0xffffffffffffffff
	bl	printf
.LBB0_69:
	adrp	x0, .L.str.34
	add	x0, x0, :lo12:.L.str.34
	add	x1, sp, #48
	mov	w2, #64                         // =0x40
	bl	readlink
	tbnz	x0, #63, .LBB0_71
// %bb.70:
	mov	x2, x0
	adrp	x0, .L.str.84
	add	x0, x0, :lo12:.L.str.84
	adrp	x1, .L.str.34
	add	x1, x1, :lo12:.L.str.34
	add	x3, sp, #48
                                        // kill: def $w2 killed $w2 killed $x2
	bl	printf
	b	.LBB0_72
.LBB0_71:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.34
	add	x1, x1, :lo12:.L.str.34
	mov	x2, #-1                         // =0xffffffffffffffff
	bl	printf
.LBB0_72:
	adrp	x0, .L.str.25
	add	x0, x0, :lo12:.L.str.25
	add	x1, sp, #12
	mov	w2, #3                          // =0x3
	bl	readlink
	tbnz	x0, #63, .LBB0_74
// %bb.73:
	mov	x2, x0
	adrp	x3, .L.str.19
	add	x3, x3, :lo12:.L.str.19
	b	.LBB0_75
.LBB0_74:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	mov	x2, #-1                         // =0xffffffffffffffff
.LBB0_75:
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.35
	add	x1, x1, :lo12:.L.str.35
	bl	printf
	add	x0, sp, #12
	bl	puts
	adrp	x0, .L.str.25
	add	x0, x0, :lo12:.L.str.25
	add	x1, sp, #12
	mov	x2, xzr
	bl	readlink
	tbnz	x0, #63, .LBB0_77
// %bb.76:
	mov	x2, x0
	adrp	x3, .L.str.19
	add	x3, x3, :lo12:.L.str.19
	b	.LBB0_78
.LBB0_77:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	mov	x2, #-1                         // =0xffffffffffffffff
.LBB0_78:
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.36
	add	x1, x1, :lo12:.L.str.36
	bl	printf
	mov	x0, x19
	bl	where
	adrp	x0, .L.str.33
	add	x0, x0, :lo12:.L.str.33
	bl	where
	adrp	x0, .L.str.37
	add	x0, x0, :lo12:.L.str.37
	bl	where
	adrp	x0, .L.str.27
	add	x0, x0, :lo12:.L.str.27
	bl	where
	adrp	x0, .L.str.30
	add	x0, x0, :lo12:.L.str.30
	bl	where
	adrp	x0, .L.str.38
	add	x0, x0, :lo12:.L.str.38
	bl	where
	adrp	x0, .L.str.39
	add	x0, x0, :lo12:.L.str.39
	bl	where
	adrp	x0, .L.str.40
	add	x0, x0, :lo12:.L.str.40
	bl	where
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	bl	where
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	bl	where
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	where
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	where
	adrp	x1, .L.str.77
	add	x1, x1, :lo12:.L.str.77
	mov	x0, x19
	bl	fopen
	cbz	x0, .LBB0_80
// %bb.79:
	mov	x19, x0
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	mov	w1, #5                          // =0x5
	mov	w2, #1                          // =0x1
	mov	x3, x19
	bl	fwrite
	mov	x0, x19
	bl	fclose
	b	.LBB0_81
.LBB0_80:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.16
	add	x1, x1, :lo12:.L.str.16
	mov	x2, #-1                         // =0xffffffffffffffff
	bl	printf
.LBB0_81:
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	bl	get
	adrp	x0, .L.str.30
	add	x0, x0, :lo12:.L.str.30
	mov	w1, #193                        // =0xc1
	mov	w2, #420                        // =0x1a4
	bl	open
	tbnz	w0, #31, .LBB0_83
// %bb.82:
	mov	w2, w0
	adrp	x3, .L.str.19
	add	x3, x3, :lo12:.L.str.19
	b	.LBB0_84
.LBB0_83:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	mov	x2, #-1                         // =0xffffffffffffffff
.LBB0_84:
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.45
	add	x1, x1, :lo12:.L.str.45
	bl	printf
	adrp	x0, .L.str.30
	add	x0, x0, :lo12:.L.str.30
	adrp	x1, .L.str.77
	add	x1, x1, :lo12:.L.str.77
	bl	fopen
	cbz	x0, .LBB0_86
// %bb.85:
	mov	x19, x0
	adrp	x0, .L.str.46
	add	x0, x0, :lo12:.L.str.46
	mov	w1, #7                          // =0x7
	mov	w2, #1                          // =0x1
	mov	x3, x19
	bl	fwrite
	mov	x0, x19
	bl	fclose
	b	.LBB0_87
.LBB0_86:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.30
	add	x1, x1, :lo12:.L.str.30
	mov	x2, #-1                         // =0xffffffffffffffff
	bl	printf
.LBB0_87:
	adrp	x0, .L.str.29
	add	x0, x0, :lo12:.L.str.29
	bl	get
	adrp	x0, .L.str.16
	add	x0, x0, :lo12:.L.str.16
	mov	w1, #32768                      // =0x8000
	bl	open
	tbnz	w0, #31, .LBB0_89
// %bb.88:
	mov	w2, w0
	adrp	x3, .L.str.19
	add	x3, x3, :lo12:.L.str.19
	b	.LBB0_90
.LBB0_89:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	mov	x2, #-1                         // =0xffffffffffffffff
.LBB0_90:
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.47
	add	x1, x1, :lo12:.L.str.47
	bl	printf
	adrp	x0, .L.str.22
	add	x0, x0, :lo12:.L.str.22
	mov	w1, #49152                      // =0xc000
	bl	open
	tbnz	w0, #31, .LBB0_92
// %bb.91:
	mov	w2, w0
	adrp	x3, .L.str.19
	add	x3, x3, :lo12:.L.str.19
	b	.LBB0_93
.LBB0_92:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	mov	x2, #-1                         // =0xffffffffffffffff
.LBB0_93:
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.48
	add	x1, x1, :lo12:.L.str.48
	bl	printf
	adrp	x0, .L.str.22
	add	x0, x0, :lo12:.L.str.22
	mov	w1, #493                        // =0x1ed
	bl	mkdir
	tbnz	w0, #31, .LBB0_95
// %bb.94:
	mov	w2, w0
	adrp	x3, .L.str.19
	add	x3, x3, :lo12:.L.str.19
	b	.LBB0_96
.LBB0_95:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	mov	x2, #-1                         // =0xffffffffffffffff
.LBB0_96:
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.49
	add	x1, x1, :lo12:.L.str.49
	bl	printf
	adrp	x0, .L.str.22
	add	x0, x0, :lo12:.L.str.22
	bl	rmdir
	tbnz	w0, #31, .LBB0_98
// %bb.97:
	mov	w2, w0
	adrp	x3, .L.str.19
	add	x3, x3, :lo12:.L.str.19
	b	.LBB0_99
.LBB0_98:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	mov	x2, #-1                         // =0xffffffffffffffff
.LBB0_99:
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.50
	add	x1, x1, :lo12:.L.str.50
	bl	printf
	adrp	x0, .L.str.31
	add	x0, x0, :lo12:.L.str.31
	bl	rmdir
	tbnz	w0, #31, .LBB0_101
// %bb.100:
	mov	w2, w0
	adrp	x3, .L.str.19
	add	x3, x3, :lo12:.L.str.19
	b	.LBB0_102
.LBB0_101:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	mov	x2, #-1                         // =0xffffffffffffffff
.LBB0_102:
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.51
	add	x1, x1, :lo12:.L.str.51
	bl	printf
	adrp	x0, .L.str.31
	add	x0, x0, :lo12:.L.str.31
	bl	unlink
	tbnz	w0, #31, .LBB0_104
// %bb.103:
	mov	w2, w0
	adrp	x3, .L.str.19
	add	x3, x3, :lo12:.L.str.19
	b	.LBB0_105
.LBB0_104:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	mov	x2, #-1                         // =0xffffffffffffffff
.LBB0_105:
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.52
	add	x1, x1, :lo12:.L.str.52
	bl	printf
	adrp	x0, .L.str.16
	add	x0, x0, :lo12:.L.str.16
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	bl	rename
	tbnz	w0, #31, .LBB0_107
// %bb.106:
	mov	w2, w0
	adrp	x3, .L.str.19
	add	x3, x3, :lo12:.L.str.19
	b	.LBB0_108
.LBB0_107:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	mov	x2, #-1                         // =0xffffffffffffffff
.LBB0_108:
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
	bl	printf
	adrp	x0, .L.str.55
	add	x0, x0, :lo12:.L.str.55
	add	x1, sp, #48
	mov	w2, #64                         // =0x40
	bl	readlink
	tbnz	x0, #63, .LBB0_110
// %bb.109:
	mov	x2, x0
	adrp	x0, .L.str.84
	add	x0, x0, :lo12:.L.str.84
	adrp	x1, .L.str.55
	add	x1, x1, :lo12:.L.str.55
	add	x3, sp, #48
                                        // kill: def $w2 killed $w2 killed $x2
	bl	printf
	b	.LBB0_111
.LBB0_110:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.55
	add	x1, x1, :lo12:.L.str.55
	mov	x2, #-1                         // =0xffffffffffffffff
	bl	printf
.LBB0_111:
	adrp	x0, .L.str.55
	add	x0, x0, :lo12:.L.str.55
	bl	get
	adrp	x0, .L.str.22
	add	x0, x0, :lo12:.L.str.22
	adrp	x1, .L.str.57
	add	x1, x1, :lo12:.L.str.57
	bl	link
	tbnz	w0, #31, .LBB0_113
// %bb.112:
	mov	w2, w0
	adrp	x3, .L.str.19
	add	x3, x3, :lo12:.L.str.19
	b	.LBB0_114
.LBB0_113:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	mov	x2, #-1                         // =0xffffffffffffffff
.LBB0_114:
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.56
	add	x1, x1, :lo12:.L.str.56
	bl	printf
	adrp	x0, .L.str.57
	add	x0, x0, :lo12:.L.str.57
	add	x1, sp, #48
	mov	w2, #64                         // =0x40
	bl	readlink
	tbnz	x0, #63, .LBB0_116
// %bb.115:
	mov	x2, x0
	adrp	x0, .L.str.84
	add	x0, x0, :lo12:.L.str.84
	adrp	x1, .L.str.57
	add	x1, x1, :lo12:.L.str.57
	add	x3, sp, #48
                                        // kill: def $w2 killed $w2 killed $x2
	bl	printf
	b	.LBB0_117
.LBB0_116:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.57
	add	x1, x1, :lo12:.L.str.57
	mov	x2, #-1                         // =0xffffffffffffffff
	bl	printf
.LBB0_117:
	adrp	x0, .L.str.57
	add	x0, x0, :lo12:.L.str.57
	bl	kind
	adrp	x1, .L.str.30
	add	x1, x1, :lo12:.L.str.30
	adrp	x3, .L.str.59
	add	x3, x3, :lo12:.L.str.59
	mov	w0, #-100                       // =0xffffff9c
	mov	w2, #-100                       // =0xffffff9c
	mov	w4, #1024                       // =0x400
	bl	linkat
	tbnz	w0, #31, .LBB0_119
// %bb.118:
	mov	w2, w0
	adrp	x3, .L.str.19
	add	x3, x3, :lo12:.L.str.19
	b	.LBB0_120
.LBB0_119:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	mov	x2, #-1                         // =0xffffffffffffffff
.LBB0_120:
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.58
	add	x1, x1, :lo12:.L.str.58
	bl	printf
	adrp	x0, .L.str.59
	add	x0, x0, :lo12:.L.str.59
	bl	kind
	adrp	x0, .L.str.22
	add	x0, x0, :lo12:.L.str.22
	bl	chdir
	tbnz	w0, #31, .LBB0_122
// %bb.121:
	mov	w2, w0
	adrp	x3, .L.str.19
	add	x3, x3, :lo12:.L.str.19
	b	.LBB0_123
.LBB0_122:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	mov	x2, #-1                         // =0xffffffffffffffff
.LBB0_123:
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.60
	add	x1, x1, :lo12:.L.str.60
	bl	printf
	adrp	x20, .L.str.61
	add	x20, x20, :lo12:.L.str.61
	mov	x0, x20
	bl	where
	mov	x0, x20
	bl	opendir
	mov	x19, x0
	adrp	x3, alphasort64
	add	x3, x3, :lo12:alphasort64
	mov	x1, sp
	mov	x0, x20
	mov	x2, xzr
	bl	scandir64
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.lt	.LBB0_126
// %bb.124:
	ubfiz	x22, x0, #3, #32
	mov	x21, xzr
	adrp	x20, .L.str.62
	add	x20, x20, :lo12:.L.str.62
.LBB0_125:                              // =>This Inner Loop Header: Depth=1
	ldr	x8, [sp]
	mov	x0, x20
	ldr	x8, [x8, x21]
	ldrb	w2, [x8, #18]
	add	x1, x8, #19
	bl	printf
	add	x21, x21, #8
	cmp	x22, x21
	b.ne	.LBB0_125
.LBB0_126:
	mov	x0, x19
	bl	dirfd
	adrp	x1, .L.str.64
	add	x1, x1, :lo12:.L.str.64
	add	x2, sp, #12
	mov	w3, #3                          // =0x3
	bl	readlinkat
	tbnz	x0, #63, .LBB0_128
// %bb.127:
	mov	x2, x0
	adrp	x3, .L.str.19
	add	x3, x3, :lo12:.L.str.19
	b	.LBB0_129
.LBB0_128:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	mov	x2, #-1                         // =0xffffffffffffffff
.LBB0_129:
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.63
	add	x1, x1, :lo12:.L.str.63
	bl	printf
	mov	x0, x19
	bl	dirfd
	mov	w1, w0
	adrp	x0, .L.str.66
	add	x0, x0, :lo12:.L.str.66
	adrp	x2, .L.str.67
	add	x2, x2, :lo12:.L.str.67
	bl	symlinkat
	tbnz	w0, #31, .LBB0_131
// %bb.130:
	mov	w2, w0
	adrp	x3, .L.str.19
	add	x3, x3, :lo12:.L.str.19
	b	.LBB0_132
.LBB0_131:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	mov	x2, #-1                         // =0xffffffffffffffff
.LBB0_132:
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.65
	add	x1, x1, :lo12:.L.str.65
	bl	printf
	adrp	x0, .L.str.67
	add	x0, x0, :lo12:.L.str.67
	add	x1, sp, #48
	mov	w2, #64                         // =0x40
	bl	readlink
	tbnz	x0, #63, .LBB0_134
// %bb.133:
	mov	x2, x0
	adrp	x0, .L.str.84
	add	x0, x0, :lo12:.L.str.84
	adrp	x1, .L.str.67
	add	x1, x1, :lo12:.L.str.67
	add	x3, sp, #48
                                        // kill: def $w2 killed $w2 killed $x2
	bl	printf
	b	.LBB0_135
.LBB0_134:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	adrp	x1, .L.str.67
	add	x1, x1, :lo12:.L.str.67
	mov	x2, #-1                         // =0xffffffffffffffff
	bl	printf
.LBB0_135:
	mov	x0, x19
	bl	closedir
	mov	x21, xzr
	adrp	x22, .L__const.main.made
	add	x22, x22, :lo12:.L__const.main.made
	adrp	x19, .L.str.78
	add	x19, x19, :lo12:.L.str.78
	b	.LBB0_137
.LBB0_136:                              //   in Loop: Header=BB0_137 Depth=1
	add	x21, x21, #8
	cmp	x21, #96
	b.eq	.LBB0_139
.LBB0_137:                              // =>This Inner Loop Header: Depth=1
	ldr	x20, [x22, x21]
	mov	x0, x20
	bl	remove
	tbz	w0, #31, .LBB0_136
// %bb.138:                             //   in Loop: Header=BB0_137 Depth=1
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	mov	x0, x19
	mov	x1, x20
	mov	x2, #-1                         // =0xffffffffffffffff
	bl	printf
	b	.LBB0_136
.LBB0_139:
	add	x0, sp, #16
	bl	rmdir
	lsr	w0, w0, #31
.LBB0_140:
	.cfi_def_cfa wsp, 160
	ldp	x20, x19, [sp, #144]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #128]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #112]            // 16-byte Folded Reload
	add	sp, sp, #160
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function kind
	.type	kind,@function
kind:                                   // @kind
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #336
	.cfi_def_cfa_offset 336
	stp	x29, x30, [sp, #288]            // 16-byte Folded Spill
	str	x28, [sp, #304]                 // 8-byte Folded Spill
	stp	x20, x19, [sp, #320]            // 16-byte Folded Spill
	add	x29, sp, #288
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w28, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	.cfi_remember_state
	add	x1, sp, #144
	mov	x19, x0
	bl	stat
	mov	w20, w0
	mov	x1, sp
	mov	x0, x19
	bl	lstat
	tbnz	w0, #31, .LBB1_3
// %bb.1:
	ldp	w8, w9, [sp, #16]
	adrp	x0, .L.str.79
	add	x0, x0, :lo12:.L.str.79
	mov	x1, x19
	and	w2, w8, #0xf000
	ldr	w8, [sp, #48]
	cmp	w2, #4, lsl #12                 // =16384
	csel	w3, wzr, w9, eq
	csel	w4, wzr, w8, eq
	bl	printf
	cbz	w20, .LBB1_4
// %bb.2:
	adrp	x0, .Lstr
	add	x0, x0, :lo12:.Lstr
	.cfi_def_cfa wsp, 336
	ldp	x20, x19, [sp, #320]            // 16-byte Folded Reload
	ldr	x28, [sp, #304]                 // 8-byte Folded Reload
	ldp	x29, x30, [sp, #288]            // 16-byte Folded Reload
	add	sp, sp, #336
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w28
	.cfi_restore w30
	.cfi_restore w29
	b	puts
.LBB1_3:
	.cfi_restore_state
	.cfi_remember_state
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	mov	x1, x19
	mov	x2, #-1                         // =0xffffffffffffffff
	.cfi_def_cfa wsp, 336
	ldp	x20, x19, [sp, #320]            // 16-byte Folded Reload
	ldr	x28, [sp, #304]                 // 8-byte Folded Reload
	ldp	x29, x30, [sp, #288]            // 16-byte Folded Reload
	add	sp, sp, #336
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w28
	.cfi_restore w30
	.cfi_restore w29
	b	printf
.LBB1_4:
	.cfi_restore_state
	ldr	x8, [sp, #152]
	ldr	x9, [sp, #8]
	adrp	x0, .L.str.80
	add	x0, x0, :lo12:.L.str.80
	ldr	w10, [sp, #160]
	cmp	x8, x9
	cset	w2, eq
	and	w1, w10, #0xf000
	.cfi_def_cfa wsp, 336
	ldp	x20, x19, [sp, #320]            // 16-byte Folded Reload
	ldr	x28, [sp, #304]                 // 8-byte Folded Reload
	ldp	x29, x30, [sp, #288]            // 16-byte Folded Reload
	add	sp, sp, #336
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w28
	.cfi_restore w30
	.cfi_restore w29
	b	printf
.Lfunc_end1:
	.size	kind, .Lfunc_end1-kind
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function get
	.type	get,@function
get:                                    // @get
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #96
	.cfi_def_cfa_offset 96
	stp	x29, x30, [sp, #64]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             // 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	.cfi_remember_state
	movi	v0.2d, #0000000000000000
	adrp	x1, .L.str.82
	add	x1, x1, :lo12:.L.str.82
	mov	x19, x0
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	bl	fopen
	cbz	x0, .LBB2_2
// %bb.1:
	mov	x20, x0
	mov	x0, sp
	mov	w1, #64                         // =0x40
	mov	x2, x20
	bl	fgets
	mov	x0, x20
	bl	fclose
	adrp	x0, .L.str.83
	add	x0, x0, :lo12:.L.str.83
	mov	x2, sp
	mov	x1, x19
	bl	printf
	.cfi_def_cfa wsp, 96
	ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #64]             // 16-byte Folded Reload
	add	sp, sp, #96
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB2_2:
	.cfi_restore_state
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	mov	x1, x19
	mov	x2, #-1                         // =0xffffffffffffffff
	.cfi_def_cfa wsp, 96
	ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #64]             // 16-byte Folded Reload
	add	sp, sp, #96
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	b	printf
.Lfunc_end2:
	.size	get, .Lfunc_end2-get
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function where
	.type	where,@function
where:                                  // @where
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-48]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	stp	x22, x21, [sp, #16]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	.cfi_remember_state
	mov	x1, xzr
	mov	x19, x0
	bl	realpath
	cbz	x0, .LBB3_2
// %bb.1:
	adrp	x21, base
	add	x21, x21, :lo12:base
	mov	x20, x0
	mov	x0, x21
	bl	strlen
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	bl	strncmp
	cmp	w0, #0
	adrp	x0, .L.str.85
	add	x0, x0, :lo12:.L.str.85
	csel	x8, x22, xzr, eq
	mov	x1, x19
	add	x2, x20, x8
	bl	printf
	mov	x0, x20
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #48             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w30
	.cfi_restore w29
	b	free
.LBB3_2:
	.cfi_restore_state
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x3, x0
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	mov	x1, x19
	mov	x2, #-1                         // =0xffffffffffffffff
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #48             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w30
	.cfi_restore w29
	b	printf
.Lfunc_end3:
	.size	where, .Lfunc_end3-where
	.cfi_endproc
                                        // -- End function
	.type	.L__const.main.name,@object     // @__const.main.name
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__const.main.name:
	.asciz	"/tmp/linksXXXXXX"
	.size	.L__const.main.name, 17

	.type	base,@object                    // @base
	.local	base
	.comm	base,4096,1
	.type	.L.str,@object                  // @.str
.L.str:
	.asciz	"one"
	.size	.L.str, 4

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"first"
	.size	.L.str.1, 6

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"link"
	.size	.L.str.2, 5

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"two"
	.size	.L.str.3, 4

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"link again"
	.size	.L.str.4, 11

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"second"
	.size	.L.str.5, 7

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"unlink"
	.size	.L.str.6, 7

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"link gone"
	.size	.L.str.7, 10

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"three"
	.size	.L.str.8, 6

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"dir"
	.size	.L.str.9, 4

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"link a folder"
	.size	.L.str.10, 14

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"other"
	.size	.L.str.11, 6

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"link into"
	.size	.L.str.12, 10

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"dir/inner"
	.size	.L.str.13, 10

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"rename onto itself"
	.size	.L.str.14, 19

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"symlink"
	.size	.L.str.15, 8

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"soft"
	.size	.L.str.16, 5

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"symlink again"
	.size	.L.str.17, 14

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"symlink nothing"
	.size	.L.str.18, 16

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.zero	1
	.size	.L.str.19, 1

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"empty"
	.size	.L.str.20, 6

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"symlink folder"
	.size	.L.str.21, 15

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"way"
	.size	.L.str.22, 4

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"symlink up"
	.size	.L.str.23, 11

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"../way/./inner"
	.size	.L.str.24, 15

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"dir/up"
	.size	.L.str.25, 7

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	"symlink round"
	.size	.L.str.26, 14

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"round"
	.size	.L.str.27, 6

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"symlink nowhere"
	.size	.L.str.28, 16

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"made"
	.size	.L.str.29, 5

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"nowhere"
	.size	.L.str.30, 8

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	"way/"
	.size	.L.str.31, 5

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	"way/inner"
	.size	.L.str.32, 10

	.type	.L.str.33,@object               // @.str.33
.L.str.33:
	.asciz	"way/up"
	.size	.L.str.33, 7

	.type	.L.str.34,@object               // @.str.34
.L.str.34:
	.asciz	"none"
	.size	.L.str.34, 5

	.type	.L.str.35,@object               // @.str.35
.L.str.35:
	.asciz	"readlink short"
	.size	.L.str.35, 15

	.type	.L.str.36,@object               // @.str.36
.L.str.36:
	.asciz	"readlink none"
	.size	.L.str.36, 14

	.type	.L.str.37,@object               // @.str.37
.L.str.37:
	.asciz	"way/../soft"
	.size	.L.str.37, 12

	.type	.L.str.38,@object               // @.str.38
.L.str.38:
	.asciz	"two/"
	.size	.L.str.38, 5

	.type	.L.str.39,@object               // @.str.39
.L.str.39:
	.asciz	"two/."
	.size	.L.str.39, 6

	.type	.L.str.40,@object               // @.str.40
.L.str.40:
	.asciz	"/"
	.size	.L.str.40, 2

	.type	.L.str.41,@object               // @.str.41
.L.str.41:
	.asciz	"//tmp/../"
	.size	.L.str.41, 10

	.type	.L.str.42,@object               // @.str.42
.L.str.42:
	.asciz	"way//"
	.size	.L.str.42, 6

	.type	.L.str.43,@object               // @.str.43
.L.str.43:
	.asciz	"none/.."
	.size	.L.str.43, 8

	.type	.L.str.44,@object               // @.str.44
.L.str.44:
	.asciz	"third"
	.size	.L.str.44, 6

	.type	.L.str.45,@object               // @.str.45
.L.str.45:
	.asciz	"exclusive"
	.size	.L.str.45, 10

	.type	.L.str.46,@object               // @.str.46
.L.str.46:
	.asciz	"through"
	.size	.L.str.46, 8

	.type	.L.str.47,@object               // @.str.47
.L.str.47:
	.asciz	"open link itself"
	.size	.L.str.47, 17

	.type	.L.str.48,@object               // @.str.48
.L.str.48:
	.asciz	"open link as folder"
	.size	.L.str.48, 20

	.type	.L.str.49,@object               // @.str.49
.L.str.49:
	.asciz	"mkdir on a link"
	.size	.L.str.49, 16

	.type	.L.str.50,@object               // @.str.50
.L.str.50:
	.asciz	"rmdir a link"
	.size	.L.str.50, 13

	.type	.L.str.51,@object               // @.str.51
.L.str.51:
	.asciz	"rmdir through"
	.size	.L.str.51, 14

	.type	.L.str.52,@object               // @.str.52
.L.str.52:
	.asciz	"unlink through"
	.size	.L.str.52, 15

	.type	.L.str.53,@object               // @.str.53
.L.str.53:
	.asciz	"rename a link"
	.size	.L.str.53, 14

	.type	.L.str.54,@object               // @.str.54
.L.str.54:
	.asciz	"way/moved"
	.size	.L.str.54, 10

	.type	.L.str.55,@object               // @.str.55
.L.str.55:
	.asciz	"dir/moved"
	.size	.L.str.55, 10

	.type	.L.str.56,@object               // @.str.56
.L.str.56:
	.asciz	"hard link to a link"
	.size	.L.str.56, 20

	.type	.L.str.57,@object               // @.str.57
.L.str.57:
	.asciz	"copy"
	.size	.L.str.57, 5

	.type	.L.str.58,@object               // @.str.58
.L.str.58:
	.asciz	"hard link through"
	.size	.L.str.58, 18

	.type	.L.str.59,@object               // @.str.59
.L.str.59:
	.asciz	"real"
	.size	.L.str.59, 5

	.type	.L.str.60,@object               // @.str.60
.L.str.60:
	.asciz	"chdir"
	.size	.L.str.60, 6

	.type	.L.str.61,@object               // @.str.61
.L.str.61:
	.asciz	"."
	.size	.L.str.61, 2

	.type	.L.str.62,@object               // @.str.62
.L.str.62:
	.asciz	"%s %d\n"
	.size	.L.str.62, 7

	.type	.L.str.63,@object               // @.str.63
.L.str.63:
	.asciz	"readlinkat"
	.size	.L.str.63, 11

	.type	.L.str.64,@object               // @.str.64
.L.str.64:
	.asciz	"moved"
	.size	.L.str.64, 6

	.type	.L.str.65,@object               // @.str.65
.L.str.65:
	.asciz	"symlinkat"
	.size	.L.str.65, 10

	.type	.L.str.66,@object               // @.str.66
.L.str.66:
	.asciz	"up"
	.size	.L.str.66, 3

	.type	.L.str.67,@object               // @.str.67
.L.str.67:
	.asciz	"more"
	.size	.L.str.67, 5

	.type	.L.str.68,@object               // @.str.68
.L.str.68:
	.asciz	"inner"
	.size	.L.str.68, 6

	.type	.L.str.69,@object               // @.str.69
.L.str.69:
	.asciz	"../way"
	.size	.L.str.69, 7

	.type	.L.str.70,@object               // @.str.70
.L.str.70:
	.asciz	"../copy"
	.size	.L.str.70, 8

	.type	.L.str.71,@object               // @.str.71
.L.str.71:
	.asciz	"../nowhere"
	.size	.L.str.71, 11

	.type	.L.str.72,@object               // @.str.72
.L.str.72:
	.asciz	"../made"
	.size	.L.str.72, 8

	.type	.L.str.73,@object               // @.str.73
.L.str.73:
	.asciz	"../real"
	.size	.L.str.73, 8

	.type	.L.str.74,@object               // @.str.74
.L.str.74:
	.asciz	"../round"
	.size	.L.str.74, 9

	.type	.L.str.75,@object               // @.str.75
.L.str.75:
	.asciz	"../two"
	.size	.L.str.75, 7

	.type	.L.str.76,@object               // @.str.76
.L.str.76:
	.asciz	"../dir"
	.size	.L.str.76, 7

	.type	.L__const.main.made,@object     // @__const.main.made
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.L__const.main.made:
	.xword	.L.str.67
	.xword	.L.str.64
	.xword	.L.str.66
	.xword	.L.str.68
	.xword	.L.str.69
	.xword	.L.str.70
	.xword	.L.str.71
	.xword	.L.str.72
	.xword	.L.str.73
	.xword	.L.str.74
	.xword	.L.str.75
	.xword	.L.str.76
	.size	.L__const.main.made, 96

	.type	.L.str.77,@object               // @.str.77
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.77:
	.asciz	"w"
	.size	.L.str.77, 2

	.type	.L.str.78,@object               // @.str.78
.L.str.78:
	.asciz	"%s: %ld %s\n"
	.size	.L.str.78, 12

	.type	.L.str.79,@object               // @.str.79
.L.str.79:
	.asciz	"%s: %o, links %d, size %d"
	.size	.L.str.79, 26

	.type	.L.str.80,@object               // @.str.80
.L.str.80:
	.asciz	", leads to %o, same %d\n"
	.size	.L.str.80, 24

	.type	.L.str.82,@object               // @.str.82
.L.str.82:
	.asciz	"r"
	.size	.L.str.82, 2

	.type	.L.str.83,@object               // @.str.83
.L.str.83:
	.asciz	"%s holds \"%s\"\n"
	.size	.L.str.83, 15

	.type	.L.str.84,@object               // @.str.84
.L.str.84:
	.asciz	"%s -> %.*s\n"
	.size	.L.str.84, 12

	.type	.L.str.85,@object               // @.str.85
.L.str.85:
	.asciz	"%s is %s\n"
	.size	.L.str.85, 10

	.type	.Lstr,@object                   // @str
.Lstr:
	.asciz	", leads nowhere"
	.size	.Lstr, 16

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym alphasort64
	.addrsig_sym base

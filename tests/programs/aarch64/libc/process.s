# exit: 21
	.text
	.file	"process.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-80]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 80
	stp	x28, x25, [sp, #16]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 80
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w24, -48
	.cfi_offset w25, -56
	.cfi_offset w28, -64
	.cfi_offset w30, -72
	.cfi_offset w29, -80
	.cfi_remember_state
	sub	sp, sp, #1344
	cmp	w0, #2
	adrp	x22, environ
	b.lt	.LBB0_2
// %bb.1:
	mov	w20, w0
	ldr	x0, [x1, #8]
	mov	x19, x1
	adrp	x1, .L.str
	add	x1, x1, :lo12:.L.str
	bl	strcmp
	cbz	w0, .LBB0_139
.LBB0_2:
	adrp	x8, .L__const.main.words
	add	x8, x8, :lo12:.L__const.main.words
	adrp	x9, .L.str.5
	add	x9, x9, :lo12:.L.str.5
	ldp	q0, q1, [x8]
	adrp	x8, .L.str.2
	add	x8, x8, :lo12:.L.str.2
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	str	x8, [sp, #1024]
	add	x8, sp, #1048
	adrp	x1, .L.str.7
	add	x1, x1, :lo12:.L.str.7
	mov	w2, #1                          // =0x1
	str	xzr, [sp, #1048]
	str	q0, [sp, #1056]
	str	q1, [sp, #1072]
	str	x9, [sp, #1032]
	str	xzr, [sp, #1040]
	str	x8, [x22, :lo12:environ]
	bl	setenv
	adrp	x19, .L.str.8
	add	x19, x19, :lo12:.L.str.8
	mov	w1, #493                        // =0x1ed
	mov	x0, x19
	bl	mkdir
	adrp	x20, .L.str.9
	add	x20, x20, :lo12:.L.str.9
	mov	x1, x19
	mov	x0, x20
	bl	fopen
	mov	x21, x0
	adrp	x0, .L.str.10
	add	x0, x0, :lo12:.L.str.10
	mov	w1, #21                         // =0x15
	mov	w2, #1                          // =0x1
	mov	x3, x21
	bl	fwrite
	mov	x0, x21
	bl	fclose
	mov	x0, x20
	mov	w1, #493                        // =0x1ed
	bl	chmod
	adrp	x20, .L.str.11
	add	x20, x20, :lo12:.L.str.11
	mov	x1, x19
	mov	x0, x20
	bl	fopen
	mov	x21, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	mov	w1, #46                         // =0x2e
	mov	w2, #1                          // =0x1
	mov	x3, x21
	bl	fwrite
	mov	x0, x21
	bl	fclose
	mov	x0, x20
	mov	w1, #493                        // =0x1ed
	bl	chmod
	adrp	x20, .L.str.13
	add	x20, x20, :lo12:.L.str.13
	mov	x1, x19
	mov	x0, x20
	bl	fopen
	mov	x21, x0
	adrp	x0, .L.str.14
	add	x0, x0, :lo12:.L.str.14
	mov	w1, #2                          // =0x2
	mov	w2, #1                          // =0x1
	mov	x3, x21
	bl	fwrite
	mov	x0, x21
	bl	fclose
	mov	x0, x20
	mov	w1, #420                        // =0x1a4
	bl	chmod
	adrp	x20, .L.str.15
	add	x20, x20, :lo12:.L.str.15
	mov	x1, x19
	mov	x0, x20
	bl	fopen
	mov	x21, x0
	adrp	x0, .L.str.16
	add	x0, x0, :lo12:.L.str.16
	mov	w1, #11                         // =0xb
	mov	w2, #1                          // =0x1
	mov	x3, x21
	bl	fwrite
	mov	x0, x21
	bl	fclose
	mov	x0, x20
	mov	w1, #493                        // =0x1ed
	bl	chmod
	adrp	x20, .L.str.17
	add	x20, x20, :lo12:.L.str.17
	mov	x1, x19
	mov	x0, x20
	bl	fopen
	mov	x19, x0
	adrp	x0, .L.str.18
	add	x0, x0, :lo12:.L.str.18
	mov	w1, #20                         // =0x14
	mov	w2, #1                          // =0x1
	mov	x3, x19
	bl	fwrite
	mov	x0, x19
	bl	fclose
	mov	x0, x20
	mov	w1, #493                        // =0x1ed
	bl	chmod
	mov	x0, xzr
	str	wzr, [sp, #256]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_151
// %bb.3:
	add	x1, sp, #256
	mov	w2, wzr
	bl	waitpid
	ldr	w8, [sp, #256]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_5
// %bb.4:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_6
.LBB0_5:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_6:
	adrp	x1, .L.str.20
	add	x1, x1, :lo12:.L.str.20
	bl	printf
	adrp	x21, stdout
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	mov	x0, xzr
	str	wzr, [sp, #256]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_152
// %bb.7:
	add	x1, sp, #256
	mov	w2, wzr
	bl	waitpid
	ldr	w8, [sp, #256]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_9
// %bb.8:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_10
.LBB0_9:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_10:
	adrp	x1, .L.str.21
	add	x1, x1, :lo12:.L.str.21
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	mov	x0, xzr
	str	wzr, [sp, #256]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_153
// %bb.11:
	add	x1, sp, #256
	mov	w2, wzr
	bl	waitpid
	ldr	w8, [sp, #256]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_13
// %bb.12:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_14
.LBB0_13:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_14:
	adrp	x1, .L.str.22
	add	x1, x1, :lo12:.L.str.22
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	mov	x0, xzr
	str	wzr, [sp, #256]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_154
// %bb.15:
	add	x1, sp, #256
	mov	w2, wzr
	bl	waitpid
	ldr	w8, [sp, #256]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_17
// %bb.16:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_18
.LBB0_17:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_18:
	adrp	x1, .L.str.26
	add	x1, x1, :lo12:.L.str.26
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	mov	x0, xzr
	str	wzr, [sp, #256]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_155
// %bb.19:
	add	x1, sp, #256
	mov	w2, wzr
	bl	waitpid
	ldr	w8, [sp, #256]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_21
// %bb.20:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_22
.LBB0_21:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_22:
	adrp	x1, .L.str.28
	add	x1, x1, :lo12:.L.str.28
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	mov	x0, xzr
	str	wzr, [sp, #256]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_156
// %bb.23:
	add	x1, sp, #256
	mov	w2, wzr
	bl	waitpid
	ldr	w8, [sp, #256]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_25
// %bb.24:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_26
.LBB0_25:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_26:
	adrp	x1, .L.str.33
	add	x1, x1, :lo12:.L.str.33
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	mov	x0, xzr
	str	wzr, [sp, #256]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_157
// %bb.27:
	add	x1, sp, #256
	mov	w2, wzr
	bl	waitpid
	ldr	w8, [sp, #256]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_29
// %bb.28:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_30
.LBB0_29:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_30:
	adrp	x1, .L.str.36
	add	x1, x1, :lo12:.L.str.36
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	mov	x0, xzr
	str	wzr, [sp, #256]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_158
// %bb.31:
	add	x1, sp, #256
	mov	w2, wzr
	bl	waitpid
	ldr	w8, [sp, #256]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_33
// %bb.32:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_34
.LBB0_33:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_34:
	adrp	x1, .L.str.38
	add	x1, x1, :lo12:.L.str.38
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	mov	x0, xzr
	str	wzr, [sp, #256]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_159
// %bb.35:
	add	x1, sp, #256
	mov	w2, wzr
	bl	waitpid
	ldr	w8, [sp, #256]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_37
// %bb.36:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_38
.LBB0_37:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_38:
	adrp	x1, .L.str.41
	add	x1, x1, :lo12:.L.str.41
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	mov	x0, xzr
	str	wzr, [sp, #256]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_160
// %bb.39:
	add	x1, sp, #256
	mov	w2, wzr
	bl	waitpid
	ldr	w8, [sp, #256]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_41
// %bb.40:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_42
.LBB0_41:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_42:
	adrp	x1, .L.str.42
	add	x1, x1, :lo12:.L.str.42
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	mov	x0, xzr
	str	wzr, [sp, #256]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_161
// %bb.43:
	add	x1, sp, #256
	mov	w2, wzr
	bl	waitpid
	ldr	w8, [sp, #256]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_45
// %bb.44:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_46
.LBB0_45:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_46:
	adrp	x1, .L.str.43
	add	x1, x1, :lo12:.L.str.43
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	mov	x0, xzr
	str	wzr, [sp, #256]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_162
// %bb.47:
	add	x1, sp, #256
	mov	w2, wzr
	bl	waitpid
	ldr	w8, [sp, #256]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_49
// %bb.48:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_50
.LBB0_49:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_50:
	adrp	x1, .L.str.45
	add	x1, x1, :lo12:.L.str.45
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	mov	x0, xzr
	str	wzr, [sp, #256]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_163
// %bb.51:
	add	x1, sp, #256
	mov	w2, wzr
	bl	waitpid
	ldr	w8, [sp, #256]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_53
// %bb.52:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_54
.LBB0_53:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_54:
	adrp	x1, .L.str.46
	add	x1, x1, :lo12:.L.str.46
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	mov	x0, xzr
	str	wzr, [sp, #256]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_164
// %bb.55:
	add	x1, sp, #256
	mov	w2, wzr
	bl	waitpid
	ldr	w8, [sp, #256]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_57
// %bb.56:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_58
.LBB0_57:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_58:
	adrp	x1, .L.str.47
	add	x1, x1, :lo12:.L.str.47
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	mov	x0, xzr
	str	wzr, [sp, #256]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_165
// %bb.59:
	add	x1, sp, #256
	mov	w2, wzr
	bl	waitpid
	ldr	w8, [sp, #256]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_61
// %bb.60:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_62
.LBB0_61:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_62:
	adrp	x1, .L.str.48
	add	x1, x1, :lo12:.L.str.48
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	mov	x0, xzr
	str	wzr, [sp, #256]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_166
// %bb.63:
	add	x1, sp, #256
	mov	w2, wzr
	bl	waitpid
	ldr	w8, [sp, #256]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_65
// %bb.64:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_66
.LBB0_65:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_66:
	adrp	x1, .L.str.50
	add	x1, x1, :lo12:.L.str.50
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	mov	x0, xzr
	str	wzr, [sp, #256]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_167
// %bb.67:
	add	x1, sp, #256
	mov	w2, wzr
	bl	waitpid
	ldr	w8, [sp, #256]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_69
// %bb.68:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_70
.LBB0_69:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_70:
	adrp	x1, .L.str.51
	add	x1, x1, :lo12:.L.str.51
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	adrp	x1, .L.str.52
	add	x1, x1, :lo12:.L.str.52
	mov	w2, #1                          // =0x1
	bl	setenv
	mov	x0, xzr
	str	wzr, [sp, #256]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_168
// %bb.71:
	add	x1, sp, #256
	mov	w2, wzr
	bl	waitpid
	ldr	w8, [sp, #256]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_73
// %bb.72:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_74
.LBB0_73:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_74:
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	mov	x0, xzr
	str	wzr, [sp, #256]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_169
// %bb.75:
	add	x1, sp, #256
	mov	w2, wzr
	bl	waitpid
	ldr	w8, [sp, #256]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_77
// %bb.76:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_78
.LBB0_77:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_78:
	adrp	x1, .L.str.56
	add	x1, x1, :lo12:.L.str.56
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	adrp	x1, .L.str.7
	add	x1, x1, :lo12:.L.str.7
	mov	w2, #1                          // =0x1
	bl	setenv
	adrp	x0, .L.str.58
	add	x0, x0, :lo12:.L.str.58
	bl	system
	ands	w2, w0, #0x7f
	b.eq	.LBB0_80
// %bb.79:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_81
.LBB0_80:
	ubfx	w2, w0, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_81:
	adrp	x1, .L.str.57
	add	x1, x1, :lo12:.L.str.57
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	adrp	x0, .L.str.59
	add	x0, x0, :lo12:.L.str.59
	bl	system
	ands	w2, w0, #0x7f
	b.eq	.LBB0_83
// %bb.82:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_84
.LBB0_83:
	ubfx	w2, w0, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_84:
	adrp	x1, .L.str.57
	add	x1, x1, :lo12:.L.str.57
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	adrp	x0, .L.str.60
	add	x0, x0, :lo12:.L.str.60
	bl	system
	ands	w2, w0, #0x7f
	b.eq	.LBB0_86
// %bb.85:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_87
.LBB0_86:
	ubfx	w2, w0, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_87:
	adrp	x1, .L.str.57
	add	x1, x1, :lo12:.L.str.57
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	mov	x0, xzr
	bl	system
	cmp	w0, #0
	adrp	x0, .L.str.61
	add	x0, x0, :lo12:.L.str.61
	cset	w1, ne
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	adrp	x0, .L.str.62
	add	x0, x0, :lo12:.L.str.62
	bl	system
	ands	w2, w0, #0x7f
	b.eq	.LBB0_89
// %bb.88:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_90
.LBB0_89:
	ubfx	w2, w0, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_90:
	adrp	x1, .L.str.57
	add	x1, x1, :lo12:.L.str.57
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	adrp	x0, .L.str.63
	add	x0, x0, :lo12:.L.str.63
	adrp	x1, .L.str.64
	add	x1, x1, :lo12:.L.str.64
	bl	popen
	mov	x19, x0
	sub	x0, x29, #256
	mov	w1, #256                        // =0x100
	mov	x2, x19
	bl	fgets
	cbz	x0, .LBB0_93
// %bb.91:
	adrp	x20, .L.str.65
	add	x20, x20, :lo12:.L.str.65
.LBB0_92:                               // =>This Inner Loop Header: Depth=1
	sub	x1, x29, #256
	mov	x0, x20
	bl	printf
	sub	x0, x29, #256
	mov	w1, #256                        // =0x100
	mov	x2, x19
	bl	fgets
	cbnz	x0, .LBB0_92
.LBB0_93:
	mov	x0, x19
	bl	pclose
	ands	w2, w0, #0x7f
	b.eq	.LBB0_95
// %bb.94:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_96
.LBB0_95:
	ubfx	w2, w0, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_96:
	adrp	x1, .L.str.66
	add	x1, x1, :lo12:.L.str.66
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	adrp	x0, .L.str.67
	add	x0, x0, :lo12:.L.str.67
	adrp	x1, .L.str.8
	add	x1, x1, :lo12:.L.str.8
	bl	popen
	mov	x19, x0
	adrp	x0, .L.str.68
	add	x0, x0, :lo12:.L.str.68
	mov	w1, #6                          // =0x6
	mov	w2, #1                          // =0x1
	mov	x3, x19
	bl	fwrite
	mov	x0, x19
	bl	fflush
	mov	x0, x19
	bl	pclose
	ands	w2, w0, #0x7f
	b.eq	.LBB0_98
// %bb.97:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_99
.LBB0_98:
	ubfx	w2, w0, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_99:
	adrp	x1, .L.str.66
	add	x1, x1, :lo12:.L.str.66
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	adrp	x19, .L.str.69
	add	x19, x19, :lo12:.L.str.69
	adrp	x1, .L.str.70
	add	x1, x1, :lo12:.L.str.70
	mov	x0, x19
	bl	popen
	mov	x20, x0
	adrp	x1, .L.str.8
	add	x1, x1, :lo12:.L.str.8
	mov	x0, x19
	bl	popen
	mov	x19, x0
	adrp	x0, .L.str.71
	add	x0, x0, :lo12:.L.str.71
	mov	w1, #6                          // =0x6
	mov	w2, #1                          // =0x1
	mov	x3, x20
	bl	fwrite
	mov	x0, x20
	bl	pclose
	ands	w2, w0, #0x7f
	b.eq	.LBB0_101
// %bb.100:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_102
.LBB0_101:
	ubfx	w2, w0, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_102:
	adrp	x1, .L.str.72
	add	x1, x1, :lo12:.L.str.72
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	adrp	x0, .L.str.73
	add	x0, x0, :lo12:.L.str.73
	mov	w1, #7                          // =0x7
	mov	w2, #1                          // =0x1
	mov	x3, x19
	bl	fwrite
	mov	x0, x19
	bl	pclose
	ands	w2, w0, #0x7f
	b.eq	.LBB0_104
// %bb.103:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_105
.LBB0_104:
	ubfx	w2, w0, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_105:
	adrp	x1, .L.str.74
	add	x1, x1, :lo12:.L.str.74
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	bl	__errno_location
	adrp	x19, .L.str.75
	add	x19, x19, :lo12:.L.str.75
	str	wzr, [x0]
	adrp	x1, .L.str.76
	add	x1, x1, :lo12:.L.str.76
	mov	x0, x19
	bl	popen
	cmp	x0, #0
	cset	w20, ne
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.77
	add	x0, x0, :lo12:.L.str.77
	mov	w1, w20
	bl	printf
	bl	__errno_location
	str	wzr, [x0]
	adrp	x1, .L.str.44
	add	x1, x1, :lo12:.L.str.44
	mov	x0, x19
	bl	popen
	cmp	x0, #0
	cset	w19, ne
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.78
	add	x0, x0, :lo12:.L.str.78
	mov	w1, w19
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	adrp	x0, .L.str.79
	add	x0, x0, :lo12:.L.str.79
	adrp	x1, .L.str.64
	add	x1, x1, :lo12:.L.str.64
	bl	popen
	mov	x19, x0
	sub	x0, x29, #256
	mov	w1, #9                          // =0x9
	mov	x2, x19
	bl	fgets
	adrp	x0, .L.str.80
	add	x0, x0, :lo12:.L.str.80
	sub	x1, x29, #256
	bl	printf
	mov	x0, x19
	bl	pclose
	ands	w2, w0, #0x7f
	b.eq	.LBB0_107
// %bb.106:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_108
.LBB0_107:
	ubfx	w2, w0, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_108:
	adrp	x1, .L.str.66
	add	x1, x1, :lo12:.L.str.66
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	mov	w8, #5                          // =0x5
	add	x0, sp, #768
	str	w8, [sp, #252]
	bl	posix_spawn_file_actions_init
	adrp	x2, .L.str.81
	add	x2, x2, :lo12:.L.str.81
	add	x0, sp, #768
	mov	w1, #1                          // =0x1
	mov	w3, #577                        // =0x241
	mov	w4, #420                        // =0x1a4
	bl	posix_spawn_file_actions_addopen
	add	x0, sp, #768
	mov	w1, #1                          // =0x1
	mov	w2, #2                          // =0x2
	bl	posix_spawn_file_actions_adddup2
	adrp	x8, .L__const.main.sh
	add	x8, x8, :lo12:.L__const.main.sh
	ldr	x5, [x22, :lo12:environ]
	ldp	q0, q1, [x8]
	adrp	x1, .L.str.85
	add	x1, x1, :lo12:.L.str.85
	add	x0, sp, #252
	add	x2, sp, #768
	add	x4, sp, #80
	mov	x3, xzr
	stp	q0, q1, [sp, #80]
	bl	posix_spawn
	ldr	w8, [sp, #252]
	mov	w19, w0
	add	x1, sp, #248
	mov	w2, wzr
	mov	w0, w8
	bl	waitpid
	adrp	x0, .L.str.86
	add	x0, x0, :lo12:.L.str.86
	mov	w1, w19
	bl	printf
	ldr	w8, [sp, #248]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_110
// %bb.109:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_111
.LBB0_110:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_111:
	adrp	x1, .L.str.87
	add	x1, x1, :lo12:.L.str.87
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	adrp	x0, .L.str.88
	add	x0, x0, :lo12:.L.str.88
	bl	system
	add	x0, sp, #768
	bl	posix_spawn_file_actions_destroy
	add	x0, sp, #768
	bl	posix_spawn_file_actions_init
	adrp	x1, .L.str.8
	add	x1, x1, :lo12:.L.str.8
	add	x0, sp, #768
	bl	posix_spawn_file_actions_addchdir_np
	adrp	x8, .L__const.main.cat
	add	x8, x8, :lo12:.L__const.main.cat
	ldr	x5, [x22, :lo12:environ]
	ldr	q0, [x8]
	ldr	x8, [x8, #16]
	adrp	x1, .L.str.69
	add	x1, x1, :lo12:.L.str.69
	add	x0, sp, #252
	add	x2, sp, #768
	add	x4, sp, #48
	mov	x3, xzr
	str	q0, [sp, #48]
	str	x8, [sp, #64]
	bl	posix_spawnp
	ldr	w8, [sp, #252]
	mov	w19, w0
	add	x1, sp, #248
	mov	w2, wzr
	mov	w0, w8
	bl	waitpid
	adrp	x0, .L.str.89
	add	x0, x0, :lo12:.L.str.89
	mov	w1, w19
	bl	printf
	ldr	w8, [sp, #248]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_113
// %bb.112:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_114
.LBB0_113:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_114:
	adrp	x1, .L.str.87
	add	x1, x1, :lo12:.L.str.87
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	adrp	x2, .L.str.90
	add	x2, x2, :lo12:.L.str.90
	add	x0, sp, #768
	mov	w1, wzr
	mov	w3, wzr
	mov	w4, wzr
	bl	posix_spawn_file_actions_addopen
	ldr	x5, [x22, :lo12:environ]
	mov	w8, #5                          // =0x5
	adrp	x1, .L.str.69
	add	x1, x1, :lo12:.L.str.69
	add	x0, sp, #252
	add	x2, sp, #768
	add	x4, sp, #48
	mov	x3, xzr
	str	w8, [sp, #252]
	bl	posix_spawnp
	mov	w1, w0
	adrp	x0, .L.str.91
	add	x0, x0, :lo12:.L.str.91
	bl	printf
	ldr	w1, [sp, #252]
	adrp	x0, .L.str.92
	add	x0, x0, :lo12:.L.str.92
	bl	printf
	add	x0, sp, #768
	bl	posix_spawn_file_actions_destroy
	adrp	x1, .L.str.94
	add	x1, x1, :lo12:.L.str.94
	add	x0, sp, #252
	add	x4, sp, #1056
	mov	x2, xzr
	mov	x3, xzr
	mov	x5, xzr
	bl	posix_spawn
	mov	w19, w0
	adrp	x1, .L.str.13
	add	x1, x1, :lo12:.L.str.13
	add	x0, sp, #252
	add	x4, sp, #1056
	mov	x2, xzr
	mov	x3, xzr
	mov	x5, xzr
	bl	posix_spawnp
	mov	w2, w0
	adrp	x0, .L.str.93
	add	x0, x0, :lo12:.L.str.93
	mov	w1, w19
	bl	printf
	adrp	x1, .L.str.9
	add	x1, x1, :lo12:.L.str.9
	add	x0, sp, #252
	add	x4, sp, #1056
	mov	x2, xzr
	mov	x3, xzr
	mov	x5, xzr
	bl	posix_spawnp
	mov	w1, w0
	adrp	x0, .L.str.95
	add	x0, x0, :lo12:.L.str.95
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	add	x0, sp, #256
	bl	posix_spawnattr_init
	add	x0, sp, #120
	bl	sigemptyset
	add	x0, sp, #120
	mov	w1, #10                         // =0xa
	bl	sigaddset
	add	x0, sp, #256
	add	x1, sp, #120
	bl	posix_spawnattr_setsigmask
	add	x0, sp, #256
	mov	w1, #8                          // =0x8
	bl	posix_spawnattr_setflags
	mov	w0, #10                         // =0xa
	mov	w1, #1                          // =0x1
	bl	signal
	adrp	x1, .L.str.1
	add	x1, x1, :lo12:.L.str.1
	add	x0, sp, #252
	add	x3, sp, #256
	add	x4, sp, #1056
	add	x5, sp, #1024
	mov	x2, xzr
	bl	posix_spawn
	ldr	w0, [sp, #252]
	add	x1, sp, #248
	mov	w2, wzr
	bl	waitpid
	ldr	w8, [sp, #248]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_116
// %bb.115:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_117
.LBB0_116:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_117:
	adrp	x1, .L.str.96
	add	x1, x1, :lo12:.L.str.96
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	add	x0, sp, #256
	add	x1, sp, #120
	bl	posix_spawnattr_setsigdefault
	add	x0, sp, #256
	mov	w1, #12                         // =0xc
	bl	posix_spawnattr_setflags
	adrp	x1, .L.str.1
	add	x1, x1, :lo12:.L.str.1
	add	x0, sp, #252
	add	x3, sp, #256
	add	x4, sp, #1056
	add	x5, sp, #1024
	mov	x2, xzr
	bl	posix_spawn
	ldr	w0, [sp, #252]
	add	x1, sp, #248
	mov	w2, wzr
	bl	waitpid
	ldr	w8, [sp, #248]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_119
// %bb.118:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_120
.LBB0_119:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_120:
	adrp	x1, .L.str.97
	add	x1, x1, :lo12:.L.str.97
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	add	x0, sp, #120
	bl	sigemptyset
	add	x0, sp, #120
	mov	w1, #12                         // =0xc
	bl	sigaddset
	add	x1, sp, #120
	mov	w0, wzr
	mov	x2, xzr
	bl	sigprocmask
	mov	x0, xzr
	str	wzr, [sp]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_151
// %bb.121:
	mov	x1, sp
	mov	w2, wzr
	bl	waitpid
	ldr	w8, [sp]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_123
// %bb.122:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_124
.LBB0_123:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_124:
	adrp	x1, .L.str.20
	add	x1, x1, :lo12:.L.str.20
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	add	x1, sp, #120
	mov	w0, #1                          // =0x1
	mov	x2, xzr
	bl	sigprocmask
	mov	w0, #10                         // =0xa
	mov	x1, xzr
	bl	signal
	adrp	x0, .L.str.13
	add	x0, x0, :lo12:.L.str.13
	mov	w1, wzr
	bl	open
	mov	w1, #9                          // =0x9
	bl	dup2
	mov	x0, xzr
	str	wzr, [sp]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_151
// %bb.125:
	mov	x1, sp
	mov	w2, wzr
	bl	waitpid
	ldr	w8, [sp]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_127
// %bb.126:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_128
.LBB0_127:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_128:
	adrp	x1, .L.str.20
	add	x1, x1, :lo12:.L.str.20
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	mov	w0, #9                          // =0x9
	mov	w1, #2                          // =0x2
	mov	w2, #1                          // =0x1
	bl	fcntl
	mov	w0, #9                          // =0x9
	mov	w1, #1                          // =0x1
	bl	fcntl
	mov	w1, w0
	adrp	x0, .L.str.98
	add	x0, x0, :lo12:.L.str.98
	bl	printf
	mov	x0, xzr
	str	wzr, [sp]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_151
// %bb.129:
	mov	x1, sp
	mov	w2, wzr
	bl	waitpid
	ldr	w8, [sp]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_131
// %bb.130:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_132
.LBB0_131:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_132:
	adrp	x1, .L.str.20
	add	x1, x1, :lo12:.L.str.20
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	adrp	x8, .L__const.main.more
	add	x8, x8, :lo12:.L__const.main.more
	add	x0, sp, #40
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	bl	pipe
	bl	fork
	mov	w8, w0
	ldr	w0, [sp, #44]
	str	w8, [sp, #252]
	cbz	w8, .LBB0_171
// %bb.133:
	bl	close
	ldr	w0, [sp, #40]
	sub	x1, x29, #256
	mov	w2, #5                          // =0x5
	bl	read
	ldr	w0, [sp, #40]
	bl	close
	ldr	w0, [sp, #252]
	add	x1, sp, #248
	mov	w2, wzr
	bl	waitpid
	ldr	w8, [sp, #248]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_135
// %bb.134:
	adrp	x0, .L.str.119
	add	x0, x0, :lo12:.L.str.119
	b	.LBB0_136
.LBB0_135:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.118
	add	x0, x0, :lo12:.L.str.118
.LBB0_136:
	adrp	x1, .L.str.100
	add	x1, x1, :lo12:.L.str.100
	bl	printf
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	adrp	x0, .Lstr
	add	x0, x0, :lo12:.Lstr
	bl	puts
	ldr	x0, [x21, :lo12:stdout]
	bl	fflush
	adrp	x0, .L.str.85
	add	x0, x0, :lo12:.L.str.85
	adrp	x1, .L.str.82
	add	x1, x1, :lo12:.L.str.82
	adrp	x2, .L.str.83
	add	x2, x2, :lo12:.L.str.83
	adrp	x3, .L.str.102
	add	x3, x3, :lo12:.L.str.102
	adrp	x4, .L.str.75
	add	x4, x4, :lo12:.L.str.75
	adrp	x5, .L.str.103
	add	x5, x5, :lo12:.L.str.103
	mov	x6, xzr
	bl	execl
.LBB0_137:
	mov	w0, wzr
.LBB0_138:
	add	sp, sp, #1344
	.cfi_def_cfa wsp, 80
	ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
	ldp	x28, x25, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #80             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w24
	.cfi_restore w25
	.cfi_restore w28
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB0_139:
	.cfi_restore_state
	movi	v0.2d, #0000000000000000
	add	x2, sp, #256
	mov	x1, xzr
	stp	q0, q0, [sp, #256]
	stp	q0, q0, [sp, #288]
	stp	q0, q0, [sp, #320]
	stp	q0, q0, [sp, #352]
	bl	sigprocmask
	adrp	x0, .L.str.104
	add	x0, x0, :lo12:.L.str.104
	mov	w1, w20
	bl	printf
	mov	w8, w20
	add	x24, x19, #8
	adrp	x21, .L.str.105
	add	x21, x21, :lo12:.L.str.105
	sub	x23, x8, #1
.LBB0_140:                              // =>This Inner Loop Header: Depth=1
	ldr	x1, [x24], #8
	mov	x0, x21
	bl	printf
	subs	x23, x23, #1
	b.ne	.LBB0_140
// %bb.141:
	adrp	x0, .L.str.106
	add	x0, x0, :lo12:.L.str.106
	bl	getenv
	ldr	x8, [x22, :lo12:environ]
	mov	w21, #-1                        // =0xffffffff
.LBB0_142:                              // =>This Inner Loop Header: Depth=1
	ldr	x9, [x8], #8
	add	w21, w21, #1
	cbnz	x9, .LBB0_142
// %bb.143:
	cmp	x0, #0
	adrp	x8, .L.str.108
	add	x8, x8, :lo12:.L.str.108
	csel	x22, x8, x0, eq
	add	x0, sp, #256
	mov	w1, #10                         // =0xa
	bl	sigismember
	adrp	x24, .L.str.109
	add	x24, x24, :lo12:.L.str.109
	cmp	w0, #0
	adrp	x25, .L.str.110
	add	x25, x25, :lo12:.L.str.110
	add	x0, sp, #256
	mov	w1, #12                         // =0xc
	csel	x23, x25, x24, eq
	bl	sigismember
	cmp	w0, #0
	adrp	x0, .L.str.107
	add	x0, x0, :lo12:.L.str.107
	csel	x4, x25, x24, eq
	mov	x1, x22
	mov	w2, w21
	mov	x3, x23
	bl	printf
	mov	w0, #10                         // =0xa
	mov	x1, xzr
	bl	signal
	adrp	x8, .L.str.113
	add	x8, x8, :lo12:.L.str.113
	cmp	x0, #1
	adrp	x9, .L.str.112
	add	x9, x9, :lo12:.L.str.112
	csel	x21, x9, x8, eq
	bl	getpid
	adrp	x8, .L.str.115
	add	x8, x8, :lo12:.L.str.115
	cmp	w0, #1
	adrp	x9, .L.str.114
	add	x9, x9, :lo12:.L.str.114
	mov	w0, #9                          // =0x9
	mov	w1, #1                          // =0x1
	csel	x22, x9, x8, gt
	bl	fcntl
	cmp	w0, #0
	adrp	x8, .L.str.116
	add	x8, x8, :lo12:.L.str.116
	csel	x3, x8, x25, lt
	adrp	x0, .L.str.111
	add	x0, x0, :lo12:.L.str.111
	mov	x1, x21
	mov	x2, x22
	bl	printf
	adrp	x8, stdout
	ldr	x0, [x8, :lo12:stdout]
	bl	fflush
	cmp	w20, #2
	b.eq	.LBB0_137
// %bb.144:
	ldr	x20, [x19, #16]
	adrp	x1, .L.str.27
	add	x1, x1, :lo12:.L.str.27
	mov	x0, x20
	bl	strcmp
	cbnz	w0, .LBB0_146
// %bb.145:
	mov	w0, #11                         // =0xb
	bl	raise
	ldr	x20, [x19, #16]
.LBB0_146:
	adrp	x1, .L.str.99
	add	x1, x1, :lo12:.L.str.99
	mov	x0, x20
	bl	strcmp
	cbz	w0, .LBB0_148
// %bb.147:
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	mov	x0, x20
	bl	strcmp
	mov	w8, #7                          // =0x7
	cmp	w0, #0
	csel	w0, w8, wzr, eq
	b	.LBB0_138
.LBB0_148:
	adrp	x19, .L.str.117
	add	x19, x19, :lo12:.L.str.117
.LBB0_149:                              // =>This Inner Loop Header: Depth=1
	mov	w0, #1                          // =0x1
	mov	x1, x19
	mov	w2, #5                          // =0x5
	bl	write
	tbz	x0, #63, .LBB0_149
// %bb.150:
	mov	w0, #77                         // =0x4d
	b	.LBB0_138
.LBB0_151:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	add	x1, sp, #1056
	bl	execv
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	adrp	x1, .L.str.20
	add	x1, x1, :lo12:.L.str.20
	b	.LBB0_170
.LBB0_152:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	add	x1, sp, #1056
	add	x2, sp, #1024
	bl	execve
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	adrp	x1, .L.str.21
	add	x1, x1, :lo12:.L.str.21
	b	.LBB0_170
.LBB0_153:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	add	x1, sp, #1056
	mov	x2, xzr
	bl	execve
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	adrp	x1, .L.str.22
	add	x1, x1, :lo12:.L.str.22
	b	.LBB0_170
.LBB0_154:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	adrp	x2, .L.str
	add	x2, x2, :lo12:.L.str
	adrp	x3, .L.str.23
	add	x3, x3, :lo12:.L.str.23
	adrp	x4, .L.str.24
	add	x4, x4, :lo12:.L.str.24
	adrp	x5, .L.str.25
	add	x5, x5, :lo12:.L.str.25
	mov	x6, xzr
	bl	execl
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	adrp	x1, .L.str.26
	add	x1, x1, :lo12:.L.str.26
	b	.LBB0_170
.LBB0_155:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	adrp	x2, .L.str
	add	x2, x2, :lo12:.L.str
	adrp	x3, .L.str.27
	add	x3, x3, :lo12:.L.str.27
	add	x5, sp, #1024
	mov	x4, xzr
	bl	execle
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	adrp	x1, .L.str.28
	add	x1, x1, :lo12:.L.str.28
	b	.LBB0_170
.LBB0_156:
	adrp	x0, .L.str.29
	add	x0, x0, :lo12:.L.str.29
	adrp	x1, .L.str.30
	add	x1, x1, :lo12:.L.str.30
	adrp	x2, .L.str.31
	add	x2, x2, :lo12:.L.str.31
	adrp	x3, .L.str.32
	add	x3, x3, :lo12:.L.str.32
	mov	x4, xzr
	bl	execl
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	adrp	x1, .L.str.33
	add	x1, x1, :lo12:.L.str.33
	b	.LBB0_170
.LBB0_157:
	adrp	x0, .L.str.30
	add	x0, x0, :lo12:.L.str.30
	adrp	x2, .L.str.34
	add	x2, x2, :lo12:.L.str.34
	adrp	x3, .L.str.35
	add	x3, x3, :lo12:.L.str.35
	mov	x1, x0
	mov	x4, xzr
	bl	execlp
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	adrp	x1, .L.str.36
	add	x1, x1, :lo12:.L.str.36
	b	.LBB0_170
.LBB0_158:
	adrp	x0, .L.str.37
	add	x0, x0, :lo12:.L.str.37
	mov	x2, xzr
	mov	x1, x0
	bl	execlp
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	adrp	x1, .L.str.38
	add	x1, x1, :lo12:.L.str.38
	b	.LBB0_170
.LBB0_159:
	adrp	x0, .L.str.9
	add	x0, x0, :lo12:.L.str.9
	adrp	x1, .L.str.39
	add	x1, x1, :lo12:.L.str.39
	adrp	x2, .L.str.40
	add	x2, x2, :lo12:.L.str.40
	mov	x3, xzr
	bl	execl
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	adrp	x1, .L.str.41
	add	x1, x1, :lo12:.L.str.41
	b	.LBB0_170
.LBB0_160:
	adrp	x0, .L.str.9
	add	x0, x0, :lo12:.L.str.9
	adrp	x1, .L.str.39
	add	x1, x1, :lo12:.L.str.39
	adrp	x2, .L.str.40
	add	x2, x2, :lo12:.L.str.40
	mov	x3, xzr
	bl	execlp
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	adrp	x1, .L.str.42
	add	x1, x1, :lo12:.L.str.42
	b	.LBB0_170
.LBB0_161:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.39
	add	x1, x1, :lo12:.L.str.39
	adrp	x2, .L.str.40
	add	x2, x2, :lo12:.L.str.40
	mov	x3, xzr
	bl	execl
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	adrp	x1, .L.str.43
	add	x1, x1, :lo12:.L.str.43
	b	.LBB0_170
.LBB0_162:
	adrp	x0, .L.str.17
	add	x0, x0, :lo12:.L.str.17
	adrp	x1, .L.str.39
	add	x1, x1, :lo12:.L.str.39
	adrp	x2, .L.str.40
	add	x2, x2, :lo12:.L.str.40
	adrp	x3, .L.str.44
	add	x3, x3, :lo12:.L.str.44
	mov	x4, xzr
	bl	execl
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	adrp	x1, .L.str.45
	add	x1, x1, :lo12:.L.str.45
	b	.LBB0_170
.LBB0_163:
	adrp	x0, .L.str.15
	add	x0, x0, :lo12:.L.str.15
	adrp	x1, .L.str.39
	add	x1, x1, :lo12:.L.str.39
	mov	x2, xzr
	bl	execl
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	adrp	x1, .L.str.46
	add	x1, x1, :lo12:.L.str.46
	b	.LBB0_170
.LBB0_164:
	adrp	x0, .L.str.13
	add	x0, x0, :lo12:.L.str.13
	adrp	x1, .L.str.39
	add	x1, x1, :lo12:.L.str.39
	mov	x2, xzr
	bl	execl
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	adrp	x1, .L.str.47
	add	x1, x1, :lo12:.L.str.47
	b	.LBB0_170
.LBB0_165:
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	adrp	x1, .L.str.39
	add	x1, x1, :lo12:.L.str.39
	mov	x2, xzr
	bl	execl
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	adrp	x1, .L.str.48
	add	x1, x1, :lo12:.L.str.48
	b	.LBB0_170
.LBB0_166:
	adrp	x0, .L.str.49
	add	x0, x0, :lo12:.L.str.49
	adrp	x1, .L.str.39
	add	x1, x1, :lo12:.L.str.39
	mov	x2, xzr
	bl	execl
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	adrp	x1, .L.str.50
	add	x1, x1, :lo12:.L.str.50
	b	.LBB0_170
.LBB0_167:
	adrp	x0, .L.str.24
	add	x0, x0, :lo12:.L.str.24
	add	x1, sp, #1056
	bl	execvp
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	adrp	x1, .L.str.51
	add	x1, x1, :lo12:.L.str.51
	b	.LBB0_170
.LBB0_168:
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.39
	add	x1, x1, :lo12:.L.str.39
	adrp	x2, .L.str.40
	add	x2, x2, :lo12:.L.str.40
	mov	x3, xzr
	bl	execlp
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	b	.LBB0_170
.LBB0_169:
	adrp	x0, .L.str.55
	add	x0, x0, :lo12:.L.str.55
	adrp	x1, .L.str.39
	add	x1, x1, :lo12:.L.str.39
	adrp	x2, .L.str.40
	add	x2, x2, :lo12:.L.str.40
	mov	x3, xzr
	bl	execlp
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	adrp	x1, .L.str.56
	add	x1, x1, :lo12:.L.str.56
.LBB0_170:
	bl	printf
	mov	x0, xzr
	bl	fflush
	mov	w0, #9                          // =0x9
	bl	_exit
.LBB0_171:
	mov	w1, #1                          // =0x1
	bl	dup2
	ldr	w0, [sp, #40]
	bl	close
	ldr	w0, [sp, #44]
	bl	close
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	mov	x1, sp
	bl	execv
	mov	w0, #1                          // =0x1
	bl	_exit
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"again"
	.size	.L.str, 6

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"/proc/self/exe"
	.size	.L.str.1, 15

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"PATH=/bin:/usr/bin"
	.size	.L.str.2, 19

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"me"
	.size	.L.str.3, 3

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"seven"
	.size	.L.str.4, 6

	.type	.L__const.main.words,@object    // @__const.main.words
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.L__const.main.words:
	.xword	.L.str.3
	.xword	.L.str
	.xword	.L.str.4
	.xword	0
	.size	.L__const.main.words, 32

	.type	.L.str.5,@object                // @.str.5
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.5:
	.asciz	"X=1"
	.size	.L.str.5, 4

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"PATH"
	.size	.L.str.6, 5

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"/bin:/usr/bin"
	.size	.L.str.7, 14

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"w"
	.size	.L.str.8, 2

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"w/script"
	.size	.L.str.9, 9

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"echo script $0 $1 $#\n"
	.size	.L.str.10, 22

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"w/named"
	.size	.L.str.11, 8

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"#!/bin/sh -e\necho named $0 $1; false; echo no\n"
	.size	.L.str.12, 47

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"w/plain"
	.size	.L.str.13, 8

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"x\n"
	.size	.L.str.14, 3

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"w/bad"
	.size	.L.str.15, 6

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"#!/none/sh\n"
	.size	.L.str.16, 12

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"w/args"
	.size	.L.str.17, 7

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"#!/bin/echo one two\n"
	.size	.L.str.18, 21

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"%s failed: %s\n"
	.size	.L.str.19, 15

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"execv(self, words)"
	.size	.L.str.20, 19

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"execve(self, words, some)"
	.size	.L.str.21, 26

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"execve(self, words, 0)"
	.size	.L.str.22, 23

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"a b"
	.size	.L.str.23, 4

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.zero	1
	.size	.L.str.24, 1

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"c"
	.size	.L.str.25, 2

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	"execl(self, \"me\", \"again\", \"a b\", \"\", \"c\", (char *)0)"
	.size	.L.str.26, 54

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"crash"
	.size	.L.str.27, 6

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"execle(self, \"me\", \"again\", \"crash\", (char *)0, some)"
	.size	.L.str.28, 54

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"/bin/echo"
	.size	.L.str.29, 10

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"echo"
	.size	.L.str.30, 5

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	"hello"
	.size	.L.str.31, 6

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	"there"
	.size	.L.str.32, 6

	.type	.L.str.33,@object               // @.str.33
.L.str.33:
	.asciz	"execl(\"/bin/echo\", \"echo\", \"hello\", \"there\", (char *)0)"
	.size	.L.str.33, 56

	.type	.L.str.34,@object               // @.str.34
.L.str.34:
	.asciz	"by"
	.size	.L.str.34, 3

	.type	.L.str.35,@object               // @.str.35
.L.str.35:
	.asciz	"path"
	.size	.L.str.35, 5

	.type	.L.str.36,@object               // @.str.36
.L.str.36:
	.asciz	"execlp(\"echo\", \"echo\", \"by\", \"path\", (char *)0)"
	.size	.L.str.36, 48

	.type	.L.str.37,@object               // @.str.37
.L.str.37:
	.asciz	"nothing"
	.size	.L.str.37, 8

	.type	.L.str.38,@object               // @.str.38
.L.str.38:
	.asciz	"execlp(\"nothing\", \"nothing\", (char *)0)"
	.size	.L.str.38, 40

	.type	.L.str.39,@object               // @.str.39
.L.str.39:
	.asciz	"s"
	.size	.L.str.39, 2

	.type	.L.str.40,@object               // @.str.40
.L.str.40:
	.asciz	"p"
	.size	.L.str.40, 2

	.type	.L.str.41,@object               // @.str.41
.L.str.41:
	.asciz	"execl(\"w/script\", \"s\", \"p\", (char *)0)"
	.size	.L.str.41, 39

	.type	.L.str.42,@object               // @.str.42
.L.str.42:
	.asciz	"execlp(\"w/script\", \"s\", \"p\", (char *)0)"
	.size	.L.str.42, 40

	.type	.L.str.43,@object               // @.str.43
.L.str.43:
	.asciz	"execl(\"w/named\", \"s\", \"p\", (char *)0)"
	.size	.L.str.43, 38

	.type	.L.str.44,@object               // @.str.44
.L.str.44:
	.asciz	"q"
	.size	.L.str.44, 2

	.type	.L.str.45,@object               // @.str.45
.L.str.45:
	.asciz	"execl(\"w/args\", \"s\", \"p\", \"q\", (char *)0)"
	.size	.L.str.45, 42

	.type	.L.str.46,@object               // @.str.46
.L.str.46:
	.asciz	"execl(\"w/bad\", \"s\", (char *)0)"
	.size	.L.str.46, 31

	.type	.L.str.47,@object               // @.str.47
.L.str.47:
	.asciz	"execl(\"w/plain\", \"s\", (char *)0)"
	.size	.L.str.47, 33

	.type	.L.str.48,@object               // @.str.48
.L.str.48:
	.asciz	"execl(\"w\", \"s\", (char *)0)"
	.size	.L.str.48, 27

	.type	.L.str.49,@object               // @.str.49
.L.str.49:
	.asciz	"w/script/x"
	.size	.L.str.49, 11

	.type	.L.str.50,@object               // @.str.50
.L.str.50:
	.asciz	"execl(\"w/script/x\", \"s\", (char *)0)"
	.size	.L.str.50, 36

	.type	.L.str.51,@object               // @.str.51
.L.str.51:
	.asciz	"execvp(\"\", words)"
	.size	.L.str.51, 18

	.type	.L.str.52,@object               // @.str.52
.L.str.52:
	.asciz	"/none:w:/bin"
	.size	.L.str.52, 13

	.type	.L.str.53,@object               // @.str.53
.L.str.53:
	.asciz	"script"
	.size	.L.str.53, 7

	.type	.L.str.54,@object               // @.str.54
.L.str.54:
	.asciz	"execlp(\"script\", \"s\", \"p\", (char *)0)"
	.size	.L.str.54, 38

	.type	.L.str.55,@object               // @.str.55
.L.str.55:
	.asciz	"plain"
	.size	.L.str.55, 6

	.type	.L.str.56,@object               // @.str.56
.L.str.56:
	.asciz	"execlp(\"plain\", \"s\", \"p\", (char *)0)"
	.size	.L.str.56, 37

	.type	.L.str.57,@object               // @.str.57
.L.str.57:
	.asciz	"system"
	.size	.L.str.57, 7

	.type	.L.str.58,@object               // @.str.58
.L.str.58:
	.asciz	"echo from the shell; exit 4"
	.size	.L.str.58, 28

	.type	.L.str.59,@object               // @.str.59
.L.str.59:
	.asciz	"kill -9 $$"
	.size	.L.str.59, 11

	.type	.L.str.60,@object               // @.str.60
.L.str.60:
	.asciz	"nothing 2>/dev/null"
	.size	.L.str.60, 20

	.type	.L.str.61,@object               // @.str.61
.L.str.61:
	.asciz	"system(0) = %d\n"
	.size	.L.str.61, 16

	.type	.L.str.62,@object               // @.str.62
.L.str.62:
	.asciz	"X=5 /proc/self/exe again >/dev/null 2>&1; echo a > w/a; cat w/a; rm w/a; ls w"
	.size	.L.str.62, 78

	.type	.L.str.63,@object               // @.str.63
.L.str.63:
	.asciz	"echo one; echo two; exit 3"
	.size	.L.str.63, 27

	.type	.L.str.64,@object               // @.str.64
.L.str.64:
	.asciz	"r"
	.size	.L.str.64, 2

	.type	.L.str.65,@object               // @.str.65
.L.str.65:
	.asciz	"read %s"
	.size	.L.str.65, 8

	.type	.L.str.66,@object               // @.str.66
.L.str.66:
	.asciz	"pclose"
	.size	.L.str.66, 7

	.type	.L.str.67,@object               // @.str.67
.L.str.67:
	.asciz	"sort; exit 2"
	.size	.L.str.67, 13

	.type	.L.str.68,@object               // @.str.68
.L.str.68:
	.asciz	"c\na\nb\n"
	.size	.L.str.68, 7

	.type	.L.str.69,@object               // @.str.69
.L.str.69:
	.asciz	"cat"
	.size	.L.str.69, 4

	.type	.L.str.70,@object               // @.str.70
.L.str.70:
	.asciz	"we"
	.size	.L.str.70, 3

	.type	.L.str.71,@object               // @.str.71
.L.str.71:
	.asciz	"first\n"
	.size	.L.str.71, 7

	.type	.L.str.72,@object               // @.str.72
.L.str.72:
	.asciz	"pclose f"
	.size	.L.str.72, 9

	.type	.L.str.73,@object               // @.str.73
.L.str.73:
	.asciz	"second\n"
	.size	.L.str.73, 8

	.type	.L.str.74,@object               // @.str.74
.L.str.74:
	.asciz	"pclose g"
	.size	.L.str.74, 9

	.type	.L.str.75,@object               // @.str.75
.L.str.75:
	.asciz	"x"
	.size	.L.str.75, 2

	.type	.L.str.76,@object               // @.str.76
.L.str.76:
	.asciz	"rw"
	.size	.L.str.76, 3

	.type	.L.str.77,@object               // @.str.77
.L.str.77:
	.asciz	"popen rw: %d %d\n"
	.size	.L.str.77, 17

	.type	.L.str.78,@object               // @.str.78
.L.str.78:
	.asciz	"popen q: %d %d\n"
	.size	.L.str.78, 16

	.type	.L.str.79,@object               // @.str.79
.L.str.79:
	.asciz	"while :; do echo y; done"
	.size	.L.str.79, 25

	.type	.L.str.80,@object               // @.str.80
.L.str.80:
	.asciz	"got %s"
	.size	.L.str.80, 7

	.type	.L.str.81,@object               // @.str.81
.L.str.81:
	.asciz	"w/out"
	.size	.L.str.81, 6

	.type	.L.str.82,@object               // @.str.82
.L.str.82:
	.asciz	"sh"
	.size	.L.str.82, 3

	.type	.L.str.83,@object               // @.str.83
.L.str.83:
	.asciz	"-c"
	.size	.L.str.83, 3

	.type	.L.str.84,@object               // @.str.84
.L.str.84:
	.asciz	"echo to a file; echo and err >&2; exit 6"
	.size	.L.str.84, 41

	.type	.L__const.main.sh,@object       // @__const.main.sh
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.L__const.main.sh:
	.xword	.L.str.82
	.xword	.L.str.83
	.xword	.L.str.84
	.xword	0
	.size	.L__const.main.sh, 32

	.type	.L.str.85,@object               // @.str.85
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.85:
	.asciz	"/bin/sh"
	.size	.L.str.85, 8

	.type	.L.str.86,@object               // @.str.86
.L.str.86:
	.asciz	"spawn %d\n"
	.size	.L.str.86, 10

	.type	.L.str.87,@object               // @.str.87
.L.str.87:
	.asciz	"spawned"
	.size	.L.str.87, 8

	.type	.L.str.88,@object               // @.str.88
.L.str.88:
	.asciz	"cat w/out"
	.size	.L.str.88, 10

	.type	.L__const.main.cat,@object      // @__const.main.cat
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.L__const.main.cat:
	.xword	.L.str.69
	.xword	.L.str.53
	.xword	0
	.size	.L__const.main.cat, 24

	.type	.L.str.89,@object               // @.str.89
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.89:
	.asciz	"spawnp %d\n"
	.size	.L.str.89, 11

	.type	.L.str.90,@object               // @.str.90
.L.str.90:
	.asciz	"missing"
	.size	.L.str.90, 8

	.type	.L.str.91,@object               // @.str.91
.L.str.91:
	.asciz	"spawnp %d"
	.size	.L.str.91, 10

	.type	.L.str.92,@object               // @.str.92
.L.str.92:
	.asciz	" id %d\n"
	.size	.L.str.92, 8

	.type	.L.str.93,@object               // @.str.93
.L.str.93:
	.asciz	"missing %d, plain %d\n"
	.size	.L.str.93, 22

	.type	.L.str.94,@object               // @.str.94
.L.str.94:
	.asciz	"/none"
	.size	.L.str.94, 6

	.type	.L.str.95,@object               // @.str.95
.L.str.95:
	.asciz	"script %d\n"
	.size	.L.str.95, 11

	.type	.L.str.96,@object               // @.str.96
.L.str.96:
	.asciz	"mask"
	.size	.L.str.96, 5

	.type	.L.str.97,@object               // @.str.97
.L.str.97:
	.asciz	"default"
	.size	.L.str.97, 8

	.type	.L.str.98,@object               // @.str.98
.L.str.98:
	.asciz	"cloexec %d\n"
	.size	.L.str.98, 12

	.type	.L.str.99,@object               // @.str.99
.L.str.99:
	.asciz	"pipe"
	.size	.L.str.99, 5

	.type	.L__const.main.more,@object     // @__const.main.more
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.L__const.main.more:
	.xword	.L.str.3
	.xword	.L.str
	.xword	.L.str.99
	.xword	0
	.size	.L__const.main.more, 32

	.type	.L.str.100,@object              // @.str.100
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.100:
	.asciz	"broken pipe"
	.size	.L.str.100, 12

	.type	.L.str.102,@object              // @.str.102
.L.str.102:
	.asciz	"rm -rf w; echo replaced $1; exit 21"
	.size	.L.str.102, 36

	.type	.L.str.103,@object              // @.str.103
.L.str.103:
	.asciz	"y"
	.size	.L.str.103, 2

	.type	.L.str.104,@object              // @.str.104
.L.str.104:
	.asciz	"again: %d args"
	.size	.L.str.104, 15

	.type	.L.str.105,@object              // @.str.105
.L.str.105:
	.asciz	" [%s]"
	.size	.L.str.105, 6

	.type	.L.str.106,@object              // @.str.106
.L.str.106:
	.asciz	"X"
	.size	.L.str.106, 2

	.type	.L.str.107,@object              // @.str.107
.L.str.107:
	.asciz	", X=%s, %d variables, 10 %s, 12 %s"
	.size	.L.str.107, 35

	.type	.L.str.108,@object              // @.str.108
.L.str.108:
	.asciz	"none"
	.size	.L.str.108, 5

	.type	.L.str.109,@object              // @.str.109
.L.str.109:
	.asciz	"blocked"
	.size	.L.str.109, 8

	.type	.L.str.110,@object              // @.str.110
.L.str.110:
	.asciz	"open"
	.size	.L.str.110, 5

	.type	.L.str.111,@object              // @.str.111
.L.str.111:
	.asciz	", usr1 %s, pid %s, fd 9 %s\n"
	.size	.L.str.111, 28

	.type	.L.str.112,@object              // @.str.112
.L.str.112:
	.asciz	"ignored"
	.size	.L.str.112, 8

	.type	.L.str.113,@object              // @.str.113
.L.str.113:
	.asciz	"usual"
	.size	.L.str.113, 6

	.type	.L.str.114,@object              // @.str.114
.L.str.114:
	.asciz	"ok"
	.size	.L.str.114, 3

	.type	.L.str.115,@object              // @.str.115
.L.str.115:
	.asciz	"bad"
	.size	.L.str.115, 4

	.type	.L.str.116,@object              // @.str.116
.L.str.116:
	.asciz	"shut"
	.size	.L.str.116, 5

	.type	.L.str.117,@object              // @.str.117
.L.str.117:
	.asciz	"more\n"
	.size	.L.str.117, 6

	.type	.L.str.118,@object              // @.str.118
.L.str.118:
	.asciz	"%s: exit %d\n"
	.size	.L.str.118, 13

	.type	.L.str.119,@object              // @.str.119
.L.str.119:
	.asciz	"%s: signal %d\n"
	.size	.L.str.119, 15

	.type	.Lstr,@object                   // @str
.Lstr:
	.asciz	"last"
	.size	.Lstr, 5

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig

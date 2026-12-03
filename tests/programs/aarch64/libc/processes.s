	.text
	.file	"processes.cpp"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
.Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception0
// %bb.0:
	sub	sp, sp, #256
	.cfi_def_cfa_offset 256
	stp	x29, x30, [sp, #160]            // 16-byte Folded Spill
	stp	x28, x27, [sp, #176]            // 16-byte Folded Spill
	stp	x26, x25, [sp, #192]            // 16-byte Folded Spill
	stp	x24, x23, [sp, #208]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #224]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #240]            // 16-byte Folded Spill
	add	x29, sp, #160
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
	.cfi_remember_state
	bl	getpid
	adrp	x23, stdout
	stur	w0, [x29, #-16]
	sub	x8, x29, #16
	ldr	x0, [x23, :lo12:stdout]
	str	x8, [sp, #64]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_79
// %bb.1:
	sub	x1, x29, #12
	mov	w2, wzr
	mov	w19, w0
	bl	waitpid
	cmp	w0, w19
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	cset	w1, eq
	bl	printf
	ldur	w8, [x29, #-12]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_3
// %bb.2:
	adrp	x0, .L.str.18
	add	x0, x0, :lo12:.L.str.18
	b	.LBB0_4
.LBB0_3:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.17
	add	x0, x0, :lo12:.L.str.17
.LBB0_4:
	adrp	x1, .L.str.1
	add	x1, x1, :lo12:.L.str.1
	bl	printf
	ldr	x0, [x23, :lo12:stdout]
	bl	fflush
	adrp	x8, _ZL6shared
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	ldr	w1, [x8, :lo12:_ZL6shared]
	bl	printf
	sub	x0, x29, #12
	bl	wait
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x19, w0
	bl	__errno_location
	ldr	w8, [x0]
	mov	x20, x0
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	mov	x1, x19
	cmp	w8, #10
	cset	w2, eq
	bl	printf
	sub	x0, x29, #24
	sub	x19, x29, #24
	bl	pipe
	sub	x0, x29, #32
	sub	x21, x29, #32
	bl	pipe
	ldr	x0, [x23, :lo12:stdout]
	stp	x19, x21, [sp, #64]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_80
// %bb.5:
	mov	w21, w0
	ldur	w0, [x29, #-24]
	mov	w22, #3392                      // =0xd40
	sub	x24, x29, #8
	movk	w22, #3, lsl #16
	bl	close
	ldur	w0, [x29, #-28]
	bl	close
	mov	w0, #3392                       // =0xd40
	movk	w0, #3, lsl #16
	bl	_Znwm
	mov	w2, #3392                       // =0xd40
	mov	w1, wzr
	mov	x19, x0
	movk	w2, #3, lsl #16
	bl	memset
	mov	x8, xzr
	mov	x9, xzr
.LBB0_6:                                // =>This Inner Loop Header: Depth=1
	add	x10, x8, x9, lsr #8
	add	x11, x19, x9
	add	x9, x9, #2
	cmp	x22, x9
	add	x8, x8, #14
	add	w12, w10, #7
	strb	w10, [x11]
	strb	w12, [x11, #1]
	b.ne	.LBB0_6
// %bb.7:
	ldur	w0, [x29, #-20]
.Ltmp0:
	mov	w2, #3392                       // =0xd40
	mov	x1, x19
	movk	w2, #3, lsl #16
	bl	write
	mov	x1, x0
.Ltmp1:
// %bb.8:
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	bl	printf
	ldur	w0, [x29, #-20]
.Ltmp2:
	bl	close
.Ltmp3:
// %bb.9:
	ldur	w0, [x29, #-32]
.Ltmp5:
	add	x1, sp, #64
	mov	w2, #64                         // =0x40
	bl	read
	mov	x1, x0
.Ltmp6:
// %bb.10:
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	add	x2, sp, #64
	bl	printf
	ldur	w0, [x29, #-32]
.Ltmp7:
	add	x1, sp, #64
	mov	w2, #64                         // =0x40
	bl	read
	mov	x1, x0
.Ltmp8:
// %bb.11:
	adrp	x0, .L.str.5
	add	x0, x0, :lo12:.L.str.5
	bl	printf
	ldur	w0, [x29, #-32]
.Ltmp9:
	bl	close
.Ltmp10:
// %bb.12:
.Ltmp11:
	sub	x1, x29, #12
	mov	w0, w21
	mov	w2, wzr
	bl	waitpid
.Ltmp12:
// %bb.13:
	ldur	w8, [x29, #-12]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_15
// %bb.14:
	adrp	x0, .L.str.18
	add	x0, x0, :lo12:.L.str.18
	b	.LBB0_16
.LBB0_15:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.17
	add	x0, x0, :lo12:.L.str.17
.LBB0_16:
	adrp	x1, .L.str.6
	add	x1, x1, :lo12:.L.str.6
	bl	printf
	ldr	x0, [x23, :lo12:stdout]
	bl	fflush
	sub	x0, x29, #24
	sub	x22, x29, #24
	bl	pipe
	ldr	x0, [x23, :lo12:stdout]
	str	x22, [x24]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_81
// %bb.17:
	mov	w21, w0
	ldr	x0, [x23, :lo12:stdout]
	str	x22, [x24]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_84
// %bb.18:
	mov	w22, w0
	ldur	w0, [x29, #-24]
.Ltmp14:
	bl	close
.Ltmp15:
// %bb.19:
	ldur	w0, [x29, #-20]
.Ltmp16:
	bl	close
.Ltmp17:
// %bb.20:
.Ltmp18:
	mov	w0, w21
	mov	x1, xzr
	mov	w2, wzr
	bl	waitpid
.Ltmp19:
// %bb.21:
.Ltmp20:
	mov	w0, w22
	mov	x1, xzr
	mov	w2, wzr
	bl	waitpid
.Ltmp21:
// %bb.22:
	ldr	x0, [x23, :lo12:stdout]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_85
// %bb.23:
.Ltmp22:
	sub	x1, x29, #12
	mov	w2, wzr
	bl	waitpid
.Ltmp23:
// %bb.24:
	ldur	w8, [x29, #-12]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_26
// %bb.25:
	adrp	x0, .L.str.18
	add	x0, x0, :lo12:.L.str.18
	b	.LBB0_27
.LBB0_26:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.17
	add	x0, x0, :lo12:.L.str.17
.LBB0_27:
	adrp	x1, .L.str.7
	add	x1, x1, :lo12:.L.str.7
	bl	printf
	ldr	x0, [x23, :lo12:stdout]
	bl	fflush
	ldr	x0, [x23, :lo12:stdout]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_86
// %bb.28:
.Ltmp24:
	sub	x1, x29, #12
	mov	w2, wzr
	bl	waitpid
.Ltmp25:
// %bb.29:
	ldur	w8, [x29, #-12]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_31
// %bb.30:
	adrp	x0, .L.str.18
	add	x0, x0, :lo12:.L.str.18
	b	.LBB0_32
.LBB0_31:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.17
	add	x0, x0, :lo12:.L.str.17
.LBB0_32:
	adrp	x1, .L.str.8
	add	x1, x1, :lo12:.L.str.8
	bl	printf
	ldr	x0, [x23, :lo12:stdout]
	bl	fflush
	ldr	x0, [x23, :lo12:stdout]
	bl	fflush
	bl	fork
	mov	w21, w0
.Ltmp26:
	sub	x1, x29, #12
	mov	w2, #1                          // =0x1
	bl	waitpid
	mov	w1, w0
.Ltmp27:
// %bb.33:
	adrp	x22, .L.str
	add	x22, x22, :lo12:.L.str
	mov	x0, x22
	bl	printf
	mov	w0, w21
	mov	w1, wzr
	bl	kill
	mov	w1, w0
	mov	x0, x22
	bl	printf
	mov	w0, w21
	mov	w1, #9                          // =0x9
	bl	kill
	mov	w1, w0
	mov	x0, x22
	bl	printf
.Ltmp28:
	sub	x1, x29, #12
	mov	w0, w21
	mov	w2, wzr
	bl	waitpid
.Ltmp29:
// %bb.34:
	ldur	w8, [x29, #-12]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_36
// %bb.35:
	adrp	x0, .L.str.18
	add	x0, x0, :lo12:.L.str.18
	b	.LBB0_37
.LBB0_36:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.17
	add	x0, x0, :lo12:.L.str.17
.LBB0_37:
	adrp	x1, .L.str.9
	add	x1, x1, :lo12:.L.str.9
	bl	printf
	ldr	x0, [x23, :lo12:stdout]
	bl	fflush
	mov	w0, w21
	mov	w1, #9                          // =0x9
	bl	kill
	ldr	w8, [x20]
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x1, w0
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	cmp	w8, #3
	cset	w2, eq
	bl	printf
	sub	x0, x29, #24
	sub	x21, x29, #24
	bl	pipe
	ldr	x0, [x23, :lo12:stdout]
	str	x21, [x24]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_87
// %bb.38:
	mov	w21, w0
	ldur	w0, [x29, #-24]
.Ltmp30:
	bl	close
.Ltmp31:
// %bb.39:
.Ltmp32:
	sub	x1, x29, #12
	mov	w0, w21
	mov	w2, wzr
	bl	waitpid
.Ltmp33:
// %bb.40:
	ldur	w8, [x29, #-12]
	ands	w2, w8, #0x7f
	b.eq	.LBB0_42
// %bb.41:
	adrp	x0, .L.str.18
	add	x0, x0, :lo12:.L.str.18
	b	.LBB0_43
.LBB0_42:
	ubfx	w2, w8, #8, #8
	adrp	x0, .L.str.17
	add	x0, x0, :lo12:.L.str.17
.LBB0_43:
	adrp	x1, .L.str.10
	add	x1, x1, :lo12:.L.str.10
	bl	printf
	ldr	x0, [x23, :lo12:stdout]
	bl	fflush
	mov	w0, #13                         // =0xd
	mov	w1, #1                          // =0x1
	bl	signal
	ldur	w0, [x29, #-20]
.Ltmp34:
	adrp	x1, .L.str.11
	add	x1, x1, :lo12:.L.str.11
	mov	w2, #1                          // =0x1
	bl	write
	mov	x1, x0
.Ltmp35:
// %bb.44:
	ldr	w8, [x20]
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	cmp	w8, #32
	cset	w2, eq
	bl	printf
	ldur	w0, [x29, #-20]
.Ltmp36:
	bl	close
.Ltmp37:
// %bb.45:
	sub	x0, x29, #24
	mov	w1, #2048                       // =0x800
	bl	pipe2
	ldur	w0, [x29, #-24]
.Ltmp38:
	add	x1, sp, #64
	mov	w2, #1                          // =0x1
	bl	read
	mov	x1, x0
.Ltmp39:
// %bb.46:
	ldr	w8, [x20]
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	cmp	w8, #11
	cset	w2, eq
	bl	printf
.Ltmp40:
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	mov	w1, #578                        // =0x242
	mov	w2, #384                        // =0x180
	bl	open
.Ltmp41:
// %bb.47:
	str	w0, [sp, #60]
	adrp	x0, .L.str.13
	add	x0, x0, :lo12:.L.str.13
	bl	strdup
	str	x0, [sp, #48]
	mov	x0, xzr
	mov	w1, #4096                       // =0x1000
	mov	w2, #3                          // =0x3
	mov	w3, #34                         // =0x22
	mov	w4, #-1                         // =0xffffffff
	mov	x5, xzr
	bl	mmap
	mov	w8, #24941                      // =0x616d
	mov	w9, #25968                      // =0x6570
	str	x0, [sp, #40]
	movk	w8, #28784, lsl #16
	movk	w9, #100, lsl #16
	str	w8, [x0]
	add	x8, sp, #48
	stur	w9, [x0, #3]
	add	x9, sp, #40
	ldr	x0, [x23, :lo12:stdout]
	stp	x8, x9, [sp, #16]
	add	x8, sp, #60
	str	x8, [sp, #32]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_90
// %bb.48:
.Ltmp43:
	mov	x1, xzr
	mov	w2, wzr
	bl	waitpid
.Ltmp44:
// %bb.49:
	ldr	w0, [sp, #60]
.Ltmp45:
	adrp	x1, .L.str.15
	add	x1, x1, :lo12:.L.str.15
	mov	w2, #6                          // =0x6
	bl	write
.Ltmp46:
// %bb.50:
	movi	v0.2d, #0000000000000000
	ldr	w0, [sp, #60]
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #96]
.Ltmp47:
	bl	close
.Ltmp48:
// %bb.51:
.Ltmp49:
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	mov	w1, wzr
	bl	open
.Ltmp50:
// %bb.52:
	str	w0, [sp, #60]
.Ltmp51:
	add	x1, sp, #64
	mov	w2, #64                         // =0x40
	bl	read
.Ltmp52:
// %bb.53:
	ldp	x2, x1, [sp, #40]
	adrp	x0, .L.str.16
	add	x0, x0, :lo12:.L.str.16
	add	x3, sp, #64
	bl	printf
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	bl	unlink
	mov	x28, xzr
	mov	x21, xzr
	mov	x20, xzr
	add	x25, sp, #12
	mov	x26, #9223372036854775804       // =0x7ffffffffffffffc
	mov	x27, #2305843009213693951       // =0x1fffffffffffffff
	str	wzr, [sp, #12]
	b	.LBB0_56
.LBB0_54:                               //   in Loop: Header=BB0_56 Depth=1
	str	w0, [x21]
.LBB0_55:                               //   in Loop: Header=BB0_56 Depth=1
	ldr	w8, [sp, #12]
	add	x21, x21, #4
	add	w9, w8, #1
	cmp	w8, #4
	str	w9, [sp, #12]
	b.ge	.LBB0_68
.LBB0_56:                               // =>This Inner Loop Header: Depth=1
	ldr	x0, [x23, :lo12:stdout]
	str	x25, [x24]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_75
// %bb.57:                              //   in Loop: Header=BB0_56 Depth=1
	cmp	x21, x28
	b.ne	.LBB0_54
// %bb.58:                              //   in Loop: Header=BB0_56 Depth=1
	sub	x21, x28, x20
	cmp	x21, x26
	b.eq	.LBB0_77
// %bb.59:                              //   in Loop: Header=BB0_56 Depth=1
	asr	x24, x21, #2
	cmp	x24, #1
	csinc	x8, x24, xzr, hi
	adds	x9, x8, x24
	cmp	x9, x27
	csel	x9, x9, x27, lo
	cmn	x8, x24
	csel	x28, x27, x9, hs
	cbz	x28, .LBB0_62
// %bb.60:                              //   in Loop: Header=BB0_56 Depth=1
	mov	w23, w0
	lsl	x0, x28, #2
.Ltmp53:
	bl	_Znwm
.Ltmp54:
// %bb.61:                              //   in Loop: Header=BB0_56 Depth=1
	mov	x22, x0
	mov	w0, w23
	adrp	x23, stdout
	b	.LBB0_63
.LBB0_62:                               //   in Loop: Header=BB0_56 Depth=1
	mov	x22, xzr
.LBB0_63:                               //   in Loop: Header=BB0_56 Depth=1
	cmp	x21, #1
	str	w0, [x22, x24, lsl #2]
	b.lt	.LBB0_65
// %bb.64:                              //   in Loop: Header=BB0_56 Depth=1
	mov	x0, x22
	mov	x1, x20
	mov	x2, x21
	bl	memmove
.LBB0_65:                               //   in Loop: Header=BB0_56 Depth=1
	sub	x24, x29, #8
	cbz	x20, .LBB0_67
// %bb.66:                              //   in Loop: Header=BB0_56 Depth=1
	mov	x0, x20
	bl	_ZdlPv
.LBB0_67:                               //   in Loop: Header=BB0_56 Depth=1
	add	x28, x22, x28, lsl #2
	add	x21, x22, x21
	mov	x20, x22
	b	.LBB0_55
.LBB0_68:
	mov	w21, wzr
.LBB0_69:                               // =>This Inner Loop Header: Depth=1
.Ltmp56:
	sub	x0, x29, #12
	bl	wait
.Ltmp57:
// %bb.70:                              //   in Loop: Header=BB0_69 Depth=1
	cmp	w0, #1
	b.lt	.LBB0_72
// %bb.71:                              //   in Loop: Header=BB0_69 Depth=1
	ldurb	w8, [x29, #-11]
	add	w21, w8, w21
	b	.LBB0_69
.LBB0_72:
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	mov	w1, w21
	bl	printf
	cbz	x20, .LBB0_74
// %bb.73:
	mov	x0, x20
	bl	_ZdlPv
.LBB0_74:
	mov	x0, x19
	bl	_ZdlPv
	mov	w0, wzr
	.cfi_def_cfa wsp, 256
	ldp	x20, x19, [sp, #240]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #224]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #208]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #192]            // 16-byte Folded Reload
	ldp	x28, x27, [sp, #176]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #160]            // 16-byte Folded Reload
	add	sp, sp, #256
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
.LBB0_75:
	.cfi_restore_state
.Ltmp61:
	sub	x0, x29, #8
	bl	_ZZ4mainENK3$_9clEv
.Ltmp62:
// %bb.76:
.LBB0_77:
.Ltmp59:
	adrp	x0, .L.str.32
	add	x0, x0, :lo12:.L.str.32
	bl	_ZSt20__throw_length_errorPKc
.Ltmp60:
// %bb.78:
.LBB0_79:
	add	x0, sp, #64
	bl	_ZZ4mainENK3$_0clEv
.LBB0_80:
	add	x0, sp, #64
	bl	_ZZ4mainENK3$_1clEv
	ldr	x0, [x23, :lo12:stdout]
	bl	fflush
	mov	w0, wzr
	bl	_exit
.LBB0_81:
.Ltmp76:
	sub	x0, x29, #8
	bl	_ZZ4mainENK3$_2clEv
.Ltmp77:
// %bb.82:
	adrp	x8, stdout
	ldr	x0, [x8, :lo12:stdout]
	bl	fflush
.Ltmp78:
	mov	w0, wzr
	bl	_exit
.Ltmp79:
// %bb.83:
.LBB0_84:
.Ltmp71:
	sub	x0, x29, #8
	bl	_ZZ4mainENK3$_3clEv
.Ltmp72:
	b	.LBB0_88
.LBB0_85:
	bl	abort
.LBB0_86:
	mov	w8, #16                         // =0x10
	mov	w9, #1                          // =0x1
	str	w9, [x8]
	b	.LBB0_88
.LBB0_87:
.Ltmp69:
	sub	x0, x29, #8
	bl	_ZZ4mainENK3$_7clEv
.Ltmp70:
.LBB0_88:
	ldr	x0, [x23, :lo12:stdout]
	bl	fflush
.Ltmp73:
	mov	w0, wzr
	bl	_exit
.Ltmp74:
// %bb.89:
.LBB0_90:
.Ltmp64:
	add	x0, sp, #16
	bl	_ZZ4mainENK3$_8clEv
.Ltmp65:
// %bb.91:
	ldr	x0, [x23, :lo12:stdout]
	bl	fflush
.Ltmp66:
	mov	w0, wzr
	bl	_exit
.Ltmp67:
// %bb.92:
.LBB0_93:
.Ltmp42:
	mov	x21, x0
	b	.LBB0_104
.LBB0_94:
.Ltmp80:
	mov	x21, x0
	b	.LBB0_104
.LBB0_95:
.Ltmp4:
	mov	x21, x0
	b	.LBB0_104
.LBB0_96:
.Ltmp13:
	mov	x21, x0
	b	.LBB0_104
.LBB0_97:
.Ltmp68:
	mov	x21, x0
	b	.LBB0_104
.LBB0_98:
.Ltmp55:
	b	.LBB0_102
.LBB0_99:
.Ltmp75:
	mov	x21, x0
	b	.LBB0_104
.LBB0_100:
.Ltmp58:
	b	.LBB0_102
.LBB0_101:
.Ltmp63:
.LBB0_102:
	mov	x21, x0
	cbz	x20, .LBB0_104
// %bb.103:
	mov	x0, x20
	bl	_ZdlPv
.LBB0_104:
	mov	x0, x19
	bl	_ZdlPv
	mov	x0, x21
	bl	_Unwind_Resume
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table0:
.Lexception0:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end0-.Lcst_begin0
.Lcst_begin0:
	.uleb128 .Lfunc_begin0-.Lfunc_begin0    // >> Call Site 1 <<
	.uleb128 .Ltmp0-.Lfunc_begin0           //   Call between .Lfunc_begin0 and .Ltmp0
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp0-.Lfunc_begin0           // >> Call Site 2 <<
	.uleb128 .Ltmp3-.Ltmp0                  //   Call between .Ltmp0 and .Ltmp3
	.uleb128 .Ltmp4-.Lfunc_begin0           //     jumps to .Ltmp4
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp5-.Lfunc_begin0           // >> Call Site 3 <<
	.uleb128 .Ltmp12-.Ltmp5                 //   Call between .Ltmp5 and .Ltmp12
	.uleb128 .Ltmp13-.Lfunc_begin0          //     jumps to .Ltmp13
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp14-.Lfunc_begin0          // >> Call Site 4 <<
	.uleb128 .Ltmp39-.Ltmp14                //   Call between .Ltmp14 and .Ltmp39
	.uleb128 .Ltmp75-.Lfunc_begin0          //     jumps to .Ltmp75
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp40-.Lfunc_begin0          // >> Call Site 5 <<
	.uleb128 .Ltmp41-.Ltmp40                //   Call between .Ltmp40 and .Ltmp41
	.uleb128 .Ltmp42-.Lfunc_begin0          //     jumps to .Ltmp42
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp43-.Lfunc_begin0          // >> Call Site 6 <<
	.uleb128 .Ltmp52-.Ltmp43                //   Call between .Ltmp43 and .Ltmp52
	.uleb128 .Ltmp68-.Lfunc_begin0          //     jumps to .Ltmp68
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp53-.Lfunc_begin0          // >> Call Site 7 <<
	.uleb128 .Ltmp54-.Ltmp53                //   Call between .Ltmp53 and .Ltmp54
	.uleb128 .Ltmp55-.Lfunc_begin0          //     jumps to .Ltmp55
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp54-.Lfunc_begin0          // >> Call Site 8 <<
	.uleb128 .Ltmp56-.Ltmp54                //   Call between .Ltmp54 and .Ltmp56
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp56-.Lfunc_begin0          // >> Call Site 9 <<
	.uleb128 .Ltmp57-.Ltmp56                //   Call between .Ltmp56 and .Ltmp57
	.uleb128 .Ltmp58-.Lfunc_begin0          //     jumps to .Ltmp58
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp61-.Lfunc_begin0          // >> Call Site 10 <<
	.uleb128 .Ltmp60-.Ltmp61                //   Call between .Ltmp61 and .Ltmp60
	.uleb128 .Ltmp63-.Lfunc_begin0          //     jumps to .Ltmp63
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp60-.Lfunc_begin0          // >> Call Site 11 <<
	.uleb128 .Ltmp76-.Ltmp60                //   Call between .Ltmp60 and .Ltmp76
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp76-.Lfunc_begin0          // >> Call Site 12 <<
	.uleb128 .Ltmp79-.Ltmp76                //   Call between .Ltmp76 and .Ltmp79
	.uleb128 .Ltmp80-.Lfunc_begin0          //     jumps to .Ltmp80
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp71-.Lfunc_begin0          // >> Call Site 13 <<
	.uleb128 .Ltmp74-.Ltmp71                //   Call between .Ltmp71 and .Ltmp74
	.uleb128 .Ltmp75-.Lfunc_begin0          //     jumps to .Ltmp75
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp64-.Lfunc_begin0          // >> Call Site 14 <<
	.uleb128 .Ltmp67-.Ltmp64                //   Call between .Ltmp64 and .Ltmp67
	.uleb128 .Ltmp68-.Lfunc_begin0          //     jumps to .Ltmp68
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp67-.Lfunc_begin0          // >> Call Site 15 <<
	.uleb128 .Lfunc_end0-.Ltmp67            //   Call between .Ltmp67 and .Lfunc_end0
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end0:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZZ4mainENK3$_0clEv
	.type	_ZZ4mainENK3$_0clEv,@function
_ZZ4mainENK3$_0clEv:                    // @"_ZZ4mainENK3$_0clEv"
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	adrp	x8, _ZL6shared
	mov	x20, x0
	ldr	w9, [x8, :lo12:_ZL6shared]
	add	w19, w9, #1
	str	w19, [x8, :lo12:_ZL6shared]
	bl	getppid
	ldr	x8, [x20]
	ldr	w8, [x8]
	cmp	w0, w8
	b.ne	.LBB1_2
// %bb.1:
	bl	getpid
	ldr	x8, [x20]
	ldr	w8, [x8]
	cmp	w0, w8
	cset	w2, ne
	b	.LBB1_3
.LBB1_2:
	mov	w2, wzr
.LBB1_3:
	adrp	x0, .L.str.20
	add	x0, x0, :lo12:.L.str.20
	mov	w1, w19
	bl	printf
	adrp	x8, stdout
	ldr	x0, [x8, :lo12:stdout]
	bl	fflush
	mov	w0, #3                          // =0x3
	bl	_exit
.Lfunc_end1:
	.size	_ZZ4mainENK3$_0clEv, .Lfunc_end1-_ZZ4mainENK3$_0clEv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZZ4mainENK3$_1clEv
	.type	_ZZ4mainENK3$_1clEv,@function
_ZZ4mainENK3$_1clEv:                    // @"_ZZ4mainENK3$_1clEv"
.Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception1
// %bb.0:
	stp	x29, x30, [sp, #-96]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 96
	str	x28, [sp, #16]                  // 8-byte Folded Spill
	stp	x26, x25, [sp, #32]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #48]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 96
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w24, -48
	.cfi_offset w25, -56
	.cfi_offset w26, -64
	.cfi_offset w28, -80
	.cfi_offset w30, -88
	.cfi_offset w29, -96
	.cfi_remember_state
	sub	sp, sp, #1136
	ldr	x8, [x0]
	mov	x19, x0
	ldr	w0, [x8, #4]
	bl	close
	ldr	x8, [x19, #8]
	ldr	w0, [x8]
	bl	close
	ldr	x8, [x19]
	add	x1, sp, #136
	mov	w2, #1000                       // =0x3e8
	add	x21, sp, #136
	ldr	w0, [x8]
	bl	read
	cmp	x0, #1
	b.lt	.LBB2_12
// %bb.1:
	mov	w22, wzr
	mov	w20, wzr
.LBB2_2:                                // =>This Loop Header: Depth=1
                                        //     Child Loop BB2_3 Depth 2
	mov	x8, xzr
.LBB2_3:                                //   Parent Loop BB2_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	ldrb	w9, [x21, x8]
	add	x8, x8, #1
	cmp	x0, x8
	sub	w9, w9, w22
	add	w22, w9, w22, lsl #5
	b.ne	.LBB2_3
// %bb.4:                               //   in Loop: Header=BB2_2 Depth=1
	ldr	x8, [x19]
	add	w20, w20, w0
	add	x1, sp, #136
	mov	w2, #1000                       // =0x3e8
	ldr	w8, [x8]
	mov	w0, w8
	bl	read
	cmp	x0, #0
	b.gt	.LBB2_2
// %bb.5:
	cmp	w20, #10
	b.lo	.LBB2_13
// %bb.6:
	mov	w9, #34464                      // =0x86a0
	mov	w10, #5977                      // =0x1759
	mov	w8, #4                          // =0x4
	movk	w9, #1, lsl #16
	movk	w10, #53687, lsl #16
	mov	w11, w20
.LBB2_7:                                // =>This Inner Loop Header: Depth=1
	cmp	w11, #99
	b.ls	.LBB2_63
// %bb.8:                               //   in Loop: Header=BB2_7 Depth=1
	cmp	w11, #999
	b.ls	.LBB2_64
// %bb.9:                               //   in Loop: Header=BB2_7 Depth=1
	lsr	w12, w11, #4
	cmp	w12, #625
	b.lo	.LBB2_14
// %bb.10:                              //   in Loop: Header=BB2_7 Depth=1
	umull	x12, w11, w10
	cmp	w11, w9
	add	w8, w8, #4
	lsr	x12, x12, #45
	mov	w11, w12
	b.hs	.LBB2_7
// %bb.11:
	sub	w8, w8, #3
	b	.LBB2_14
.LBB2_12:
	mov	w22, wzr
	mov	w20, wzr
.LBB2_13:
	mov	w8, #1                          // =0x1
.LBB2_14:
	add	x9, sp, #40
	mov	w1, w8
	add	x21, x9, #16
	str	x21, [sp, #40]
.Ltmp81:
	add	x0, sp, #40
	mov	w2, wzr
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc
.Ltmp82:
// %bb.15:
	ldr	x8, [sp, #40]
	cmp	w20, #100
	adrp	x23, .L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
	add	x23, x23, :lo12:.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
	b.lo	.LBB2_20
// %bb.16:
	ldr	w9, [sp, #48]
	mov	w11, #34079                     // =0x851f
	mov	w12, #100                       // =0x64
	movk	w11, #20971, lsl #16
	sub	w9, w9, #2
.LBB2_17:                               // =>This Inner Loop Header: Depth=1
	umull	x10, w20, w11
	add	w15, w9, #1
	lsr	w16, w20, #4
	cmp	w16, #624
	lsr	x10, x10, #37
	msub	w13, w10, w12, w20
	mov	w20, w10
	ubfiz	x13, x13, #1, #32
	and	x14, x13, #0xfffffffe
	add	x14, x23, x14
	ldrb	w14, [x14, #1]
	strb	w14, [x8, w15, uxtw]
	ldrb	w13, [x23, x13]
	strb	w13, [x8, w9, uxtw]
	sub	w9, w9, #2
	b.hi	.LBB2_17
// %bb.18:
	cmp	w10, #10
	b.lo	.LBB2_21
.LBB2_19:
                                        // kill: def $w10 killed $w10 killed $x10 def $x10
	ubfiz	x9, x10, #1, #32
	and	x10, x9, #0xfffffffe
	add	x10, x23, x10
	ldrb	w10, [x10, #1]
	strb	w10, [x8, #1]
	ldrb	w9, [x23, x9]
	b	.LBB2_22
.LBB2_20:
	mov	w10, w20
	cmp	w10, #10
	b.hs	.LBB2_19
.LBB2_21:
	orr	w9, w10, #0x30
.LBB2_22:
	strb	w9, [x8]
	mov	x9, #576460752303423487         // =0x7ffffffffffffff
	ldr	x8, [sp, #48]
	cmp	x9, x8, lsr #3
	b.eq	.LBB2_65
// %bb.23:
.Ltmp84:
	adrp	x1, .L.str.21
	add	x1, x1, :lo12:.L.str.21
	add	x0, sp, #40
	mov	w2, #8                          // =0x8
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm
.Ltmp85:
// %bb.24:
	add	x8, sp, #72
	mov	x24, x0
	add	x20, x8, #16
	str	x20, [sp, #72]
	ldr	x1, [x24], #16
	cmp	x1, x24
	b.eq	.LBB2_26
// %bb.25:
	ldr	x8, [x0, #16]
	str	x1, [sp, #72]
	str	x8, [sp, #88]
	ldr	x25, [x0, #8]
	b	.LBB2_27
.LBB2_26:
	ldr	x25, [x0, #8]
	mov	x26, x0
	mov	x0, x20
	add	x2, x25, #1
	bl	memcpy
	mov	x0, x26
.LBB2_27:
	cmp	w22, #10
	str	x25, [sp, #80]
	stp	x24, xzr, [x0]
	strb	wzr, [x0, #16]
	b.hs	.LBB2_29
// %bb.28:
	mov	w8, #1                          // =0x1
	b	.LBB2_37
.LBB2_29:
	mov	w9, #34464                      // =0x86a0
	mov	w10, #5977                      // =0x1759
	mov	w8, #4                          // =0x4
	movk	w9, #1, lsl #16
	movk	w10, #53687, lsl #16
	mov	w11, w22
.LBB2_30:                               // =>This Inner Loop Header: Depth=1
	cmp	w11, #99
	b.ls	.LBB2_35
// %bb.31:                              //   in Loop: Header=BB2_30 Depth=1
	cmp	w11, #999
	b.ls	.LBB2_36
// %bb.32:                              //   in Loop: Header=BB2_30 Depth=1
	lsr	w12, w11, #4
	cmp	w12, #625
	b.lo	.LBB2_37
// %bb.33:                              //   in Loop: Header=BB2_30 Depth=1
	umull	x12, w11, w10
	cmp	w11, w9
	add	w8, w8, #4
	lsr	x12, x12, #45
	mov	w11, w12
	b.hs	.LBB2_30
// %bb.34:
	sub	w8, w8, #3
	b	.LBB2_37
.LBB2_35:
	sub	w8, w8, #2
	b	.LBB2_37
.LBB2_36:
	sub	w8, w8, #1
.LBB2_37:
	add	x9, sp, #8
	mov	w1, w8
	add	x24, x9, #16
	str	x24, [sp, #8]
.Ltmp86:
	add	x0, sp, #8
	mov	w2, wzr
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc
.Ltmp87:
// %bb.38:
	ldr	x8, [sp, #8]
	cmp	w22, #100
	b.lo	.LBB2_43
// %bb.39:
	ldr	w9, [sp, #16]
	mov	w11, #34079                     // =0x851f
	mov	w12, #100                       // =0x64
	movk	w11, #20971, lsl #16
	sub	w9, w9, #2
.LBB2_40:                               // =>This Inner Loop Header: Depth=1
	umull	x10, w22, w11
	add	w15, w9, #1
	lsr	w16, w22, #4
	cmp	w16, #624
	lsr	x10, x10, #37
	msub	w13, w10, w12, w22
	mov	w22, w10
	ubfiz	x13, x13, #1, #32
	and	x14, x13, #0xfffffffe
	add	x14, x23, x14
	ldrb	w14, [x14, #1]
	strb	w14, [x8, w15, uxtw]
	ldrb	w13, [x23, x13]
	strb	w13, [x8, w9, uxtw]
	sub	w9, w9, #2
	b.hi	.LBB2_40
// %bb.41:
	cmp	w10, #10
	b.lo	.LBB2_44
.LBB2_42:
                                        // kill: def $w10 killed $w10 killed $x10 def $x10
	ubfiz	x9, x10, #1, #32
	and	x10, x9, #0xfffffffe
	add	x10, x23, x10
	ldrb	w10, [x10, #1]
	strb	w10, [x8, #1]
	ldrb	w9, [x23, x9]
	b	.LBB2_45
.LBB2_43:
	mov	w10, w22
	cmp	w10, #10
	b.hs	.LBB2_42
.LBB2_44:
	orr	w9, w10, #0x30
.LBB2_45:
	strb	w9, [x8]
	mov	w10, #15                        // =0xf
	ldp	x3, x4, [sp, #72]
	ldr	x2, [sp, #16]
	ldr	x9, [sp, #88]
	cmp	x3, x20
	add	x8, x2, x4
	csel	x9, x10, x9, eq
	cmp	x8, x9
	b.ls	.LBB2_47
// %bb.46:
	ldr	x9, [sp, #8]
	ldr	x10, [sp, #24]
	cmp	x9, x24
	mov	w9, #15                         // =0xf
	csel	x9, x9, x10, eq
	cmp	x8, x9
	b.ls	.LBB2_49
.LBB2_47:
	mov	x8, #4611686018427387903        // =0x3fffffffffffffff
	sub	x8, x8, x4
	cmp	x8, x2
	b.lo	.LBB2_67
// %bb.48:
	ldr	x1, [sp, #8]
.Ltmp91:
	add	x0, sp, #72
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm
.Ltmp92:
	b	.LBB2_50
.LBB2_49:
.Ltmp89:
	add	x0, sp, #8
	mov	x1, xzr
	mov	x2, xzr
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm
.Ltmp90:
.LBB2_50:
	add	x8, sp, #104
	mov	x22, x0
	add	x8, x8, #16
	str	x8, [sp, #104]
	ldr	x1, [x22], #16
	cmp	x1, x22
	b.eq	.LBB2_52
// %bb.51:
	ldr	x8, [x22]
	str	x1, [sp, #104]
	str	x8, [sp, #120]
	b	.LBB2_53
.LBB2_52:
	ldr	x9, [x0, #8]
	mov	x23, x0
	mov	x0, x8
	add	x2, x9, #1
	bl	memcpy
	mov	x0, x23
.LBB2_53:
	str	x22, [x0]
	mov	x8, x0
	ldr	x0, [sp, #8]
	ldr	x9, [x8, #8]!
	strb	wzr, [x22]
	cmp	x0, x24
	str	x9, [sp, #112]
	str	xzr, [x8]
	b.eq	.LBB2_55
// %bb.54:
	bl	_ZdlPv
.LBB2_55:
	ldr	x0, [sp, #72]
	cmp	x0, x20
	b.eq	.LBB2_57
// %bb.56:
	bl	_ZdlPv
.LBB2_57:
	ldr	x0, [sp, #40]
	cmp	x0, x21
	b.eq	.LBB2_59
// %bb.58:
	bl	_ZdlPv
.LBB2_59:
	ldr	x8, [x19, #8]
	ldr	w0, [x8, #4]
	ldp	x1, x8, [sp, #104]
.Ltmp93:
	add	x2, x8, #1
	bl	write
.Ltmp94:
// %bb.60:
	ldr	x0, [sp, #104]
	add	x8, sp, #104
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB2_62
// %bb.61:
	bl	_ZdlPv
.LBB2_62:
	add	sp, sp, #1136
	.cfi_def_cfa wsp, 96
	ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
	ldr	x28, [sp, #16]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #96             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w24
	.cfi_restore w25
	.cfi_restore w26
	.cfi_restore w28
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB2_63:
	.cfi_restore_state
	sub	w8, w8, #2
	b	.LBB2_14
.LBB2_64:
	sub	w8, w8, #1
	b	.LBB2_14
.LBB2_65:
.Ltmp99:
	adrp	x0, .L.str.24
	add	x0, x0, :lo12:.L.str.24
	bl	_ZSt20__throw_length_errorPKc
.Ltmp100:
// %bb.66:
.LBB2_67:
.Ltmp96:
	adrp	x0, .L.str.24
	add	x0, x0, :lo12:.L.str.24
	bl	_ZSt20__throw_length_errorPKc
.Ltmp97:
// %bb.68:
.LBB2_69:
.Ltmp95:
	ldr	x8, [sp, #104]
	add	x9, sp, #104
	mov	x19, x0
	add	x9, x9, #16
	cmp	x8, x9
	b.eq	.LBB2_80
// %bb.70:
	mov	x0, x8
	b	.LBB2_79
.LBB2_71:
.Ltmp88:
	bl	__clang_call_terminate
.LBB2_72:
.Ltmp83:
	bl	__clang_call_terminate
.LBB2_73:
.Ltmp98:
	ldr	x8, [sp, #8]
	mov	x19, x0
	cmp	x8, x24
	b.eq	.LBB2_75
// %bb.74:
	mov	x0, x8
	bl	_ZdlPv
.LBB2_75:
	ldr	x0, [sp, #72]
	cmp	x0, x20
	b.eq	.LBB2_78
// %bb.76:
	bl	_ZdlPv
	b	.LBB2_78
.LBB2_77:
.Ltmp101:
	mov	x19, x0
.LBB2_78:
	ldr	x0, [sp, #40]
	cmp	x0, x21
	b.eq	.LBB2_80
.LBB2_79:
	bl	_ZdlPv
.LBB2_80:
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end2:
	.size	_ZZ4mainENK3$_1clEv, .Lfunc_end2-_ZZ4mainENK3$_1clEv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table2:
.Lexception1:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase0-.Lttbaseref0
.Lttbaseref0:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.uleb128 .Lfunc_begin1-.Lfunc_begin1    // >> Call Site 1 <<
	.uleb128 .Ltmp81-.Lfunc_begin1          //   Call between .Lfunc_begin1 and .Ltmp81
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp81-.Lfunc_begin1          // >> Call Site 2 <<
	.uleb128 .Ltmp82-.Ltmp81                //   Call between .Ltmp81 and .Ltmp82
	.uleb128 .Ltmp83-.Lfunc_begin1          //     jumps to .Ltmp83
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp84-.Lfunc_begin1          // >> Call Site 3 <<
	.uleb128 .Ltmp85-.Ltmp84                //   Call between .Ltmp84 and .Ltmp85
	.uleb128 .Ltmp101-.Lfunc_begin1         //     jumps to .Ltmp101
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp85-.Lfunc_begin1          // >> Call Site 4 <<
	.uleb128 .Ltmp86-.Ltmp85                //   Call between .Ltmp85 and .Ltmp86
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp86-.Lfunc_begin1          // >> Call Site 5 <<
	.uleb128 .Ltmp87-.Ltmp86                //   Call between .Ltmp86 and .Ltmp87
	.uleb128 .Ltmp88-.Lfunc_begin1          //     jumps to .Ltmp88
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp91-.Lfunc_begin1          // >> Call Site 6 <<
	.uleb128 .Ltmp90-.Ltmp91                //   Call between .Ltmp91 and .Ltmp90
	.uleb128 .Ltmp98-.Lfunc_begin1          //     jumps to .Ltmp98
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp90-.Lfunc_begin1          // >> Call Site 7 <<
	.uleb128 .Ltmp93-.Ltmp90                //   Call between .Ltmp90 and .Ltmp93
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp93-.Lfunc_begin1          // >> Call Site 8 <<
	.uleb128 .Ltmp94-.Ltmp93                //   Call between .Ltmp93 and .Ltmp94
	.uleb128 .Ltmp95-.Lfunc_begin1          //     jumps to .Ltmp95
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp99-.Lfunc_begin1          // >> Call Site 9 <<
	.uleb128 .Ltmp100-.Ltmp99               //   Call between .Ltmp99 and .Ltmp100
	.uleb128 .Ltmp101-.Lfunc_begin1         //     jumps to .Ltmp101
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp96-.Lfunc_begin1          // >> Call Site 10 <<
	.uleb128 .Ltmp97-.Ltmp96                //   Call between .Ltmp96 and .Ltmp97
	.uleb128 .Ltmp98-.Lfunc_begin1          //     jumps to .Ltmp98
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp97-.Lfunc_begin1          // >> Call Site 11 <<
	.uleb128 .Lfunc_end2-.Ltmp97            //   Call between .Ltmp97 and .Lfunc_end2
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end1:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase0:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text.__clang_call_terminate,"axG",@progbits,__clang_call_terminate,comdat
	.hidden	__clang_call_terminate          // -- Begin function __clang_call_terminate
	.weak	__clang_call_terminate
	.p2align	2
	.type	__clang_call_terminate,@function
__clang_call_terminate:                 // @__clang_call_terminate
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	__cxa_begin_catch
	bl	_ZSt9terminatev
.Lfunc_end3:
	.size	__clang_call_terminate, .Lfunc_end3-__clang_call_terminate
	.cfi_endproc
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZZ4mainENK3$_2clEv
	.type	_ZZ4mainENK3$_2clEv,@function
_ZZ4mainENK3$_2clEv:                    // @"_ZZ4mainENK3$_2clEv"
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
	ldr	x8, [x0]
	mov	x19, x0
	mov	w1, #1                          // =0x1
	ldr	w0, [x8, #4]
	bl	dup2
	ldr	x8, [x19]
	ldr	w0, [x8]
	bl	close
	ldr	x8, [x19]
	ldr	w0, [x8, #4]
	bl	close
	adrp	x19, .L.str.26
	add	x19, x19, :lo12:.L.str.26
	mov	w1, wzr
	mov	x0, x19
	bl	printf
	mov	x0, x19
	mov	w1, #1                          // =0x1
	bl	printf
	mov	x0, x19
	mov	w1, #2                          // =0x2
	bl	printf
	mov	x0, x19
	mov	w1, #3                          // =0x3
	bl	printf
	mov	x0, x19
	mov	w1, #4                          // =0x4
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	printf
.Lfunc_end4:
	.size	_ZZ4mainENK3$_2clEv, .Lfunc_end4-_ZZ4mainENK3$_2clEv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZZ4mainENK3$_3clEv
	.type	_ZZ4mainENK3$_3clEv,@function
_ZZ4mainENK3$_3clEv:                    // @"_ZZ4mainENK3$_3clEv"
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
	.cfi_remember_state
	ldr	x8, [x0]
	mov	x19, x0
	mov	w1, wzr
	ldr	w0, [x8]
	bl	dup2
	ldr	x8, [x19]
	ldr	w0, [x8]
	bl	close
	ldr	x8, [x19]
	ldr	w0, [x8, #4]
	bl	close
	adrp	x8, stdout
	ldr	x0, [x8, :lo12:stdout]
	bl	fflush
	bl	fork
	cbz	w0, .LBB5_5
// %bb.1:
	sub	x1, x29, #4
	mov	w2, wzr
	bl	waitpid
	adrp	x20, stdin
	add	x0, sp, #12
	mov	w1, #64                         // =0x40
	ldr	x2, [x20, :lo12:stdin]
	bl	fgets
	cbz	x0, .LBB5_4
// %bb.2:
	adrp	x19, .L.str.27
	add	x19, x19, :lo12:.L.str.27
.LBB5_3:                                // =>This Inner Loop Header: Depth=1
	ldurb	w1, [x29, #-3]
	add	x2, sp, #12
	mov	x0, x19
	bl	printf
	ldr	x2, [x20, :lo12:stdin]
	add	x0, sp, #12
	mov	w1, #64                         // =0x40
	bl	fgets
	cbnz	x0, .LBB5_3
.LBB5_4:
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
.LBB5_5:
	.cfi_restore_state
	bl	_ZZZ4mainENK3$_3clEvENKUlvE_clEv
.Lfunc_end5:
	.size	_ZZ4mainENK3$_3clEv, .Lfunc_end5-_ZZ4mainENK3$_3clEv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZZZ4mainENK3$_3clEvENKUlvE_clEv
	.type	_ZZZ4mainENK3$_3clEvENKUlvE_clEv,@function
_ZZZ4mainENK3$_3clEvENKUlvE_clEv:       // @"_ZZZ4mainENK3$_3clEvENKUlvE_clEv"
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	w0, #7                          // =0x7
	bl	exit
.Lfunc_end6:
	.size	_ZZZ4mainENK3$_3clEvENKUlvE_clEv, .Lfunc_end6-_ZZZ4mainENK3$_3clEvENKUlvE_clEv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZZ4mainENK3$_7clEv
	.type	_ZZ4mainENK3$_7clEv,@function
_ZZ4mainENK3$_7clEv:                    // @"_ZZ4mainENK3$_7clEv"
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
	ldr	x8, [x0]
	mov	x19, x0
	ldr	w0, [x8]
	bl	close
	ldr	x8, [x19]
	adrp	x1, .L.str.11
	add	x1, x1, :lo12:.L.str.11
	mov	w2, #1                          // =0x1
	ldr	w0, [x8, #4]
	bl	write
	adrp	x0, .L.str.28
	add	x0, x0, :lo12:.L.str.28
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	puts
.Lfunc_end7:
	.size	_ZZ4mainENK3$_7clEv, .Lfunc_end7-_ZZ4mainENK3$_7clEv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZZ4mainENK3$_8clEv
	.type	_ZZ4mainENK3$_8clEv,@function
_ZZ4mainENK3$_8clEv:                    // @"_ZZ4mainENK3$_8clEv"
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
	ldr	x8, [x0]
	mov	w10, #26209                     // =0x6661
	mov	w9, #114                        // =0x72
	movk	w10, #25972, lsl #16
	mov	x19, x0
	mov	w3, #1                          // =0x1
	ldr	x8, [x8]
	strh	w9, [x8, #4]
	str	w10, [x8]
	ldp	x8, x9, [x0]
	adrp	x0, .L.str.30
	add	x0, x0, :lo12:.L.str.30
	ldr	x1, [x8]
	ldr	x2, [x9]
	bl	printf
	ldr	x8, [x19, #16]
	adrp	x1, .L.str.31
	add	x1, x1, :lo12:.L.str.31
	mov	w2, #6                          // =0x6
	ldr	w0, [x8]
	bl	write
	ldr	x8, [x19, #8]
	ldr	x0, [x8]
	mov	w1, #4096                       // =0x1000
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	munmap
.Lfunc_end8:
	.size	_ZZ4mainENK3$_8clEv, .Lfunc_end8-_ZZ4mainENK3$_8clEv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZZ4mainENK3$_9clEv
	.type	_ZZ4mainENK3$_9clEv,@function
_ZZ4mainENK3$_9clEv:                    // @"_ZZ4mainENK3$_9clEv"
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	ldr	x8, [x0]
	ldr	w8, [x8]
	add	w8, w8, w8, lsl #2
	lsl	w0, w8, #1
	bl	_exit
.Lfunc_end9:
	.size	_ZZ4mainENK3$_9clEv, .Lfunc_end9-_ZZ4mainENK3$_9clEv
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d\n"
	.size	.L.str, 4

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"changed"
	.size	.L.str.1, 8

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"parent has %d\n"
	.size	.L.str.2, 15

	.type	_ZL6shared,@object              // @_ZL6shared
	.data
	.p2align	2, 0x0
_ZL6shared:
	.word	5                               // 0x5
	.size	_ZL6shared, 4

	.type	.L.str.3,@object                // @.str.3
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.3:
	.asciz	"wrote %zd\n"
	.size	.L.str.3, 11

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"%zd %s\n"
	.size	.L.str.4, 8

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"then %zd\n"
	.size	.L.str.5, 10

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"sum"
	.size	.L.str.6, 4

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"abort"
	.size	.L.str.7, 6

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"fault"
	.size	.L.str.8, 6

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"loop"
	.size	.L.str.9, 5

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"broken"
	.size	.L.str.10, 7

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"x"
	.size	.L.str.11, 2

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"/tmp/lasm-processes"
	.size	.L.str.12, 20

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"before"
	.size	.L.str.13, 7

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"mapped"
	.size	.L.str.14, 7

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"parent"
	.size	.L.str.15, 7

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"%s %s %s\n"
	.size	.L.str.16, 10

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"%s: exit %d\n"
	.size	.L.str.17, 13

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"%s: signal %d\n"
	.size	.L.str.18, 15

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"%ld %d\n"
	.size	.L.str.19, 8

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"child has %d, a parent %d\n"
	.size	.L.str.20, 27

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	" bytes, "
	.size	.L.str.21, 9

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"basic_string::append"
	.size	.L.str.24, 21

	.type	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits,@object // @__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits:
	.asciz	"00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899"
	.size	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits, 201

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	"line %d\n"
	.size	.L.str.26, 9

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"%d: %s"
	.size	.L.str.27, 7

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"not here"
	.size	.L.str.28, 9

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"after"
	.size	.L.str.29, 6

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"%s %s %d\n"
	.size	.L.str.30, 10

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	"child "
	.size	.L.str.31, 7

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	"vector::_M_realloc_insert"
	.size	.L.str.32, 26

	.hidden	DW.ref.__gxx_personality_v0
	.weak	DW.ref.__gxx_personality_v0
	.section	.data.DW.ref.__gxx_personality_v0,"awG",@progbits,DW.ref.__gxx_personality_v0,comdat
	.p2align	3, 0x0
	.type	DW.ref.__gxx_personality_v0,@object
	.size	DW.ref.__gxx_personality_v0, 8
DW.ref.__gxx_personality_v0:
	.xword	__gxx_personality_v0
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym __gxx_personality_v0
	.addrsig_sym _Unwind_Resume

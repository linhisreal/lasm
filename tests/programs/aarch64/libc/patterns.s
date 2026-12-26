	.text
	.file	"patterns.cpp"
	.section	.text._ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev,"axG",@progbits,_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev,comdat
	.weak	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev // -- Begin function _ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	.p2align	2
	.type	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev,@function
_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev: // @_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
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
	.cfi_remember_state
	ldp	x19, x21, [x0]
	cmp	x19, x21
	b.eq	.LBB0_6
// %bb.1:
	mov	x20, x0
	b	.LBB0_3
.LBB0_2:                                //   in Loop: Header=BB0_3 Depth=1
	add	x19, x19, #16
	cmp	x19, x21
	b.eq	.LBB0_5
.LBB0_3:                                // =>This Inner Loop Header: Depth=1
	ldr	x0, [x19], #16
	cmp	x0, x19
	b.eq	.LBB0_2
// %bb.4:                               //   in Loop: Header=BB0_3 Depth=1
	bl	_ZdlPv
	b	.LBB0_2
.LBB0_5:
	ldr	x19, [x20]
.LBB0_6:
	cbz	x19, .LBB0_8
// %bb.7:
	mov	x0, x19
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
	b	_ZdlPv
.LBB0_8:
	.cfi_restore_state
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
	.size	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev, .Lfunc_end0-_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	.cfi_endproc
                                        // -- End function
	.text
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
.Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception0
// %bb.0:
	sub	sp, sp, #224
	.cfi_def_cfa_offset 224
	stp	x29, x30, [sp, #144]            // 16-byte Folded Spill
	str	x25, [sp, #160]                 // 8-byte Folded Spill
	stp	x24, x23, [sp, #176]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #192]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #208]            // 16-byte Folded Spill
	add	x29, sp, #144
	.cfi_def_cfa w29, 80
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w24, -48
	.cfi_offset w25, -64
	.cfi_offset w30, -72
	.cfi_offset w29, -80
	.cfi_remember_state
	adrp	x8, stdout
	mov	x1, xzr
	mov	w2, #2                          // =0x2
	ldr	x0, [x8, :lo12:stdout]
	mov	x3, xzr
	mov	w25, #2                         // =0x2
	bl	setvbuf
	adrp	x8, .L__const.main.folder
	add	x8, x8, :lo12:.L__const.main.folder
	sub	x0, x29, #64
	ldr	q0, [x8]
	ldur	q1, [x8, #9]
	stur	q0, [x29, #-64]
	stur	q1, [x29, #-55]
	bl	mkdtemp
	sub	x0, x29, #64
	bl	chdir
	adrp	x19, _ZL3topB5cxx11
	add	x19, x19, :lo12:_ZL3topB5cxx11
	sub	x0, x29, #64
	ldr	x20, [x19, #8]
	bl	strlen
	mov	x4, x0
	sub	x3, x29, #64
	mov	x0, x19
	mov	x1, xzr
	mov	x2, x20
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm
	adrp	x19, .L.str
	add	x19, x19, :lo12:.L.str
	mov	w1, #493                        // =0x1ed
	mov	x0, x19
	bl	mkdir
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	mov	w1, #493                        // =0x1ed
	bl	mkdir
	adrp	x20, .L.str.3
	add	x20, x20, :lo12:.L.str.3
	mov	w1, #493                        // =0x1ed
	mov	x0, x20
	bl	mkdir
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	mov	w1, #493                        // =0x1ed
	bl	mkdir
	adrp	x0, .L.str.5
	add	x0, x0, :lo12:.L.str.5
	mov	w1, #493                        // =0x1ed
	bl	mkdir
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	mov	w1, #65                         // =0x41
	mov	w2, #420                        // =0x1a4
	bl	open
	bl	close
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	mov	w1, #65                         // =0x41
	mov	w2, #420                        // =0x1a4
	bl	open
	bl	close
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	mov	w1, #65                         // =0x41
	mov	w2, #420                        // =0x1a4
	bl	open
	bl	close
	adrp	x0, .L.str.9
	add	x0, x0, :lo12:.L.str.9
	mov	w1, #65                         // =0x41
	mov	w2, #420                        // =0x1a4
	bl	open
	bl	close
	adrp	x0, .L.str.10
	add	x0, x0, :lo12:.L.str.10
	mov	w1, #65                         // =0x41
	mov	w2, #420                        // =0x1a4
	bl	open
	bl	close
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	mov	w1, #65                         // =0x41
	mov	w2, #420                        // =0x1a4
	bl	open
	bl	close
	adrp	x22, .L.str.12
	add	x22, x22, :lo12:.L.str.12
	mov	w1, #65                         // =0x41
	mov	x0, x22
	mov	w2, #420                        // =0x1a4
	bl	open
	bl	close
	adrp	x0, .L.str.13
	add	x0, x0, :lo12:.L.str.13
	mov	w1, #65                         // =0x41
	mov	w2, #420                        // =0x1a4
	bl	open
	bl	close
	adrp	x0, .L.str.14
	add	x0, x0, :lo12:.L.str.14
	mov	w1, #65                         // =0x41
	mov	w2, #420                        // =0x1a4
	bl	open
	bl	close
	adrp	x0, .L.str.15
	add	x0, x0, :lo12:.L.str.15
	mov	w1, #65                         // =0x41
	mov	w2, #420                        // =0x1a4
	bl	open
	bl	close
	adrp	x21, .L.str.17
	add	x21, x21, :lo12:.L.str.17
	mov	x0, x19
	mov	x1, x21
	bl	symlink
	adrp	x23, .L.str.19
	add	x23, x23, :lo12:.L.str.19
	adrp	x0, .L.str.18
	add	x0, x0, :lo12:.L.str.18
	mov	x1, x23
	bl	symlink
	adrp	x1, .L.str.20
	add	x1, x1, :lo12:.L.str.20
	mov	x0, x22
	bl	fopen
	mov	x22, x0
	adrp	x0, .L.str.21
	add	x0, x0, :lo12:.L.str.21
	mov	w1, #10                         // =0xa
	mov	w2, #1                          // =0x1
	mov	x3, x22
	bl	fwrite
	mov	x0, x22
	bl	fclose
	adrp	x22, .L.str.22
	add	x22, x22, :lo12:.L.str.22
	mov	w1, wzr
	mov	x0, x22
	bl	_ZL5globsPKci
	mov	x0, x22
	mov	w1, #2                          // =0x2
	bl	_ZL5globsPKci
	adrp	x0, .L.str.23
	add	x0, x0, :lo12:.L.str.23
	mov	w1, wzr
	bl	_ZL5globsPKci
	adrp	x0, .L.str.24
	add	x0, x0, :lo12:.L.str.24
	mov	w1, wzr
	bl	_ZL5globsPKci
	adrp	x0, .L.str.25
	add	x0, x0, :lo12:.L.str.25
	mov	w1, wzr
	bl	_ZL5globsPKci
	adrp	x0, .L.str.26
	add	x0, x0, :lo12:.L.str.26
	mov	w1, wzr
	bl	_ZL5globsPKci
	adrp	x0, .L.str.27
	add	x0, x0, :lo12:.L.str.27
	mov	w1, #1024                       // =0x400
	bl	_ZL5globsPKci
	adrp	x0, .L.str.28
	add	x0, x0, :lo12:.L.str.28
	mov	w1, #1024                       // =0x400
	bl	_ZL5globsPKci
	adrp	x22, .L.str.29
	add	x22, x22, :lo12:.L.str.29
	mov	w1, wzr
	mov	x0, x22
	bl	_ZL5globsPKci
	mov	x0, x22
	mov	w1, #16                         // =0x10
	bl	_ZL5globsPKci
	adrp	x0, .L.str.30
	add	x0, x0, :lo12:.L.str.30
	mov	w1, #2048                       // =0x800
	bl	_ZL5globsPKci
	adrp	x0, .L.str.31
	add	x0, x0, :lo12:.L.str.31
	mov	w1, wzr
	bl	_ZL5globsPKci
	adrp	x0, .L.str.32
	add	x0, x0, :lo12:.L.str.32
	mov	w1, wzr
	bl	_ZL5globsPKci
	adrp	x0, .L.str.33
	add	x0, x0, :lo12:.L.str.33
	adrp	x1, .L.str.34
	add	x1, x1, :lo12:.L.str.34
	mov	w2, #1                          // =0x1
	bl	setenv
	adrp	x0, .L.str.35
	add	x0, x0, :lo12:.L.str.35
	mov	w1, #4112                       // =0x1010
	bl	_ZL5globsPKci
	adrp	x0, .L.str.36
	add	x0, x0, :lo12:.L.str.36
	add	x3, sp, #8
	mov	w1, #8                          // =0x8
	mov	x2, xzr
	str	x25, [sp, #24]
	bl	glob
	adrp	x0, .L.str.37
	add	x0, x0, :lo12:.L.str.37
	add	x3, sp, #8
	mov	w1, #40                         // =0x28
	mov	x2, xzr
	bl	glob
	ldr	x8, [sp, #16]
	ldr	w1, [sp, #8]
	adrp	x0, .L.str.38
	add	x0, x0, :lo12:.L.str.38
	ldr	x9, [x8]
	ldr	x3, [x8, #16]
	ldr	x4, [x8, #32]
	cmp	x9, #0
	cset	w2, eq
	bl	printf
	add	x0, sp, #8
	bl	globfree
	adrp	x0, .L.str.39
	add	x0, x0, :lo12:.L.str.39
	adrp	x1, .L.str.40
	add	x1, x1, :lo12:.L.str.40
	mov	w2, #1                          // =0x1
	bl	setenv
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	bl	unsetenv
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	mov	w1, wzr
	bl	_ZL5wordsPKci
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	mov	w1, wzr
	bl	_ZL5wordsPKci
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	mov	w1, wzr
	bl	_ZL5wordsPKci
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	mov	w1, wzr
	bl	_ZL5wordsPKci
	adrp	x0, .L.str.46
	add	x0, x0, :lo12:.L.str.46
	mov	w1, #4                          // =0x4
	bl	_ZL5wordsPKci
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	mov	w1, #32                         // =0x20
	bl	_ZL5wordsPKci
	adrp	x0, .L.str.48
	add	x0, x0, :lo12:.L.str.48
	mov	w1, wzr
	bl	_ZL5wordsPKci
	adrp	x0, .L.str.49
	add	x0, x0, :lo12:.L.str.49
	mov	w1, wzr
	bl	_ZL5wordsPKci
	adrp	x22, .L.str.50
	add	x22, x22, :lo12:.L.str.50
	mov	w1, wzr
	mov	x0, x22
	bl	_ZL5wordsPKci
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	adrp	x1, .L.str.52
	add	x1, x1, :lo12:.L.str.52
	bl	symlink
	adrp	x24, _ZL4tellPKcPK4statiP3FTW
	add	x24, x24, :lo12:_ZL4tellPKcPK4statiP3FTW
	mov	x0, x19
	mov	x1, x24
	mov	w2, #8                          // =0x8
	mov	w3, #1                          // =0x1
	bl	nftw
	mov	w1, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	bl	_ZL4showPKci
	adrp	x0, .L.str.55
	add	x0, x0, :lo12:.L.str.55
	mov	x1, x24
	mov	w2, #8                          // =0x8
	mov	w3, #13                         // =0xd
	bl	nftw
	mov	w1, w0
	adrp	x0, .L.str.54
	add	x0, x0, :lo12:.L.str.54
	bl	_ZL4showPKci
	mov	x0, x19
	mov	x1, x24
	mov	w2, #8                          // =0x8
	mov	w3, #5                          // =0x5
	bl	nftw
	mov	w1, w0
	adrp	x0, .L.str.56
	add	x0, x0, :lo12:.L.str.56
	bl	_ZL4showPKci
	mov	x0, x23
	mov	x1, x24
	mov	w2, #8                          // =0x8
	mov	w3, wzr
	bl	nftw
	mov	w1, w0
	adrp	x0, .L.str.57
	add	x0, x0, :lo12:.L.str.57
	bl	_ZL4showPKci
	adrp	x1, _ZL4skipPKcPK4statiP3FTW
	add	x1, x1, :lo12:_ZL4skipPKcPK4statiP3FTW
	mov	x0, x19
	mov	w2, #8                          // =0x8
	mov	w3, #17                         // =0x11
	bl	nftw
	mov	w1, w0
	adrp	x0, .L.str.58
	add	x0, x0, :lo12:.L.str.58
	bl	_ZL4showPKci
	adrp	x23, _ZL5olderPKcPK4stati
	add	x23, x23, :lo12:_ZL5olderPKcPK4stati
	mov	x0, x20
	mov	x1, x23
	mov	w2, #8                          // =0x8
	bl	ftw
	mov	w1, w0
	adrp	x0, .L.str.59
	add	x0, x0, :lo12:.L.str.59
	bl	_ZL4showPKci
	mov	x0, x21
	mov	x1, x23
	mov	w2, #8                          // =0x8
	bl	ftw
	mov	w1, w0
	adrp	x0, .L.str.60
	add	x0, x0, :lo12:.L.str.60
	bl	_ZL4showPKci
	adrp	x20, _ZL5stopsPKcPK4stati
	add	x20, x20, :lo12:_ZL5stopsPKcPK4stati
	mov	x0, x19
	mov	x1, x20
	mov	w2, #8                          // =0x8
	bl	ftw
	mov	w1, w0
	adrp	x0, .L.str.61
	add	x0, x0, :lo12:.L.str.61
	bl	_ZL4showPKci
	adrp	x19, .L.str.63
	add	x19, x19, :lo12:.L.str.63
	mov	x1, x20
	mov	x0, x19
	mov	w2, #8                          // =0x8
	bl	ftw
	mov	w1, w0
	adrp	x0, .L.str.62
	add	x0, x0, :lo12:.L.str.62
	bl	_ZL4showPKci
	adrp	x0, .L.str.64
	add	x0, x0, :lo12:.L.str.64
	bl	chdir
	adrp	x1, _ZZ4mainEN3$_08__invokeEPKcPK4statiP3FTW
	add	x1, x1, :lo12:_ZZ4mainEN3$_08__invokeEPKcPK4statiP3FTW
	sub	x0, x29, #64
	mov	w2, #8                          // =0x8
	mov	w3, #9                          // =0x9
	bl	nftw
	mov	w1, w0
	adrp	x0, .L.str.65
	add	x0, x0, :lo12:.L.str.65
	bl	printf
	sub	x0, x29, #64
	mov	w1, wzr
	bl	access
	mov	w1, w0
	adrp	x0, .L.str.66
	add	x0, x0, :lo12:.L.str.66
	bl	printf
	adrp	x20, .L.str.67
	add	x20, x20, :lo12:.L.str.67
	adrp	x1, .L.str.68
	add	x1, x1, :lo12:.L.str.68
	adrp	x2, .L.str.69
	add	x2, x2, :lo12:.L.str.69
	mov	x0, x20
	mov	w3, #4                          // =0x4
	mov	w4, #100                        // =0x64
	bl	_ZL7convertPKcS0_S0_mm
	adrp	x21, .L.str.71
	add	x21, x21, :lo12:.L.str.71
	adrp	x0, .L.str.70
	add	x0, x0, :lo12:.L.str.70
	mov	x1, x20
	mov	x2, x21
	mov	w3, #5                          // =0x5
	mov	w4, #100                        // =0x64
	bl	_ZL7convertPKcS0_S0_mm
	adrp	x23, .L.str.72
	add	x23, x23, :lo12:.L.str.72
	adrp	x2, .L.str.73
	add	x2, x2, :lo12:.L.str.73
	mov	x0, x23
	mov	x1, x20
	mov	w3, #5                          // =0x5
	mov	w4, #100                        // =0x64
	bl	_ZL7convertPKcS0_S0_mm
	adrp	x2, .L.str.74
	add	x2, x2, :lo12:.L.str.74
	mov	x0, x20
	mov	x1, x23
	mov	w3, #8                          // =0x8
	mov	w4, #100                        // =0x64
	bl	_ZL7convertPKcS0_S0_mm
	adrp	x0, .L.str.75
	add	x0, x0, :lo12:.L.str.75
	adrp	x2, .L.str.76
	add	x2, x2, :lo12:.L.str.76
	mov	x1, x20
	mov	w3, #3                          // =0x3
	mov	w4, #100                        // =0x64
	bl	_ZL7convertPKcS0_S0_mm
	adrp	x0, .L.str.77
	add	x0, x0, :lo12:.L.str.77
	adrp	x2, .L.str.78
	add	x2, x2, :lo12:.L.str.78
	mov	x1, x20
	mov	w3, #6                          // =0x6
	mov	w4, #100                        // =0x64
	bl	_ZL7convertPKcS0_S0_mm
	adrp	x1, .L.str.79
	add	x1, x1, :lo12:.L.str.79
	adrp	x2, .L.str.80
	add	x2, x2, :lo12:.L.str.80
	mov	x0, x20
	mov	w3, #3                          // =0x3
	mov	w4, #100                        // =0x64
	bl	_ZL7convertPKcS0_S0_mm
	adrp	x0, .L.str.81
	add	x0, x0, :lo12:.L.str.81
	adrp	x2, .L.str.82
	add	x2, x2, :lo12:.L.str.82
	mov	x1, x20
	mov	w3, #6                          // =0x6
	mov	w4, #100                        // =0x64
	bl	_ZL7convertPKcS0_S0_mm
	adrp	x23, .L.str.83
	add	x23, x23, :lo12:.L.str.83
	adrp	x2, .L.str.84
	add	x2, x2, :lo12:.L.str.84
	mov	x0, x23
	mov	x1, x20
	mov	w3, #15                         // =0xf
	mov	w4, #100                        // =0x64
	bl	_ZL7convertPKcS0_S0_mm
	adrp	x0, .L.str.85
	add	x0, x0, :lo12:.L.str.85
	adrp	x2, .L.str.86
	add	x2, x2, :lo12:.L.str.86
	mov	x1, x20
	mov	w3, #5                          // =0x5
	mov	w4, #100                        // =0x64
	bl	_ZL7convertPKcS0_S0_mm
	adrp	x24, .L.str.87
	add	x24, x24, :lo12:.L.str.87
	adrp	x2, .L.str.88
	add	x2, x2, :lo12:.L.str.88
	mov	x0, x24
	mov	x1, x20
	mov	w3, #3                          // =0x3
	mov	w4, #100                        // =0x64
	bl	_ZL7convertPKcS0_S0_mm
	adrp	x2, .L.str.89
	add	x2, x2, :lo12:.L.str.89
	mov	x0, x24
	mov	x1, x20
	mov	w3, #2                          // =0x2
	mov	w4, #100                        // =0x64
	bl	_ZL7convertPKcS0_S0_mm
	adrp	x2, .L.str.90
	add	x2, x2, :lo12:.L.str.90
	mov	x0, x24
	mov	x1, x20
	mov	w3, #6                          // =0x6
	mov	w4, #5                          // =0x5
	bl	_ZL7convertPKcS0_S0_mm
	adrp	x0, .L.str.91
	add	x0, x0, :lo12:.L.str.91
	adrp	x1, .L.str.92
	add	x1, x1, :lo12:.L.str.92
	adrp	x2, .L.str.93
	add	x2, x2, :lo12:.L.str.93
	mov	w3, #1                          // =0x1
	mov	w4, #100                        // =0x64
	bl	_ZL7convertPKcS0_S0_mm
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	mov	x3, xzr
	mov	w4, #100                        // =0x64
	bl	_ZL7convertPKcS0_S0_mm
	adrp	x1, .L.str.94
	add	x1, x1, :lo12:.L.str.94
	mov	w0, #6                          // =0x6
	bl	setlocale
	mov	x0, x23
	mov	x1, x20
	mov	x2, x21
	mov	w3, #5                          // =0x5
	mov	w4, #100                        // =0x64
	bl	_ZL7convertPKcS0_S0_mm
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	mov	w1, #32                         // =0x20
	mov	w2, #8                          // =0x8
	bl	openlog
	mov	w0, #1                          // =0x1
	mov	w1, #2                          // =0x2
	bl	dup2
	adrp	x1, .L.str.115
	add	x1, x1, :lo12:.L.str.115
	mov	w0, #6                          // =0x6
	mov	w2, #5                          // =0x5
	bl	syslog
	mov	w0, #31                         // =0x1f
	bl	setlogmask
	mov	w1, w0
	adrp	x0, .L.str.116
	add	x0, x0, :lo12:.L.str.116
	bl	printf
	adrp	x1, .L.str.117
	add	x1, x1, :lo12:.L.str.117
	mov	w0, #6                          // =0x6
	bl	syslog
	bl	__errno_location
	str	w25, [x0]
	adrp	x1, .L.str.118
	add	x1, x1, :lo12:.L.str.118
	mov	w0, #3                          // =0x3
	bl	syslog
	sub	x8, x29, #32
	sub	x0, x29, #32
	mov	w1, #1500                       // =0x5dc
	add	x19, x8, #16
	mov	w2, #120                        // =0x78
	stur	x19, [x29, #-32]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc
	ldur	x2, [x29, #-32]
	mov	w8, #33                         // =0x21
	strb	w8, [x2, #1499]
.Ltmp0:
	adrp	x1, .L.str.119
	add	x1, x1, :lo12:.L.str.119
	mov	w0, #3                          // =0x3
	bl	syslog
.Ltmp1:
// %bb.1:
.Ltmp2:
	bl	closelog
.Ltmp3:
// %bb.2:
	ldur	x0, [x29, #-32]
	cmp	x0, x19
	b.eq	.LBB1_4
// %bb.3:
	bl	_ZdlPv
.LBB1_4:
	mov	w0, wzr
	.cfi_def_cfa wsp, 224
	ldp	x20, x19, [sp, #208]            // 16-byte Folded Reload
	ldr	x25, [sp, #160]                 // 8-byte Folded Reload
	ldp	x22, x21, [sp, #192]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #176]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #144]            // 16-byte Folded Reload
	add	sp, sp, #224
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w24
	.cfi_restore w25
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB1_5:
	.cfi_restore_state
.Ltmp4:
	ldur	x8, [x29, #-32]
	cmp	x8, x19
	mov	x19, x0
	b.eq	.LBB1_7
// %bb.6:
	mov	x0, x8
	bl	_ZdlPv
.LBB1_7:
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table1:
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
	.uleb128 .Ltmp3-.Lfunc_begin0           // >> Call Site 3 <<
	.uleb128 .Lfunc_end1-.Ltmp3             //   Call between .Ltmp3 and .Lfunc_end1
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end0:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZL5globsPKci
	.type	_ZL5globsPKci,@function
_ZL5globsPKci:                          // @_ZL5globsPKci
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #128
	.cfi_def_cfa_offset 128
	stp	x29, x30, [sp, #80]             // 16-byte Folded Spill
	str	x21, [sp, #96]                  // 8-byte Folded Spill
	stp	x20, x19, [sp, #112]            // 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	movi	v0.2d, #0000000000000000
	mov	x3, sp
	mov	x2, xzr
	mov	x20, x0
	str	xzr, [sp, #64]
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	bl	glob
	mov	w19, w0
	adrp	x0, .L.str.95
	add	x0, x0, :lo12:.L.str.95
	mov	x1, x20
	mov	w2, w19
	bl	printf
	cbnz	w19, .LBB2_4
// %bb.1:
	ldr	x8, [sp]
	cbz	x8, .LBB2_4
// %bb.2:
	mov	x21, xzr
	adrp	x20, .L.str.96
	add	x20, x20, :lo12:.L.str.96
.LBB2_3:                                // =>This Inner Loop Header: Depth=1
	ldr	x8, [sp, #8]
	mov	x0, x20
	ldr	x1, [x8, x21, lsl #3]
	bl	printf
	ldr	x8, [sp]
	add	x21, x21, #1
	cmp	x21, x8
	b.lo	.LBB2_3
.LBB2_4:
	mov	w0, #10                         // =0xa
	bl	putchar
	cbnz	w19, .LBB2_6
// %bb.5:
	mov	x0, sp
	bl	globfree
.LBB2_6:
	.cfi_def_cfa wsp, 128
	ldp	x20, x19, [sp, #112]            // 16-byte Folded Reload
	ldr	x21, [sp, #96]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp, #80]             // 16-byte Folded Reload
	add	sp, sp, #128
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end2:
	.size	_ZL5globsPKci, .Lfunc_end2-_ZL5globsPKci
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL5wordsPKci
	.type	_ZL5wordsPKci,@function
_ZL5wordsPKci:                          // @_ZL5wordsPKci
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
	mov	w2, w1
	add	x1, sp, #8
	mov	x20, x0
	bl	wordexp
	mov	w19, w0
	adrp	x0, .L.str.95
	add	x0, x0, :lo12:.L.str.95
	mov	x1, x20
	mov	w2, w19
	bl	printf
	cbnz	w19, .LBB3_4
// %bb.1:
	ldr	x8, [sp, #8]
	cbz	x8, .LBB3_4
// %bb.2:
	mov	x21, xzr
	adrp	x20, .L.str.98
	add	x20, x20, :lo12:.L.str.98
.LBB3_3:                                // =>This Inner Loop Header: Depth=1
	ldr	x8, [sp, #16]
	mov	x0, x20
	ldr	x1, [x8, x21, lsl #3]
	bl	printf
	ldr	x8, [sp, #8]
	add	x21, x21, #1
	cmp	x21, x8
	b.lo	.LBB3_3
.LBB3_4:
	mov	w0, #10                         // =0xa
	bl	putchar
	cbnz	w19, .LBB3_6
// %bb.5:
	add	x0, sp, #8
	bl	wordfree
.LBB3_6:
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
.Lfunc_end3:
	.size	_ZL5wordsPKci, .Lfunc_end3-_ZL5wordsPKci
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL4showPKci
	.type	_ZL4showPKci,@function
_ZL4showPKci:                           // @_ZL4showPKci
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
	mov	w2, w1
	mov	x1, x0
	adrp	x0, .L.str.99
	add	x0, x0, :lo12:.L.str.99
	bl	printf
	adrp	x22, _ZL4seenB5cxx11
	add	x22, x22, :lo12:_ZL4seenB5cxx11
	ldp	x21, x19, [x22]
	cmp	x21, x19
	b.eq	.LBB4_6
// %bb.1:
	sub	x20, x19, x21
	mov	w9, #126                        // =0x7e
	mov	x0, x21
	asr	x8, x20, #5
	mov	x1, x19
	clz	x8, x8
	sub	x2, x9, x8, lsl #1
	bl	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_
	cmp	x20, #513
	b.lt	.LBB4_5
// %bb.2:
	add	x20, x21, #512
	mov	x0, x21
	mov	x1, x20
	bl	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_
	cmp	x20, x19
	b.eq	.LBB4_6
// %bb.3:
	mov	x21, x20
.LBB4_4:                                // =>This Inner Loop Header: Depth=1
	mov	x0, x20
	bl	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_
	add	x21, x21, #32
	add	x20, x20, #32
	cmp	x21, x19
	b.ne	.LBB4_4
	b	.LBB4_6
.LBB4_5:
	mov	x0, x21
	mov	x1, x19
	bl	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_
.LBB4_6:
	ldp	x20, x21, [x22]
	cmp	x20, x21
	b.eq	.LBB4_15
// %bb.7:
	adrp	x19, .L.str.100
	add	x19, x19, :lo12:.L.str.100
.LBB4_8:                                // =>This Inner Loop Header: Depth=1
	ldr	x1, [x20], #32
	mov	x0, x19
	bl	printf
	cmp	x20, x21
	b.ne	.LBB4_8
// %bb.9:
	ldp	x19, x20, [x22]
	cmp	x20, x19
	b.eq	.LBB4_15
// %bb.10:
	mov	x21, x19
	b	.LBB4_12
.LBB4_11:                               //   in Loop: Header=BB4_12 Depth=1
	add	x21, x21, #16
	cmp	x21, x20
	b.eq	.LBB4_14
.LBB4_12:                               // =>This Inner Loop Header: Depth=1
	ldr	x0, [x21], #16
	cmp	x0, x21
	b.eq	.LBB4_11
// %bb.13:                              //   in Loop: Header=BB4_12 Depth=1
	bl	_ZdlPv
	b	.LBB4_11
.LBB4_14:
	adrp	x8, _ZL4seenB5cxx11+8
	str	x19, [x8, :lo12:_ZL4seenB5cxx11+8]
.LBB4_15:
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
	ret
.Lfunc_end4:
	.size	_ZL4showPKci, .Lfunc_end4-_ZL4showPKci
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL4tellPKcPK4statiP3FTW
	.type	_ZL4tellPKcPK4statiP3FTW,@function
_ZL4tellPKcPK4statiP3FTW:               // @_ZL4tellPKcPK4statiP3FTW
.Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception1
// %bb.0:
	stp	x29, x30, [sp, #-64]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 64
	stp	x28, x23, [sp, #16]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w28, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	.cfi_remember_state
	sub	sp, sp, #560
	mov	x21, x1
	mov	x22, x0
	add	x0, sp, #52
	mov	w1, #200                        // =0xc8
	mov	x19, x3
	mov	w20, w2
	add	x23, sp, #52
	bl	getcwd
	ldr	w8, [x21, #16]
	adrp	x9, _ZL3topB5cxx11+8
	adrp	x2, .L.str.101
	add	x2, x2, :lo12:.L.str.101
	ldr	x9, [x9, :lo12:_ZL3topB5cxx11+8]
	add	x0, sp, #252
	and	w8, w8, #0xf000
	mov	w1, #300                        // =0x12c
	mov	x3, x22
	ldp	w5, w6, [x19]
	cmp	w8, #4, lsl #12                 // =16384
	add	x8, x23, x9
	mov	w4, w20
	cset	w7, eq
	str	x8, [sp]
	bl	snprintf
	add	x8, sp, #16
	add	x0, sp, #252
	add	x19, x8, #16
	str	x19, [sp, #16]
	bl	strlen
	mov	x20, x0
	mov	x0, x19
	cmp	x20, #16
	stur	x20, [x29, #-8]
	b.lo	.LBB5_2
// %bb.1:
	add	x0, sp, #16
	sub	x1, x29, #8
	mov	x2, xzr
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm
	ldur	x8, [x29, #-8]
	str	x0, [sp, #16]
	str	x8, [sp, #32]
.LBB5_2:
	cbz	x20, .LBB5_6
// %bb.3:
	cmp	x20, #1
	b.ne	.LBB5_5
// %bb.4:
	ldrb	w8, [sp, #252]
	strb	w8, [x0]
	b	.LBB5_6
.LBB5_5:
	add	x1, sp, #252
	mov	x2, x20
	bl	memcpy
.LBB5_6:
	ldur	x8, [x29, #-8]
	ldr	x9, [sp, #16]
	str	x8, [sp, #24]
	strb	wzr, [x9, x8]
	adrp	x8, _ZL4seenB5cxx11+8
	add	x8, x8, :lo12:_ZL4seenB5cxx11+8
	ldp	x20, x8, [x8]
	cmp	x20, x8
	b.eq	.LBB5_9
// %bb.7:
	add	x0, x20, #16
	str	x0, [x20]
	ldr	x8, [sp, #16]
	cmp	x8, x19
	b.eq	.LBB5_12
// %bb.8:
	str	x8, [x20]
	ldp	x21, x8, [sp, #24]
	str	x8, [x20, #16]
	b	.LBB5_13
.LBB5_9:
.Ltmp5:
	adrp	x0, _ZL4seenB5cxx11
	add	x0, x0, :lo12:_ZL4seenB5cxx11
	add	x2, sp, #16
	mov	x1, x20
	bl	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
.Ltmp6:
// %bb.10:
	ldr	x0, [sp, #16]
	cmp	x0, x19
	b.eq	.LBB5_14
// %bb.11:
	bl	_ZdlPv
	b	.LBB5_14
.LBB5_12:
	ldr	x21, [sp, #24]
	mov	x1, x19
	add	x2, x21, #1
	bl	memcpy
.LBB5_13:
	add	x8, x20, #32
	adrp	x9, _ZL4seenB5cxx11+8
	str	x21, [x20, #8]
	str	xzr, [sp, #24]
	str	x8, [x9, :lo12:_ZL4seenB5cxx11+8]
.LBB5_14:
	mov	w0, wzr
	add	sp, sp, #560
	.cfi_def_cfa wsp, 64
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
	ldp	x28, x23, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #64             // 16-byte Folded Reload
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
.LBB5_15:
	.cfi_restore_state
.Ltmp7:
	ldr	x8, [sp, #16]
	cmp	x8, x19
	mov	x19, x0
	b.eq	.LBB5_17
// %bb.16:
	mov	x0, x8
	bl	_ZdlPv
.LBB5_17:
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end5:
	.size	_ZL4tellPKcPK4statiP3FTW, .Lfunc_end5-_ZL4tellPKcPK4statiP3FTW
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table5:
.Lexception1:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.uleb128 .Lfunc_begin1-.Lfunc_begin1    // >> Call Site 1 <<
	.uleb128 .Ltmp5-.Lfunc_begin1           //   Call between .Lfunc_begin1 and .Ltmp5
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp5-.Lfunc_begin1           // >> Call Site 2 <<
	.uleb128 .Ltmp6-.Ltmp5                  //   Call between .Ltmp5 and .Ltmp6
	.uleb128 .Ltmp7-.Lfunc_begin1           //     jumps to .Ltmp7
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp6-.Lfunc_begin1           // >> Call Site 3 <<
	.uleb128 .Lfunc_end5-.Ltmp6             //   Call between .Ltmp6 and .Lfunc_end5
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end1:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZL4skipPKcPK4statiP3FTW
	.type	_ZL4skipPKcPK4statiP3FTW,@function
_ZL4skipPKcPK4statiP3FTW:               // @_ZL4skipPKcPK4statiP3FTW
.Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception2
// %bb.0:
	sub	sp, sp, #96
	.cfi_def_cfa_offset 96
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	str	x23, [sp, #48]                  // 8-byte Folded Spill
	stp	x22, x21, [sp, #64]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	.cfi_remember_state
	mov	x8, sp
	add	x21, x8, #16
	str	x21, [sp]
	cbz	x0, .LBB6_16
// %bb.1:
	mov	x20, x3
	mov	x19, x0
	bl	strlen
	mov	x22, x0
	mov	x0, x21
	cmp	x22, #16
	str	x22, [x29, #24]
	b.lo	.LBB6_3
// %bb.2:
	mov	x0, sp
	add	x1, x29, #24
	mov	x2, xzr
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm
	ldr	x8, [x29, #24]
	str	x0, [sp]
	str	x8, [sp, #16]
.LBB6_3:
	cbz	x22, .LBB6_7
// %bb.4:
	cmp	x22, #1
	b.ne	.LBB6_6
// %bb.5:
	ldrb	w8, [x19]
	strb	w8, [x0]
	b	.LBB6_7
.LBB6_6:
	mov	x1, x19
	mov	x2, x22
	bl	memcpy
.LBB6_7:
	ldr	x8, [x29, #24]
	ldr	x9, [sp]
	str	x8, [sp, #8]
	strb	wzr, [x9, x8]
	adrp	x8, _ZL4seenB5cxx11+8
	add	x8, x8, :lo12:_ZL4seenB5cxx11+8
	ldp	x22, x8, [x8]
	cmp	x22, x8
	b.eq	.LBB6_10
// %bb.8:
	add	x0, x22, #16
	str	x0, [x22]
	ldr	x8, [sp]
	cmp	x8, x21
	b.eq	.LBB6_13
// %bb.9:
	str	x8, [x22]
	ldp	x23, x8, [sp, #8]
	str	x8, [x22, #16]
	b	.LBB6_14
.LBB6_10:
.Ltmp8:
	adrp	x0, _ZL4seenB5cxx11
	add	x0, x0, :lo12:_ZL4seenB5cxx11
	mov	x2, sp
	mov	x1, x22
	bl	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
.Ltmp9:
// %bb.11:
	ldr	x0, [sp]
	cmp	x0, x21
	b.eq	.LBB6_15
// %bb.12:
	bl	_ZdlPv
	b	.LBB6_15
.LBB6_13:
	ldr	x23, [sp, #8]
	mov	x1, x21
	add	x2, x23, #1
	bl	memcpy
.LBB6_14:
	add	x8, x22, #32
	adrp	x9, _ZL4seenB5cxx11+8
	str	x23, [x22, #8]
	str	xzr, [sp, #8]
	str	x8, [x9, :lo12:_ZL4seenB5cxx11+8]
.LBB6_15:
	ldrsw	x8, [x20]
	adrp	x1, .L.str.104
	add	x1, x1, :lo12:.L.str.104
	add	x0, x19, x8
	bl	strcmp
	cmp	w0, #0
	cset	w8, eq
	lsl	w0, w8, #1
	.cfi_def_cfa wsp, 96
	ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
	ldr	x23, [sp, #48]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #96
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB6_16:
	.cfi_restore_state
	adrp	x0, .L.str.103
	add	x0, x0, :lo12:.L.str.103
	bl	_ZSt19__throw_logic_errorPKc
.LBB6_17:
.Ltmp10:
	ldr	x8, [sp]
	mov	x19, x0
	cmp	x8, x21
	b.eq	.LBB6_19
// %bb.18:
	mov	x0, x8
	bl	_ZdlPv
.LBB6_19:
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end6:
	.size	_ZL4skipPKcPK4statiP3FTW, .Lfunc_end6-_ZL4skipPKcPK4statiP3FTW
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table6:
.Lexception2:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end2-.Lcst_begin2
.Lcst_begin2:
	.uleb128 .Lfunc_begin2-.Lfunc_begin2    // >> Call Site 1 <<
	.uleb128 .Ltmp8-.Lfunc_begin2           //   Call between .Lfunc_begin2 and .Ltmp8
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp8-.Lfunc_begin2           // >> Call Site 2 <<
	.uleb128 .Ltmp9-.Ltmp8                  //   Call between .Ltmp8 and .Ltmp9
	.uleb128 .Ltmp10-.Lfunc_begin2          //     jumps to .Ltmp10
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp9-.Lfunc_begin2           // >> Call Site 3 <<
	.uleb128 .Lfunc_end6-.Ltmp9             //   Call between .Ltmp9 and .Lfunc_end6
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end2:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZL5olderPKcPK4stati
	.type	_ZL5olderPKcPK4stati,@function
_ZL5olderPKcPK4stati:                   // @_ZL5olderPKcPK4stati
.Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception3
// %bb.0:
	sub	sp, sp, #320
	.cfi_def_cfa_offset 320
	stp	x29, x30, [sp, #224]            // 16-byte Folded Spill
	stp	x28, x27, [sp, #240]            // 16-byte Folded Spill
	stp	x26, x25, [sp, #256]            // 16-byte Folded Spill
	stp	x24, x23, [sp, #272]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #288]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #304]            // 16-byte Folded Spill
	add	x29, sp, #224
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
	add	x8, sp, #64
	add	x23, x8, #16
	str	x23, [sp, #64]
	cbz	x0, .LBB7_92
// %bb.1:
	mov	w21, w2
	mov	x20, x1
	mov	x19, x0
	bl	strlen
	mov	x22, x0
	mov	x0, x23
	cmp	x22, #16
	str	x22, [sp, #32]
	b.lo	.LBB7_3
// %bb.2:
	add	x0, sp, #64
	add	x1, sp, #32
	mov	x2, xzr
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm
	ldr	x8, [sp, #32]
	str	x0, [sp, #64]
	str	x8, [sp, #80]
.LBB7_3:
	cbz	x22, .LBB7_7
// %bb.4:
	cmp	x22, #1
	b.ne	.LBB7_6
// %bb.5:
	ldrb	w8, [x19]
	strb	w8, [x0]
	b	.LBB7_7
.LBB7_6:
	mov	x1, x19
	mov	x2, x22
	bl	memcpy
.LBB7_7:
	ldr	x8, [sp, #32]
	ldr	x9, [sp, #64]
	str	x8, [sp, #72]
	strb	wzr, [x9, x8]
	mov	x9, #4611686018427387903        // =0x3fffffffffffffff
	ldr	x8, [sp, #72]
	cmp	x8, x9
	b.eq	.LBB7_93
// %bb.8:
.Ltmp11:
	adrp	x1, .L.str.105
	add	x1, x1, :lo12:.L.str.105
	add	x0, sp, #64
	mov	w2, #1                          // =0x1
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm
.Ltmp12:
// %bb.9:
	add	x8, sp, #96
	mov	x24, x0
	add	x19, x8, #16
	str	x19, [sp, #96]
	ldr	x1, [x24], #16
	cmp	x1, x24
	b.eq	.LBB7_11
// %bb.10:
	ldr	x8, [x0, #16]
	str	x1, [sp, #96]
	str	x8, [sp, #112]
	ldr	x22, [x0, #8]
	b	.LBB7_12
.LBB7_11:
	ldr	x22, [x0, #8]
	mov	x25, x0
	mov	x0, x19
	add	x2, x22, #1
	bl	memcpy
	mov	x0, x25
.LBB7_12:
	cmp	w21, #0
	str	x22, [sp, #104]
	cneg	w22, w21, mi
	stp	x24, xzr, [x0]
	cmp	w22, #10
	strb	wzr, [x0, #16]
	b.hs	.LBB7_14
// %bb.13:
	mov	w25, #1                         // =0x1
	b	.LBB7_22
.LBB7_14:
	mov	w8, #34464                      // =0x86a0
	mov	w9, #5977                       // =0x1759
	mov	w25, #4                         // =0x4
	movk	w8, #1, lsl #16
	movk	w9, #53687, lsl #16
	mov	w10, w22
.LBB7_15:                               // =>This Inner Loop Header: Depth=1
	cmp	w10, #99
	b.ls	.LBB7_20
// %bb.16:                              //   in Loop: Header=BB7_15 Depth=1
	cmp	w10, #999
	b.ls	.LBB7_21
// %bb.17:                              //   in Loop: Header=BB7_15 Depth=1
	lsr	w11, w10, #4
	cmp	w11, #625
	b.lo	.LBB7_22
// %bb.18:                              //   in Loop: Header=BB7_15 Depth=1
	umull	x11, w10, w9
	cmp	w10, w8
	add	w25, w25, #4
	lsr	x11, x11, #45
	mov	w10, w11
	b.hs	.LBB7_15
// %bb.19:
	sub	w25, w25, #3
	b	.LBB7_22
.LBB7_20:
	sub	w25, w25, #2
	b	.LBB7_22
.LBB7_21:
	sub	w25, w25, #1
.LBB7_22:
	lsr	w26, w21, #31
	add	x8, sp, #32
	add	x24, x8, #16
	add	w1, w25, w26
	str	x24, [sp, #32]
.Ltmp13:
	add	x0, sp, #32
	mov	w2, #45                         // =0x2d
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc
.Ltmp14:
// %bb.23:
	ldr	x8, [sp, #32]
	cmp	w22, #100
	add	x8, x8, w26, uxtw
	b.lo	.LBB7_28
// %bb.24:
	mov	w10, #34079                     // =0x851f
	sub	w9, w25, #2
	mov	w12, #100                       // =0x64
	movk	w10, #20971, lsl #16
	adrp	x13, .L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
	add	x13, x13, :lo12:.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
.LBB7_25:                               // =>This Inner Loop Header: Depth=1
	umull	x11, w22, w10
	add	w16, w9, #1
	lsr	w17, w22, #4
	cmp	w17, #624
	lsr	x11, x11, #37
	msub	w14, w11, w12, w22
	mov	w22, w11
	ubfiz	x14, x14, #1, #32
	and	x15, x14, #0xfffffffe
	add	x15, x13, x15
	ldrb	w15, [x15, #1]
	strb	w15, [x8, w16, uxtw]
	ldrb	w14, [x13, x14]
	strb	w14, [x8, w9, uxtw]
	sub	w9, w9, #2
	b.hi	.LBB7_25
// %bb.26:
	cmp	w11, #10
	b.lo	.LBB7_29
.LBB7_27:
                                        // kill: def $w11 killed $w11 killed $x11 def $x11
	ubfiz	x9, x11, #1, #32
	adrp	x11, .L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
	add	x11, x11, :lo12:.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
	and	x10, x9, #0xfffffffe
	add	x10, x11, x10
	ldrb	w10, [x10, #1]
	strb	w10, [x8, #1]
	ldrb	w9, [x11, x9]
	b	.LBB7_30
.LBB7_28:
	mov	w11, w22
	cmp	w11, #10
	b.hs	.LBB7_27
.LBB7_29:
	orr	w9, w11, #0x30
.LBB7_30:
	strb	w9, [x8]
	mov	w10, #15                        // =0xf
	ldp	x3, x4, [sp, #96]
	ldr	x2, [sp, #40]
	ldr	x9, [sp, #112]
	cmp	x3, x19
	add	x8, x2, x4
	csel	x9, x10, x9, eq
	cmp	x8, x9
	b.ls	.LBB7_32
// %bb.31:
	ldr	x9, [sp, #32]
	ldr	x10, [sp, #48]
	cmp	x9, x24
	mov	w9, #15                         // =0xf
	csel	x9, x9, x10, eq
	cmp	x8, x9
	b.ls	.LBB7_34
.LBB7_32:
	mov	x8, #4611686018427387903        // =0x3fffffffffffffff
	sub	x8, x8, x4
	cmp	x8, x2
	b.lo	.LBB7_97
// %bb.33:
	ldr	x1, [sp, #32]
.Ltmp18:
	add	x0, sp, #96
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm
.Ltmp19:
	b	.LBB7_35
.LBB7_34:
.Ltmp16:
	add	x0, sp, #32
	mov	x1, xzr
	mov	x2, xzr
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm
.Ltmp17:
.LBB7_35:
	sub	x8, x29, #96
	mov	x22, x0
	add	x8, x8, #16
	stur	x8, [x29, #-96]
	ldr	x1, [x22], #16
	cmp	x1, x22
	b.eq	.LBB7_37
// %bb.36:
	ldr	x8, [x22]
	stur	x1, [x29, #-96]
	stur	x8, [x29, #-80]
	b	.LBB7_38
.LBB7_37:
	ldr	x9, [x0, #8]
	mov	x25, x0
	mov	x0, x8
	add	x2, x9, #1
	bl	memcpy
	mov	x0, x25
.LBB7_38:
	mov	x8, x0
	ldr	x9, [x8, #8]!
	stur	x9, [x29, #-88]
	mov	x9, #4611686018427387903        // =0x3fffffffffffffff
	str	x22, [x0]
	str	xzr, [x8]
	ldur	x8, [x29, #-88]
	strb	wzr, [x22]
	cmp	x8, x9
	b.eq	.LBB7_95
// %bb.39:
.Ltmp20:
	adrp	x1, .L.str.105
	add	x1, x1, :lo12:.L.str.105
	sub	x0, x29, #96
	mov	w2, #1                          // =0x1
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm
.Ltmp21:
// %bb.40:
	sub	x8, x29, #64
	mov	x25, x0
	add	x22, x8, #16
	stur	x22, [x29, #-64]
	ldr	x1, [x25], #16
	cmp	x1, x25
	b.eq	.LBB7_42
// %bb.41:
	ldr	x8, [x0, #16]
	stur	x1, [x29, #-64]
	stur	x8, [x29, #-48]
	ldr	x26, [x0, #8]
	b	.LBB7_43
.LBB7_42:
	ldr	x26, [x0, #8]
	mov	x27, x0
	mov	x0, x22
	add	x2, x26, #1
	bl	memcpy
	mov	x0, x27
.LBB7_43:
	mov	w8, wzr
	stur	x26, [x29, #-56]
	stp	x25, xzr, [x0]
	strb	wzr, [x0, #16]
	cbnz	w21, .LBB7_45
// %bb.44:
	ldr	w8, [x20, #48]
.LBB7_45:
	cmp	w8, #0
	cneg	w20, w8, mi
	cmp	w20, #10
	b.hs	.LBB7_47
// %bb.46:
	mov	w21, #1                         // =0x1
	b	.LBB7_55
.LBB7_47:
	mov	w9, #34464                      // =0x86a0
	mov	w10, #5977                      // =0x1759
	mov	w21, #4                         // =0x4
	movk	w9, #1, lsl #16
	movk	w10, #53687, lsl #16
	mov	w11, w20
.LBB7_48:                               // =>This Inner Loop Header: Depth=1
	cmp	w11, #99
	b.ls	.LBB7_53
// %bb.49:                              //   in Loop: Header=BB7_48 Depth=1
	cmp	w11, #999
	b.ls	.LBB7_54
// %bb.50:                              //   in Loop: Header=BB7_48 Depth=1
	lsr	w12, w11, #4
	cmp	w12, #625
	b.lo	.LBB7_55
// %bb.51:                              //   in Loop: Header=BB7_48 Depth=1
	umull	x12, w11, w10
	cmp	w11, w9
	add	w21, w21, #4
	lsr	x12, x12, #45
	mov	w11, w12
	b.hs	.LBB7_48
// %bb.52:
	sub	w21, w21, #3
	b	.LBB7_55
.LBB7_53:
	sub	w21, w21, #2
	b	.LBB7_55
.LBB7_54:
	sub	w21, w21, #1
.LBB7_55:
	lsr	w26, w8, #31
	mov	x8, sp
	add	x25, x8, #16
	add	w1, w21, w26
	str	x25, [sp]
.Ltmp22:
	mov	x0, sp
	mov	w2, #45                         // =0x2d
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc
.Ltmp23:
// %bb.56:
	ldr	x8, [sp]
	cmp	w20, #100
	add	x8, x8, w26, uxtw
	b.lo	.LBB7_61
// %bb.57:
	mov	w10, #34079                     // =0x851f
	sub	w9, w21, #2
	mov	w12, #100                       // =0x64
	movk	w10, #20971, lsl #16
	adrp	x13, .L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
	add	x13, x13, :lo12:.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
.LBB7_58:                               // =>This Inner Loop Header: Depth=1
	umull	x11, w20, w10
	add	w16, w9, #1
	lsr	w17, w20, #4
	cmp	w17, #624
	lsr	x11, x11, #37
	msub	w14, w11, w12, w20
	mov	w20, w11
	ubfiz	x14, x14, #1, #32
	and	x15, x14, #0xfffffffe
	add	x15, x13, x15
	ldrb	w15, [x15, #1]
	strb	w15, [x8, w16, uxtw]
	ldrb	w14, [x13, x14]
	strb	w14, [x8, w9, uxtw]
	sub	w9, w9, #2
	b.hi	.LBB7_58
// %bb.59:
	cmp	w11, #10
	b.lo	.LBB7_62
.LBB7_60:
                                        // kill: def $w11 killed $w11 killed $x11 def $x11
	ubfiz	x9, x11, #1, #32
	adrp	x11, .L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
	add	x11, x11, :lo12:.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
	and	x10, x9, #0xfffffffe
	add	x10, x11, x10
	ldrb	w10, [x10, #1]
	strb	w10, [x8, #1]
	ldrb	w9, [x11, x9]
	b	.LBB7_63
.LBB7_61:
	mov	w11, w20
	cmp	w11, #10
	b.hs	.LBB7_60
.LBB7_62:
	orr	w9, w11, #0x30
.LBB7_63:
	strb	w9, [x8]
	mov	w10, #15                        // =0xf
	ldp	x3, x4, [x29, #-64]
	ldr	x2, [sp, #8]
	ldur	x9, [x29, #-48]
	cmp	x3, x22
	add	x8, x2, x4
	csel	x9, x10, x9, eq
	cmp	x8, x9
	b.ls	.LBB7_65
// %bb.64:
	ldr	x9, [sp]
	ldr	x10, [sp, #16]
	cmp	x9, x25
	mov	w9, #15                         // =0xf
	csel	x9, x9, x10, eq
	cmp	x8, x9
	b.ls	.LBB7_67
.LBB7_65:
	mov	x8, #4611686018427387903        // =0x3fffffffffffffff
	sub	x8, x8, x4
	cmp	x8, x2
	b.lo	.LBB7_99
// %bb.66:
	ldr	x1, [sp]
.Ltmp27:
	sub	x0, x29, #64
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm
.Ltmp28:
	b	.LBB7_68
.LBB7_67:
.Ltmp25:
	mov	x0, sp
	mov	x1, xzr
	mov	x2, xzr
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm
.Ltmp26:
.LBB7_68:
	sub	x8, x29, #32
	mov	x21, x0
	add	x8, x8, #16
	stur	x8, [x29, #-32]
	ldr	x1, [x21], #16
	cmp	x1, x21
	b.eq	.LBB7_70
// %bb.69:
	ldr	x8, [x21]
	stur	x1, [x29, #-32]
	stur	x8, [x29, #-16]
	b	.LBB7_71
.LBB7_70:
	ldr	x9, [x0, #8]
	mov	x20, x0
	mov	x0, x8
	add	x2, x9, #1
	bl	memcpy
	mov	x0, x20
.LBB7_71:
	mov	x8, x0
	ldr	x9, [x8, #8]!
	stur	x9, [x29, #-24]
	adrp	x9, _ZL4seenB5cxx11+8
	add	x9, x9, :lo12:_ZL4seenB5cxx11+8
	ldp	x20, x9, [x9]
	str	x21, [x0]
	str	xzr, [x8]
	strb	wzr, [x21]
	cmp	x20, x9
	b.eq	.LBB7_74
// %bb.72:
	add	x0, x20, #16
	sub	x9, x29, #32
	str	x0, [x20]
	add	x21, x9, #16
	ldur	x8, [x29, #-32]
	cmp	x8, x21
	b.eq	.LBB7_77
// %bb.73:
	str	x8, [x20]
	ldp	x26, x8, [x29, #-24]
	str	x8, [x20, #16]
	b	.LBB7_78
.LBB7_74:
.Ltmp29:
	adrp	x0, _ZL4seenB5cxx11
	add	x0, x0, :lo12:_ZL4seenB5cxx11
	sub	x2, x29, #32
	mov	x1, x20
	sub	x20, x29, #32
	bl	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
.Ltmp30:
// %bb.75:
	ldur	x0, [x29, #-32]
	add	x8, x20, #16
	cmp	x0, x8
	b.eq	.LBB7_79
// %bb.76:
	bl	_ZdlPv
	b	.LBB7_79
.LBB7_77:
	ldur	x26, [x29, #-24]
	mov	x1, x21
	add	x2, x26, #1
	bl	memcpy
.LBB7_78:
	add	x8, x20, #32
	adrp	x9, _ZL4seenB5cxx11+8
	str	x26, [x20, #8]
	stp	x21, xzr, [x29, #-32]
	sturb	wzr, [x29, #-16]
	str	x8, [x9, :lo12:_ZL4seenB5cxx11+8]
.LBB7_79:
	ldr	x0, [sp]
	cmp	x0, x25
	b.eq	.LBB7_81
// %bb.80:
	bl	_ZdlPv
.LBB7_81:
	ldur	x0, [x29, #-64]
	cmp	x0, x22
	b.eq	.LBB7_83
// %bb.82:
	bl	_ZdlPv
.LBB7_83:
	ldur	x0, [x29, #-96]
	sub	x8, x29, #96
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB7_85
// %bb.84:
	bl	_ZdlPv
.LBB7_85:
	ldr	x0, [sp, #32]
	cmp	x0, x24
	b.eq	.LBB7_87
// %bb.86:
	bl	_ZdlPv
.LBB7_87:
	ldr	x0, [sp, #96]
	cmp	x0, x19
	b.eq	.LBB7_89
// %bb.88:
	bl	_ZdlPv
.LBB7_89:
	ldr	x0, [sp, #64]
	cmp	x0, x23
	b.eq	.LBB7_91
// %bb.90:
	bl	_ZdlPv
.LBB7_91:
	mov	w0, wzr
	.cfi_def_cfa wsp, 320
	ldp	x20, x19, [sp, #304]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #288]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #272]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #256]            // 16-byte Folded Reload
	ldp	x28, x27, [sp, #240]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #224]            // 16-byte Folded Reload
	add	sp, sp, #320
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
.LBB7_92:
	.cfi_restore_state
	adrp	x0, .L.str.103
	add	x0, x0, :lo12:.L.str.103
	bl	_ZSt19__throw_logic_errorPKc
.LBB7_93:
.Ltmp41:
	adrp	x0, .L.str.108
	add	x0, x0, :lo12:.L.str.108
	bl	_ZSt20__throw_length_errorPKc
.Ltmp42:
// %bb.94:
.LBB7_95:
.Ltmp35:
	adrp	x0, .L.str.108
	add	x0, x0, :lo12:.L.str.108
	bl	_ZSt20__throw_length_errorPKc
.Ltmp36:
// %bb.96:
.LBB7_97:
.Ltmp38:
	adrp	x0, .L.str.108
	add	x0, x0, :lo12:.L.str.108
	bl	_ZSt20__throw_length_errorPKc
.Ltmp39:
// %bb.98:
.LBB7_99:
.Ltmp32:
	adrp	x0, .L.str.108
	add	x0, x0, :lo12:.L.str.108
	bl	_ZSt20__throw_length_errorPKc
.Ltmp33:
// %bb.100:
.LBB7_101:
.Ltmp31:
	ldur	x8, [x29, #-32]
	add	x9, x20, #16
	mov	x20, x0
	cmp	x8, x9
	b.eq	.LBB7_106
// %bb.102:
	mov	x0, x8
	bl	_ZdlPv
	b	.LBB7_106
.LBB7_103:
.Ltmp24:
	bl	__clang_call_terminate
.LBB7_104:
.Ltmp15:
	bl	__clang_call_terminate
.LBB7_105:
.Ltmp34:
	mov	x20, x0
.LBB7_106:
	ldr	x0, [sp]
	cmp	x0, x25
	b.eq	.LBB7_108
// %bb.107:
	bl	_ZdlPv
.LBB7_108:
	ldur	x0, [x29, #-64]
	cmp	x0, x22
	b.eq	.LBB7_112
// %bb.109:
	bl	_ZdlPv
	b	.LBB7_112
.LBB7_110:
.Ltmp40:
	mov	x20, x0
	b	.LBB7_114
.LBB7_111:
.Ltmp37:
	mov	x20, x0
.LBB7_112:
	ldur	x0, [x29, #-96]
	sub	x8, x29, #96
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB7_114
// %bb.113:
	bl	_ZdlPv
.LBB7_114:
	ldr	x0, [sp, #32]
	cmp	x0, x24
	b.eq	.LBB7_116
// %bb.115:
	bl	_ZdlPv
.LBB7_116:
	ldr	x0, [sp, #96]
	cmp	x0, x19
	b.eq	.LBB7_119
// %bb.117:
	bl	_ZdlPv
	b	.LBB7_119
.LBB7_118:
.Ltmp43:
	mov	x20, x0
.LBB7_119:
	ldr	x0, [sp, #64]
	cmp	x0, x23
	b.eq	.LBB7_121
// %bb.120:
	bl	_ZdlPv
.LBB7_121:
	mov	x0, x20
	bl	_Unwind_Resume
.Lfunc_end7:
	.size	_ZL5olderPKcPK4stati, .Lfunc_end7-_ZL5olderPKcPK4stati
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table7:
.Lexception3:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase0-.Lttbaseref0
.Lttbaseref0:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end3-.Lcst_begin3
.Lcst_begin3:
	.uleb128 .Lfunc_begin3-.Lfunc_begin3    // >> Call Site 1 <<
	.uleb128 .Ltmp11-.Lfunc_begin3          //   Call between .Lfunc_begin3 and .Ltmp11
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp11-.Lfunc_begin3          // >> Call Site 2 <<
	.uleb128 .Ltmp12-.Ltmp11                //   Call between .Ltmp11 and .Ltmp12
	.uleb128 .Ltmp43-.Lfunc_begin3          //     jumps to .Ltmp43
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp12-.Lfunc_begin3          // >> Call Site 3 <<
	.uleb128 .Ltmp13-.Ltmp12                //   Call between .Ltmp12 and .Ltmp13
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp13-.Lfunc_begin3          // >> Call Site 4 <<
	.uleb128 .Ltmp14-.Ltmp13                //   Call between .Ltmp13 and .Ltmp14
	.uleb128 .Ltmp15-.Lfunc_begin3          //     jumps to .Ltmp15
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp18-.Lfunc_begin3          // >> Call Site 5 <<
	.uleb128 .Ltmp17-.Ltmp18                //   Call between .Ltmp18 and .Ltmp17
	.uleb128 .Ltmp40-.Lfunc_begin3          //     jumps to .Ltmp40
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp17-.Lfunc_begin3          // >> Call Site 6 <<
	.uleb128 .Ltmp20-.Ltmp17                //   Call between .Ltmp17 and .Ltmp20
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp20-.Lfunc_begin3          // >> Call Site 7 <<
	.uleb128 .Ltmp21-.Ltmp20                //   Call between .Ltmp20 and .Ltmp21
	.uleb128 .Ltmp37-.Lfunc_begin3          //     jumps to .Ltmp37
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp21-.Lfunc_begin3          // >> Call Site 8 <<
	.uleb128 .Ltmp22-.Ltmp21                //   Call between .Ltmp21 and .Ltmp22
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp22-.Lfunc_begin3          // >> Call Site 9 <<
	.uleb128 .Ltmp23-.Ltmp22                //   Call between .Ltmp22 and .Ltmp23
	.uleb128 .Ltmp24-.Lfunc_begin3          //     jumps to .Ltmp24
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp27-.Lfunc_begin3          // >> Call Site 10 <<
	.uleb128 .Ltmp26-.Ltmp27                //   Call between .Ltmp27 and .Ltmp26
	.uleb128 .Ltmp34-.Lfunc_begin3          //     jumps to .Ltmp34
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp26-.Lfunc_begin3          // >> Call Site 11 <<
	.uleb128 .Ltmp29-.Ltmp26                //   Call between .Ltmp26 and .Ltmp29
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp29-.Lfunc_begin3          // >> Call Site 12 <<
	.uleb128 .Ltmp30-.Ltmp29                //   Call between .Ltmp29 and .Ltmp30
	.uleb128 .Ltmp31-.Lfunc_begin3          //     jumps to .Ltmp31
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp30-.Lfunc_begin3          // >> Call Site 13 <<
	.uleb128 .Ltmp41-.Ltmp30                //   Call between .Ltmp30 and .Ltmp41
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp41-.Lfunc_begin3          // >> Call Site 14 <<
	.uleb128 .Ltmp42-.Ltmp41                //   Call between .Ltmp41 and .Ltmp42
	.uleb128 .Ltmp43-.Lfunc_begin3          //     jumps to .Ltmp43
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp35-.Lfunc_begin3          // >> Call Site 15 <<
	.uleb128 .Ltmp36-.Ltmp35                //   Call between .Ltmp35 and .Ltmp36
	.uleb128 .Ltmp37-.Lfunc_begin3          //     jumps to .Ltmp37
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp38-.Lfunc_begin3          // >> Call Site 16 <<
	.uleb128 .Ltmp39-.Ltmp38                //   Call between .Ltmp38 and .Ltmp39
	.uleb128 .Ltmp40-.Lfunc_begin3          //     jumps to .Ltmp40
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp32-.Lfunc_begin3          // >> Call Site 17 <<
	.uleb128 .Ltmp33-.Ltmp32                //   Call between .Ltmp32 and .Ltmp33
	.uleb128 .Ltmp34-.Lfunc_begin3          //     jumps to .Ltmp34
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp33-.Lfunc_begin3          // >> Call Site 18 <<
	.uleb128 .Lfunc_end7-.Ltmp33            //   Call between .Ltmp33 and .Lfunc_end7
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end3:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase0:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZL5stopsPKcPK4stati
	.type	_ZL5stopsPKcPK4stati,@function
_ZL5stopsPKcPK4stati:                   // @_ZL5stopsPKcPK4stati
	.cfi_startproc
// %bb.0:
	mov	w8, #42                         // =0x2a
	cmp	w2, #0
	csel	w0, w8, wzr, eq
	ret
.Lfunc_end8:
	.size	_ZL5stopsPKcPK4stati, .Lfunc_end8-_ZL5stopsPKcPK4stati
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL7convertPKcS0_S0_mm
	.type	_ZL7convertPKcS0_S0_mm,@function
_ZL7convertPKcS0_S0_mm:                 // @_ZL7convertPKcS0_S0_mm
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #192
	.cfi_def_cfa_offset 192
	stp	x29, x30, [sp, #144]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #160]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #176]            // 16-byte Folded Spill
	add	x29, sp, #144
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	.cfi_remember_state
	mov	x20, x2
	mov	x21, x1
	mov	x22, x0
	stp	x4, x3, [x29, #-16]
	bl	iconv_open
	mov	x19, x0
	adrp	x0, .L.str.109
	add	x0, x0, :lo12:.L.str.109
	mov	x1, x21
	mov	x2, x22
	bl	printf
	cmn	x19, #1
	b.eq	.LBB9_3
// %bb.1:
	add	x8, sp, #28
	add	x1, sp, #16
	sub	x2, x29, #8
	add	x3, sp, #8
	sub	x4, x29, #16
	mov	x0, x19
	stp	x8, x20, [sp, #8]
	bl	iconv
	cmn	x0, #1
	b.eq	.LBB9_4
// %bb.2:
	mov	x1, x0
	adrp	x2, .L.str.112
	add	x2, x2, :lo12:.L.str.112
	b	.LBB9_8
.LBB9_3:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x1, x0
	adrp	x0, .L.str.110
	add	x0, x0, :lo12:.L.str.110
	.cfi_def_cfa wsp, 192
	ldp	x20, x19, [sp, #176]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #160]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #144]            // 16-byte Folded Reload
	add	sp, sp, #192
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w30
	.cfi_restore w29
	b	printf
.LBB9_4:
	.cfi_restore_state
	bl	__errno_location
	ldr	w0, [x0]
	cbz	w0, .LBB9_6
// %bb.5:
	bl	strerror
	mov	x2, x0
	b	.LBB9_7
.LBB9_6:
	adrp	x2, .L.str.112
	add	x2, x2, :lo12:.L.str.112
.LBB9_7:
	mov	w1, #-1                         // =0xffffffff
.LBB9_8:
	ldur	w3, [x29, #-8]
	adrp	x0, .L.str.111
	add	x0, x0, :lo12:.L.str.111
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ldr	x8, [sp, #8]
	add	x9, sp, #28
	cmp	x9, x8
	b.hs	.LBB9_11
// %bb.9:
	add	x21, sp, #28
	adrp	x20, .L.str.113
	add	x20, x20, :lo12:.L.str.113
.LBB9_10:                               // =>This Inner Loop Header: Depth=1
	ldrb	w1, [x21], #1
	mov	x0, x20
	bl	printf
	ldr	x8, [sp, #8]
	cmp	x21, x8
	b.lo	.LBB9_10
.LBB9_11:
	mov	w0, #10                         // =0xa
	bl	putchar
	mov	x0, x19
	bl	iconv_close
	.cfi_def_cfa wsp, 192
	ldp	x20, x19, [sp, #176]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #160]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #144]            // 16-byte Folded Reload
	add	sp, sp, #192
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end9:
	.size	_ZL7convertPKcS0_S0_mm, .Lfunc_end9-_ZL7convertPKcS0_S0_mm
	.cfi_endproc
                                        // -- End function
	.section	.text._ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_,"axG",@progbits,_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_,comdat
	.weak	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_ // -- Begin function _ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_
	.p2align	2
	.type	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_,@function
_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_: // @_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_
	.cfi_startproc
// %bb.0:
	sub	x8, x1, x0
	asr	x8, x8, #5
	cmp	x8, #17
	b.lt	.LBB10_7
// %bb.1:
	sub	sp, sp, #64
	.cfi_def_cfa_offset 64
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	mov	x20, x1
	mov	x19, x0
	sub	x21, x2, #1
.LBB10_2:                               // =>This Inner Loop Header: Depth=1
	cmn	x21, #1
	b.eq	.LBB10_4
// %bb.3:                               //   in Loop: Header=BB10_2 Depth=1
	lsr	x8, x8, #1
	sub	x3, x20, #32
	add	x1, x19, #32
	mov	x0, x19
	add	x2, x19, x8, lsl #5
	bl	_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_
	add	x0, x19, #32
	mov	x1, x20
	mov	x2, x19
	bl	_ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEET_SF_SF_SF_T0_
	mov	x1, x20
	mov	x2, x21
	mov	x22, x0
	bl	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_
	sub	x8, x22, x19
	sub	x21, x21, #1
	mov	x20, x22
	asr	x8, x8, #5
	cmp	x8, #16
	b.gt	.LBB10_2
	b	.LBB10_6
.LBB10_4:
	sub	x2, x29, #1
	mov	x0, x19
	mov	x1, x20
	bl	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_
	neg	x21, x19
.LBB10_5:                               // =>This Inner Loop Header: Depth=1
	sub	x20, x20, #32
	sub	x3, x29, #2
	mov	x0, x19
	mov	x1, x20
	mov	x2, x20
	bl	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_
	add	x8, x21, x20
	cmp	x8, #32
	b.gt	.LBB10_5
.LBB10_6:
	.cfi_def_cfa wsp, 64
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #64
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w30
	.cfi_restore w29
.LBB10_7:
	ret
.Lfunc_end10:
	.size	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_, .Lfunc_end10-_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_,"axG",@progbits,_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_,comdat
	.weak	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_ // -- Begin function _ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_
	.p2align	2
	.type	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_,@function
_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_: // @_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_
.Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception4
// %bb.0:
	sub	sp, sp, #144
	.cfi_def_cfa_offset 144
	stp	x29, x30, [sp, #64]             // 16-byte Folded Spill
	stp	x26, x25, [sp, #80]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #96]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #112]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #128]            // 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 80
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w24, -48
	.cfi_offset w25, -56
	.cfi_offset w26, -64
	.cfi_offset w30, -72
	.cfi_offset w29, -80
	.cfi_remember_state
	sub	x8, x1, x0
	asr	x21, x8, #5
	subs	x8, x21, #2
	b.ge	.LBB11_2
.LBB11_1:
	.cfi_def_cfa wsp, 144
	ldp	x20, x19, [sp, #128]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             // 16-byte Folded Reload
	ldp	x26, x25, [sp, #80]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #64]             // 16-byte Folded Reload
	add	sp, sp, #144
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w24
	.cfi_restore w25
	.cfi_restore w26
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB11_2:
	.cfi_restore_state
	lsr	x22, x8, #1
	add	x9, sp, #32
	mov	x10, sp
	mov	x19, x0
	add	x20, x9, #16
	add	x23, x10, #16
	add	x8, x0, x22, lsl #5
	add	x24, x8, #8
	b	.LBB11_4
.LBB11_3:                               //   in Loop: Header=BB11_4 Depth=1
	sub	x22, x22, #1
	sub	x24, x24, #32
	cmn	x22, #1
	b.eq	.LBB11_1
.LBB11_4:                               // =>This Inner Loop Header: Depth=1
	str	x20, [sp, #32]
	add	x26, x24, #8
	ldur	x1, [x24, #-8]
	cmp	x26, x1
	b.eq	.LBB11_6
// %bb.5:                               //   in Loop: Header=BB11_4 Depth=1
	str	x1, [sp, #32]
	ldr	x8, [x24, #8]
	str	x8, [sp, #48]
	ldr	x25, [x24]
	b	.LBB11_7
.LBB11_6:                               //   in Loop: Header=BB11_4 Depth=1
	ldr	x25, [x24]
	mov	x0, x20
	add	x2, x25, #1
	bl	memcpy
	mov	x1, x20
.LBB11_7:                               //   in Loop: Header=BB11_4 Depth=1
	cmp	x1, x20
	stp	x26, xzr, [x24, #-8]
	strb	wzr, [x24, #8]
	str	x23, [sp]
	b.eq	.LBB11_9
// %bb.8:                               //   in Loop: Header=BB11_4 Depth=1
	ldr	x8, [sp, #48]
	str	x1, [sp]
	str	x8, [sp, #16]
	b	.LBB11_10
.LBB11_9:                               //   in Loop: Header=BB11_4 Depth=1
	add	x2, x25, #1
	mov	x0, x23
	mov	x1, x20
	bl	memcpy
.LBB11_10:                              //   in Loop: Header=BB11_4 Depth=1
	str	x25, [sp, #8]
	stp	x20, xzr, [sp, #32]
	strb	wzr, [sp, #48]
.Ltmp44:
	mov	x3, sp
	mov	x0, x19
	mov	x1, x22
	mov	x2, x21
	bl	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_
.Ltmp45:
// %bb.11:                              //   in Loop: Header=BB11_4 Depth=1
	ldr	x0, [sp]
	cmp	x0, x23
	b.eq	.LBB11_13
// %bb.12:                              //   in Loop: Header=BB11_4 Depth=1
	bl	_ZdlPv
.LBB11_13:                              //   in Loop: Header=BB11_4 Depth=1
	ldr	x0, [sp, #32]
	cmp	x0, x20
	b.eq	.LBB11_3
// %bb.14:                              //   in Loop: Header=BB11_4 Depth=1
	bl	_ZdlPv
	b	.LBB11_3
.LBB11_15:
.Ltmp46:
	ldr	x8, [sp]
	mov	x19, x0
	cmp	x8, x23
	b.eq	.LBB11_17
// %bb.16:
	mov	x0, x8
	bl	_ZdlPv
.LBB11_17:
	ldr	x0, [sp, #32]
	cmp	x0, x20
	b.eq	.LBB11_19
// %bb.18:
	bl	_ZdlPv
.LBB11_19:
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end11:
	.size	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_, .Lfunc_end11-_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_
	.cfi_endproc
	.section	.gcc_except_table._ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_,"aG",@progbits,_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_,comdat
	.p2align	2, 0x0
GCC_except_table11:
.Lexception4:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end4-.Lcst_begin4
.Lcst_begin4:
	.uleb128 .Lfunc_begin4-.Lfunc_begin4    // >> Call Site 1 <<
	.uleb128 .Ltmp44-.Lfunc_begin4          //   Call between .Lfunc_begin4 and .Ltmp44
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp44-.Lfunc_begin4          // >> Call Site 2 <<
	.uleb128 .Ltmp45-.Ltmp44                //   Call between .Ltmp44 and .Ltmp45
	.uleb128 .Ltmp46-.Lfunc_begin4          //     jumps to .Ltmp46
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp45-.Lfunc_begin4          // >> Call Site 3 <<
	.uleb128 .Lfunc_end11-.Ltmp45           //   Call between .Ltmp45 and .Lfunc_end11
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end4:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_,"axG",@progbits,_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_,comdat
	.weak	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_ // -- Begin function _ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_
	.p2align	2
	.type	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_,@function
_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_: // @_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_
.Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception5
// %bb.0:
	sub	sp, sp, #128
	.cfi_def_cfa_offset 128
	stp	x29, x30, [sp, #64]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #80]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #96]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #112]            // 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w24, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	.cfi_remember_state
	add	x8, sp, #32
	mov	x23, x2
	mov	x21, x1
	add	x19, x8, #16
	mov	x22, x2
	mov	x20, x0
	str	x19, [sp, #32]
	ldr	x1, [x23], #16
	cmp	x1, x23
	b.eq	.LBB12_2
// %bb.1:
	ldr	x8, [x22, #16]
	str	x1, [sp, #32]
	str	x8, [sp, #48]
	ldr	x24, [x22, #8]
	b	.LBB12_3
.LBB12_2:
	ldr	x24, [x22, #8]
	mov	x0, x19
	add	x2, x24, #1
	bl	memcpy
.LBB12_3:
	strb	wzr, [x22, #16]
	mov	x8, x20
	str	x23, [x22]
	ldr	x1, [x8], #16
	str	x24, [sp, #40]
	str	xzr, [x22, #8]
	cmp	x1, x8
	b.eq	.LBB12_5
// %bb.4:
	ldr	x9, [x20, #8]
	stp	x1, x9, [x22]
	mov	x1, x8
	ldr	x9, [x20, #16]
	str	x9, [x22, #16]
	str	x8, [x20]
	b	.LBB12_11
.LBB12_5:
	cmp	x20, x22
	b.eq	.LBB12_11
// %bb.6:
	ldr	x2, [x20, #8]
	cbz	x2, .LBB12_10
// %bb.7:
	cmp	x2, #1
	b.ne	.LBB12_9
// %bb.8:
	ldrb	w8, [x1]
	strb	w8, [x23]
	b	.LBB12_10
.LBB12_9:
	mov	x0, x23
	bl	memcpy
.LBB12_10:
	ldr	x8, [x20, #8]
	str	x8, [x22, #8]
	strb	wzr, [x23, x8]
	ldr	x1, [x20]
.LBB12_11:
	str	xzr, [x20, #8]
	sub	x9, x21, x20
	mov	x10, sp
	strb	wzr, [x1]
	asr	x22, x9, #5
	add	x21, x10, #16
	ldr	x8, [sp, #32]
	str	x21, [sp]
	cmp	x8, x19
	b.eq	.LBB12_13
// %bb.12:
	ldp	x23, x9, [sp, #40]
	str	x8, [sp]
	str	x9, [sp, #16]
	b	.LBB12_14
.LBB12_13:
	ldr	x23, [sp, #40]
	mov	x0, x21
	mov	x1, x19
	add	x2, x23, #1
	bl	memcpy
.LBB12_14:
	str	x23, [sp, #8]
	stp	x19, xzr, [sp, #32]
	strb	wzr, [sp, #48]
.Ltmp47:
	mov	x3, sp
	mov	x0, x20
	mov	x1, xzr
	mov	x2, x22
	bl	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_
.Ltmp48:
// %bb.15:
	ldr	x0, [sp]
	cmp	x0, x21
	b.eq	.LBB12_17
// %bb.16:
	bl	_ZdlPv
.LBB12_17:
	ldr	x0, [sp, #32]
	cmp	x0, x19
	b.eq	.LBB12_19
// %bb.18:
	bl	_ZdlPv
.LBB12_19:
	.cfi_def_cfa wsp, 128
	ldp	x20, x19, [sp, #112]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #64]             // 16-byte Folded Reload
	add	sp, sp, #128
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w24
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB12_20:
	.cfi_restore_state
.Ltmp49:
	ldr	x8, [sp]
	mov	x20, x0
	cmp	x8, x21
	b.eq	.LBB12_22
// %bb.21:
	mov	x0, x8
	bl	_ZdlPv
.LBB12_22:
	ldr	x0, [sp, #32]
	cmp	x0, x19
	b.eq	.LBB12_24
// %bb.23:
	bl	_ZdlPv
.LBB12_24:
	mov	x0, x20
	bl	_Unwind_Resume
.Lfunc_end12:
	.size	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_, .Lfunc_end12-_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_
	.cfi_endproc
	.section	.gcc_except_table._ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_,"aG",@progbits,_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_,comdat
	.p2align	2, 0x0
GCC_except_table12:
.Lexception5:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end5-.Lcst_begin5
.Lcst_begin5:
	.uleb128 .Lfunc_begin5-.Lfunc_begin5    // >> Call Site 1 <<
	.uleb128 .Ltmp47-.Lfunc_begin5          //   Call between .Lfunc_begin5 and .Ltmp47
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp47-.Lfunc_begin5          // >> Call Site 2 <<
	.uleb128 .Ltmp48-.Ltmp47                //   Call between .Ltmp47 and .Ltmp48
	.uleb128 .Ltmp49-.Lfunc_begin5          //     jumps to .Ltmp49
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp48-.Lfunc_begin5          // >> Call Site 3 <<
	.uleb128 .Lfunc_end12-.Ltmp48           //   Call between .Ltmp48 and .Lfunc_end12
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end5:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_,"axG",@progbits,_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_,comdat
	.weak	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_ // -- Begin function _ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_
	.p2align	2
	.type	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_,@function
_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_: // @_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_
.Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception6
// %bb.0:
	sub	sp, sp, #160
	.cfi_def_cfa_offset 160
	stp	x29, x30, [sp, #64]             // 16-byte Folded Spill
	stp	x28, x27, [sp, #80]             // 16-byte Folded Spill
	stp	x26, x25, [sp, #96]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #112]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #128]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #144]            // 16-byte Folded Spill
	add	x29, sp, #64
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
	subs	x8, x2, #1
	mov	x23, x2
	mov	x22, x1
	csel	x8, x2, x8, lt
	mov	x20, x0
	stp	x3, x1, [sp, #8]                // 16-byte Folded Spill
	asr	x24, x8, #1
	cmp	x24, x1
	b.le	.LBB13_21
// %bb.1:
	ldr	x28, [sp, #16]                  // 8-byte Folded Reload
	mov	x25, #-2147483648               // =0xffffffff80000000
	mov	w26, #2147483647                // =0x7fffffff
	b	.LBB13_5
.LBB13_2:                               //   in Loop: Header=BB13_5 Depth=1
	bl	memcpy
.LBB13_3:                               //   in Loop: Header=BB13_5 Depth=1
	ldr	x8, [x21]
	ldr	x9, [x19]
	str	x8, [x19, #8]
	strb	wzr, [x9, x8]
	ldr	x0, [x27]
.LBB13_4:                               //   in Loop: Header=BB13_5 Depth=1
	cmp	x22, x24
	mov	x28, x22
	str	xzr, [x27, #8]
	strb	wzr, [x0]
	b.ge	.LBB13_21
.LBB13_5:                               // =>This Inner Loop Header: Depth=1
	lsl	x8, x28, #1
	mov	w22, #1                         // =0x1
	bfi	x22, x28, #1, #63
	add	x27, x8, #2
	add	x8, x20, x27, lsl #5
	add	x9, x20, x22, lsl #5
	ldr	x19, [x8, #8]
	ldr	x21, [x9, #8]
	cmp	x21, x19
	csel	x2, x21, x19, lo
	cbz	x2, .LBB13_7
// %bb.6:                               //   in Loop: Header=BB13_5 Depth=1
	lsl	x8, x22, #5
	lsl	x9, x27, #5
	ldr	x1, [x20, x8]
	ldr	x0, [x20, x9]
	bl	memcmp
                                        // kill: def $w0 killed $w0 def $x0
	cbnz	w0, .LBB13_8
.LBB13_7:                               //   in Loop: Header=BB13_5 Depth=1
	sub	x8, x19, x21
	cmp	x8, x25
	csel	x8, x8, x25, gt
	cmp	x8, x26
	csel	x0, x8, x26, lt
.LBB13_8:                               //   in Loop: Header=BB13_5 Depth=1
	add	x19, x20, x28, lsl #5
	cmp	w0, #0
	csel	x22, x22, x27, lt
	mov	x8, x19
	add	x27, x20, x22, lsl #5
	ldr	x0, [x8], #16
	cmp	x0, x8
	b.eq	.LBB13_12
// %bb.9:                               //   in Loop: Header=BB13_5 Depth=1
	ldr	x1, [x27]
	add	x9, x27, #16
	cmp	x1, x9
	b.eq	.LBB13_14
// %bb.10:                              //   in Loop: Header=BB13_5 Depth=1
	str	x1, [x19]
	ldr	x8, [x8]
	ldur	q0, [x27, #8]
	stur	q0, [x19, #8]
	cbz	x0, .LBB13_18
// %bb.11:                              //   in Loop: Header=BB13_5 Depth=1
	str	x0, [x27]
	str	x8, [x9]
	b	.LBB13_4
.LBB13_12:                              //   in Loop: Header=BB13_5 Depth=1
	ldr	x8, [x27]
	add	x1, x27, #16
	cmp	x8, x1
	b.eq	.LBB13_14
// %bb.13:                              //   in Loop: Header=BB13_5 Depth=1
	str	x8, [x19]
	ldr	x8, [x27, #8]
	ldr	x9, [x1]
	stur	x8, [x19, #8]
	str	x9, [x0]
	b	.LBB13_19
.LBB13_14:                              //   in Loop: Header=BB13_5 Depth=1
	cmp	x22, x28
	b.eq	.LBB13_20
// %bb.15:                              //   in Loop: Header=BB13_5 Depth=1
	mov	x21, x27
	ldr	x2, [x21, #8]!
	cbz	x2, .LBB13_3
// %bb.16:                              //   in Loop: Header=BB13_5 Depth=1
	cmp	x2, #1
	b.ne	.LBB13_2
// %bb.17:                              //   in Loop: Header=BB13_5 Depth=1
	ldrb	w8, [x1]
	strb	w8, [x0]
	b	.LBB13_3
.LBB13_18:                              //   in Loop: Header=BB13_5 Depth=1
	mov	x1, x9
.LBB13_19:                              //   in Loop: Header=BB13_5 Depth=1
	str	x1, [x27]
.LBB13_20:                              //   in Loop: Header=BB13_5 Depth=1
	mov	x0, x1
	b	.LBB13_4
.LBB13_21:
	tbnz	w23, #0, .LBB13_39
// %bb.22:
	sub	x8, x23, #2
	cmp	x22, x8, asr #1
	b.ne	.LBB13_39
// %bb.23:
	add	x19, x20, x22, lsl #5
	mov	w9, #1                          // =0x1
	orr	x23, x9, x22, lsl #1
	mov	x8, x19
	ldr	x0, [x8], #16
	add	x24, x20, x23, lsl #5
	cmp	x0, x8
	b.eq	.LBB13_27
// %bb.24:
	ldr	x1, [x24]
	add	x9, x24, #16
	cmp	x1, x9
	b.eq	.LBB13_29
// %bb.25:
	str	x1, [x19]
	ldr	x8, [x8]
	ldur	q0, [x24, #8]
	stur	q0, [x19, #8]
	cbz	x0, .LBB13_33
// %bb.26:
	str	x0, [x24]
	str	x8, [x9]
	b	.LBB13_38
.LBB13_27:
	ldr	x8, [x24]
	add	x1, x24, #16
	cmp	x8, x1
	b.eq	.LBB13_29
// %bb.28:
	str	x8, [x19]
	ldr	x8, [x24, #8]
	ldr	x9, [x1]
	stur	x8, [x19, #8]
	str	x9, [x0]
	b	.LBB13_34
.LBB13_29:
	cmp	x23, x22
	b.eq	.LBB13_35
// %bb.30:
	mov	x21, x24
	ldr	x2, [x21, #8]!
	cbz	x2, .LBB13_37
// %bb.31:
	cmp	x2, #1
	b.ne	.LBB13_36
// %bb.32:
	ldrb	w8, [x1]
	strb	w8, [x0]
	b	.LBB13_37
.LBB13_33:
	mov	x1, x9
.LBB13_34:
	str	x1, [x24]
.LBB13_35:
	mov	x0, x1
	b	.LBB13_38
.LBB13_36:
	bl	memcpy
.LBB13_37:
	ldr	x8, [x21]
	ldr	x9, [x19]
	str	x8, [x19, #8]
	strb	wzr, [x9, x8]
	ldr	x0, [x24]
.LBB13_38:
	mov	x22, x23
	str	xzr, [x24, #8]
	strb	wzr, [x0]
.LBB13_39:
	ldr	x24, [sp, #8]                   // 8-byte Folded Reload
	add	x8, sp, #24
	add	x23, x8, #16
	mov	x19, x24
	str	x23, [sp, #24]
	ldr	x1, [x19], #16
	cmp	x1, x19
	b.eq	.LBB13_41
// %bb.40:
	ldp	x21, x8, [x24, #8]
	str	x1, [sp, #24]
	str	x8, [sp, #40]
	b	.LBB13_42
.LBB13_41:
	ldr	x21, [x24, #8]
	mov	x0, x23
	add	x2, x21, #1
	bl	memcpy
.LBB13_42:
	str	x21, [sp, #32]
	stp	x19, xzr, [x24]
	strb	wzr, [x24, #16]
.Ltmp50:
	ldr	x2, [sp, #16]                   // 8-byte Folded Reload
	add	x3, sp, #24
	sub	x4, x29, #1
	mov	x0, x20
	mov	x1, x22
	bl	_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_
.Ltmp51:
// %bb.43:
	ldr	x0, [sp, #24]
	cmp	x0, x23
	b.eq	.LBB13_45
// %bb.44:
	bl	_ZdlPv
.LBB13_45:
	.cfi_def_cfa wsp, 160
	ldp	x20, x19, [sp, #144]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #128]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #112]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #96]             // 16-byte Folded Reload
	ldp	x28, x27, [sp, #80]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #64]             // 16-byte Folded Reload
	add	sp, sp, #160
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
.LBB13_46:
	.cfi_restore_state
.Ltmp52:
	ldr	x8, [sp, #24]
	mov	x19, x0
	cmp	x8, x23
	b.eq	.LBB13_48
// %bb.47:
	mov	x0, x8
	bl	_ZdlPv
.LBB13_48:
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end13:
	.size	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_, .Lfunc_end13-_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_
	.cfi_endproc
	.section	.gcc_except_table._ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_,"aG",@progbits,_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_,comdat
	.p2align	2, 0x0
GCC_except_table13:
.Lexception6:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end6-.Lcst_begin6
.Lcst_begin6:
	.uleb128 .Lfunc_begin6-.Lfunc_begin6    // >> Call Site 1 <<
	.uleb128 .Ltmp50-.Lfunc_begin6          //   Call between .Lfunc_begin6 and .Ltmp50
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp50-.Lfunc_begin6          // >> Call Site 2 <<
	.uleb128 .Ltmp51-.Ltmp50                //   Call between .Ltmp50 and .Ltmp51
	.uleb128 .Ltmp52-.Lfunc_begin6          //     jumps to .Ltmp52
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp51-.Lfunc_begin6          // >> Call Site 3 <<
	.uleb128 .Lfunc_end13-.Ltmp51           //   Call between .Ltmp51 and .Lfunc_end13
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end6:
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
.Lfunc_end14:
	.size	__clang_call_terminate, .Lfunc_end14-__clang_call_terminate
	.cfi_endproc
                                        // -- End function
	.section	.text._ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_,"axG",@progbits,_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_,comdat
	.weak	_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_ // -- Begin function _ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_
	.p2align	2
	.type	_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_,@function
_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_: // @_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-96]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 96
	stp	x28, x27, [sp, #16]             // 16-byte Folded Spill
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
	.cfi_offset w27, -72
	.cfi_offset w28, -80
	.cfi_offset w30, -88
	.cfi_offset w29, -96
	mov	x19, x3
	mov	x22, x1
	cmp	x1, x2
	mov	x20, x0
	b.le	.LBB15_22
// %bb.1:
	mov	x21, x2
	mov	w25, #2147483647                // =0x7fffffff
	b	.LBB15_5
.LBB15_2:                               //   in Loop: Header=BB15_5 Depth=1
	mov	x2, x23
	bl	memcpy
.LBB15_3:                               //   in Loop: Header=BB15_5 Depth=1
	ldr	x8, [x27]
	ldr	x9, [x24]
	str	x8, [x24, #8]
	strb	wzr, [x9, x8]
	ldr	x0, [x28]
.LBB15_4:                               //   in Loop: Header=BB15_5 Depth=1
	cmp	x26, x21
	mov	x22, x26
	str	xzr, [x27]
	strb	wzr, [x0]
	b.le	.LBB15_23
.LBB15_5:                               // =>This Inner Loop Header: Depth=1
	subs	x8, x22, #1
	ldr	x24, [x19, #8]
	csel	x8, x22, x8, lt
	asr	x26, x8, #1
	add	x28, x20, x26, lsl #5
	mov	x27, x28
	ldr	x23, [x27, #8]!
	cmp	x24, x23
	csel	x2, x24, x23, lo
	cbz	x2, .LBB15_7
// %bb.6:                               //   in Loop: Header=BB15_5 Depth=1
	ldr	x1, [x19]
	ldr	x0, [x28]
	bl	memcmp
                                        // kill: def $w0 killed $w0 def $x0
	cbnz	w0, .LBB15_8
.LBB15_7:                               //   in Loop: Header=BB15_5 Depth=1
	sub	x8, x23, x24
	mov	x9, #-2147483648                // =0xffffffff80000000
	cmp	x8, x9
	csel	x8, x8, x9, gt
	cmp	x8, x25
	csel	x0, x8, x25, lt
.LBB15_8:                               //   in Loop: Header=BB15_5 Depth=1
	tbz	w0, #31, .LBB15_22
// %bb.9:                               //   in Loop: Header=BB15_5 Depth=1
	add	x24, x20, x22, lsl #5
	mov	x8, x24
	ldr	x0, [x8], #16
	cmp	x0, x8
	b.eq	.LBB15_13
// %bb.10:                              //   in Loop: Header=BB15_5 Depth=1
	ldr	x1, [x28]
	add	x9, x28, #16
	cmp	x1, x9
	b.eq	.LBB15_15
// %bb.11:                              //   in Loop: Header=BB15_5 Depth=1
	ldr	x10, [x8]
	stp	x1, x23, [x24]
	ldr	x11, [x9]
	str	x11, [x8]
	cbz	x0, .LBB15_19
// %bb.12:                              //   in Loop: Header=BB15_5 Depth=1
	str	x0, [x28]
	str	x10, [x9]
	b	.LBB15_4
.LBB15_13:                              //   in Loop: Header=BB15_5 Depth=1
	ldr	x8, [x28]
	add	x1, x28, #16
	cmp	x8, x1
	b.eq	.LBB15_15
// %bb.14:                              //   in Loop: Header=BB15_5 Depth=1
	stp	x8, x23, [x24]
	ldr	x8, [x1]
	str	x8, [x0]
	b	.LBB15_20
.LBB15_15:                              //   in Loop: Header=BB15_5 Depth=1
	cmp	x26, x22
	b.eq	.LBB15_21
// %bb.16:                              //   in Loop: Header=BB15_5 Depth=1
	cbz	x23, .LBB15_3
// %bb.17:                              //   in Loop: Header=BB15_5 Depth=1
	cmp	x23, #1
	b.ne	.LBB15_2
// %bb.18:                              //   in Loop: Header=BB15_5 Depth=1
	ldrb	w8, [x1]
	strb	w8, [x0]
	b	.LBB15_3
.LBB15_19:                              //   in Loop: Header=BB15_5 Depth=1
	mov	x1, x9
.LBB15_20:                              //   in Loop: Header=BB15_5 Depth=1
	str	x1, [x28]
.LBB15_21:                              //   in Loop: Header=BB15_5 Depth=1
	mov	x0, x1
	b	.LBB15_4
.LBB15_22:
	mov	x26, x22
.LBB15_23:
	add	x20, x20, x26, lsl #5
	mov	x8, x20
	ldr	x0, [x8], #16
	cmp	x0, x8
	b.eq	.LBB15_27
// %bb.24:
	mov	x9, x19
	ldr	x1, [x9], #16
	cmp	x1, x9
	b.eq	.LBB15_29
// %bb.25:
	ldr	x11, [x19, #8]
	ldr	x10, [x8]
	stp	x1, x11, [x20]
	ldr	x11, [x19, #16]
	str	x11, [x8]
	cbz	x0, .LBB15_33
// %bb.26:
	str	x0, [x19]
	str	x10, [x19, #16]
	b	.LBB15_38
.LBB15_27:
	mov	x1, x19
	ldr	x8, [x1], #16
	cmp	x8, x1
	b.eq	.LBB15_29
// %bb.28:
	ldr	x9, [x19, #8]
	stp	x8, x9, [x20]
	ldr	x8, [x19, #16]
	str	x8, [x0]
	b	.LBB15_34
.LBB15_29:
	cmp	x20, x19
	b.eq	.LBB15_35
// %bb.30:
	ldr	x2, [x19, #8]
	cbz	x2, .LBB15_37
// %bb.31:
	cmp	x2, #1
	b.ne	.LBB15_36
// %bb.32:
	ldrb	w8, [x1]
	strb	w8, [x0]
	b	.LBB15_37
.LBB15_33:
	mov	x1, x9
.LBB15_34:
	str	x1, [x19]
.LBB15_35:
	mov	x0, x1
	b	.LBB15_38
.LBB15_36:
	bl	memcpy
.LBB15_37:
	ldr	x8, [x19, #8]
	ldr	x9, [x20]
	str	x8, [x20, #8]
	strb	wzr, [x9, x8]
	ldr	x0, [x19]
.LBB15_38:
	str	xzr, [x19, #8]
	strb	wzr, [x0]
	.cfi_def_cfa wsp, 96
	ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             // 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             // 16-byte Folded Reload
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
	.cfi_restore w27
	.cfi_restore w28
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end15:
	.size	_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_, .Lfunc_end15-_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_,"axG",@progbits,_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_,comdat
	.weak	_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_ // -- Begin function _ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_
	.p2align	2
	.type	_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_,@function
_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_: // @_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-80]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 80
	str	x25, [sp, #16]                  // 8-byte Folded Spill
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
	.cfi_offset w25, -64
	.cfi_offset w30, -72
	.cfi_offset w29, -80
	.cfi_remember_state
	ldr	x23, [x1, #8]
	ldr	x25, [x2, #8]
	mov	x19, x3
	mov	x21, x2
	mov	x22, x1
	mov	x20, x0
	cmp	x25, x23
	csel	x2, x25, x23, lo
	cbz	x2, .LBB16_6
// %bb.1:
	ldr	x1, [x21]
	ldr	x0, [x22]
	bl	memcmp
                                        // kill: def $w0 killed $w0 def $x0
	cbz	w0, .LBB16_6
// %bb.2:
	ldr	x24, [x19, #8]
	tbnz	w0, #31, .LBB16_7
.LBB16_3:
	cmp	x24, x23
	csel	x2, x24, x23, lo
	cbz	x2, .LBB16_10
// %bb.4:
	ldr	x1, [x19]
	ldr	x0, [x22]
	bl	memcmp
                                        // kill: def $w0 killed $w0 def $x0
	cbz	w0, .LBB16_10
// %bb.5:
	tbz	w0, #31, .LBB16_11
	b	.LBB16_20
.LBB16_6:
	sub	x8, x23, x25
	mov	x9, #-2147483648                // =0xffffffff80000000
	cmp	x8, x9
	csel	x8, x8, x9, gt
	mov	w9, #2147483647                 // =0x7fffffff
	cmp	x8, x9
	csel	x0, x8, x9, lt
	ldr	x24, [x19, #8]
	tbz	w0, #31, .LBB16_3
.LBB16_7:
	cmp	x24, x25
	csel	x2, x24, x25, lo
	cbz	x2, .LBB16_15
// %bb.8:
	ldr	x1, [x19]
	ldr	x0, [x21]
	bl	memcmp
                                        // kill: def $w0 killed $w0 def $x0
	cbz	w0, .LBB16_15
// %bb.9:
	tbz	w0, #31, .LBB16_16
	b	.LBB16_21
.LBB16_10:
	sub	x8, x23, x24
	mov	x9, #-2147483648                // =0xffffffff80000000
	cmp	x8, x9
	csel	x8, x8, x9, gt
	mov	w9, #2147483647                 // =0x7fffffff
	cmp	x8, x9
	csel	x0, x8, x9, lt
	tbnz	w0, #31, .LBB16_20
.LBB16_11:
	cmp	x24, x25
	csel	x2, x24, x25, lo
	cbz	x2, .LBB16_14
// %bb.12:
	ldr	x1, [x19]
	ldr	x0, [x21]
	bl	memcmp
                                        // kill: def $w0 killed $w0 def $x0
	cbz	w0, .LBB16_14
// %bb.13:
	tbz	w0, #31, .LBB16_21
	b	.LBB16_22
.LBB16_14:
	sub	x8, x25, x24
	mov	x9, #-2147483648                // =0xffffffff80000000
	cmp	x8, x9
	csel	x8, x8, x9, gt
	mov	w9, #2147483647                 // =0x7fffffff
	cmp	x8, x9
	csel	x0, x8, x9, lt
	tbz	w0, #31, .LBB16_21
	b	.LBB16_22
.LBB16_15:
	sub	x8, x25, x24
	mov	x9, #-2147483648                // =0xffffffff80000000
	cmp	x8, x9
	csel	x8, x8, x9, gt
	mov	w9, #2147483647                 // =0x7fffffff
	cmp	x8, x9
	csel	x0, x8, x9, lt
	tbnz	w0, #31, .LBB16_21
.LBB16_16:
	cmp	x24, x23
	csel	x2, x24, x23, lo
	cbz	x2, .LBB16_18
// %bb.17:
	ldr	x1, [x19]
	ldr	x0, [x22]
	bl	memcmp
                                        // kill: def $w0 killed $w0 def $x0
	cbnz	w0, .LBB16_19
.LBB16_18:
	sub	x8, x23, x24
	mov	x9, #-2147483648                // =0xffffffff80000000
	cmp	x8, x9
	csel	x8, x8, x9, gt
	mov	w9, #2147483647                 // =0x7fffffff
	cmp	x8, x9
	csel	x0, x8, x9, lt
.LBB16_19:
	tbnz	w0, #31, .LBB16_22
.LBB16_20:
	mov	x0, x20
	mov	x1, x22
	.cfi_def_cfa wsp, 80
	b	.LBB16_23
.LBB16_21:
	.cfi_restore_state
	.cfi_remember_state
	mov	x0, x20
	mov	x1, x21
	.cfi_def_cfa wsp, 80
	b	.LBB16_23
.LBB16_22:
	.cfi_restore_state
	mov	x0, x20
	mov	x1, x19
	.cfi_def_cfa wsp, 80
.LBB16_23:
	ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
	ldr	x25, [sp, #16]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #80             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w24
	.cfi_restore w25
	.cfi_restore w30
	.cfi_restore w29
	b	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
.Lfunc_end16:
	.size	_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_, .Lfunc_end16-_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEET_SF_SF_SF_T0_,"axG",@progbits,_ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEET_SF_SF_SF_T0_,comdat
	.weak	_ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEET_SF_SF_SF_T0_ // -- Begin function _ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEET_SF_SF_SF_T0_
	.p2align	2
	.type	_ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEET_SF_SF_SF_T0_,@function
_ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEET_SF_SF_SF_T0_: // @_ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEET_SF_SF_SF_T0_
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-96]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 96
	str	x27, [sp, #16]                  // 8-byte Folded Spill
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
	.cfi_offset w27, -80
	.cfi_offset w30, -88
	.cfi_offset w29, -96
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	mov	x24, #-2147483648               // =0xffffffff80000000
	mov	w25, #2147483647                // =0x7fffffff
.LBB17_1:                               // =>This Loop Header: Depth=1
                                        //     Child Loop BB17_4 Depth 2
                                        //     Child Loop BB17_9 Depth 2
	ldr	x26, [x19, #8]
	sub	x22, x21, #32
	b	.LBB17_4
.LBB17_2:                               //   in Loop: Header=BB17_4 Depth=2
	sub	x8, x23, x26
	cmp	x8, x24
	csel	x8, x8, x24, gt
	cmp	x8, x25
	csel	x0, x8, x25, lt
.LBB17_3:                               //   in Loop: Header=BB17_4 Depth=2
	add	x21, x21, #32
	add	x22, x22, #32
	tbz	w0, #31, .LBB17_6
.LBB17_4:                               //   Parent Loop BB17_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	ldr	x23, [x21, #8]
	cmp	x26, x23
	csel	x2, x26, x23, lo
	cbz	x2, .LBB17_2
// %bb.5:                               //   in Loop: Header=BB17_4 Depth=2
	ldr	x1, [x19]
	ldr	x0, [x21]
	bl	memcmp
                                        // kill: def $w0 killed $w0 def $x0
	cbnz	w0, .LBB17_3
	b	.LBB17_2
.LBB17_6:                               //   in Loop: Header=BB17_1 Depth=1
	sub	x23, x21, #32
	b	.LBB17_9
.LBB17_7:                               //   in Loop: Header=BB17_9 Depth=2
	sub	x8, x26, x27
	cmp	x8, x24
	csel	x8, x8, x24, gt
	cmp	x8, x25
	csel	x0, x8, x25, lt
.LBB17_8:                               //   in Loop: Header=BB17_9 Depth=2
	sub	x20, x20, #32
	tbz	w0, #31, .LBB17_11
.LBB17_9:                               //   Parent Loop BB17_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	ldur	x27, [x20, #-24]
	cmp	x27, x26
	csel	x2, x27, x26, lo
	cbz	x2, .LBB17_7
// %bb.10:                              //   in Loop: Header=BB17_9 Depth=2
	ldur	x1, [x20, #-32]
	ldr	x0, [x19]
	bl	memcmp
                                        // kill: def $w0 killed $w0 def $x0
	cbnz	w0, .LBB17_8
	b	.LBB17_7
.LBB17_11:                              //   in Loop: Header=BB17_1 Depth=1
	cmp	x23, x20
	b.hs	.LBB17_13
// %bb.12:                              //   in Loop: Header=BB17_1 Depth=1
	mov	x0, x23
	mov	x1, x20
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
	b	.LBB17_1
.LBB17_13:
	mov	x0, x22
	.cfi_def_cfa wsp, 96
	ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
	ldr	x27, [sp, #16]                  // 8-byte Folded Reload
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
	.cfi_restore w27
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end17:
	.size	_ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEET_SF_SF_SF_T0_, .Lfunc_end17-_ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEET_SF_SF_SF_T0_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_,"axG",@progbits,_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_,comdat
	.weak	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_ // -- Begin function _ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_
	.p2align	2
	.type	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_,@function
_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_: // @_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_
	.cfi_startproc
// %bb.0:
	cmp	x0, x1
	b.eq	.LBB18_44
// %bb.1:
	sub	sp, sp, #144
	.cfi_def_cfa_offset 144
	stp	x29, x30, [sp, #48]             // 16-byte Folded Spill
	stp	x28, x27, [sp, #64]             // 16-byte Folded Spill
	stp	x26, x25, [sp, #80]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #96]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #112]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #128]            // 16-byte Folded Spill
	add	x29, sp, #48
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
	add	x8, x0, #32
	mov	x19, x1
	mov	x20, x0
	cmp	x8, x1
	b.eq	.LBB18_43
// %bb.2:
	add	x9, sp, #16
	add	x10, x20, #16
	add	x23, x20, #48
	add	x21, x9, #16
	mov	x26, #-2147483648               // =0xffffffff80000000
	mov	w27, #2147483647                // =0x7fffffff
	mov	x22, x20
	str	x10, [sp, #8]                   // 8-byte Folded Spill
	b	.LBB18_5
.LBB18_3:                               //   in Loop: Header=BB18_5 Depth=1
	mov	x0, x24
	bl	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_
.LBB18_4:                               //   in Loop: Header=BB18_5 Depth=1
	add	x8, x24, #32
	add	x23, x23, #32
	mov	x22, x24
	cmp	x8, x19
	b.eq	.LBB18_43
.LBB18_5:                               // =>This Loop Header: Depth=1
                                        //     Child Loop BB18_17 Depth 2
	ldr	x25, [x22, #40]
	ldr	x28, [x20, #8]
	mov	x24, x8
	cmp	x28, x25
	csel	x2, x28, x25, lo
	cbz	x2, .LBB18_8
// %bb.6:                               //   in Loop: Header=BB18_5 Depth=1
	ldr	x1, [x20]
	ldr	x0, [x24]
	bl	memcmp
                                        // kill: def $w0 killed $w0 def $x0
	cbz	w0, .LBB18_8
// %bb.7:                               //   in Loop: Header=BB18_5 Depth=1
	tbz	w0, #31, .LBB18_3
	b	.LBB18_9
.LBB18_8:                               //   in Loop: Header=BB18_5 Depth=1
	sub	x8, x25, x28
	cmp	x8, x26
	csel	x8, x8, x26, gt
	cmp	x8, x27
	csel	x0, x8, x27, lt
	tbz	w0, #31, .LBB18_3
.LBB18_9:                               //   in Loop: Header=BB18_5 Depth=1
	str	x21, [sp, #16]
	add	x28, x22, #48
	ldr	x1, [x24]
	cmp	x1, x28
	b.eq	.LBB18_11
// %bb.10:                              //   in Loop: Header=BB18_5 Depth=1
	ldr	x8, [x28]
	str	x1, [sp, #16]
	str	x8, [sp, #32]
	b	.LBB18_12
.LBB18_11:                              //   in Loop: Header=BB18_5 Depth=1
	add	x2, x25, #1
	mov	x0, x21
	bl	memcpy
	ldr	x25, [x22, #40]
.LBB18_12:                              //   in Loop: Header=BB18_5 Depth=1
	sub	x8, x24, x20
	str	x25, [sp, #24]
	asr	x8, x8, #5
	str	x28, [x24]
	str	xzr, [x22, #40]
	cmp	x8, #1
	strb	wzr, [x22, #48]
	b.lt	.LBB18_28
// %bb.13:                              //   in Loop: Header=BB18_5 Depth=1
	add	x28, x8, #1
	mov	x25, x23
	mov	x22, x24
	b	.LBB18_17
.LBB18_14:                              //   in Loop: Header=BB18_17 Depth=2
	ldrb	w8, [x1]
	strb	w8, [x0]
.LBB18_15:                              //   in Loop: Header=BB18_17 Depth=2
	ldur	x8, [x25, #-40]
	ldur	x9, [x25, #-16]
	stur	x8, [x25, #-8]
	strb	wzr, [x9, x8]
	ldur	x0, [x25, #-48]
.LBB18_16:                              //   in Loop: Header=BB18_17 Depth=2
	sub	x28, x28, #1
	stur	xzr, [x25, #-40]
	sub	x22, x22, #32
	cmp	x28, #1
	sub	x25, x25, #32
	strb	wzr, [x0]
	b.le	.LBB18_28
.LBB18_17:                              //   Parent Loop BB18_5 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	ldur	x0, [x25, #-16]
	cmp	x25, x0
	b.eq	.LBB18_21
// %bb.18:                              //   in Loop: Header=BB18_17 Depth=2
	ldur	x1, [x25, #-48]
	sub	x8, x25, #32
	cmp	x8, x1
	b.eq	.LBB18_23
// %bb.19:                              //   in Loop: Header=BB18_17 Depth=2
	ldp	x9, x10, [x25, #-40]
	ldr	x8, [x25]
	stp	x1, x9, [x25, #-16]
	str	x10, [x25]
	cbz	x0, .LBB18_26
// %bb.20:                              //   in Loop: Header=BB18_17 Depth=2
	stur	x0, [x25, #-48]
	stur	x8, [x25, #-32]
	b	.LBB18_16
.LBB18_21:                              //   in Loop: Header=BB18_17 Depth=2
	ldur	x8, [x25, #-48]
	sub	x1, x25, #32
	cmp	x1, x8
	b.eq	.LBB18_23
// %bb.22:                              //   in Loop: Header=BB18_17 Depth=2
	ldp	x9, x10, [x25, #-40]
	stp	x8, x9, [x25, #-16]
	str	x10, [x0]
	b	.LBB18_27
.LBB18_23:                              //   in Loop: Header=BB18_17 Depth=2
	ldur	x2, [x25, #-40]
	cbz	x2, .LBB18_15
// %bb.24:                              //   in Loop: Header=BB18_17 Depth=2
	cmp	x2, #1
	b.eq	.LBB18_14
// %bb.25:                              //   in Loop: Header=BB18_17 Depth=2
	bl	memcpy
	b	.LBB18_15
.LBB18_26:                              //   in Loop: Header=BB18_17 Depth=2
	sub	x1, x22, #16
.LBB18_27:                              //   in Loop: Header=BB18_17 Depth=2
	mov	x0, x1
	stur	x1, [x25, #-48]
	b	.LBB18_16
.LBB18_28:                              //   in Loop: Header=BB18_5 Depth=1
	ldr	x0, [x20]
	ldr	x8, [sp, #8]                    // 8-byte Folded Reload
	cmp	x0, x8
	b.eq	.LBB18_32
// %bb.29:                              //   in Loop: Header=BB18_5 Depth=1
	ldp	x8, x2, [sp, #16]
	cmp	x8, x21
	b.eq	.LBB18_35
// %bb.30:                              //   in Loop: Header=BB18_5 Depth=1
	stp	x8, x2, [x20]
	ldr	x9, [x20, #16]
	ldr	x8, [sp, #32]
	str	x8, [x20, #16]
	cbz	x0, .LBB18_34
// %bb.31:                              //   in Loop: Header=BB18_5 Depth=1
	mov	x8, x0
	str	x0, [sp, #16]
	str	x9, [sp, #32]
	b	.LBB18_41
.LBB18_32:                              //   in Loop: Header=BB18_5 Depth=1
	ldp	x8, x2, [sp, #16]
	cmp	x8, x21
	b.eq	.LBB18_35
// %bb.33:                              //   in Loop: Header=BB18_5 Depth=1
	stp	x8, x2, [x20]
	ldr	x8, [sp, #32]
	str	x8, [x20, #16]
.LBB18_34:                              //   in Loop: Header=BB18_5 Depth=1
	str	x21, [sp, #16]
	mov	x8, x21
	b	.LBB18_41
.LBB18_35:                              //   in Loop: Header=BB18_5 Depth=1
	add	x8, sp, #16
	cmp	x8, x20
	mov	x8, x21
	b.eq	.LBB18_41
// %bb.36:                              //   in Loop: Header=BB18_5 Depth=1
	cbz	x2, .LBB18_40
// %bb.37:                              //   in Loop: Header=BB18_5 Depth=1
	cmp	x2, #1
	b.ne	.LBB18_39
// %bb.38:                              //   in Loop: Header=BB18_5 Depth=1
	ldrb	w8, [sp, #32]
	strb	w8, [x0]
	b	.LBB18_40
.LBB18_39:                              //   in Loop: Header=BB18_5 Depth=1
	mov	x1, x21
	bl	memcpy
.LBB18_40:                              //   in Loop: Header=BB18_5 Depth=1
	ldr	x8, [sp, #24]
	ldr	x9, [x20]
	str	x8, [x20, #8]
	strb	wzr, [x9, x8]
	ldr	x8, [sp, #16]
.LBB18_41:                              //   in Loop: Header=BB18_5 Depth=1
	str	xzr, [sp, #24]
	strb	wzr, [x8]
	ldr	x0, [sp, #16]
	cmp	x0, x21
	b.eq	.LBB18_4
// %bb.42:                              //   in Loop: Header=BB18_5 Depth=1
	bl	_ZdlPv
	b	.LBB18_4
.LBB18_43:
	.cfi_def_cfa wsp, 144
	ldp	x20, x19, [sp, #128]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             // 16-byte Folded Reload
	ldp	x26, x25, [sp, #80]             // 16-byte Folded Reload
	ldp	x28, x27, [sp, #64]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #48]             // 16-byte Folded Reload
	add	sp, sp, #144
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
.LBB18_44:
	ret
.Lfunc_end18:
	.size	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_, .Lfunc_end18-_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_,"axG",@progbits,_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_,comdat
	.weak	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_ // -- Begin function _ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_
	.p2align	2
	.type	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_,@function
_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_: // @_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	str	x25, [sp, #48]                  // 8-byte Folded Spill
	stp	x24, x23, [sp, #64]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #80]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 80
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w24, -48
	.cfi_offset w25, -64
	.cfi_offset w30, -72
	.cfi_offset w29, -80
	mov	x8, sp
	mov	x22, x0
	mov	x20, x0
	add	x23, x8, #16
	str	x23, [sp]
	mov	x19, x23
	ldr	x1, [x22], #16
	cmp	x1, x22
	b.eq	.LBB19_2
// %bb.1:
	ldr	x8, [x20, #16]
	str	x1, [sp]
	str	x8, [sp, #16]
	ldr	x21, [x20, #8]
	b	.LBB19_3
.LBB19_2:
	ldr	x21, [x20, #8]
	mov	x0, x19
	add	x2, x21, #1
	bl	memcpy
.LBB19_3:
	mov	x24, #-2147483648               // =0xffffffff80000000
	mov	w25, #2147483647                // =0x7fffffff
	str	x21, [sp, #8]
	stp	x22, xzr, [x20]
	strb	wzr, [x20, #16]
	b	.LBB19_7
.LBB19_4:                               //   in Loop: Header=BB19_7 Depth=1
	ldrb	w8, [x1]
	strb	w8, [x0]
.LBB19_5:                               //   in Loop: Header=BB19_7 Depth=1
	ldur	x8, [x20, #-24]
	ldr	x9, [x20]
	str	x8, [x20, #8]
	strb	wzr, [x9, x8]
	ldur	x0, [x20, #-32]
.LBB19_6:                               //   in Loop: Header=BB19_7 Depth=1
	stur	xzr, [x20, #-24]
	sub	x20, x20, #32
	strb	wzr, [x0]
	ldr	x21, [sp, #8]
.LBB19_7:                               // =>This Inner Loop Header: Depth=1
	ldur	x22, [x20, #-24]
	cmp	x22, x21
	csel	x2, x22, x21, lo
	cbz	x2, .LBB19_9
// %bb.8:                               //   in Loop: Header=BB19_7 Depth=1
	ldur	x1, [x20, #-32]
	ldr	x0, [sp]
	bl	memcmp
	mov	w8, w0
	cbnz	w0, .LBB19_10
.LBB19_9:                               //   in Loop: Header=BB19_7 Depth=1
	sub	x8, x21, x22
	cmp	x8, x24
	csel	x8, x8, x24, gt
	cmp	x8, x25
	csel	x8, x8, x25, lt
.LBB19_10:                              //   in Loop: Header=BB19_7 Depth=1
	mov	x9, x20
	ldr	x0, [x9], #16
	cmp	x9, x0
	tbz	w8, #31, .LBB19_22
// %bb.11:                              //   in Loop: Header=BB19_7 Depth=1
	b.eq	.LBB19_15
// %bb.12:                              //   in Loop: Header=BB19_7 Depth=1
	ldur	x1, [x20, #-32]
	sub	x8, x20, #16
	cmp	x8, x1
	b.eq	.LBB19_17
// %bb.13:                              //   in Loop: Header=BB19_7 Depth=1
	ldur	x10, [x20, #-16]
	ldr	x9, [x20, #16]
	stp	x1, x22, [x20]
	str	x10, [x20, #16]
	cbz	x0, .LBB19_20
// %bb.14:                              //   in Loop: Header=BB19_7 Depth=1
	stur	x0, [x20, #-32]
	stur	x9, [x20, #-16]
	b	.LBB19_6
.LBB19_15:                              //   in Loop: Header=BB19_7 Depth=1
	ldur	x8, [x20, #-32]
	sub	x1, x20, #16
	cmp	x1, x8
	b.eq	.LBB19_17
// %bb.16:                              //   in Loop: Header=BB19_7 Depth=1
	ldur	x9, [x20, #-16]
	stp	x8, x22, [x20]
	str	x9, [x20, #16]
	b	.LBB19_21
.LBB19_17:                              //   in Loop: Header=BB19_7 Depth=1
	cbz	x22, .LBB19_5
// %bb.18:                              //   in Loop: Header=BB19_7 Depth=1
	cmp	x22, #1
	b.eq	.LBB19_4
// %bb.19:                              //   in Loop: Header=BB19_7 Depth=1
	mov	x2, x22
	bl	memcpy
	b	.LBB19_5
.LBB19_20:                              //   in Loop: Header=BB19_7 Depth=1
	mov	x1, x8
.LBB19_21:                              //   in Loop: Header=BB19_7 Depth=1
	mov	x0, x1
	stur	x1, [x20, #-32]
	b	.LBB19_6
.LBB19_22:
	b.eq	.LBB19_26
// %bb.23:
	ldr	x8, [sp]
	cmp	x8, x23
	b.eq	.LBB19_29
// %bb.24:
	stp	x8, x21, [x20]
	ldr	x8, [x20, #16]
	ldr	x9, [sp, #16]
	str	x9, [x20, #16]
	cbz	x0, .LBB19_28
// %bb.25:
	mov	x19, x0
	str	x0, [sp]
	str	x8, [sp, #16]
	b	.LBB19_35
.LBB19_26:
	ldr	x8, [sp]
	cmp	x8, x23
	b.eq	.LBB19_29
// %bb.27:
	stp	x8, x21, [x20]
	ldr	x8, [sp, #16]
	str	x8, [x0]
.LBB19_28:
	str	x19, [sp]
	b	.LBB19_35
.LBB19_29:
	mov	x8, sp
	cmp	x20, x8
	b.eq	.LBB19_35
// %bb.30:
	cbz	x21, .LBB19_34
// %bb.31:
	cmp	x21, #1
	b.ne	.LBB19_33
// %bb.32:
	ldrb	w8, [sp, #16]
	strb	w8, [x0]
	b	.LBB19_34
.LBB19_33:
	mov	x1, x19
	mov	x2, x21
	bl	memcpy
.LBB19_34:
	ldr	x8, [sp, #8]
	ldr	x9, [x20]
	str	x8, [x20, #8]
	strb	wzr, [x9, x8]
	ldr	x19, [sp]
.LBB19_35:
	str	xzr, [sp, #8]
	strb	wzr, [x19]
	ldr	x0, [sp]
	cmp	x0, x23
	b.eq	.LBB19_37
// %bb.36:
	bl	_ZdlPv
.LBB19_37:
	.cfi_def_cfa wsp, 112
	ldp	x20, x19, [sp, #96]             // 16-byte Folded Reload
	ldr	x25, [sp, #48]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #80]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #112
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w24
	.cfi_restore w25
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end19:
	.size	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_, .Lfunc_end19-_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,"axG",@progbits,_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,comdat
	.weak	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_ // -- Begin function _ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
	.p2align	2
	.type	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,@function
_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_: // @_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-96]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 96
	stp	x28, x27, [sp, #16]             // 16-byte Folded Spill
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
	.cfi_offset w27, -72
	.cfi_offset w28, -80
	.cfi_offset w30, -88
	.cfi_offset w29, -96
	.cfi_remember_state
	ldp	x20, x25, [x0]
	mov	x9, #9223372036854775776        // =0x7fffffffffffffe0
	sub	x8, x25, x20
	cmp	x8, x9
	b.eq	.LBB20_24
// %bb.1:
	asr	x8, x8, #5
	mov	x11, #288230376151711743        // =0x3ffffffffffffff
	mov	x23, x2
	mov	x19, x0
	mov	x21, x1
	cmp	x8, #1
	csinc	x9, x8, xzr, hi
	adds	x10, x9, x8
	cmp	x10, x11
	csel	x10, x10, x11, lo
	cmn	x9, x8
	sub	x8, x1, x20
	asr	x27, x8, #5
	csel	x24, x11, x10, hs
	cbz	x24, .LBB20_3
// %bb.2:
	lsl	x0, x24, #5
	bl	_Znwm
	mov	x22, x0
	b	.LBB20_4
.LBB20_3:
	mov	x22, xzr
.LBB20_4:
	mov	x26, x23
	add	x27, x22, x27, lsl #5
	ldr	x1, [x26], #16
	add	x0, x27, #16
	cmp	x1, x26
	str	x0, [x27]
	b.eq	.LBB20_6
// %bb.5:
	ldp	x28, x8, [x23, #8]
	str	x1, [x27]
	str	x8, [x0]
	b	.LBB20_7
.LBB20_6:
	ldr	x28, [x23, #8]
	add	x2, x28, #1
	bl	memcpy
.LBB20_7:
	stp	x26, xzr, [x23]
	cmp	x20, x21
	mov	x26, x22
	str	x28, [x27, #8]
	strb	wzr, [x23, #16]
	b.eq	.LBB20_14
// %bb.8:
	mov	x23, xzr
	b	.LBB20_11
.LBB20_9:                               //   in Loop: Header=BB20_11 Depth=1
	ldr	x10, [x26]
	ldr	x27, [x8, #8]
	str	x1, [x9]
	str	x10, [x9, #16]
.LBB20_10:                              //   in Loop: Header=BB20_11 Depth=1
	add	x8, x22, x23
	add	x9, x20, x23
	add	x23, x23, #32
	str	x27, [x8, #8]
	add	x8, x20, x23
	cmp	x8, x21
	stp	x26, xzr, [x9]
	strb	wzr, [x26]
	b.eq	.LBB20_13
.LBB20_11:                              // =>This Inner Loop Header: Depth=1
	add	x8, x20, x23
	add	x9, x22, x23
	mov	x26, x8
	add	x0, x9, #16
	ldr	x1, [x26], #16
	str	x0, [x9]
	cmp	x26, x1
	b.ne	.LBB20_9
// %bb.12:                              //   in Loop: Header=BB20_11 Depth=1
	ldr	x27, [x8, #8]
	add	x2, x27, #1
	bl	memcpy
	b	.LBB20_10
.LBB20_13:
	add	x26, x22, x23
.LBB20_14:
	cmp	x25, x21
	b.eq	.LBB20_23
// %bb.15:
	mov	x23, xzr
	b	.LBB20_18
.LBB20_16:                              //   in Loop: Header=BB20_18 Depth=1
	ldr	x10, [x27]
	ldr	x28, [x8, #8]
	str	x1, [x9, #32]
	str	x10, [x9, #48]
.LBB20_17:                              //   in Loop: Header=BB20_18 Depth=1
	add	x8, x26, x23
	add	x9, x21, x23
	add	x23, x23, #32
	str	x28, [x8, #40]
	add	x8, x21, x23
	cmp	x8, x25
	stp	x27, xzr, [x9]
	strb	wzr, [x27]
	b.eq	.LBB20_20
.LBB20_18:                              // =>This Inner Loop Header: Depth=1
	add	x8, x21, x23
	add	x9, x26, x23
	mov	x27, x8
	add	x0, x9, #48
	ldr	x1, [x27], #16
	str	x0, [x9, #32]
	cmp	x27, x1
	b.ne	.LBB20_16
// %bb.19:                              //   in Loop: Header=BB20_18 Depth=1
	ldr	x28, [x8, #8]
	add	x2, x28, #1
	bl	memcpy
	b	.LBB20_17
.LBB20_20:
	add	x8, x26, x23
	add	x21, x8, #32
	cbz	x20, .LBB20_22
.LBB20_21:
	mov	x0, x20
	bl	_ZdlPv
.LBB20_22:
	add	x8, x22, x24, lsl #5
	stp	x22, x21, [x19]
	str	x8, [x19, #16]
	.cfi_def_cfa wsp, 96
	ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             // 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             // 16-byte Folded Reload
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
	.cfi_restore w27
	.cfi_restore w28
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB20_23:
	.cfi_restore_state
	add	x21, x26, #32
	cbnz	x20, .LBB20_21
	b	.LBB20_22
.LBB20_24:
	adrp	x0, .L.str.102
	add	x0, x0, :lo12:.L.str.102
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end20:
	.size	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_, .Lfunc_end20-_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
	.cfi_endproc
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZZ4mainEN3$_08__invokeEPKcPK4statiP3FTW
	.type	_ZZ4mainEN3$_08__invokeEPKcPK4statiP3FTW,@function
_ZZ4mainEN3$_08__invokeEPKcPK4statiP3FTW: // @"_ZZ4mainEN3$_08__invokeEPKcPK4statiP3FTW"
	.cfi_startproc
// %bb.0:
	b	remove
.Lfunc_end21:
	.size	_ZZ4mainEN3$_08__invokeEPKcPK4statiP3FTW, .Lfunc_end21-_ZZ4mainEN3$_08__invokeEPKcPK4statiP3FTW
	.cfi_endproc
                                        // -- End function
	.section	.text.startup,"ax",@progbits
	.p2align	2                               // -- Begin function _GLOBAL__sub_I_patterns.cpp
	.type	_GLOBAL__sub_I_patterns.cpp,@function
_GLOBAL__sub_I_patterns.cpp:            // @_GLOBAL__sub_I_patterns.cpp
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
	adrp	x19, __dso_handle
	add	x19, x19, :lo12:__dso_handle
	adrp	x1, _ZL4seenB5cxx11
	add	x1, x1, :lo12:_ZL4seenB5cxx11
	adrp	x0, _ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	add	x0, x0, :lo12:_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	mov	x2, x19
	stp	xzr, xzr, [x1]
	str	xzr, [x1, #16]
	bl	__cxa_atexit
	adrp	x1, _ZL3topB5cxx11
	add	x1, x1, :lo12:_ZL3topB5cxx11
	adrp	x0, _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev
	add	x0, x0, :lo12:_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev
	mov	x8, x1
	strb	wzr, [x8, #16]!
	stp	x8, xzr, [x1]
	mov	x2, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	__cxa_atexit
.Lfunc_end22:
	.size	_GLOBAL__sub_I_patterns.cpp, .Lfunc_end22-_GLOBAL__sub_I_patterns.cpp
	.cfi_endproc
                                        // -- End function
	.type	_ZL4seenB5cxx11,@object         // @_ZL4seenB5cxx11
	.local	_ZL4seenB5cxx11
	.comm	_ZL4seenB5cxx11,24,8
	.hidden	__dso_handle
	.type	_ZL3topB5cxx11,@object          // @_ZL3topB5cxx11
	.local	_ZL3topB5cxx11
	.comm	_ZL3topB5cxx11,32,8
	.type	.L__const.main.folder,@object   // @__const.main.folder
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__const.main.folder:
	.asciz	"/tmp/lasm-patternsXXXXXX"
	.size	.L__const.main.folder, 25

	.type	.L.str,@object                  // @.str
.L.str:
	.asciz	"a"
	.size	.L.str, 2

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"a/x"
	.size	.L.str.2, 4

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"a/x/y"
	.size	.L.str.3, 6

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"b"
	.size	.L.str.4, 2

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	".hid"
	.size	.L.str.5, 5

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"a/f1"
	.size	.L.str.6, 5

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"a/f2.c"
	.size	.L.str.7, 7

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"a/x/f1"
	.size	.L.str.8, 7

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"a/x/y/z"
	.size	.L.str.9, 8

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"b/f1"
	.size	.L.str.10, 5

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	".dot"
	.size	.L.str.11, 5

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"c.c"
	.size	.L.str.12, 4

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"d.c"
	.size	.L.str.13, 4

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"q s"
	.size	.L.str.14, 4

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"[x]"
	.size	.L.str.15, 4

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"la"
	.size	.L.str.17, 3

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"nowhere"
	.size	.L.str.18, 8

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"dang"
	.size	.L.str.19, 5

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"w"
	.size	.L.str.20, 2

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"int main;\n"
	.size	.L.str.21, 11

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"*"
	.size	.L.str.22, 2

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	".*"
	.size	.L.str.23, 3

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"*/f?"
	.size	.L.str.24, 5

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"*/*/"
	.size	.L.str.25, 5

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	"[a-c]*.c"
	.size	.L.str.26, 9

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"{d,c}.c"
	.size	.L.str.27, 8

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"{a,b}/{f1,x/*}"
	.size	.L.str.28, 15

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"none*"
	.size	.L.str.29, 6

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"none"
	.size	.L.str.30, 5

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	"\\[x\\]"
	.size	.L.str.31, 6

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	"./a/../b/*"
	.size	.L.str.32, 11

	.type	.L.str.33,@object               // @.str.33
.L.str.33:
	.asciz	"HOME"
	.size	.L.str.33, 5

	.type	.L.str.34,@object               // @.str.34
.L.str.34:
	.asciz	"/tmp/home"
	.size	.L.str.34, 10

	.type	.L.str.35,@object               // @.str.35
.L.str.35:
	.asciz	"~/nothing"
	.size	.L.str.35, 10

	.type	.L.str.36,@object               // @.str.36
.L.str.36:
	.asciz	"*.c"
	.size	.L.str.36, 4

	.type	.L.str.37,@object               // @.str.37
.L.str.37:
	.asciz	"b/*"
	.size	.L.str.37, 4

	.type	.L.str.38,@object               // @.str.38
.L.str.38:
	.asciz	"append %d %d %s %s\n"
	.size	.L.str.38, 20

	.type	.L.str.39,@object               // @.str.39
.L.str.39:
	.asciz	"X"
	.size	.L.str.39, 2

	.type	.L.str.40,@object               // @.str.40
.L.str.40:
	.asciz	"one two"
	.size	.L.str.40, 8

	.type	.L.str.41,@object               // @.str.41
.L.str.41:
	.asciz	"NO"
	.size	.L.str.41, 3

	.type	.L.str.42,@object               // @.str.42
.L.str.42:
	.asciz	"a 'b c' \"$X\" $X"
	.size	.L.str.42, 16

	.type	.L.str.43,@object               // @.str.43
.L.str.43:
	.asciz	"*.c \"*.c\""
	.size	.L.str.43, 10

	.type	.L.str.44,@object               // @.str.44
.L.str.44:
	.asciz	"~/bin ${NO:-other} ${X%% *} ${#X} $((2 * (3 + 4)))"
	.size	.L.str.44, 51

	.type	.L.str.45,@object               // @.str.45
.L.str.45:
	.asciz	"$(echo from; echo shell) `echo old`"
	.size	.L.str.45, 36

	.type	.L.str.46,@object               // @.str.46
.L.str.46:
	.asciz	"$(echo no)"
	.size	.L.str.46, 11

	.type	.L.str.47,@object               // @.str.47
.L.str.47:
	.asciz	"$NO"
	.size	.L.str.47, 4

	.type	.L.str.48,@object               // @.str.48
.L.str.48:
	.asciz	"a | b"
	.size	.L.str.48, 6

	.type	.L.str.49,@object               // @.str.49
.L.str.49:
	.asciz	"'open"
	.size	.L.str.49, 6

	.type	.L.str.50,@object               // @.str.50
.L.str.50:
	.zero	1
	.size	.L.str.50, 1

	.type	.L.str.51,@object               // @.str.51
.L.str.51:
	.asciz	"../.."
	.size	.L.str.51, 6

	.type	.L.str.52,@object               // @.str.52
.L.str.52:
	.asciz	"a/x/up"
	.size	.L.str.52, 7

	.type	.L.str.53,@object               // @.str.53
.L.str.53:
	.asciz	"nftw"
	.size	.L.str.53, 5

	.type	.L.str.54,@object               // @.str.54
.L.str.54:
	.asciz	"depth"
	.size	.L.str.54, 6

	.type	.L.str.55,@object               // @.str.55
.L.str.55:
	.asciz	"./a/"
	.size	.L.str.55, 5

	.type	.L.str.56,@object               // @.str.56
.L.str.56:
	.asciz	"moves"
	.size	.L.str.56, 6

	.type	.L.str.57,@object               // @.str.57
.L.str.57:
	.asciz	"follows"
	.size	.L.str.57, 8

	.type	.L.str.58,@object               // @.str.58
.L.str.58:
	.asciz	"skips"
	.size	.L.str.58, 6

	.type	.L.str.59,@object               // @.str.59
.L.str.59:
	.asciz	"ftw"
	.size	.L.str.59, 4

	.type	.L.str.60,@object               // @.str.60
.L.str.60:
	.asciz	"through links"
	.size	.L.str.60, 14

	.type	.L.str.61,@object               // @.str.61
.L.str.61:
	.asciz	"stops"
	.size	.L.str.61, 6

	.type	.L.str.62,@object               // @.str.62
.L.str.62:
	.asciz	"missing"
	.size	.L.str.62, 8

	.type	.L.str.63,@object               // @.str.63
.L.str.63:
	.asciz	"nothing"
	.size	.L.str.63, 8

	.type	.L.str.64,@object               // @.str.64
.L.str.64:
	.asciz	"/"
	.size	.L.str.64, 2

	.type	.L.str.65,@object               // @.str.65
.L.str.65:
	.asciz	"%d\n"
	.size	.L.str.65, 4

	.type	.L.str.66,@object               // @.str.66
.L.str.66:
	.asciz	"removed %d\n"
	.size	.L.str.66, 12

	.type	.L.str.67,@object               // @.str.67
.L.str.67:
	.asciz	"UTF-8"
	.size	.L.str.67, 6

	.type	.L.str.68,@object               // @.str.68
.L.str.68:
	.asciz	"ISO-8859-1"
	.size	.L.str.68, 11

	.type	.L.str.69,@object               // @.str.69
.L.str.69:
	.asciz	"caf\351"
	.size	.L.str.69, 5

	.type	.L.str.70,@object               // @.str.70
.L.str.70:
	.asciz	"latin1"
	.size	.L.str.70, 7

	.type	.L.str.71,@object               // @.str.71
.L.str.71:
	.asciz	"caf\303\251"
	.size	.L.str.71, 6

	.type	.L.str.72,@object               // @.str.72
.L.str.72:
	.asciz	"UTF-16"
	.size	.L.str.72, 7

	.type	.L.str.73,@object               // @.str.73
.L.str.73:
	.asciz	"a\360\237\230\200"
	.size	.L.str.73, 6

	.type	.L.str.74,@object               // @.str.74
	.section	.rodata,"a",@progbits
.L.str.74:
	.asciz	"\376\377\000a\330=\336\000"
	.size	.L.str.74, 9

	.type	.L.str.75,@object               // @.str.75
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.75:
	.asciz	"UTF-32LE"
	.size	.L.str.75, 9

	.type	.L.str.76,@object               // @.str.76
.L.str.76:
	.asciz	"\342\202\254"
	.size	.L.str.76, 4

	.type	.L.str.77,@object               // @.str.77
.L.str.77:
	.asciz	"CP1251"
	.size	.L.str.77, 7

	.type	.L.str.78,@object               // @.str.78
.L.str.78:
	.asciz	"\320\237\321\200\320\270"
	.size	.L.str.78, 7

	.type	.L.str.79,@object               // @.str.79
.L.str.79:
	.asciz	"KOI8-R"
	.size	.L.str.79, 7

	.type	.L.str.80,@object               // @.str.80
.L.str.80:
	.asciz	"\360\322\311"
	.size	.L.str.80, 4

	.type	.L.str.81,@object               // @.str.81
.L.str.81:
	.asciz	"ASCII"
	.size	.L.str.81, 6

	.type	.L.str.82,@object               // @.str.82
.L.str.82:
	.asciz	"caf\303\251!"
	.size	.L.str.82, 7

	.type	.L.str.83,@object               // @.str.83
.L.str.83:
	.asciz	"ASCII//TRANSLIT"
	.size	.L.str.83, 16

	.type	.L.str.84,@object               // @.str.84
.L.str.84:
	.asciz	"\342\200\234x\342\200\235 \342\202\254 \344\270\200"
	.size	.L.str.84, 16

	.type	.L.str.85,@object               // @.str.85
.L.str.85:
	.asciz	"ASCII//IGNORE"
	.size	.L.str.85, 14

	.type	.L.str.86,@object               // @.str.86
.L.str.86:
	.asciz	"a\344\270\200z"
	.size	.L.str.86, 6

	.type	.L.str.87,@object               // @.str.87
.L.str.87:
	.asciz	"UTF-16LE"
	.size	.L.str.87, 9

	.type	.L.str.88,@object               // @.str.88
.L.str.88:
	.asciz	"a\342\202"
	.size	.L.str.88, 4

	.type	.L.str.89,@object               // @.str.89
.L.str.89:
	.asciz	"a\377"
	.size	.L.str.89, 3

	.type	.L.str.90,@object               // @.str.90
.L.str.90:
	.asciz	"abcdef"
	.size	.L.str.90, 7

	.type	.L.str.91,@object               // @.str.91
.L.str.91:
	.asciz	"WCHAR_T"
	.size	.L.str.91, 8

	.type	.L.str.92,@object               // @.str.92
.L.str.92:
	.asciz	"WINDOWS-1252"
	.size	.L.str.92, 13

	.type	.L.str.93,@object               // @.str.93
.L.str.93:
	.asciz	"\200"
	.size	.L.str.93, 2

	.type	.L.str.94,@object               // @.str.94
.L.str.94:
	.asciz	"C.UTF-8"
	.size	.L.str.94, 8

	.type	.L.str.95,@object               // @.str.95
.L.str.95:
	.asciz	"%s %d:"
	.size	.L.str.95, 7

	.type	.L.str.96,@object               // @.str.96
.L.str.96:
	.asciz	" %s"
	.size	.L.str.96, 4

	.type	.L.str.98,@object               // @.str.98
.L.str.98:
	.asciz	" [%s]"
	.size	.L.str.98, 6

	.type	.L.str.99,@object               // @.str.99
.L.str.99:
	.asciz	"%s %d\n"
	.size	.L.str.99, 7

	.type	.L.str.100,@object              // @.str.100
.L.str.100:
	.asciz	"  %s\n"
	.size	.L.str.100, 6

	.type	.L.str.101,@object              // @.str.101
.L.str.101:
	.asciz	"%s kind %d base %d level %d folder %d in %s"
	.size	.L.str.101, 44

	.type	.L.str.102,@object              // @.str.102
.L.str.102:
	.asciz	"vector::_M_realloc_insert"
	.size	.L.str.102, 26

	.type	.L.str.103,@object              // @.str.103
.L.str.103:
	.asciz	"basic_string: construction from null is not valid"
	.size	.L.str.103, 50

	.type	.L.str.104,@object              // @.str.104
.L.str.104:
	.asciz	"x"
	.size	.L.str.104, 2

	.type	.L.str.105,@object              // @.str.105
.L.str.105:
	.asciz	" "
	.size	.L.str.105, 2

	.type	.L.str.108,@object              // @.str.108
.L.str.108:
	.asciz	"basic_string::append"
	.size	.L.str.108, 21

	.type	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits,@object // @__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits:
	.asciz	"00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899"
	.size	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits, 201

	.type	.L.str.109,@object              // @.str.109
.L.str.109:
	.asciz	"%s>%s"
	.size	.L.str.109, 6

	.type	.L.str.110,@object              // @.str.110
.L.str.110:
	.asciz	" %s\n"
	.size	.L.str.110, 5

	.type	.L.str.111,@object              // @.str.111
.L.str.111:
	.asciz	" %d %s left %d:"
	.size	.L.str.111, 16

	.type	.L.str.112,@object              // @.str.112
.L.str.112:
	.asciz	"-"
	.size	.L.str.112, 2

	.type	.L.str.113,@object              // @.str.113
.L.str.113:
	.asciz	" %02x"
	.size	.L.str.113, 6

	.type	.L.str.114,@object              // @.str.114
.L.str.114:
	.asciz	"lasm"
	.size	.L.str.114, 5

	.type	.L.str.115,@object              // @.str.115
.L.str.115:
	.asciz	"hello %d"
	.size	.L.str.115, 9

	.type	.L.str.116,@object              // @.str.116
.L.str.116:
	.asciz	"mask %d\n"
	.size	.L.str.116, 9

	.type	.L.str.117,@object              // @.str.117
.L.str.117:
	.asciz	"not this"
	.size	.L.str.117, 9

	.type	.L.str.118,@object              // @.str.118
.L.str.118:
	.asciz	"why: %m"
	.size	.L.str.118, 8

	.type	.L.str.119,@object              // @.str.119
.L.str.119:
	.asciz	"%s"
	.size	.L.str.119, 3

	.section	.init_array,"aw",@init_array
	.p2align	3, 0x0
	.xword	_GLOBAL__sub_I_patterns.cpp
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
	.addrsig_sym _ZL4tellPKcPK4statiP3FTW
	.addrsig_sym _ZL4skipPKcPK4statiP3FTW
	.addrsig_sym _ZL5olderPKcPK4stati
	.addrsig_sym _ZL5stopsPKcPK4stati
	.addrsig_sym __gxx_personality_v0
	.addrsig_sym _ZZ4mainEN3$_08__invokeEPKcPK4statiP3FTW
	.addrsig_sym _GLOBAL__sub_I_patterns.cpp
	.addrsig_sym _Unwind_Resume
	.addrsig_sym _ZL4seenB5cxx11
	.addrsig_sym __dso_handle
	.addrsig_sym _ZL3topB5cxx11

# exit: 3
	.text
	.file	"globals.cpp"
	.section	.text._ZN1AD2Ev,"axG",@progbits,_ZN1AD2Ev,comdat
	.weak	_ZN1AD2Ev                       // -- Begin function _ZN1AD2Ev
	.p2align	2
	.type	_ZN1AD2Ev,@function
_ZN1AD2Ev:                              // @_ZN1AD2Ev
	.cfi_startproc
// %bb.0:
	ldr	w1, [x0]
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	b	printf
.Lfunc_end0:
	.size	_ZN1AD2Ev, .Lfunc_end0-_ZN1AD2Ev
	.cfi_endproc
                                        // -- End function
	.text
	.globl	_Z1fv                           // -- Begin function _Z1fv
	.p2align	2
	.type	_Z1fv,@function
_Z1fv:                                  // @_Z1fv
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
	adrp	x8, _ZGVZ1fvE1l
	add	x8, x8, :lo12:_ZGVZ1fvE1l
	ldarb	w8, [x8]
	tbz	w8, #0, .LBB1_2
.LBB1_1:
	adrp	x8, _ZZ1fvE1l
	ldr	w0, [x8, :lo12:_ZZ1fvE1l]
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB1_2:
	.cfi_restore_state
	adrp	x0, _ZGVZ1fvE1l
	add	x0, x0, :lo12:_ZGVZ1fvE1l
	bl	__cxa_guard_acquire
	cbz	w0, .LBB1_1
// %bb.3:
	mov	w8, #9                          // =0x9
	adrp	x19, _ZZ1fvE1l
	add	x19, x19, :lo12:_ZZ1fvE1l
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	mov	w1, #9                          // =0x9
	str	w8, [x19]
	bl	printf
	adrp	x0, _ZN1AD2Ev
	add	x0, x0, :lo12:_ZN1AD2Ev
	adrp	x2, __dso_handle
	add	x2, x2, :lo12:__dso_handle
	mov	x1, x19
	bl	__cxa_atexit
	adrp	x0, _ZGVZ1fvE1l
	add	x0, x0, :lo12:_ZGVZ1fvE1l
	bl	__cxa_guard_release
	b	.LBB1_1
.Lfunc_end1:
	.size	_Z1fv, .Lfunc_end1-_Z1fv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL5firstv
	.type	_ZL5firstv,@function
_ZL5firstv:                             // @_ZL5firstv
	.cfi_startproc
// %bb.0:
	adrp	x0, .Lstr
	add	x0, x0, :lo12:.Lstr
	b	puts
.Lfunc_end2:
	.size	_ZL5firstv, .Lfunc_end2-_ZL5firstv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL5plainv
	.type	_ZL5plainv,@function
_ZL5plainv:                             // @_ZL5plainv
	.cfi_startproc
// %bb.0:
	adrp	x0, .Lstr.8
	add	x0, x0, :lo12:.Lstr.8
	b	puts
.Lfunc_end3:
	.size	_ZL5plainv, .Lfunc_end3-_ZL5plainv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL3byev
	.type	_ZL3byev,@function
_ZL3byev:                               // @_ZL3byev
	.cfi_startproc
// %bb.0:
	adrp	x0, .Lstr.9
	add	x0, x0, :lo12:.Lstr.9
	b	puts
.Lfunc_end4:
	.size	_ZL3byev, .Lfunc_end4-_ZL3byev
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL4lastv
	.type	_ZL4lastv,@function
_ZL4lastv:                              // @_ZL4lastv
	.cfi_startproc
// %bb.0:
	adrp	x0, .Lstr.10
	add	x0, x0, :lo12:.Lstr.10
	b	puts
.Lfunc_end5:
	.size	_ZL4lastv, .Lfunc_end5-_ZL4lastv
	.cfi_endproc
                                        // -- End function
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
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
	adrp	x8, a
	adrp	x9, _ZL1b
	ldr	w1, [x8, :lo12:a]
	adrp	x8, _ZGVZ1fvE1l
	add	x8, x8, :lo12:_ZGVZ1fvE1l
	ldr	w2, [x9, :lo12:_ZL1b]
	ldarb	w8, [x8]
	tbz	w8, #0, .LBB6_2
.LBB6_1:
	adrp	x8, _ZZ1fvE1l
	adrp	x0, .L.str.5
	add	x0, x0, :lo12:.L.str.5
	ldr	w3, [x8, :lo12:_ZZ1fvE1l]
	bl	printf
	mov	w0, #3                          // =0x3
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
.LBB6_2:
	.cfi_restore_state
	adrp	x0, _ZGVZ1fvE1l
	add	x0, x0, :lo12:_ZGVZ1fvE1l
	mov	w19, w1
	mov	w20, w2
	bl	__cxa_guard_acquire
	mov	w2, w20
	mov	w1, w19
	cbz	w0, .LBB6_1
// %bb.3:
	mov	w8, #9                          // =0x9
	adrp	x21, _ZZ1fvE1l
	add	x21, x21, :lo12:_ZZ1fvE1l
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	mov	w1, #9                          // =0x9
	str	w8, [x21]
	bl	printf
	adrp	x0, _ZN1AD2Ev
	add	x0, x0, :lo12:_ZN1AD2Ev
	adrp	x2, __dso_handle
	add	x2, x2, :lo12:__dso_handle
	mov	x1, x21
	bl	__cxa_atexit
	adrp	x0, _ZGVZ1fvE1l
	add	x0, x0, :lo12:_ZGVZ1fvE1l
	bl	__cxa_guard_release
	mov	w2, w20
	mov	w1, w19
	b	.LBB6_1
.Lfunc_end6:
	.size	main, .Lfunc_end6-main
	.cfi_endproc
                                        // -- End function
	.section	.text.startup,"ax",@progbits
	.p2align	2                               // -- Begin function _GLOBAL__sub_I_globals.cpp
	.type	_GLOBAL__sub_I_globals.cpp,@function
_GLOBAL__sub_I_globals.cpp:             // @_GLOBAL__sub_I_globals.cpp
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
	adrp	x20, .L.str.6
	add	x20, x20, :lo12:.L.str.6
	mov	w8, #7                          // =0x7
	adrp	x19, a
	add	x19, x19, :lo12:a
	mov	x0, x20
	mov	w1, #7                          // =0x7
	str	w8, [x19]
	bl	printf
	adrp	x21, _ZN1AD2Ev
	add	x21, x21, :lo12:_ZN1AD2Ev
	adrp	x22, __dso_handle
	add	x22, x22, :lo12:__dso_handle
	mov	x0, x21
	mov	x1, x19
	mov	x2, x22
	bl	__cxa_atexit
	mov	w8, #8                          // =0x8
	adrp	x19, _ZL1b
	add	x19, x19, :lo12:_ZL1b
	mov	x0, x20
	mov	w1, #8                          // =0x8
	str	w8, [x19]
	bl	printf
	mov	x0, x21
	mov	x1, x19
	mov	x2, x22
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
	b	__cxa_atexit
.Lfunc_end7:
	.size	_GLOBAL__sub_I_globals.cpp, .Lfunc_end7-_GLOBAL__sub_I_globals.cpp
	.cfi_endproc
                                        // -- End function
	.type	a,@object                       // @a
	.bss
	.globl	a
	.p2align	2, 0x0
a:
	.zero	4
	.size	a, 4

	.hidden	__dso_handle
	.type	_ZL1b,@object                   // @_ZL1b
	.local	_ZL1b
	.comm	_ZL1b,4,4
	.type	_ZZ1fvE1l,@object               // @_ZZ1fvE1l
	.local	_ZZ1fvE1l
	.comm	_ZZ1fvE1l,4,4
	.type	_ZGVZ1fvE1l,@object             // @_ZGVZ1fvE1l
	.local	_ZGVZ1fvE1l
	.comm	_ZGVZ1fvE1l,8,8
	.type	.L.str.5,@object                // @.str.5
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.5:
	.asciz	"main %d %d %d\n"
	.size	.L.str.5, 15

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"A%d\n"
	.size	.L.str.6, 5

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"~A%d\n"
	.size	.L.str.7, 6

	.section	.init_array.101,"aw",@init_array
	.p2align	3, 0x0
	.xword	_ZL5firstv
	.section	.init_array,"aw",@init_array
	.p2align	3, 0x0
	.xword	_ZL5plainv
	.xword	_GLOBAL__sub_I_globals.cpp
	.section	.fini_array.101,"aw",@fini_array
	.p2align	3, 0x0
	.xword	_ZL4lastv
	.section	.fini_array,"aw",@fini_array
	.p2align	3, 0x0
	.xword	_ZL3byev
	.type	.Lstr,@object                   // @str
	.section	.rodata.str1.1,"aMS",@progbits,1
.Lstr:
	.asciz	"first"
	.size	.Lstr, 6

	.type	.Lstr.8,@object                 // @str.8
.Lstr.8:
	.asciz	"plain"
	.size	.Lstr.8, 6

	.type	.Lstr.9,@object                 // @str.9
.Lstr.9:
	.asciz	"bye"
	.size	.Lstr.9, 4

	.type	.Lstr.10,@object                // @str.10
.Lstr.10:
	.asciz	"last"
	.size	.Lstr.10, 5

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _ZL5firstv
	.addrsig_sym _ZL5plainv
	.addrsig_sym _ZL3byev
	.addrsig_sym _ZL4lastv
	.addrsig_sym _GLOBAL__sub_I_globals.cpp
	.addrsig_sym a
	.addrsig_sym __dso_handle
	.addrsig_sym _ZL1b
	.addrsig_sym _ZZ1fvE1l
	.addrsig_sym _ZGVZ1fvE1l

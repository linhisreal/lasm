# exit: 3
	.text
	.file	"throws.cpp"
	.globl	_Z4deepi                        // -- Begin function _Z4deepi
	.p2align	2
	.type	_Z4deepi,@function
_Z4deepi:                               // @_Z4deepi
.Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception0
// %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	.cfi_remember_state
	mov	w19, w0
	adrp	x0, .L.str.36
	add	x0, x0, :lo12:.L.str.36
	adrp	x1, .L.str
	add	x1, x1, :lo12:.L.str
	bl	printf
	scvtf	d0, w19
	fmov	d1, #1.50000000
	fmul	d0, d0, d1
	str	d0, [sp, #8]
	cbz	w19, .LBB0_3
// %bb.1:
	sub	w0, w19, #1
.Ltmp0:
	bl	_Z4deepi
.Ltmp1:
// %bb.2:
	ldr	d0, [sp, #8]
	mov	w19, w0
	adrp	x0, .L.str.37
	add	x0, x0, :lo12:.L.str.37
	adrp	x1, .L.str
	add	x1, x1, :lo12:.L.str
	fcvtzs	w20, d0
	bl	printf
	add	w0, w19, w20
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB0_3:
	.cfi_restore_state
	mov	w0, #4                          // =0x4
	bl	__cxa_allocate_exception
	mov	w8, #7                          // =0x7
	str	w8, [x0]
.Ltmp3:
	adrp	x1, _ZTIi
	add	x1, x1, :lo12:_ZTIi
	mov	x2, xzr
	bl	__cxa_throw
.Ltmp4:
// %bb.4:
.LBB0_5:
.Ltmp2:
	b	.LBB0_7
.LBB0_6:
.Ltmp5:
.LBB0_7:
	mov	x19, x0
	adrp	x0, .L.str.37
	add	x0, x0, :lo12:.L.str.37
	adrp	x1, .L.str
	add	x1, x1, :lo12:.L.str
	bl	printf
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end0:
	.size	_Z4deepi, .Lfunc_end0-_Z4deepi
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
	.uleb128 .Ltmp0-.Lfunc_begin0           // >> Call Site 1 <<
	.uleb128 .Ltmp1-.Ltmp0                  //   Call between .Ltmp0 and .Ltmp1
	.uleb128 .Ltmp2-.Lfunc_begin0           //     jumps to .Ltmp2
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp1-.Lfunc_begin0           // >> Call Site 2 <<
	.uleb128 .Ltmp3-.Ltmp1                  //   Call between .Ltmp1 and .Ltmp3
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp3-.Lfunc_begin0           // >> Call Site 3 <<
	.uleb128 .Ltmp4-.Ltmp3                  //   Call between .Ltmp3 and .Ltmp4
	.uleb128 .Ltmp5-.Lfunc_begin0           //     jumps to .Ltmp5
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp4-.Lfunc_begin0           // >> Call Site 4 <<
	.uleb128 .Lfunc_end0-.Ltmp4             //   Call between .Ltmp4 and .Lfunc_end0
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end0:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.globl	_Z2fnv                          // -- Begin function _Z2fnv
	.p2align	2
	.type	_Z2fnv,@function
_Z2fnv:                                 // @_Z2fnv
.Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception1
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
	mov	w0, #16                         // =0x10
	bl	__cxa_allocate_exception
	mov	x19, x0
.Ltmp6:
	adrp	x1, .L.str.1
	add	x1, x1, :lo12:.L.str.1
	bl	_ZNSt13runtime_errorC1EPKc
.Ltmp7:
// %bb.1:
	adrp	x1, _ZTISt13runtime_error
	add	x1, x1, :lo12:_ZTISt13runtime_error
	adrp	x2, _ZNSt13runtime_errorD1Ev
	add	x2, x2, :lo12:_ZNSt13runtime_errorD1Ev
	mov	x0, x19
	bl	__cxa_throw
.LBB1_2:
.Ltmp8:
	mov	x20, x0
	mov	x0, x19
	bl	__cxa_free_exception
	mov	x0, x20
	bl	_Unwind_Resume
.Lfunc_end1:
	.size	_Z2fnv, .Lfunc_end1-_Z2fnv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table1:
.Lexception1:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.uleb128 .Lfunc_begin1-.Lfunc_begin1    // >> Call Site 1 <<
	.uleb128 .Ltmp6-.Lfunc_begin1           //   Call between .Lfunc_begin1 and .Ltmp6
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp6-.Lfunc_begin1           // >> Call Site 2 <<
	.uleb128 .Ltmp7-.Ltmp6                  //   Call between .Ltmp6 and .Ltmp7
	.uleb128 .Ltmp8-.Lfunc_begin1           //     jumps to .Ltmp8
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp7-.Lfunc_begin1           // >> Call Site 3 <<
	.uleb128 .Lfunc_end1-.Ltmp7             //   Call between .Ltmp7 and .Lfunc_end1
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end1:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.globl	_Z11with_floatsddi              // -- Begin function _Z11with_floatsddi
	.p2align	2
	.type	_Z11with_floatsddi,@function
_Z11with_floatsddi:                     // @_Z11with_floatsddi
.Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception2
// %bb.0:
	stp	d9, d8, [sp, #-64]!             // 16-byte Folded Spill
	.cfi_def_cfa_offset 64
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	str	x21, [sp, #32]                  // 8-byte Folded Spill
	stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	.cfi_offset b8, -56
	.cfi_offset b9, -64
	.cfi_remember_state
	mov	w19, w0
	mov	w0, #4                          // =0x4
	fmov	d9, d1
	fmov	d8, d0
	bl	__cxa_allocate_exception
	mov	w8, #1                          // =0x1
	str	w8, [x0]
.Ltmp9:
	adrp	x1, _ZTIi
	add	x1, x1, :lo12:_ZTIi
	mov	x2, xzr
	bl	__cxa_throw
.Ltmp10:
	b	.LBB2_3
.LBB2_1:
.Ltmp11:
	cmp	w1, #1
	b.ne	.LBB2_6
// %bb.2:
	bl	__cxa_begin_catch
	ldr	w20, [x0]
	bl	__cxa_end_catch
	mov	w0, #4                          // =0x4
	bl	__cxa_allocate_exception
	mov	w8, #3                          // =0x3
	str	w8, [x0]
.Ltmp12:
	adrp	x1, _ZTIi
	add	x1, x1, :lo12:_ZTIi
	mov	x2, xzr
	bl	__cxa_throw
.Ltmp13:
.LBB2_3:
.LBB2_4:
.Ltmp14:
	cmp	w1, #1
	b.ne	.LBB2_6
// %bb.5:
	bl	__cxa_begin_catch
	ldr	w21, [x0]
	bl	__cxa_end_catch
	fmul	d0, d8, d9
	mov	w8, #10                         // =0xa
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	mul	w9, w21, w8
	madd	w20, w20, w8, w9
	mov	w8, #51719                      // =0xca07
	movk	w8, #15258, lsl #16
	fadd	d0, d0, d8
	smull	x1, w19, w8
	fadd	d0, d0, d8
	fadd	d0, d0, d8
	fadd	d0, d0, d8
	bl	printf
	add	w0, w20, #2
	.cfi_def_cfa wsp, 64
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	ldr	x21, [sp, #32]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	ldp	d9, d8, [sp], #64               // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w30
	.cfi_restore w29
	.cfi_restore b8
	.cfi_restore b9
	ret
.LBB2_6:
	.cfi_restore_state
	bl	_Unwind_Resume
.Lfunc_end2:
	.size	_Z11with_floatsddi, .Lfunc_end2-_Z11with_floatsddi
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table2:
.Lexception2:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase0-.Lttbaseref0
.Lttbaseref0:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end2-.Lcst_begin2
.Lcst_begin2:
	.uleb128 .Lfunc_begin2-.Lfunc_begin2    // >> Call Site 1 <<
	.uleb128 .Ltmp9-.Lfunc_begin2           //   Call between .Lfunc_begin2 and .Ltmp9
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp9-.Lfunc_begin2           // >> Call Site 2 <<
	.uleb128 .Ltmp10-.Ltmp9                 //   Call between .Ltmp9 and .Ltmp10
	.uleb128 .Ltmp11-.Lfunc_begin2          //     jumps to .Ltmp11
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp10-.Lfunc_begin2          // >> Call Site 3 <<
	.uleb128 .Ltmp12-.Ltmp10                //   Call between .Ltmp10 and .Ltmp12
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp12-.Lfunc_begin2          // >> Call Site 4 <<
	.uleb128 .Ltmp13-.Ltmp12                //   Call between .Ltmp12 and .Ltmp13
	.uleb128 .Ltmp14-.Lfunc_begin2          //     jumps to .Ltmp14
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp13-.Lfunc_begin2          // >> Call Site 5 <<
	.uleb128 .Lfunc_end2-.Ltmp13            //   Call between .Ltmp13 and .Lfunc_end2
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end2:
	.byte	0                               // >> Action Record 1 <<
                                        //   Cleanup
	.byte	0                               //   No further actions
	.byte	1                               // >> Action Record 2 <<
                                        //   Catch TypeInfo 1
	.byte	125                             //   Continue to action 1
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
.Ltmp171:                               // TypeInfo 1
	.xword	.L_ZTIi.DW.stub-.Ltmp171
.Lttbase0:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.globl	_Z5climbi                       // -- Begin function _Z5climbi
	.p2align	2
	.type	_Z5climbi,@function
_Z5climbi:                              // @_Z5climbi
.Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception3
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
	mov	w19, w0
	adrp	x0, .L.str.36
	add	x0, x0, :lo12:.L.str.36
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	bl	printf
	cmp	w19, #5
	b.eq	.LBB3_4
// %bb.1:
	cmp	w19, #3
	b.eq	.LBB3_5
// %bb.2:
.Ltmp20:
	add	w0, w19, #1
	bl	_Z5climbi
.Ltmp21:
// %bb.3:
	adrp	x0, .L.str.37
	add	x0, x0, :lo12:.L.str.37
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	printf
.LBB3_4:
	.cfi_restore_state
	mov	w0, #4                          // =0x4
	bl	__cxa_allocate_exception
	mov	w8, #42                         // =0x2a
	str	w8, [x0]
.Ltmp15:
	adrp	x1, _ZTIi
	add	x1, x1, :lo12:_ZTIi
	mov	x2, xzr
	bl	__cxa_throw
.Ltmp16:
	b	.LBB3_6
.LBB3_5:
	mov	w0, #16                         // =0x10
	bl	__cxa_allocate_exception
	mov	w8, #9                          // =0x9
	str	w8, [x0, #8]
	adrp	x8, _ZTV5Worse+16
	add	x8, x8, :lo12:_ZTV5Worse+16
	str	x8, [x0]
.Ltmp17:
	adrp	x1, _ZTI5Worse
	add	x1, x1, :lo12:_ZTI5Worse
	adrp	x2, _ZN5FaultD2Ev
	add	x2, x2, :lo12:_ZN5FaultD2Ev
	bl	__cxa_throw
.Ltmp18:
.LBB3_6:
.LBB3_7:
.Ltmp19:
	b	.LBB3_9
.LBB3_8:
.Ltmp22:
.LBB3_9:
	mov	x19, x0
	adrp	x0, .L.str.37
	add	x0, x0, :lo12:.L.str.37
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	bl	printf
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end3:
	.size	_Z5climbi, .Lfunc_end3-_Z5climbi
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table3:
.Lexception3:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end3-.Lcst_begin3
.Lcst_begin3:
	.uleb128 .Ltmp20-.Lfunc_begin3          // >> Call Site 1 <<
	.uleb128 .Ltmp21-.Ltmp20                //   Call between .Ltmp20 and .Ltmp21
	.uleb128 .Ltmp22-.Lfunc_begin3          //     jumps to .Ltmp22
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp21-.Lfunc_begin3          // >> Call Site 2 <<
	.uleb128 .Ltmp15-.Ltmp21                //   Call between .Ltmp21 and .Ltmp15
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp15-.Lfunc_begin3          // >> Call Site 3 <<
	.uleb128 .Ltmp16-.Ltmp15                //   Call between .Ltmp15 and .Ltmp16
	.uleb128 .Ltmp22-.Lfunc_begin3          //     jumps to .Ltmp22
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp16-.Lfunc_begin3          // >> Call Site 4 <<
	.uleb128 .Ltmp17-.Ltmp16                //   Call between .Ltmp16 and .Ltmp17
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp17-.Lfunc_begin3          // >> Call Site 5 <<
	.uleb128 .Ltmp18-.Ltmp17                //   Call between .Ltmp17 and .Ltmp18
	.uleb128 .Ltmp19-.Lfunc_begin3          //     jumps to .Ltmp19
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp18-.Lfunc_begin3          // >> Call Site 6 <<
	.uleb128 .Lfunc_end3-.Ltmp18            //   Call between .Ltmp18 and .Lfunc_end3
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end3:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZN5FaultD2Ev,"axG",@progbits,_ZN5FaultD2Ev,comdat
	.weak	_ZN5FaultD2Ev                   // -- Begin function _ZN5FaultD2Ev
	.p2align	2
	.type	_ZN5FaultD2Ev,@function
_ZN5FaultD2Ev:                          // @_ZN5FaultD2Ev
	.cfi_startproc
// %bb.0:
	ret
.Lfunc_end4:
	.size	_ZN5FaultD2Ev, .Lfunc_end4-_ZN5FaultD2Ev
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0                          // -- Begin function main
.LCPI5_0:
	.word	2                               // 0x2
	.word	3                               // 0x3
	.text
	.globl	main
	.p2align	2
	.type	main,@function
main:                                   // @main
.Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception4
// %bb.0:
	sub	sp, sp, #176
	.cfi_def_cfa_offset 176
	str	d8, [sp, #64]                   // 8-byte Folded Spill
	stp	x29, x30, [sp, #80]             // 16-byte Folded Spill
	stp	x28, x27, [sp, #96]             // 16-byte Folded Spill
	stp	x26, x25, [sp, #112]            // 16-byte Folded Spill
	stp	x24, x23, [sp, #128]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #144]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #160]            // 16-byte Folded Spill
	add	x29, sp, #80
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
	.cfi_offset b8, -112
.Ltmp23:
	mov	w0, #1                          // =0x1
	bl	_Z5climbi
.Ltmp24:
	b	.LBB5_3
.LBB5_1:
.Ltmp25:
	cmp	w1, #1
	mov	x19, x0
	b.ne	.LBB5_455
// %bb.2:
	mov	x0, x19
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	bl	printf
	bl	__cxa_end_catch
.LBB5_3:
	adrp	x0, .L.str.40
	add	x0, x0, :lo12:.L.str.40
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	bl	printf
.Ltmp26:
	mov	w0, #4                          // =0x4
	bl	_Z5climbi
.Ltmp27:
	b	.LBB5_20
.LBB5_4:
.Ltmp28:
	cmp	w1, #9
	b.ne	.LBB5_6
// %bb.5:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.48
	add	x0, x0, :lo12:.L.str.48
	bl	printf
	b	.LBB5_19
.LBB5_6:
	cmp	w1, #8
	b.ne	.LBB5_8
// %bb.7:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
	b	.LBB5_19
.LBB5_8:
	cmp	w1, #7
	b.ne	.LBB5_10
// %bb.9:
	bl	__cxa_begin_catch
	cmp	x0, #0
	adrp	x0, .L.str.46
	add	x0, x0, :lo12:.L.str.46
	cset	w1, ne
	bl	printf
	b	.LBB5_19
.LBB5_10:
	cmp	w1, #6
	b.ne	.LBB5_12
// %bb.11:
	bl	__cxa_begin_catch
	ldr	x1, [x0]
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB5_19
.LBB5_12:
	cmp	w1, #5
	b.ne	.LBB5_14
// %bb.13:
	bl	__cxa_begin_catch
	ldr	w1, [x0]
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	bl	printf
	b	.LBB5_19
.LBB5_14:
	cmp	w1, #4
	b.ne	.LBB5_16
// %bb.15:
	bl	__cxa_begin_catch
	ldr	d0, [x0]
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
	b	.LBB5_19
.LBB5_16:
	mov	x19, x1
	bl	__cxa_begin_catch
	cmp	w19, #3
	b.ne	.LBB5_18
// %bb.17:
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB5_19
.LBB5_18:
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	bl	printf
.LBB5_19:
	bl	__cxa_end_catch
.LBB5_20:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.40
	add	x0, x0, :lo12:.L.str.40
	adrp	x1, .L.str.6
	add	x1, x1, :lo12:.L.str.6
	bl	printf
	adrp	x0, .L.str.36
	add	x0, x0, :lo12:.L.str.36
	adrp	x1, .L.str.50
	add	x1, x1, :lo12:.L.str.50
	bl	printf
	mov	w0, #32                         // =0x20
	bl	__cxa_allocate_exception
	adrp	x9, .LCPI5_0
	mov	w8, #1                          // =0x1
	adrp	x24, _ZTV1C+16
	add	x24, x24, :lo12:_ZTV1C+16
	ldr	d8, [x9, :lo12:.LCPI5_0]
	str	w8, [x0, #8]
	add	x8, x24, #32
	str	x24, [x0]
	str	x8, [x0, #16]
	str	d8, [x0, #24]
.Ltmp29:
	adrp	x1, _ZTI1C
	add	x1, x1, :lo12:_ZTI1C
	adrp	x2, _ZN1CD2Ev
	add	x2, x2, :lo12:_ZN1CD2Ev
	bl	__cxa_throw
.Ltmp30:
// %bb.21:
.LBB5_22:
.Ltmp31:
	mov	x20, x1
	mov	x19, x0
	adrp	x0, .L.str.37
	add	x0, x0, :lo12:.L.str.37
	adrp	x1, .L.str.50
	add	x1, x1, :lo12:.L.str.50
	bl	printf
	mov	x0, x19
	cmp	w20, #9
	b.ne	.LBB5_24
// %bb.23:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.48
	add	x0, x0, :lo12:.L.str.48
	bl	printf
	b	.LBB5_37
.LBB5_24:
	cmp	w20, #8
	b.ne	.LBB5_26
// %bb.25:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
	b	.LBB5_37
.LBB5_26:
	cmp	w20, #7
	b.ne	.LBB5_28
// %bb.27:
	bl	__cxa_begin_catch
	cmp	x0, #0
	adrp	x0, .L.str.46
	add	x0, x0, :lo12:.L.str.46
	cset	w1, ne
	bl	printf
	b	.LBB5_37
.LBB5_28:
	cmp	w20, #6
	b.ne	.LBB5_30
// %bb.29:
	bl	__cxa_begin_catch
	ldr	x1, [x0]
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB5_37
.LBB5_30:
	cmp	w20, #5
	b.ne	.LBB5_32
// %bb.31:
	bl	__cxa_begin_catch
	ldr	w1, [x0]
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	bl	printf
	b	.LBB5_37
.LBB5_32:
	cmp	w20, #4
	b.ne	.LBB5_34
// %bb.33:
	bl	__cxa_begin_catch
	ldr	d0, [x0]
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
	b	.LBB5_37
.LBB5_34:
	bl	__cxa_begin_catch
	cmp	w20, #3
	b.ne	.LBB5_36
// %bb.35:
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB5_37
.LBB5_36:
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	bl	printf
.LBB5_37:
	bl	__cxa_end_catch
	mov	w0, #10                         // =0xa
	mov	w28, #9                         // =0x9
	bl	putchar
	adrp	x0, .L.str.40
	add	x0, x0, :lo12:.L.str.40
	adrp	x1, .L.str.7
	add	x1, x1, :lo12:.L.str.7
	bl	printf
	adrp	x0, .L.str.36
	add	x0, x0, :lo12:.L.str.36
	adrp	x1, .L.str.50
	add	x1, x1, :lo12:.L.str.50
	bl	printf
	mov	w0, #48                         // =0x30
	bl	__cxa_allocate_exception
	mov	w8, #1                          // =0x1
	mov	w9, #4                          // =0x4
	str	w8, [x0, #40]
	mov	w8, #5                          // =0x5
	str	w8, [x0, #24]
	adrp	x8, _ZTV1D+24
	add	x8, x8, :lo12:_ZTV1D+24
	str	w9, [x0, #8]
	add	x9, x8, #80
	str	x8, [x0]
	add	x8, x8, #40
	str	x9, [x0, #32]
	str	x8, [x0, #16]
.Ltmp32:
	adrp	x1, _ZTI1D
	add	x1, x1, :lo12:_ZTI1D
	adrp	x2, _ZN1DD1Ev
	add	x2, x2, :lo12:_ZN1DD1Ev
	bl	__cxa_throw
.Ltmp33:
// %bb.38:
.LBB5_39:
.Ltmp34:
	mov	x20, x1
	mov	x19, x0
	adrp	x0, .L.str.37
	add	x0, x0, :lo12:.L.str.37
	adrp	x1, .L.str.50
	add	x1, x1, :lo12:.L.str.50
	bl	printf
	mov	x0, x19
	cmp	w20, w28
	b.ne	.LBB5_41
// %bb.40:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.48
	add	x0, x0, :lo12:.L.str.48
	bl	printf
	b	.LBB5_54
.LBB5_41:
	cmp	w20, #8
	b.ne	.LBB5_43
// %bb.42:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
	b	.LBB5_54
.LBB5_43:
	cmp	w20, #7
	b.ne	.LBB5_45
// %bb.44:
	bl	__cxa_begin_catch
	cmp	x0, #0
	adrp	x0, .L.str.46
	add	x0, x0, :lo12:.L.str.46
	cset	w1, ne
	bl	printf
	b	.LBB5_54
.LBB5_45:
	cmp	w20, #6
	b.ne	.LBB5_47
// %bb.46:
	bl	__cxa_begin_catch
	ldr	x1, [x0]
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB5_54
.LBB5_47:
	cmp	w20, #5
	b.ne	.LBB5_49
// %bb.48:
	bl	__cxa_begin_catch
	ldr	w1, [x0]
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	bl	printf
	b	.LBB5_54
.LBB5_49:
	cmp	w20, #4
	b.ne	.LBB5_51
// %bb.50:
	bl	__cxa_begin_catch
	ldr	d0, [x0]
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
	b	.LBB5_54
.LBB5_51:
	bl	__cxa_begin_catch
	cmp	w20, #3
	b.ne	.LBB5_53
// %bb.52:
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB5_54
.LBB5_53:
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	bl	printf
.LBB5_54:
	bl	__cxa_end_catch
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.40
	add	x0, x0, :lo12:.L.str.40
	adrp	x1, .L.str.8
	add	x1, x1, :lo12:.L.str.8
	bl	printf
	adrp	x0, .L.str.36
	add	x0, x0, :lo12:.L.str.36
	adrp	x1, .L.str.50
	add	x1, x1, :lo12:.L.str.50
	bl	printf
	mov	w0, #16                         // =0x10
	bl	__cxa_allocate_exception
	mov	w8, #1                          // =0x1
	str	w8, [x0, #8]
	adrp	x8, _ZTV1P+16
	add	x8, x8, :lo12:_ZTV1P+16
	str	x8, [x0]
.Ltmp35:
	adrp	x1, _ZTI1P
	add	x1, x1, :lo12:_ZTI1P
	adrp	x2, _ZN1AD2Ev
	add	x2, x2, :lo12:_ZN1AD2Ev
	bl	__cxa_throw
.Ltmp36:
// %bb.55:
.LBB5_56:
.Ltmp37:
	mov	x20, x1
	mov	x19, x0
	adrp	x0, .L.str.37
	add	x0, x0, :lo12:.L.str.37
	adrp	x1, .L.str.50
	add	x1, x1, :lo12:.L.str.50
	bl	printf
	mov	x0, x19
	cmp	w20, w28
	b.ne	.LBB5_58
// %bb.57:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.48
	add	x0, x0, :lo12:.L.str.48
	bl	printf
	b	.LBB5_71
.LBB5_58:
	cmp	w20, #8
	b.ne	.LBB5_60
// %bb.59:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
	b	.LBB5_71
.LBB5_60:
	cmp	w20, #7
	b.ne	.LBB5_62
// %bb.61:
	bl	__cxa_begin_catch
	cmp	x0, #0
	adrp	x0, .L.str.46
	add	x0, x0, :lo12:.L.str.46
	cset	w1, ne
	bl	printf
	b	.LBB5_71
.LBB5_62:
	cmp	w20, #6
	b.ne	.LBB5_64
// %bb.63:
	bl	__cxa_begin_catch
	ldr	x1, [x0]
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB5_71
.LBB5_64:
	cmp	w20, #5
	b.ne	.LBB5_66
// %bb.65:
	bl	__cxa_begin_catch
	ldr	w1, [x0]
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	bl	printf
	b	.LBB5_71
.LBB5_66:
	cmp	w20, #4
	b.ne	.LBB5_68
// %bb.67:
	bl	__cxa_begin_catch
	ldr	d0, [x0]
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
	b	.LBB5_71
.LBB5_68:
	bl	__cxa_begin_catch
	cmp	w20, #3
	b.ne	.LBB5_70
// %bb.69:
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB5_71
.LBB5_70:
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	bl	printf
.LBB5_71:
	bl	__cxa_end_catch
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.40
	add	x0, x0, :lo12:.L.str.40
	adrp	x1, .L.str.9
	add	x1, x1, :lo12:.L.str.9
	bl	printf
	adrp	x0, .L.str.36
	add	x0, x0, :lo12:.L.str.36
	adrp	x1, .L.str.50
	add	x1, x1, :lo12:.L.str.50
	bl	printf
	mov	w0, #32                         // =0x20
	bl	__cxa_allocate_exception
	mov	w8, #1                          // =0x1
	adrp	x9, _ZTV3Amb+16
	add	x9, x9, :lo12:_ZTV3Amb+16
	str	w8, [x0, #8]
	str	w8, [x0, #24]
	add	x8, x9, #32
	str	x9, [x0]
	str	x8, [x0, #16]
.Ltmp38:
	adrp	x1, _ZTI3Amb
	add	x1, x1, :lo12:_ZTI3Amb
	adrp	x2, _ZN3AmbD2Ev
	add	x2, x2, :lo12:_ZN3AmbD2Ev
	bl	__cxa_throw
.Ltmp39:
// %bb.72:
.LBB5_73:
.Ltmp40:
	mov	x20, x1
	mov	x19, x0
	adrp	x0, .L.str.37
	add	x0, x0, :lo12:.L.str.37
	adrp	x1, .L.str.50
	add	x1, x1, :lo12:.L.str.50
	bl	printf
	mov	x0, x19
	cmp	w20, w28
	b.ne	.LBB5_75
// %bb.74:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.48
	add	x0, x0, :lo12:.L.str.48
	bl	printf
	b	.LBB5_88
.LBB5_75:
	cmp	w20, #8
	b.ne	.LBB5_77
// %bb.76:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
	b	.LBB5_88
.LBB5_77:
	cmp	w20, #7
	b.ne	.LBB5_79
// %bb.78:
	bl	__cxa_begin_catch
	cmp	x0, #0
	adrp	x0, .L.str.46
	add	x0, x0, :lo12:.L.str.46
	cset	w1, ne
	bl	printf
	b	.LBB5_88
.LBB5_79:
	cmp	w20, #6
	b.ne	.LBB5_81
// %bb.80:
	bl	__cxa_begin_catch
	ldr	x1, [x0]
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB5_88
.LBB5_81:
	cmp	w20, #5
	b.ne	.LBB5_83
// %bb.82:
	bl	__cxa_begin_catch
	ldr	w1, [x0]
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	bl	printf
	b	.LBB5_88
.LBB5_83:
	cmp	w20, #4
	b.ne	.LBB5_85
// %bb.84:
	bl	__cxa_begin_catch
	ldr	d0, [x0]
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
	b	.LBB5_88
.LBB5_85:
	bl	__cxa_begin_catch
	cmp	w20, #3
	b.ne	.LBB5_87
// %bb.86:
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB5_88
.LBB5_87:
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	bl	printf
.LBB5_88:
	bl	__cxa_end_catch
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.40
	add	x0, x0, :lo12:.L.str.40
	adrp	x1, .L.str.10
	add	x1, x1, :lo12:.L.str.10
	bl	printf
	adrp	x0, .L.str.36
	add	x0, x0, :lo12:.L.str.36
	adrp	x1, .L.str.50
	add	x1, x1, :lo12:.L.str.50
	bl	printf
	mov	w0, #8                          // =0x8
	bl	__cxa_allocate_exception
	str	xzr, [x0]
.Ltmp41:
	adrp	x1, _ZTIP1C
	add	x1, x1, :lo12:_ZTIP1C
	mov	x2, xzr
	bl	__cxa_throw
.Ltmp42:
// %bb.89:
.LBB5_90:
.Ltmp43:
	mov	x20, x1
	mov	x19, x0
	adrp	x0, .L.str.37
	add	x0, x0, :lo12:.L.str.37
	adrp	x1, .L.str.50
	add	x1, x1, :lo12:.L.str.50
	bl	printf
	mov	x0, x19
	cmp	w20, w28
	b.ne	.LBB5_92
// %bb.91:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.48
	add	x0, x0, :lo12:.L.str.48
	bl	printf
	b	.LBB5_105
.LBB5_92:
	cmp	w20, #8
	b.ne	.LBB5_94
// %bb.93:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
	b	.LBB5_105
.LBB5_94:
	cmp	w20, #7
	b.ne	.LBB5_96
// %bb.95:
	bl	__cxa_begin_catch
	cmp	x0, #0
	adrp	x0, .L.str.46
	add	x0, x0, :lo12:.L.str.46
	cset	w1, ne
	bl	printf
	b	.LBB5_105
.LBB5_96:
	cmp	w20, #6
	b.ne	.LBB5_98
// %bb.97:
	bl	__cxa_begin_catch
	ldr	x1, [x0]
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB5_105
.LBB5_98:
	cmp	w20, #5
	b.ne	.LBB5_100
// %bb.99:
	bl	__cxa_begin_catch
	ldr	w1, [x0]
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	bl	printf
	b	.LBB5_105
.LBB5_100:
	cmp	w20, #4
	b.ne	.LBB5_102
// %bb.101:
	bl	__cxa_begin_catch
	ldr	d0, [x0]
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
	b	.LBB5_105
.LBB5_102:
	bl	__cxa_begin_catch
	cmp	w20, #3
	b.ne	.LBB5_104
// %bb.103:
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB5_105
.LBB5_104:
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	bl	printf
.LBB5_105:
	bl	__cxa_end_catch
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.40
	add	x0, x0, :lo12:.L.str.40
	adrp	x1, .L.str.11
	add	x1, x1, :lo12:.L.str.11
	bl	printf
	adrp	x0, .L.str.36
	add	x0, x0, :lo12:.L.str.36
	adrp	x1, .L.str.50
	add	x1, x1, :lo12:.L.str.50
	bl	printf
	mov	w0, #8                          // =0x8
	bl	__cxa_allocate_exception
	adrp	x8, .L.str.51
	add	x8, x8, :lo12:.L.str.51
	str	x8, [x0]
.Ltmp44:
	adrp	x1, _ZTIPKc
	add	x1, x1, :lo12:_ZTIPKc
	mov	x2, xzr
	bl	__cxa_throw
.Ltmp45:
// %bb.106:
.LBB5_107:
.Ltmp46:
	mov	x20, x1
	mov	x19, x0
	adrp	x0, .L.str.37
	add	x0, x0, :lo12:.L.str.37
	adrp	x1, .L.str.50
	add	x1, x1, :lo12:.L.str.50
	bl	printf
	mov	x0, x19
	cmp	w20, w28
	b.ne	.LBB5_109
// %bb.108:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.48
	add	x0, x0, :lo12:.L.str.48
	bl	printf
	b	.LBB5_122
.LBB5_109:
	cmp	w20, #8
	b.ne	.LBB5_111
// %bb.110:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
	b	.LBB5_122
.LBB5_111:
	cmp	w20, #7
	b.ne	.LBB5_113
// %bb.112:
	bl	__cxa_begin_catch
	cmp	x0, #0
	adrp	x0, .L.str.46
	add	x0, x0, :lo12:.L.str.46
	cset	w1, ne
	bl	printf
	b	.LBB5_122
.LBB5_113:
	cmp	w20, #6
	b.ne	.LBB5_115
// %bb.114:
	bl	__cxa_begin_catch
	ldr	x1, [x0]
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB5_122
.LBB5_115:
	cmp	w20, #5
	b.ne	.LBB5_117
// %bb.116:
	bl	__cxa_begin_catch
	ldr	w1, [x0]
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	bl	printf
	b	.LBB5_122
.LBB5_117:
	cmp	w20, #4
	b.ne	.LBB5_119
// %bb.118:
	bl	__cxa_begin_catch
	ldr	d0, [x0]
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
	b	.LBB5_122
.LBB5_119:
	bl	__cxa_begin_catch
	cmp	w20, #3
	b.ne	.LBB5_121
// %bb.120:
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB5_122
.LBB5_121:
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	bl	printf
.LBB5_122:
	bl	__cxa_end_catch
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.40
	add	x0, x0, :lo12:.L.str.40
	adrp	x1, .L.str.12
	add	x1, x1, :lo12:.L.str.12
	bl	printf
	adrp	x0, .L.str.36
	add	x0, x0, :lo12:.L.str.36
	adrp	x1, .L.str.50
	add	x1, x1, :lo12:.L.str.50
	bl	printf
	mov	w0, #8                          // =0x8
	bl	__cxa_allocate_exception
	str	xzr, [x0]
.Ltmp47:
	adrp	x1, _ZTIDn
	add	x1, x1, :lo12:_ZTIDn
	mov	x2, xzr
	bl	__cxa_throw
.Ltmp48:
// %bb.123:
.LBB5_124:
.Ltmp49:
	mov	x20, x1
	mov	x19, x0
	adrp	x0, .L.str.37
	add	x0, x0, :lo12:.L.str.37
	adrp	x1, .L.str.50
	add	x1, x1, :lo12:.L.str.50
	bl	printf
	mov	x0, x19
	cmp	w20, w28
	b.ne	.LBB5_126
// %bb.125:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.48
	add	x0, x0, :lo12:.L.str.48
	bl	printf
	b	.LBB5_139
.LBB5_126:
	cmp	w20, #8
	b.ne	.LBB5_128
// %bb.127:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
	b	.LBB5_139
.LBB5_128:
	cmp	w20, #7
	b.ne	.LBB5_130
// %bb.129:
	bl	__cxa_begin_catch
	cmp	x0, #0
	adrp	x0, .L.str.46
	add	x0, x0, :lo12:.L.str.46
	cset	w1, ne
	bl	printf
	b	.LBB5_139
.LBB5_130:
	cmp	w20, #6
	b.ne	.LBB5_132
// %bb.131:
	bl	__cxa_begin_catch
	ldr	x1, [x0]
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB5_139
.LBB5_132:
	cmp	w20, #5
	b.ne	.LBB5_134
// %bb.133:
	bl	__cxa_begin_catch
	ldr	w1, [x0]
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	bl	printf
	b	.LBB5_139
.LBB5_134:
	cmp	w20, #4
	b.ne	.LBB5_136
// %bb.135:
	bl	__cxa_begin_catch
	ldr	d0, [x0]
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
	b	.LBB5_139
.LBB5_136:
	bl	__cxa_begin_catch
	cmp	w20, #3
	b.ne	.LBB5_138
// %bb.137:
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB5_139
.LBB5_138:
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	bl	printf
.LBB5_139:
	bl	__cxa_end_catch
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.40
	add	x0, x0, :lo12:.L.str.40
	adrp	x1, .L.str.13
	add	x1, x1, :lo12:.L.str.13
	bl	printf
	adrp	x0, .L.str.36
	add	x0, x0, :lo12:.L.str.36
	adrp	x1, .L.str.50
	add	x1, x1, :lo12:.L.str.50
	bl	printf
	mov	w0, #8                          // =0x8
	bl	__cxa_allocate_exception
	mov	w8, #5                          // =0x5
	str	x8, [x0]
.Ltmp50:
	adrp	x1, _ZTIl
	add	x1, x1, :lo12:_ZTIl
	mov	x2, xzr
	bl	__cxa_throw
.Ltmp51:
// %bb.140:
.LBB5_141:
.Ltmp52:
	mov	x20, x1
	mov	x19, x0
	adrp	x0, .L.str.37
	add	x0, x0, :lo12:.L.str.37
	adrp	x1, .L.str.50
	add	x1, x1, :lo12:.L.str.50
	bl	printf
	mov	x0, x19
	cmp	w20, w28
	b.ne	.LBB5_143
// %bb.142:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.48
	add	x0, x0, :lo12:.L.str.48
	bl	printf
	b	.LBB5_156
.LBB5_143:
	cmp	w20, #8
	b.ne	.LBB5_145
// %bb.144:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
	b	.LBB5_156
.LBB5_145:
	cmp	w20, #7
	b.ne	.LBB5_147
// %bb.146:
	bl	__cxa_begin_catch
	cmp	x0, #0
	adrp	x0, .L.str.46
	add	x0, x0, :lo12:.L.str.46
	cset	w1, ne
	bl	printf
	b	.LBB5_156
.LBB5_147:
	cmp	w20, #6
	b.ne	.LBB5_149
// %bb.148:
	bl	__cxa_begin_catch
	ldr	x1, [x0]
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB5_156
.LBB5_149:
	cmp	w20, #5
	b.ne	.LBB5_151
// %bb.150:
	bl	__cxa_begin_catch
	ldr	w1, [x0]
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	bl	printf
	b	.LBB5_156
.LBB5_151:
	cmp	w20, #4
	b.ne	.LBB5_153
// %bb.152:
	bl	__cxa_begin_catch
	ldr	d0, [x0]
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
	b	.LBB5_156
.LBB5_153:
	bl	__cxa_begin_catch
	cmp	w20, #3
	b.ne	.LBB5_155
// %bb.154:
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB5_156
.LBB5_155:
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	bl	printf
.LBB5_156:
	bl	__cxa_end_catch
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.40
	add	x0, x0, :lo12:.L.str.40
	adrp	x1, .L.str.14
	add	x1, x1, :lo12:.L.str.14
	bl	printf
	adrp	x0, .L.str.36
	add	x0, x0, :lo12:.L.str.36
	adrp	x1, .L.str.50
	add	x1, x1, :lo12:.L.str.50
	bl	printf
	mov	w0, #4                          // =0x4
	bl	__cxa_allocate_exception
	mov	w8, #5                          // =0x5
	str	w8, [x0]
.Ltmp53:
	adrp	x1, _ZTI1E
	add	x1, x1, :lo12:_ZTI1E
	mov	x2, xzr
	bl	__cxa_throw
.Ltmp54:
// %bb.157:
.LBB5_158:
.Ltmp55:
	mov	x20, x1
	mov	x19, x0
	adrp	x0, .L.str.37
	add	x0, x0, :lo12:.L.str.37
	adrp	x1, .L.str.50
	add	x1, x1, :lo12:.L.str.50
	bl	printf
	mov	x0, x19
	cmp	w20, w28
	b.ne	.LBB5_160
// %bb.159:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.48
	add	x0, x0, :lo12:.L.str.48
	bl	printf
	b	.LBB5_173
.LBB5_160:
	cmp	w20, #8
	b.ne	.LBB5_162
// %bb.161:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
	b	.LBB5_173
.LBB5_162:
	cmp	w20, #7
	b.ne	.LBB5_164
// %bb.163:
	bl	__cxa_begin_catch
	cmp	x0, #0
	adrp	x0, .L.str.46
	add	x0, x0, :lo12:.L.str.46
	cset	w1, ne
	bl	printf
	b	.LBB5_173
.LBB5_164:
	cmp	w20, #6
	b.ne	.LBB5_166
// %bb.165:
	bl	__cxa_begin_catch
	ldr	x1, [x0]
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB5_173
.LBB5_166:
	cmp	w20, #5
	b.ne	.LBB5_168
// %bb.167:
	bl	__cxa_begin_catch
	ldr	w1, [x0]
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	bl	printf
	b	.LBB5_173
.LBB5_168:
	cmp	w20, #4
	b.ne	.LBB5_170
// %bb.169:
	bl	__cxa_begin_catch
	ldr	d0, [x0]
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
	b	.LBB5_173
.LBB5_170:
	bl	__cxa_begin_catch
	cmp	w20, #3
	b.ne	.LBB5_172
// %bb.171:
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB5_173
.LBB5_172:
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	bl	printf
.LBB5_173:
	bl	__cxa_end_catch
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.40
	add	x0, x0, :lo12:.L.str.40
	adrp	x1, .L.str.15
	add	x1, x1, :lo12:.L.str.15
	bl	printf
	adrp	x0, .L.str.36
	add	x0, x0, :lo12:.L.str.36
	adrp	x1, .L.str.50
	add	x1, x1, :lo12:.L.str.50
	bl	printf
	mov	w0, #1                          // =0x1
	bl	__cxa_allocate_exception
.Ltmp56:
	adrp	x1, _ZTI1X
	add	x1, x1, :lo12:_ZTI1X
	mov	x2, xzr
	bl	__cxa_throw
.Ltmp57:
// %bb.174:
.LBB5_175:
.Ltmp58:
	mov	x20, x1
	mov	x19, x0
	adrp	x0, .L.str.37
	add	x0, x0, :lo12:.L.str.37
	adrp	x1, .L.str.50
	add	x1, x1, :lo12:.L.str.50
	bl	printf
	mov	x0, x19
	cmp	w20, w28
	b.ne	.LBB5_177
// %bb.176:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.48
	add	x0, x0, :lo12:.L.str.48
	bl	printf
	b	.LBB5_190
.LBB5_177:
	cmp	w20, #8
	b.ne	.LBB5_179
// %bb.178:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
	b	.LBB5_190
.LBB5_179:
	cmp	w20, #7
	b.ne	.LBB5_181
// %bb.180:
	bl	__cxa_begin_catch
	cmp	x0, #0
	adrp	x0, .L.str.46
	add	x0, x0, :lo12:.L.str.46
	cset	w1, ne
	bl	printf
	b	.LBB5_190
.LBB5_181:
	cmp	w20, #6
	b.ne	.LBB5_183
// %bb.182:
	bl	__cxa_begin_catch
	ldr	x1, [x0]
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB5_190
.LBB5_183:
	cmp	w20, #5
	b.ne	.LBB5_185
// %bb.184:
	bl	__cxa_begin_catch
	ldr	w1, [x0]
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	bl	printf
	b	.LBB5_190
.LBB5_185:
	cmp	w20, #4
	b.ne	.LBB5_187
// %bb.186:
	bl	__cxa_begin_catch
	ldr	d0, [x0]
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
	b	.LBB5_190
.LBB5_187:
	bl	__cxa_begin_catch
	cmp	w20, #3
	b.ne	.LBB5_189
// %bb.188:
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB5_190
.LBB5_189:
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	bl	printf
.LBB5_190:
	bl	__cxa_end_catch
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.40
	add	x0, x0, :lo12:.L.str.40
	adrp	x1, .L.str.16
	add	x1, x1, :lo12:.L.str.16
	bl	printf
.Ltmp59:
	mov	w0, #5                          // =0x5
	bl	_Z4deepi
.Ltmp60:
	b	.LBB5_207
.LBB5_191:
.Ltmp61:
	cmp	w1, w28
	b.ne	.LBB5_193
// %bb.192:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.48
	add	x0, x0, :lo12:.L.str.48
	bl	printf
	b	.LBB5_206
.LBB5_193:
	cmp	w1, #8
	b.ne	.LBB5_195
// %bb.194:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
	b	.LBB5_206
.LBB5_195:
	cmp	w1, #7
	b.ne	.LBB5_197
// %bb.196:
	bl	__cxa_begin_catch
	cmp	x0, #0
	adrp	x0, .L.str.46
	add	x0, x0, :lo12:.L.str.46
	cset	w1, ne
	bl	printf
	b	.LBB5_206
.LBB5_197:
	cmp	w1, #6
	b.ne	.LBB5_199
// %bb.198:
	bl	__cxa_begin_catch
	ldr	x1, [x0]
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB5_206
.LBB5_199:
	cmp	w1, #5
	b.ne	.LBB5_201
// %bb.200:
	bl	__cxa_begin_catch
	ldr	w1, [x0]
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	bl	printf
	b	.LBB5_206
.LBB5_201:
	cmp	w1, #4
	b.ne	.LBB5_203
// %bb.202:
	bl	__cxa_begin_catch
	ldr	d0, [x0]
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
	b	.LBB5_206
.LBB5_203:
	mov	x19, x1
	bl	__cxa_begin_catch
	cmp	w19, #3
	b.ne	.LBB5_205
// %bb.204:
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB5_206
.LBB5_205:
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	bl	printf
.LBB5_206:
	bl	__cxa_end_catch
.LBB5_207:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.40
	add	x0, x0, :lo12:.L.str.40
	adrp	x1, .L.str.17
	add	x1, x1, :lo12:.L.str.17
	bl	printf
	adrp	x19, .L.str.36
	add	x19, x19, :lo12:.L.str.36
	adrp	x1, .L.str.52
	add	x1, x1, :lo12:.L.str.52
	mov	x0, x19
	bl	printf
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
	mov	x0, x19
	bl	printf
	mov	w0, #8                          // =0x8
	bl	__cxa_allocate_exception
	mov	x8, #4609434218613702656        // =0x3ff8000000000000
	str	x8, [x0]
.Ltmp62:
	adrp	x1, _ZTId
	add	x1, x1, :lo12:_ZTId
	mov	x2, xzr
	bl	__cxa_throw
.Ltmp63:
// %bb.208:
.LBB5_209:
.Ltmp64:
	adrp	x21, .L.str.37
	add	x21, x21, :lo12:.L.str.37
	mov	x20, x1
	mov	x19, x0
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
	mov	x0, x21
	bl	printf
	adrp	x1, .L.str.52
	add	x1, x1, :lo12:.L.str.52
	mov	x0, x21
	bl	printf
	mov	x0, x19
	cmp	w20, w28
	b.ne	.LBB5_211
// %bb.210:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.48
	add	x0, x0, :lo12:.L.str.48
	bl	printf
	b	.LBB5_224
.LBB5_211:
	cmp	w20, #8
	b.ne	.LBB5_213
// %bb.212:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
	b	.LBB5_224
.LBB5_213:
	cmp	w20, #7
	b.ne	.LBB5_215
// %bb.214:
	bl	__cxa_begin_catch
	cmp	x0, #0
	adrp	x0, .L.str.46
	add	x0, x0, :lo12:.L.str.46
	cset	w1, ne
	bl	printf
	b	.LBB5_224
.LBB5_215:
	cmp	w20, #6
	b.ne	.LBB5_217
// %bb.216:
	bl	__cxa_begin_catch
	ldr	x1, [x0]
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB5_224
.LBB5_217:
	cmp	w20, #5
	b.ne	.LBB5_219
// %bb.218:
	bl	__cxa_begin_catch
	ldr	w1, [x0]
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	bl	printf
	b	.LBB5_224
.LBB5_219:
	cmp	w20, #4
	b.ne	.LBB5_221
// %bb.220:
	bl	__cxa_begin_catch
	ldr	d0, [x0]
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
	b	.LBB5_224
.LBB5_221:
	bl	__cxa_begin_catch
	cmp	w20, #3
	b.ne	.LBB5_223
// %bb.222:
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB5_224
.LBB5_223:
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	bl	printf
.LBB5_224:
	bl	__cxa_end_catch
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.40
	add	x0, x0, :lo12:.L.str.40
	adrp	x1, .L.str.18
	add	x1, x1, :lo12:.L.str.18
	bl	printf
	mov	w0, #16                         // =0x10
	bl	__cxa_allocate_exception
	mov	x20, x0
.Ltmp65:
	adrp	x1, .L.str.1
	add	x1, x1, :lo12:.L.str.1
	bl	_ZNSt13runtime_errorC1EPKc
.Ltmp66:
// %bb.225:
.Ltmp68:
	adrp	x1, _ZTISt13runtime_error
	add	x1, x1, :lo12:_ZTISt13runtime_error
	adrp	x2, _ZNSt13runtime_errorD1Ev
	add	x2, x2, :lo12:_ZNSt13runtime_errorD1Ev
	mov	x0, x20
	bl	__cxa_throw
.Ltmp69:
// %bb.226:
.LBB5_227:
.Ltmp70:
	mov	w19, w1
	cmp	w19, w28
	b.eq	.LBB5_242
.LBB5_228:
	cmp	w19, #8
	b.ne	.LBB5_230
// %bb.229:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	b	.LBB5_243
.LBB5_230:
	cmp	w19, #7
	b.ne	.LBB5_232
// %bb.231:
	bl	__cxa_begin_catch
	cmp	x0, #0
	adrp	x0, .L.str.46
	add	x0, x0, :lo12:.L.str.46
	cset	w1, ne
	b	.LBB5_243
.LBB5_232:
	cmp	w19, #6
	b.ne	.LBB5_234
// %bb.233:
	bl	__cxa_begin_catch
	ldr	x1, [x0]
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB5_244
.LBB5_234:
	cmp	w19, #5
	b.ne	.LBB5_236
// %bb.235:
	bl	__cxa_begin_catch
	ldr	w1, [x0]
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	b	.LBB5_243
.LBB5_236:
	cmp	w19, #4
	b.ne	.LBB5_238
// %bb.237:
	bl	__cxa_begin_catch
	ldr	d0, [x0]
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
	b	.LBB5_244
.LBB5_238:
	bl	__cxa_begin_catch
	cmp	w19, #3
	b.ne	.LBB5_240
// %bb.239:
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB5_244
.LBB5_240:
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	bl	printf
	b	.LBB5_244
.LBB5_241:
.Ltmp67:
	mov	x21, x0
	mov	x0, x20
	mov	x19, x1
	bl	__cxa_free_exception
	mov	x0, x21
	cmp	w19, w28
	b.ne	.LBB5_228
.LBB5_242:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.48
	add	x0, x0, :lo12:.L.str.48
.LBB5_243:
	bl	printf
.LBB5_244:
	bl	__cxa_end_catch
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.40
	add	x0, x0, :lo12:.L.str.40
	adrp	x1, .L.str.19
	add	x1, x1, :lo12:.L.str.19
	bl	printf
	mov	w0, #4                          // =0x4
	bl	__cxa_allocate_exception
	mov	w8, #9                          // =0x9
	str	w8, [x0]
.Ltmp71:
	adrp	x1, _ZTIi
	add	x1, x1, :lo12:_ZTIi
	mov	x2, xzr
	bl	__cxa_throw
.Ltmp72:
// %bb.245:
.LBB5_246:
.Ltmp73:
	mov	x20, x1
	mov	x19, x0
.Ltmp74:
	add	x0, sp, #24
	bl	_ZN4DtorD2Ev
.Ltmp75:
// %bb.247:
	mov	x0, x19
	cmp	w20, w28
	b.ne	.LBB5_249
// %bb.248:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.48
	add	x0, x0, :lo12:.L.str.48
	bl	printf
	b	.LBB5_262
.LBB5_249:
	cmp	w20, #8
	b.ne	.LBB5_251
// %bb.250:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
	b	.LBB5_262
.LBB5_251:
	cmp	w20, #7
	b.ne	.LBB5_253
// %bb.252:
	bl	__cxa_begin_catch
	cmp	x0, #0
	adrp	x0, .L.str.46
	add	x0, x0, :lo12:.L.str.46
	cset	w1, ne
	bl	printf
	b	.LBB5_262
.LBB5_253:
	cmp	w20, #6
	b.ne	.LBB5_255
// %bb.254:
	bl	__cxa_begin_catch
	ldr	x1, [x0]
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB5_262
.LBB5_255:
	cmp	w20, #5
	b.ne	.LBB5_257
// %bb.256:
	bl	__cxa_begin_catch
	ldr	w1, [x0]
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	bl	printf
	b	.LBB5_262
.LBB5_257:
	cmp	w20, #4
	b.ne	.LBB5_259
// %bb.258:
	bl	__cxa_begin_catch
	ldr	d0, [x0]
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
	b	.LBB5_262
.LBB5_259:
	bl	__cxa_begin_catch
	cmp	w20, #3
	b.ne	.LBB5_261
// %bb.260:
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB5_262
.LBB5_261:
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	bl	printf
.LBB5_262:
	bl	__cxa_end_catch
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.40
	add	x0, x0, :lo12:.L.str.40
	adrp	x1, .L.str.20
	add	x1, x1, :lo12:.L.str.20
	bl	printf
	mov	w0, #4                          // =0x4
	bl	__cxa_allocate_exception
	mov	w8, #8                          // =0x8
	str	w8, [x0]
.Ltmp77:
	adrp	x1, _ZTIi
	add	x1, x1, :lo12:_ZTIi
	mov	x2, xzr
	bl	__cxa_throw
.Ltmp78:
	b	.LBB5_265
.LBB5_263:
.Ltmp79:
	cmp	w1, #5
	b.ne	.LBB5_266
// %bb.264:
	bl	__cxa_begin_catch
	ldr	w8, [x0]
	adrp	x1, .L.str.56
	add	x1, x1, :lo12:.L.str.56
	add	w8, w8, #1
	str	w8, [x0]
	adrp	x0, .L.str.36
	add	x0, x0, :lo12:.L.str.36
	bl	printf
.Ltmp80:
	bl	__cxa_rethrow
.Ltmp81:
.LBB5_265:
.LBB5_266:
	mov	x19, x0
	b	.LBB5_268
.LBB5_267:
.Ltmp82:
	mov	x20, x1
	mov	x19, x0
	adrp	x0, .L.str.37
	add	x0, x0, :lo12:.L.str.37
	adrp	x1, .L.str.56
	add	x1, x1, :lo12:.L.str.56
	bl	printf
	bl	__cxa_end_catch
	mov	w1, w20
.LBB5_268:
	cmp	w1, w28
	mov	w21, #5                         // =0x5
	mov	x0, x19
	b.ne	.LBB5_270
// %bb.269:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.48
	add	x0, x0, :lo12:.L.str.48
	bl	printf
	b	.LBB5_283
.LBB5_270:
	cmp	w1, #8
	b.ne	.LBB5_272
// %bb.271:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
	b	.LBB5_283
.LBB5_272:
	cmp	w1, #7
	b.ne	.LBB5_274
// %bb.273:
	bl	__cxa_begin_catch
	cmp	x0, #0
	adrp	x0, .L.str.46
	add	x0, x0, :lo12:.L.str.46
	cset	w1, ne
	bl	printf
	b	.LBB5_283
.LBB5_274:
	cmp	w1, #6
	b.ne	.LBB5_276
// %bb.275:
	bl	__cxa_begin_catch
	ldr	x1, [x0]
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB5_283
.LBB5_276:
	cmp	w1, w21
	b.ne	.LBB5_278
// %bb.277:
	bl	__cxa_begin_catch
	ldr	w1, [x0]
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	bl	printf
	b	.LBB5_283
.LBB5_278:
	cmp	w1, #4
	b.ne	.LBB5_280
// %bb.279:
	bl	__cxa_begin_catch
	ldr	d0, [x0]
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
	b	.LBB5_283
.LBB5_280:
	mov	x19, x1
	bl	__cxa_begin_catch
	cmp	w19, #3
	b.ne	.LBB5_282
// %bb.281:
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB5_283
.LBB5_282:
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	bl	printf
.LBB5_283:
	bl	__cxa_end_catch
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.40
	add	x0, x0, :lo12:.L.str.40
	adrp	x1, .L.str.21
	add	x1, x1, :lo12:.L.str.21
	bl	printf
	mov	w0, #4                          // =0x4
	bl	__cxa_allocate_exception
	mov	w8, #1                          // =0x1
	str	w8, [x0]
.Ltmp83:
	adrp	x1, _ZTIi
	add	x1, x1, :lo12:_ZTIi
	mov	x2, xzr
	bl	__cxa_throw
.Ltmp84:
	b	.LBB5_288
.LBB5_284:
.Ltmp85:
	cmp	w1, w21
	b.ne	.LBB5_292
// %bb.285:
	bl	__cxa_begin_catch
	mov	w0, #4                          // =0x4
	bl	__cxa_allocate_exception
	mov	w8, #2                          // =0x2
	str	w8, [x0]
.Ltmp86:
	adrp	x1, _ZTIi
	add	x1, x1, :lo12:_ZTIi
	mov	x2, xzr
	bl	__cxa_throw
.Ltmp87:
	b	.LBB5_288
.LBB5_286:
.Ltmp88:
	mov	x19, x1
	cmp	w19, w21
	b.ne	.LBB5_289
// %bb.287:
	bl	__cxa_begin_catch
	ldr	w1, [x0]
	adrp	x0, .L.str.57
	add	x0, x0, :lo12:.L.str.57
	bl	printf
	bl	__cxa_end_catch
	mov	w0, #8                          // =0x8
	bl	__cxa_allocate_exception
	mov	x8, #4615063718147915776        // =0x400c000000000000
	str	x8, [x0]
.Ltmp89:
	adrp	x1, _ZTId
	add	x1, x1, :lo12:_ZTId
	mov	x2, xzr
	bl	__cxa_throw
.Ltmp90:
.LBB5_288:
.LBB5_289:
	mov	x20, x0
	b	.LBB5_291
.LBB5_290:
.Ltmp91:
	mov	x20, x0
	mov	w19, w1
.LBB5_291:
	bl	__cxa_end_catch
	mov	w1, w19
	mov	x0, x20
.LBB5_292:
	cmp	w1, w28
	b.ne	.LBB5_294
// %bb.293:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.48
	add	x0, x0, :lo12:.L.str.48
	bl	printf
	b	.LBB5_307
.LBB5_294:
	cmp	w1, #8
	b.ne	.LBB5_296
// %bb.295:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
	b	.LBB5_307
.LBB5_296:
	cmp	w1, #7
	b.ne	.LBB5_298
// %bb.297:
	bl	__cxa_begin_catch
	cmp	x0, #0
	adrp	x0, .L.str.46
	add	x0, x0, :lo12:.L.str.46
	cset	w1, ne
	bl	printf
	b	.LBB5_307
.LBB5_298:
	cmp	w1, #6
	b.ne	.LBB5_300
// %bb.299:
	bl	__cxa_begin_catch
	ldr	x1, [x0]
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB5_307
.LBB5_300:
	cmp	w1, w21
	b.ne	.LBB5_302
// %bb.301:
	bl	__cxa_begin_catch
	ldr	w1, [x0]
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	bl	printf
	b	.LBB5_307
.LBB5_302:
	cmp	w1, #4
	b.ne	.LBB5_304
// %bb.303:
	bl	__cxa_begin_catch
	ldr	d0, [x0]
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
	b	.LBB5_307
.LBB5_304:
	mov	x19, x1
	bl	__cxa_begin_catch
	cmp	w19, #3
	b.ne	.LBB5_306
// %bb.305:
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB5_307
.LBB5_306:
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	bl	printf
.LBB5_307:
	bl	__cxa_end_catch
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.40
	add	x0, x0, :lo12:.L.str.40
	adrp	x1, .L.str.22
	add	x1, x1, :lo12:.L.str.22
	bl	printf
.Ltmp92:
	mov	x0, #4611686018427387903        // =0x3fffffffffffffff
	bl	_Znwm
.Ltmp93:
	b	.LBB5_329
.LBB5_308:
.Ltmp94:
	cmp	w1, #10
	b.ne	.LBB5_313
// %bb.309:
	bl	__cxa_begin_catch
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
	adrp	x0, .L.str.58
	add	x0, x0, :lo12:.L.str.58
	bl	printf
.Ltmp95:
	bl	__cxa_rethrow
.Ltmp96:
// %bb.310:
.LBB5_311:
.Ltmp97:
	mov	x20, x1
	mov	x19, x0
.Ltmp98:
	bl	__cxa_end_catch
.Ltmp99:
// %bb.312:
	mov	w1, w20
	mov	x0, x19
.LBB5_313:
	cmp	w1, w28
	b.ne	.LBB5_315
// %bb.314:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.48
	add	x0, x0, :lo12:.L.str.48
	bl	printf
	b	.LBB5_328
.LBB5_315:
	cmp	w1, #8
	b.ne	.LBB5_317
// %bb.316:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
	b	.LBB5_328
.LBB5_317:
	cmp	w1, #7
	b.ne	.LBB5_319
// %bb.318:
	bl	__cxa_begin_catch
	cmp	x0, #0
	adrp	x0, .L.str.46
	add	x0, x0, :lo12:.L.str.46
	cset	w1, ne
	bl	printf
	b	.LBB5_328
.LBB5_319:
	cmp	w1, #6
	b.ne	.LBB5_321
// %bb.320:
	bl	__cxa_begin_catch
	ldr	x1, [x0]
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB5_328
.LBB5_321:
	cmp	w1, w21
	b.ne	.LBB5_323
// %bb.322:
	bl	__cxa_begin_catch
	ldr	w1, [x0]
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	bl	printf
	b	.LBB5_328
.LBB5_323:
	cmp	w1, #4
	b.ne	.LBB5_325
// %bb.324:
	bl	__cxa_begin_catch
	ldr	d0, [x0]
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
	b	.LBB5_328
.LBB5_325:
	mov	x19, x1
	bl	__cxa_begin_catch
	cmp	w19, #3
	b.ne	.LBB5_327
// %bb.326:
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB5_328
.LBB5_327:
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	bl	printf
.LBB5_328:
	bl	__cxa_end_catch
.LBB5_329:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.40
	add	x0, x0, :lo12:.L.str.40
	adrp	x1, .L.str.23
	add	x1, x1, :lo12:.L.str.23
	bl	printf
	mov	w8, #1                          // =0x1
	add	x9, x24, #32
	adrp	x1, _ZTI1A
	add	x1, x1, :lo12:_ZTI1A
	adrp	x2, _ZTI1V
	add	x2, x2, :lo12:_ZTI1V
	add	x0, sp, #24
	mov	x3, #-1                         // =0xffffffffffffffff
	str	x24, [sp, #24]
	str	w8, [sp, #32]
	str	x9, [sp, #40]
	str	d8, [sp, #48]
	bl	__dynamic_cast
	cbnz	x0, .LBB5_349
// %bb.330:
.Ltmp101:
	bl	__cxa_bad_cast
.Ltmp102:
// %bb.331:
.LBB5_332:
.Ltmp100:
	bl	__clang_call_terminate
.LBB5_333:
.Ltmp103:
	cmp	w1, w28
	b.ne	.LBB5_335
// %bb.334:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.48
	add	x0, x0, :lo12:.L.str.48
	bl	printf
	b	.LBB5_348
.LBB5_335:
	cmp	w1, #8
	b.ne	.LBB5_337
// %bb.336:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
	b	.LBB5_348
.LBB5_337:
	cmp	w1, #7
	b.ne	.LBB5_339
// %bb.338:
	bl	__cxa_begin_catch
	cmp	x0, #0
	adrp	x0, .L.str.46
	add	x0, x0, :lo12:.L.str.46
	cset	w1, ne
	bl	printf
	b	.LBB5_348
.LBB5_339:
	cmp	w1, #6
	b.ne	.LBB5_341
// %bb.340:
	bl	__cxa_begin_catch
	ldr	x1, [x0]
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB5_348
.LBB5_341:
	cmp	w1, w21
	b.ne	.LBB5_343
// %bb.342:
	bl	__cxa_begin_catch
	ldr	w1, [x0]
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	bl	printf
	b	.LBB5_348
.LBB5_343:
	cmp	w1, #4
	b.ne	.LBB5_345
// %bb.344:
	bl	__cxa_begin_catch
	ldr	d0, [x0]
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
	b	.LBB5_348
.LBB5_345:
	mov	x19, x1
	bl	__cxa_begin_catch
	cmp	w19, #3
	b.ne	.LBB5_347
// %bb.346:
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB5_348
.LBB5_347:
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	bl	printf
.LBB5_348:
	bl	__cxa_end_catch
.LBB5_349:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.40
	add	x0, x0, :lo12:.L.str.40
	adrp	x1, .L.str.24
	add	x1, x1, :lo12:.L.str.24
	bl	printf
.Ltmp104:
	bl	__cxa_bad_typeid
.Ltmp105:
// %bb.350:
.LBB5_351:
.Ltmp106:
	cmp	w1, w28
	b.ne	.LBB5_353
// %bb.352:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.48
	add	x0, x0, :lo12:.L.str.48
	bl	printf
	b	.LBB5_366
.LBB5_353:
	cmp	w1, #8
	b.ne	.LBB5_355
// %bb.354:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
	b	.LBB5_366
.LBB5_355:
	cmp	w1, #7
	b.ne	.LBB5_357
// %bb.356:
	bl	__cxa_begin_catch
	cmp	x0, #0
	adrp	x0, .L.str.46
	add	x0, x0, :lo12:.L.str.46
	cset	w1, ne
	bl	printf
	b	.LBB5_366
.LBB5_357:
	cmp	w1, #6
	b.ne	.LBB5_359
// %bb.358:
	bl	__cxa_begin_catch
	ldr	x1, [x0]
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB5_366
.LBB5_359:
	cmp	w1, w21
	b.ne	.LBB5_361
// %bb.360:
	bl	__cxa_begin_catch
	ldr	w1, [x0]
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	bl	printf
	b	.LBB5_366
.LBB5_361:
	cmp	w1, #4
	b.ne	.LBB5_363
// %bb.362:
	bl	__cxa_begin_catch
	ldr	d0, [x0]
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
	b	.LBB5_366
.LBB5_363:
	mov	x19, x1
	bl	__cxa_begin_catch
	cmp	w19, #3
	b.ne	.LBB5_365
// %bb.364:
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB5_366
.LBB5_365:
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	bl	printf
.LBB5_366:
	bl	__cxa_end_catch
	mov	w0, #10                         // =0xa
	bl	putchar
	fmov	d0, #1.50000000
	fmov	d1, #2.50000000
	mov	w0, #77                         // =0x4d
	bl	_Z11with_floatsddi
	mov	w1, w0
	adrp	x0, .L.str.25
	add	x0, x0, :lo12:.L.str.25
	bl	printf
	mov	w0, #16                         // =0x10
	str	xzr, [sp, #16]
	bl	__cxa_allocate_exception
	mov	x19, x0
.Ltmp107:
	adrp	x1, .L.str.26
	add	x1, x1, :lo12:.L.str.26
	bl	_ZNSt12out_of_rangeC1EPKc
.Ltmp108:
// %bb.367:
.Ltmp110:
	adrp	x1, _ZTISt12out_of_range
	add	x1, x1, :lo12:_ZTISt12out_of_range
	adrp	x2, _ZNSt12out_of_rangeD1Ev
	add	x2, x2, :lo12:_ZNSt12out_of_rangeD1Ev
	mov	x0, x19
	bl	__cxa_throw
.Ltmp111:
	b	.LBB5_440
.LBB5_368:
.Ltmp112:
	b	.LBB5_370
.LBB5_369:
.Ltmp109:
	mov	x20, x0
	mov	x0, x19
	bl	__cxa_free_exception
	mov	x0, x20
.LBB5_370:
	bl	__cxa_begin_catch
	sub	x8, x29, #8
	bl	_ZSt17current_exceptionv
	ldr	x8, [sp, #16]
	ldur	x9, [x29, #-8]
	stur	xzr, [x29, #-8]
	str	x8, [sp]
	str	x9, [sp, #16]
	cbz	x8, .LBB5_373
// %bb.371:
	mov	x0, sp
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
	ldur	x8, [x29, #-8]
	cbz	x8, .LBB5_373
// %bb.372:
	sub	x0, x29, #8
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB5_373:
.Ltmp113:
	bl	__cxa_end_catch
.Ltmp114:
// %bb.374:
	adrp	x19, .L.str.40
	add	x19, x19, :lo12:.L.str.40
	adrp	x20, .L.str.27
	add	x20, x20, :lo12:.L.str.27
	adrp	x21, .L.str.48
	add	x21, x21, :lo12:.L.str.48
	adrp	x22, .L.str.47
	add	x22, x22, :lo12:.L.str.47
	adrp	x23, .L.str.46
	add	x23, x23, :lo12:.L.str.46
	mov	w8, #1                          // =0x1
.LBB5_375:                              // =>This Inner Loop Header: Depth=1
	mov	x0, x19
	mov	x1, x20
	mov	w25, w8
	bl	printf
	ldr	x8, [sp, #16]
	stur	x8, [x29, #-8]
	cbz	x8, .LBB5_377
// %bb.376:                             //   in Loop: Header=BB5_375 Depth=1
	sub	x0, x29, #8
	bl	_ZNSt15__exception_ptr13exception_ptr9_M_addrefEv
.LBB5_377:                              //   in Loop: Header=BB5_375 Depth=1
.Ltmp115:
	sub	x0, x29, #8
	bl	_ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE
.Ltmp116:
	b	.LBB5_402
.LBB5_378:                              //   in Loop: Header=BB5_375 Depth=1
.Ltmp117:
	ldur	x8, [x29, #-8]
	mov	x26, x1
	mov	x27, x0
	cbz	x8, .LBB5_380
// %bb.379:                             //   in Loop: Header=BB5_375 Depth=1
	sub	x0, x29, #8
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB5_380:                              //   in Loop: Header=BB5_375 Depth=1
	cmp	w26, w28
	b.ne	.LBB5_382
// %bb.381:                             //   in Loop: Header=BB5_375 Depth=1
	mov	x0, x27
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	mov	x0, x21
	b	.LBB5_384
.LBB5_382:                              //   in Loop: Header=BB5_375 Depth=1
	cmp	w26, #8
	b.ne	.LBB5_386
// %bb.383:                             //   in Loop: Header=BB5_375 Depth=1
	mov	x0, x27
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	mov	x0, x22
.LBB5_384:                              //   in Loop: Header=BB5_375 Depth=1
	bl	printf
.LBB5_385:                              //   in Loop: Header=BB5_375 Depth=1
.Ltmp118:
	bl	__cxa_end_catch
.Ltmp119:
	b	.LBB5_392
.LBB5_386:                              //   in Loop: Header=BB5_375 Depth=1
	cmp	w26, #7
	b.ne	.LBB5_389
// %bb.387:                             //   in Loop: Header=BB5_375 Depth=1
	mov	x0, x27
	bl	__cxa_begin_catch
	cmp	x0, #0
	mov	x0, x23
	cset	w1, ne
.LBB5_388:                              //   in Loop: Header=BB5_375 Depth=1
	bl	printf
	b	.LBB5_391
.LBB5_389:                              //   in Loop: Header=BB5_375 Depth=1
	cmp	w26, #6
	b.ne	.LBB5_393
// %bb.390:                             //   in Loop: Header=BB5_375 Depth=1
	mov	x0, x27
	bl	__cxa_begin_catch
	ldr	x1, [x0]
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
.LBB5_391:                              //   in Loop: Header=BB5_375 Depth=1
	bl	__cxa_end_catch
.LBB5_392:                              //   in Loop: Header=BB5_375 Depth=1
	mov	w0, #10                         // =0xa
	bl	putchar
	mov	w8, wzr
	tbnz	w25, #0, .LBB5_375
	b	.LBB5_400
.LBB5_393:                              //   in Loop: Header=BB5_375 Depth=1
	mov	w8, #5                          // =0x5
	mov	x0, x27
	cmp	w26, w8
	b.ne	.LBB5_395
// %bb.394:                             //   in Loop: Header=BB5_375 Depth=1
	bl	__cxa_begin_catch
	ldr	w1, [x0]
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	b	.LBB5_388
.LBB5_395:                              //   in Loop: Header=BB5_375 Depth=1
	cmp	w26, #4
	b.ne	.LBB5_397
// %bb.396:                             //   in Loop: Header=BB5_375 Depth=1
	bl	__cxa_begin_catch
	ldr	d0, [x0]
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
	b	.LBB5_391
.LBB5_397:                              //   in Loop: Header=BB5_375 Depth=1
	bl	__cxa_begin_catch
	cmp	w26, #3
	b.ne	.LBB5_399
// %bb.398:                             //   in Loop: Header=BB5_375 Depth=1
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB5_385
.LBB5_399:                              //   in Loop: Header=BB5_375 Depth=1
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	bl	printf
	b	.LBB5_385
.LBB5_400:
	adrp	x0, .L.str.40
	add	x0, x0, :lo12:.L.str.40
	adrp	x1, .L.str.28
	add	x1, x1, :lo12:.L.str.28
	bl	printf
	mov	w0, #4                          // =0x4
	bl	__cxa_allocate_exception
	adrp	x1, _ZTIi
	add	x1, x1, :lo12:_ZTIi
	adrp	x2, _ZNSt15__exception_ptr12__dest_thunkIiEEvPv
	add	x2, x2, :lo12:_ZNSt15__exception_ptr12__dest_thunkIiEEvPv
	mov	x19, x0
	bl	__cxa_init_primary_exception
	mov	w8, #42                         // =0x2a
	sub	x0, x29, #24
	mov	x1, x19
	str	w8, [x19]
	bl	_ZNSt15__exception_ptr13exception_ptrC1EPv
.Ltmp121:
	sub	x0, x29, #24
	bl	_ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE
.Ltmp122:
// %bb.401:
.LBB5_402:
.LBB5_403:
.Ltmp123:
	ldur	x8, [x29, #-24]
	mov	x19, x1
	cbz	x8, .LBB5_405
// %bb.404:
	mov	x20, x0
	sub	x0, x29, #24
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
	mov	x0, x20
.LBB5_405:
	cmp	w19, w28
	b.ne	.LBB5_407
// %bb.406:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.48
	add	x0, x0, :lo12:.L.str.48
	b	.LBB5_409
.LBB5_407:
	cmp	w19, #8
	b.ne	.LBB5_411
// %bb.408:
	bl	__cxa_begin_catch
	ldr	w1, [x0, #8]
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
.LBB5_409:
	bl	printf
.LBB5_410:
.Ltmp124:
	bl	__cxa_end_catch
.Ltmp125:
	b	.LBB5_420
.LBB5_411:
	cmp	w19, #7
	b.ne	.LBB5_413
// %bb.412:
	bl	__cxa_begin_catch
	cmp	x0, #0
	adrp	x0, .L.str.46
	add	x0, x0, :lo12:.L.str.46
	cset	w1, ne
	bl	printf
	b	.LBB5_419
.LBB5_413:
	cmp	w19, #6
	b.ne	.LBB5_415
// %bb.414:
	bl	__cxa_begin_catch
	ldr	x1, [x0]
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB5_419
.LBB5_415:
	mov	w8, #5                          // =0x5
	cmp	w19, w8
	b.ne	.LBB5_417
// %bb.416:
	bl	__cxa_begin_catch
	ldr	w1, [x0]
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	bl	printf
	b	.LBB5_419
.LBB5_417:
	cmp	w19, #4
	b.ne	.LBB5_422
// %bb.418:
	bl	__cxa_begin_catch
	ldr	d0, [x0]
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
.LBB5_419:
	bl	__cxa_end_catch
.LBB5_420:
	mov	w0, #10                         // =0xa
	bl	putchar
	mov	w0, #16                         // =0x10
	bl	__cxa_allocate_exception
	mov	x19, x0
.Ltmp127:
	adrp	x1, .L.str.29
	add	x1, x1, :lo12:.L.str.29
	bl	_ZNSt11logic_errorC1EPKc
.Ltmp128:
// %bb.421:
.Ltmp130:
	adrp	x1, _ZTISt11logic_error
	add	x1, x1, :lo12:_ZTISt11logic_error
	adrp	x2, _ZNSt11logic_errorD1Ev
	add	x2, x2, :lo12:_ZNSt11logic_errorD1Ev
	mov	x0, x19
	bl	__cxa_throw
.Ltmp131:
	b	.LBB5_440
.LBB5_422:
	bl	__cxa_begin_catch
	cmp	w19, #3
	b.ne	.LBB5_424
// %bb.423:
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB5_410
.LBB5_424:
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	bl	printf
	b	.LBB5_410
.LBB5_425:
.Ltmp132:
	b	.LBB5_427
.LBB5_426:
.Ltmp129:
	mov	x20, x0
	mov	x0, x19
	bl	__cxa_free_exception
	mov	x0, x20
.LBB5_427:
	bl	__cxa_begin_catch
.Ltmp133:
	adrp	x1, .L.str.30
	add	x1, x1, :lo12:.L.str.30
	mov	x0, sp
	bl	_ZNSt13runtime_errorC1EPKc
.Ltmp134:
// %bb.428:
.Ltmp136:
	mov	x0, sp
	bl	_ZSt17throw_with_nestedISt13runtime_errorEvOT_
.Ltmp137:
// %bb.429:
.LBB5_430:
.Ltmp138:
	mov	x19, x0
	mov	x0, sp
	mov	x20, x1
	bl	_ZNSt13runtime_errorD1Ev
	b	.LBB5_432
.LBB5_431:
.Ltmp135:
	mov	x20, x1
	mov	x19, x0
.LBB5_432:
.Ltmp139:
	bl	__cxa_end_catch
.Ltmp140:
// %bb.433:
	cmp	w20, #3
	b.ne	.LBB5_453
// %bb.434:
	mov	x0, x19
	bl	__cxa_begin_catch
	ldr	x8, [x0]
	mov	x19, x0
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
	adrp	x0, .L.str.31
	add	x0, x0, :lo12:.L.str.31
	bl	printf
.Ltmp141:
	mov	x0, x19
	bl	_ZSt17rethrow_if_nestedISt9exceptionEvRKT_
.Ltmp142:
.LBB5_435:
.Ltmp150:
	bl	__cxa_end_catch
.Ltmp151:
// %bb.436:
	mov	w0, #32                         // =0x20
	bl	__cxa_allocate_exception
	fmov	d0, xzr
	add	x8, x24, #32
	str	d8, [x0, #24]
	str	x8, [x0, #16]
	mov	w8, #1                          // =0x1
	mov	v0.d[1], v0.d[0]
	str	q0, [x0]
	str	w8, [x0, #8]
	str	x24, [x0]
.Ltmp153:
	adrp	x1, _ZTI1C
	add	x1, x1, :lo12:_ZTI1C
	adrp	x2, _ZN1CD2Ev
	add	x2, x2, :lo12:_ZN1CD2Ev
	bl	__cxa_throw
.Ltmp154:
	b	.LBB5_440
.LBB5_437:
.Ltmp155:
	cmp	w1, #8
	mov	x19, x0
	b.ne	.LBB5_453
// %bb.438:
	mov	x0, x19
	bl	__cxa_get_exception_ptr
	ldr	w20, [x0, #8]
	mov	x0, x19
	bl	__cxa_begin_catch
	adrp	x0, .L.str.33
	add	x0, x0, :lo12:.L.str.33
	mov	w1, w20
	bl	printf
.Ltmp156:
	bl	__cxa_end_catch
.Ltmp157:
// %bb.439:
	mov	w8, #5                          // =0x5
	mov	w0, #8                          // =0x8
	str	w8, [sp]
	bl	__cxa_allocate_exception
	mov	x8, sp
	str	x8, [x0]
.Ltmp159:
	adrp	x1, _ZTIPi
	add	x1, x1, :lo12:_ZTIPi
	mov	x2, xzr
	bl	__cxa_throw
.Ltmp160:
.LBB5_440:
.LBB5_441:
.Ltmp161:
	cmp	w1, #11
	mov	x19, x0
	b.ne	.LBB5_453
// %bb.442:
	mov	x0, x19
	bl	__cxa_begin_catch
	ldr	w1, [x0]
	adrp	x0, .L.str.34
	add	x0, x0, :lo12:.L.str.34
	bl	printf
	bl	__cxa_end_catch
	bl	_ZSt19uncaught_exceptionsv
	mov	w1, w0
	adrp	x0, .L.str.35
	add	x0, x0, :lo12:.L.str.35
	bl	printf
	adrp	x8, stdout
	ldr	x0, [x8, :lo12:stdout]
	bl	fflush
	adrp	x0, _ZZ4mainEN4$_228__invokeEv
	add	x0, x0, :lo12:_ZZ4mainEN4$_228__invokeEv
	bl	_ZSt13set_terminatePFvvE
	bl	_ZZ4mainENK4$_23clEv
.LBB5_443:
.Ltmp158:
	b	.LBB5_452
.LBB5_444:
.Ltmp152:
	b	.LBB5_452
.LBB5_445:
.Ltmp143:
	cmp	w1, w20
	mov	x19, x0
	b.ne	.LBB5_448
// %bb.446:
	mov	x0, x19
	bl	__cxa_begin_catch
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	bl	puts
.Ltmp144:
	bl	__cxa_end_catch
.Ltmp145:
	b	.LBB5_435
.LBB5_447:
.Ltmp146:
	mov	x19, x0
.LBB5_448:
.Ltmp147:
	bl	__cxa_end_catch
.Ltmp148:
	b	.LBB5_453
.LBB5_449:
.Ltmp149:
	bl	__clang_call_terminate
.LBB5_450:
.Ltmp120:
	b	.LBB5_452
.LBB5_451:
.Ltmp126:
.LBB5_452:
	mov	x19, x0
.LBB5_453:
	ldr	x8, [sp, #16]
	cbz	x8, .LBB5_455
// %bb.454:
	add	x0, sp, #16
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB5_455:
	mov	x0, x19
	bl	_Unwind_Resume
.LBB5_456:
.Ltmp76:
	bl	__clang_call_terminate
.Lfunc_end5:
	.size	main, .Lfunc_end5-main
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table5:
.Lexception4:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase1-.Lttbaseref1
.Lttbaseref1:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end4-.Lcst_begin4
.Lcst_begin4:
	.uleb128 .Ltmp23-.Lfunc_begin4          // >> Call Site 1 <<
	.uleb128 .Ltmp24-.Ltmp23                //   Call between .Ltmp23 and .Ltmp24
	.uleb128 .Ltmp25-.Lfunc_begin4          //     jumps to .Ltmp25
	.byte	9                               //   On action: 5
	.uleb128 .Ltmp24-.Lfunc_begin4          // >> Call Site 2 <<
	.uleb128 .Ltmp26-.Ltmp24                //   Call between .Ltmp24 and .Ltmp26
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp26-.Lfunc_begin4          // >> Call Site 3 <<
	.uleb128 .Ltmp27-.Ltmp26                //   Call between .Ltmp26 and .Ltmp27
	.uleb128 .Ltmp28-.Lfunc_begin4          //     jumps to .Ltmp28
	.byte	25                              //   On action: 13
	.uleb128 .Ltmp27-.Lfunc_begin4          // >> Call Site 4 <<
	.uleb128 .Ltmp29-.Ltmp27                //   Call between .Ltmp27 and .Ltmp29
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp29-.Lfunc_begin4          // >> Call Site 5 <<
	.uleb128 .Ltmp30-.Ltmp29                //   Call between .Ltmp29 and .Ltmp30
	.uleb128 .Ltmp31-.Lfunc_begin4          //     jumps to .Ltmp31
	.byte	25                              //   On action: 13
	.uleb128 .Ltmp30-.Lfunc_begin4          // >> Call Site 6 <<
	.uleb128 .Ltmp32-.Ltmp30                //   Call between .Ltmp30 and .Ltmp32
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp32-.Lfunc_begin4          // >> Call Site 7 <<
	.uleb128 .Ltmp33-.Ltmp32                //   Call between .Ltmp32 and .Ltmp33
	.uleb128 .Ltmp34-.Lfunc_begin4          //     jumps to .Ltmp34
	.byte	25                              //   On action: 13
	.uleb128 .Ltmp33-.Lfunc_begin4          // >> Call Site 8 <<
	.uleb128 .Ltmp35-.Ltmp33                //   Call between .Ltmp33 and .Ltmp35
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp35-.Lfunc_begin4          // >> Call Site 9 <<
	.uleb128 .Ltmp36-.Ltmp35                //   Call between .Ltmp35 and .Ltmp36
	.uleb128 .Ltmp37-.Lfunc_begin4          //     jumps to .Ltmp37
	.byte	25                              //   On action: 13
	.uleb128 .Ltmp36-.Lfunc_begin4          // >> Call Site 10 <<
	.uleb128 .Ltmp38-.Ltmp36                //   Call between .Ltmp36 and .Ltmp38
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp38-.Lfunc_begin4          // >> Call Site 11 <<
	.uleb128 .Ltmp39-.Ltmp38                //   Call between .Ltmp38 and .Ltmp39
	.uleb128 .Ltmp40-.Lfunc_begin4          //     jumps to .Ltmp40
	.byte	25                              //   On action: 13
	.uleb128 .Ltmp39-.Lfunc_begin4          // >> Call Site 12 <<
	.uleb128 .Ltmp41-.Ltmp39                //   Call between .Ltmp39 and .Ltmp41
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp41-.Lfunc_begin4          // >> Call Site 13 <<
	.uleb128 .Ltmp42-.Ltmp41                //   Call between .Ltmp41 and .Ltmp42
	.uleb128 .Ltmp43-.Lfunc_begin4          //     jumps to .Ltmp43
	.byte	25                              //   On action: 13
	.uleb128 .Ltmp42-.Lfunc_begin4          // >> Call Site 14 <<
	.uleb128 .Ltmp44-.Ltmp42                //   Call between .Ltmp42 and .Ltmp44
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp44-.Lfunc_begin4          // >> Call Site 15 <<
	.uleb128 .Ltmp45-.Ltmp44                //   Call between .Ltmp44 and .Ltmp45
	.uleb128 .Ltmp46-.Lfunc_begin4          //     jumps to .Ltmp46
	.byte	25                              //   On action: 13
	.uleb128 .Ltmp45-.Lfunc_begin4          // >> Call Site 16 <<
	.uleb128 .Ltmp47-.Ltmp45                //   Call between .Ltmp45 and .Ltmp47
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp47-.Lfunc_begin4          // >> Call Site 17 <<
	.uleb128 .Ltmp48-.Ltmp47                //   Call between .Ltmp47 and .Ltmp48
	.uleb128 .Ltmp49-.Lfunc_begin4          //     jumps to .Ltmp49
	.byte	25                              //   On action: 13
	.uleb128 .Ltmp48-.Lfunc_begin4          // >> Call Site 18 <<
	.uleb128 .Ltmp50-.Ltmp48                //   Call between .Ltmp48 and .Ltmp50
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp50-.Lfunc_begin4          // >> Call Site 19 <<
	.uleb128 .Ltmp51-.Ltmp50                //   Call between .Ltmp50 and .Ltmp51
	.uleb128 .Ltmp52-.Lfunc_begin4          //     jumps to .Ltmp52
	.byte	25                              //   On action: 13
	.uleb128 .Ltmp51-.Lfunc_begin4          // >> Call Site 20 <<
	.uleb128 .Ltmp53-.Ltmp51                //   Call between .Ltmp51 and .Ltmp53
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp53-.Lfunc_begin4          // >> Call Site 21 <<
	.uleb128 .Ltmp54-.Ltmp53                //   Call between .Ltmp53 and .Ltmp54
	.uleb128 .Ltmp55-.Lfunc_begin4          //     jumps to .Ltmp55
	.byte	25                              //   On action: 13
	.uleb128 .Ltmp54-.Lfunc_begin4          // >> Call Site 22 <<
	.uleb128 .Ltmp56-.Ltmp54                //   Call between .Ltmp54 and .Ltmp56
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp56-.Lfunc_begin4          // >> Call Site 23 <<
	.uleb128 .Ltmp57-.Ltmp56                //   Call between .Ltmp56 and .Ltmp57
	.uleb128 .Ltmp58-.Lfunc_begin4          //     jumps to .Ltmp58
	.byte	25                              //   On action: 13
	.uleb128 .Ltmp57-.Lfunc_begin4          // >> Call Site 24 <<
	.uleb128 .Ltmp59-.Ltmp57                //   Call between .Ltmp57 and .Ltmp59
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp59-.Lfunc_begin4          // >> Call Site 25 <<
	.uleb128 .Ltmp60-.Ltmp59                //   Call between .Ltmp59 and .Ltmp60
	.uleb128 .Ltmp61-.Lfunc_begin4          //     jumps to .Ltmp61
	.byte	25                              //   On action: 13
	.uleb128 .Ltmp60-.Lfunc_begin4          // >> Call Site 26 <<
	.uleb128 .Ltmp62-.Ltmp60                //   Call between .Ltmp60 and .Ltmp62
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp62-.Lfunc_begin4          // >> Call Site 27 <<
	.uleb128 .Ltmp63-.Ltmp62                //   Call between .Ltmp62 and .Ltmp63
	.uleb128 .Ltmp64-.Lfunc_begin4          //     jumps to .Ltmp64
	.byte	25                              //   On action: 13
	.uleb128 .Ltmp63-.Lfunc_begin4          // >> Call Site 28 <<
	.uleb128 .Ltmp65-.Ltmp63                //   Call between .Ltmp63 and .Ltmp65
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp65-.Lfunc_begin4          // >> Call Site 29 <<
	.uleb128 .Ltmp66-.Ltmp65                //   Call between .Ltmp65 and .Ltmp66
	.uleb128 .Ltmp67-.Lfunc_begin4          //     jumps to .Ltmp67
	.byte	25                              //   On action: 13
	.uleb128 .Ltmp68-.Lfunc_begin4          // >> Call Site 30 <<
	.uleb128 .Ltmp69-.Ltmp68                //   Call between .Ltmp68 and .Ltmp69
	.uleb128 .Ltmp70-.Lfunc_begin4          //     jumps to .Ltmp70
	.byte	25                              //   On action: 13
	.uleb128 .Ltmp69-.Lfunc_begin4          // >> Call Site 31 <<
	.uleb128 .Ltmp71-.Ltmp69                //   Call between .Ltmp69 and .Ltmp71
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp71-.Lfunc_begin4          // >> Call Site 32 <<
	.uleb128 .Ltmp72-.Ltmp71                //   Call between .Ltmp71 and .Ltmp72
	.uleb128 .Ltmp73-.Lfunc_begin4          //     jumps to .Ltmp73
	.byte	25                              //   On action: 13
	.uleb128 .Ltmp74-.Lfunc_begin4          // >> Call Site 33 <<
	.uleb128 .Ltmp75-.Ltmp74                //   Call between .Ltmp74 and .Ltmp75
	.uleb128 .Ltmp76-.Lfunc_begin4          //     jumps to .Ltmp76
	.byte	11                              //   On action: 6
	.uleb128 .Ltmp75-.Lfunc_begin4          // >> Call Site 34 <<
	.uleb128 .Ltmp77-.Ltmp75                //   Call between .Ltmp75 and .Ltmp77
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp77-.Lfunc_begin4          // >> Call Site 35 <<
	.uleb128 .Ltmp78-.Ltmp77                //   Call between .Ltmp77 and .Ltmp78
	.uleb128 .Ltmp79-.Lfunc_begin4          //     jumps to .Ltmp79
	.byte	37                              //   On action: 19
	.uleb128 .Ltmp78-.Lfunc_begin4          // >> Call Site 36 <<
	.uleb128 .Ltmp80-.Ltmp78                //   Call between .Ltmp78 and .Ltmp80
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp80-.Lfunc_begin4          // >> Call Site 37 <<
	.uleb128 .Ltmp81-.Ltmp80                //   Call between .Ltmp80 and .Ltmp81
	.uleb128 .Ltmp82-.Lfunc_begin4          //     jumps to .Ltmp82
	.byte	25                              //   On action: 13
	.uleb128 .Ltmp81-.Lfunc_begin4          // >> Call Site 38 <<
	.uleb128 .Ltmp83-.Ltmp81                //   Call between .Ltmp81 and .Ltmp83
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp83-.Lfunc_begin4          // >> Call Site 39 <<
	.uleb128 .Ltmp84-.Ltmp83                //   Call between .Ltmp83 and .Ltmp84
	.uleb128 .Ltmp85-.Lfunc_begin4          //     jumps to .Ltmp85
	.byte	37                              //   On action: 19
	.uleb128 .Ltmp84-.Lfunc_begin4          // >> Call Site 40 <<
	.uleb128 .Ltmp86-.Ltmp84                //   Call between .Ltmp84 and .Ltmp86
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp86-.Lfunc_begin4          // >> Call Site 41 <<
	.uleb128 .Ltmp87-.Ltmp86                //   Call between .Ltmp86 and .Ltmp87
	.uleb128 .Ltmp88-.Lfunc_begin4          //     jumps to .Ltmp88
	.byte	37                              //   On action: 19
	.uleb128 .Ltmp87-.Lfunc_begin4          // >> Call Site 42 <<
	.uleb128 .Ltmp89-.Ltmp87                //   Call between .Ltmp87 and .Ltmp89
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp89-.Lfunc_begin4          // >> Call Site 43 <<
	.uleb128 .Ltmp90-.Ltmp89                //   Call between .Ltmp89 and .Ltmp90
	.uleb128 .Ltmp91-.Lfunc_begin4          //     jumps to .Ltmp91
	.byte	25                              //   On action: 13
	.uleb128 .Ltmp90-.Lfunc_begin4          // >> Call Site 44 <<
	.uleb128 .Ltmp92-.Ltmp90                //   Call between .Ltmp90 and .Ltmp92
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp92-.Lfunc_begin4          // >> Call Site 45 <<
	.uleb128 .Ltmp93-.Ltmp92                //   Call between .Ltmp92 and .Ltmp93
	.uleb128 .Ltmp94-.Lfunc_begin4          //     jumps to .Ltmp94
	.byte	27                              //   On action: 14
	.uleb128 .Ltmp93-.Lfunc_begin4          // >> Call Site 46 <<
	.uleb128 .Ltmp95-.Ltmp93                //   Call between .Ltmp93 and .Ltmp95
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp95-.Lfunc_begin4          // >> Call Site 47 <<
	.uleb128 .Ltmp96-.Ltmp95                //   Call between .Ltmp95 and .Ltmp96
	.uleb128 .Ltmp97-.Lfunc_begin4          //     jumps to .Ltmp97
	.byte	25                              //   On action: 13
	.uleb128 .Ltmp98-.Lfunc_begin4          // >> Call Site 48 <<
	.uleb128 .Ltmp99-.Ltmp98                //   Call between .Ltmp98 and .Ltmp99
	.uleb128 .Ltmp100-.Lfunc_begin4         //     jumps to .Ltmp100
	.byte	11                              //   On action: 6
	.uleb128 .Ltmp99-.Lfunc_begin4          // >> Call Site 49 <<
	.uleb128 .Ltmp101-.Ltmp99               //   Call between .Ltmp99 and .Ltmp101
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp101-.Lfunc_begin4         // >> Call Site 50 <<
	.uleb128 .Ltmp102-.Ltmp101              //   Call between .Ltmp101 and .Ltmp102
	.uleb128 .Ltmp103-.Lfunc_begin4         //     jumps to .Ltmp103
	.byte	25                              //   On action: 13
	.uleb128 .Ltmp102-.Lfunc_begin4         // >> Call Site 51 <<
	.uleb128 .Ltmp104-.Ltmp102              //   Call between .Ltmp102 and .Ltmp104
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp104-.Lfunc_begin4         // >> Call Site 52 <<
	.uleb128 .Ltmp105-.Ltmp104              //   Call between .Ltmp104 and .Ltmp105
	.uleb128 .Ltmp106-.Lfunc_begin4         //     jumps to .Ltmp106
	.byte	25                              //   On action: 13
	.uleb128 .Ltmp105-.Lfunc_begin4         // >> Call Site 53 <<
	.uleb128 .Ltmp107-.Ltmp105              //   Call between .Ltmp105 and .Ltmp107
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp107-.Lfunc_begin4         // >> Call Site 54 <<
	.uleb128 .Ltmp108-.Ltmp107              //   Call between .Ltmp107 and .Ltmp108
	.uleb128 .Ltmp109-.Lfunc_begin4         //     jumps to .Ltmp109
	.byte	11                              //   On action: 6
	.uleb128 .Ltmp110-.Lfunc_begin4         // >> Call Site 55 <<
	.uleb128 .Ltmp111-.Ltmp110              //   Call between .Ltmp110 and .Ltmp111
	.uleb128 .Ltmp112-.Lfunc_begin4         //     jumps to .Ltmp112
	.byte	11                              //   On action: 6
	.uleb128 .Ltmp111-.Lfunc_begin4         // >> Call Site 56 <<
	.uleb128 .Ltmp113-.Ltmp111              //   Call between .Ltmp111 and .Ltmp113
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp113-.Lfunc_begin4         // >> Call Site 57 <<
	.uleb128 .Ltmp114-.Ltmp113              //   Call between .Ltmp113 and .Ltmp114
	.uleb128 .Ltmp126-.Lfunc_begin4         //     jumps to .Ltmp126
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp115-.Lfunc_begin4         // >> Call Site 58 <<
	.uleb128 .Ltmp116-.Ltmp115              //   Call between .Ltmp115 and .Ltmp116
	.uleb128 .Ltmp117-.Lfunc_begin4         //     jumps to .Ltmp117
	.byte	25                              //   On action: 13
	.uleb128 .Ltmp116-.Lfunc_begin4         // >> Call Site 59 <<
	.uleb128 .Ltmp118-.Ltmp116              //   Call between .Ltmp116 and .Ltmp118
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp118-.Lfunc_begin4         // >> Call Site 60 <<
	.uleb128 .Ltmp119-.Ltmp118              //   Call between .Ltmp118 and .Ltmp119
	.uleb128 .Ltmp120-.Lfunc_begin4         //     jumps to .Ltmp120
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp119-.Lfunc_begin4         // >> Call Site 61 <<
	.uleb128 .Ltmp121-.Ltmp119              //   Call between .Ltmp119 and .Ltmp121
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp121-.Lfunc_begin4         // >> Call Site 62 <<
	.uleb128 .Ltmp122-.Ltmp121              //   Call between .Ltmp121 and .Ltmp122
	.uleb128 .Ltmp123-.Lfunc_begin4         //     jumps to .Ltmp123
	.byte	25                              //   On action: 13
	.uleb128 .Ltmp122-.Lfunc_begin4         // >> Call Site 63 <<
	.uleb128 .Ltmp124-.Ltmp122              //   Call between .Ltmp122 and .Ltmp124
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp124-.Lfunc_begin4         // >> Call Site 64 <<
	.uleb128 .Ltmp125-.Ltmp124              //   Call between .Ltmp124 and .Ltmp125
	.uleb128 .Ltmp126-.Lfunc_begin4         //     jumps to .Ltmp126
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp125-.Lfunc_begin4         // >> Call Site 65 <<
	.uleb128 .Ltmp127-.Ltmp125              //   Call between .Ltmp125 and .Ltmp127
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp127-.Lfunc_begin4         // >> Call Site 66 <<
	.uleb128 .Ltmp128-.Ltmp127              //   Call between .Ltmp127 and .Ltmp128
	.uleb128 .Ltmp129-.Lfunc_begin4         //     jumps to .Ltmp129
	.byte	11                              //   On action: 6
	.uleb128 .Ltmp130-.Lfunc_begin4         // >> Call Site 67 <<
	.uleb128 .Ltmp131-.Ltmp130              //   Call between .Ltmp130 and .Ltmp131
	.uleb128 .Ltmp132-.Lfunc_begin4         //     jumps to .Ltmp132
	.byte	11                              //   On action: 6
	.uleb128 .Ltmp131-.Lfunc_begin4         // >> Call Site 68 <<
	.uleb128 .Ltmp133-.Ltmp131              //   Call between .Ltmp131 and .Ltmp133
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp133-.Lfunc_begin4         // >> Call Site 69 <<
	.uleb128 .Ltmp134-.Ltmp133              //   Call between .Ltmp133 and .Ltmp134
	.uleb128 .Ltmp135-.Lfunc_begin4         //     jumps to .Ltmp135
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp136-.Lfunc_begin4         // >> Call Site 70 <<
	.uleb128 .Ltmp137-.Ltmp136              //   Call between .Ltmp136 and .Ltmp137
	.uleb128 .Ltmp138-.Lfunc_begin4         //     jumps to .Ltmp138
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp139-.Lfunc_begin4         // >> Call Site 71 <<
	.uleb128 .Ltmp140-.Ltmp139              //   Call between .Ltmp139 and .Ltmp140
	.uleb128 .Ltmp149-.Lfunc_begin4         //     jumps to .Ltmp149
	.byte	11                              //   On action: 6
	.uleb128 .Ltmp140-.Lfunc_begin4         // >> Call Site 72 <<
	.uleb128 .Ltmp141-.Ltmp140              //   Call between .Ltmp140 and .Ltmp141
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp141-.Lfunc_begin4         // >> Call Site 73 <<
	.uleb128 .Ltmp142-.Ltmp141              //   Call between .Ltmp141 and .Ltmp142
	.uleb128 .Ltmp143-.Lfunc_begin4         //     jumps to .Ltmp143
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp150-.Lfunc_begin4         // >> Call Site 74 <<
	.uleb128 .Ltmp151-.Ltmp150              //   Call between .Ltmp150 and .Ltmp151
	.uleb128 .Ltmp152-.Lfunc_begin4         //     jumps to .Ltmp152
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp151-.Lfunc_begin4         // >> Call Site 75 <<
	.uleb128 .Ltmp153-.Ltmp151              //   Call between .Ltmp151 and .Ltmp153
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp153-.Lfunc_begin4         // >> Call Site 76 <<
	.uleb128 .Ltmp154-.Ltmp153              //   Call between .Ltmp153 and .Ltmp154
	.uleb128 .Ltmp155-.Lfunc_begin4         //     jumps to .Ltmp155
	.byte	5                               //   On action: 3
	.uleb128 .Ltmp154-.Lfunc_begin4         // >> Call Site 77 <<
	.uleb128 .Ltmp156-.Ltmp154              //   Call between .Ltmp154 and .Ltmp156
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp156-.Lfunc_begin4         // >> Call Site 78 <<
	.uleb128 .Ltmp157-.Ltmp156              //   Call between .Ltmp156 and .Ltmp157
	.uleb128 .Ltmp158-.Lfunc_begin4         //     jumps to .Ltmp158
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp157-.Lfunc_begin4         // >> Call Site 79 <<
	.uleb128 .Ltmp159-.Ltmp157              //   Call between .Ltmp157 and .Ltmp159
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp159-.Lfunc_begin4         // >> Call Site 80 <<
	.uleb128 .Ltmp160-.Ltmp159              //   Call between .Ltmp159 and .Ltmp160
	.uleb128 .Ltmp161-.Lfunc_begin4         //     jumps to .Ltmp161
	.byte	7                               //   On action: 4
	.uleb128 .Ltmp160-.Lfunc_begin4         // >> Call Site 81 <<
	.uleb128 .Ltmp144-.Ltmp160              //   Call between .Ltmp160 and .Ltmp144
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp144-.Lfunc_begin4         // >> Call Site 82 <<
	.uleb128 .Ltmp145-.Ltmp144              //   Call between .Ltmp144 and .Ltmp145
	.uleb128 .Ltmp146-.Lfunc_begin4         //     jumps to .Ltmp146
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp147-.Lfunc_begin4         // >> Call Site 83 <<
	.uleb128 .Ltmp148-.Ltmp147              //   Call between .Ltmp147 and .Ltmp148
	.uleb128 .Ltmp149-.Lfunc_begin4         //     jumps to .Ltmp149
	.byte	11                              //   On action: 6
	.uleb128 .Ltmp148-.Lfunc_begin4         // >> Call Site 84 <<
	.uleb128 .Lfunc_end5-.Ltmp148           //   Call between .Ltmp148 and .Lfunc_end5
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end4:
	.byte	0                               // >> Action Record 1 <<
                                        //   Cleanup
	.byte	0                               //   No further actions
	.byte	3                               // >> Action Record 2 <<
                                        //   Catch TypeInfo 3
	.byte	125                             //   Continue to action 1
	.byte	8                               // >> Action Record 3 <<
                                        //   Catch TypeInfo 8
	.byte	123                             //   Continue to action 1
	.byte	11                              // >> Action Record 4 <<
                                        //   Catch TypeInfo 11
	.byte	121                             //   Continue to action 1
	.byte	1                               // >> Action Record 5 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.byte	2                               // >> Action Record 6 <<
                                        //   Catch TypeInfo 2
	.byte	0                               //   No further actions
	.byte	3                               // >> Action Record 7 <<
                                        //   Catch TypeInfo 3
	.byte	125                             //   Continue to action 6
	.byte	4                               // >> Action Record 8 <<
                                        //   Catch TypeInfo 4
	.byte	125                             //   Continue to action 7
	.byte	5                               // >> Action Record 9 <<
                                        //   Catch TypeInfo 5
	.byte	125                             //   Continue to action 8
	.byte	6                               // >> Action Record 10 <<
                                        //   Catch TypeInfo 6
	.byte	125                             //   Continue to action 9
	.byte	7                               // >> Action Record 11 <<
                                        //   Catch TypeInfo 7
	.byte	125                             //   Continue to action 10
	.byte	8                               // >> Action Record 12 <<
                                        //   Catch TypeInfo 8
	.byte	125                             //   Continue to action 11
	.byte	9                               // >> Action Record 13 <<
                                        //   Catch TypeInfo 9
	.byte	125                             //   Continue to action 12
	.byte	10                              // >> Action Record 14 <<
                                        //   Catch TypeInfo 10
	.byte	125                             //   Continue to action 13
	.byte	6                               // >> Action Record 15 <<
                                        //   Catch TypeInfo 6
	.byte	113                             //   Continue to action 8
	.byte	7                               // >> Action Record 16 <<
                                        //   Catch TypeInfo 7
	.byte	125                             //   Continue to action 15
	.byte	8                               // >> Action Record 17 <<
                                        //   Catch TypeInfo 8
	.byte	125                             //   Continue to action 16
	.byte	9                               // >> Action Record 18 <<
                                        //   Catch TypeInfo 9
	.byte	125                             //   Continue to action 17
	.byte	5                               // >> Action Record 19 <<
                                        //   Catch TypeInfo 5
	.byte	125                             //   Continue to action 18
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
.Ltmp172:                               // TypeInfo 11
	.xword	.L_ZTIPKi.DW.stub-.Ltmp172
.Ltmp173:                               // TypeInfo 10
	.xword	.L_ZTISt9bad_alloc.DW.stub-.Ltmp173
.Ltmp174:                               // TypeInfo 9
	.xword	.L_ZTI1B.DW.stub-.Ltmp174
.Ltmp175:                               // TypeInfo 8
	.xword	.L_ZTI1A.DW.stub-.Ltmp175
.Ltmp176:                               // TypeInfo 7
	.xword	.L_ZTIPKv.DW.stub-.Ltmp176
.Ltmp177:                               // TypeInfo 6
	.xword	.L_ZTIl.DW.stub-.Ltmp177
.Ltmp178:                               // TypeInfo 5
	.xword	.L_ZTIi.DW.stub-.Ltmp178
.Ltmp179:                               // TypeInfo 4
	.xword	.L_ZTId.DW.stub-.Ltmp179
.Ltmp180:                               // TypeInfo 3
	.xword	.L_ZTISt9exception.DW.stub-.Ltmp180
	.xword	0                               // TypeInfo 2
.Ltmp181:                               // TypeInfo 1
	.xword	.L_ZTI5Fault.DW.stub-.Ltmp181
.Lttbase1:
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
.Lfunc_end6:
	.size	__clang_call_terminate, .Lfunc_end6-__clang_call_terminate
	.cfi_endproc
                                        // -- End function
	.section	.text._ZSt17throw_with_nestedISt13runtime_errorEvOT_,"axG",@progbits,_ZSt17throw_with_nestedISt13runtime_errorEvOT_,comdat
	.weak	_ZSt17throw_with_nestedISt13runtime_errorEvOT_ // -- Begin function _ZSt17throw_with_nestedISt13runtime_errorEvOT_
	.p2align	2
	.type	_ZSt17throw_with_nestedISt13runtime_errorEvOT_,@function
_ZSt17throw_with_nestedISt13runtime_errorEvOT_: // @_ZSt17throw_with_nestedISt13runtime_errorEvOT_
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
	mov	x19, x0
	mov	w0, #32                         // =0x20
	bl	__cxa_allocate_exception
	mov	x1, x19
	mov	x20, x0
	bl	_ZNSt17_Nested_exceptionISt13runtime_errorEC2EOS0_
	adrp	x1, _ZTISt17_Nested_exceptionISt13runtime_errorE
	add	x1, x1, :lo12:_ZTISt17_Nested_exceptionISt13runtime_errorE
	adrp	x2, _ZNSt17_Nested_exceptionISt13runtime_errorED2Ev
	add	x2, x2, :lo12:_ZNSt17_Nested_exceptionISt13runtime_errorED2Ev
	mov	x0, x20
	bl	__cxa_throw
.Lfunc_end7:
	.size	_ZSt17throw_with_nestedISt13runtime_errorEvOT_, .Lfunc_end7-_ZSt17throw_with_nestedISt13runtime_errorEvOT_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZSt17rethrow_if_nestedISt9exceptionEvRKT_,"axG",@progbits,_ZSt17rethrow_if_nestedISt9exceptionEvRKT_,comdat
	.weak	_ZSt17rethrow_if_nestedISt9exceptionEvRKT_ // -- Begin function _ZSt17rethrow_if_nestedISt9exceptionEvRKT_
	.p2align	2
	.type	_ZSt17rethrow_if_nestedISt9exceptionEvRKT_,@function
_ZSt17rethrow_if_nestedISt9exceptionEvRKT_: // @_ZSt17rethrow_if_nestedISt9exceptionEvRKT_
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_remember_state
	adrp	x1, _ZTISt9exception
	add	x1, x1, :lo12:_ZTISt9exception
	adrp	x2, _ZTISt16nested_exception
	add	x2, x2, :lo12:_ZTISt16nested_exception
	mov	x3, #-2                         // =0xfffffffffffffffe
	bl	__dynamic_cast
	cbnz	x0, .LBB8_2
// %bb.1:
	.cfi_def_cfa wsp, 16
	ldp	x29, x30, [sp], #16             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB8_2:
	.cfi_restore_state
	bl	_ZNKSt16nested_exception14rethrow_nestedEv
.Lfunc_end8:
	.size	_ZSt17rethrow_if_nestedISt9exceptionEvRKT_, .Lfunc_end8-_ZSt17rethrow_if_nestedISt9exceptionEvRKT_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN1CD2Ev,"axG",@progbits,_ZN1CD2Ev,comdat
	.weak	_ZN1CD2Ev                       // -- Begin function _ZN1CD2Ev
	.p2align	2
	.type	_ZN1CD2Ev,@function
_ZN1CD2Ev:                              // @_ZN1CD2Ev
	.cfi_startproc
// %bb.0:
	ret
.Lfunc_end9:
	.size	_ZN1CD2Ev, .Lfunc_end9-_ZN1CD2Ev
	.cfi_endproc
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZZ4mainENK4$_23clEv
	.type	_ZZ4mainENK4$_23clEv,@function
_ZZ4mainENK4$_23clEv:                   // @"_ZZ4mainENK4$_23clEv"
.Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception5
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x0, .L.str.36
	add	x0, x0, :lo12:.L.str.36
	adrp	x1, .L.str.39
	add	x1, x1, :lo12:.L.str.39
	bl	printf
	mov	w0, #4                          // =0x4
	bl	__cxa_allocate_exception
	mov	w8, #1                          // =0x1
	str	w8, [x0]
.Ltmp162:
	adrp	x1, _ZTIi
	add	x1, x1, :lo12:_ZTIi
	mov	x2, xzr
	bl	__cxa_throw
.Ltmp163:
// %bb.1:
.LBB10_2:
.Ltmp164:
	bl	__clang_call_terminate
.Lfunc_end10:
	.size	_ZZ4mainENK4$_23clEv, .Lfunc_end10-_ZZ4mainENK4$_23clEv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table10:
.Lexception5:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase2-.Lttbaseref2
.Lttbaseref2:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end5-.Lcst_begin5
.Lcst_begin5:
	.uleb128 .Lfunc_begin5-.Lfunc_begin5    // >> Call Site 1 <<
	.uleb128 .Ltmp162-.Lfunc_begin5         //   Call between .Lfunc_begin5 and .Ltmp162
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp162-.Lfunc_begin5         // >> Call Site 2 <<
	.uleb128 .Ltmp163-.Ltmp162              //   Call between .Ltmp162 and .Ltmp163
	.uleb128 .Ltmp164-.Lfunc_begin5         //     jumps to .Ltmp164
	.byte	1                               //   On action: 1
.Lcst_end5:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase2:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZN5WorseD0Ev,"axG",@progbits,_ZN5WorseD0Ev,comdat
	.weak	_ZN5WorseD0Ev                   // -- Begin function _ZN5WorseD0Ev
	.p2align	2
	.type	_ZN5WorseD0Ev,@function
_ZN5WorseD0Ev:                          // @_ZN5WorseD0Ev
	.cfi_startproc
// %bb.0:
	b	_ZdlPv
.Lfunc_end11:
	.size	_ZN5WorseD0Ev, .Lfunc_end11-_ZN5WorseD0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN1CD0Ev,"axG",@progbits,_ZN1CD0Ev,comdat
	.weak	_ZN1CD0Ev                       // -- Begin function _ZN1CD0Ev
	.p2align	2
	.type	_ZN1CD0Ev,@function
_ZN1CD0Ev:                              // @_ZN1CD0Ev
	.cfi_startproc
// %bb.0:
	b	_ZdlPv
.Lfunc_end12:
	.size	_ZN1CD0Ev, .Lfunc_end12-_ZN1CD0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZThn16_N1CD1Ev,"axG",@progbits,_ZThn16_N1CD1Ev,comdat
	.weak	_ZThn16_N1CD1Ev                 // -- Begin function _ZThn16_N1CD1Ev
	.p2align	2
	.type	_ZThn16_N1CD1Ev,@function
_ZThn16_N1CD1Ev:                        // @_ZThn16_N1CD1Ev
	.cfi_startproc
// %bb.0:
	ret
.Lfunc_end13:
	.size	_ZThn16_N1CD1Ev, .Lfunc_end13-_ZThn16_N1CD1Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZThn16_N1CD0Ev,"axG",@progbits,_ZThn16_N1CD0Ev,comdat
	.weak	_ZThn16_N1CD0Ev                 // -- Begin function _ZThn16_N1CD0Ev
	.p2align	2
	.type	_ZThn16_N1CD0Ev,@function
_ZThn16_N1CD0Ev:                        // @_ZThn16_N1CD0Ev
	.cfi_startproc
// %bb.0:
	sub	x0, x0, #16
	b	_ZdlPv
.Lfunc_end14:
	.size	_ZThn16_N1CD0Ev, .Lfunc_end14-_ZThn16_N1CD0Ev
	.cfi_endproc
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZZ4mainEN4$_228__invokeEv
	.type	_ZZ4mainEN4$_228__invokeEv,@function
_ZZ4mainEN4$_228__invokeEv:             // @"_ZZ4mainEN4$_228__invokeEv"
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x0, .Lstr
	add	x0, x0, :lo12:.Lstr
	bl	puts
	adrp	x8, stdout
	ldr	x0, [x8, :lo12:stdout]
	bl	fflush
	mov	w0, #3                          // =0x3
	bl	_Exit
.Lfunc_end15:
	.size	_ZZ4mainEN4$_228__invokeEv, .Lfunc_end15-_ZZ4mainEN4$_228__invokeEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN1DD1Ev,"axG",@progbits,_ZN1DD1Ev,comdat
	.weak	_ZN1DD1Ev                       // -- Begin function _ZN1DD1Ev
	.p2align	2
	.type	_ZN1DD1Ev,@function
_ZN1DD1Ev:                              // @_ZN1DD1Ev
	.cfi_startproc
// %bb.0:
	ret
.Lfunc_end16:
	.size	_ZN1DD1Ev, .Lfunc_end16-_ZN1DD1Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN1DD0Ev,"axG",@progbits,_ZN1DD0Ev,comdat
	.weak	_ZN1DD0Ev                       // -- Begin function _ZN1DD0Ev
	.p2align	2
	.type	_ZN1DD0Ev,@function
_ZN1DD0Ev:                              // @_ZN1DD0Ev
	.cfi_startproc
// %bb.0:
	b	_ZdlPv
.Lfunc_end17:
	.size	_ZN1DD0Ev, .Lfunc_end17-_ZN1DD0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZThn16_N1DD1Ev,"axG",@progbits,_ZThn16_N1DD1Ev,comdat
	.weak	_ZThn16_N1DD1Ev                 // -- Begin function _ZThn16_N1DD1Ev
	.p2align	2
	.type	_ZThn16_N1DD1Ev,@function
_ZThn16_N1DD1Ev:                        // @_ZThn16_N1DD1Ev
	.cfi_startproc
// %bb.0:
	ret
.Lfunc_end18:
	.size	_ZThn16_N1DD1Ev, .Lfunc_end18-_ZThn16_N1DD1Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZThn16_N1DD0Ev,"axG",@progbits,_ZThn16_N1DD0Ev,comdat
	.weak	_ZThn16_N1DD0Ev                 // -- Begin function _ZThn16_N1DD0Ev
	.p2align	2
	.type	_ZThn16_N1DD0Ev,@function
_ZThn16_N1DD0Ev:                        // @_ZThn16_N1DD0Ev
	.cfi_startproc
// %bb.0:
	sub	x0, x0, #16
	b	_ZdlPv
.Lfunc_end19:
	.size	_ZThn16_N1DD0Ev, .Lfunc_end19-_ZThn16_N1DD0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZTv0_n24_N1DD1Ev,"axG",@progbits,_ZTv0_n24_N1DD1Ev,comdat
	.weak	_ZTv0_n24_N1DD1Ev               // -- Begin function _ZTv0_n24_N1DD1Ev
	.p2align	2
	.type	_ZTv0_n24_N1DD1Ev,@function
_ZTv0_n24_N1DD1Ev:                      // @_ZTv0_n24_N1DD1Ev
	.cfi_startproc
// %bb.0:
	ret
.Lfunc_end20:
	.size	_ZTv0_n24_N1DD1Ev, .Lfunc_end20-_ZTv0_n24_N1DD1Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZTv0_n24_N1DD0Ev,"axG",@progbits,_ZTv0_n24_N1DD0Ev,comdat
	.weak	_ZTv0_n24_N1DD0Ev               // -- Begin function _ZTv0_n24_N1DD0Ev
	.p2align	2
	.type	_ZTv0_n24_N1DD0Ev,@function
_ZTv0_n24_N1DD0Ev:                      // @_ZTv0_n24_N1DD0Ev
	.cfi_startproc
// %bb.0:
	ldr	x8, [x0]
	ldur	x8, [x8, #-24]
	add	x0, x0, x8
	b	_ZdlPv
.Lfunc_end21:
	.size	_ZTv0_n24_N1DD0Ev, .Lfunc_end21-_ZTv0_n24_N1DD0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN1PD0Ev,"axG",@progbits,_ZN1PD0Ev,comdat
	.weak	_ZN1PD0Ev                       // -- Begin function _ZN1PD0Ev
	.p2align	2
	.type	_ZN1PD0Ev,@function
_ZN1PD0Ev:                              // @_ZN1PD0Ev
	.cfi_startproc
// %bb.0:
	b	_ZdlPv
.Lfunc_end22:
	.size	_ZN1PD0Ev, .Lfunc_end22-_ZN1PD0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN3AmbD2Ev,"axG",@progbits,_ZN3AmbD2Ev,comdat
	.weak	_ZN3AmbD2Ev                     // -- Begin function _ZN3AmbD2Ev
	.p2align	2
	.type	_ZN3AmbD2Ev,@function
_ZN3AmbD2Ev:                            // @_ZN3AmbD2Ev
	.cfi_startproc
// %bb.0:
	ret
.Lfunc_end23:
	.size	_ZN3AmbD2Ev, .Lfunc_end23-_ZN3AmbD2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN3AmbD0Ev,"axG",@progbits,_ZN3AmbD0Ev,comdat
	.weak	_ZN3AmbD0Ev                     // -- Begin function _ZN3AmbD0Ev
	.p2align	2
	.type	_ZN3AmbD0Ev,@function
_ZN3AmbD0Ev:                            // @_ZN3AmbD0Ev
	.cfi_startproc
// %bb.0:
	b	_ZdlPv
.Lfunc_end24:
	.size	_ZN3AmbD0Ev, .Lfunc_end24-_ZN3AmbD0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZThn16_N3AmbD1Ev,"axG",@progbits,_ZThn16_N3AmbD1Ev,comdat
	.weak	_ZThn16_N3AmbD1Ev               // -- Begin function _ZThn16_N3AmbD1Ev
	.p2align	2
	.type	_ZThn16_N3AmbD1Ev,@function
_ZThn16_N3AmbD1Ev:                      // @_ZThn16_N3AmbD1Ev
	.cfi_startproc
// %bb.0:
	ret
.Lfunc_end25:
	.size	_ZThn16_N3AmbD1Ev, .Lfunc_end25-_ZThn16_N3AmbD1Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZThn16_N3AmbD0Ev,"axG",@progbits,_ZThn16_N3AmbD0Ev,comdat
	.weak	_ZThn16_N3AmbD0Ev               // -- Begin function _ZThn16_N3AmbD0Ev
	.p2align	2
	.type	_ZThn16_N3AmbD0Ev,@function
_ZThn16_N3AmbD0Ev:                      // @_ZThn16_N3AmbD0Ev
	.cfi_startproc
// %bb.0:
	sub	x0, x0, #16
	b	_ZdlPv
.Lfunc_end26:
	.size	_ZThn16_N3AmbD0Ev, .Lfunc_end26-_ZThn16_N3AmbD0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN1AD2Ev,"axG",@progbits,_ZN1AD2Ev,comdat
	.weak	_ZN1AD2Ev                       // -- Begin function _ZN1AD2Ev
	.p2align	2
	.type	_ZN1AD2Ev,@function
_ZN1AD2Ev:                              // @_ZN1AD2Ev
	.cfi_startproc
// %bb.0:
	ret
.Lfunc_end27:
	.size	_ZN1AD2Ev, .Lfunc_end27-_ZN1AD2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN4DtorD2Ev,"axG",@progbits,_ZN4DtorD2Ev,comdat
	.weak	_ZN4DtorD2Ev                    // -- Begin function _ZN4DtorD2Ev
	.p2align	2
	.type	_ZN4DtorD2Ev,@function
_ZN4DtorD2Ev:                           // @_ZN4DtorD2Ev
.Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception6
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_ZSt19uncaught_exceptionsv
	mov	w1, w0
	adrp	x0, .L.str.54
	add	x0, x0, :lo12:.L.str.54
	bl	printf
	mov	w0, #4                          // =0x4
	bl	__cxa_allocate_exception
	mov	w8, #3                          // =0x3
	str	w8, [x0]
.Ltmp165:
	adrp	x1, _ZTIi
	add	x1, x1, :lo12:_ZTIi
	mov	x2, xzr
	bl	__cxa_throw
.Ltmp166:
// %bb.1:
.LBB28_2:
.Ltmp167:
	bl	__cxa_begin_catch
	ldr	w1, [x0]
	adrp	x0, .L.str.55
	add	x0, x0, :lo12:.L.str.55
	bl	printf
	.cfi_def_cfa wsp, 16
	ldp	x29, x30, [sp], #16             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	b	__cxa_end_catch
.Lfunc_end28:
	.size	_ZN4DtorD2Ev, .Lfunc_end28-_ZN4DtorD2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZN4DtorD2Ev,"aG",@progbits,_ZN4DtorD2Ev,comdat
	.p2align	2, 0x0
GCC_except_table28:
.Lexception6:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase3-.Lttbaseref3
.Lttbaseref3:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end6-.Lcst_begin6
.Lcst_begin6:
	.uleb128 .Lfunc_begin6-.Lfunc_begin6    // >> Call Site 1 <<
	.uleb128 .Ltmp165-.Lfunc_begin6         //   Call between .Lfunc_begin6 and .Ltmp165
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp165-.Lfunc_begin6         // >> Call Site 2 <<
	.uleb128 .Ltmp166-.Ltmp165              //   Call between .Ltmp165 and .Ltmp166
	.uleb128 .Ltmp167-.Lfunc_begin6         //     jumps to .Ltmp167
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp166-.Lfunc_begin6         // >> Call Site 3 <<
	.uleb128 .Lfunc_end28-.Ltmp166          //   Call between .Ltmp166 and .Lfunc_end28
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end6:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
.Ltmp182:                               // TypeInfo 1
	.xword	.L_ZTIi.DW.stub-.Ltmp182
.Lttbase3:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt15__exception_ptr12__dest_thunkIiEEvPv,"axG",@progbits,_ZNSt15__exception_ptr12__dest_thunkIiEEvPv,comdat
	.weak	_ZNSt15__exception_ptr12__dest_thunkIiEEvPv // -- Begin function _ZNSt15__exception_ptr12__dest_thunkIiEEvPv
	.p2align	2
	.type	_ZNSt15__exception_ptr12__dest_thunkIiEEvPv,@function
_ZNSt15__exception_ptr12__dest_thunkIiEEvPv: // @_ZNSt15__exception_ptr12__dest_thunkIiEEvPv
	.cfi_startproc
// %bb.0:
	ret
.Lfunc_end29:
	.size	_ZNSt15__exception_ptr12__dest_thunkIiEEvPv, .Lfunc_end29-_ZNSt15__exception_ptr12__dest_thunkIiEEvPv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt17_Nested_exceptionISt13runtime_errorEC2EOS0_,"axG",@progbits,_ZNSt17_Nested_exceptionISt13runtime_errorEC2EOS0_,comdat
	.weak	_ZNSt17_Nested_exceptionISt13runtime_errorEC2EOS0_ // -- Begin function _ZNSt17_Nested_exceptionISt13runtime_errorEC2EOS0_
	.p2align	2
	.type	_ZNSt17_Nested_exceptionISt13runtime_errorEC2EOS0_,@function
_ZNSt17_Nested_exceptionISt13runtime_errorEC2EOS0_: // @_ZNSt17_Nested_exceptionISt13runtime_errorEC2EOS0_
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
	mov	x19, x0
	bl	_ZNSt13runtime_errorC2EOS_
	adrp	x8, _ZTVSt16nested_exception+16
	add	x8, x8, :lo12:_ZTVSt16nested_exception+16
	str	x8, [x19, #16]
	add	x8, x19, #24
	bl	_ZSt17current_exceptionv
	adrp	x8, _ZTVSt17_Nested_exceptionISt13runtime_errorE+16
	add	x8, x8, :lo12:_ZTVSt17_Nested_exceptionISt13runtime_errorE+16
	str	x8, [x19]
	add	x8, x8, #40
	str	x8, [x19, #16]
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end30:
	.size	_ZNSt17_Nested_exceptionISt13runtime_errorEC2EOS0_, .Lfunc_end30-_ZNSt17_Nested_exceptionISt13runtime_errorEC2EOS0_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt17_Nested_exceptionISt13runtime_errorED2Ev,"axG",@progbits,_ZNSt17_Nested_exceptionISt13runtime_errorED2Ev,comdat
	.weak	_ZNSt17_Nested_exceptionISt13runtime_errorED2Ev // -- Begin function _ZNSt17_Nested_exceptionISt13runtime_errorED2Ev
	.p2align	2
	.type	_ZNSt17_Nested_exceptionISt13runtime_errorED2Ev,@function
_ZNSt17_Nested_exceptionISt13runtime_errorED2Ev: // @_ZNSt17_Nested_exceptionISt13runtime_errorED2Ev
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
	mov	x19, x0
	add	x0, x0, #16
	bl	_ZNSt16nested_exceptionD2Ev
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZNSt13runtime_errorD2Ev
.Lfunc_end31:
	.size	_ZNSt17_Nested_exceptionISt13runtime_errorED2Ev, .Lfunc_end31-_ZNSt17_Nested_exceptionISt13runtime_errorED2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt17_Nested_exceptionISt13runtime_errorED0Ev,"axG",@progbits,_ZNSt17_Nested_exceptionISt13runtime_errorED0Ev,comdat
	.weak	_ZNSt17_Nested_exceptionISt13runtime_errorED0Ev // -- Begin function _ZNSt17_Nested_exceptionISt13runtime_errorED0Ev
	.p2align	2
	.type	_ZNSt17_Nested_exceptionISt13runtime_errorED0Ev,@function
_ZNSt17_Nested_exceptionISt13runtime_errorED0Ev: // @_ZNSt17_Nested_exceptionISt13runtime_errorED0Ev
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
	mov	x19, x0
	add	x0, x0, #16
	bl	_ZNSt16nested_exceptionD2Ev
	mov	x0, x19
	bl	_ZNSt13runtime_errorD2Ev
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.Lfunc_end32:
	.size	_ZNSt17_Nested_exceptionISt13runtime_errorED0Ev, .Lfunc_end32-_ZNSt17_Nested_exceptionISt13runtime_errorED0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZThn16_NSt17_Nested_exceptionISt13runtime_errorED1Ev,"axG",@progbits,_ZThn16_NSt17_Nested_exceptionISt13runtime_errorED1Ev,comdat
	.weak	_ZThn16_NSt17_Nested_exceptionISt13runtime_errorED1Ev // -- Begin function _ZThn16_NSt17_Nested_exceptionISt13runtime_errorED1Ev
	.p2align	2
	.type	_ZThn16_NSt17_Nested_exceptionISt13runtime_errorED1Ev,@function
_ZThn16_NSt17_Nested_exceptionISt13runtime_errorED1Ev: // @_ZThn16_NSt17_Nested_exceptionISt13runtime_errorED1Ev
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
	sub	x19, x0, #16
	bl	_ZNSt16nested_exceptionD2Ev
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZNSt13runtime_errorD2Ev
.Lfunc_end33:
	.size	_ZThn16_NSt17_Nested_exceptionISt13runtime_errorED1Ev, .Lfunc_end33-_ZThn16_NSt17_Nested_exceptionISt13runtime_errorED1Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZThn16_NSt17_Nested_exceptionISt13runtime_errorED0Ev,"axG",@progbits,_ZThn16_NSt17_Nested_exceptionISt13runtime_errorED0Ev,comdat
	.weak	_ZThn16_NSt17_Nested_exceptionISt13runtime_errorED0Ev // -- Begin function _ZThn16_NSt17_Nested_exceptionISt13runtime_errorED0Ev
	.p2align	2
	.type	_ZThn16_NSt17_Nested_exceptionISt13runtime_errorED0Ev,@function
_ZThn16_NSt17_Nested_exceptionISt13runtime_errorED0Ev: // @_ZThn16_NSt17_Nested_exceptionISt13runtime_errorED0Ev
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
	sub	x19, x0, #16
	bl	_ZNSt16nested_exceptionD2Ev
	mov	x0, x19
	bl	_ZNSt13runtime_errorD2Ev
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.Lfunc_end34:
	.size	_ZThn16_NSt17_Nested_exceptionISt13runtime_errorED0Ev, .Lfunc_end34-_ZThn16_NSt17_Nested_exceptionISt13runtime_errorED0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNKSt16nested_exception14rethrow_nestedEv,"axG",@progbits,_ZNKSt16nested_exception14rethrow_nestedEv,comdat
	.weak	_ZNKSt16nested_exception14rethrow_nestedEv // -- Begin function _ZNKSt16nested_exception14rethrow_nestedEv
	.p2align	2
	.type	_ZNKSt16nested_exception14rethrow_nestedEv,@function
_ZNKSt16nested_exception14rethrow_nestedEv: // @_ZNKSt16nested_exception14rethrow_nestedEv
.Lfunc_begin7:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception7
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	str	x19, [sp, #16]                  // 8-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	ldr	x8, [x0, #8]
	cbnz	x8, .LBB35_2
// %bb.1:
	bl	_ZSt9terminatev
.LBB35_2:
	add	x0, x29, #24
	str	x8, [x29, #24]
	bl	_ZNSt15__exception_ptr13exception_ptr9_M_addrefEv
.Ltmp168:
	add	x0, x29, #24
	bl	_ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE
.Ltmp169:
// %bb.3:
.LBB35_4:
.Ltmp170:
	ldr	x8, [x29, #24]
	cbz	x8, .LBB35_6
// %bb.5:
	mov	x19, x0
	add	x0, x29, #24
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
	mov	x0, x19
.LBB35_6:
	bl	_Unwind_Resume
.Lfunc_end35:
	.size	_ZNKSt16nested_exception14rethrow_nestedEv, .Lfunc_end35-_ZNKSt16nested_exception14rethrow_nestedEv
	.cfi_endproc
	.section	.gcc_except_table._ZNKSt16nested_exception14rethrow_nestedEv,"aG",@progbits,_ZNKSt16nested_exception14rethrow_nestedEv,comdat
	.p2align	2, 0x0
GCC_except_table35:
.Lexception7:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end7-.Lcst_begin7
.Lcst_begin7:
	.uleb128 .Lfunc_begin7-.Lfunc_begin7    // >> Call Site 1 <<
	.uleb128 .Ltmp168-.Lfunc_begin7         //   Call between .Lfunc_begin7 and .Ltmp168
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp168-.Lfunc_begin7         // >> Call Site 2 <<
	.uleb128 .Ltmp169-.Ltmp168              //   Call between .Ltmp168 and .Ltmp169
	.uleb128 .Ltmp170-.Lfunc_begin7         //     jumps to .Ltmp170
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp169-.Lfunc_begin7         // >> Call Site 3 <<
	.uleb128 .Lfunc_end35-.Ltmp169          //   Call between .Ltmp169 and .Lfunc_end35
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end7:
	.p2align	2, 0x0
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"d"
	.size	.L.str, 2

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"run"
	.size	.L.str.1, 4

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"k %g q %lld "
	.size	.L.str.2, 13

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"c"
	.size	.L.str.3, 2

	.type	_ZTS5Worse,@object              // @_ZTS5Worse
	.section	.rodata._ZTS5Worse,"aG",@progbits,_ZTS5Worse,comdat
	.weak	_ZTS5Worse
_ZTS5Worse:
	.asciz	"5Worse"
	.size	_ZTS5Worse, 7

	.type	_ZTS5Fault,@object              // @_ZTS5Fault
	.section	.rodata._ZTS5Fault,"aG",@progbits,_ZTS5Fault,comdat
	.weak	_ZTS5Fault
_ZTS5Fault:
	.asciz	"5Fault"
	.size	_ZTS5Fault, 7

	.type	_ZTI5Fault,@object              // @_ZTI5Fault
	.section	.rodata._ZTI5Fault,"aG",@progbits,_ZTI5Fault,comdat
	.weak	_ZTI5Fault
	.p2align	3, 0x0
_ZTI5Fault:
	.xword	_ZTVN10__cxxabiv117__class_type_infoE+16
	.xword	_ZTS5Fault
	.size	_ZTI5Fault, 16

	.type	_ZTI5Worse,@object              // @_ZTI5Worse
	.section	.rodata._ZTI5Worse,"aG",@progbits,_ZTI5Worse,comdat
	.weak	_ZTI5Worse
	.p2align	3, 0x0
_ZTI5Worse:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTS5Worse
	.xword	_ZTI5Fault
	.size	_ZTI5Worse, 24

	.type	.L.str.4,@object                // @.str.4
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.4:
	.asciz	"fault %d\n"
	.size	.L.str.4, 10

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"climb"
	.size	.L.str.5, 6

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"B in C"
	.size	.L.str.6, 7

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"virt"
	.size	.L.str.7, 5

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"private"
	.size	.L.str.8, 8

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"ambiguous"
	.size	.L.str.9, 10

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"ptr"
	.size	.L.str.10, 4

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"cstr"
	.size	.L.str.11, 5

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"null"
	.size	.L.str.12, 5

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"long"
	.size	.L.str.13, 5

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"enum"
	.size	.L.str.14, 5

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"X"
	.size	.L.str.15, 2

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"deep"
	.size	.L.str.16, 5

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"ctor"
	.size	.L.str.17, 5

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"std"
	.size	.L.str.18, 4

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"dtor"
	.size	.L.str.19, 5

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"rethrow"
	.size	.L.str.20, 8

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"nested"
	.size	.L.str.21, 7

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"new"
	.size	.L.str.22, 4

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"cast"
	.size	.L.str.23, 5

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"typeid"
	.size	.L.str.24, 7

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"%d\n"
	.size	.L.str.25, 4

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	"oor"
	.size	.L.str.26, 4

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"eptr"
	.size	.L.str.27, 5

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"make"
	.size	.L.str.28, 5

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"inner"
	.size	.L.str.29, 6

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"outer"
	.size	.L.str.30, 6

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	"%s <- "
	.size	.L.str.31, 7

	.type	_ZTS1A,@object                  // @_ZTS1A
	.section	.rodata._ZTS1A,"aG",@progbits,_ZTS1A,comdat
	.weak	_ZTS1A
_ZTS1A:
	.asciz	"1A"
	.size	_ZTS1A, 3

	.type	_ZTI1A,@object                  // @_ZTI1A
	.section	.rodata._ZTI1A,"aG",@progbits,_ZTI1A,comdat
	.weak	_ZTI1A
	.p2align	3, 0x0
_ZTI1A:
	.xword	_ZTVN10__cxxabiv117__class_type_infoE+16
	.xword	_ZTS1A
	.size	_ZTI1A, 16

	.type	_ZTS1C,@object                  // @_ZTS1C
	.section	.rodata._ZTS1C,"aG",@progbits,_ZTS1C,comdat
	.weak	_ZTS1C
_ZTS1C:
	.asciz	"1C"
	.size	_ZTS1C, 3

	.type	_ZTS1B,@object                  // @_ZTS1B
	.section	.rodata._ZTS1B,"aG",@progbits,_ZTS1B,comdat
	.weak	_ZTS1B
_ZTS1B:
	.asciz	"1B"
	.size	_ZTS1B, 3

	.type	_ZTI1B,@object                  // @_ZTI1B
	.section	.rodata._ZTI1B,"aG",@progbits,_ZTI1B,comdat
	.weak	_ZTI1B
	.p2align	3, 0x0
_ZTI1B:
	.xword	_ZTVN10__cxxabiv117__class_type_infoE+16
	.xword	_ZTS1B
	.size	_ZTI1B, 16

	.type	_ZTI1C,@object                  // @_ZTI1C
	.section	.rodata._ZTI1C,"aG",@progbits,_ZTI1C,comdat
	.weak	_ZTI1C
	.p2align	3, 0x0
_ZTI1C:
	.xword	_ZTVN10__cxxabiv121__vmi_class_type_infoE+16
	.xword	_ZTS1C
	.word	0                               // 0x0
	.word	2                               // 0x2
	.xword	_ZTI1A
	.xword	2                               // 0x2
	.xword	_ZTI1B
	.xword	4098                            // 0x1002
	.size	_ZTI1C, 56

	.type	.L.str.33,@object               // @.str.33
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.33:
	.asciz	"copy %d\n"
	.size	.L.str.33, 9

	.type	.L.str.34,@object               // @.str.34
.L.str.34:
	.asciz	"const %d\n"
	.size	.L.str.34, 10

	.type	.L.str.35,@object               // @.str.35
.L.str.35:
	.asciz	"left %d\n"
	.size	.L.str.35, 9

	.type	.L.str.36,@object               // @.str.36
.L.str.36:
	.asciz	"[%s"
	.size	.L.str.36, 4

	.type	.L.str.37,@object               // @.str.37
.L.str.37:
	.asciz	" %s]"
	.size	.L.str.37, 5

	.type	_ZTV5Worse,@object              // @_ZTV5Worse
	.section	.rodata._ZTV5Worse,"aG",@progbits,_ZTV5Worse,comdat
	.weak	_ZTV5Worse
	.p2align	3, 0x0
_ZTV5Worse:
	.xword	0
	.xword	_ZTI5Worse
	.xword	_ZN5FaultD2Ev
	.xword	_ZN5WorseD0Ev
	.size	_ZTV5Worse, 32

	.type	_ZTV1C,@object                  // @_ZTV1C
	.section	.rodata._ZTV1C,"aG",@progbits,_ZTV1C,comdat
	.weak	_ZTV1C
	.p2align	3, 0x0
_ZTV1C:
	.xword	0
	.xword	_ZTI1C
	.xword	_ZN1CD2Ev
	.xword	_ZN1CD0Ev
	.xword	-16
	.xword	_ZTI1C
	.xword	_ZThn16_N1CD1Ev
	.xword	_ZThn16_N1CD0Ev
	.size	_ZTV1C, 64

	.type	.L.str.39,@object               // @.str.39
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.39:
	.asciz	"n"
	.size	.L.str.39, 2

	.type	.L.str.40,@object               // @.str.40
.L.str.40:
	.asciz	"%s: "
	.size	.L.str.40, 5

	.type	.L.str.41,@object               // @.str.41
.L.str.41:
	.asciz	"any"
	.size	.L.str.41, 4

	.type	.L.str.42,@object               // @.str.42
.L.str.42:
	.asciz	"std %s"
	.size	.L.str.42, 7

	.type	.L.str.43,@object               // @.str.43
.L.str.43:
	.asciz	"double %g"
	.size	.L.str.43, 10

	.type	.L.str.44,@object               // @.str.44
.L.str.44:
	.asciz	"int %d"
	.size	.L.str.44, 7

	.type	.L.str.45,@object               // @.str.45
.L.str.45:
	.asciz	"long %ld"
	.size	.L.str.45, 9

	.type	.L.str.46,@object               // @.str.46
.L.str.46:
	.asciz	"ptr %d"
	.size	.L.str.46, 7

	.type	.L.str.47,@object               // @.str.47
.L.str.47:
	.asciz	"A %d"
	.size	.L.str.47, 5

	.type	.L.str.48,@object               // @.str.48
.L.str.48:
	.asciz	"B %d"
	.size	.L.str.48, 5

	.type	.L.str.50,@object               // @.str.50
.L.str.50:
	.asciz	"t"
	.size	.L.str.50, 2

	.type	_ZTS1D,@object                  // @_ZTS1D
	.section	.rodata._ZTS1D,"aG",@progbits,_ZTS1D,comdat
	.weak	_ZTS1D
_ZTS1D:
	.asciz	"1D"
	.size	_ZTS1D, 3

	.type	_ZTS1V,@object                  // @_ZTS1V
	.section	.rodata._ZTS1V,"aG",@progbits,_ZTS1V,comdat
	.weak	_ZTS1V
_ZTS1V:
	.asciz	"1V"
	.size	_ZTS1V, 3

	.type	_ZTI1V,@object                  // @_ZTI1V
	.section	.rodata._ZTI1V,"aG",@progbits,_ZTI1V,comdat
	.weak	_ZTI1V
	.p2align	3, 0x0
_ZTI1V:
	.xword	_ZTVN10__cxxabiv121__vmi_class_type_infoE+16
	.xword	_ZTS1V
	.word	0                               // 0x0
	.word	1                               // 0x1
	.xword	_ZTI1A
	.xword	-6141                           // 0xffffffffffffe803
	.size	_ZTI1V, 40

	.type	_ZTS1W,@object                  // @_ZTS1W
	.section	.rodata._ZTS1W,"aG",@progbits,_ZTS1W,comdat
	.weak	_ZTS1W
_ZTS1W:
	.asciz	"1W"
	.size	_ZTS1W, 3

	.type	_ZTI1W,@object                  // @_ZTI1W
	.section	.rodata._ZTI1W,"aG",@progbits,_ZTI1W,comdat
	.weak	_ZTI1W
	.p2align	3, 0x0
_ZTI1W:
	.xword	_ZTVN10__cxxabiv121__vmi_class_type_infoE+16
	.xword	_ZTS1W
	.word	0                               // 0x0
	.word	1                               // 0x1
	.xword	_ZTI1A
	.xword	-6141                           // 0xffffffffffffe803
	.size	_ZTI1W, 40

	.type	_ZTI1D,@object                  // @_ZTI1D
	.section	.rodata._ZTI1D,"aG",@progbits,_ZTI1D,comdat
	.weak	_ZTI1D
	.p2align	3, 0x0
_ZTI1D:
	.xword	_ZTVN10__cxxabiv121__vmi_class_type_infoE+16
	.xword	_ZTS1D
	.word	2                               // 0x2
	.word	2                               // 0x2
	.xword	_ZTI1V
	.xword	2                               // 0x2
	.xword	_ZTI1W
	.xword	4098                            // 0x1002
	.size	_ZTI1D, 56

	.type	_ZTV1D,@object                  // @_ZTV1D
	.section	.rodata._ZTV1D,"aG",@progbits,_ZTV1D,comdat
	.weak	_ZTV1D
	.p2align	3, 0x0
_ZTV1D:
	.xword	32
	.xword	0
	.xword	_ZTI1D
	.xword	_ZN1DD1Ev
	.xword	_ZN1DD0Ev
	.xword	16
	.xword	-16
	.xword	_ZTI1D
	.xword	_ZThn16_N1DD1Ev
	.xword	_ZThn16_N1DD0Ev
	.xword	-32
	.xword	-32
	.xword	_ZTI1D
	.xword	_ZTv0_n24_N1DD1Ev
	.xword	_ZTv0_n24_N1DD0Ev
	.size	_ZTV1D, 120

	.type	_ZTS1P,@object                  // @_ZTS1P
	.section	.rodata._ZTS1P,"aG",@progbits,_ZTS1P,comdat
	.weak	_ZTS1P
_ZTS1P:
	.asciz	"1P"
	.size	_ZTS1P, 3

	.type	_ZTI1P,@object                  // @_ZTI1P
	.section	.rodata._ZTI1P,"aG",@progbits,_ZTI1P,comdat
	.weak	_ZTI1P
	.p2align	3, 0x0
_ZTI1P:
	.xword	_ZTVN10__cxxabiv121__vmi_class_type_infoE+16
	.xword	_ZTS1P
	.word	0                               // 0x0
	.word	1                               // 0x1
	.xword	_ZTI1A
	.xword	0                               // 0x0
	.size	_ZTI1P, 40

	.type	_ZTV1P,@object                  // @_ZTV1P
	.section	.rodata._ZTV1P,"aG",@progbits,_ZTV1P,comdat
	.weak	_ZTV1P
	.p2align	3, 0x0
_ZTV1P:
	.xword	0
	.xword	_ZTI1P
	.xword	_ZN1AD2Ev
	.xword	_ZN1PD0Ev
	.size	_ZTV1P, 32

	.type	_ZTS3Amb,@object                // @_ZTS3Amb
	.section	.rodata._ZTS3Amb,"aG",@progbits,_ZTS3Amb,comdat
	.weak	_ZTS3Amb
_ZTS3Amb:
	.asciz	"3Amb"
	.size	_ZTS3Amb, 5

	.type	_ZTS2AA,@object                 // @_ZTS2AA
	.section	.rodata._ZTS2AA,"aG",@progbits,_ZTS2AA,comdat
	.weak	_ZTS2AA
_ZTS2AA:
	.asciz	"2AA"
	.size	_ZTS2AA, 4

	.type	_ZTI2AA,@object                 // @_ZTI2AA
	.section	.rodata._ZTI2AA,"aG",@progbits,_ZTI2AA,comdat
	.weak	_ZTI2AA
	.p2align	3, 0x0
_ZTI2AA:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTS2AA
	.xword	_ZTI1A
	.size	_ZTI2AA, 24

	.type	_ZTS2BB,@object                 // @_ZTS2BB
	.section	.rodata._ZTS2BB,"aG",@progbits,_ZTS2BB,comdat
	.weak	_ZTS2BB
_ZTS2BB:
	.asciz	"2BB"
	.size	_ZTS2BB, 4

	.type	_ZTI2BB,@object                 // @_ZTI2BB
	.section	.rodata._ZTI2BB,"aG",@progbits,_ZTI2BB,comdat
	.weak	_ZTI2BB
	.p2align	3, 0x0
_ZTI2BB:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTS2BB
	.xword	_ZTI1A
	.size	_ZTI2BB, 24

	.type	_ZTI3Amb,@object                // @_ZTI3Amb
	.section	.rodata._ZTI3Amb,"aG",@progbits,_ZTI3Amb,comdat
	.weak	_ZTI3Amb
	.p2align	3, 0x0
_ZTI3Amb:
	.xword	_ZTVN10__cxxabiv121__vmi_class_type_infoE+16
	.xword	_ZTS3Amb
	.word	1                               // 0x1
	.word	2                               // 0x2
	.xword	_ZTI2AA
	.xword	2                               // 0x2
	.xword	_ZTI2BB
	.xword	4098                            // 0x1002
	.size	_ZTI3Amb, 56

	.type	_ZTV3Amb,@object                // @_ZTV3Amb
	.section	.rodata._ZTV3Amb,"aG",@progbits,_ZTV3Amb,comdat
	.weak	_ZTV3Amb
	.p2align	3, 0x0
_ZTV3Amb:
	.xword	0
	.xword	_ZTI3Amb
	.xword	_ZN3AmbD2Ev
	.xword	_ZN3AmbD0Ev
	.xword	-16
	.xword	_ZTI3Amb
	.xword	_ZThn16_N3AmbD1Ev
	.xword	_ZThn16_N3AmbD0Ev
	.size	_ZTV3Amb, 64

	.type	_ZTSP1C,@object                 // @_ZTSP1C
	.section	.rodata._ZTSP1C,"aG",@progbits,_ZTSP1C,comdat
	.weak	_ZTSP1C
_ZTSP1C:
	.asciz	"P1C"
	.size	_ZTSP1C, 4

	.type	_ZTIP1C,@object                 // @_ZTIP1C
	.section	.rodata._ZTIP1C,"aG",@progbits,_ZTIP1C,comdat
	.weak	_ZTIP1C
	.p2align	3, 0x0
_ZTIP1C:
	.xword	_ZTVN10__cxxabiv119__pointer_type_infoE+16
	.xword	_ZTSP1C
	.word	0                               // 0x0
	.zero	4
	.xword	_ZTI1C
	.size	_ZTIP1C, 32

	.type	.L.str.51,@object               // @.str.51
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.51:
	.asciz	"hi"
	.size	.L.str.51, 3

	.type	_ZTS1E,@object                  // @_ZTS1E
	.section	.rodata._ZTS1E,"aG",@progbits,_ZTS1E,comdat
	.weak	_ZTS1E
_ZTS1E:
	.asciz	"1E"
	.size	_ZTS1E, 3

	.type	_ZTI1E,@object                  // @_ZTI1E
	.section	.rodata._ZTI1E,"aG",@progbits,_ZTI1E,comdat
	.weak	_ZTI1E
	.p2align	3, 0x0
_ZTI1E:
	.xword	_ZTVN10__cxxabiv116__enum_type_infoE+16
	.xword	_ZTS1E
	.size	_ZTI1E, 16

	.type	_ZTS1X,@object                  // @_ZTS1X
	.section	.rodata._ZTS1X,"aG",@progbits,_ZTS1X,comdat
	.weak	_ZTS1X
_ZTS1X:
	.asciz	"1X"
	.size	_ZTS1X, 3

	.type	_ZTI1X,@object                  // @_ZTI1X
	.section	.rodata._ZTI1X,"aG",@progbits,_ZTI1X,comdat
	.weak	_ZTI1X
	.p2align	3, 0x0
_ZTI1X:
	.xword	_ZTVN10__cxxabiv117__class_type_infoE+16
	.xword	_ZTS1X
	.size	_ZTI1X, 16

	.type	.L.str.52,@object               // @.str.52
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.52:
	.asciz	"a"
	.size	.L.str.52, 2

	.type	.L.str.53,@object               // @.str.53
.L.str.53:
	.asciz	"b"
	.size	.L.str.53, 2

	.type	.L.str.54,@object               // @.str.54
.L.str.54:
	.asciz	"(un %d)"
	.size	.L.str.54, 8

	.type	.L.str.55,@object               // @.str.55
.L.str.55:
	.asciz	"in%d"
	.size	.L.str.55, 5

	.type	.L.str.56,@object               // @.str.56
.L.str.56:
	.asciz	"r"
	.size	.L.str.56, 2

	.type	.L.str.57,@object               // @.str.57
.L.str.57:
	.asciz	"%d "
	.size	.L.str.57, 4

	.type	.L.str.58,@object               // @.str.58
.L.str.58:
	.asciz	"%s "
	.size	.L.str.58, 4

	.type	_ZTSSt17_Nested_exceptionISt13runtime_errorE,@object // @_ZTSSt17_Nested_exceptionISt13runtime_errorE
	.section	.rodata._ZTSSt17_Nested_exceptionISt13runtime_errorE,"aG",@progbits,_ZTSSt17_Nested_exceptionISt13runtime_errorE,comdat
	.weak	_ZTSSt17_Nested_exceptionISt13runtime_errorE
_ZTSSt17_Nested_exceptionISt13runtime_errorE:
	.asciz	"St17_Nested_exceptionISt13runtime_errorE"
	.size	_ZTSSt17_Nested_exceptionISt13runtime_errorE, 41

	.type	_ZTISt17_Nested_exceptionISt13runtime_errorE,@object // @_ZTISt17_Nested_exceptionISt13runtime_errorE
	.section	.rodata._ZTISt17_Nested_exceptionISt13runtime_errorE,"aG",@progbits,_ZTISt17_Nested_exceptionISt13runtime_errorE,comdat
	.weak	_ZTISt17_Nested_exceptionISt13runtime_errorE
	.p2align	3, 0x0
_ZTISt17_Nested_exceptionISt13runtime_errorE:
	.xword	_ZTVN10__cxxabiv121__vmi_class_type_infoE+16
	.xword	_ZTSSt17_Nested_exceptionISt13runtime_errorE
	.word	0                               // 0x0
	.word	2                               // 0x2
	.xword	_ZTISt13runtime_error
	.xword	2                               // 0x2
	.xword	_ZTISt16nested_exception
	.xword	4098                            // 0x1002
	.size	_ZTISt17_Nested_exceptionISt13runtime_errorE, 56

	.type	_ZTVSt17_Nested_exceptionISt13runtime_errorE,@object // @_ZTVSt17_Nested_exceptionISt13runtime_errorE
	.section	.rodata._ZTVSt17_Nested_exceptionISt13runtime_errorE,"aG",@progbits,_ZTVSt17_Nested_exceptionISt13runtime_errorE,comdat
	.weak	_ZTVSt17_Nested_exceptionISt13runtime_errorE
	.p2align	3, 0x0
_ZTVSt17_Nested_exceptionISt13runtime_errorE:
	.xword	0
	.xword	_ZTISt17_Nested_exceptionISt13runtime_errorE
	.xword	_ZNSt17_Nested_exceptionISt13runtime_errorED2Ev
	.xword	_ZNSt17_Nested_exceptionISt13runtime_errorED0Ev
	.xword	_ZNKSt13runtime_error4whatEv
	.xword	-16
	.xword	_ZTISt17_Nested_exceptionISt13runtime_errorE
	.xword	_ZThn16_NSt17_Nested_exceptionISt13runtime_errorED1Ev
	.xword	_ZThn16_NSt17_Nested_exceptionISt13runtime_errorED0Ev
	.size	_ZTVSt17_Nested_exceptionISt13runtime_errorE, 72

	.type	.Lstr,@object                   // @str
	.section	.rodata.str1.1,"aMS",@progbits,1
.Lstr:
	.asciz	"bye"
	.size	.Lstr, 4

	.data
	.p2align	3, 0x0
.L_ZTI1A.DW.stub:
	.xword	_ZTI1A
.L_ZTI1B.DW.stub:
	.xword	_ZTI1B
.L_ZTI5Fault.DW.stub:
	.xword	_ZTI5Fault
.L_ZTIPKi.DW.stub:
	.xword	_ZTIPKi
.L_ZTIPKv.DW.stub:
	.xword	_ZTIPKv
.L_ZTISt9bad_alloc.DW.stub:
	.xword	_ZTISt9bad_alloc
.L_ZTISt9exception.DW.stub:
	.xword	_ZTISt9exception
.L_ZTId.DW.stub:
	.xword	_ZTId
.L_ZTIi.DW.stub:
	.xword	_ZTIi
.L_ZTIl.DW.stub:
	.xword	_ZTIl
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
	.addrsig_sym _ZZ4mainEN4$_228__invokeEv
	.addrsig_sym _ZNSt15__exception_ptr12__dest_thunkIiEEvPv
	.addrsig_sym _Unwind_Resume
	.addrsig_sym _ZTIi
	.addrsig_sym _ZTISt13runtime_error
	.addrsig_sym _ZTVN10__cxxabiv120__si_class_type_infoE
	.addrsig_sym _ZTS5Worse
	.addrsig_sym _ZTVN10__cxxabiv117__class_type_infoE
	.addrsig_sym _ZTS5Fault
	.addrsig_sym _ZTI5Fault
	.addrsig_sym _ZTI5Worse
	.addrsig_sym _ZTISt12out_of_range
	.addrsig_sym _ZTISt9exception
	.addrsig_sym _ZTISt11logic_error
	.addrsig_sym _ZTS1A
	.addrsig_sym _ZTI1A
	.addrsig_sym _ZTVN10__cxxabiv121__vmi_class_type_infoE
	.addrsig_sym _ZTS1C
	.addrsig_sym _ZTS1B
	.addrsig_sym _ZTI1B
	.addrsig_sym _ZTI1C
	.addrsig_sym _ZTIPKi
	.addrsig_sym _ZTIPi
	.addrsig_sym _ZTIPKv
	.addrsig_sym _ZTIl
	.addrsig_sym _ZTId
	.addrsig_sym _ZTS1D
	.addrsig_sym _ZTS1V
	.addrsig_sym _ZTI1V
	.addrsig_sym _ZTS1W
	.addrsig_sym _ZTI1W
	.addrsig_sym _ZTI1D
	.addrsig_sym _ZTS1P
	.addrsig_sym _ZTI1P
	.addrsig_sym _ZTS3Amb
	.addrsig_sym _ZTS2AA
	.addrsig_sym _ZTI2AA
	.addrsig_sym _ZTS2BB
	.addrsig_sym _ZTI2BB
	.addrsig_sym _ZTI3Amb
	.addrsig_sym _ZTVN10__cxxabiv119__pointer_type_infoE
	.addrsig_sym _ZTSP1C
	.addrsig_sym _ZTIP1C
	.addrsig_sym _ZTIPKc
	.addrsig_sym _ZTIDn
	.addrsig_sym _ZTVN10__cxxabiv116__enum_type_infoE
	.addrsig_sym _ZTS1E
	.addrsig_sym _ZTI1E
	.addrsig_sym _ZTS1X
	.addrsig_sym _ZTI1X
	.addrsig_sym _ZTISt9bad_alloc
	.addrsig_sym _ZTSSt17_Nested_exceptionISt13runtime_errorE
	.addrsig_sym _ZTISt16nested_exception
	.addrsig_sym _ZTISt17_Nested_exceptionISt13runtime_errorE

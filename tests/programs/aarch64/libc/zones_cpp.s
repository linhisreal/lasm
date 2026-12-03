	.text
	.file	"zones_cpp.cpp"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
.Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception0
// %bb.0:
	sub	sp, sp, #192
	.cfi_def_cfa_offset 192
	stp	x29, x30, [sp, #96]             // 16-byte Folded Spill
	str	x27, [sp, #112]                 // 8-byte Folded Spill
	stp	x26, x25, [sp, #128]            // 16-byte Folded Spill
	stp	x24, x23, [sp, #144]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #160]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #176]            // 16-byte Folded Spill
	add	x29, sp, #96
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
	.cfi_remember_state
	mov	x8, sp
	add	x9, sp, #32
	mov	x24, xzr
	adrp	x26, .Lconstinit
	add	x26, x26, :lo12:.Lconstinit
	add	x25, x8, #16
	add	x27, x9, #48
	adrp	x19, .L.str.24
	add	x19, x19, :lo12:.L.str.24
	b	.LBB0_2
.LBB0_1:                                //   in Loop: Header=BB0_2 Depth=1
	add	x24, x24, #8
	cmp	x24, #56
	b.eq	.LBB0_17
.LBB0_2:                                // =>This Inner Loop Header: Depth=1
	ldr	x20, [x26, x24]
	mov	x0, x20
	bl	strlen
	mov	x1, x20
	bl	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE
	ldp	x22, x21, [x0]
	str	x25, [sp]
	cmp	x22, #0
	ccmp	x21, #0, #4, eq
	b.ne	.LBB0_33
// %bb.3:                               //   in Loop: Header=BB0_2 Depth=1
	mov	x20, x0
	cmp	x21, #16
	mov	x23, x25
	b.lo	.LBB0_8
// %bb.4:                               //   in Loop: Header=BB0_2 Depth=1
	tbnz	x21, #63, .LBB0_35
// %bb.5:                               //   in Loop: Header=BB0_2 Depth=1
	adds	x0, x21, #1
	b.mi	.LBB0_30
// %bb.6:                               //   in Loop: Header=BB0_2 Depth=1
.Ltmp0:
	bl	_Znwm
.Ltmp1:
// %bb.7:                               //   in Loop: Header=BB0_2 Depth=1
	mov	x23, x0
	str	x0, [sp]
	str	x21, [sp, #16]
.LBB0_8:                                //   in Loop: Header=BB0_2 Depth=1
	cbz	x21, .LBB0_12
// %bb.9:                               //   in Loop: Header=BB0_2 Depth=1
	cmp	x21, #1
	b.ne	.LBB0_11
// %bb.10:                              //   in Loop: Header=BB0_2 Depth=1
	ldrb	w8, [x22]
	strb	w8, [x23]
	b	.LBB0_12
.LBB0_11:                               //   in Loop: Header=BB0_2 Depth=1
	mov	x0, x23
	mov	x1, x22
	mov	x2, x21
	bl	memcpy
.LBB0_12:                               //   in Loop: Header=BB0_2 Depth=1
	str	x21, [sp, #8]
	strb	wzr, [x23, x21]
	ldr	x21, [sp]
.Ltmp3:
	mov	w1, #36544                      // =0x8ec0
	add	x8, sp, #32
	mov	x0, x20
	movk	w1, #26246, lsl #16
	bl	_ZNKSt6chrono9time_zone15_M_get_sys_infoENS_10time_pointINS_3_V212system_clockENS_8durationIlSt5ratioILl1ELl1EEEEEE
.Ltmp4:
// %bb.13:                              //   in Loop: Header=BB0_2 Depth=1
	ldp	x2, x3, [sp, #32]
	mov	x0, x19
	ldr	w4, [sp, #48]
	ldr	w5, [sp, #56]
	mov	x1, x21
	ldr	x6, [sp, #64]
	bl	printf
	ldr	x0, [sp, #64]
	cmp	x0, x27
	b.eq	.LBB0_15
// %bb.14:                              //   in Loop: Header=BB0_2 Depth=1
	bl	_ZdlPv
.LBB0_15:                               //   in Loop: Header=BB0_2 Depth=1
	ldr	x0, [sp]
	cmp	x0, x25
	b.eq	.LBB0_1
// %bb.16:                              //   in Loop: Header=BB0_2 Depth=1
	bl	_ZdlPv
	b	.LBB0_1
.LBB0_17:
	adrp	x1, .L.str.8
	add	x1, x1, :lo12:.L.str.8
	mov	w0, #12                         // =0xc
	bl	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE
	mov	x1, #-47360                     // =0xffffffffffff4700
	add	x8, sp, #32
	add	x19, sp, #32
	movk	x1, #38570, lsl #16
	bl	_ZNKSt6chrono9time_zone15_M_get_sys_infoENS_10time_pointINS_3_V212system_clockENS_8durationIlSt5ratioILl1ELl1EEEEEE
	ldp	x2, x3, [sp, #32]
	adrp	x0, .L.str.24
	add	x0, x0, :lo12:.L.str.24
	ldr	w4, [sp, #48]
	ldr	w5, [sp, #56]
	ldr	x6, [sp, #64]
	adrp	x1, .L.str.7
	add	x1, x1, :lo12:.L.str.7
	bl	printf
	ldr	x0, [sp, #64]
	add	x19, x19, #48
	cmp	x0, x19
	b.eq	.LBB0_19
// %bb.18:
	bl	_ZdlPv
.LBB0_19:
	adrp	x1, .L.str.10
	add	x1, x1, :lo12:.L.str.10
	mov	w0, #12                         // =0xc
	bl	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE
	mov	w1, #24512                      // =0x5fc0
	add	x8, sp, #32
	movk	w1, #6658, lsl #16
	bl	_ZNKSt6chrono9time_zone15_M_get_sys_infoENS_10time_pointINS_3_V212system_clockENS_8durationIlSt5ratioILl1ELl1EEEEEE
	ldp	x2, x3, [sp, #32]
	adrp	x0, .L.str.24
	add	x0, x0, :lo12:.L.str.24
	ldr	w4, [sp, #48]
	ldr	w5, [sp, #56]
	ldr	x6, [sp, #64]
	adrp	x1, .L.str.9
	add	x1, x1, :lo12:.L.str.9
	bl	printf
	ldr	x0, [sp, #64]
	cmp	x0, x19
	b.eq	.LBB0_21
// %bb.20:
	bl	_ZdlPv
.LBB0_21:
	adrp	x1, .L.str.12
	add	x1, x1, :lo12:.L.str.12
	mov	w0, #30                         // =0x1e
	bl	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE
	mov	w1, #50864                      // =0xc6b0
	add	x8, sp, #32
	add	x19, sp, #32
	movk	w1, #14326, lsl #16
	bl	_ZNKSt6chrono9time_zone15_M_get_sys_infoENS_10time_pointINS_3_V212system_clockENS_8durationIlSt5ratioILl1ELl1EEEEEE
	ldp	x2, x3, [sp, #32]
	adrp	x0, .L.str.24
	add	x0, x0, :lo12:.L.str.24
	ldr	w4, [sp, #48]
	ldr	w5, [sp, #56]
	ldr	x6, [sp, #64]
	adrp	x1, .L.str.11
	add	x1, x1, :lo12:.L.str.11
	bl	printf
	ldr	x0, [sp, #64]
	add	x19, x19, #48
	cmp	x0, x19
	b.eq	.LBB0_23
// %bb.22:
	bl	_ZdlPv
.LBB0_23:
	adrp	x1, .L.str.1
	add	x1, x1, :lo12:.L.str.1
	mov	w0, #13                         // =0xd
	bl	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE
	mov	x1, #-24448                     // =0xffffffffffffa080
	add	x8, sp, #32
	movk	x1, #7753, lsl #16
	bl	_ZNKSt6chrono9time_zone15_M_get_sys_infoENS_10time_pointINS_3_V212system_clockENS_8durationIlSt5ratioILl1ELl1EEEEEE
	ldp	x2, x3, [sp, #32]
	adrp	x0, .L.str.24
	add	x0, x0, :lo12:.L.str.24
	ldr	w4, [sp, #48]
	ldr	w5, [sp, #56]
	ldr	x6, [sp, #64]
	adrp	x1, .L.str.13
	add	x1, x1, :lo12:.L.str.13
	bl	printf
	ldr	x0, [sp, #64]
	cmp	x0, x19
	b.eq	.LBB0_25
// %bb.24:
	bl	_ZdlPv
.LBB0_25:
	adrp	x19, .L.str
	add	x19, x19, :lo12:.L.str
	mov	w1, #6952                       // =0x1b28
	mov	x0, x19
	movk	w1, #26093, lsl #16
	bl	_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIlSt5ratioILl1ELl1EEEEEE
	mov	w1, #53784                      // =0xd218
	mov	x0, x19
	movk	w1, #26406, lsl #16
	bl	_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIlSt5ratioILl1ELl1EEEEEE
	mov	w1, #25728                      // =0x6480
	adrp	x0, .L.str.14
	add	x0, x0, :lo12:.L.str.14
	movk	w1, #26202, lsl #16
	bl	_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIlSt5ratioILl1ELl1EEEEEE
.Ltmp6:
	adrp	x1, .L.str.15
	add	x1, x1, :lo12:.L.str.15
	mov	w0, #12                         // =0xc
	bl	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE
.Ltmp7:
.LBB0_26:
	bl	_ZNSt6chrono8get_tzdbEv
	ldp	x9, x8, [x0, #80]
	mov	x19, x0
	sub	x9, x8, x9
	ldur	x2, [x8, #-8]
	lsr	x1, x9, #3
	tbnz	x2, #63, .LBB0_32
.LBB0_27:
	mov	w21, #36544                     // =0x8ec0
	adrp	x0, .L.str.16
	add	x0, x0, :lo12:.L.str.16
	movk	w21, #26246, lsl #16
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ldp	x9, x8, [x19, #32]
	sub	x8, x8, x9
	mov	x9, #-3689348814741910324       // =0xcccccccccccccccc
	asr	x8, x8, #3
	movk	x9, #52429
	mul	x8, x8, x9
	adrp	x9, .L.str.19
	add	x9, x9, :lo12:.L.str.19
	cmp	x8, #300
	adrp	x8, .L.str.18
	add	x8, x8, :lo12:.L.str.18
	csel	x20, x8, x9, hi
	bl	_ZNSt6chrono13get_tzdb_listEv
	bl	_ZNKSt6chrono9tzdb_list5frontEv
	adrp	x8, .L.str.21
	add	x8, x8, :lo12:.L.str.21
	cmp	x19, x0
	adrp	x9, .L.str.20
	add	x9, x9, :lo12:.L.str.20
	adrp	x0, .L.str.17
	add	x0, x0, :lo12:.L.str.17
	csel	x2, x9, x8, eq
	mov	x1, x20
	bl	printf
	adrp	x1, .L.str.22
	add	x1, x1, :lo12:.L.str.22
	mov	w0, #10                         // =0xa
	bl	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE
	mov	w1, #36544                      // =0x8ec0
	add	x8, sp, #32
	add	x19, sp, #32
	movk	w1, #26246, lsl #16
	bl	_ZNKSt6chrono9time_zone15_M_get_sys_infoENS_10time_pointINS_3_V212system_clockENS_8durationIlSt5ratioILl1ELl1EEEEEE
	ldr	x0, [sp, #64]
	add	x8, x19, #48
	ldr	x19, [sp, #48]
	cmp	x0, x8
	b.eq	.LBB0_29
// %bb.28:
	bl	_ZdlPv
.LBB0_29:
	adrp	x0, .L.str.23
	add	x0, x0, :lo12:.L.str.23
	add	x1, x19, x21
	bl	printf
	mov	w0, wzr
	.cfi_def_cfa wsp, 192
	ldp	x20, x19, [sp, #176]            // 16-byte Folded Reload
	ldr	x27, [sp, #112]                 // 8-byte Folded Reload
	ldp	x22, x21, [sp, #160]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #144]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #128]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #96]             // 16-byte Folded Reload
	add	sp, sp, #192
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
.LBB0_30:
	.cfi_restore_state
.Ltmp9:
	bl	_ZSt17__throw_bad_allocv
.Ltmp10:
// %bb.31:
.LBB0_32:
	neg	x2, x2
	b	.LBB0_27
.LBB0_33:
.Ltmp13:
	adrp	x0, .L.str.25
	add	x0, x0, :lo12:.L.str.25
	bl	_ZSt19__throw_logic_errorPKc
.Ltmp14:
// %bb.34:
.LBB0_35:
.Ltmp11:
	adrp	x0, .L.str.26
	add	x0, x0, :lo12:.L.str.26
	bl	_ZSt20__throw_length_errorPKc
.Ltmp12:
// %bb.36:
.LBB0_37:
.Ltmp8:
	cmp	w1, #1
	b.ne	.LBB0_40
// %bb.38:
	bl	__cxa_begin_catch
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	bl	puts
	bl	__cxa_end_catch
	b	.LBB0_26
.LBB0_39:
.Ltmp2:
.LBB0_40:
	bl	_Unwind_Resume
.LBB0_41:
.Ltmp5:
	ldr	x8, [sp]
	mov	x19, x0
	cmp	x8, x25
	b.eq	.LBB0_43
// %bb.42:
	mov	x0, x8
	bl	_ZdlPv
.LBB0_43:
	mov	x0, x19
	bl	_Unwind_Resume
.LBB0_44:
.Ltmp15:
	bl	_Unwind_Resume
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table0:
.Lexception0:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase0-.Lttbaseref0
.Lttbaseref0:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end0-.Lcst_begin0
.Lcst_begin0:
	.uleb128 .Lfunc_begin0-.Lfunc_begin0    // >> Call Site 1 <<
	.uleb128 .Ltmp0-.Lfunc_begin0           //   Call between .Lfunc_begin0 and .Ltmp0
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp0-.Lfunc_begin0           // >> Call Site 2 <<
	.uleb128 .Ltmp1-.Ltmp0                  //   Call between .Ltmp0 and .Ltmp1
	.uleb128 .Ltmp2-.Lfunc_begin0           //     jumps to .Ltmp2
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp1-.Lfunc_begin0           // >> Call Site 3 <<
	.uleb128 .Ltmp3-.Ltmp1                  //   Call between .Ltmp1 and .Ltmp3
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp3-.Lfunc_begin0           // >> Call Site 4 <<
	.uleb128 .Ltmp4-.Ltmp3                  //   Call between .Ltmp3 and .Ltmp4
	.uleb128 .Ltmp5-.Lfunc_begin0           //     jumps to .Ltmp5
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp4-.Lfunc_begin0           // >> Call Site 5 <<
	.uleb128 .Ltmp6-.Ltmp4                  //   Call between .Ltmp4 and .Ltmp6
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp6-.Lfunc_begin0           // >> Call Site 6 <<
	.uleb128 .Ltmp7-.Ltmp6                  //   Call between .Ltmp6 and .Ltmp7
	.uleb128 .Ltmp8-.Lfunc_begin0           //     jumps to .Ltmp8
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp7-.Lfunc_begin0           // >> Call Site 7 <<
	.uleb128 .Ltmp9-.Ltmp7                  //   Call between .Ltmp7 and .Ltmp9
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp9-.Lfunc_begin0           // >> Call Site 8 <<
	.uleb128 .Ltmp12-.Ltmp9                 //   Call between .Ltmp9 and .Ltmp12
	.uleb128 .Ltmp15-.Lfunc_begin0          //     jumps to .Ltmp15
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp12-.Lfunc_begin0          // >> Call Site 9 <<
	.uleb128 .Lfunc_end0-.Ltmp12            //   Call between .Ltmp12 and .Lfunc_end0
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end0:
	.byte	0                               // >> Action Record 1 <<
                                        //   Cleanup
	.byte	0                               //   No further actions
	.byte	1                               // >> Action Record 2 <<
                                        //   Catch TypeInfo 1
	.byte	125                             //   Continue to action 1
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
.Ltmp22:                                // TypeInfo 1
	.xword	.L_ZTISt13runtime_error.DW.stub-.Ltmp22
.Lttbase0:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIlSt5ratioILl1ELl1EEEEEE
	.type	_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIlSt5ratioILl1ELl1EEEEEE,@function
_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIlSt5ratioILl1ELl1EEEEEE: // @_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIlSt5ratioILl1ELl1EEEEEE
.Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception1
// %bb.0:
	sub	sp, sp, #320
	.cfi_def_cfa_offset 320
	stp	x29, x30, [sp, #272]            // 16-byte Folded Spill
	stp	x28, x21, [sp, #288]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #304]            // 16-byte Folded Spill
	add	x29, sp, #272
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w28, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	.cfi_remember_state
	mov	x19, x1
	mov	x21, x0
	bl	strlen
	mov	x1, x21
	bl	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE
	mov	x8, sp
	mov	x1, x19
	mov	x20, x0
	bl	_ZNKSt6chrono9time_zone17_M_get_local_infoENS_10time_pointINS_7local_tENS_8durationIlSt5ratioILl1ELl1EEEEEE
	ldr	w8, [sp]
	adrp	x9, .L.str.30
	add	x9, x9, :lo12:.L.str.30
	adrp	x10, .L.str.29
	add	x10, x10, :lo12:.L.str.29
	adrp	x0, .L.str.27
	add	x0, x0, :lo12:.L.str.27
	cmp	w8, #2
	mov	x1, x21
	csel	x9, x10, x9, eq
	cmp	w8, #0
	adrp	x8, .L.str.28
	add	x8, x8, :lo12:.L.str.28
	mov	x2, x19
	csel	x3, x8, x9, eq
	bl	printf
	ldp	x2, x3, [sp, #8]
	adrp	x0, .L.str.24
	add	x0, x0, :lo12:.L.str.24
	ldr	w4, [sp, #24]
	ldr	w5, [sp, #32]
	ldr	x6, [sp, #40]
	adrp	x1, .L.str.31
	add	x1, x1, :lo12:.L.str.31
	bl	printf
	ldr	w8, [sp]
	cbz	w8, .LBB1_2
// %bb.1:
	ldp	x2, x3, [sp, #72]
	adrp	x0, .L.str.24
	add	x0, x0, :lo12:.L.str.24
	ldr	w4, [sp, #88]
	ldr	w5, [sp, #96]
	ldr	x6, [sp, #104]
	adrp	x1, .L.str.32
	add	x1, x1, :lo12:.L.str.32
	bl	printf
.LBB1_2:
.Ltmp16:
	add	x8, sp, #136
	mov	x0, x20
	mov	x1, x19
	add	x21, sp, #136
	bl	_ZNKSt6chrono9time_zone17_M_get_local_infoENS_10time_pointINS_7local_tENS_8durationIlSt5ratioILl1ELl1EEEEEE
.Ltmp17:
// %bb.3:
	ldp	x10, x9, [sp, #152]
	ldr	w8, [sp, #136]
	ldr	x0, [sp, #240]
	cmp	w8, #1
	add	x8, x21, #120
	sub	x9, x19, x9
	csel	x21, x10, x9, eq
	cmp	x0, x8
	b.eq	.LBB1_5
// %bb.4:
	bl	_ZdlPv
.LBB1_5:
	ldr	x0, [sp, #176]
	add	x8, sp, #136
	add	x8, x8, #56
	cmp	x0, x8
	b.eq	.LBB1_7
// %bb.6:
	bl	_ZdlPv
.LBB1_7:
.Ltmp19:
	add	x8, sp, #136
	mov	x0, x20
	mov	x1, x19
	bl	_ZNKSt6chrono9time_zone17_M_get_local_infoENS_10time_pointINS_7local_tENS_8durationIlSt5ratioILl1ELl1EEEEEE
.Ltmp20:
// %bb.8:
	ldr	w8, [sp, #136]
	cmp	w8, #2
	b.eq	.LBB1_11
// %bb.9:
	cmp	w8, #1
	b.ne	.LBB1_12
// %bb.10:
	ldr	x19, [sp, #152]
	b	.LBB1_14
.LBB1_11:
	ldr	x8, [sp, #224]
	b	.LBB1_13
.LBB1_12:
	ldr	x8, [sp, #160]
.LBB1_13:
	sub	x19, x19, x8
.LBB1_14:
	ldr	x0, [sp, #240]
	add	x20, sp, #136
	add	x8, x20, #120
	cmp	x0, x8
	b.eq	.LBB1_16
// %bb.15:
	bl	_ZdlPv
.LBB1_16:
	ldr	x0, [sp, #176]
	add	x8, x20, #56
	cmp	x0, x8
	b.eq	.LBB1_18
// %bb.17:
	bl	_ZdlPv
.LBB1_18:
	adrp	x0, .L.str.33
	add	x0, x0, :lo12:.L.str.33
	mov	x1, x21
	mov	x2, x19
	bl	printf
	ldr	x0, [sp, #104]
	mov	x19, sp
	add	x8, x19, #120
	cmp	x0, x8
	b.eq	.LBB1_20
// %bb.19:
	bl	_ZdlPv
.LBB1_20:
	ldr	x0, [sp, #40]
	add	x8, x19, #56
	cmp	x0, x8
	b.eq	.LBB1_22
// %bb.21:
	bl	_ZdlPv
.LBB1_22:
	.cfi_def_cfa wsp, 320
	ldp	x20, x19, [sp, #304]            // 16-byte Folded Reload
	ldp	x28, x21, [sp, #288]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #272]            // 16-byte Folded Reload
	add	sp, sp, #320
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w28
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB1_23:
	.cfi_restore_state
.Ltmp21:
	b	.LBB1_25
.LBB1_24:
.Ltmp18:
.LBB1_25:
	mov	x19, x0
	mov	x0, sp
	bl	_ZNSt6chrono10local_infoD2Ev
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end1:
	.size	_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIlSt5ratioILl1ELl1EEEEEE, .Lfunc_end1-_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIlSt5ratioILl1ELl1EEEEEE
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
	.uleb128 .Ltmp16-.Lfunc_begin1          //   Call between .Lfunc_begin1 and .Ltmp16
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp16-.Lfunc_begin1          // >> Call Site 2 <<
	.uleb128 .Ltmp17-.Ltmp16                //   Call between .Ltmp16 and .Ltmp17
	.uleb128 .Ltmp18-.Lfunc_begin1          //     jumps to .Ltmp18
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp19-.Lfunc_begin1          // >> Call Site 3 <<
	.uleb128 .Ltmp20-.Ltmp19                //   Call between .Ltmp19 and .Ltmp20
	.uleb128 .Ltmp21-.Lfunc_begin1          //     jumps to .Ltmp21
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp20-.Lfunc_begin1          // >> Call Site 4 <<
	.uleb128 .Lfunc_end1-.Ltmp20            //   Call between .Ltmp20 and .Lfunc_end1
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end1:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt6chrono10local_infoD2Ev,"axG",@progbits,_ZNSt6chrono10local_infoD2Ev,comdat
	.weak	_ZNSt6chrono10local_infoD2Ev    // -- Begin function _ZNSt6chrono10local_infoD2Ev
	.p2align	2
	.type	_ZNSt6chrono10local_infoD2Ev,@function
_ZNSt6chrono10local_infoD2Ev:           // @_ZNSt6chrono10local_infoD2Ev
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
	mov	x19, x0
	ldr	x0, [x0, #104]
	add	x8, x19, #120
	cmp	x0, x8
	b.eq	.LBB2_2
// %bb.1:
	bl	_ZdlPv
.LBB2_2:
	ldr	x0, [x19, #40]
	add	x8, x19, #56
	cmp	x0, x8
	b.eq	.LBB2_4
// %bb.3:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.LBB2_4:
	.cfi_restore_state
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end2:
	.size	_ZNSt6chrono10local_infoD2Ev, .Lfunc_end2-_ZNSt6chrono10local_infoD2Ev
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"America/New_York"
	.size	.L.str, 17

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"Europe/London"
	.size	.L.str.1, 14

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"Asia/Kolkata"
	.size	.L.str.2, 13

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"Australia/Lord_Howe"
	.size	.L.str.3, 20

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"Etc/UTC"
	.size	.L.str.4, 8

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"Asia/Ho_Chi_Minh"
	.size	.L.str.5, 17

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"US/Pacific"
	.size	.L.str.6, 11

	.type	.Lconstinit,@object             // @constinit
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.Lconstinit:
	.xword	.L.str
	.xword	.L.str.1
	.xword	.L.str.2
	.xword	.L.str.3
	.xword	.L.str.4
	.xword	.L.str.5
	.xword	.L.str.6
	.size	.Lconstinit, 56

	.type	.L.str.7,@object                // @.str.7
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.7:
	.asciz	"Accra 1914"
	.size	.L.str.7, 11

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"Africa/Accra"
	.size	.L.str.8, 13

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"Adak 1983"
	.size	.L.str.9, 10

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"America/Adak"
	.size	.L.str.10, 13

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"Buenos Aires 1999"
	.size	.L.str.11, 18

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"America/Argentina/Buenos_Aires"
	.size	.L.str.12, 31

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"London 1850"
	.size	.L.str.13, 12

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"Europe/Paris"
	.size	.L.str.14, 13

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"Mars/Olympus"
	.size	.L.str.15, 13

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"%d leap seconds, the last on %lld\n"
	.size	.L.str.16, 35

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"%s, %s\n"
	.size	.L.str.17, 8

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"many zones"
	.size	.L.str.18, 11

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"few zones"
	.size	.L.str.19, 10

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"one list"
	.size	.L.str.20, 9

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"two lists"
	.size	.L.str.21, 10

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"Asia/Tokyo"
	.size	.L.str.22, 11

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"Tokyo %lld\n"
	.size	.L.str.23, 12

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"%s: %lld to %lld, %d s, saving %d min, %s\n"
	.size	.L.str.24, 43

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"basic_string: construction from null is not valid"
	.size	.L.str.25, 50

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	"basic_string::_M_create"
	.size	.L.str.26, 24

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"%s %lld is %s\n"
	.size	.L.str.27, 15

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"unique"
	.size	.L.str.28, 7

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"ambiguous"
	.size	.L.str.29, 10

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"skipped"
	.size	.L.str.30, 8

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	" first"
	.size	.L.str.31, 7

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	" second"
	.size	.L.str.32, 8

	.type	.L.str.33,@object               // @.str.33
.L.str.33:
	.asciz	" earliest %lld, latest %lld\n"
	.size	.L.str.33, 29

	.section	".linker-options","e",@llvm_linker_options
	.data
	.p2align	3, 0x0
.L_ZTISt13runtime_error.DW.stub:
	.xword	_ZTISt13runtime_error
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
	.addrsig_sym _ZTISt13runtime_error

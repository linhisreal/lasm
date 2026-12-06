	.text
	.file	"older_strings.cpp"
                                        // Start of file scope inline assembly
	.globl	_ZSt21ios_base_library_initv

                                        // End of file scope inline assembly
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
.Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception0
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
	sub	sp, sp, #1648
.Ltmp0:
	mov	w0, #28                         // =0x1c
	bl	_Znwm
.Ltmp1:
// %bb.1:
	adrp	x22, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x22, x22, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	mov	w9, #3                          // =0x3
	mov	w10, #30840                     // =0x7878
	mov	x8, x0
	cmp	x0, x22
	str	wzr, [x0, #16]
	str	x9, [x0, #8]
	strh	w10, [x8, #24]!
	strb	w10, [x0, #26]
	b.ne	.LBB0_55
// %bb.2:
	stur	x8, [x29, #-8]
	ldr	w9, [x0, #16]
	tbz	w9, #31, .LBB0_5
.LBB0_3:
.Ltmp3:
	add	x1, sp, #168
	mov	x2, xzr
	bl	_ZNSs4_Rep8_M_cloneERKSaIcEm
.Ltmp4:
// %bb.4:
	mov	x8, x0
.LBB0_5:
	ldur	x9, [x29, #-8]
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	stur	x8, [x29, #-16]
	cmp	x9, x8
	cset	w1, eq
	bl	printf
.Ltmp6:
	adrp	x1, .L.str.1
	add	x1, x1, :lo12:.L.str.1
	sub	x0, x29, #16
	mov	w2, #2                          // =0x2
	bl	_ZNSs6appendEPKcm
.Ltmp7:
// %bb.6:
	ldp	x2, x1, [x29, #-16]
	ldur	x8, [x2, #-16]
	cmp	x8, #5
	b.lo	.LBB0_8
// %bb.7:
	ldur	x3, [x2, #-24]
	b	.LBB0_9
.LBB0_8:
	mov	x3, xzr
.LBB0_9:
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	bl	printf
	ldr	x8, [x22, #8]
	add	x0, x22, #24
	stur	x0, [x29, #-24]
	cmp	x8, #40
	b.hs	.LBB0_11
// %bb.10:
	mov	w8, #40                         // =0x28
	b	.LBB0_15
.LBB0_11:
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbnz	w9, .LBB0_13
// %bb.12:
	add	x9, x22, #16
	ldar	w9, [x9]
	cmp	w9, #1
	b.ge	.LBB0_14
	b	.LBB0_18
.LBB0_13:
	ldr	w9, [x22, #16]
	cmp	w9, #1
	b.lt	.LBB0_18
.LBB0_14:
	ldur	x0, [x29, #-24]
.LBB0_15:
	ldr	x9, [x0, #-24]!
	sub	x2, x8, x9
.Ltmp9:
	add	x1, sp, #168
	bl	_ZNSs4_Rep8_M_cloneERKSaIcEm
.Ltmp10:
// %bb.16:
	ldur	x8, [x29, #-24]
	sub	x19, x8, #24
	cmp	x19, x22
	b.ne	.LBB0_59
.LBB0_17:
	stur	x0, [x29, #-24]
.LBB0_18:
	ldur	x8, [x29, #-16]
	ldur	x9, [x8, #-24]
	cbnz	x9, .LBB0_21
// %bb.19:
.Ltmp338:
	adrp	x0, .L.str.34
	add	x0, x0, :lo12:.L.str.34
	adrp	x1, .L.str.43
	add	x1, x1, :lo12:.L.str.43
	mov	w2, #1                          // =0x1
	mov	x3, xzr
	bl	_ZSt24__throw_out_of_range_fmtPKcz
.Ltmp339:
// %bb.20:
.LBB0_21:
	sub	x9, x9, #1
	mov	w10, #3                         // =0x3
	cmp	x9, #3
	csel	x2, x9, x10, lo
.Ltmp11:
	sub	x0, x29, #24
	add	x1, x8, #1
	bl	_ZNSs6assignEPKcm
.Ltmp12:
// %bb.22:
	ldur	x19, [x29, #-24]
	ldur	w8, [x19, #-8]
	tbnz	w8, #31, .LBB0_29
// %bb.23:
	ldur	x9, [x19, #-24]
	cbz	x9, .LBB0_29
// %bb.24:
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbnz	w9, .LBB0_26
// %bb.25:
	sub	x8, x19, #8
	ldar	w8, [x8]
.LBB0_26:
	cmp	w8, #1
	b.lt	.LBB0_28
// %bb.27:
.Ltmp13:
	sub	x0, x29, #24
	mov	x1, xzr
	mov	x2, xzr
	mov	x3, xzr
	bl	_ZNSs9_M_mutateEmmm
.Ltmp14:
.LBB0_28:
	ldur	x19, [x29, #-24]
	mov	w8, #-1                         // =0xffffffff
	stur	w8, [x19, #-8]
.LBB0_29:
.Ltmp15:
	sub	x0, x29, #24
	bl	_ZNSs3endEv
.Ltmp16:
// %bb.30:
.Ltmp17:
	mov	x2, x0
	sub	x0, x29, #24
	mov	x1, x19
	mov	w3, #5                          // =0x5
	mov	w4, #113                        // =0x71
	bl	_ZNSs7replaceEN9__gnu_cxx17__normal_iteratorIPcSsEES2_mc
.Ltmp18:
// %bb.31:
.Ltmp19:
	sub	x0, x29, #24
	mov	w1, #7                          // =0x7
	mov	w2, #114                        // =0x72
	bl	_ZNSs6resizeEmc
.Ltmp20:
// %bb.32:
.Ltmp21:
	sub	x0, x29, #24
	mov	w1, #115                        // =0x73
	bl	_ZNSs9push_backEc
.Ltmp22:
// %bb.33:
	ldur	x8, [x29, #-8]
	ldur	w9, [x8, #-8]
	tbz	w9, #31, .LBB0_35
// %bb.34:
	stur	wzr, [x8, #-8]
.LBB0_35:
	ldur	x1, [x29, #-24]
	ldur	w9, [x1, #-8]
	tbz	w9, #31, .LBB0_37
// %bb.36:
	stur	wzr, [x1, #-8]
.LBB0_37:
	stur	x1, [x29, #-8]
	stur	x8, [x29, #-24]
	ldur	x2, [x1, #-24]
.Ltmp23:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp24:
// %bb.38:
.Ltmp25:
	mov	w1, #124                        // =0x7c
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp26:
// %bb.39:
	ldur	x1, [x29, #-24]
	ldur	x2, [x1, #-24]
.Ltmp27:
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp28:
// %bb.40:
.Ltmp29:
	mov	w1, #124                        // =0x7c
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp30:
// %bb.41:
	mov	x19, x0
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	sub	x0, x29, #8
	mov	x2, #-1                         // =0xffffffffffffffff
	bl	_ZNKSs5rfindEPKcm
	mov	x1, x0
.Ltmp31:
	mov	x0, x19
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp32:
// %bb.42:
	mov	x19, x0
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	sub	x0, x29, #8
	mov	x2, xzr
	bl	_ZNKSs13find_first_ofEPKcm
	mov	x1, x0
.Ltmp33:
	mov	x0, x19
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp34:
// %bb.43:
	mov	x19, x0
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	sub	x0, x29, #8
	mov	x2, #-1                         // =0xffffffffffffffff
	bl	_ZNKSs16find_last_not_ofEPKcm
	mov	x1, x0
.Ltmp35:
	mov	x0, x19
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp36:
// %bb.44:
	mov	x19, x0
	sub	x0, x29, #8
	sub	x1, x29, #24
	bl	_ZStssIcSt11char_traitsIcESaIcEEDTclsr8__detailE21__char_traits_cmp_catIT0_ELi0EEERKSbIT_S3_T1_ES9_
	ubfx	w1, w0, #7, #1
.Ltmp37:
	mov	x0, x19
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp38:
// %bb.45:
.Ltmp39:
	mov	w1, #10                         // =0xa
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp40:
// %bb.46:
.Ltmp41:
	add	x0, sp, #168
	add	x19, sp, #168
	bl	_ZNSt14basic_ifstreamIcSt11char_traitsIcEEC1Ev
.Ltmp42:
// %bb.47:
	ldr	x8, [sp, #168]
	ldur	x8, [x8, #-24]
	add	x0, x19, x8
	mov	w8, #4                          // =0x4
	ldr	w1, [x0, #32]
	str	w8, [x0, #28]
.Ltmp44:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.Ltmp45:
// %bb.48:
.Ltmp46:
	adrp	x1, .L.str.6
	add	x1, x1, :lo12:.L.str.6
	add	x0, sp, #168
	mov	w2, #8                          // =0x8
	add	x19, sp, #168
	bl	_ZNSt14basic_ifstreamIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmode
.Ltmp47:
// %bb.49:
	adrp	x1, _ZTTSt14basic_ifstreamIcSt11char_traitsIcEE
	add	x1, x1, :lo12:_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE
	add	x0, sp, #168
	bl	_ZNSt14basic_ifstreamIcSt11char_traitsIcEED2Ev
	add	x0, x19, #264
	bl	_ZNSt8ios_baseD2Ev
.LBB0_50:
.Ltmp61:
	adrp	x1, .L.str.8
	add	x1, x1, :lo12:.L.str.8
	add	x0, sp, #704
	add	x2, sp, #1224
	bl	_ZNSsC2ISaIcEEEPKcRKS0_
.Ltmp62:
// %bb.51:
.Ltmp64:
	add	x0, sp, #168
	add	x1, sp, #704
	mov	w2, #8                          // =0x8
	add	x19, sp, #168
	bl	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEEC1ERKSsSt13_Ios_Openmode
.Ltmp65:
// %bb.52:
	add	x0, sp, #704
	bl	_ZNSsD2Ev
	ldr	x8, [sp, #168]
	ldur	x8, [x8, #-24]
	add	x0, x19, x8
	mov	w8, #4                          // =0x4
	ldr	w1, [x0, #32]
	str	w8, [x0, #28]
.Ltmp67:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.Ltmp68:
// %bb.53:
.Ltmp70:
	add	x0, sp, #168
	add	x1, sp, #704
	bl	_ZNSirsERi
.Ltmp71:
// %bb.54:
	add	x0, sp, #168
	bl	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev
	b	.LBB0_74
.LBB0_55:
	mov	x9, x0
	mov	w10, #3                         // =0x3
	strb	wzr, [x0, #27]
	str	wzr, [x9, #16]!
	str	x10, [x0]
	stur	x8, [x29, #-8]
	ldr	w9, [x9]
	tbnz	w9, #31, .LBB0_3
// %bb.56:
	adrp	x10, __libc_single_threaded
	ldrb	w10, [x10, :lo12:__libc_single_threaded]
	cbnz	w10, .LBB0_58
// %bb.57:
	add	x1, x0, #16
	mov	w0, #1                          // =0x1
	mov	x19, x8
	bl	__aarch64_ldadd4_acq_rel
	mov	x8, x19
	b	.LBB0_5
.LBB0_58:
	add	w9, w9, #1
	str	w9, [x0, #16]
	b	.LBB0_5
.LBB0_59:
	adrp	x9, __libc_single_threaded
	mov	x20, x0
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbnz	w9, .LBB0_61
// %bb.60:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
	b	.LBB0_62
.LBB0_61:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
.LBB0_62:
	cmp	w0, #0
	mov	x0, x20
	b.gt	.LBB0_17
// %bb.63:
	mov	x0, x19
	bl	_ZdlPv
	mov	x0, x20
	b	.LBB0_17
.LBB0_64:
.Ltmp72:
	b	.LBB0_66
.LBB0_65:
.Ltmp69:
.LBB0_66:
	mov	x19, x0
	add	x0, sp, #168
	mov	x20, x1
	bl	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev
	b	.LBB0_69
.LBB0_67:
.Ltmp66:
	mov	x19, x0
	add	x0, sp, #704
	mov	x20, x1
	bl	_ZNSsD2Ev
	b	.LBB0_69
.LBB0_68:
.Ltmp63:
	mov	x20, x1
	mov	x19, x0
.LBB0_69:
	mov	x0, x19
	cmp	w20, #2
	b.ne	.LBB0_301
// %bb.70:
	bl	__cxa_begin_catch
	mov	x19, x0
.Ltmp73:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	adrp	x1, .L.str.9
	add	x1, x1, :lo12:.L.str.9
	mov	w2, #10                         // =0xa
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp74:
// %bb.71:
	ldr	x8, [x19]
	mov	x0, x19
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
.Ltmp75:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp76:
// %bb.72:
.Ltmp77:
	mov	w1, #10                         // =0xa
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp78:
// %bb.73:
.Ltmp82:
	bl	__cxa_end_catch
.Ltmp83:
.LBB0_74:
	mov	w0, #16                         // =0x10
	bl	__cxa_allocate_exception
	mov	x19, x0
	str	wzr, [sp, #168]
	bl	_ZNSt3_V215system_categoryEv
	str	x0, [sp, #176]
.Ltmp85:
	adrp	x1, .L.str.10
	add	x1, x1, :lo12:.L.str.10
	add	x2, sp, #168
	mov	x0, x19
	bl	_ZNSt8ios_base7failureC2EPKcRKSt10error_code
.Ltmp86:
// %bb.75:
.Ltmp88:
	adrp	x1, _ZTINSt8ios_base7failureE
	add	x1, x1, :lo12:_ZTINSt8ios_base7failureE
	adrp	x2, _ZNSt8ios_base7failureD1Ev
	add	x2, x2, :lo12:_ZNSt8ios_base7failureD1Ev
	mov	x0, x19
	bl	__cxa_throw
.Ltmp89:
	b	.LBB0_110
.LBB0_76:
.Ltmp84:
	mov	x19, x0
	b	.LBB0_297
.LBB0_77:
.Ltmp90:
	mov	x21, x1
	mov	x20, x0
	b	.LBB0_79
.LBB0_78:
.Ltmp87:
	mov	x20, x0
	mov	x0, x19
	mov	x21, x1
	bl	__cxa_free_exception
.LBB0_79:
	mov	x0, x20
	cmp	w21, #1
	b.ne	.LBB0_301
// %bb.80:
	bl	__cxa_begin_catch
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
.Ltmp91:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp92:
// %bb.81:
.Ltmp93:
	mov	w1, #10                         // =0xa
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp94:
// %bb.82:
.Ltmp98:
	bl	__cxa_end_catch
.Ltmp99:
// %bb.83:
	mov	w0, #32                         // =0x20
	bl	__cxa_allocate_exception
	mov	x20, x0
	bl	_ZNSt3_V216generic_categoryEv
	mov	x21, x0
.Ltmp101:
	adrp	x1, .L.str.11
	add	x1, x1, :lo12:.L.str.11
	add	x0, sp, #168
	add	x2, sp, #704
	bl	_ZNSsC2ISaIcEEEPKcRKS0_
.Ltmp102:
// %bb.84:
.Ltmp104:
	add	x3, sp, #168
	mov	x0, x20
	mov	w1, #5                          // =0x5
	mov	x2, x21
	bl	_ZNSt12system_errorC2ESt10error_codeRKSs
.Ltmp105:
// %bb.85:
.Ltmp107:
	adrp	x1, _ZTISt12system_error
	add	x1, x1, :lo12:_ZTISt12system_error
	adrp	x2, _ZNSt12system_errorD1Ev
	add	x2, x2, :lo12:_ZNSt12system_errorD1Ev
	mov	x0, x20
	bl	__cxa_throw
.Ltmp108:
	b	.LBB0_110
.LBB0_86:
.Ltmp109:
	mov	x19, x0
	add	x0, sp, #168
	mov	x23, x1
	bl	_ZNSsD2Ev
	b	.LBB0_90
.LBB0_87:
.Ltmp106:
	mov	x19, x0
	add	x0, sp, #168
	mov	x23, x1
	bl	_ZNSsD2Ev
	b	.LBB0_89
.LBB0_88:
.Ltmp103:
	mov	x23, x1
	mov	x19, x0
.LBB0_89:
	mov	x0, x20
	bl	__cxa_free_exception
.LBB0_90:
	mov	x0, x19
	cmp	w23, #3
	b.ne	.LBB0_301
// %bb.91:
	bl	__cxa_begin_catch
	ldr	x8, [x0]
	mov	x19, x0
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
.Ltmp110:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp111:
// %bb.92:
.Ltmp112:
	mov	w1, #124                        // =0x7c
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp113:
// %bb.93:
	mov	x20, x0
	ldr	x0, [x19, #24]
	ldr	w1, [x19, #16]
	ldr	x8, [x0]
	ldr	x9, [x8, #24]
.Ltmp115:
	add	x8, sp, #168
	blr	x9
.Ltmp116:
// %bb.94:
	ldr	x1, [sp, #168]
	ldur	x2, [x1, #-24]
.Ltmp118:
	mov	x0, x20
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp119:
// %bb.95:
.Ltmp120:
	mov	w1, #10                         // =0xa
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp121:
// %bb.96:
	add	x0, sp, #168
	bl	_ZNSsD2Ev
.Ltmp125:
	bl	__cxa_end_catch
.Ltmp126:
// %bb.97:
	adrp	x8, _ZGVZ4mainE3cat
	add	x8, x8, :lo12:_ZGVZ4mainE3cat
	ldarb	w8, [x8]
	tbz	w8, #0, .LBB0_111
.LBB0_98:
	mov	w8, #7                          // =0x7
	stur	w8, [x29, #-40]
	adrp	x8, _ZZ4mainE3cat
	add	x8, x8, :lo12:_ZZ4mainE3cat
	stur	x8, [x29, #-32]
.Ltmp128:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	sub	x1, x29, #40
	bl	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code
.Ltmp129:
// %bb.99:
.Ltmp130:
	mov	w1, #32                         // =0x20
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp131:
// %bb.100:
	mov	x19, x0
	ldur	x0, [x29, #-32]
	ldur	w1, [x29, #-40]
	ldr	x8, [x0]
	ldr	x9, [x8, #24]
.Ltmp133:
	add	x8, sp, #168
	blr	x9
.Ltmp134:
// %bb.101:
	ldr	x1, [sp, #168]
	ldur	x2, [x1, #-24]
.Ltmp136:
	mov	x0, x19
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp137:
// %bb.102:
.Ltmp138:
	mov	w1, #32                         // =0x20
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp139:
// %bb.103:
	ldr	x8, [x21]
	mov	x19, x0
	ldr	x9, [x8, #24]
.Ltmp141:
	add	x8, sp, #704
	mov	x0, x21
	mov	w1, #2                          // =0x2
	blr	x9
.Ltmp142:
// %bb.104:
	ldr	x1, [sp, #704]
	ldur	x2, [x1, #-24]
.Ltmp144:
	mov	x0, x19
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp145:
// %bb.105:
.Ltmp146:
	mov	w1, #10                         // =0xa
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp147:
// %bb.106:
	add	x0, sp, #704
	bl	_ZNSsD2Ev
	add	x0, sp, #168
	bl	_ZNSsD2Ev
	mov	w0, #16                         // =0x10
	bl	__cxa_allocate_exception
	mov	x19, x0
.Ltmp149:
	adrp	x1, .L.str.12
	add	x1, x1, :lo12:.L.str.12
	add	x0, sp, #704
	add	x2, sp, #1224
	bl	_ZNSsC2ISaIcEEEPKcRKS0_
.Ltmp150:
// %bb.107:
.Ltmp152:
	adrp	x1, .L.str.13
	add	x1, x1, :lo12:.L.str.13
	add	x8, sp, #168
	add	x0, sp, #704
	bl	_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_
.Ltmp153:
// %bb.108:
	mov	w21, #1                         // =0x1
.Ltmp155:
	add	x1, sp, #168
	mov	x0, x19
	bl	_ZNSt16invalid_argumentC1ERKSs
.Ltmp156:
// %bb.109:
.Ltmp157:
	adrp	x1, _ZTISt16invalid_argument
	add	x1, x1, :lo12:_ZTISt16invalid_argument
	adrp	x2, _ZNSt16invalid_argumentD1Ev
	add	x2, x2, :lo12:_ZNSt16invalid_argumentD1Ev
	mov	x0, x19
	mov	w21, wzr
	bl	__cxa_throw
.Ltmp158:
.LBB0_110:
.LBB0_111:
	adrp	x0, _ZGVZ4mainE3cat
	add	x0, x0, :lo12:_ZGVZ4mainE3cat
	bl	__cxa_guard_acquire
	cbz	w0, .LBB0_98
// %bb.112:
	adrp	x0, _ZNSt3_V214error_categoryD2Ev
	add	x0, x0, :lo12:_ZNSt3_V214error_categoryD2Ev
	adrp	x1, _ZZ4mainE3cat
	add	x1, x1, :lo12:_ZZ4mainE3cat
	adrp	x2, __dso_handle
	add	x2, x2, :lo12:__dso_handle
	bl	__cxa_atexit
	adrp	x0, _ZGVZ4mainE3cat
	add	x0, x0, :lo12:_ZGVZ4mainE3cat
	bl	__cxa_guard_release
	b	.LBB0_98
.LBB0_113:
.Ltmp159:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	add	x0, sp, #168
	mov	x20, x1
	bl	_ZNSsD2Ev
	add	x0, sp, #704
	bl	_ZNSsD2Ev
	cbnz	w21, .LBB0_116
	b	.LBB0_117
.LBB0_114:
.Ltmp154:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	add	x0, sp, #704
	mov	x20, x1
	bl	_ZNSsD2Ev
	b	.LBB0_116
.LBB0_115:
.Ltmp151:
	mov	x20, x1
	str	x0, [sp, #8]                    // 8-byte Folded Spill
.LBB0_116:
	mov	x0, x19
	bl	__cxa_free_exception
.LBB0_117:
	cmp	w20, #4
	b.ne	.LBB0_278
// %bb.118:
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	bl	__cxa_begin_catch
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
.Ltmp160:
	add	x0, sp, #168
	add	x2, sp, #704
	bl	_ZNSsC2ISaIcEEEPKcRKS0_
.Ltmp161:
// %bb.119:
	ldr	x1, [sp, #168]
	ldur	x2, [x1, #-24]
.Ltmp163:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp164:
// %bb.120:
.Ltmp165:
	mov	w1, #10                         // =0xa
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp166:
// %bb.121:
	add	x0, sp, #168
	bl	_ZNSsD2Ev
.Ltmp170:
	bl	__cxa_end_catch
.Ltmp171:
// %bb.122:
.Ltmp173:
	adrp	x1, .L.str.14
	add	x1, x1, :lo12:.L.str.14
	add	x0, sp, #168
	add	x2, sp, #704
	bl	_ZNSsC2ISaIcEEEPKcRKS0_
.Ltmp174:
// %bb.123:
.Ltmp176:
	add	x0, sp, #168
	mov	x1, xzr
	mov	w2, #10                         // =0xa
	bl	_ZSt4stoiRKSsPmi
.Ltmp177:
// %bb.124:
	add	x0, sp, #168
	bl	_ZNSsD2Ev
.LBB0_125:
.Ltmp189:
	adrp	x1, .L.str.15
	add	x1, x1, :lo12:.L.str.15
	add	x0, sp, #168
	add	x2, sp, #704
	bl	_ZNSsC2ISaIcEEEPKcRKS0_
.Ltmp190:
// %bb.126:
.Ltmp192:
	sub	x8, x29, #48
	add	x0, sp, #168
	mov	w1, #9                          // =0x9
	mov	x2, #-1                         // =0xffffffffffffffff
	bl	_ZNKSs6substrEmm
.Ltmp193:
// %bb.127:
	sub	x0, x29, #48
	bl	_ZNSsD2Ev
	add	x0, sp, #168
	bl	_ZNSsD2Ev
	b	.LBB0_134
.LBB0_128:
.Ltmp194:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	add	x0, sp, #168
	mov	x19, x1
	bl	_ZNSsD2Ev
	b	.LBB0_130
.LBB0_129:
.Ltmp191:
	mov	x19, x1
	str	x0, [sp, #8]                    // 8-byte Folded Spill
.LBB0_130:
	cmp	w19, #5
	b.ne	.LBB0_278
// %bb.131:
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	bl	__cxa_begin_catch
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
.Ltmp195:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp196:
// %bb.132:
.Ltmp197:
	mov	w1, #10                         // =0xa
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp198:
// %bb.133:
.Ltmp202:
	bl	__cxa_end_catch
.Ltmp203:
.LBB0_134:
	add	x8, x22, #24
	stp	x8, x8, [x29, #-64]
.Ltmp205:
	adrp	x1, .L.str.16
	add	x1, x1, :lo12:.L.str.16
	add	x0, sp, #168
	add	x2, sp, #704
	bl	_ZNSsC2ISaIcEEEPKcRKS0_
.Ltmp206:
// %bb.135:
.Ltmp208:
	add	x0, sp, #1224
	add	x1, sp, #168
	mov	w2, #8                          // =0x8
	bl	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEEC1ERKSsSt13_Ios_Openmode
.Ltmp209:
// %bb.136:
	add	x0, sp, #168
	bl	_ZNSsD2Ev
	adrp	x19, .L.str.17
	add	x19, x19, :lo12:.L.str.17
	mov	w21, #5                         // =0x5
	adrp	x20, .L.str.18
	add	x20, x20, :lo12:.L.str.18
.LBB0_137:                              // =>This Inner Loop Header: Depth=1
.Ltmp211:
	add	x0, sp, #1224
	sub	x1, x29, #56
	bl	_ZSt7getlineIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RSbIS4_S5_T1_E
.Ltmp212:
// %bb.138:                             //   in Loop: Header=BB0_137 Depth=1
	ldr	x8, [x0]
	ldur	x8, [x8, #-24]
	add	x8, x0, x8
	ldrb	w8, [x8, #32]
	tst	w8, w21
	b.ne	.LBB0_143
// %bb.139:                             //   in Loop: Header=BB0_137 Depth=1
.Ltmp329:
	add	x8, sp, #704
	sub	x1, x29, #56
	mov	x0, x19
	bl	_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_
.Ltmp330:
// %bb.140:                             //   in Loop: Header=BB0_137 Depth=1
.Ltmp332:
	add	x8, sp, #168
	add	x0, sp, #704
	mov	x1, x20
	bl	_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_
.Ltmp333:
// %bb.141:                             //   in Loop: Header=BB0_137 Depth=1
.Ltmp335:
	sub	x0, x29, #64
	add	x1, sp, #168
	bl	_ZNSs6appendERKSs
.Ltmp336:
// %bb.142:                             //   in Loop: Header=BB0_137 Depth=1
	add	x0, sp, #168
	bl	_ZNSsD2Ev
	add	x0, sp, #704
	bl	_ZNSsD2Ev
	b	.LBB0_137
.LBB0_143:
	ldur	x1, [x29, #-64]
	ldur	x2, [x1, #-24]
.Ltmp214:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp215:
// %bb.144:
.Ltmp216:
	mov	w1, #10                         // =0xa
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp217:
// %bb.145:
.Ltmp219:
	adrp	x1, .L.str.19
	add	x1, x1, :lo12:.L.str.19
	add	x0, sp, #168
	add	x2, sp, #16
	bl	_ZNSsC2ISaIcEEEPKcRKS0_
.Ltmp220:
// %bb.146:
	ldr	x1, [sp, #168]
.Ltmp222:
	add	x0, sp, #704
	mov	w2, #16                         // =0x10
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEEC1EPKcSt13_Ios_Openmode
.Ltmp223:
// %bb.147:
	add	x0, sp, #168
	bl	_ZNSsD2Ev
.Ltmp225:
	adrp	x1, .L.str.20
	add	x1, x1, :lo12:.L.str.20
	add	x0, sp, #704
	mov	w2, #3                          // =0x3
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp226:
// %bb.148:
.Ltmp227:
	add	x0, sp, #704
	mov	w1, #5                          // =0x5
	bl	_ZNSolsEi
.Ltmp228:
// %bb.149:
.Ltmp229:
	add	x0, sp, #704
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEE5closeEv
.Ltmp230:
// %bb.150:
.Ltmp232:
	adrp	x1, .L.str.19
	add	x1, x1, :lo12:.L.str.19
	add	x0, sp, #16
	add	x2, sp, #160
	bl	_ZNSsC2ISaIcEEEPKcRKS0_
.Ltmp233:
// %bb.151:
.Ltmp235:
	add	x0, sp, #168
	add	x1, sp, #16
	mov	w2, #24                         // =0x18
	bl	_ZNSt13basic_fstreamIcSt11char_traitsIcEEC1ERKSsSt13_Ios_Openmode
.Ltmp236:
// %bb.152:
	add	x0, sp, #16
	bl	_ZNSsD2Ev
	add	x8, x22, #24
	str	x8, [sp, #160]
.Ltmp238:
	add	x0, sp, #168
	add	x1, sp, #160
	bl	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RSbIS4_S5_T1_E
.Ltmp239:
// %bb.153:
	ldr	x1, [sp, #160]
	ldur	x2, [x1, #-24]
.Ltmp240:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp241:
// %bb.154:
.Ltmp242:
	mov	w1, #10                         // =0xa
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp243:
// %bb.155:
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	bl	remove
.Ltmp245:
	fmov	d0, #3.50000000
	adrp	x0, vsnprintf
	add	x0, x0, :lo12:vsnprintf
	adrp	x2, .L.str.37
	add	x2, x2, :lo12:.L.str.37
	add	x8, sp, #152
	mov	w1, #328                        // =0x148
	bl	_ZN9__gnu_cxx12__to_xstringISscEET_PFiPT0_mPKS2_St9__va_listEmS5_z
.Ltmp246:
// %bb.156:
	ldr	x1, [sp, #152]
	ldur	x2, [x1, #-24]
.Ltmp248:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp249:
// %bb.157:
.Ltmp251:
	mov	x19, x0
	adrp	x1, .L.str.21
	add	x1, x1, :lo12:.L.str.21
	add	x0, sp, #144
	add	x2, sp, #143
	bl	_ZNSsC2ISaIcEEEPKcRKS0_
.Ltmp252:
// %bb.158:
.Ltmp254:
	add	x0, sp, #144
	mov	x1, xzr
	bl	_ZSt4stodRKSsPm
.Ltmp255:
// %bb.159:
.Ltmp256:
	mov	x0, x19
	bl	_ZNSo9_M_insertIdEERSoT_
.Ltmp257:
// %bb.160:
	adrp	x8, .L.str.22
	add	x8, x8, :lo12:.L.str.22
	mov	w9, #23586                      // =0x5c22
	stp	x8, x9, [sp, #16]
.Ltmp259:
	add	x1, sp, #16
	bl	_ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE
.Ltmp260:
// %bb.161:
.Ltmp262:
	mov	x19, x0
	adrp	x1, .L.str.23
	add	x1, x1, :lo12:.L.str.23
	add	x0, sp, #120
	mov	x2, #-1                         // =0xffffffffffffffff
	mov	w3, #48                         // =0x30
	mov	w4, #49                         // =0x31
	bl	_ZNSt6bitsetILm5EEC2IcEEPKT_NSbIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_
.Ltmp263:
// %bb.162:
.Ltmp264:
	add	x8, sp, #128
	add	x0, sp, #120
	bl	_ZNKSt6bitsetILm5EE9to_stringEv
.Ltmp265:
// %bb.163:
	ldr	x1, [sp, #128]
	ldur	x2, [x1, #-24]
.Ltmp267:
	mov	x0, x19
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp268:
// %bb.164:
.Ltmp269:
	mov	w1, #32                         // =0x20
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp270:
// %bb.165:
.Ltmp272:
	mov	x19, x0
	adrp	x0, .L.str.24
	add	x0, x0, :lo12:.L.str.24
	add	x1, x0, #4
	add	x2, sp, #103
	bl	_ZNSbIDsSt11char_traitsIDsESaIDsEE12_S_constructIPKDsEEPDsT_S7_RKS1_St20forward_iterator_tag
.Ltmp273:
// %bb.166:
	str	x0, [sp, #104]
.Ltmp275:
	adrp	x1, .L.str.25
	add	x1, x1, :lo12:.L.str.25
	add	x0, sp, #104
	mov	w2, #1                          // =0x1
	bl	_ZNSbIDsSt11char_traitsIDsESaIDsEE6appendEPKDsm
.Ltmp276:
// %bb.167:
	ldr	x8, [x0]
	adrp	x9, _ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE+24
	add	x9, x9, :lo12:_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE+24
	str	x8, [sp, #112]
	str	x9, [x0]
	ldur	x1, [x8, #-24]
.Ltmp278:
	mov	x0, x19
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp279:
// %bb.168:
.Ltmp281:
	mov	x19, x0
	mov	w0, #40                         // =0x28
	bl	_Znwm
.Ltmp282:
// %bb.169:
	movi	v0.2s, #120
	adrp	x11, _ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE
	add	x11, x11, :lo12:_ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE
	mov	w9, #3                          // =0x3
	mov	x8, x0
	mov	w10, #120                       // =0x78
	cmp	x0, x11
	str	wzr, [x0, #16]
	str	x9, [x0, #8]
	str	d0, [x8, #24]!
	str	w10, [x0, #32]
	b.eq	.LBB0_171
// %bb.170:
	mov	w9, #3                          // =0x3
	str	wzr, [x0, #16]
	str	x9, [x0]
	str	wzr, [x0, #36]
.LBB0_171:
	ldr	w9, [x8]
	str	x8, [sp, #88]
	cmp	w9, #120
	cset	w1, eq
	b.ne	.LBB0_174
// %bb.172:
	ldr	w8, [x0, #28]
	cmp	w8, #120
	cset	w1, eq
	b.ne	.LBB0_174
// %bb.173:
	ldr	w8, [x0, #32]
	cmp	w8, #120
	cset	w1, eq
.LBB0_174:
.Ltmp284:
	mov	x0, x19
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp285:
// %bb.175:
.Ltmp286:
	mov	w1, #10                         // =0xa
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp287:
// %bb.176:
	add	x0, sp, #88
	bl	_ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev
	add	x0, sp, #112
	bl	_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev
	add	x0, sp, #104
	bl	_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev
	add	x0, sp, #128
	bl	_ZNSsD2Ev
	add	x0, sp, #144
	bl	_ZNSsD2Ev
	add	x0, sp, #152
	bl	_ZNSsD2Ev
.Ltmp289:
	adrp	x1, .L.str.27
	add	x1, x1, :lo12:.L.str.27
	add	x0, sp, #72
	bl	_ZNSt13runtime_errorC1EPKc
.Ltmp290:
// %bb.177:
	add	x8, sp, #152
	add	x0, sp, #72
	bl	_ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_
	add	x0, sp, #72
	bl	_ZNSt13runtime_errorD1Ev
	ldr	x8, [sp, #152]
	str	x8, [sp, #64]
	cbz	x8, .LBB0_179
// %bb.178:
	add	x0, sp, #64
	bl	_ZNSt15__exception_ptr13exception_ptr9_M_addrefEv
.LBB0_179:
.Ltmp292:
	add	x0, sp, #64
	bl	_ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE
.Ltmp293:
// %bb.180:
.LBB0_181:
.Ltmp294:
	ldr	x8, [sp, #64]
	mov	x19, x1
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	cbz	x8, .LBB0_183
// %bb.182:
	add	x0, sp, #64
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB0_183:
	cmp	w19, #6
	b.ne	.LBB0_210
// %bb.184:
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	bl	__cxa_begin_catch
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
.Ltmp295:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp296:
// %bb.185:
.Ltmp297:
	mov	w1, #10                         // =0xa
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp298:
// %bb.186:
.Ltmp303:
	bl	__cxa_end_catch
.Ltmp304:
// %bb.187:
.Ltmp306:
	add	x8, sp, #16
	bl	_ZSt5asyncIZ4mainE3$_0JEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_
.Ltmp307:
// %bb.188:
.Ltmp309:
	add	x0, sp, #16
	bl	_ZNSt6futureIvE3getEv
.Ltmp310:
// %bb.189:
	add	x0, sp, #16
	bl	_ZNSt14__basic_futureIvED2Ev
.Ltmp312:
	add	x0, sp, #16
	bl	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev
.Ltmp313:
// %bb.190:
.Ltmp315:
	adrp	x1, .L.str.28
	add	x1, x1, :lo12:.L.str.28
	add	x8, sp, #144
	add	x0, sp, #16
	add	x2, x1, #4
	bl	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_
.Ltmp316:
// %bb.191:
	ldr	x1, [sp, #144]
	ldur	x2, [x1, #-24]
.Ltmp318:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp319:
// %bb.192:
.Ltmp321:
	adrp	x1, .L.str.29
	add	x1, x1, :lo12:.L.str.29
	mov	x19, x0
	add	x8, sp, #128
	add	x0, sp, #16
	add	x2, x1, #2
	bl	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_
.Ltmp322:
// %bb.193:
	ldr	x8, [sp, #128]
	ldur	x1, [x8, #-24]
.Ltmp324:
	mov	x0, x19
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp325:
// %bb.194:
.Ltmp326:
	mov	w1, #10                         // =0xa
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp327:
// %bb.195:
	add	x0, sp, #128
	bl	_ZNSbIwSt11char_traitsIwESaIwEED2Ev
	add	x0, sp, #144
	bl	_ZNSsD2Ev
	add	x0, sp, #16
	bl	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev
	ldr	x8, [sp, #152]
	cbz	x8, .LBB0_197
// %bb.196:
	add	x0, sp, #152
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB0_197:
	add	x0, sp, #160
	bl	_ZNSsD2Ev
	adrp	x1, _ZTTSt13basic_fstreamIcSt11char_traitsIcEE
	add	x1, x1, :lo12:_ZTTSt13basic_fstreamIcSt11char_traitsIcEE
	add	x0, sp, #168
	add	x19, sp, #168
	bl	_ZNSt13basic_fstreamIcSt11char_traitsIcEED2Ev
	add	x0, x19, #272
	bl	_ZNSt8ios_baseD2Ev
	add	x0, sp, #704
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	add	x0, sp, #1224
	bl	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev
	sub	x0, x29, #64
	bl	_ZNSsD2Ev
	sub	x0, x29, #56
	bl	_ZNSsD2Ev
	sub	x0, x29, #24
	bl	_ZNSsD2Ev
	sub	x0, x29, #16
	bl	_ZNSsD2Ev
	sub	x0, x29, #8
	bl	_ZNSsD2Ev
	mov	w0, wzr
	add	sp, sp, #1648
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
.LBB0_198:
	.cfi_restore_state
.Ltmp328:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	add	x0, sp, #128
	bl	_ZNSbIwSt11char_traitsIwESaIwEED2Ev
	b	.LBB0_202
.LBB0_199:
.Ltmp323:
	b	.LBB0_201
.LBB0_200:
.Ltmp320:
.LBB0_201:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
.LBB0_202:
	add	x0, sp, #144
	bl	_ZNSsD2Ev
	b	.LBB0_204
.LBB0_203:
.Ltmp317:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
.LBB0_204:
	add	x0, sp, #16
	bl	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev
	b	.LBB0_210
.LBB0_205:
.Ltmp314:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	b	.LBB0_210
.LBB0_206:
.Ltmp311:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	add	x0, sp, #16
	bl	_ZNSt14__basic_futureIvED2Ev
	b	.LBB0_210
.LBB0_207:
.Ltmp308:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	b	.LBB0_210
.LBB0_208:
.Ltmp305:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	b	.LBB0_210
.LBB0_209:
.Ltmp299:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
.Ltmp300:
	bl	__cxa_end_catch
.Ltmp301:
.LBB0_210:
	ldr	x8, [sp, #152]
	cbz	x8, .LBB0_236
// %bb.211:
	add	x0, sp, #152
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
	b	.LBB0_236
.LBB0_212:
.Ltmp291:
	b	.LBB0_235
.LBB0_213:
.Ltmp288:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	add	x0, sp, #88
	bl	_ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev
	b	.LBB0_217
.LBB0_214:
.Ltmp283:
	b	.LBB0_216
.LBB0_215:
.Ltmp280:
.LBB0_216:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
.LBB0_217:
	add	x0, sp, #112
	bl	_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev
	b	.LBB0_219
.LBB0_218:
.Ltmp277:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
.LBB0_219:
	add	x0, sp, #104
	bl	_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev
	b	.LBB0_223
.LBB0_220:
.Ltmp274:
	b	.LBB0_222
.LBB0_221:
.Ltmp271:
.LBB0_222:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
.LBB0_223:
	add	x0, sp, #128
	bl	_ZNSsD2Ev
	b	.LBB0_228
.LBB0_224:
.Ltmp266:
	b	.LBB0_227
.LBB0_225:
.Ltmp261:
	b	.LBB0_227
.LBB0_226:
.Ltmp258:
.LBB0_227:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
.LBB0_228:
	add	x0, sp, #144
	bl	_ZNSsD2Ev
	b	.LBB0_232
.LBB0_229:
.Ltmp253:
	b	.LBB0_231
.LBB0_230:
.Ltmp250:
.LBB0_231:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
.LBB0_232:
	add	x0, sp, #152
	bl	_ZNSsD2Ev
	b	.LBB0_236
.LBB0_233:
.Ltmp247:
	b	.LBB0_235
.LBB0_234:
.Ltmp244:
.LBB0_235:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
.LBB0_236:
	add	x0, sp, #160
	bl	_ZNSsD2Ev
	adrp	x1, _ZTTSt13basic_fstreamIcSt11char_traitsIcEE
	add	x1, x1, :lo12:_ZTTSt13basic_fstreamIcSt11char_traitsIcEE
	add	x0, sp, #168
	add	x19, sp, #168
	bl	_ZNSt13basic_fstreamIcSt11char_traitsIcEED2Ev
	add	x0, x19, #272
	bl	_ZNSt8ios_baseD2Ev
	b	.LBB0_241
.LBB0_237:
.Ltmp237:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	add	x0, sp, #16
	bl	_ZNSsD2Ev
	b	.LBB0_241
.LBB0_238:
.Ltmp234:
	b	.LBB0_240
.LBB0_239:
.Ltmp231:
.LBB0_240:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
.LBB0_241:
	add	x0, sp, #704
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	b	.LBB0_251
.LBB0_242:
.Ltmp224:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	add	x0, sp, #168
	bl	_ZNSsD2Ev
	b	.LBB0_251
.LBB0_243:
.Ltmp221:
	b	.LBB0_250
.LBB0_244:
.Ltmp218:
	b	.LBB0_250
.LBB0_245:
.Ltmp337:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	add	x0, sp, #168
	bl	_ZNSsD2Ev
	b	.LBB0_247
.LBB0_246:
.Ltmp334:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
.LBB0_247:
	add	x0, sp, #704
	bl	_ZNSsD2Ev
	b	.LBB0_251
.LBB0_248:
.Ltmp331:
	b	.LBB0_250
.LBB0_249:
.Ltmp213:
.LBB0_250:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
.LBB0_251:
	add	x0, sp, #1224
	bl	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev
	b	.LBB0_255
.LBB0_252:
.Ltmp210:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	add	x0, sp, #168
	bl	_ZNSsD2Ev
	b	.LBB0_255
.LBB0_253:
.Ltmp204:
	b	.LBB0_277
.LBB0_254:
.Ltmp207:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
.LBB0_255:
	sub	x0, x29, #64
	bl	_ZNSsD2Ev
	sub	x0, x29, #56
	b	.LBB0_274
.LBB0_256:
.Ltmp199:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
.Ltmp200:
	bl	__cxa_end_catch
.Ltmp201:
	b	.LBB0_278
.LBB0_257:
.Ltmp178:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	add	x0, sp, #168
	mov	x19, x1
	bl	_ZNSsD2Ev
	b	.LBB0_259
.LBB0_258:
.Ltmp175:
	mov	x19, x1
	str	x0, [sp, #8]                    // 8-byte Folded Spill
.LBB0_259:
	cmp	w19, #2
	b.ne	.LBB0_278
// %bb.260:
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	bl	__cxa_begin_catch
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
.Ltmp179:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp180:
// %bb.261:
.Ltmp181:
	mov	w1, #10                         // =0xa
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp182:
// %bb.262:
.Ltmp186:
	bl	__cxa_end_catch
.Ltmp187:
	b	.LBB0_125
.LBB0_263:
.Ltmp188:
	b	.LBB0_277
.LBB0_264:
.Ltmp183:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
.Ltmp184:
	bl	__cxa_end_catch
.Ltmp185:
	b	.LBB0_278
.LBB0_265:
.Ltmp172:
	b	.LBB0_277
.LBB0_266:
.Ltmp167:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	add	x0, sp, #168
	bl	_ZNSsD2Ev
	b	.LBB0_268
.LBB0_267:
.Ltmp162:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
.LBB0_268:
.Ltmp168:
	bl	__cxa_end_catch
.Ltmp169:
	b	.LBB0_278
.LBB0_269:
.Ltmp148:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	add	x0, sp, #704
	bl	_ZNSsD2Ev
	b	.LBB0_273
.LBB0_270:
.Ltmp143:
	b	.LBB0_272
.LBB0_271:
.Ltmp140:
.LBB0_272:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
.LBB0_273:
	add	x0, sp, #168
.LBB0_274:
	bl	_ZNSsD2Ev
	b	.LBB0_278
.LBB0_275:
.Ltmp135:
	b	.LBB0_277
.LBB0_276:
.Ltmp132:
.LBB0_277:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
.LBB0_278:
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	b	.LBB0_301
.LBB0_279:
.Ltmp127:
	mov	x19, x0
	b	.LBB0_301
.LBB0_280:
.Ltmp122:
	mov	x19, x0
	add	x0, sp, #168
	bl	_ZNSsD2Ev
	b	.LBB0_284
.LBB0_281:
.Ltmp117:
	b	.LBB0_283
.LBB0_282:
.Ltmp114:
.LBB0_283:
	mov	x19, x0
.LBB0_284:
.Ltmp123:
	bl	__cxa_end_catch
.Ltmp124:
	b	.LBB0_297
.LBB0_285:
.Ltmp100:
	mov	x19, x0
	b	.LBB0_297
.LBB0_286:
.Ltmp95:
	mov	x19, x0
.Ltmp96:
	bl	__cxa_end_catch
.Ltmp97:
	b	.LBB0_297
.LBB0_287:
.Ltmp79:
	mov	x19, x0
.Ltmp80:
	bl	__cxa_end_catch
.Ltmp81:
	b	.LBB0_297
.LBB0_288:
.Ltmp48:
	mov	x20, x1
	mov	x19, x0
	adrp	x1, _ZTTSt14basic_ifstreamIcSt11char_traitsIcEE
	add	x1, x1, :lo12:_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE
	add	x0, sp, #168
	add	x21, sp, #168
	bl	_ZNSt14basic_ifstreamIcSt11char_traitsIcEED2Ev
	add	x0, x21, #264
	bl	_ZNSt8ios_baseD2Ev
	b	.LBB0_290
.LBB0_289:
.Ltmp43:
	mov	x20, x1
	mov	x19, x0
.LBB0_290:
	mov	x0, x19
	cmp	w20, #1
	b.ne	.LBB0_301
// %bb.291:
	bl	__cxa_begin_catch
	mov	x19, x0
.Ltmp49:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	adrp	x1, .L.str.7
	add	x1, x1, :lo12:.L.str.7
	mov	w2, #8                          // =0x8
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp50:
// %bb.292:
	ldr	x8, [x19]
	mov	x0, x19
	ldr	x8, [x8, #16]
	blr	x8
	mov	x1, x0
.Ltmp51:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp52:
// %bb.293:
.Ltmp53:
	mov	w1, #10                         // =0xa
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp54:
// %bb.294:
.Ltmp58:
	bl	__cxa_end_catch
.Ltmp59:
	b	.LBB0_50
.LBB0_295:
.Ltmp60:
	mov	x19, x0
	b	.LBB0_297
.LBB0_296:
.Ltmp55:
	mov	x19, x0
.Ltmp56:
	bl	__cxa_end_catch
.Ltmp57:
.LBB0_297:
	mov	x0, x19
	b	.LBB0_301
.LBB0_298:
.Ltmp302:
	bl	__clang_call_terminate
.LBB0_299:
.Ltmp5:
	b	.LBB0_309
.LBB0_300:
.Ltmp340:
.LBB0_301:
	ldur	x8, [x29, #-24]
	sub	x19, x8, #24
	cmp	x19, x22
	b.eq	.LBB0_308
// %bb.302:
	adrp	x9, __libc_single_threaded
	mov	x20, x0
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbnz	w9, .LBB0_304
// %bb.303:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
	b	.LBB0_305
.LBB0_304:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
.LBB0_305:
	cmp	w0, #0
	mov	x0, x20
	b.gt	.LBB0_308
// %bb.306:
	mov	x0, x19
	bl	_ZdlPv
	mov	x0, x20
	b	.LBB0_308
.LBB0_307:
.Ltmp8:
.LBB0_308:
	ldur	x8, [x29, #-16]
	sub	x19, x8, #24
	cmp	x19, x22
	b.ne	.LBB0_313
.LBB0_309:
	ldur	x8, [x29, #-8]
	sub	x19, x8, #24
	cmp	x19, x22
	b.ne	.LBB0_311
// %bb.310:
	bl	_Unwind_Resume
.LBB0_311:
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbnz	w9, .LBB0_315
// %bb.312:
	mov	x20, x0
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
	b	.LBB0_316
.LBB0_313:
	adrp	x9, __libc_single_threaded
	mov	x20, x0
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbnz	w9, .LBB0_319
// %bb.314:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
	b	.LBB0_320
.LBB0_315:
	mov	x20, x0
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
.LBB0_316:
	cmp	w0, #0
	b.gt	.LBB0_318
// %bb.317:
	mov	x0, x19
	bl	_ZdlPv
.LBB0_318:
	mov	x0, x20
	bl	_Unwind_Resume
.LBB0_319:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
.LBB0_320:
	cmp	w0, #0
	b.gt	.LBB0_322
// %bb.321:
	mov	x0, x19
	bl	_ZdlPv
.LBB0_322:
	mov	x0, x20
	b	.LBB0_309
.LBB0_323:
.Ltmp2:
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
	.uleb128 .Ltmp0-.Lfunc_begin0           // >> Call Site 1 <<
	.uleb128 .Ltmp1-.Ltmp0                  //   Call between .Ltmp0 and .Ltmp1
	.uleb128 .Ltmp2-.Lfunc_begin0           //     jumps to .Ltmp2
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp3-.Lfunc_begin0           // >> Call Site 2 <<
	.uleb128 .Ltmp4-.Ltmp3                  //   Call between .Ltmp3 and .Ltmp4
	.uleb128 .Ltmp5-.Lfunc_begin0           //     jumps to .Ltmp5
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp6-.Lfunc_begin0           // >> Call Site 3 <<
	.uleb128 .Ltmp7-.Ltmp6                  //   Call between .Ltmp6 and .Ltmp7
	.uleb128 .Ltmp8-.Lfunc_begin0           //     jumps to .Ltmp8
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp9-.Lfunc_begin0           // >> Call Site 4 <<
	.uleb128 .Ltmp40-.Ltmp9                 //   Call between .Ltmp9 and .Ltmp40
	.uleb128 .Ltmp340-.Lfunc_begin0         //     jumps to .Ltmp340
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp41-.Lfunc_begin0          // >> Call Site 5 <<
	.uleb128 .Ltmp42-.Ltmp41                //   Call between .Ltmp41 and .Ltmp42
	.uleb128 .Ltmp43-.Lfunc_begin0          //     jumps to .Ltmp43
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp44-.Lfunc_begin0          // >> Call Site 6 <<
	.uleb128 .Ltmp47-.Ltmp44                //   Call between .Ltmp44 and .Ltmp47
	.uleb128 .Ltmp48-.Lfunc_begin0          //     jumps to .Ltmp48
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp61-.Lfunc_begin0          // >> Call Site 7 <<
	.uleb128 .Ltmp62-.Ltmp61                //   Call between .Ltmp61 and .Ltmp62
	.uleb128 .Ltmp63-.Lfunc_begin0          //     jumps to .Ltmp63
	.byte	5                               //   On action: 3
	.uleb128 .Ltmp64-.Lfunc_begin0          // >> Call Site 8 <<
	.uleb128 .Ltmp65-.Ltmp64                //   Call between .Ltmp64 and .Ltmp65
	.uleb128 .Ltmp66-.Lfunc_begin0          //     jumps to .Ltmp66
	.byte	5                               //   On action: 3
	.uleb128 .Ltmp67-.Lfunc_begin0          // >> Call Site 9 <<
	.uleb128 .Ltmp68-.Ltmp67                //   Call between .Ltmp67 and .Ltmp68
	.uleb128 .Ltmp69-.Lfunc_begin0          //     jumps to .Ltmp69
	.byte	5                               //   On action: 3
	.uleb128 .Ltmp70-.Lfunc_begin0          // >> Call Site 10 <<
	.uleb128 .Ltmp71-.Ltmp70                //   Call between .Ltmp70 and .Ltmp71
	.uleb128 .Ltmp72-.Lfunc_begin0          //     jumps to .Ltmp72
	.byte	5                               //   On action: 3
	.uleb128 .Ltmp71-.Lfunc_begin0          // >> Call Site 11 <<
	.uleb128 .Ltmp73-.Ltmp71                //   Call between .Ltmp71 and .Ltmp73
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp73-.Lfunc_begin0          // >> Call Site 12 <<
	.uleb128 .Ltmp74-.Ltmp73                //   Call between .Ltmp73 and .Ltmp74
	.uleb128 .Ltmp79-.Lfunc_begin0          //     jumps to .Ltmp79
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp74-.Lfunc_begin0          // >> Call Site 13 <<
	.uleb128 .Ltmp75-.Ltmp74                //   Call between .Ltmp74 and .Ltmp75
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp75-.Lfunc_begin0          // >> Call Site 14 <<
	.uleb128 .Ltmp78-.Ltmp75                //   Call between .Ltmp75 and .Ltmp78
	.uleb128 .Ltmp79-.Lfunc_begin0          //     jumps to .Ltmp79
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp82-.Lfunc_begin0          // >> Call Site 15 <<
	.uleb128 .Ltmp83-.Ltmp82                //   Call between .Ltmp82 and .Ltmp83
	.uleb128 .Ltmp84-.Lfunc_begin0          //     jumps to .Ltmp84
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp83-.Lfunc_begin0          // >> Call Site 16 <<
	.uleb128 .Ltmp85-.Ltmp83                //   Call between .Ltmp83 and .Ltmp85
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp85-.Lfunc_begin0          // >> Call Site 17 <<
	.uleb128 .Ltmp86-.Ltmp85                //   Call between .Ltmp85 and .Ltmp86
	.uleb128 .Ltmp87-.Lfunc_begin0          //     jumps to .Ltmp87
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp88-.Lfunc_begin0          // >> Call Site 18 <<
	.uleb128 .Ltmp89-.Ltmp88                //   Call between .Ltmp88 and .Ltmp89
	.uleb128 .Ltmp90-.Lfunc_begin0          //     jumps to .Ltmp90
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp89-.Lfunc_begin0          // >> Call Site 19 <<
	.uleb128 .Ltmp91-.Ltmp89                //   Call between .Ltmp89 and .Ltmp91
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp91-.Lfunc_begin0          // >> Call Site 20 <<
	.uleb128 .Ltmp94-.Ltmp91                //   Call between .Ltmp91 and .Ltmp94
	.uleb128 .Ltmp95-.Lfunc_begin0          //     jumps to .Ltmp95
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp98-.Lfunc_begin0          // >> Call Site 21 <<
	.uleb128 .Ltmp99-.Ltmp98                //   Call between .Ltmp98 and .Ltmp99
	.uleb128 .Ltmp100-.Lfunc_begin0         //     jumps to .Ltmp100
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp99-.Lfunc_begin0          // >> Call Site 22 <<
	.uleb128 .Ltmp101-.Ltmp99               //   Call between .Ltmp99 and .Ltmp101
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp101-.Lfunc_begin0         // >> Call Site 23 <<
	.uleb128 .Ltmp102-.Ltmp101              //   Call between .Ltmp101 and .Ltmp102
	.uleb128 .Ltmp103-.Lfunc_begin0         //     jumps to .Ltmp103
	.byte	7                               //   On action: 4
	.uleb128 .Ltmp104-.Lfunc_begin0         // >> Call Site 24 <<
	.uleb128 .Ltmp105-.Ltmp104              //   Call between .Ltmp104 and .Ltmp105
	.uleb128 .Ltmp106-.Lfunc_begin0         //     jumps to .Ltmp106
	.byte	7                               //   On action: 4
	.uleb128 .Ltmp107-.Lfunc_begin0         // >> Call Site 25 <<
	.uleb128 .Ltmp108-.Ltmp107              //   Call between .Ltmp107 and .Ltmp108
	.uleb128 .Ltmp109-.Lfunc_begin0         //     jumps to .Ltmp109
	.byte	7                               //   On action: 4
	.uleb128 .Ltmp108-.Lfunc_begin0         // >> Call Site 26 <<
	.uleb128 .Ltmp110-.Ltmp108              //   Call between .Ltmp108 and .Ltmp110
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp110-.Lfunc_begin0         // >> Call Site 27 <<
	.uleb128 .Ltmp113-.Ltmp110              //   Call between .Ltmp110 and .Ltmp113
	.uleb128 .Ltmp114-.Lfunc_begin0         //     jumps to .Ltmp114
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp115-.Lfunc_begin0         // >> Call Site 28 <<
	.uleb128 .Ltmp116-.Ltmp115              //   Call between .Ltmp115 and .Ltmp116
	.uleb128 .Ltmp117-.Lfunc_begin0         //     jumps to .Ltmp117
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp118-.Lfunc_begin0         // >> Call Site 29 <<
	.uleb128 .Ltmp121-.Ltmp118              //   Call between .Ltmp118 and .Ltmp121
	.uleb128 .Ltmp122-.Lfunc_begin0         //     jumps to .Ltmp122
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp125-.Lfunc_begin0         // >> Call Site 30 <<
	.uleb128 .Ltmp126-.Ltmp125              //   Call between .Ltmp125 and .Ltmp126
	.uleb128 .Ltmp127-.Lfunc_begin0         //     jumps to .Ltmp127
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp128-.Lfunc_begin0         // >> Call Site 31 <<
	.uleb128 .Ltmp131-.Ltmp128              //   Call between .Ltmp128 and .Ltmp131
	.uleb128 .Ltmp132-.Lfunc_begin0         //     jumps to .Ltmp132
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp133-.Lfunc_begin0         // >> Call Site 32 <<
	.uleb128 .Ltmp134-.Ltmp133              //   Call between .Ltmp133 and .Ltmp134
	.uleb128 .Ltmp135-.Lfunc_begin0         //     jumps to .Ltmp135
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp136-.Lfunc_begin0         // >> Call Site 33 <<
	.uleb128 .Ltmp139-.Ltmp136              //   Call between .Ltmp136 and .Ltmp139
	.uleb128 .Ltmp140-.Lfunc_begin0         //     jumps to .Ltmp140
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp141-.Lfunc_begin0         // >> Call Site 34 <<
	.uleb128 .Ltmp142-.Ltmp141              //   Call between .Ltmp141 and .Ltmp142
	.uleb128 .Ltmp143-.Lfunc_begin0         //     jumps to .Ltmp143
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp144-.Lfunc_begin0         // >> Call Site 35 <<
	.uleb128 .Ltmp147-.Ltmp144              //   Call between .Ltmp144 and .Ltmp147
	.uleb128 .Ltmp148-.Lfunc_begin0         //     jumps to .Ltmp148
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp147-.Lfunc_begin0         // >> Call Site 36 <<
	.uleb128 .Ltmp149-.Ltmp147              //   Call between .Ltmp147 and .Ltmp149
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp149-.Lfunc_begin0         // >> Call Site 37 <<
	.uleb128 .Ltmp150-.Ltmp149              //   Call between .Ltmp149 and .Ltmp150
	.uleb128 .Ltmp151-.Lfunc_begin0         //     jumps to .Ltmp151
	.byte	9                               //   On action: 5
	.uleb128 .Ltmp152-.Lfunc_begin0         // >> Call Site 38 <<
	.uleb128 .Ltmp153-.Ltmp152              //   Call between .Ltmp152 and .Ltmp153
	.uleb128 .Ltmp154-.Lfunc_begin0         //     jumps to .Ltmp154
	.byte	9                               //   On action: 5
	.uleb128 .Ltmp155-.Lfunc_begin0         // >> Call Site 39 <<
	.uleb128 .Ltmp158-.Ltmp155              //   Call between .Ltmp155 and .Ltmp158
	.uleb128 .Ltmp159-.Lfunc_begin0         //     jumps to .Ltmp159
	.byte	9                               //   On action: 5
	.uleb128 .Ltmp158-.Lfunc_begin0         // >> Call Site 40 <<
	.uleb128 .Ltmp160-.Ltmp158              //   Call between .Ltmp158 and .Ltmp160
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp160-.Lfunc_begin0         // >> Call Site 41 <<
	.uleb128 .Ltmp161-.Ltmp160              //   Call between .Ltmp160 and .Ltmp161
	.uleb128 .Ltmp162-.Lfunc_begin0         //     jumps to .Ltmp162
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp163-.Lfunc_begin0         // >> Call Site 42 <<
	.uleb128 .Ltmp166-.Ltmp163              //   Call between .Ltmp163 and .Ltmp166
	.uleb128 .Ltmp167-.Lfunc_begin0         //     jumps to .Ltmp167
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp170-.Lfunc_begin0         // >> Call Site 43 <<
	.uleb128 .Ltmp171-.Ltmp170              //   Call between .Ltmp170 and .Ltmp171
	.uleb128 .Ltmp172-.Lfunc_begin0         //     jumps to .Ltmp172
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp173-.Lfunc_begin0         // >> Call Site 44 <<
	.uleb128 .Ltmp174-.Ltmp173              //   Call between .Ltmp173 and .Ltmp174
	.uleb128 .Ltmp175-.Lfunc_begin0         //     jumps to .Ltmp175
	.byte	5                               //   On action: 3
	.uleb128 .Ltmp176-.Lfunc_begin0         // >> Call Site 45 <<
	.uleb128 .Ltmp177-.Ltmp176              //   Call between .Ltmp176 and .Ltmp177
	.uleb128 .Ltmp178-.Lfunc_begin0         //     jumps to .Ltmp178
	.byte	5                               //   On action: 3
	.uleb128 .Ltmp189-.Lfunc_begin0         // >> Call Site 46 <<
	.uleb128 .Ltmp190-.Ltmp189              //   Call between .Ltmp189 and .Ltmp190
	.uleb128 .Ltmp191-.Lfunc_begin0         //     jumps to .Ltmp191
	.byte	11                              //   On action: 6
	.uleb128 .Ltmp192-.Lfunc_begin0         // >> Call Site 47 <<
	.uleb128 .Ltmp193-.Ltmp192              //   Call between .Ltmp192 and .Ltmp193
	.uleb128 .Ltmp194-.Lfunc_begin0         //     jumps to .Ltmp194
	.byte	11                              //   On action: 6
	.uleb128 .Ltmp193-.Lfunc_begin0         // >> Call Site 48 <<
	.uleb128 .Ltmp195-.Ltmp193              //   Call between .Ltmp193 and .Ltmp195
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp195-.Lfunc_begin0         // >> Call Site 49 <<
	.uleb128 .Ltmp198-.Ltmp195              //   Call between .Ltmp195 and .Ltmp198
	.uleb128 .Ltmp199-.Lfunc_begin0         //     jumps to .Ltmp199
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp202-.Lfunc_begin0         // >> Call Site 50 <<
	.uleb128 .Ltmp203-.Ltmp202              //   Call between .Ltmp202 and .Ltmp203
	.uleb128 .Ltmp204-.Lfunc_begin0         //     jumps to .Ltmp204
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp205-.Lfunc_begin0         // >> Call Site 51 <<
	.uleb128 .Ltmp206-.Ltmp205              //   Call between .Ltmp205 and .Ltmp206
	.uleb128 .Ltmp207-.Lfunc_begin0         //     jumps to .Ltmp207
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp208-.Lfunc_begin0         // >> Call Site 52 <<
	.uleb128 .Ltmp209-.Ltmp208              //   Call between .Ltmp208 and .Ltmp209
	.uleb128 .Ltmp210-.Lfunc_begin0         //     jumps to .Ltmp210
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp211-.Lfunc_begin0         // >> Call Site 53 <<
	.uleb128 .Ltmp212-.Ltmp211              //   Call between .Ltmp211 and .Ltmp212
	.uleb128 .Ltmp213-.Lfunc_begin0         //     jumps to .Ltmp213
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp329-.Lfunc_begin0         // >> Call Site 54 <<
	.uleb128 .Ltmp330-.Ltmp329              //   Call between .Ltmp329 and .Ltmp330
	.uleb128 .Ltmp331-.Lfunc_begin0         //     jumps to .Ltmp331
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp332-.Lfunc_begin0         // >> Call Site 55 <<
	.uleb128 .Ltmp333-.Ltmp332              //   Call between .Ltmp332 and .Ltmp333
	.uleb128 .Ltmp334-.Lfunc_begin0         //     jumps to .Ltmp334
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp335-.Lfunc_begin0         // >> Call Site 56 <<
	.uleb128 .Ltmp336-.Ltmp335              //   Call between .Ltmp335 and .Ltmp336
	.uleb128 .Ltmp337-.Lfunc_begin0         //     jumps to .Ltmp337
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp214-.Lfunc_begin0         // >> Call Site 57 <<
	.uleb128 .Ltmp217-.Ltmp214              //   Call between .Ltmp214 and .Ltmp217
	.uleb128 .Ltmp218-.Lfunc_begin0         //     jumps to .Ltmp218
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp219-.Lfunc_begin0         // >> Call Site 58 <<
	.uleb128 .Ltmp220-.Ltmp219              //   Call between .Ltmp219 and .Ltmp220
	.uleb128 .Ltmp221-.Lfunc_begin0         //     jumps to .Ltmp221
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp222-.Lfunc_begin0         // >> Call Site 59 <<
	.uleb128 .Ltmp223-.Ltmp222              //   Call between .Ltmp222 and .Ltmp223
	.uleb128 .Ltmp224-.Lfunc_begin0         //     jumps to .Ltmp224
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp225-.Lfunc_begin0         // >> Call Site 60 <<
	.uleb128 .Ltmp230-.Ltmp225              //   Call between .Ltmp225 and .Ltmp230
	.uleb128 .Ltmp231-.Lfunc_begin0         //     jumps to .Ltmp231
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp232-.Lfunc_begin0         // >> Call Site 61 <<
	.uleb128 .Ltmp233-.Ltmp232              //   Call between .Ltmp232 and .Ltmp233
	.uleb128 .Ltmp234-.Lfunc_begin0         //     jumps to .Ltmp234
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp235-.Lfunc_begin0         // >> Call Site 62 <<
	.uleb128 .Ltmp236-.Ltmp235              //   Call between .Ltmp235 and .Ltmp236
	.uleb128 .Ltmp237-.Lfunc_begin0         //     jumps to .Ltmp237
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp238-.Lfunc_begin0         // >> Call Site 63 <<
	.uleb128 .Ltmp243-.Ltmp238              //   Call between .Ltmp238 and .Ltmp243
	.uleb128 .Ltmp244-.Lfunc_begin0         //     jumps to .Ltmp244
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp245-.Lfunc_begin0         // >> Call Site 64 <<
	.uleb128 .Ltmp246-.Ltmp245              //   Call between .Ltmp245 and .Ltmp246
	.uleb128 .Ltmp247-.Lfunc_begin0         //     jumps to .Ltmp247
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp248-.Lfunc_begin0         // >> Call Site 65 <<
	.uleb128 .Ltmp249-.Ltmp248              //   Call between .Ltmp248 and .Ltmp249
	.uleb128 .Ltmp250-.Lfunc_begin0         //     jumps to .Ltmp250
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp251-.Lfunc_begin0         // >> Call Site 66 <<
	.uleb128 .Ltmp252-.Ltmp251              //   Call between .Ltmp251 and .Ltmp252
	.uleb128 .Ltmp253-.Lfunc_begin0         //     jumps to .Ltmp253
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp254-.Lfunc_begin0         // >> Call Site 67 <<
	.uleb128 .Ltmp257-.Ltmp254              //   Call between .Ltmp254 and .Ltmp257
	.uleb128 .Ltmp258-.Lfunc_begin0         //     jumps to .Ltmp258
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp259-.Lfunc_begin0         // >> Call Site 68 <<
	.uleb128 .Ltmp260-.Ltmp259              //   Call between .Ltmp259 and .Ltmp260
	.uleb128 .Ltmp261-.Lfunc_begin0         //     jumps to .Ltmp261
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp262-.Lfunc_begin0         // >> Call Site 69 <<
	.uleb128 .Ltmp265-.Ltmp262              //   Call between .Ltmp262 and .Ltmp265
	.uleb128 .Ltmp266-.Lfunc_begin0         //     jumps to .Ltmp266
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp267-.Lfunc_begin0         // >> Call Site 70 <<
	.uleb128 .Ltmp270-.Ltmp267              //   Call between .Ltmp267 and .Ltmp270
	.uleb128 .Ltmp271-.Lfunc_begin0         //     jumps to .Ltmp271
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp272-.Lfunc_begin0         // >> Call Site 71 <<
	.uleb128 .Ltmp273-.Ltmp272              //   Call between .Ltmp272 and .Ltmp273
	.uleb128 .Ltmp274-.Lfunc_begin0         //     jumps to .Ltmp274
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp275-.Lfunc_begin0         // >> Call Site 72 <<
	.uleb128 .Ltmp276-.Ltmp275              //   Call between .Ltmp275 and .Ltmp276
	.uleb128 .Ltmp277-.Lfunc_begin0         //     jumps to .Ltmp277
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp278-.Lfunc_begin0         // >> Call Site 73 <<
	.uleb128 .Ltmp279-.Ltmp278              //   Call between .Ltmp278 and .Ltmp279
	.uleb128 .Ltmp280-.Lfunc_begin0         //     jumps to .Ltmp280
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp281-.Lfunc_begin0         // >> Call Site 74 <<
	.uleb128 .Ltmp282-.Ltmp281              //   Call between .Ltmp281 and .Ltmp282
	.uleb128 .Ltmp283-.Lfunc_begin0         //     jumps to .Ltmp283
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp284-.Lfunc_begin0         // >> Call Site 75 <<
	.uleb128 .Ltmp287-.Ltmp284              //   Call between .Ltmp284 and .Ltmp287
	.uleb128 .Ltmp288-.Lfunc_begin0         //     jumps to .Ltmp288
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp289-.Lfunc_begin0         // >> Call Site 76 <<
	.uleb128 .Ltmp290-.Ltmp289              //   Call between .Ltmp289 and .Ltmp290
	.uleb128 .Ltmp291-.Lfunc_begin0         //     jumps to .Ltmp291
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp292-.Lfunc_begin0         // >> Call Site 77 <<
	.uleb128 .Ltmp293-.Ltmp292              //   Call between .Ltmp292 and .Ltmp293
	.uleb128 .Ltmp294-.Lfunc_begin0         //     jumps to .Ltmp294
	.byte	13                              //   On action: 7
	.uleb128 .Ltmp293-.Lfunc_begin0         // >> Call Site 78 <<
	.uleb128 .Ltmp295-.Ltmp293              //   Call between .Ltmp293 and .Ltmp295
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp295-.Lfunc_begin0         // >> Call Site 79 <<
	.uleb128 .Ltmp298-.Ltmp295              //   Call between .Ltmp295 and .Ltmp298
	.uleb128 .Ltmp299-.Lfunc_begin0         //     jumps to .Ltmp299
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp303-.Lfunc_begin0         // >> Call Site 80 <<
	.uleb128 .Ltmp304-.Ltmp303              //   Call between .Ltmp303 and .Ltmp304
	.uleb128 .Ltmp305-.Lfunc_begin0         //     jumps to .Ltmp305
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp306-.Lfunc_begin0         // >> Call Site 81 <<
	.uleb128 .Ltmp307-.Ltmp306              //   Call between .Ltmp306 and .Ltmp307
	.uleb128 .Ltmp308-.Lfunc_begin0         //     jumps to .Ltmp308
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp309-.Lfunc_begin0         // >> Call Site 82 <<
	.uleb128 .Ltmp310-.Ltmp309              //   Call between .Ltmp309 and .Ltmp310
	.uleb128 .Ltmp311-.Lfunc_begin0         //     jumps to .Ltmp311
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp312-.Lfunc_begin0         // >> Call Site 83 <<
	.uleb128 .Ltmp313-.Ltmp312              //   Call between .Ltmp312 and .Ltmp313
	.uleb128 .Ltmp314-.Lfunc_begin0         //     jumps to .Ltmp314
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp315-.Lfunc_begin0         // >> Call Site 84 <<
	.uleb128 .Ltmp316-.Ltmp315              //   Call between .Ltmp315 and .Ltmp316
	.uleb128 .Ltmp317-.Lfunc_begin0         //     jumps to .Ltmp317
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp318-.Lfunc_begin0         // >> Call Site 85 <<
	.uleb128 .Ltmp319-.Ltmp318              //   Call between .Ltmp318 and .Ltmp319
	.uleb128 .Ltmp320-.Lfunc_begin0         //     jumps to .Ltmp320
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp321-.Lfunc_begin0         // >> Call Site 86 <<
	.uleb128 .Ltmp322-.Ltmp321              //   Call between .Ltmp321 and .Ltmp322
	.uleb128 .Ltmp323-.Lfunc_begin0         //     jumps to .Ltmp323
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp324-.Lfunc_begin0         // >> Call Site 87 <<
	.uleb128 .Ltmp327-.Ltmp324              //   Call between .Ltmp324 and .Ltmp327
	.uleb128 .Ltmp328-.Lfunc_begin0         //     jumps to .Ltmp328
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp300-.Lfunc_begin0         // >> Call Site 88 <<
	.uleb128 .Ltmp201-.Ltmp300              //   Call between .Ltmp300 and .Ltmp201
	.uleb128 .Ltmp302-.Lfunc_begin0         //     jumps to .Ltmp302
	.byte	15                              //   On action: 8
	.uleb128 .Ltmp201-.Lfunc_begin0         // >> Call Site 89 <<
	.uleb128 .Ltmp179-.Ltmp201              //   Call between .Ltmp201 and .Ltmp179
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp179-.Lfunc_begin0         // >> Call Site 90 <<
	.uleb128 .Ltmp182-.Ltmp179              //   Call between .Ltmp179 and .Ltmp182
	.uleb128 .Ltmp183-.Lfunc_begin0         //     jumps to .Ltmp183
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp186-.Lfunc_begin0         // >> Call Site 91 <<
	.uleb128 .Ltmp187-.Ltmp186              //   Call between .Ltmp186 and .Ltmp187
	.uleb128 .Ltmp188-.Lfunc_begin0         //     jumps to .Ltmp188
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp184-.Lfunc_begin0         // >> Call Site 92 <<
	.uleb128 .Ltmp81-.Ltmp184               //   Call between .Ltmp184 and .Ltmp81
	.uleb128 .Ltmp302-.Lfunc_begin0         //     jumps to .Ltmp302
	.byte	15                              //   On action: 8
	.uleb128 .Ltmp81-.Lfunc_begin0          // >> Call Site 93 <<
	.uleb128 .Ltmp49-.Ltmp81                //   Call between .Ltmp81 and .Ltmp49
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp49-.Lfunc_begin0          // >> Call Site 94 <<
	.uleb128 .Ltmp50-.Ltmp49                //   Call between .Ltmp49 and .Ltmp50
	.uleb128 .Ltmp55-.Lfunc_begin0          //     jumps to .Ltmp55
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp50-.Lfunc_begin0          // >> Call Site 95 <<
	.uleb128 .Ltmp51-.Ltmp50                //   Call between .Ltmp50 and .Ltmp51
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp51-.Lfunc_begin0          // >> Call Site 96 <<
	.uleb128 .Ltmp54-.Ltmp51                //   Call between .Ltmp51 and .Ltmp54
	.uleb128 .Ltmp55-.Lfunc_begin0          //     jumps to .Ltmp55
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp58-.Lfunc_begin0          // >> Call Site 97 <<
	.uleb128 .Ltmp59-.Ltmp58                //   Call between .Ltmp58 and .Ltmp59
	.uleb128 .Ltmp60-.Lfunc_begin0          //     jumps to .Ltmp60
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp56-.Lfunc_begin0          // >> Call Site 98 <<
	.uleb128 .Ltmp57-.Ltmp56                //   Call between .Ltmp56 and .Ltmp57
	.uleb128 .Ltmp302-.Lfunc_begin0         //     jumps to .Ltmp302
	.byte	15                              //   On action: 8
	.uleb128 .Ltmp57-.Lfunc_begin0          // >> Call Site 99 <<
	.uleb128 .Lfunc_end0-.Ltmp57            //   Call between .Ltmp57 and .Lfunc_end0
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end0:
	.byte	0                               // >> Action Record 1 <<
                                        //   Cleanup
	.byte	0                               //   No further actions
	.byte	1                               // >> Action Record 2 <<
                                        //   Catch TypeInfo 1
	.byte	125                             //   Continue to action 1
	.byte	2                               // >> Action Record 3 <<
                                        //   Catch TypeInfo 2
	.byte	123                             //   Continue to action 1
	.byte	3                               // >> Action Record 4 <<
                                        //   Catch TypeInfo 3
	.byte	121                             //   Continue to action 1
	.byte	4                               // >> Action Record 5 <<
                                        //   Catch TypeInfo 4
	.byte	119                             //   Continue to action 1
	.byte	5                               // >> Action Record 6 <<
                                        //   Catch TypeInfo 5
	.byte	117                             //   Continue to action 1
	.byte	6                               // >> Action Record 7 <<
                                        //   Catch TypeInfo 6
	.byte	115                             //   Continue to action 1
	.byte	7                               // >> Action Record 8 <<
                                        //   Catch TypeInfo 7
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 7
.Ltmp491:                               // TypeInfo 6
	.xword	.L_ZTISt13runtime_error.DW.stub-.Ltmp491
.Ltmp492:                               // TypeInfo 5
	.xword	.L_ZTISt12out_of_range.DW.stub-.Ltmp492
.Ltmp493:                               // TypeInfo 4
	.xword	.L_ZTISt11logic_error.DW.stub-.Ltmp493
.Ltmp494:                               // TypeInfo 3
	.xword	.L_ZTISt12system_error.DW.stub-.Ltmp494
.Ltmp495:                               // TypeInfo 2
	.xword	.L_ZTISt9exception.DW.stub-.Ltmp495
.Ltmp496:                               // TypeInfo 1
	.xword	.L_ZTINSt8ios_base7failureE.DW.stub-.Ltmp496
.Lttbase0:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSs7replaceEN9__gnu_cxx17__normal_iteratorIPcSsEES2_mc,"axG",@progbits,_ZNSs7replaceEN9__gnu_cxx17__normal_iteratorIPcSsEES2_mc,comdat
	.weak	_ZNSs7replaceEN9__gnu_cxx17__normal_iteratorIPcSsEES2_mc // -- Begin function _ZNSs7replaceEN9__gnu_cxx17__normal_iteratorIPcSsEES2_mc
	.p2align	2
	.type	_ZNSs7replaceEN9__gnu_cxx17__normal_iteratorIPcSsEES2_mc,@function
_ZNSs7replaceEN9__gnu_cxx17__normal_iteratorIPcSsEES2_mc: // @_ZNSs7replaceEN9__gnu_cxx17__normal_iteratorIPcSsEES2_mc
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
	ldr	x8, [x0]
	sub	x2, x2, x1
	mov	x10, #-7                        // =0xfffffffffffffff9
	movk	x10, #16383, lsl #48
	ldur	x9, [x8, #-24]
	sub	x9, x2, x9
	add	x9, x9, x10
	cmp	x9, x3
	b.lo	.LBB1_6
// %bb.1:
	sub	x22, x1, x8
	mov	x20, x3
	mov	x19, x0
	mov	x1, x22
	mov	w21, w4
	bl	_ZNSs9_M_mutateEmmm
	cbz	x20, .LBB1_5
// %bb.2:
	ldr	x8, [x19]
	cmp	x20, #1
	b.ne	.LBB1_4
// %bb.3:
	strb	w21, [x8, x22]
	b	.LBB1_5
.LBB1_4:
	add	x0, x8, x22
	mov	w1, w21
	mov	x2, x20
	bl	memset
.LBB1_5:
	mov	x0, x19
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
.LBB1_6:
	.cfi_restore_state
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end1:
	.size	_ZNSs7replaceEN9__gnu_cxx17__normal_iteratorIPcSsEES2_mc, .Lfunc_end1-_ZNSs7replaceEN9__gnu_cxx17__normal_iteratorIPcSsEES2_mc
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSs3endEv,"axG",@progbits,_ZNSs3endEv,comdat
	.weak	_ZNSs3endEv                     // -- Begin function _ZNSs3endEv
	.p2align	2
	.type	_ZNSs3endEv,@function
_ZNSs3endEv:                            // @_ZNSs3endEv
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
	ldur	w9, [x8, #-8]
	tbnz	w9, #31, .LBB2_7
// %bb.1:
	ldur	x10, [x8, #-24]
	cbz	x10, .LBB2_7
// %bb.2:
	adrp	x10, __libc_single_threaded
	ldrb	w10, [x10, :lo12:__libc_single_threaded]
	cbnz	w10, .LBB2_4
// %bb.3:
	sub	x8, x8, #8
	ldar	w9, [x8]
.LBB2_4:
	cmp	w9, #1
	b.lt	.LBB2_6
// %bb.5:
	mov	x1, xzr
	mov	x2, xzr
	mov	x3, xzr
	mov	x19, x0
	bl	_ZNSs9_M_mutateEmmm
	mov	x0, x19
.LBB2_6:
	ldr	x8, [x0]
	mov	w9, #-1                         // =0xffffffff
	stur	w9, [x8, #-8]
.LBB2_7:
	ldur	x9, [x8, #-24]
	add	x0, x8, x9
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end2:
	.size	_ZNSs3endEv, .Lfunc_end2-_ZNSs3endEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSs6resizeEmc,"axG",@progbits,_ZNSs6resizeEmc,comdat
	.weak	_ZNSs6resizeEmc                 // -- Begin function _ZNSs6resizeEmc
	.p2align	2
	.type	_ZNSs6resizeEmc,@function
_ZNSs6resizeEmc:                        // @_ZNSs6resizeEmc
	.cfi_startproc
// %bb.0:
	mov	x8, #-6                         // =0xfffffffffffffffa
	movk	x8, #16383, lsl #48
	cmp	x1, x8
	b.hs	.LBB3_6
// %bb.1:
	ldr	x8, [x0]
	ldur	x9, [x8, #-24]
	subs	x8, x9, x1
	b.hs	.LBB3_3
// %bb.2:
	sub	x1, x1, x9
	b	_ZNSs6appendEmc
.LBB3_3:
	b.ls	.LBB3_5
// %bb.4:
	mov	x2, x8
	mov	x3, xzr
	b	_ZNSs9_M_mutateEmmm
.LBB3_5:
	ret
.LBB3_6:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end3:
	.size	_ZNSs6resizeEmc, .Lfunc_end3-_ZNSs6resizeEmc
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSs9push_backEc,"axG",@progbits,_ZNSs9push_backEc,comdat
	.weak	_ZNSs9push_backEc               // -- Begin function _ZNSs9push_backEc
	.p2align	2
	.type	_ZNSs9push_backEc,@function
_ZNSs9push_backEc:                      // @_ZNSs9push_backEc
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #80
	.cfi_def_cfa_offset 80
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	.cfi_remember_state
	mov	x19, x0
	ldr	x0, [x0]
	mov	w20, w1
	adrp	x22, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x22, x22, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	ldp	x9, x8, [x0, #-24]
	add	x21, x9, #1
	cmp	x21, x8
	b.hi	.LBB4_5
// %bb.1:
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB4_3
// %bb.2:
	ldur	w8, [x0, #-8]
	cmp	w8, #1
	b.ge	.LBB4_4
	b	.LBB4_12
.LBB4_3:
	sub	x8, x0, #8
	ldar	w8, [x8]
	ldr	x0, [x19]
	cmp	w8, #1
	b.lt	.LBB4_12
.LBB4_4:
	ldur	x8, [x0, #-16]
.LBB4_5:
	cmp	x8, x21
	b.hs	.LBB4_7
// %bb.6:
	mov	x8, x21
	b	.LBB4_10
.LBB4_7:
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB4_9
// %bb.8:
	ldur	w9, [x0, #-8]
	cmp	w9, #1
	b.ge	.LBB4_10
	b	.LBB4_12
.LBB4_9:
	sub	x9, x0, #8
	ldar	w9, [x9]
	ldr	x0, [x19]
	cmp	w9, #1
	b.lt	.LBB4_12
.LBB4_10:
	ldr	x9, [x0, #-24]!
	sub	x1, x29, #1
	sub	x2, x8, x9
	bl	_ZNSs4_Rep8_M_cloneERKSaIcEm
	ldr	x10, [x19]
	sub	x8, x10, #24
	cmp	x8, x22
	b.ne	.LBB4_15
.LBB4_11:
	str	x0, [x19]
.LBB4_12:
	ldur	x8, [x0, #-24]
	strb	w20, [x0, x8]
	ldr	x8, [x19]
	sub	x9, x8, #24
	cmp	x9, x22
	b.ne	.LBB4_14
.LBB4_13:
	.cfi_def_cfa wsp, 80
	ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #80
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB4_14:
	.cfi_restore_state
	stur	wzr, [x8, #-8]
	stur	x21, [x8, #-24]
	strb	wzr, [x8, x21]
	b	.LBB4_13
.LBB4_15:
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB4_17
// %bb.16:
	ldur	w9, [x10, #-8]
	sub	w11, w9, #1
	stur	w11, [x10, #-8]
	b	.LBB4_18
.LBB4_17:
	sub	x1, x10, #8
	stp	x8, x0, [sp, #8]                // 16-byte Folded Spill
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
	mov	w9, w0
	ldp	x8, x0, [sp, #8]                // 16-byte Folded Reload
.LBB4_18:
	cmp	w9, #0
	b.gt	.LBB4_11
// %bb.19:
	str	x0, [sp, #16]                   // 8-byte Folded Spill
	mov	x0, x8
	bl	_ZdlPv
	ldr	x0, [sp, #16]                   // 8-byte Folded Reload
	b	.LBB4_11
.Lfunc_end4:
	.size	_ZNSs9push_backEc, .Lfunc_end4-_ZNSs9push_backEc
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNKSs5rfindEPKcm,"axG",@progbits,_ZNKSs5rfindEPKcm,comdat
	.weak	_ZNKSs5rfindEPKcm               // -- Begin function _ZNKSs5rfindEPKcm
	.p2align	2
	.type	_ZNKSs5rfindEPKcm,@function
_ZNKSs5rfindEPKcm:                      // @_ZNKSs5rfindEPKcm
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
	mov	x21, x0
	mov	x0, x1
	mov	x20, x2
	mov	x19, x1
	bl	strlen
	ldr	x22, [x21]
	ldur	x8, [x22, #-24]
	subs	x8, x8, x0
	b.hs	.LBB5_2
// %bb.1:
	mov	x20, #-1                        // =0xffffffffffffffff
	b	.LBB5_5
.LBB5_2:
	cmp	x8, x20
	mov	x21, x0
	csel	x20, x8, x20, lo
	cbz	x0, .LBB5_5
.LBB5_3:                                // =>This Inner Loop Header: Depth=1
	add	x0, x22, x20
	mov	x1, x19
	mov	x2, x21
	bl	bcmp
	cbz	w0, .LBB5_5
// %bb.4:                               //   in Loop: Header=BB5_3 Depth=1
	sub	x20, x20, #1
	cmn	x20, #1
	b.ne	.LBB5_3
.LBB5_5:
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
	ret
.Lfunc_end5:
	.size	_ZNKSs5rfindEPKcm, .Lfunc_end5-_ZNKSs5rfindEPKcm
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNKSs13find_first_ofEPKcm,"axG",@progbits,_ZNKSs13find_first_ofEPKcm,comdat
	.weak	_ZNKSs13find_first_ofEPKcm      // -- Begin function _ZNKSs13find_first_ofEPKcm
	.p2align	2
	.type	_ZNKSs13find_first_ofEPKcm,@function
_ZNKSs13find_first_ofEPKcm:             // @_ZNKSs13find_first_ofEPKcm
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
	mov	x22, x0
	mov	x0, x1
	mov	x19, x2
	mov	x20, x1
	bl	strlen
	cbz	x0, .LBB6_5
// %bb.1:
	ldr	x22, [x22]
	ldur	x8, [x22, #-24]
	cmp	x8, x19
	csel	x23, x8, x19, hi
	b.ls	.LBB6_5
// %bb.2:
	mov	x21, x0
.LBB6_3:                                // =>This Inner Loop Header: Depth=1
	ldrb	w1, [x22, x19]
	mov	x0, x20
	mov	x2, x21
	bl	memchr
	cbnz	x0, .LBB6_6
// %bb.4:                               //   in Loop: Header=BB6_3 Depth=1
	add	x19, x19, #1
	cmp	x23, x19
	b.ne	.LBB6_3
.LBB6_5:
	mov	x19, #-1                        // =0xffffffffffffffff
.LBB6_6:
	mov	x0, x19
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
.Lfunc_end6:
	.size	_ZNKSs13find_first_ofEPKcm, .Lfunc_end6-_ZNKSs13find_first_ofEPKcm
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNKSs16find_last_not_ofEPKcm,"axG",@progbits,_ZNKSs16find_last_not_ofEPKcm,comdat
	.weak	_ZNKSs16find_last_not_ofEPKcm   // -- Begin function _ZNKSs16find_last_not_ofEPKcm
	.p2align	2
	.type	_ZNKSs16find_last_not_ofEPKcm,@function
_ZNKSs16find_last_not_ofEPKcm:          // @_ZNKSs16find_last_not_ofEPKcm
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
	mov	x21, x0
	mov	x0, x1
	mov	x20, x2
	mov	x19, x1
	bl	strlen
	ldr	x22, [x21]
	ldur	x8, [x22, #-24]
	cbz	x8, .LBB7_4
// %bb.1:
	sub	x8, x8, #1
	mov	x21, x0
	cmp	x8, x20
	csel	x20, x8, x20, lo
	cbz	x0, .LBB7_5
.LBB7_2:                                // =>This Inner Loop Header: Depth=1
	ldrb	w1, [x22, x20]
	mov	x0, x19
	mov	x2, x21
	bl	memchr
	cbz	x0, .LBB7_5
// %bb.3:                               //   in Loop: Header=BB7_2 Depth=1
	sub	x20, x20, #1
	cmn	x20, #1
	b.ne	.LBB7_2
	b	.LBB7_5
.LBB7_4:
	mov	x20, #-1                        // =0xffffffffffffffff
.LBB7_5:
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
	ret
.Lfunc_end7:
	.size	_ZNKSs16find_last_not_ofEPKcm, .Lfunc_end7-_ZNKSs16find_last_not_ofEPKcm
	.cfi_endproc
                                        // -- End function
	.section	.text._ZStssIcSt11char_traitsIcESaIcEEDTclsr8__detailE21__char_traits_cmp_catIT0_ELi0EEERKSbIT_S3_T1_ES9_,"axG",@progbits,_ZStssIcSt11char_traitsIcESaIcEEDTclsr8__detailE21__char_traits_cmp_catIT0_ELi0EEERKSbIT_S3_T1_ES9_,comdat
	.weak	_ZStssIcSt11char_traitsIcESaIcEEDTclsr8__detailE21__char_traits_cmp_catIT0_ELi0EEERKSbIT_S3_T1_ES9_ // -- Begin function _ZStssIcSt11char_traitsIcESaIcEEDTclsr8__detailE21__char_traits_cmp_catIT0_ELi0EEERKSbIT_S3_T1_ES9_
	.p2align	2
	.type	_ZStssIcSt11char_traitsIcESaIcEEDTclsr8__detailE21__char_traits_cmp_catIT0_ELi0EEERKSbIT_S3_T1_ES9_,@function
_ZStssIcSt11char_traitsIcESaIcEEDTclsr8__detailE21__char_traits_cmp_catIT0_ELi0EEERKSbIT_S3_T1_ES9_: // @_ZStssIcSt11char_traitsIcESaIcEEDTclsr8__detailE21__char_traits_cmp_catIT0_ELi0EEERKSbIT_S3_T1_ES9_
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
	ldr	x0, [x0]
	ldr	x1, [x1]
	ldur	x19, [x0, #-24]
	ldur	x20, [x1, #-24]
	cmp	x20, x19
	csel	x2, x20, x19, lo
	cbz	x2, .LBB8_2
// %bb.1:
	bl	memcmp
                                        // kill: def $w0 killed $w0 def $x0
	cbnz	w0, .LBB8_3
.LBB8_2:
	sub	x8, x19, x20
	mov	x9, #-2147483648                // =0xffffffff80000000
	cmp	x8, x9
	csel	x8, x8, x9, gt
	mov	w9, #2147483647                 // =0x7fffffff
	cmp	x8, x9
	csel	x0, x8, x9, lt
.LBB8_3:
	cmp	w0, #0
	mov	w8, #-1                         // =0xffffffff
	cneg	w8, w8, ge
	csel	w0, wzr, w8, eq
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end8:
	.size	_ZStssIcSt11char_traitsIcESaIcEEDTclsr8__detailE21__char_traits_cmp_catIT0_ELi0EEERKSbIT_S3_T1_ES9_, .Lfunc_end8-_ZStssIcSt11char_traitsIcESaIcEEDTclsr8__detailE21__char_traits_cmp_catIT0_ELi0EEERKSbIT_S3_T1_ES9_
	.cfi_endproc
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
.Lfunc_end9:
	.size	__clang_call_terminate, .Lfunc_end9-__clang_call_terminate
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSsC2ISaIcEEEPKcRKS0_,"axG",@progbits,_ZNSsC2ISaIcEEEPKcRKS0_,comdat
	.weak	_ZNSsC2ISaIcEEEPKcRKS0_         // -- Begin function _ZNSsC2ISaIcEEEPKcRKS0_
	.p2align	2
	.type	_ZNSsC2ISaIcEEEPKcRKS0_,@function
_ZNSsC2ISaIcEEEPKcRKS0_:                // @_ZNSsC2ISaIcEEEPKcRKS0_
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-64]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 64
	stp	x24, x23, [sp, #16]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
	mov	x29, sp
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
	cbz	x1, .LBB10_11
// %bb.1:
	mov	x19, x0
	mov	x0, x1
	mov	x21, x1
	bl	strlen
	adrp	x24, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x24, x24, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	cbz	x0, .LBB10_7
// %bb.2:
	mov	x8, #-6                         // =0xfffffffffffffffa
	mov	x20, x0
	movk	x8, #16383, lsl #48
	cmp	x0, x8
	b.hs	.LBB10_12
// %bb.3:
	cmp	x20, #4040
	mov	x22, x20
	b.lo	.LBB10_5
// %bb.4:
	add	w8, w20, #57
	mov	x9, #-7                         // =0xfffffffffffffff9
	and	x8, x8, #0xfff
	movk	x9, #16383, lsl #48
	sub	x8, x20, x8
	add	x8, x8, #1, lsl #12             // =4096
	cmp	x8, x9
	csel	x22, x8, x9, lo
.LBB10_5:
	add	x0, x22, #25
	bl	_Znwm
	mov	x23, x0
	cmp	x20, #1
	str	x22, [x0, #8]
	add	x22, x0, #24
	str	wzr, [x0, #16]
	b.ne	.LBB10_8
// %bb.6:
	ldrb	w8, [x21]
	strb	w8, [x22]
	cmp	x23, x24
	b.eq	.LBB10_9
	b	.LBB10_10
.LBB10_7:
	add	x22, x24, #24
	b	.LBB10_9
.LBB10_8:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	bl	memcpy
	cmp	x23, x24
	b.ne	.LBB10_10
.LBB10_9:
	str	x22, [x19]
	.cfi_def_cfa wsp, 64
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #64             // 16-byte Folded Reload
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
.LBB10_10:
	.cfi_restore_state
	str	wzr, [x23, #16]
	str	x20, [x23]
	strb	wzr, [x22, x20]
	b	.LBB10_9
.LBB10_11:
	adrp	x0, .L.str.30
	add	x0, x0, :lo12:.L.str.30
	bl	_ZSt19__throw_logic_errorPKc
.LBB10_12:
	adrp	x0, .L.str.31
	add	x0, x0, :lo12:.L.str.31
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end10:
	.size	_ZNSsC2ISaIcEEEPKcRKS0_, .Lfunc_end10-_ZNSsC2ISaIcEEEPKcRKS0_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSsD2Ev,"axG",@progbits,_ZNSsD2Ev,comdat
	.weak	_ZNSsD2Ev                       // -- Begin function _ZNSsD2Ev
	.p2align	2
	.type	_ZNSsD2Ev,@function
_ZNSsD2Ev:                              // @_ZNSsD2Ev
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
	ldr	x8, [x0]
	adrp	x9, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x9, x9, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	sub	x19, x8, #24
	cmp	x19, x9
	b.ne	.LBB11_2
.LBB11_1:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB11_2:
	.cfi_restore_state
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB11_4
// %bb.3:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB11_5
.LBB11_4:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB11_5:
	cmp	w0, #0
	b.gt	.LBB11_1
// %bb.6:
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.Lfunc_end11:
	.size	_ZNSsD2Ev, .Lfunc_end11-_ZNSsD2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt8ios_base7failureC2EPKcRKSt10error_code,"axG",@progbits,_ZNSt8ios_base7failureC2EPKcRKSt10error_code,comdat
	.weak	_ZNSt8ios_base7failureC2EPKcRKSt10error_code // -- Begin function _ZNSt8ios_base7failureC2EPKcRKSt10error_code
	.p2align	2
	.type	_ZNSt8ios_base7failureC2EPKcRKSt10error_code,@function
_ZNSt8ios_base7failureC2EPKcRKSt10error_code: // @_ZNSt8ios_base7failureC2EPKcRKSt10error_code
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	str	x19, [sp, #32]                  // 8-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	.cfi_remember_state
	mov	x19, x0
	add	x0, x29, #24
	sub	x2, x29, #1
	bl	_ZNSsC2ISaIcEEEPKcRKS0_
	add	x1, x29, #24
	mov	x0, x19
	bl	_ZNSt8ios_base7failureC2ERKSs
	ldr	x8, [x29, #24]
	adrp	x9, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x9, x9, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	sub	x19, x8, #24
	cmp	x19, x9
	b.ne	.LBB12_2
.LBB12_1:
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	ldr	x19, [sp, #32]                  // 8-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB12_2:
	.cfi_restore_state
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB12_4
// %bb.3:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB12_5
.LBB12_4:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB12_5:
	cmp	w0, #0
	b.gt	.LBB12_1
// %bb.6:
	mov	x0, x19
	bl	_ZdlPv
	b	.LBB12_1
.Lfunc_end12:
	.size	_ZNSt8ios_base7failureC2EPKcRKSt10error_code, .Lfunc_end12-_ZNSt8ios_base7failureC2EPKcRKSt10error_code
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt12system_errorC2ESt10error_codeRKSs,"axG",@progbits,_ZNSt12system_errorC2ESt10error_codeRKSs,comdat
	.weak	_ZNSt12system_errorC2ESt10error_codeRKSs // -- Begin function _ZNSt12system_errorC2ESt10error_codeRKSs
	.p2align	2
	.type	_ZNSt12system_errorC2ESt10error_codeRKSs,@function
_ZNSt12system_errorC2ESt10error_codeRKSs: // @_ZNSt12system_errorC2ESt10error_codeRKSs
.Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception1
// %bb.0:
	sub	sp, sp, #96
	.cfi_def_cfa_offset 96
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #48]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             // 16-byte Folded Spill
	add	x29, sp, #32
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
	ldr	x8, [x2]
	mov	x21, x0
	mov	x0, x2
	mov	x22, x3
	mov	x19, x2
	mov	x20, x1
	ldr	x9, [x8, #24]
	add	x8, sp, #8
	blr	x9
.Ltmp341:
	adrp	x2, .L.str.32
	add	x2, x2, :lo12:.L.str.32
	add	x0, sp, #8
	mov	x1, xzr
	mov	w3, #2                          // =0x2
	bl	_ZNSs6insertEmPKcm
.Ltmp342:
// %bb.1:
	adrp	x23, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x23, x23, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	ldr	x8, [x0]
	add	x24, x23, #24
	str	x24, [x0]
	ldr	x2, [x22]
	str	x8, [sp, #16]
	ldur	x3, [x2, #-24]
.Ltmp344:
	add	x0, sp, #16
	mov	x1, xzr
	bl	_ZNSs6insertEmPKcm
.Ltmp345:
// %bb.2:
	ldr	x8, [x0]
	str	x24, [x0]
	stur	x8, [x29, #-8]
.Ltmp347:
	sub	x1, x29, #8
	mov	x0, x21
	bl	_ZNSt13runtime_errorC2ERKSs
.Ltmp348:
// %bb.3:
	ldur	x8, [x29, #-8]
	sub	x22, x8, #24
	cmp	x22, x23
	b.ne	.LBB13_7
.LBB13_4:
	ldr	x8, [sp, #16]
	sub	x22, x8, #24
	cmp	x22, x23
	b.ne	.LBB13_9
.LBB13_5:
	ldr	x8, [sp, #8]
	sub	x22, x8, #24
	cmp	x22, x23
	b.ne	.LBB13_11
.LBB13_6:
	adrp	x8, _ZTVSt12system_error+16
	add	x8, x8, :lo12:_ZTVSt12system_error+16
	str	x8, [x21]
	stp	x20, x19, [x21, #16]
	.cfi_def_cfa wsp, 96
	ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #96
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
.LBB13_7:
	.cfi_restore_state
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB13_13
// %bb.8:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB13_14
.LBB13_9:
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB13_16
// %bb.10:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB13_17
.LBB13_11:
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB13_19
// %bb.12:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB13_20
.LBB13_13:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB13_14:
	cmp	w0, #0
	b.gt	.LBB13_4
// %bb.15:
	mov	x0, x22
	bl	_ZdlPv
	b	.LBB13_4
.LBB13_16:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB13_17:
	cmp	w0, #0
	b.gt	.LBB13_5
// %bb.18:
	mov	x0, x22
	bl	_ZdlPv
	b	.LBB13_5
.LBB13_19:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB13_20:
	cmp	w0, #0
	b.gt	.LBB13_6
// %bb.21:
	mov	x0, x22
	bl	_ZdlPv
	b	.LBB13_6
.LBB13_22:
.Ltmp349:
	mov	x19, x0
	sub	x0, x29, #8
	bl	_ZNSsD2Ev
	b	.LBB13_24
.LBB13_23:
.Ltmp346:
	mov	x19, x0
.LBB13_24:
	add	x0, sp, #16
	bl	_ZNSsD2Ev
	b	.LBB13_26
.LBB13_25:
.Ltmp343:
	mov	x19, x0
.LBB13_26:
	add	x0, sp, #8
	bl	_ZNSsD2Ev
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end13:
	.size	_ZNSt12system_errorC2ESt10error_codeRKSs, .Lfunc_end13-_ZNSt12system_errorC2ESt10error_codeRKSs
	.cfi_endproc
	.section	.gcc_except_table._ZNSt12system_errorC2ESt10error_codeRKSs,"aG",@progbits,_ZNSt12system_errorC2ESt10error_codeRKSs,comdat
	.p2align	2, 0x0
GCC_except_table13:
.Lexception1:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.uleb128 .Lfunc_begin1-.Lfunc_begin1    // >> Call Site 1 <<
	.uleb128 .Ltmp341-.Lfunc_begin1         //   Call between .Lfunc_begin1 and .Ltmp341
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp341-.Lfunc_begin1         // >> Call Site 2 <<
	.uleb128 .Ltmp342-.Ltmp341              //   Call between .Ltmp341 and .Ltmp342
	.uleb128 .Ltmp343-.Lfunc_begin1         //     jumps to .Ltmp343
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp344-.Lfunc_begin1         // >> Call Site 3 <<
	.uleb128 .Ltmp345-.Ltmp344              //   Call between .Ltmp344 and .Ltmp345
	.uleb128 .Ltmp346-.Lfunc_begin1         //     jumps to .Ltmp346
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp347-.Lfunc_begin1         // >> Call Site 4 <<
	.uleb128 .Ltmp348-.Ltmp347              //   Call between .Ltmp347 and .Ltmp348
	.uleb128 .Ltmp349-.Lfunc_begin1         //     jumps to .Ltmp349
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp348-.Lfunc_begin1         // >> Call Site 5 <<
	.uleb128 .Lfunc_end13-.Ltmp348          //   Call between .Ltmp348 and .Lfunc_end13
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end1:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code,"axG",@progbits,_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code,comdat
	.weak	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code // -- Begin function _ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code
	.p2align	2
	.type	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code,@function
_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code: // @_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code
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
	ldr	x8, [x1, #8]
	mov	x20, x0
	mov	x19, x1
	ldr	x9, [x8]
	mov	x0, x8
	ldr	x9, [x9, #16]
	blr	x9
	cbz	x0, .LBB14_2
// %bb.1:
	mov	x21, x0
	bl	strlen
	mov	x2, x0
	mov	x0, x20
	mov	x1, x21
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
	b	.LBB14_3
.LBB14_2:
	ldr	x8, [x20]
	ldur	x8, [x8, #-24]
	add	x0, x20, x8
	ldr	w8, [x0, #32]
	orr	w1, w8, #0x1
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.LBB14_3:
	ldr	x8, [x20]
	mov	w9, #58                         // =0x3a
	strb	w9, [x29, #28]
	ldur	x8, [x8, #-24]
	add	x8, x20, x8
	ldr	x8, [x8, #16]
	cbz	x8, .LBB14_5
// %bb.4:
	add	x1, x29, #28
	mov	x0, x20
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
	mov	x20, x0
	b	.LBB14_6
.LBB14_5:
	mov	x0, x20
	mov	w1, #58                         // =0x3a
	bl	_ZNSo3putEc
.LBB14_6:
	ldr	w1, [x19]
	mov	x0, x20
	bl	_ZNSolsEi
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
.Lfunc_end14:
	.size	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code, .Lfunc_end14-_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code
	.cfi_endproc
                                        // -- End function
	.section	.text._ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_,"axG",@progbits,_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_,comdat
	.weak	_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_ // -- Begin function _ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_
	.p2align	2
	.type	_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_,@function
_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_: // @_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_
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
	mov	x20, x0
	mov	x0, x1
	mov	x19, x1
	mov	x21, x8
	bl	strlen
	mov	x2, x0
	mov	x0, x20
	mov	x1, x19
	bl	_ZNSs6appendEPKcm
	adrp	x8, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x8, x8, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	ldr	x9, [x0]
	add	x8, x8, #24
	str	x9, [x21]
	str	x8, [x0]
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
.Lfunc_end15:
	.size	_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_, .Lfunc_end15-_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZSt4stoiRKSsPmi,"axG",@progbits,_ZSt4stoiRKSsPmi,comdat
	.weak	_ZSt4stoiRKSsPmi                // -- Begin function _ZSt4stoiRKSsPmi
	.p2align	2
	.type	_ZSt4stoiRKSsPmi,@function
_ZSt4stoiRKSsPmi:                       // @_ZSt4stoiRKSsPmi
.Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception2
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
	.cfi_remember_state
	ldr	x22, [x0]
	mov	w21, w2
	mov	x20, x1
	bl	__errno_location
	mov	x19, x0
	ldr	w23, [x0]
	str	wzr, [x0]
	add	x1, x29, #24
	mov	x0, x22
	mov	w2, w21
	bl	__isoc23_strtol
	ldr	x8, [x29, #24]
	subs	x8, x8, x22
	b.eq	.LBB16_8
// %bb.1:
	cmp	x0, w0, sxtw
	b.ne	.LBB16_10
// %bb.2:
	ldr	w9, [x19]
	cmp	w9, #34
	b.eq	.LBB16_10
// %bb.3:
	cbz	x20, .LBB16_5
// %bb.4:
	str	x8, [x20]
.LBB16_5:
	cbnz	w9, .LBB16_7
// %bb.6:
	str	w23, [x19]
.LBB16_7:
                                        // kill: def $w0 killed $w0 killed $x0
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
.LBB16_8:
	.cfi_restore_state
.Ltmp352:
	adrp	x0, .L.str.36
	add	x0, x0, :lo12:.L.str.36
	bl	_ZSt24__throw_invalid_argumentPKc
.Ltmp353:
// %bb.9:
.LBB16_10:
.Ltmp350:
	adrp	x0, .L.str.36
	add	x0, x0, :lo12:.L.str.36
	bl	_ZSt20__throw_out_of_rangePKc
.Ltmp351:
// %bb.11:
.LBB16_12:
.Ltmp354:
	ldr	w8, [x19]
	cbnz	w8, .LBB16_14
// %bb.13:
	str	w23, [x19]
.LBB16_14:
	bl	_Unwind_Resume
.Lfunc_end16:
	.size	_ZSt4stoiRKSsPmi, .Lfunc_end16-_ZSt4stoiRKSsPmi
	.cfi_endproc
	.section	.gcc_except_table._ZSt4stoiRKSsPmi,"aG",@progbits,_ZSt4stoiRKSsPmi,comdat
	.p2align	2, 0x0
GCC_except_table16:
.Lexception2:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end2-.Lcst_begin2
.Lcst_begin2:
	.uleb128 .Ltmp352-.Lfunc_begin2         // >> Call Site 1 <<
	.uleb128 .Ltmp351-.Ltmp352              //   Call between .Ltmp352 and .Ltmp351
	.uleb128 .Ltmp354-.Lfunc_begin2         //     jumps to .Ltmp354
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp351-.Lfunc_begin2         // >> Call Site 2 <<
	.uleb128 .Lfunc_end16-.Ltmp351          //   Call between .Ltmp351 and .Lfunc_end16
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end2:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNKSs6substrEmm,"axG",@progbits,_ZNKSs6substrEmm,comdat
	.weak	_ZNKSs6substrEmm                // -- Begin function _ZNKSs6substrEmm
	.p2align	2
	.type	_ZNKSs6substrEmm,@function
_ZNKSs6substrEmm:                       // @_ZNKSs6substrEmm
	.cfi_startproc
// %bb.0:
	ldr	x11, [x0]
	mov	x9, x2
	mov	x2, x1
	ldur	x3, [x11, #-24]
	cmp	x3, x1
	b.lo	.LBB17_2
// %bb.1:
	mov	x10, x0
	mov	x0, x8
	mov	x3, x9
	mov	x1, x10
	b	_ZNSsC2ERKSsmm
.LBB17_2:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x0, .L.str.34
	add	x0, x0, :lo12:.L.str.34
	adrp	x1, .L.str.41
	add	x1, x1, :lo12:.L.str.41
	bl	_ZSt24__throw_out_of_range_fmtPKcz
.Lfunc_end17:
	.size	_ZNKSs6substrEmm, .Lfunc_end17-_ZNKSs6substrEmm
	.cfi_endproc
                                        // -- End function
	.section	.text._ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_,"axG",@progbits,_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_,comdat
	.weak	_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_ // -- Begin function _ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_
	.p2align	2
	.type	_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_,@function
_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_: // @_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_
.Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception3
// %bb.0:
	sub	sp, sp, #96
	.cfi_def_cfa_offset 96
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	stp	x26, x25, [sp, #32]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #48]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             // 16-byte Folded Spill
	add	x29, sp, #16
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
	mov	x20, x1
	mov	x22, x0
	mov	x19, x8
	bl	strlen
	ldr	x20, [x20]
	adrp	x25, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x25, x25, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	ldr	x8, [x25, #8]
	mov	x23, x0
	add	x26, x25, #24
	ldur	x21, [x20, #-24]
	str	x26, [x19]
	add	x9, x21, x0
	cmp	x8, x9
	b.hs	.LBB18_2
// %bb.1:
	mov	x10, xzr
	b	.LBB18_6
.LBB18_2:
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB18_4
// %bb.3:
	ldr	w9, [x25, #16]
	cmp	w9, #1
	b.ge	.LBB18_5
	b	.LBB18_9
.LBB18_4:
	add	x9, x25, #16
	ldar	w9, [x9]
	cmp	w9, #1
	b.lt	.LBB18_9
.LBB18_5:
	ldr	x26, [x19]
	mov	x9, x8
	ldur	x10, [x26, #-24]
.LBB18_6:
	sub	x24, x26, #24
	sub	x2, x9, x10
.Ltmp355:
	sub	x1, x29, #1
	mov	x0, x24
	bl	_ZNSs4_Rep8_M_cloneERKSaIcEm
.Ltmp356:
// %bb.7:
	cmp	x24, x25
	b.ne	.LBB18_12
.LBB18_8:
	str	x0, [x19]
.LBB18_9:
.Ltmp357:
	mov	x0, x19
	mov	x1, x22
	mov	x2, x23
	bl	_ZNSs6appendEPKcm
.Ltmp358:
// %bb.10:
.Ltmp359:
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	bl	_ZNSs6appendEPKcm
.Ltmp360:
// %bb.11:
	.cfi_def_cfa wsp, 96
	ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #96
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
.LBB18_12:
	.cfi_restore_state
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB18_14
// %bb.13:
	ldur	w8, [x26, #-8]
	sub	w9, w8, #1
	stur	w9, [x26, #-8]
	b	.LBB18_15
.LBB18_14:
	sub	x1, x26, #8
	mov	x25, x0
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
	mov	w8, w0
	mov	x0, x25
.LBB18_15:
	cmp	w8, #0
	b.gt	.LBB18_8
// %bb.16:
	mov	x25, x0
	mov	x0, x24
	bl	_ZdlPv
	mov	x0, x25
	b	.LBB18_8
.LBB18_17:
.Ltmp361:
	mov	x20, x0
	mov	x0, x19
	bl	_ZNSsD2Ev
	mov	x0, x20
	bl	_Unwind_Resume
.Lfunc_end18:
	.size	_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_, .Lfunc_end18-_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_
	.cfi_endproc
	.section	.gcc_except_table._ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_,"aG",@progbits,_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_,comdat
	.p2align	2, 0x0
GCC_except_table18:
.Lexception3:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end3-.Lcst_begin3
.Lcst_begin3:
	.uleb128 .Ltmp355-.Lfunc_begin3         // >> Call Site 1 <<
	.uleb128 .Ltmp360-.Ltmp355              //   Call between .Ltmp355 and .Ltmp360
	.uleb128 .Ltmp361-.Lfunc_begin3         //     jumps to .Ltmp361
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp360-.Lfunc_begin3         // >> Call Site 2 <<
	.uleb128 .Lfunc_end18-.Ltmp360          //   Call between .Ltmp360 and .Lfunc_end18
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end3:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE,"axG",@progbits,_ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE,comdat
	.weak	_ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE // -- Begin function _ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE
	.p2align	2
	.type	_ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE,@function
_ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE: // @_ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE
.Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception4
// %bb.0:
	sub	sp, sp, #432
	.cfi_def_cfa_offset 432
	stp	x29, x30, [sp, #368]            // 16-byte Folded Spill
	stp	x28, x23, [sp, #384]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #400]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #416]            // 16-byte Folded Spill
	add	x29, sp, #368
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
	mov	x19, x0
	add	x0, sp, #16
	mov	x20, x1
	add	x21, sp, #16
	bl	_ZNSt19basic_ostringstreamIcSt11char_traitsIcESaIcEEC1Ev
	ldrb	w1, [x20, #8]
	ldr	x8, [sp, #16]
	strb	w1, [sp, #8]
	ldur	x8, [x8, #-24]
	add	x8, x21, x8
	ldr	x8, [x8, #16]
	cbz	x8, .LBB19_2
// %bb.1:
.Ltmp362:
	add	x0, sp, #16
	add	x1, sp, #8
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp363:
	b	.LBB19_3
.LBB19_2:
.Ltmp364:
	add	x0, sp, #16
	bl	_ZNSo3putEc
.Ltmp365:
.LBB19_3:
	ldr	x8, [x20]
	add	x21, sp, #16
	ldrb	w1, [x8]
	cbz	w1, .LBB19_15
// %bb.4:
	add	x22, x21, #16
	add	x23, x8, #1
	b	.LBB19_7
.LBB19_5:                               //   in Loop: Header=BB19_7 Depth=1
.Ltmp372:
	add	x0, sp, #16
	bl	_ZNSo3putEc
.Ltmp373:
.LBB19_6:                               //   in Loop: Header=BB19_7 Depth=1
	ldrb	w1, [x23], #1
	cbz	w1, .LBB19_15
.LBB19_7:                               // =>This Inner Loop Header: Depth=1
	ldrb	w9, [x20, #8]
	ldrb	w8, [x20, #9]
	cmp	w9, w1, uxtb
	b.eq	.LBB19_9
// %bb.8:                               //   in Loop: Header=BB19_7 Depth=1
	cmp	w8, w1, uxtb
	b.ne	.LBB19_13
.LBB19_9:                               //   in Loop: Header=BB19_7 Depth=1
	ldr	x9, [sp, #16]
	strb	w8, [sp, #8]
	ldur	x9, [x9, #-24]
	ldr	x9, [x22, x9]
	cbz	x9, .LBB19_11
// %bb.10:                              //   in Loop: Header=BB19_7 Depth=1
.Ltmp366:
	add	x0, sp, #16
	add	x1, sp, #8
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp367:
	b	.LBB19_12
.LBB19_11:                              //   in Loop: Header=BB19_7 Depth=1
.Ltmp368:
	add	x0, sp, #16
	mov	w1, w8
	bl	_ZNSo3putEc
.Ltmp369:
.LBB19_12:                              //   in Loop: Header=BB19_7 Depth=1
	ldurb	w1, [x23, #-1]
.LBB19_13:                              //   in Loop: Header=BB19_7 Depth=1
	ldr	x8, [sp, #16]
	strb	w1, [sp, #8]
	ldur	x8, [x8, #-24]
	ldr	x8, [x22, x8]
	cbz	x8, .LBB19_5
// %bb.14:                              //   in Loop: Header=BB19_7 Depth=1
.Ltmp370:
	add	x0, sp, #16
	add	x1, sp, #8
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp371:
	b	.LBB19_6
.LBB19_15:
	ldrb	w1, [x20, #8]
	ldr	x8, [sp, #16]
	strb	w1, [sp, #8]
	ldur	x8, [x8, #-24]
	add	x8, x21, x8
	ldr	x8, [x8, #16]
	cbz	x8, .LBB19_17
// %bb.16:
.Ltmp375:
	add	x0, sp, #16
	add	x1, sp, #8
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp376:
	b	.LBB19_18
.LBB19_17:
.Ltmp377:
	add	x0, sp, #16
	bl	_ZNSo3putEc
.Ltmp378:
.LBB19_18:
	add	x9, sp, #16
.Ltmp380:
	add	x8, sp, #8
	add	x0, x9, #8
	bl	_ZNKSt15basic_stringbufIcSt11char_traitsIcESaIcEE3strEv
.Ltmp381:
// %bb.19:
	ldr	x1, [sp, #8]
	ldur	x2, [x1, #-24]
.Ltmp383:
	mov	x0, x19
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp384:
// %bb.20:
	ldr	x8, [sp, #8]
	adrp	x21, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x21, x21, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	mov	x19, x0
	sub	x20, x8, #24
	cmp	x20, x21
	b.ne	.LBB19_23
.LBB19_21:
	adrp	x9, _ZTTSt19basic_ostringstreamIcSt11char_traitsIcESaIcEE
	add	x9, x9, :lo12:_ZTTSt19basic_ostringstreamIcSt11char_traitsIcESaIcEE
	ldr	x8, [sp, #96]
	ldr	x10, [x9]
	ldr	x9, [x9, #24]
	add	x22, sp, #16
	sub	x20, x8, #24
	str	x10, [sp, #16]
	cmp	x20, x21
	ldur	x10, [x10, #-24]
	str	x9, [x22, x10]
	adrp	x9, _ZTVSt15basic_stringbufIcSt11char_traitsIcESaIcEE+16
	add	x9, x9, :lo12:_ZTVSt15basic_stringbufIcSt11char_traitsIcESaIcEE+16
	str	x9, [sp, #24]
	b.ne	.LBB19_25
.LBB19_22:
	adrp	x8, _ZTVSt15basic_streambufIcSt11char_traitsIcEE+16
	add	x8, x8, :lo12:_ZTVSt15basic_streambufIcSt11char_traitsIcEE+16
	add	x0, x22, #64
	str	x8, [sp, #24]
	bl	_ZNSt6localeD1Ev
	add	x0, x22, #88
	bl	_ZNSt8ios_baseD2Ev
	mov	x0, x19
	.cfi_def_cfa wsp, 432
	ldp	x20, x19, [sp, #416]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #400]            // 16-byte Folded Reload
	ldp	x28, x23, [sp, #384]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #368]            // 16-byte Folded Reload
	add	sp, sp, #432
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
.LBB19_23:
	.cfi_restore_state
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB19_27
// %bb.24:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB19_28
.LBB19_25:
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB19_30
// %bb.26:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB19_31
.LBB19_27:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB19_28:
	cmp	w0, #0
	b.gt	.LBB19_21
// %bb.29:
	mov	x0, x20
	bl	_ZdlPv
	b	.LBB19_21
.LBB19_30:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB19_31:
	cmp	w0, #0
	b.gt	.LBB19_22
// %bb.32:
	mov	x0, x20
	bl	_ZdlPv
	b	.LBB19_22
.LBB19_33:
.Ltmp385:
	mov	x19, x0
	add	x0, sp, #8
	bl	_ZNSsD2Ev
	b	.LBB19_38
.LBB19_34:
.Ltmp382:
	b	.LBB19_37
.LBB19_35:
.Ltmp379:
	b	.LBB19_37
.LBB19_36:
.Ltmp374:
.LBB19_37:
	mov	x19, x0
.LBB19_38:
	add	x0, sp, #16
	bl	_ZNSt19basic_ostringstreamIcSt11char_traitsIcESaIcEED1Ev
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end19:
	.size	_ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE, .Lfunc_end19-_ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE,"aG",@progbits,_ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE,comdat
	.p2align	2, 0x0
GCC_except_table19:
.Lexception4:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end4-.Lcst_begin4
.Lcst_begin4:
	.uleb128 .Lfunc_begin4-.Lfunc_begin4    // >> Call Site 1 <<
	.uleb128 .Ltmp362-.Lfunc_begin4         //   Call between .Lfunc_begin4 and .Ltmp362
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp362-.Lfunc_begin4         // >> Call Site 2 <<
	.uleb128 .Ltmp365-.Ltmp362              //   Call between .Ltmp362 and .Ltmp365
	.uleb128 .Ltmp379-.Lfunc_begin4         //     jumps to .Ltmp379
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp372-.Lfunc_begin4         // >> Call Site 3 <<
	.uleb128 .Ltmp371-.Ltmp372              //   Call between .Ltmp372 and .Ltmp371
	.uleb128 .Ltmp374-.Lfunc_begin4         //     jumps to .Ltmp374
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp375-.Lfunc_begin4         // >> Call Site 4 <<
	.uleb128 .Ltmp378-.Ltmp375              //   Call between .Ltmp375 and .Ltmp378
	.uleb128 .Ltmp379-.Lfunc_begin4         //     jumps to .Ltmp379
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp380-.Lfunc_begin4         // >> Call Site 5 <<
	.uleb128 .Ltmp381-.Ltmp380              //   Call between .Ltmp380 and .Ltmp381
	.uleb128 .Ltmp382-.Lfunc_begin4         //     jumps to .Ltmp382
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp383-.Lfunc_begin4         // >> Call Site 6 <<
	.uleb128 .Ltmp384-.Ltmp383              //   Call between .Ltmp383 and .Ltmp384
	.uleb128 .Ltmp385-.Lfunc_begin4         //     jumps to .Ltmp385
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp384-.Lfunc_begin4         // >> Call Site 7 <<
	.uleb128 .Lfunc_end19-.Ltmp384          //   Call between .Ltmp384 and .Lfunc_end19
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end4:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZSt4stodRKSsPm,"axG",@progbits,_ZSt4stodRKSsPm,comdat
	.weak	_ZSt4stodRKSsPm                 // -- Begin function _ZSt4stodRKSsPm
	.p2align	2
	.type	_ZSt4stodRKSsPm,@function
_ZSt4stodRKSsPm:                        // @_ZSt4stodRKSsPm
.Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception5
// %bb.0:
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
	.cfi_remember_state
	ldr	x21, [x0]
	mov	x20, x1
	bl	__errno_location
	mov	x19, x0
	ldr	w22, [x0]
	str	wzr, [x0]
	add	x1, sp, #8
	mov	x0, x21
	bl	strtod
	ldr	x8, [sp, #8]
	subs	x8, x8, x21
	b.eq	.LBB20_7
// %bb.1:
	ldr	w9, [x19]
	cmp	w9, #34
	b.eq	.LBB20_9
// %bb.2:
	cbz	x20, .LBB20_4
// %bb.3:
	str	x8, [x20]
.LBB20_4:
	cbnz	w9, .LBB20_6
// %bb.5:
	str	w22, [x19]
.LBB20_6:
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
	ret
.LBB20_7:
	.cfi_restore_state
.Ltmp388:
	adrp	x0, .L.str.38
	add	x0, x0, :lo12:.L.str.38
	bl	_ZSt24__throw_invalid_argumentPKc
.Ltmp389:
// %bb.8:
.LBB20_9:
.Ltmp386:
	adrp	x0, .L.str.38
	add	x0, x0, :lo12:.L.str.38
	bl	_ZSt20__throw_out_of_rangePKc
.Ltmp387:
// %bb.10:
.LBB20_11:
.Ltmp390:
	ldr	w8, [x19]
	cbnz	w8, .LBB20_13
// %bb.12:
	str	w22, [x19]
.LBB20_13:
	bl	_Unwind_Resume
.Lfunc_end20:
	.size	_ZSt4stodRKSsPm, .Lfunc_end20-_ZSt4stodRKSsPm
	.cfi_endproc
	.section	.gcc_except_table._ZSt4stodRKSsPm,"aG",@progbits,_ZSt4stodRKSsPm,comdat
	.p2align	2, 0x0
GCC_except_table20:
.Lexception5:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end5-.Lcst_begin5
.Lcst_begin5:
	.uleb128 .Ltmp388-.Lfunc_begin5         // >> Call Site 1 <<
	.uleb128 .Ltmp387-.Ltmp388              //   Call between .Ltmp388 and .Ltmp387
	.uleb128 .Ltmp390-.Lfunc_begin5         //     jumps to .Ltmp390
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp387-.Lfunc_begin5         // >> Call Site 2 <<
	.uleb128 .Lfunc_end20-.Ltmp387          //   Call between .Ltmp387 and .Lfunc_end20
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end5:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt6bitsetILm5EEC2IcEEPKT_NSbIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_,"axG",@progbits,_ZNSt6bitsetILm5EEC2IcEEPKT_NSbIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_,comdat
	.weak	_ZNSt6bitsetILm5EEC2IcEEPKT_NSbIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_ // -- Begin function _ZNSt6bitsetILm5EEC2IcEEPKT_NSbIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_
	.p2align	2
	.type	_ZNSt6bitsetILm5EEC2IcEEPKT_NSbIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_,@function
_ZNSt6bitsetILm5EEC2IcEEPKT_NSbIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_: // @_ZNSt6bitsetILm5EEC2IcEEPKT_NSbIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_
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
	mov	w21, w4
	mov	w22, w3
	mov	x20, x1
	mov	x19, x0
	cmn	x2, #1
	str	xzr, [x0]
	b.eq	.LBB21_2
// %bb.1:
	cbnz	x2, .LBB21_3
	b	.LBB21_22
.LBB21_2:
	mov	x0, x20
	bl	strlen
	mov	x2, x0
	cbz	x2, .LBB21_22
.LBB21_3:
	ldrb	w11, [x20]
	and	w9, w22, #0xff
	cmp	x2, #5
	mov	w8, #5                          // =0x5
	and	w10, w21, #0xff
	csel	x8, x2, x8, lo
	cmp	w11, w9
	b.ne	.LBB21_5
// %bb.4:
	mov	x11, xzr
	cmp	x2, #1
	b.ne	.LBB21_7
	b	.LBB21_22
.LBB21_5:
	cmp	w11, w10
	b.ne	.LBB21_23
// %bb.6:
	sub	w11, w8, #1
	mov	w12, #1                         // =0x1
	lsl	x11, x12, x11
	str	x11, [x19]
	cmp	x2, #1
	b.eq	.LBB21_22
.LBB21_7:
	ldrb	w12, [x20, #1]
	cmp	w12, w9
	b.eq	.LBB21_10
// %bb.8:
	cmp	w12, w10
	b.ne	.LBB21_23
// %bb.9:
	add	w12, w8, #62
	mov	w13, #1                         // =0x1
	lsl	x12, x13, x12
	orr	x11, x12, x11
	str	x11, [x19]
.LBB21_10:
	cmp	x2, #2
	b.eq	.LBB21_22
// %bb.11:
	ldrb	w12, [x20, #2]
	cmp	w12, w9
	b.eq	.LBB21_14
// %bb.12:
	cmp	w12, w10
	b.ne	.LBB21_23
// %bb.13:
	add	w12, w8, #61
	mov	w13, #1                         // =0x1
	lsl	x12, x13, x12
	orr	x11, x12, x11
	str	x11, [x19]
.LBB21_14:
	cmp	x2, #3
	b.eq	.LBB21_22
// %bb.15:
	ldrb	w12, [x20, #3]
	cmp	w12, w9
	b.eq	.LBB21_18
// %bb.16:
	cmp	w12, w10
	b.ne	.LBB21_23
// %bb.17:
	add	w12, w8, #60
	mov	w13, #1                         // =0x1
	lsl	x12, x13, x12
	orr	x11, x12, x11
	str	x11, [x19]
.LBB21_18:
	cmp	x2, #4
	b.eq	.LBB21_22
// %bb.19:
	ldrb	w12, [x20, #4]
	cmp	w12, w9
	b.eq	.LBB21_22
// %bb.20:
	cmp	w12, w10
	b.ne	.LBB21_23
// %bb.21:
	add	w8, w8, #59
	mov	w9, #1                          // =0x1
	lsl	x8, x9, x8
	orr	x8, x8, x11
	str	x8, [x19]
.LBB21_22:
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
.LBB21_23:
	.cfi_restore_state
	adrp	x0, .L.str.49
	add	x0, x0, :lo12:.L.str.49
	bl	_ZSt24__throw_invalid_argumentPKc
.Lfunc_end21:
	.size	_ZNSt6bitsetILm5EEC2IcEEPKT_NSbIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_, .Lfunc_end21-_ZNSt6bitsetILm5EEC2IcEEPKT_NSbIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNKSt6bitsetILm5EE9to_stringEv,"axG",@progbits,_ZNKSt6bitsetILm5EE9to_stringEv,comdat
	.weak	_ZNKSt6bitsetILm5EE9to_stringEv // -- Begin function _ZNKSt6bitsetILm5EE9to_stringEv
	.p2align	2
	.type	_ZNKSt6bitsetILm5EE9to_stringEv,@function
_ZNKSt6bitsetILm5EE9to_stringEv:        // @_ZNKSt6bitsetILm5EE9to_stringEv
.Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception6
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
	.cfi_remember_state
	mov	x19, x8
	adrp	x8, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x8, x8, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	add	x8, x8, #24
	str	x8, [x19]
.Ltmp391:
	mov	x1, x19
	mov	w2, #48                         // =0x30
	mov	w3, #49                         // =0x31
	bl	_ZNKSt6bitsetILm5EE17_M_copy_to_stringIcSt11char_traitsIcESaIcEEEvRSbIT_T0_T1_ES5_S5_
.Ltmp392:
// %bb.1:
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB22_2:
	.cfi_restore_state
.Ltmp393:
	mov	x20, x0
	mov	x0, x19
	bl	_ZNSsD2Ev
	mov	x0, x20
	bl	_Unwind_Resume
.Lfunc_end22:
	.size	_ZNKSt6bitsetILm5EE9to_stringEv, .Lfunc_end22-_ZNKSt6bitsetILm5EE9to_stringEv
	.cfi_endproc
	.section	.gcc_except_table._ZNKSt6bitsetILm5EE9to_stringEv,"aG",@progbits,_ZNKSt6bitsetILm5EE9to_stringEv,comdat
	.p2align	2, 0x0
GCC_except_table22:
.Lexception6:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end6-.Lcst_begin6
.Lcst_begin6:
	.uleb128 .Ltmp391-.Lfunc_begin6         // >> Call Site 1 <<
	.uleb128 .Ltmp392-.Ltmp391              //   Call between .Ltmp391 and .Ltmp392
	.uleb128 .Ltmp393-.Lfunc_begin6         //     jumps to .Ltmp393
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp392-.Lfunc_begin6         // >> Call Site 2 <<
	.uleb128 .Lfunc_end22-.Ltmp392          //   Call between .Ltmp392 and .Lfunc_end22
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end6:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev,"axG",@progbits,_ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev,comdat
	.weak	_ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev // -- Begin function _ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev
	.p2align	2
	.type	_ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev,@function
_ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev: // @_ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev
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
	ldr	x8, [x0]
	adrp	x9, _ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE
	add	x9, x9, :lo12:_ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE
	sub	x19, x8, #24
	cmp	x19, x9
	b.ne	.LBB23_2
.LBB23_1:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB23_2:
	.cfi_restore_state
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB23_4
// %bb.3:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB23_5
.LBB23_4:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB23_5:
	cmp	w0, #0
	b.gt	.LBB23_1
// %bb.6:
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.Lfunc_end23:
	.size	_ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev, .Lfunc_end23-_ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev,"axG",@progbits,_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev,comdat
	.weak	_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev // -- Begin function _ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev
	.p2align	2
	.type	_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev,@function
_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev: // @_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev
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
	ldr	x8, [x0]
	adrp	x9, _ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE
	add	x9, x9, :lo12:_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE
	sub	x19, x8, #24
	cmp	x19, x9
	b.ne	.LBB24_2
.LBB24_1:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB24_2:
	.cfi_restore_state
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB24_4
// %bb.3:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB24_5
.LBB24_4:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB24_5:
	cmp	w0, #0
	b.gt	.LBB24_1
// %bb.6:
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.Lfunc_end24:
	.size	_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev, .Lfunc_end24-_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_,"axG",@progbits,_ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_,comdat
	.weak	_ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_ // -- Begin function _ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_
	.p2align	2
	.type	_ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_,@function
_ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_: // @_ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_
.Lfunc_begin7:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception7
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
	mov	x21, x0
	mov	w0, #16                         // =0x10
	mov	x19, x8
	bl	__cxa_allocate_exception
	adrp	x1, _ZTISt13runtime_error
	add	x1, x1, :lo12:_ZTISt13runtime_error
	adrp	x2, _ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv
	add	x2, x2, :lo12:_ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv
	mov	x20, x0
	bl	__cxa_init_primary_exception
	ldr	x0, [x21, #8]
	adrp	x8, _ZTVSt13runtime_error+16
	add	x8, x8, :lo12:_ZTVSt13runtime_error+16
	str	x8, [x20]
	ldur	w9, [x0, #-8]
	sub	x8, x0, #24
	tbnz	w9, #31, .LBB25_4
// %bb.1:
	adrp	x10, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x10, x10, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	cmp	x8, x10
	b.eq	.LBB25_5
// %bb.2:
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB25_7
// %bb.3:
	add	w8, w9, #1
	stur	w8, [x0, #-8]
	b	.LBB25_5
.LBB25_4:
.Ltmp394:
	add	x1, x29, #31
	mov	x0, x8
	mov	x2, xzr
	bl	_ZNSs4_Rep8_M_cloneERKSaIcEm
.Ltmp395:
.LBB25_5:
	str	x0, [x20, #8]
	mov	x0, x19
	mov	x1, x20
	bl	_ZNSt15__exception_ptr13exception_ptrC1EPv
.LBB25_6:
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
.LBB25_7:
	.cfi_restore_state
	sub	x1, x0, #8
	mov	x21, x0
	mov	w0, #1                          // =0x1
	bl	__aarch64_ldadd4_acq_rel
	mov	x0, x21
	b	.LBB25_5
.LBB25_8:
.Ltmp396:
	mov	x21, x0
	mov	x0, x20
	bl	_ZNSt9exceptionD2Ev
	mov	x0, x21
	bl	__cxa_begin_catch
	mov	x0, x20
	bl	__cxa_free_exception
	mov	x8, x19
	bl	_ZSt17current_exceptionv
.Ltmp397:
	bl	__cxa_end_catch
.Ltmp398:
	b	.LBB25_6
.LBB25_9:
.Ltmp399:
	bl	__clang_call_terminate
.Lfunc_end25:
	.size	_ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_, .Lfunc_end25-_ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_
	.cfi_endproc
	.section	.gcc_except_table._ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_,"aG",@progbits,_ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_,comdat
	.p2align	2, 0x0
GCC_except_table25:
.Lexception7:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase1-.Lttbaseref1
.Lttbaseref1:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end7-.Lcst_begin7
.Lcst_begin7:
	.uleb128 .Lfunc_begin7-.Lfunc_begin7    // >> Call Site 1 <<
	.uleb128 .Ltmp394-.Lfunc_begin7         //   Call between .Lfunc_begin7 and .Ltmp394
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp394-.Lfunc_begin7         // >> Call Site 2 <<
	.uleb128 .Ltmp395-.Ltmp394              //   Call between .Ltmp394 and .Ltmp395
	.uleb128 .Ltmp396-.Lfunc_begin7         //     jumps to .Ltmp396
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp395-.Lfunc_begin7         // >> Call Site 3 <<
	.uleb128 .Ltmp397-.Ltmp395              //   Call between .Ltmp395 and .Ltmp397
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp397-.Lfunc_begin7         // >> Call Site 4 <<
	.uleb128 .Ltmp398-.Ltmp397              //   Call between .Ltmp397 and .Ltmp398
	.uleb128 .Ltmp399-.Lfunc_begin7         //     jumps to .Ltmp399
	.byte	1                               //   On action: 1
.Lcst_end7:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase1:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZSt5asyncIZ4mainE3$_0JEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_
	.type	_ZSt5asyncIZ4mainE3$_0JEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_,@function
_ZSt5asyncIZ4mainE3$_0JEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_: // @"_ZSt5asyncIZ4mainE3$_0JEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_"
.Lfunc_begin8:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception8
// %bb.0:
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
	.cfi_remember_state
	mov	x19, x8
	stp	xzr, xzr, [sp]
.Ltmp400:
	mov	w0, #64                         // =0x40
	bl	_Znwm
.Ltmp401:
// %bb.1:
	movi	v0.2s, #1
	adrp	x8, _ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE+16
	add	x8, x8, :lo12:_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE+16
	mov	x20, x0
	str	x8, [x0]
	adrp	x8, _ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE+16
	mov	x21, x0
	str	xzr, [x0, #24]
	str	wzr, [x0, #32]
	str	x8, [x21, #16]!
	str	d0, [x0, #8]
	strb	wzr, [x0, #36]
	str	wzr, [x0, #40]
.Ltmp403:
	mov	w0, #16                         // =0x10
	bl	_Znwm
.Ltmp404:
// %bb.2:
	mov	x22, x0
	stp	xzr, xzr, [x0]
.Ltmp406:
	bl	_ZNSt13__future_base12_Result_baseC2Ev
.Ltmp407:
// %bb.3:
	adrp	x8, _ZTVNSt13__future_base7_ResultIvEE+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base7_ResultIvEE+16
	str	x22, [x20, #48]
	str	x8, [x22]
	adrp	x22, __libc_single_threaded
	ldrb	w8, [x22, :lo12:__libc_single_threaded]
	stp	x21, x20, [sp]
	stp	x21, x20, [x19]
	cbz	w8, .LBB26_5
// %bb.4:
	ldr	w8, [x20, #8]
	add	w8, w8, #1
	str	w8, [x20, #8]
	b	.LBB26_6
.LBB26_5:
	add	x1, x20, #8
	mov	w0, #1                          // =0x1
	bl	__aarch64_ldadd4_acq_rel
	ldr	x21, [x19]
	cbz	x21, .LBB26_15
.LBB26_6:
	add	x1, x21, #20
	mov	w0, #1                          // =0x1
	mov	w20, #1                         // =0x1
	bl	__aarch64_swp1_acq_rel
	cbnz	w0, .LBB26_16
// %bb.7:
	ldr	x19, [sp, #8]
	cbz	x19, .LBB26_12
// %bb.8:
	add	x8, x19, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB26_10
// %bb.9:
	ldr	x8, [x19]
	str	xzr, [x19, #8]
	mov	x0, x19
	ldr	x8, [x8, #16]
	blr	x8
	ldr	x8, [x19]
	ldr	x1, [x8, #24]
	mov	x0, x19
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
	br	x1
.LBB26_10:
	.cfi_restore_state
	.cfi_remember_state
	ldrb	w8, [x22, :lo12:__libc_single_threaded]
	cbz	w8, .LBB26_13
// %bb.11:
	sub	w8, w0, #1
	str	w8, [x19, #8]
	cmp	w0, #1
	b.eq	.LBB26_14
.LBB26_12:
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
	ret
.LBB26_13:
	.cfi_restore_state
	.cfi_remember_state
	add	x1, x19, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.ne	.LBB26_12
.LBB26_14:
	mov	x0, x19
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
	b	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
.LBB26_15:
	.cfi_restore_state
	mov	w20, #3                         // =0x3
.LBB26_16:
.Ltmp409:
	mov	w0, w20
	bl	_ZSt20__throw_future_errori
.Ltmp410:
// %bb.17:
.LBB26_18:
.Ltmp408:
	mov	x8, x22
	mov	x22, x0
	mov	x0, x8
	bl	_ZdlPv
	b	.LBB26_20
.LBB26_19:
.Ltmp405:
	mov	x22, x0
.LBB26_20:
	mov	x0, x21
	bl	_ZNSt13__future_base13_State_baseV2D2Ev
	mov	x0, x20
	bl	_ZdlPv
	b	.LBB26_23
.LBB26_21:
.Ltmp402:
	mov	x22, x0
	b	.LBB26_23
.LBB26_22:
.Ltmp411:
	mov	x22, x0
	mov	x0, x19
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
.LBB26_23:
	mov	x0, sp
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	mov	x0, x22
	bl	_Unwind_Resume
.Lfunc_end26:
	.size	_ZSt5asyncIZ4mainE3$_0JEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_, .Lfunc_end26-_ZSt5asyncIZ4mainE3$_0JEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table26:
.Lexception8:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end8-.Lcst_begin8
.Lcst_begin8:
	.uleb128 .Ltmp400-.Lfunc_begin8         // >> Call Site 1 <<
	.uleb128 .Ltmp401-.Ltmp400              //   Call between .Ltmp400 and .Ltmp401
	.uleb128 .Ltmp402-.Lfunc_begin8         //     jumps to .Ltmp402
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp403-.Lfunc_begin8         // >> Call Site 2 <<
	.uleb128 .Ltmp404-.Ltmp403              //   Call between .Ltmp403 and .Ltmp404
	.uleb128 .Ltmp405-.Lfunc_begin8         //     jumps to .Ltmp405
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp406-.Lfunc_begin8         // >> Call Site 3 <<
	.uleb128 .Ltmp407-.Ltmp406              //   Call between .Ltmp406 and .Ltmp407
	.uleb128 .Ltmp408-.Lfunc_begin8         //     jumps to .Ltmp408
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp407-.Lfunc_begin8         // >> Call Site 4 <<
	.uleb128 .Ltmp409-.Ltmp407              //   Call between .Ltmp407 and .Ltmp409
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp409-.Lfunc_begin8         // >> Call Site 5 <<
	.uleb128 .Ltmp410-.Ltmp409              //   Call between .Ltmp409 and .Ltmp410
	.uleb128 .Ltmp411-.Lfunc_begin8         //     jumps to .Ltmp411
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp410-.Lfunc_begin8         // >> Call Site 6 <<
	.uleb128 .Lfunc_end26-.Ltmp410          //   Call between .Ltmp410 and .Lfunc_end26
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end8:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt6futureIvE3getEv,"axG",@progbits,_ZNSt6futureIvE3getEv,comdat
	.weak	_ZNSt6futureIvE3getEv           // -- Begin function _ZNSt6futureIvE3getEv
	.p2align	2
	.type	_ZNSt6futureIvE3getEv,@function
_ZNSt6futureIvE3getEv:                  // @_ZNSt6futureIvE3getEv
.Lfunc_begin9:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception9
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
	mov	x20, x0
	str	x0, [sp, #8]
.Ltmp412:
	bl	_ZNKSt14__basic_futureIvE13_M_get_resultEv
.Ltmp413:
// %bb.1:
	ldr	x19, [x20, #8]
	stp	xzr, xzr, [x20]
	cbz	x19, .LBB27_6
// %bb.2:
	add	x8, x19, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB27_4
// %bb.3:
	ldr	x8, [x19]
	str	xzr, [x19, #8]
	mov	x0, x19
	ldr	x8, [x8, #16]
	blr	x8
	ldr	x8, [x19]
	ldr	x1, [x8, #24]
	mov	x0, x19
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	br	x1
.LBB27_4:
	.cfi_restore_state
	.cfi_remember_state
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB27_7
// %bb.5:
	sub	w8, w0, #1
	str	w8, [x19, #8]
	cmp	w0, #1
	b.eq	.LBB27_8
.LBB27_6:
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
.LBB27_7:
	.cfi_restore_state
	.cfi_remember_state
	add	x1, x19, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.ne	.LBB27_6
.LBB27_8:
	mov	x0, x19
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	b	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
.LBB27_9:
	.cfi_restore_state
.Ltmp414:
	mov	x19, x0
	add	x0, sp, #8
	bl	_ZNSt14__basic_futureIvE6_ResetD2Ev
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end27:
	.size	_ZNSt6futureIvE3getEv, .Lfunc_end27-_ZNSt6futureIvE3getEv
	.cfi_endproc
	.section	.gcc_except_table._ZNSt6futureIvE3getEv,"aG",@progbits,_ZNSt6futureIvE3getEv,comdat
	.p2align	2, 0x0
GCC_except_table27:
.Lexception9:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end9-.Lcst_begin9
.Lcst_begin9:
	.uleb128 .Ltmp412-.Lfunc_begin9         // >> Call Site 1 <<
	.uleb128 .Ltmp413-.Ltmp412              //   Call between .Ltmp412 and .Ltmp413
	.uleb128 .Ltmp414-.Lfunc_begin9         //     jumps to .Ltmp414
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp413-.Lfunc_begin9         // >> Call Site 2 <<
	.uleb128 .Lfunc_end27-.Ltmp413          //   Call between .Ltmp413 and .Lfunc_end27
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end9:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt14__basic_futureIvED2Ev,"axG",@progbits,_ZNSt14__basic_futureIvED2Ev,comdat
	.weak	_ZNSt14__basic_futureIvED2Ev    // -- Begin function _ZNSt14__basic_futureIvED2Ev
	.p2align	2
	.type	_ZNSt14__basic_futureIvED2Ev,@function
_ZNSt14__basic_futureIvED2Ev:           // @_ZNSt14__basic_futureIvED2Ev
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
	ldr	x19, [x0, #8]
	cbz	x19, .LBB28_5
// %bb.1:
	add	x8, x19, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB28_3
// %bb.2:
	ldr	x8, [x19]
	str	xzr, [x19, #8]
	mov	x0, x19
	ldr	x8, [x8, #16]
	blr	x8
	ldr	x8, [x19]
	ldr	x1, [x8, #24]
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	br	x1
.LBB28_3:
	.cfi_restore_state
	.cfi_remember_state
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB28_6
// %bb.4:
	sub	w8, w0, #1
	str	w8, [x19, #8]
	cmp	w0, #1
	b.eq	.LBB28_7
.LBB28_5:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB28_6:
	.cfi_restore_state
	add	x1, x19, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.ne	.LBB28_5
.LBB28_7:
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
.Lfunc_end28:
	.size	_ZNSt14__basic_futureIvED2Ev, .Lfunc_end28-_ZNSt14__basic_futureIvED2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev,"axG",@progbits,_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev,comdat
	.weak	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev // -- Begin function _ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev
	.p2align	2
	.type	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev,@function
_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev: // @_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev
.Lfunc_begin10:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception10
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
	.cfi_remember_state
	mov	x19, x0
	mov	w0, #40                         // =0x28
	bl	_Znwm
	mov	x20, x0
.Ltmp415:
	mov	x1, xzr
	bl	_ZNSt7codecvtIwc11__mbstate_tEC2Em
.Ltmp416:
// %bb.1:
	mov	w8, #1114111                    // =0x10ffff
	adrp	x9, _ZTVSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE+16
	add	x9, x9, :lo12:_ZTVSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE+16
	str	x8, [x20, #24]
	adrp	x8, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x8, x8, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	add	x8, x8, #24
	str	wzr, [x20, #32]
	stp	x20, x8, [x19]
	adrp	x8, _ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE
	add	x8, x8, :lo12:_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE
	add	x8, x8, #24
	str	x9, [x20]
	stp	xzr, xzr, [x19, #24]
	str	x8, [x19, #16]
	strh	wzr, [x19, #40]
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB29_2:
	.cfi_restore_state
.Ltmp417:
	mov	x19, x0
	mov	x0, x20
	bl	_ZdlPv
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end29:
	.size	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev, .Lfunc_end29-_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev,"aG",@progbits,_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev,comdat
	.p2align	2, 0x0
GCC_except_table29:
.Lexception10:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end10-.Lcst_begin10
.Lcst_begin10:
	.uleb128 .Lfunc_begin10-.Lfunc_begin10  // >> Call Site 1 <<
	.uleb128 .Ltmp415-.Lfunc_begin10        //   Call between .Lfunc_begin10 and .Ltmp415
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp415-.Lfunc_begin10        // >> Call Site 2 <<
	.uleb128 .Ltmp416-.Ltmp415              //   Call between .Ltmp415 and .Ltmp416
	.uleb128 .Ltmp417-.Lfunc_begin10        //     jumps to .Ltmp417
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp416-.Lfunc_begin10        // >> Call Site 3 <<
	.uleb128 .Lfunc_end29-.Ltmp416          //   Call between .Ltmp416 and .Lfunc_end29
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end10:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSbIwSt11char_traitsIwESaIwEED2Ev,"axG",@progbits,_ZNSbIwSt11char_traitsIwESaIwEED2Ev,comdat
	.weak	_ZNSbIwSt11char_traitsIwESaIwEED2Ev // -- Begin function _ZNSbIwSt11char_traitsIwESaIwEED2Ev
	.p2align	2
	.type	_ZNSbIwSt11char_traitsIwESaIwEED2Ev,@function
_ZNSbIwSt11char_traitsIwESaIwEED2Ev:    // @_ZNSbIwSt11char_traitsIwESaIwEED2Ev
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
	ldr	x8, [x0]
	adrp	x9, _ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE
	add	x9, x9, :lo12:_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE
	sub	x19, x8, #24
	cmp	x19, x9
	b.ne	.LBB30_2
.LBB30_1:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB30_2:
	.cfi_restore_state
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB30_4
// %bb.3:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB30_5
.LBB30_4:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB30_5:
	cmp	w0, #0
	b.gt	.LBB30_1
// %bb.6:
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.Lfunc_end30:
	.size	_ZNSbIwSt11char_traitsIwESaIwEED2Ev, .Lfunc_end30-_ZNSbIwSt11char_traitsIwESaIwEED2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev,"axG",@progbits,_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev,comdat
	.weak	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev // -- Begin function _ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev
	.p2align	2
	.type	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev,@function
_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev: // @_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev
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
	ldr	x9, [x0, #16]
	adrp	x8, _ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE
	add	x8, x8, :lo12:_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE
	sub	x19, x9, #24
	cmp	x19, x8
	b.ne	.LBB31_5
.LBB31_1:
	ldr	x9, [x0, #8]
	adrp	x8, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x8, x8, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	sub	x19, x9, #24
	cmp	x19, x8
	b.ne	.LBB31_7
.LBB31_2:
	ldr	x0, [x0]
	cbz	x0, .LBB31_4
// %bb.3:
	ldr	x8, [x0]
	ldr	x1, [x8, #8]
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	br	x1
.LBB31_4:
	.cfi_restore_state
	.cfi_remember_state
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB31_5:
	.cfi_restore_state
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB31_9
// %bb.6:
	ldur	w8, [x9, #-8]
	sub	w10, w8, #1
	stur	w10, [x9, #-8]
	b	.LBB31_10
.LBB31_7:
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB31_12
// %bb.8:
	ldur	w8, [x9, #-8]
	sub	w10, w8, #1
	stur	w10, [x9, #-8]
	b	.LBB31_13
.LBB31_9:
	sub	x1, x9, #8
	str	x0, [x29, #24]                  // 8-byte Folded Spill
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
	mov	w8, w0
	ldr	x0, [x29, #24]                  // 8-byte Folded Reload
.LBB31_10:
	cmp	w8, #0
	b.gt	.LBB31_1
// %bb.11:
	str	x0, [x29, #24]                  // 8-byte Folded Spill
	mov	x0, x19
	bl	_ZdlPv
	ldr	x0, [x29, #24]                  // 8-byte Folded Reload
	b	.LBB31_1
.LBB31_12:
	sub	x1, x9, #8
	str	x0, [x29, #24]                  // 8-byte Folded Spill
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
	mov	w8, w0
	ldr	x0, [x29, #24]                  // 8-byte Folded Reload
.LBB31_13:
	cmp	w8, #0
	b.gt	.LBB31_2
// %bb.14:
	str	x0, [x29, #24]                  // 8-byte Folded Spill
	mov	x0, x19
	bl	_ZdlPv
	ldr	x0, [x29, #24]                  // 8-byte Folded Reload
	b	.LBB31_2
.Lfunc_end31:
	.size	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev, .Lfunc_end31-_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN3CatD0Ev,"axG",@progbits,_ZN3CatD0Ev,comdat
	.weak	_ZN3CatD0Ev                     // -- Begin function _ZN3CatD0Ev
	.p2align	2
	.type	_ZN3CatD0Ev,@function
_ZN3CatD0Ev:                            // @_ZN3CatD0Ev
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
	bl	_ZNSt3_V214error_categoryD2Ev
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
	.size	_ZN3CatD0Ev, .Lfunc_end32-_ZN3CatD0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNK3Cat4nameEv,"axG",@progbits,_ZNK3Cat4nameEv,comdat
	.weak	_ZNK3Cat4nameEv                 // -- Begin function _ZNK3Cat4nameEv
	.p2align	2
	.type	_ZNK3Cat4nameEv,@function
_ZNK3Cat4nameEv:                        // @_ZNK3Cat4nameEv
	.cfi_startproc
// %bb.0:
	adrp	x0, .L.str.54
	add	x0, x0, :lo12:.L.str.54
	ret
.Lfunc_end33:
	.size	_ZNK3Cat4nameEv, .Lfunc_end33-_ZNK3Cat4nameEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNK3Cat7messageEi,"axG",@progbits,_ZNK3Cat7messageEi,comdat
	.weak	_ZNK3Cat7messageEi              // -- Begin function _ZNK3Cat7messageEi
	.p2align	2
	.type	_ZNK3Cat7messageEi,@function
_ZNK3Cat7messageEi:                     // @_ZNK3Cat7messageEi
.Lfunc_begin11:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception11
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
	mov	w0, w1
	mov	x20, x8
	add	x8, sp, #8
	bl	_ZSt9to_stringi
.Ltmp418:
	adrp	x2, .L.str.55
	add	x2, x2, :lo12:.L.str.55
	add	x0, sp, #8
	mov	x1, xzr
	mov	w3, #5                          // =0x5
	bl	_ZNSs6insertEmPKcm
.Ltmp419:
// %bb.1:
	adrp	x9, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x9, x9, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	ldr	x10, [x0]
	add	x8, x9, #24
	str	x8, [x0]
	ldr	x8, [sp, #8]
	str	x10, [x20]
	sub	x19, x8, #24
	cmp	x19, x9
	b.ne	.LBB34_3
.LBB34_2:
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
.LBB34_3:
	.cfi_restore_state
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB34_5
// %bb.4:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB34_6
.LBB34_5:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB34_6:
	cmp	w0, #0
	b.gt	.LBB34_2
// %bb.7:
	mov	x0, x19
	bl	_ZdlPv
	b	.LBB34_2
.LBB34_8:
.Ltmp420:
	mov	x19, x0
	add	x0, sp, #8
	bl	_ZNSsD2Ev
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end34:
	.size	_ZNK3Cat7messageEi, .Lfunc_end34-_ZNK3Cat7messageEi
	.cfi_endproc
	.section	.gcc_except_table._ZNK3Cat7messageEi,"aG",@progbits,_ZNK3Cat7messageEi,comdat
	.p2align	2, 0x0
GCC_except_table34:
.Lexception11:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end11-.Lcst_begin11
.Lcst_begin11:
	.uleb128 .Lfunc_begin11-.Lfunc_begin11  // >> Call Site 1 <<
	.uleb128 .Ltmp418-.Lfunc_begin11        //   Call between .Lfunc_begin11 and .Ltmp418
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp418-.Lfunc_begin11        // >> Call Site 2 <<
	.uleb128 .Ltmp419-.Ltmp418              //   Call between .Ltmp418 and .Ltmp419
	.uleb128 .Ltmp420-.Lfunc_begin11        //     jumps to .Ltmp420
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp419-.Lfunc_begin11        // >> Call Site 3 <<
	.uleb128 .Lfunc_end34-.Ltmp419          //   Call between .Ltmp419 and .Lfunc_end34
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end11:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSs4_Rep8_M_cloneERKSaIcEm,"axG",@progbits,_ZNSs4_Rep8_M_cloneERKSaIcEm,comdat
	.weak	_ZNSs4_Rep8_M_cloneERKSaIcEm    // -- Begin function _ZNSs4_Rep8_M_cloneERKSaIcEm
	.p2align	2
	.type	_ZNSs4_Rep8_M_cloneERKSaIcEm,@function
_ZNSs4_Rep8_M_cloneERKSaIcEm:           // @_ZNSs4_Rep8_M_cloneERKSaIcEm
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
	ldr	x19, [x0]
	mov	x9, #-6                         // =0xfffffffffffffffa
	movk	x9, #16383, lsl #48
	add	x8, x19, x2
	cmp	x8, x9
	b.hs	.LBB35_12
// %bb.1:
	ldr	x9, [x0, #8]
	mov	x20, x0
	lsl	x10, x9, #1
	cmp	x10, x8
	csel	x10, x10, x8, hi
	cmp	x8, x9
	csel	x21, x10, x8, hi
	cmp	x21, #4040
	ccmp	x21, x9, #0, hs
	b.ls	.LBB35_3
// %bb.2:
	add	w8, w21, #57
	mov	x9, #-7                         // =0xfffffffffffffff9
	and	x8, x8, #0xfff
	movk	x9, #16383, lsl #48
	sub	x8, x21, x8
	add	x8, x8, #1, lsl #12             // =4096
	cmp	x8, x9
	csel	x21, x8, x9, lo
.LBB35_3:
	adds	x0, x21, #25
	b.mi	.LBB35_10
// %bb.4:
	bl	_Znwm
	str	x21, [x0, #8]
	str	wzr, [x0, #16]
	cbz	x19, .LBB35_8
// %bb.5:
	cmp	x19, #1
	b.ne	.LBB35_7
// %bb.6:
	ldurb	w8, [x20, #24]
	sturb	w8, [x0, #24]
	b	.LBB35_8
.LBB35_7:
	mov	x21, x0
	add	x0, x0, #24
	add	x1, x20, #24
	mov	x2, x19
	bl	memcpy
	mov	x0, x21
.LBB35_8:
	adrp	x8, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x8, x8, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	cmp	x0, x8
	b.ne	.LBB35_11
.LBB35_9:
	add	x0, x0, #24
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
.LBB35_10:
	.cfi_restore_state
	bl	_ZSt17__throw_bad_allocv
.LBB35_11:
	add	x8, x0, x19
	str	wzr, [x0, #16]
	str	x19, [x0]
	strb	wzr, [x8, #24]
	b	.LBB35_9
.LBB35_12:
	adrp	x0, .L.str.31
	add	x0, x0, :lo12:.L.str.31
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end35:
	.size	_ZNSs4_Rep8_M_cloneERKSaIcEm, .Lfunc_end35-_ZNSs4_Rep8_M_cloneERKSaIcEm
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSs6insertEmPKcm,"axG",@progbits,_ZNSs6insertEmPKcm,comdat
	.weak	_ZNSs6insertEmPKcm              // -- Begin function _ZNSs6insertEmPKcm
	.p2align	2
	.type	_ZNSs6insertEmPKcm,@function
_ZNSs6insertEmPKcm:                     // @_ZNSs6insertEmPKcm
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
	.cfi_remember_state
	ldr	x8, [x0]
	mov	x20, x3
	mov	x21, x1
	ldur	x3, [x8, #-24]
	cmp	x3, x1
	b.lo	.LBB36_32
// %bb.1:
	mov	x9, #-7                         // =0xfffffffffffffff9
	movk	x9, #16383, lsl #48
	sub	x9, x9, x3
	cmp	x9, x20
	b.lo	.LBB36_33
// %bb.2:
	mov	x19, x0
	mov	x22, x2
	cmp	x8, x2
	b.hi	.LBB36_6
// %bb.3:
	add	x9, x8, x3
	cmp	x9, x22
	b.lo	.LBB36_6
// %bb.4:
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB36_13
// %bb.5:
	ldur	w8, [x8, #-8]
	cmp	w8, #1
	b.lt	.LBB36_14
.LBB36_6:
	mov	x0, x19
	mov	x1, x21
	mov	x2, xzr
	mov	x3, x20
	bl	_ZNSs9_M_mutateEmmm
	cbz	x20, .LBB36_12
// %bb.7:
	ldr	x8, [x19]
	cmp	x20, #1
	b.ne	.LBB36_9
// %bb.8:
	ldrb	w9, [x22]
	strb	w9, [x8, x21]
	b	.LBB36_12
.LBB36_9:
	add	x0, x8, x21
	mov	x1, x22
.LBB36_10:
	mov	x2, x20
.LBB36_11:
	bl	memcpy
.LBB36_12:
	mov	x0, x19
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
.LBB36_13:
	.cfi_restore_state
	sub	x8, x8, #8
	ldar	w8, [x8]
	cmp	w8, #1
	b.ge	.LBB36_6
.LBB36_14:
	ldr	x8, [x19]
	mov	x0, x19
	mov	x1, x21
	mov	x2, xzr
	mov	x3, x20
	sub	x23, x22, x8
	bl	_ZNSs9_M_mutateEmmm
	ldr	x8, [x19]
	add	x1, x8, x23
	add	x22, x8, x21
	add	x8, x1, x20
	cmp	x8, x22
	b.ls	.LBB36_19
// %bb.15:
	cmp	x23, x21
	b.ge	.LBB36_22
// %bb.16:
	subs	x21, x22, x1
	b.eq	.LBB36_27
// %bb.17:
	cmp	x21, #1
	b.ne	.LBB36_26
// %bb.18:
	ldrb	w8, [x1]
	strb	w8, [x22]
	b	.LBB36_27
.LBB36_19:
	cbz	x20, .LBB36_12
// %bb.20:
	cmp	x20, #1
	b.ne	.LBB36_25
// %bb.21:
	ldrb	w8, [x1]
	strb	w8, [x22]
	b	.LBB36_12
.LBB36_22:
	cbz	x20, .LBB36_12
// %bb.23:
	cmp	x20, #1
	b.ne	.LBB36_30
// %bb.24:
	ldrb	w8, [x8]
	strb	w8, [x22]
	b	.LBB36_12
.LBB36_25:
	mov	x0, x22
	b	.LBB36_10
.LBB36_26:
	mov	x0, x22
	mov	x2, x21
	bl	memcpy
.LBB36_27:
	subs	x2, x20, x21
	b.eq	.LBB36_12
// %bb.28:
	cmp	x2, #1
	b.ne	.LBB36_31
// %bb.29:
	ldrb	w8, [x22, x20]
	strb	w8, [x22, x21]
	b	.LBB36_12
.LBB36_30:
	mov	x0, x22
	mov	x1, x8
	b	.LBB36_10
.LBB36_31:
	add	x0, x22, x21
	add	x1, x22, x20
	b	.LBB36_11
.LBB36_32:
	adrp	x0, .L.str.34
	add	x0, x0, :lo12:.L.str.34
	adrp	x1, .L.str.33
	add	x1, x1, :lo12:.L.str.33
	mov	x2, x21
	bl	_ZSt24__throw_out_of_range_fmtPKcz
.LBB36_33:
	adrp	x0, .L.str.33
	add	x0, x0, :lo12:.L.str.33
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end36:
	.size	_ZNSs6insertEmPKcm, .Lfunc_end36-_ZNSs6insertEmPKcm
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSs9_M_mutateEmmm,"axG",@progbits,_ZNSs9_M_mutateEmmm,comdat
	.weak	_ZNSs9_M_mutateEmmm             // -- Begin function _ZNSs9_M_mutateEmmm
	.p2align	2
	.type	_ZNSs9_M_mutateEmmm,@function
_ZNSs9_M_mutateEmmm:                    // @_ZNSs9_M_mutateEmmm
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	stp	x28, x27, [sp, #32]             // 16-byte Folded Spill
	stp	x26, x25, [sp, #48]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #64]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #80]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             // 16-byte Folded Spill
	add	x29, sp, #16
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
	ldr	x24, [x0]
	sub	x8, x3, x2
	add	x27, x2, x1
	mov	x21, x3
	mov	x20, x2
	mov	x22, x1
	ldp	x28, x9, [x24, #-24]
	mov	x19, x0
	adrp	x23, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x23, x23, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	add	x26, x8, x28
	sub	x8, x28, x27
	cmp	x26, x9
	str	x8, [sp, #8]                    // 8-byte Folded Spill
	b.hi	.LBB37_4
// %bb.1:
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB37_16
// %bb.2:
	ldur	w8, [x24, #-8]
	cmp	w8, #1
	b.lt	.LBB37_17
.LBB37_3:
	ldr	x24, [x19]
.LBB37_4:
	mov	x8, #-6                         // =0xfffffffffffffffa
	movk	x8, #16383, lsl #48
	cmp	x26, x8
	b.hs	.LBB37_35
// %bb.5:
	ldur	x8, [x24, #-16]
	lsl	x9, x8, #1
	cmp	x9, x26
	csel	x9, x9, x26, hi
	cmp	x26, x8
	csel	x23, x9, x26, hi
	cmp	x23, #4040
	ccmp	x23, x8, #0, hs
	b.ls	.LBB37_7
// %bb.6:
	add	w8, w23, #57
	mov	x9, #-7                         // =0xfffffffffffffff9
	and	x8, x8, #0xfff
	movk	x9, #16383, lsl #48
	sub	x8, x23, x8
	add	x8, x8, #1, lsl #12             // =4096
	cmp	x8, x9
	csel	x23, x8, x9, lo
.LBB37_7:
	adds	x0, x23, #25
	b.mi	.LBB37_29
// %bb.8:
	bl	_Znwm
	mov	x25, x0
	str	x23, [x0, #8]
	adrp	x23, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x23, x23, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	str	wzr, [x0, #16]
	cbz	x22, .LBB37_12
// %bb.9:
	cmp	x22, #1
	b.ne	.LBB37_11
// %bb.10:
	ldrb	w8, [x24]
	sturb	w8, [x25, #24]
	b	.LBB37_12
.LBB37_11:
	add	x0, x25, #24
	mov	x1, x24
	mov	x2, x22
	bl	memcpy
.LBB37_12:
	ldr	x2, [sp, #8]                    // 8-byte Folded Reload
	cmp	x28, x27
	b.eq	.LBB37_23
// %bb.13:
	cbz	x2, .LBB37_23
// %bb.14:
	add	x8, x25, x22
	cmp	x2, #1
	add	x9, x24, x22
	add	x8, x8, x21
	b.ne	.LBB37_22
// %bb.15:
	ldrb	w9, [x9, x20]
	sturb	w9, [x8, #24]
	b	.LBB37_23
.LBB37_16:
	sub	x8, x24, #8
	ldar	w8, [x8]
	cmp	w8, #1
	b.ge	.LBB37_3
.LBB37_17:
	cmp	x21, x20
	b.eq	.LBB37_25
// %bb.18:
	cmp	x28, x27
	b.eq	.LBB37_25
// %bb.19:
	ldr	x8, [sp, #8]                    // 8-byte Folded Reload
	cbz	x8, .LBB37_25
// %bb.20:
	ldr	x8, [x19]
	ldr	x2, [sp, #8]                    // 8-byte Folded Reload
	cmp	x2, #1
	add	x8, x8, x22
	b.ne	.LBB37_27
// %bb.21:
	ldrb	w9, [x8, x20]
	strb	w9, [x8, x21]
	b	.LBB37_25
.LBB37_22:
	add	x0, x8, #24
	add	x1, x9, x20
	bl	memcpy
.LBB37_23:
	sub	x20, x24, #24
	cmp	x20, x23
	b.ne	.LBB37_30
.LBB37_24:
	add	x8, x25, #24
	str	x8, [x19]
.LBB37_25:
	ldr	x8, [x19]
	sub	x9, x8, #24
	cmp	x9, x23
	b.ne	.LBB37_28
.LBB37_26:
	.cfi_def_cfa wsp, 112
	ldp	x20, x19, [sp, #96]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             // 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             // 16-byte Folded Reload
	ldp	x28, x27, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #112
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
.LBB37_27:
	.cfi_restore_state
	add	x0, x8, x21
	add	x1, x8, x20
	bl	memmove
	b	.LBB37_25
.LBB37_28:
	stur	wzr, [x8, #-8]
	stur	x26, [x8, #-24]
	strb	wzr, [x8, x26]
	b	.LBB37_26
.LBB37_29:
	bl	_ZSt17__throw_bad_allocv
.LBB37_30:
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB37_32
// %bb.31:
	ldur	w0, [x24, #-8]
	sub	w8, w0, #1
	stur	w8, [x24, #-8]
	b	.LBB37_33
.LBB37_32:
	sub	x1, x24, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB37_33:
	cmp	w0, #0
	b.gt	.LBB37_24
// %bb.34:
	mov	x0, x20
	bl	_ZdlPv
	b	.LBB37_24
.LBB37_35:
	adrp	x0, .L.str.31
	add	x0, x0, :lo12:.L.str.31
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end37:
	.size	_ZNSs9_M_mutateEmmm, .Lfunc_end37-_ZNSs9_M_mutateEmmm
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSs6appendEPKcm,"axG",@progbits,_ZNSs6appendEPKcm,comdat
	.weak	_ZNSs6appendEPKcm               // -- Begin function _ZNSs6appendEPKcm
	.p2align	2
	.type	_ZNSs6appendEPKcm,@function
_ZNSs6appendEPKcm:                      // @_ZNSs6appendEPKcm
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #80
	.cfi_def_cfa_offset 80
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	str	x23, [sp, #32]                  // 8-byte Folded Spill
	stp	x22, x21, [sp, #48]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             // 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	.cfi_remember_state
	mov	x19, x0
	cbz	x2, .LBB38_29
// %bb.1:
	ldr	x0, [x19]
	mov	x9, #-7                         // =0xfffffffffffffff9
	mov	x20, x2
	movk	x9, #16383, lsl #48
	ldur	x8, [x0, #-24]
	sub	x9, x9, x8
	cmp	x9, x2
	b.lo	.LBB38_41
// %bb.2:
	ldur	x9, [x0, #-16]
	add	x21, x8, x20
	adrp	x22, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x22, x22, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	cmp	x21, x9
	b.hi	.LBB38_6
// %bb.3:
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB38_5
// %bb.4:
	ldur	w8, [x0, #-8]
	cmp	w8, #1
	b.ge	.LBB38_6
	b	.LBB38_25
.LBB38_5:
	sub	x8, x0, #8
	ldar	w8, [x8]
	ldr	x0, [x19]
	cmp	w8, #1
	b.lt	.LBB38_25
.LBB38_6:
	cmp	x0, x1
	b.hi	.LBB38_8
// %bb.7:
	ldur	x9, [x0, #-24]
	add	x8, x0, x9
	cmp	x8, x1
	b.hs	.LBB38_14
.LBB38_8:
	ldur	x8, [x0, #-16]
	cmp	x8, x21
	b.hs	.LBB38_10
// %bb.9:
	mov	x23, x1
	mov	x8, x21
	b	.LBB38_12
.LBB38_10:
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB38_16
// %bb.11:
	ldur	w9, [x0, #-8]
	mov	x23, x1
	cmp	w9, #1
	b.lt	.LBB38_17
.LBB38_12:
	ldr	x9, [x0, #-24]!
	add	x1, x29, #30
	sub	x2, x8, x9
	bl	_ZNSs4_Rep8_M_cloneERKSaIcEm
	ldr	x10, [x19]
	mov	x1, x23
	sub	x8, x10, #24
	cmp	x8, x22
	b.ne	.LBB38_31
.LBB38_13:
	str	x0, [x19]
	b	.LBB38_25
.LBB38_14:
	ldur	x8, [x0, #-16]
	sub	x23, x1, x0
	cmp	x8, x21
	b.hs	.LBB38_18
// %bb.15:
	mov	x8, x21
	b	.LBB38_22
.LBB38_16:
	sub	x9, x0, #8
	mov	x23, x1
	ldar	w9, [x9]
	ldr	x0, [x19]
	cmp	w9, #1
	b.ge	.LBB38_12
.LBB38_17:
	mov	x1, x23
	b	.LBB38_25
.LBB38_18:
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB38_20
// %bb.19:
	ldur	w9, [x0, #-8]
	cmp	w9, #1
	b.ge	.LBB38_21
	b	.LBB38_24
.LBB38_20:
	sub	x9, x0, #8
	ldar	w9, [x9]
	ldr	x0, [x19]
	cmp	w9, #1
	b.lt	.LBB38_24
.LBB38_21:
	ldur	x9, [x0, #-24]
.LBB38_22:
	sub	x0, x0, #24
	sub	x2, x8, x9
	add	x1, x29, #31
	bl	_ZNSs4_Rep8_M_cloneERKSaIcEm
	ldr	x8, [x19]
	sub	x9, x8, #24
	cmp	x9, x22
	b.ne	.LBB38_36
.LBB38_23:
	str	x0, [x19]
.LBB38_24:
	add	x1, x0, x23
.LBB38_25:
	ldur	x8, [x0, #-24]
	cmp	x20, #1
	b.ne	.LBB38_27
// %bb.26:
	ldrb	w9, [x1]
	strb	w9, [x0, x8]
	b	.LBB38_28
.LBB38_27:
	add	x0, x0, x8
	mov	x2, x20
	bl	memcpy
.LBB38_28:
	ldr	x8, [x19]
	sub	x9, x8, #24
	cmp	x9, x22
	b.ne	.LBB38_30
.LBB38_29:
	mov	x0, x19
	.cfi_def_cfa wsp, 80
	ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
	ldr	x23, [sp, #32]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #80
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB38_30:
	.cfi_restore_state
	stur	wzr, [x8, #-8]
	stur	x21, [x8, #-24]
	strb	wzr, [x8, x21]
	b	.LBB38_29
.LBB38_31:
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB38_33
// %bb.32:
	ldur	w9, [x10, #-8]
	sub	w11, w9, #1
	stur	w11, [x10, #-8]
	b	.LBB38_34
.LBB38_33:
	sub	x9, x10, #8
	stp	x1, x0, [sp]                    // 16-byte Folded Spill
	mov	w0, #-1                         // =0xffffffff
	mov	x1, x9
	mov	x23, x8
	bl	__aarch64_ldadd4_acq_rel
	mov	w9, w0
	ldp	x1, x0, [sp]                    // 16-byte Folded Reload
	mov	x8, x23
.LBB38_34:
	cmp	w9, #0
	b.gt	.LBB38_13
// %bb.35:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	mov	x0, x8
	mov	x23, x1
	bl	_ZdlPv
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	mov	x1, x23
	b	.LBB38_13
.LBB38_36:
	stp	x9, x0, [sp]                    // 16-byte Folded Spill
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB38_38
// %bb.37:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB38_39
.LBB38_38:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB38_39:
	cmp	w0, #0
	ldp	x8, x0, [sp]                    // 16-byte Folded Reload
	b.gt	.LBB38_23
// %bb.40:
	mov	x0, x8
	bl	_ZdlPv
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	b	.LBB38_23
.LBB38_41:
	adrp	x0, .L.str.35
	add	x0, x0, :lo12:.L.str.35
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end38:
	.size	_ZNSs6appendEPKcm, .Lfunc_end38-_ZNSs6appendEPKcm
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN9__gnu_cxx12__to_xstringISscEET_PFiPT0_mPKS2_St9__va_listEmS5_z,"axG",@progbits,_ZN9__gnu_cxx12__to_xstringISscEET_PFiPT0_mPKS2_St9__va_listEmS5_z,comdat
	.weak	_ZN9__gnu_cxx12__to_xstringISscEET_PFiPT0_mPKS2_St9__va_listEmS5_z // -- Begin function _ZN9__gnu_cxx12__to_xstringISscEET_PFiPT0_mPKS2_St9__va_listEmS5_z
	.p2align	2
	.type	_ZN9__gnu_cxx12__to_xstringISscEET_PFiPT0_mPKS2_St9__va_listEmS5_z,@function
_ZN9__gnu_cxx12__to_xstringISscEET_PFiPT0_mPKS2_St9__va_listEmS5_z: // @_ZN9__gnu_cxx12__to_xstringISscEET_PFiPT0_mPKS2_St9__va_listEmS5_z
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
	sub	sp, sp, #240
	add	x10, x1, #15
	mov	x19, x8
	mov	x8, sp
	and	x10, x10, #0xfffffffffffffff0
	mov	x9, x0
	stp	x3, x4, [x29, #-104]
	sub	x20, x8, x10
	stp	x5, x6, [x29, #-88]
	stur	x7, [x29, #-72]
	stp	q0, q1, [x29, #-240]
	stp	q2, q3, [x29, #-208]
	stp	q4, q5, [x29, #-176]
	stp	q6, q7, [x29, #-144]
	mov	sp, x20
	mov	x8, #-40                        // =0xffffffffffffffd8
	sub	x10, x29, #240
	sub	x11, x29, #104
	movk	x8, #65408, lsl #32
	add	x10, x10, #128
	sub	x3, x29, #64
	stp	x10, x8, [x29, #-16]
	add	x8, x11, #40
	add	x10, x29, #80
	stp	x10, x8, [x29, #-32]
	mov	x0, x20
	ldp	q1, q0, [x29, #-32]
	stp	q1, q0, [x29, #-64]
	blr	x9
	adrp	x24, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x24, x24, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	cbz	w0, .LBB39_6
// %bb.1:
	mov	w22, w0
	tbnz	w0, #31, .LBB39_10
// %bb.2:
	sxtw	x21, w22
	cmp	w22, #4040
	mov	x25, x21
	b.lo	.LBB39_4
// %bb.3:
	add	w8, w21, #57
	mov	x9, #-7                         // =0xfffffffffffffff9
	and	x8, x8, #0xfff
	movk	x9, #16383, lsl #48
	sub	x8, x21, x8
	add	x8, x8, #1, lsl #12             // =4096
	cmp	x8, x9
	csel	x25, x8, x9, lo
.LBB39_4:
	add	x0, x25, #25
	bl	_Znwm
	mov	x23, x0
	cmp	w22, #1
	add	x22, x0, #24
	str	x25, [x0, #8]
	str	wzr, [x0, #16]
	b.ne	.LBB39_7
// %bb.5:
	ldrb	w8, [x20]
	strb	w8, [x22]
	cmp	x23, x24
	b.eq	.LBB39_8
	b	.LBB39_9
.LBB39_6:
	add	x22, x24, #24
	b	.LBB39_8
.LBB39_7:
	mov	x0, x22
	mov	x1, x20
	mov	x2, x21
	bl	memcpy
	cmp	x23, x24
	b.ne	.LBB39_9
.LBB39_8:
	str	x22, [x19]
	mov	sp, x29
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
.LBB39_9:
	.cfi_restore_state
	str	wzr, [x23, #16]
	str	x21, [x23]
	strb	wzr, [x22, x21]
	b	.LBB39_8
.LBB39_10:
	adrp	x0, .L.str.31
	add	x0, x0, :lo12:.L.str.31
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end39:
	.size	_ZN9__gnu_cxx12__to_xstringISscEET_PFiPT0_mPKS2_St9__va_listEmS5_z, .Lfunc_end39-_ZN9__gnu_cxx12__to_xstringISscEET_PFiPT0_mPKS2_St9__va_listEmS5_z
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSbIDsSt11char_traitsIDsESaIDsEE6appendEPKDsm,"axG",@progbits,_ZNSbIDsSt11char_traitsIDsESaIDsEE6appendEPKDsm,comdat
	.weak	_ZNSbIDsSt11char_traitsIDsESaIDsEE6appendEPKDsm // -- Begin function _ZNSbIDsSt11char_traitsIDsESaIDsEE6appendEPKDsm
	.p2align	2
	.type	_ZNSbIDsSt11char_traitsIDsESaIDsEE6appendEPKDsm,@function
_ZNSbIDsSt11char_traitsIDsESaIDsEE6appendEPKDsm: // @_ZNSbIDsSt11char_traitsIDsESaIDsEE6appendEPKDsm
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #80
	.cfi_def_cfa_offset 80
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	str	x23, [sp, #32]                  // 8-byte Folded Spill
	stp	x22, x21, [sp, #48]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             // 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	.cfi_remember_state
	mov	x19, x0
	cbz	x2, .LBB40_29
// %bb.1:
	ldr	x0, [x19]
	mov	x9, #2305843009213693948        // =0x1ffffffffffffffc
	mov	x20, x2
	ldur	x8, [x0, #-24]
	sub	x9, x9, x8
	cmp	x9, x2
	b.lo	.LBB40_41
// %bb.2:
	ldur	x9, [x0, #-16]
	add	x21, x8, x20
	adrp	x22, _ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE
	add	x22, x22, :lo12:_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE
	cmp	x21, x9
	b.hi	.LBB40_6
// %bb.3:
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB40_5
// %bb.4:
	ldur	w8, [x0, #-8]
	cmp	w8, #1
	b.ge	.LBB40_6
	b	.LBB40_25
.LBB40_5:
	sub	x8, x0, #8
	ldar	w8, [x8]
	ldr	x0, [x19]
	cmp	w8, #1
	b.lt	.LBB40_25
.LBB40_6:
	cmp	x0, x1
	b.hi	.LBB40_8
// %bb.7:
	ldur	x9, [x0, #-24]
	add	x8, x0, x9, lsl #1
	cmp	x8, x1
	b.hs	.LBB40_14
.LBB40_8:
	ldur	x8, [x0, #-16]
	cmp	x8, x21
	b.hs	.LBB40_10
// %bb.9:
	mov	x23, x1
	mov	x8, x21
	b	.LBB40_12
.LBB40_10:
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB40_16
// %bb.11:
	ldur	w9, [x0, #-8]
	mov	x23, x1
	cmp	w9, #1
	b.lt	.LBB40_17
.LBB40_12:
	ldr	x9, [x0, #-24]!
	add	x1, x29, #30
	sub	x2, x8, x9
	bl	_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_m
	ldr	x10, [x19]
	mov	x1, x23
	sub	x8, x10, #24
	cmp	x8, x22
	b.ne	.LBB40_31
.LBB40_13:
	str	x0, [x19]
	b	.LBB40_25
.LBB40_14:
	ldur	x8, [x0, #-16]
	sub	x23, x1, x0
	cmp	x8, x21
	b.hs	.LBB40_18
// %bb.15:
	mov	x8, x21
	b	.LBB40_22
.LBB40_16:
	sub	x9, x0, #8
	mov	x23, x1
	ldar	w9, [x9]
	ldr	x0, [x19]
	cmp	w9, #1
	b.ge	.LBB40_12
.LBB40_17:
	mov	x1, x23
	b	.LBB40_25
.LBB40_18:
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB40_20
// %bb.19:
	ldur	w9, [x0, #-8]
	cmp	w9, #1
	b.ge	.LBB40_21
	b	.LBB40_24
.LBB40_20:
	sub	x9, x0, #8
	ldar	w9, [x9]
	ldr	x0, [x19]
	cmp	w9, #1
	b.lt	.LBB40_24
.LBB40_21:
	ldur	x9, [x0, #-24]
.LBB40_22:
	sub	x0, x0, #24
	sub	x2, x8, x9
	add	x1, x29, #31
	bl	_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_m
	ldr	x8, [x19]
	sub	x9, x8, #24
	cmp	x9, x22
	b.ne	.LBB40_36
.LBB40_23:
	str	x0, [x19]
.LBB40_24:
	add	x1, x0, x23
.LBB40_25:
	ldur	x8, [x0, #-24]
	cmp	x20, #1
	add	x8, x0, x8, lsl #1
	b.ne	.LBB40_27
// %bb.26:
	ldrh	w9, [x1]
	strh	w9, [x8]
	b	.LBB40_28
.LBB40_27:
	lsl	x2, x20, #1
	mov	x0, x8
	bl	memcpy
	ldr	x0, [x19]
.LBB40_28:
	sub	x8, x0, #24
	cmp	x8, x22
	b.ne	.LBB40_30
.LBB40_29:
	mov	x0, x19
	.cfi_def_cfa wsp, 80
	ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
	ldr	x23, [sp, #32]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #80
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB40_30:
	.cfi_restore_state
	stur	wzr, [x0, #-8]
	stur	x21, [x0, #-24]
	strh	wzr, [x0, x21, lsl #1]
	b	.LBB40_29
.LBB40_31:
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB40_33
// %bb.32:
	ldur	w9, [x10, #-8]
	sub	w11, w9, #1
	stur	w11, [x10, #-8]
	b	.LBB40_34
.LBB40_33:
	sub	x9, x10, #8
	stp	x1, x0, [sp]                    // 16-byte Folded Spill
	mov	w0, #-1                         // =0xffffffff
	mov	x1, x9
	mov	x23, x8
	bl	__aarch64_ldadd4_acq_rel
	mov	w9, w0
	ldp	x1, x0, [sp]                    // 16-byte Folded Reload
	mov	x8, x23
.LBB40_34:
	cmp	w9, #0
	b.gt	.LBB40_13
// %bb.35:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	mov	x0, x8
	mov	x23, x1
	bl	_ZdlPv
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	mov	x1, x23
	b	.LBB40_13
.LBB40_36:
	stp	x9, x0, [sp]                    // 16-byte Folded Spill
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB40_38
// %bb.37:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB40_39
.LBB40_38:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB40_39:
	cmp	w0, #0
	ldp	x8, x0, [sp]                    // 16-byte Folded Reload
	b.gt	.LBB40_23
// %bb.40:
	mov	x0, x8
	bl	_ZdlPv
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	b	.LBB40_23
.LBB40_41:
	adrp	x0, .L.str.35
	add	x0, x0, :lo12:.L.str.35
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end40:
	.size	_ZNSbIDsSt11char_traitsIDsESaIDsEE6appendEPKDsm, .Lfunc_end40-_ZNSbIDsSt11char_traitsIDsESaIDsEE6appendEPKDsm
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_m,"axG",@progbits,_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_m,comdat
	.weak	_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_m // -- Begin function _ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_m
	.p2align	2
	.type	_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_m,@function
_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_m: // @_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_m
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
	ldr	x20, [x0]
	mov	x9, #-3                         // =0xfffffffffffffffd
	movk	x9, #8191, lsl #48
	add	x8, x20, x2
	cmp	x8, x9
	b.hs	.LBB41_13
// %bb.1:
	ldr	x9, [x0, #8]
	mov	x19, x0
	lsl	x10, x9, #1
	cmp	x10, x8
	csel	x10, x10, x8, hi
	cmp	x8, x9
	csel	x21, x10, x8, hi
	lsl	x8, x21, #1
	cmp	x21, x9
	b.ls	.LBB41_4
// %bb.2:
	add	x9, x8, #58
	cmp	x9, #1, lsl #12                 // =4096
	b.ls	.LBB41_4
// %bb.3:
	and	x8, x9, #0xffe
	mov	w9, #4096                       // =0x1000
	sub	x8, x9, x8
	mov	x9, #2305843009213693948        // =0x1ffffffffffffffc
	add	x8, x21, x8, lsr #1
	cmp	x8, x9
	csel	x21, x8, x9, lo
	lsl	x8, x21, #1
.LBB41_4:
	adds	x0, x8, #26
	b.mi	.LBB41_11
// %bb.5:
	bl	_Znwm
	str	x21, [x0, #8]
	str	wzr, [x0, #16]
	cbz	x20, .LBB41_9
// %bb.6:
	cmp	x20, #1
	b.ne	.LBB41_8
// %bb.7:
	ldurh	w8, [x19, #24]
	sturh	w8, [x0, #24]
	b	.LBB41_9
.LBB41_8:
	lsl	x2, x20, #1
	mov	x21, x0
	add	x0, x0, #24
	add	x1, x19, #24
	bl	memcpy
	mov	x0, x21
.LBB41_9:
	adrp	x8, _ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE
	add	x8, x8, :lo12:_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE
	cmp	x0, x8
	b.ne	.LBB41_12
.LBB41_10:
	add	x0, x0, #24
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
.LBB41_11:
	.cfi_restore_state
	bl	_ZSt17__throw_bad_allocv
.LBB41_12:
	add	x8, x0, x20, lsl #1
	str	wzr, [x0, #16]
	str	x20, [x0]
	strh	wzr, [x8, #24]
	b	.LBB41_10
.LBB41_13:
	adrp	x0, .L.str.31
	add	x0, x0, :lo12:.L.str.31
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end41:
	.size	_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_m, .Lfunc_end41-_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_m
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNKSt14__basic_futureIvE13_M_get_resultEv,"axG",@progbits,_ZNKSt14__basic_futureIvE13_M_get_resultEv,comdat
	.weak	_ZNKSt14__basic_futureIvE13_M_get_resultEv // -- Begin function _ZNKSt14__basic_futureIvE13_M_get_resultEv
	.p2align	2
	.type	_ZNKSt14__basic_futureIvE13_M_get_resultEv,@function
_ZNKSt14__basic_futureIvE13_M_get_resultEv: // @_ZNKSt14__basic_futureIvE13_M_get_resultEv
.Lfunc_begin12:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception12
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
	ldr	x19, [x0]
	cbz	x19, .LBB42_6
// %bb.1:
	mov	x20, x19
	mov	x0, x19
	ldr	x8, [x20], #16
	ldr	x8, [x8, #16]
	blr	x8
	ldar	w8, [x20]
.LBB42_2:                               // =>This Inner Loop Header: Depth=1
	and	w21, w8, #0x7fffffff
	cmp	w21, #1
	b.eq	.LBB42_4
// %bb.3:                               //   in Loop: Header=BB42_2 Depth=1
	mov	w0, #-2147483648                // =0x80000000
	mov	x1, x20
	bl	__aarch64_ldset4_relax
	orr	w2, w21, #0x80000000
	mov	x0, x20
	mov	x1, x20
	mov	w3, wzr
	mov	x4, xzr
	mov	x5, xzr
	bl	_ZNSt28__atomic_futex_unsigned_base19_M_futex_wait_untilEPjjbNSt6chrono8durationIlSt5ratioILl1ELl1EEEENS2_IlS3_ILl1ELl1000000000EEEE
	ldar	w8, [x20]
	tbnz	w0, #0, .LBB42_2
.LBB42_4:
	ldr	x0, [x19, #8]
	ldr	x8, [x0, #8]
	cbnz	x8, .LBB42_7
// %bb.5:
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
.LBB42_6:
	.cfi_restore_state
	mov	w0, #3                          // =0x3
	bl	_ZSt20__throw_future_errori
.LBB42_7:
	add	x0, x29, #24
	str	x8, [x29, #24]
	bl	_ZNSt15__exception_ptr13exception_ptr9_M_addrefEv
.Ltmp421:
	add	x0, x29, #24
	bl	_ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE
.Ltmp422:
// %bb.8:
.LBB42_9:
.Ltmp423:
	ldr	x8, [x29, #24]
	mov	x19, x0
	cbz	x8, .LBB42_11
// %bb.10:
	add	x0, x29, #24
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB42_11:
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end42:
	.size	_ZNKSt14__basic_futureIvE13_M_get_resultEv, .Lfunc_end42-_ZNKSt14__basic_futureIvE13_M_get_resultEv
	.cfi_endproc
	.section	.gcc_except_table._ZNKSt14__basic_futureIvE13_M_get_resultEv,"aG",@progbits,_ZNKSt14__basic_futureIvE13_M_get_resultEv,comdat
	.p2align	2, 0x0
GCC_except_table42:
.Lexception12:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end12-.Lcst_begin12
.Lcst_begin12:
	.uleb128 .Lfunc_begin12-.Lfunc_begin12  // >> Call Site 1 <<
	.uleb128 .Ltmp421-.Lfunc_begin12        //   Call between .Lfunc_begin12 and .Ltmp421
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp421-.Lfunc_begin12        // >> Call Site 2 <<
	.uleb128 .Ltmp422-.Ltmp421              //   Call between .Ltmp421 and .Ltmp422
	.uleb128 .Ltmp423-.Lfunc_begin12        //     jumps to .Ltmp423
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp422-.Lfunc_begin12        // >> Call Site 3 <<
	.uleb128 .Lfunc_end42-.Ltmp422          //   Call between .Ltmp422 and .Lfunc_end42
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end12:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt14__basic_futureIvE6_ResetD2Ev,"axG",@progbits,_ZNSt14__basic_futureIvE6_ResetD2Ev,comdat
	.weak	_ZNSt14__basic_futureIvE6_ResetD2Ev // -- Begin function _ZNSt14__basic_futureIvE6_ResetD2Ev
	.p2align	2
	.type	_ZNSt14__basic_futureIvE6_ResetD2Ev,@function
_ZNSt14__basic_futureIvE6_ResetD2Ev:    // @_ZNSt14__basic_futureIvE6_ResetD2Ev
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
	ldr	x8, [x0]
	ldr	x19, [x8, #8]
	stp	xzr, xzr, [x8]
	cbz	x19, .LBB43_5
// %bb.1:
	add	x8, x19, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB43_3
// %bb.2:
	ldr	x8, [x19]
	str	xzr, [x19, #8]
	mov	x0, x19
	ldr	x8, [x8, #16]
	blr	x8
	ldr	x8, [x19]
	ldr	x1, [x8, #24]
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	br	x1
.LBB43_3:
	.cfi_restore_state
	.cfi_remember_state
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB43_6
// %bb.4:
	sub	w8, w0, #1
	str	w8, [x19, #8]
	cmp	w0, #1
	b.eq	.LBB43_7
.LBB43_5:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB43_6:
	.cfi_restore_state
	add	x1, x19, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.ne	.LBB43_5
.LBB43_7:
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
.Lfunc_end43:
	.size	_ZNSt14__basic_futureIvE6_ResetD2Ev, .Lfunc_end43-_ZNSt14__basic_futureIvE6_ResetD2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv,"axG",@progbits,_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv,comdat
	.weak	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv // -- Begin function _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
	.p2align	2
	.type	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv,@function
_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv: // @_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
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
	ldr	x8, [x0]
	mov	x19, x0
	ldr	x8, [x8, #16]
	blr	x8
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB44_3
// %bb.1:
	ldr	w0, [x19, #12]
	sub	w8, w0, #1
	str	w8, [x19, #12]
	cmp	w0, #1
	b.ne	.LBB44_4
.LBB44_2:
	ldr	x8, [x19]
	ldr	x1, [x8, #24]
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	br	x1
.LBB44_3:
	.cfi_restore_state
	add	x1, x19, #12
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
	cmp	w0, #1
	b.eq	.LBB44_2
.LBB44_4:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end44:
	.size	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv, .Lfunc_end44-_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev,"axG",@progbits,_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev,comdat
	.weak	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev // -- Begin function _ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	.p2align	2
	.type	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev,@function
_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev: // @_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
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
	ldr	x19, [x0, #8]
	cbz	x19, .LBB45_5
// %bb.1:
	add	x8, x19, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB45_3
// %bb.2:
	ldr	x8, [x19]
	str	xzr, [x19, #8]
	mov	x0, x19
	ldr	x8, [x8, #16]
	blr	x8
	ldr	x8, [x19]
	ldr	x1, [x8, #24]
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	br	x1
.LBB45_3:
	.cfi_restore_state
	.cfi_remember_state
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB45_6
// %bb.4:
	sub	w8, w0, #1
	str	w8, [x19, #8]
	cmp	w0, #1
	b.eq	.LBB45_7
.LBB45_5:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB45_6:
	.cfi_restore_state
	add	x1, x19, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.ne	.LBB45_5
.LBB45_7:
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
.Lfunc_end45:
	.size	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev, .Lfunc_end45-_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSsC2ERKSsmm,"axG",@progbits,_ZNSsC2ERKSsmm,comdat
	.weak	_ZNSsC2ERKSsmm                  // -- Begin function _ZNSsC2ERKSsmm
	.p2align	2
	.type	_ZNSsC2ERKSsmm,@function
_ZNSsC2ERKSsmm:                         // @_ZNSsC2ERKSsmm
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-64]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 64
	stp	x24, x23, [sp, #16]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
	mov	x29, sp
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
	ldr	x9, [x1]
	mov	x8, x3
	ldur	x3, [x9, #-24]
	subs	x10, x3, x2
	b.lo	.LBB46_13
// %bb.1:
	cmp	x10, x8
	mov	x19, x0
	adrp	x23, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x23, x23, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	csel	x8, x10, x8, lo
	cbz	x8, .LBB46_9
// %bb.2:
	add	x8, x9, x8
	add	x21, x9, x2
	add	x8, x8, x2
	sub	x20, x8, x21
	mov	x8, #-6                         // =0xfffffffffffffffa
	movk	x8, #16383, lsl #48
	cmp	x20, x8
	b.hs	.LBB46_14
// %bb.3:
	cmp	x20, #4040
	mov	x22, x20
	b.lo	.LBB46_5
// %bb.4:
	add	w8, w20, #57
	mov	x9, #-7                         // =0xfffffffffffffff9
	and	x8, x8, #0xfff
	movk	x9, #16383, lsl #48
	sub	x8, x20, x8
	add	x8, x8, #1, lsl #12             // =4096
	cmp	x8, x9
	csel	x22, x8, x9, lo
.LBB46_5:
	add	x0, x22, #25
	bl	_Znwm
	str	x22, [x0, #8]
	add	x22, x0, #24
	str	wzr, [x0, #16]
	cbz	x20, .LBB46_8
// %bb.6:
	cmp	x20, #1
	b.ne	.LBB46_10
// %bb.7:
	ldrb	w8, [x21]
	strb	w8, [x22]
.LBB46_8:
	cmp	x0, x23
	b.eq	.LBB46_11
	b	.LBB46_12
.LBB46_9:
	add	x22, x23, #24
	b	.LBB46_11
.LBB46_10:
	mov	x24, x0
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	bl	memcpy
	mov	x0, x24
	cmp	x0, x23
	b.ne	.LBB46_12
.LBB46_11:
	str	x22, [x19]
	.cfi_def_cfa wsp, 64
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #64             // 16-byte Folded Reload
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
.LBB46_12:
	.cfi_restore_state
	str	wzr, [x0, #16]
	str	x20, [x0]
	strb	wzr, [x22, x20]
	b	.LBB46_11
.LBB46_13:
	adrp	x0, .L.str.34
	add	x0, x0, :lo12:.L.str.34
	adrp	x1, .L.str.42
	add	x1, x1, :lo12:.L.str.42
	bl	_ZSt24__throw_out_of_range_fmtPKcz
.LBB46_14:
	adrp	x0, .L.str.31
	add	x0, x0, :lo12:.L.str.31
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end46:
	.size	_ZNSsC2ERKSsmm, .Lfunc_end46-_ZNSsC2ERKSsmm
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSs6assignEPKcm,"axG",@progbits,_ZNSs6assignEPKcm,comdat
	.weak	_ZNSs6assignEPKcm               // -- Begin function _ZNSs6assignEPKcm
	.p2align	2
	.type	_ZNSs6assignEPKcm,@function
_ZNSs6assignEPKcm:                      // @_ZNSs6assignEPKcm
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
	mov	x8, #-6                         // =0xfffffffffffffffa
	movk	x8, #16383, lsl #48
	cmp	x2, x8
	b.hs	.LBB47_22
// %bb.1:
	ldr	x8, [x0]
	mov	x20, x2
	mov	x21, x1
	mov	x19, x0
	ldur	x2, [x8, #-24]
	cmp	x8, x1
	b.hi	.LBB47_6
// %bb.2:
	add	x9, x8, x2
	cmp	x9, x21
	b.lo	.LBB47_6
// %bb.3:
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB47_10
// %bb.4:
	ldur	w8, [x8, #-8]
	cmp	w8, #1
	b.lt	.LBB47_11
.LBB47_5:
	ldr	x8, [x19]
	ldur	x2, [x8, #-24]
.LBB47_6:
	mov	x0, x19
	mov	x1, xzr
	mov	x3, x20
	bl	_ZNSs9_M_mutateEmmm
	cbz	x20, .LBB47_20
// %bb.7:
	ldr	x0, [x19]
	cmp	x20, #1
	b.ne	.LBB47_9
// %bb.8:
	ldrb	w8, [x21]
	strb	w8, [x0]
	b	.LBB47_20
.LBB47_9:
	mov	x1, x21
	mov	x2, x20
	bl	memcpy
	b	.LBB47_20
.LBB47_10:
	sub	x8, x8, #8
	ldar	w8, [x8]
	cmp	w8, #1
	b.ge	.LBB47_5
.LBB47_11:
	ldr	x0, [x19]
	sub	x8, x21, x0
	cmp	x8, x20
	b.hs	.LBB47_15
// %bb.12:
	cmp	x0, x21
	b.eq	.LBB47_19
// %bb.13:
	cmp	x20, #1
	b.eq	.LBB47_17
// %bb.14:
	mov	x1, x21
	mov	x2, x20
	bl	memmove
	b	.LBB47_19
.LBB47_15:
	cbz	x20, .LBB47_19
// %bb.16:
	cmp	x20, #1
	b.ne	.LBB47_18
.LBB47_17:
	ldrb	w8, [x21]
	strb	w8, [x0]
	b	.LBB47_19
.LBB47_18:
	mov	x1, x21
	mov	x2, x20
	bl	memcpy
.LBB47_19:
	ldr	x8, [x19]
	adrp	x10, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x10, x10, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	sub	x9, x8, #24
	cmp	x9, x10
	b.ne	.LBB47_21
.LBB47_20:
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
	ret
.LBB47_21:
	.cfi_restore_state
	stur	wzr, [x8, #-8]
	stur	x20, [x8, #-24]
	strb	wzr, [x8, x20]
	b	.LBB47_20
.LBB47_22:
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end47:
	.size	_ZNSs6assignEPKcm, .Lfunc_end47-_ZNSs6assignEPKcm
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSs6appendEmc,"axG",@progbits,_ZNSs6appendEmc,comdat
	.weak	_ZNSs6appendEmc                 // -- Begin function _ZNSs6appendEmc
	.p2align	2
	.type	_ZNSs6appendEmc,@function
_ZNSs6appendEmc:                        // @_ZNSs6appendEmc
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #80
	.cfi_def_cfa_offset 80
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	str	x23, [sp, #32]                  // 8-byte Folded Spill
	stp	x22, x21, [sp, #48]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             // 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	.cfi_remember_state
	mov	x19, x0
	cbz	x1, .LBB48_18
// %bb.1:
	ldr	x0, [x19]
	mov	x8, #-7                         // =0xfffffffffffffff9
	mov	x21, x1
	movk	x8, #16383, lsl #48
	ldur	x9, [x0, #-24]
	sub	x8, x8, x9
	cmp	x8, x1
	b.lo	.LBB48_25
// %bb.2:
	ldur	x8, [x0, #-16]
	add	x22, x9, x21
	mov	w20, w2
	adrp	x23, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x23, x23, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	cmp	x22, x8
	b.hi	.LBB48_7
// %bb.3:
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB48_5
// %bb.4:
	ldur	w8, [x0, #-8]
	cmp	w8, #1
	b.ge	.LBB48_6
	b	.LBB48_14
.LBB48_5:
	sub	x8, x0, #8
	ldar	w8, [x8]
	ldr	x0, [x19]
	cmp	w8, #1
	b.lt	.LBB48_14
.LBB48_6:
	ldur	x8, [x0, #-16]
.LBB48_7:
	cmp	x8, x22
	b.hs	.LBB48_9
// %bb.8:
	mov	x8, x22
	b	.LBB48_12
.LBB48_9:
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB48_11
// %bb.10:
	ldur	w9, [x0, #-8]
	cmp	w9, #1
	b.ge	.LBB48_12
	b	.LBB48_14
.LBB48_11:
	sub	x9, x0, #8
	ldar	w9, [x9]
	ldr	x0, [x19]
	cmp	w9, #1
	b.lt	.LBB48_14
.LBB48_12:
	ldr	x9, [x0, #-24]!
	add	x1, x29, #31
	sub	x2, x8, x9
	bl	_ZNSs4_Rep8_M_cloneERKSaIcEm
	ldr	x10, [x19]
	sub	x8, x10, #24
	cmp	x8, x23
	b.ne	.LBB48_20
.LBB48_13:
	str	x0, [x19]
.LBB48_14:
	ldur	x8, [x0, #-24]
	cmp	x21, #1
	b.ne	.LBB48_16
// %bb.15:
	strb	w20, [x0, x8]
	b	.LBB48_17
.LBB48_16:
	add	x0, x0, x8
	mov	w1, w20
	mov	x2, x21
	bl	memset
.LBB48_17:
	ldr	x8, [x19]
	sub	x9, x8, #24
	cmp	x9, x23
	b.ne	.LBB48_19
.LBB48_18:
	mov	x0, x19
	.cfi_def_cfa wsp, 80
	ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
	ldr	x23, [sp, #32]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #80
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB48_19:
	.cfi_restore_state
	stur	wzr, [x8, #-8]
	stur	x22, [x8, #-24]
	strb	wzr, [x8, x22]
	b	.LBB48_18
.LBB48_20:
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB48_22
// %bb.21:
	ldur	w9, [x10, #-8]
	sub	w11, w9, #1
	stur	w11, [x10, #-8]
	b	.LBB48_23
.LBB48_22:
	sub	x1, x10, #8
	stp	x8, x0, [sp]                    // 16-byte Folded Spill
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
	mov	w9, w0
	ldp	x8, x0, [sp]                    // 16-byte Folded Reload
.LBB48_23:
	cmp	w9, #0
	b.gt	.LBB48_13
// %bb.24:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	mov	x0, x8
	bl	_ZdlPv
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	b	.LBB48_13
.LBB48_25:
	adrp	x0, .L.str.35
	add	x0, x0, :lo12:.L.str.35
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end48:
	.size	_ZNSs6appendEmc, .Lfunc_end48-_ZNSs6appendEmc
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSs6appendERKSs,"axG",@progbits,_ZNSs6appendERKSs,comdat
	.weak	_ZNSs6appendERKSs               // -- Begin function _ZNSs6appendERKSs
	.p2align	2
	.type	_ZNSs6appendERKSs,@function
_ZNSs6appendERKSs:                      // @_ZNSs6appendERKSs
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #80
	.cfi_def_cfa_offset 80
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	str	x23, [sp, #32]                  // 8-byte Folded Spill
	stp	x22, x21, [sp, #48]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             // 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	.cfi_remember_state
	ldr	x8, [x1]
	mov	x19, x0
	ldur	x20, [x8, #-24]
	cbz	x20, .LBB49_17
// %bb.1:
	ldr	x0, [x19]
	mov	x21, x1
	adrp	x23, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x23, x23, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	ldp	x9, x8, [x0, #-24]
	add	x22, x9, x20
	cmp	x22, x8
	b.hi	.LBB49_6
// %bb.2:
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB49_4
// %bb.3:
	ldur	w8, [x0, #-8]
	cmp	w8, #1
	b.ge	.LBB49_5
	b	.LBB49_13
.LBB49_4:
	sub	x8, x0, #8
	ldar	w8, [x8]
	ldr	x0, [x19]
	cmp	w8, #1
	b.lt	.LBB49_13
.LBB49_5:
	ldur	x8, [x0, #-16]
.LBB49_6:
	cmp	x8, x22
	b.hs	.LBB49_8
// %bb.7:
	mov	x8, x22
	b	.LBB49_11
.LBB49_8:
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB49_10
// %bb.9:
	ldur	w9, [x0, #-8]
	cmp	w9, #1
	b.ge	.LBB49_11
	b	.LBB49_13
.LBB49_10:
	sub	x9, x0, #8
	ldar	w9, [x9]
	ldr	x0, [x19]
	cmp	w9, #1
	b.lt	.LBB49_13
.LBB49_11:
	ldr	x9, [x0, #-24]!
	add	x1, x29, #31
	sub	x2, x8, x9
	bl	_ZNSs4_Rep8_M_cloneERKSaIcEm
	ldr	x10, [x19]
	sub	x8, x10, #24
	cmp	x8, x23
	b.ne	.LBB49_19
.LBB49_12:
	str	x0, [x19]
.LBB49_13:
	ldur	x8, [x0, #-24]
	ldr	x1, [x21]
	cmp	x20, #1
	b.ne	.LBB49_15
// %bb.14:
	ldrb	w9, [x1]
	strb	w9, [x0, x8]
	b	.LBB49_16
.LBB49_15:
	add	x0, x0, x8
	mov	x2, x20
	bl	memcpy
.LBB49_16:
	ldr	x8, [x19]
	sub	x9, x8, #24
	cmp	x9, x23
	b.ne	.LBB49_18
.LBB49_17:
	mov	x0, x19
	.cfi_def_cfa wsp, 80
	ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
	ldr	x23, [sp, #32]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #80
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB49_18:
	.cfi_restore_state
	stur	wzr, [x8, #-8]
	stur	x22, [x8, #-24]
	strb	wzr, [x8, x22]
	b	.LBB49_17
.LBB49_19:
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB49_21
// %bb.20:
	ldur	w9, [x10, #-8]
	sub	w11, w9, #1
	stur	w11, [x10, #-8]
	b	.LBB49_22
.LBB49_21:
	sub	x1, x10, #8
	stp	x8, x0, [sp]                    // 16-byte Folded Spill
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
	mov	w9, w0
	ldp	x8, x0, [sp]                    // 16-byte Folded Reload
.LBB49_22:
	cmp	w9, #0
	b.gt	.LBB49_12
// %bb.23:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	mov	x0, x8
	bl	_ZdlPv
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	b	.LBB49_12
.Lfunc_end49:
	.size	_ZNSs6appendERKSs, .Lfunc_end49-_ZNSs6appendERKSs
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNKSt6bitsetILm5EE17_M_copy_to_stringIcSt11char_traitsIcESaIcEEEvRSbIT_T0_T1_ES5_S5_,"axG",@progbits,_ZNKSt6bitsetILm5EE17_M_copy_to_stringIcSt11char_traitsIcESaIcEEEvRSbIT_T0_T1_ES5_S5_,comdat
	.weak	_ZNKSt6bitsetILm5EE17_M_copy_to_stringIcSt11char_traitsIcESaIcEEEvRSbIT_T0_T1_ES5_S5_ // -- Begin function _ZNKSt6bitsetILm5EE17_M_copy_to_stringIcSt11char_traitsIcESaIcEEEvRSbIT_T0_T1_ES5_S5_
	.p2align	2
	.type	_ZNKSt6bitsetILm5EE17_M_copy_to_stringIcSt11char_traitsIcESaIcEEEvRSbIT_T0_T1_ES5_S5_,@function
_ZNKSt6bitsetILm5EE17_M_copy_to_stringIcSt11char_traitsIcESaIcEEEvRSbIT_T0_T1_ES5_S5_: // @_ZNKSt6bitsetILm5EE17_M_copy_to_stringIcSt11char_traitsIcESaIcEEEvRSbIT_T0_T1_ES5_S5_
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
	ldr	x8, [x1]
	mov	w22, w2
	mov	w19, w3
	mov	x20, x1
	mov	x21, x0
	mov	x0, x1
	ldur	x2, [x8, #-24]
	mov	x1, xzr
	mov	w3, #5                          // =0x5
	bl	_ZNSs9_M_mutateEmmm
	and	w8, w22, #0xff
	mov	w9, #16843009                   // =0x1010101
	mul	w8, w8, w9
	ldr	x9, [x20]
	strb	w8, [x9, #4]
	str	w8, [x9]
	ldr	x8, [x21]
	cbz	x8, .LBB50_12
// %bb.1:
	rbit	x8, x8
	clz	x23, x8
	cmp	x23, #4
	b.hi	.LBB50_12
// %bb.2:
	mov	w22, #4                         // =0x4
	adrp	x24, __libc_single_threaded
	mov	w25, #-1                        // =0xffffffff
.LBB50_3:                               // =>This Inner Loop Header: Depth=1
	ldr	x8, [x20]
	ldur	w9, [x8, #-8]
	tbnz	w9, #31, .LBB50_9
// %bb.4:                               //   in Loop: Header=BB50_3 Depth=1
	ldur	x10, [x8, #-24]
	cbz	x10, .LBB50_9
// %bb.5:                               //   in Loop: Header=BB50_3 Depth=1
	ldrb	w10, [x24, :lo12:__libc_single_threaded]
	cbz	w10, .LBB50_11
// %bb.6:                               //   in Loop: Header=BB50_3 Depth=1
	cmp	w9, #1
	b.lt	.LBB50_8
.LBB50_7:                               //   in Loop: Header=BB50_3 Depth=1
	mov	x0, x20
	mov	x1, xzr
	mov	x2, xzr
	mov	x3, xzr
	bl	_ZNSs9_M_mutateEmmm
.LBB50_8:                               //   in Loop: Header=BB50_3 Depth=1
	ldr	x8, [x20]
	stur	w25, [x8, #-8]
.LBB50_9:                               //   in Loop: Header=BB50_3 Depth=1
	sub	x9, x22, x23
	strb	w19, [x8, x9]
	add	x8, x23, #1
	ldr	x9, [x21]
	lsr	x9, x9, x8
	cbz	x9, .LBB50_12
// %bb.10:                              //   in Loop: Header=BB50_3 Depth=1
	rbit	x9, x9
	clz	x9, x9
	add	x23, x9, x8
	cmp	x23, #5
	b.lo	.LBB50_3
	b	.LBB50_12
.LBB50_11:                              //   in Loop: Header=BB50_3 Depth=1
	sub	x8, x8, #8
	ldar	w9, [x8]
	cmp	w9, #1
	b.ge	.LBB50_7
	b	.LBB50_8
.LBB50_12:
	.cfi_def_cfa wsp, 80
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
	ret
.Lfunc_end50:
	.size	_ZNKSt6bitsetILm5EE17_M_copy_to_stringIcSt11char_traitsIcESaIcEEEvRSbIT_T0_T1_ES5_S5_, .Lfunc_end50-_ZNKSt6bitsetILm5EE17_M_copy_to_stringIcSt11char_traitsIcESaIcEEEvRSbIT_T0_T1_ES5_S5_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSbIDsSt11char_traitsIDsESaIDsEE12_S_constructIPKDsEEPDsT_S7_RKS1_St20forward_iterator_tag,"axG",@progbits,_ZNSbIDsSt11char_traitsIDsESaIDsEE12_S_constructIPKDsEEPDsT_S7_RKS1_St20forward_iterator_tag,comdat
	.weak	_ZNSbIDsSt11char_traitsIDsESaIDsEE12_S_constructIPKDsEEPDsT_S7_RKS1_St20forward_iterator_tag // -- Begin function _ZNSbIDsSt11char_traitsIDsESaIDsEE12_S_constructIPKDsEEPDsT_S7_RKS1_St20forward_iterator_tag
	.p2align	2
	.type	_ZNSbIDsSt11char_traitsIDsESaIDsEE12_S_constructIPKDsEEPDsT_S7_RKS1_St20forward_iterator_tag,@function
_ZNSbIDsSt11char_traitsIDsESaIDsEE12_S_constructIPKDsEEPDsT_S7_RKS1_St20forward_iterator_tag: // @_ZNSbIDsSt11char_traitsIDsESaIDsEE12_S_constructIPKDsEEPDsT_S7_RKS1_St20forward_iterator_tag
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
	.cfi_remember_state
	cmp	x0, x1
	b.eq	.LBB51_9
// %bb.1:
	mov	x20, x0
	cbz	x0, .LBB51_15
// %bb.2:
	sub	x19, x1, x20
	mov	x8, #-3                         // =0xfffffffffffffffd
	asr	x23, x19, #1
	movk	x8, #8191, lsl #48
	cmp	x23, x8
	b.hs	.LBB51_16
// %bb.3:
	add	x9, x19, #58
	mov	x8, x19
	mov	x22, x23
	cmp	x9, #1, lsl #12                 // =4096
	b.ls	.LBB51_5
// %bb.4:
	and	x8, x9, #0xffe
	mov	w9, #4096                       // =0x1000
	sub	x8, x9, x8
	mov	x9, #2305843009213693948        // =0x1ffffffffffffffc
	add	x8, x23, x8, lsr #1
	cmp	x8, x9
	csel	x22, x8, x9, lo
	lsl	x8, x22, #1
.LBB51_5:
	cmn	x8, #27
	b.le	.LBB51_13
// %bb.6:
	add	x0, x8, #26
	bl	_Znwm
	mov	x21, x0
	str	x22, [x0, #8]
	str	wzr, [x0, #16]
	add	x0, x0, #24
	cbz	x23, .LBB51_11
// %bb.7:
	cmp	x23, #1
	b.ne	.LBB51_10
// %bb.8:
	ldrh	w8, [x20]
	strh	w8, [x0]
	b	.LBB51_11
.LBB51_9:
	adrp	x0, _ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE+24
	add	x0, x0, :lo12:_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE+24
	b	.LBB51_12
.LBB51_10:
	mov	x1, x20
	mov	x2, x19
	mov	x22, x0
	bl	memcpy
	mov	x0, x22
.LBB51_11:
	adrp	x8, _ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE
	add	x8, x8, :lo12:_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE
	cmp	x21, x8
	b.ne	.LBB51_14
.LBB51_12:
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
.LBB51_13:
	.cfi_restore_state
	bl	_ZSt17__throw_bad_allocv
.LBB51_14:
	str	wzr, [x21, #16]
	str	x23, [x21]
	strh	wzr, [x0, x19]
	b	.LBB51_12
.LBB51_15:
	adrp	x0, .L.str.30
	add	x0, x0, :lo12:.L.str.30
	bl	_ZSt19__throw_logic_errorPKc
.LBB51_16:
	adrp	x0, .L.str.31
	add	x0, x0, :lo12:.L.str.31
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end51:
	.size	_ZNSbIDsSt11char_traitsIDsESaIDsEE12_S_constructIPKDsEEPDsT_S7_RKS1_St20forward_iterator_tag, .Lfunc_end51-_ZNSbIDsSt11char_traitsIDsESaIDsEE12_S_constructIPKDsEEPDsT_S7_RKS1_St20forward_iterator_tag
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv,"axG",@progbits,_ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv,comdat
	.weak	_ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv // -- Begin function _ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv
	.p2align	2
	.type	_ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv,@function
_ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv: // @_ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv
	.cfi_startproc
// %bb.0:
	ldr	x8, [x0]
	ldr	x1, [x8]
	br	x1
.Lfunc_end52:
	.size	_ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv, .Lfunc_end52-_ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv,"axG",@progbits,_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv,comdat
	.weak	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv // -- Begin function _ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.p2align	2
	.type	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv,@function
_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv: // @_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.cfi_startproc
// %bb.0:
	mov	w0, wzr
	ret
.Lfunc_end53:
	.size	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv, .Lfunc_end53-_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt13__future_base13_State_baseV2D2Ev,"axG",@progbits,_ZNSt13__future_base13_State_baseV2D2Ev,comdat
	.weak	_ZNSt13__future_base13_State_baseV2D2Ev // -- Begin function _ZNSt13__future_base13_State_baseV2D2Ev
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV2D2Ev,@function
_ZNSt13__future_base13_State_baseV2D2Ev: // @_ZNSt13__future_base13_State_baseV2D2Ev
.Lfunc_begin13:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception13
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
	ldr	x0, [x0, #8]
	adrp	x8, _ZTVNSt13__future_base13_State_baseV2E+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base13_State_baseV2E+16
	str	x8, [x19]
	cbz	x0, .LBB54_2
// %bb.1:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp424:
	blr	x8
.Ltmp425:
.LBB54_2:
	str	xzr, [x19, #8]
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB54_3:
	.cfi_restore_state
.Ltmp426:
	bl	__clang_call_terminate
.Lfunc_end54:
	.size	_ZNSt13__future_base13_State_baseV2D2Ev, .Lfunc_end54-_ZNSt13__future_base13_State_baseV2D2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base13_State_baseV2D2Ev,"aG",@progbits,_ZNSt13__future_base13_State_baseV2D2Ev,comdat
	.p2align	2, 0x0
GCC_except_table54:
.Lexception13:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase2-.Lttbaseref2
.Lttbaseref2:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end13-.Lcst_begin13
.Lcst_begin13:
	.uleb128 .Ltmp424-.Lfunc_begin13        // >> Call Site 1 <<
	.uleb128 .Ltmp425-.Ltmp424              //   Call between .Ltmp424 and .Ltmp425
	.uleb128 .Ltmp426-.Lfunc_begin13        //     jumps to .Ltmp426
	.byte	1                               //   On action: 1
.Lcst_end13:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase2:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt13__future_base13_State_baseV2D0Ev,"axG",@progbits,_ZNSt13__future_base13_State_baseV2D0Ev,comdat
	.weak	_ZNSt13__future_base13_State_baseV2D0Ev // -- Begin function _ZNSt13__future_base13_State_baseV2D0Ev
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV2D0Ev,@function
_ZNSt13__future_base13_State_baseV2D0Ev: // @_ZNSt13__future_base13_State_baseV2D0Ev
.Lfunc_begin14:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception14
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
	ldr	x8, [x0, #8]
	adrp	x9, _ZTVNSt13__future_base13_State_baseV2E+16
	add	x9, x9, :lo12:_ZTVNSt13__future_base13_State_baseV2E+16
	str	x9, [x0]
	cbz	x8, .LBB55_2
// %bb.1:
	ldr	x9, [x8]
	ldr	x9, [x9]
.Ltmp427:
	mov	x19, x0
	mov	x0, x8
	blr	x9
	mov	x0, x19
.Ltmp428:
.LBB55_2:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.LBB55_3:
	.cfi_restore_state
.Ltmp429:
	bl	__clang_call_terminate
.Lfunc_end55:
	.size	_ZNSt13__future_base13_State_baseV2D0Ev, .Lfunc_end55-_ZNSt13__future_base13_State_baseV2D0Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base13_State_baseV2D0Ev,"aG",@progbits,_ZNSt13__future_base13_State_baseV2D0Ev,comdat
	.p2align	2, 0x0
GCC_except_table55:
.Lexception14:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase3-.Lttbaseref3
.Lttbaseref3:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end14-.Lcst_begin14
.Lcst_begin14:
	.uleb128 .Ltmp427-.Lfunc_begin14        // >> Call Site 1 <<
	.uleb128 .Ltmp428-.Ltmp427              //   Call between .Ltmp427 and .Ltmp428
	.uleb128 .Ltmp429-.Lfunc_begin14        //     jumps to .Ltmp429
	.byte	1                               //   On action: 1
.Lcst_end14:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase3:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt13__future_base13_State_baseV217_M_complete_asyncEv,"axG",@progbits,_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv,comdat
	.weak	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv // -- Begin function _ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv,@function
_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv: // @_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
	.cfi_startproc
// %bb.0:
	ret
.Lfunc_end56:
	.size	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv, .Lfunc_end56-_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt13__future_base7_ResultIvE10_M_destroyEv,"axG",@progbits,_ZNSt13__future_base7_ResultIvE10_M_destroyEv,comdat
	.weak	_ZNSt13__future_base7_ResultIvE10_M_destroyEv // -- Begin function _ZNSt13__future_base7_ResultIvE10_M_destroyEv
	.p2align	2
	.type	_ZNSt13__future_base7_ResultIvE10_M_destroyEv,@function
_ZNSt13__future_base7_ResultIvE10_M_destroyEv: // @_ZNSt13__future_base7_ResultIvE10_M_destroyEv
	.cfi_startproc
// %bb.0:
	ldr	x8, [x0]
	ldr	x1, [x8, #16]
	br	x1
.Lfunc_end57:
	.size	_ZNSt13__future_base7_ResultIvE10_M_destroyEv, .Lfunc_end57-_ZNSt13__future_base7_ResultIvE10_M_destroyEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt13__future_base7_ResultIvED0Ev,"axG",@progbits,_ZNSt13__future_base7_ResultIvED0Ev,comdat
	.weak	_ZNSt13__future_base7_ResultIvED0Ev // -- Begin function _ZNSt13__future_base7_ResultIvED0Ev
	.p2align	2
	.type	_ZNSt13__future_base7_ResultIvED0Ev,@function
_ZNSt13__future_base7_ResultIvED0Ev:    // @_ZNSt13__future_base7_ResultIvED0Ev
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
	bl	_ZNSt13__future_base12_Result_baseD2Ev
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.Lfunc_end58:
	.size	_ZNSt13__future_base7_ResultIvED0Ev, .Lfunc_end58-_ZNSt13__future_base7_ResultIvED0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,"axG",@progbits,_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,comdat
	.weak	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb // -- Begin function _ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,@function
_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb: // @_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
.Lfunc_begin15:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception15
// %bb.0:
	sub	sp, sp, #144
	.cfi_def_cfa_offset 144
	stp	x29, x30, [sp, #80]             // 16-byte Folded Spill
	str	x23, [sp, #96]                  // 8-byte Folded Spill
	stp	x22, x21, [sp, #112]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #128]            // 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	.cfi_remember_state
	adrp	x8, _ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
	add	x8, x8, :lo12:_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
	add	x9, sp, #24
	stp	x8, xzr, [sp, #32]
	add	x8, x29, #28
	adrp	x22, :gottprel:_ZSt15__once_callable
	str	x8, [sp, #8]
	add	x8, sp, #32
	adrp	x23, :gottprel:_ZSt11__once_call
	stp	x8, x9, [x29, #-32]
	add	x8, sp, #16
	add	x9, sp, #8
	strb	wzr, [x29, #28]
	mov	w20, w2
	mov	x19, x0
	stp	x1, x0, [sp, #16]
	stp	x8, x9, [x29, #-16]
	sub	x8, x29, #32
	ldr	x22, [x22, :gottprel_lo12:_ZSt15__once_callable]
	mrs	x21, TPIDR_EL0
	ldr	x23, [x23, :gottprel_lo12:_ZSt11__once_call]
	str	x8, [x21, x22]
	adrp	x8, _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	add	x8, x8, :lo12:_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	str	x8, [x21, x23]
.Ltmp430:
	adrp	x1, __once_proxy
	add	x1, x1, :lo12:__once_proxy
	add	x0, x0, #24
	bl	pthread_once
.Ltmp431:
// %bb.1:
	cbnz	w0, .LBB59_7
// %bb.2:
	ldrb	w8, [x29, #28]
	str	xzr, [x21, x22]
	str	xzr, [x21, x23]
	cbz	w8, .LBB59_5
// %bb.3:
	add	x1, x19, #16
	mov	w0, #1                          // =0x1
	bl	__aarch64_swp4_rel
	tbz	w0, #31, .LBB59_6
// %bb.4:
	add	x0, x19, #16
	bl	_ZNSt28__atomic_futex_unsigned_base19_M_futex_notify_allEPj
	b	.LBB59_6
.LBB59_5:
	tbz	w20, #0, .LBB59_9
.LBB59_6:
	.cfi_def_cfa wsp, 144
	ldp	x20, x19, [sp, #128]            // 16-byte Folded Reload
	ldr	x23, [sp, #96]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #112]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #80]             // 16-byte Folded Reload
	add	sp, sp, #144
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB59_7:
	.cfi_restore_state
.Ltmp432:
	bl	_ZSt20__throw_system_errori
.Ltmp433:
// %bb.8:
.LBB59_9:
	mov	w0, #2                          // =0x2
	bl	_ZSt20__throw_future_errori
.LBB59_10:
.Ltmp434:
	str	xzr, [x21, x22]
	str	xzr, [x21, x23]
	bl	_Unwind_Resume
.Lfunc_end59:
	.size	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb, .Lfunc_end59-_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,"aG",@progbits,_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,comdat
	.p2align	2, 0x0
GCC_except_table59:
.Lexception15:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end15-.Lcst_begin15
.Lcst_begin15:
	.uleb128 .Ltmp430-.Lfunc_begin15        // >> Call Site 1 <<
	.uleb128 .Ltmp431-.Ltmp430              //   Call between .Ltmp430 and .Ltmp431
	.uleb128 .Ltmp434-.Lfunc_begin15        //     jumps to .Ltmp434
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp431-.Lfunc_begin15        // >> Call Site 2 <<
	.uleb128 .Ltmp432-.Ltmp431              //   Call between .Ltmp431 and .Ltmp432
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp432-.Lfunc_begin15        // >> Call Site 3 <<
	.uleb128 .Ltmp433-.Ltmp432              //   Call between .Ltmp432 and .Ltmp433
	.uleb128 .Ltmp434-.Lfunc_begin15        //     jumps to .Ltmp434
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp433-.Lfunc_begin15        // >> Call Site 4 <<
	.uleb128 .Lfunc_end59-.Ltmp433          //   Call between .Ltmp433 and .Lfunc_end59
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end15:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,"axG",@progbits,_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,comdat
	.weak	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb // -- Begin function _ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,@function
_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb: // @_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
.Lfunc_begin16:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception16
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
	ldr	x8, [x1, #16]
	cbz	x8, .LBB60_4
// %bb.1:
	ldr	x9, [x1, #24]
	mov	x20, x0
	add	x8, sp, #8
	mov	x0, x1
	mov	x19, x2
	blr	x9
	ldr	x9, [sp, #8]
	ldr	x0, [x20, #8]
	mov	w8, #1                          // =0x1
	strb	w8, [x19]
	str	x9, [x20, #8]
	str	x0, [sp, #8]
	cbz	x0, .LBB60_3
// %bb.2:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp435:
	blr	x8
.Ltmp436:
.LBB60_3:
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
.LBB60_4:
	.cfi_restore_state
	bl	_ZSt25__throw_bad_function_callv
.LBB60_5:
.Ltmp437:
	bl	__clang_call_terminate
.Lfunc_end60:
	.size	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb, .Lfunc_end60-_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,"aG",@progbits,_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,comdat
	.p2align	2, 0x0
GCC_except_table60:
.Lexception16:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase4-.Lttbaseref4
.Lttbaseref4:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end16-.Lcst_begin16
.Lcst_begin16:
	.uleb128 .Lfunc_begin16-.Lfunc_begin16  // >> Call Site 1 <<
	.uleb128 .Ltmp435-.Lfunc_begin16        //   Call between .Lfunc_begin16 and .Ltmp435
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp435-.Lfunc_begin16        // >> Call Site 2 <<
	.uleb128 .Ltmp436-.Ltmp435              //   Call between .Ltmp435 and .Ltmp436
	.uleb128 .Ltmp437-.Lfunc_begin16        //     jumps to .Ltmp437
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp436-.Lfunc_begin16        // >> Call Site 3 <<
	.uleb128 .Lfunc_end60-.Ltmp436          //   Call between .Ltmp436 and .Lfunc_end60
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end16:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase4:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv,"axG",@progbits,_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv,comdat
	.weak	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv // -- Begin function _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	.p2align	2
	.type	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv,@function
_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv: // @_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	.cfi_startproc
// %bb.0:
	adrp	x8, :gottprel:_ZSt15__once_callable
	ldr	x8, [x8, :gottprel_lo12:_ZSt15__once_callable]
	mrs	x9, TPIDR_EL0
	ldr	x9, [x9, x8]
	ldp	x8, x10, [x9]
	ldp	x3, x11, [x8]
	ldr	x10, [x10]
	ldp	x8, x9, [x9, #16]
	add	x0, x10, x11, asr #1
	tbz	w11, #0, .LBB61_2
// %bb.1:
	ldr	x10, [x0]
	ldr	x3, [x10, x3]
.LBB61_2:
	ldr	x1, [x8]
	ldr	x2, [x9]
	br	x3
.Lfunc_end61:
	.size	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv, .Lfunc_end61-_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	.cfi_endproc
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE9_M_invokeERKSt9_Any_data
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE9_M_invokeERKSt9_Any_data,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE9_M_invokeERKSt9_Any_data: // @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE9_M_invokeERKSt9_Any_data"
.Lfunc_begin17:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception17
// %bb.0:
	sub	sp, sp, #64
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
	.cfi_remember_state
	mov	x20, x0
	mov	x19, x8
.Ltmp438:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	adrp	x1, .L.str.50
	add	x1, x1, :lo12:.L.str.50
	mov	w2, #6                          // =0x6
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp439:
.LBB62_1:
	ldr	x8, [x20]
	ldr	x9, [x8]
	str	xzr, [x8]
	str	x9, [x19]
	.cfi_def_cfa wsp, 64
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	ldr	x21, [sp, #32]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #64
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB62_2:
	.cfi_restore_state
.Ltmp440:
	mov	x21, x1
	bl	__cxa_begin_catch
	cmp	w21, #2
	b.eq	.LBB62_7
// %bb.3:
	add	x8, sp, #8
	bl	_ZSt17current_exceptionv
	ldr	x8, [x20]
	ldr	x10, [sp, #8]
	ldr	x8, [x8]
	str	xzr, [sp, #8]
	ldr	x9, [x8, #8]
	str	x10, [x8, #8]
	str	x9, [x29, #24]
	cbz	x9, .LBB62_6
// %bb.4:
	add	x0, x29, #24
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
	ldr	x8, [sp, #8]
	cbz	x8, .LBB62_6
// %bb.5:
	add	x0, sp, #8
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB62_6:
	bl	__cxa_end_catch
	b	.LBB62_1
.LBB62_7:
.Ltmp441:
	bl	__cxa_rethrow
.Ltmp442:
// %bb.8:
.LBB62_9:
.Ltmp443:
	mov	x19, x0
.Ltmp444:
	bl	__cxa_end_catch
.Ltmp445:
// %bb.10:
	mov	x0, x19
	bl	_Unwind_Resume
.LBB62_11:
.Ltmp446:
	bl	__clang_call_terminate
.Lfunc_end62:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE9_M_invokeERKSt9_Any_data, .Lfunc_end62-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE9_M_invokeERKSt9_Any_data
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table62:
.Lexception17:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase5-.Lttbaseref5
.Lttbaseref5:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end17-.Lcst_begin17
.Lcst_begin17:
	.uleb128 .Ltmp438-.Lfunc_begin17        // >> Call Site 1 <<
	.uleb128 .Ltmp439-.Ltmp438              //   Call between .Ltmp438 and .Ltmp439
	.uleb128 .Ltmp440-.Lfunc_begin17        //     jumps to .Ltmp440
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp439-.Lfunc_begin17        // >> Call Site 2 <<
	.uleb128 .Ltmp441-.Ltmp439              //   Call between .Ltmp439 and .Ltmp441
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp441-.Lfunc_begin17        // >> Call Site 3 <<
	.uleb128 .Ltmp442-.Ltmp441              //   Call between .Ltmp441 and .Ltmp442
	.uleb128 .Ltmp443-.Lfunc_begin17        //     jumps to .Ltmp443
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp444-.Lfunc_begin17        // >> Call Site 4 <<
	.uleb128 .Ltmp445-.Ltmp444              //   Call between .Ltmp444 and .Ltmp445
	.uleb128 .Ltmp446-.Lfunc_begin17        //     jumps to .Ltmp446
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp445-.Lfunc_begin17        // >> Call Site 5 <<
	.uleb128 .Lfunc_end62-.Ltmp445          //   Call between .Ltmp445 and .Lfunc_end62
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end17:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.byte	2                               // >> Action Record 2 <<
                                        //   Catch TypeInfo 2
	.byte	125                             //   Continue to action 1
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
.Ltmp497:                               // TypeInfo 2
	.xword	.L_ZTIN10__cxxabiv115__forced_unwindE.DW.stub-.Ltmp497
	.xword	0                               // TypeInfo 1
.Lttbase5:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation: // @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation"
	.cfi_startproc
// %bb.0:
	cmp	w2, #2
	b.eq	.LBB63_5
// %bb.1:
	cmp	w2, #1
	b.eq	.LBB63_4
// %bb.2:
	cbnz	w2, .LBB63_6
// %bb.3:
	adrp	x8, _ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE
	add	x8, x8, :lo12:_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE
	str	x8, [x0]
	mov	w0, wzr
	ret
.LBB63_4:
	str	x1, [x0]
	mov	w0, wzr
	ret
.LBB63_5:
	ldr	q0, [x1]
	str	q0, [x0]
.LBB63_6:
	mov	w0, wzr
	ret
.Lfunc_end63:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation, .Lfunc_end63-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev,"axG",@progbits,_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev,comdat
	.weak	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev // -- Begin function _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.p2align	2
	.type	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev,@function
_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev: // @_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.cfi_startproc
// %bb.0:
	ret
.Lfunc_end64:
	.size	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev, .Lfunc_end64-_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.cfi_endproc
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev: // @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev"
	.cfi_startproc
// %bb.0:
	b	_ZdlPv
.Lfunc_end65:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev, .Lfunc_end65-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv: // @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv"
.Lfunc_begin18:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception18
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
	ldr	x0, [x0, #48]
	cbz	x0, .LBB66_2
// %bb.1:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp447:
	blr	x8
.Ltmp448:
.LBB66_2:
	ldr	x0, [x19, #24]
	adrp	x8, _ZTVNSt13__future_base13_State_baseV2E+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base13_State_baseV2E+16
	str	xzr, [x19, #48]
	str	x8, [x19, #16]
	cbz	x0, .LBB66_4
// %bb.3:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp450:
	blr	x8
.Ltmp451:
.LBB66_4:
	str	xzr, [x19, #24]
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB66_5:
	.cfi_restore_state
.Ltmp452:
	bl	__clang_call_terminate
.LBB66_6:
.Ltmp449:
	bl	__clang_call_terminate
.Lfunc_end66:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv, .Lfunc_end66-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table66:
.Lexception18:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase6-.Lttbaseref6
.Lttbaseref6:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end18-.Lcst_begin18
.Lcst_begin18:
	.uleb128 .Ltmp447-.Lfunc_begin18        // >> Call Site 1 <<
	.uleb128 .Ltmp448-.Ltmp447              //   Call between .Ltmp447 and .Ltmp448
	.uleb128 .Ltmp449-.Lfunc_begin18        //     jumps to .Ltmp449
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp450-.Lfunc_begin18        // >> Call Site 2 <<
	.uleb128 .Ltmp451-.Ltmp450              //   Call between .Ltmp450 and .Ltmp451
	.uleb128 .Ltmp452-.Lfunc_begin18        //     jumps to .Ltmp452
	.byte	1                               //   On action: 1
.Lcst_end18:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase6:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv: // @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv"
	.cfi_startproc
// %bb.0:
	b	_ZdlPv
.Lfunc_end67:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv, .Lfunc_end67-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info: // @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info"
	.cfi_startproc
// %bb.0:
	adrp	x8, _ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
	add	x8, x8, :lo12:_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
	add	x0, x0, #16
	cmp	x1, x8
	b.eq	.LBB68_5
// %bb.1:
	ldr	x8, [x1, #8]
	adrp	x9, _ZTSSt19_Sp_make_shared_tag
	add	x9, x9, :lo12:_ZTSSt19_Sp_make_shared_tag
	cmp	x8, x9
	b.eq	.LBB68_5
// %bb.2:
	ldrb	w9, [x8]
	cmp	w9, #42
	b.eq	.LBB68_4
// %bb.3:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	str	x19, [sp, #16]                  // 8-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	adrp	x1, _ZTSSt19_Sp_make_shared_tag
	add	x1, x1, :lo12:_ZTSSt19_Sp_make_shared_tag
	mov	x19, x0
	mov	x0, x8
	bl	strcmp
	mov	w8, w0
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	cbz	w8, .LBB68_5
.LBB68_4:
	mov	x0, xzr
.LBB68_5:
	ret
.Lfunc_end68:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info, .Lfunc_end68-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED2Ev
	.type	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED2Ev,@function
_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED2Ev: // @"_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED2Ev"
.Lfunc_begin19:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception19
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
	ldr	x0, [x0, #32]
	cbz	x0, .LBB69_2
// %bb.1:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp453:
	blr	x8
.Ltmp454:
.LBB69_2:
	ldr	x0, [x19, #8]
	adrp	x8, _ZTVNSt13__future_base13_State_baseV2E+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base13_State_baseV2E+16
	str	xzr, [x19, #32]
	str	x8, [x19]
	cbz	x0, .LBB69_4
// %bb.3:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp456:
	blr	x8
.Ltmp457:
.LBB69_4:
	str	xzr, [x19, #8]
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB69_5:
	.cfi_restore_state
.Ltmp458:
	bl	__clang_call_terminate
.LBB69_6:
.Ltmp455:
	bl	__clang_call_terminate
.Lfunc_end69:
	.size	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED2Ev, .Lfunc_end69-_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED2Ev
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table69:
.Lexception19:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase7-.Lttbaseref7
.Lttbaseref7:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end19-.Lcst_begin19
.Lcst_begin19:
	.uleb128 .Ltmp453-.Lfunc_begin19        // >> Call Site 1 <<
	.uleb128 .Ltmp454-.Ltmp453              //   Call between .Ltmp453 and .Ltmp454
	.uleb128 .Ltmp455-.Lfunc_begin19        //     jumps to .Ltmp455
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp456-.Lfunc_begin19        // >> Call Site 2 <<
	.uleb128 .Ltmp457-.Ltmp456              //   Call between .Ltmp456 and .Ltmp457
	.uleb128 .Ltmp458-.Lfunc_begin19        //     jumps to .Ltmp458
	.byte	1                               //   On action: 1
.Lcst_end19:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase7:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED0Ev
	.type	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED0Ev,@function
_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED0Ev: // @"_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED0Ev"
.Lfunc_begin20:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception20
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
	ldr	x0, [x0, #32]
	cbz	x0, .LBB70_2
// %bb.1:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp459:
	blr	x8
.Ltmp460:
.LBB70_2:
	ldr	x0, [x19, #8]
	adrp	x8, _ZTVNSt13__future_base13_State_baseV2E+16
	add	x8, x8, :lo12:_ZTVNSt13__future_base13_State_baseV2E+16
	str	xzr, [x19, #32]
	str	x8, [x19]
	cbz	x0, .LBB70_4
// %bb.3:
	ldr	x8, [x0]
	ldr	x8, [x8]
.Ltmp462:
	blr	x8
.Ltmp463:
.LBB70_4:
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.LBB70_5:
	.cfi_restore_state
.Ltmp464:
	bl	__clang_call_terminate
.LBB70_6:
.Ltmp461:
	bl	__clang_call_terminate
.Lfunc_end70:
	.size	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED0Ev, .Lfunc_end70-_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED0Ev
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table70:
.Lexception20:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase8-.Lttbaseref8
.Lttbaseref8:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end20-.Lcst_begin20
.Lcst_begin20:
	.uleb128 .Ltmp459-.Lfunc_begin20        // >> Call Site 1 <<
	.uleb128 .Ltmp460-.Ltmp459              //   Call between .Ltmp459 and .Ltmp460
	.uleb128 .Ltmp461-.Lfunc_begin20        //     jumps to .Ltmp461
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp462-.Lfunc_begin20        // >> Call Site 2 <<
	.uleb128 .Ltmp463-.Ltmp462              //   Call between .Ltmp462 and .Ltmp463
	.uleb128 .Ltmp464-.Lfunc_begin20        //     jumps to .Ltmp464
	.byte	1                               //   On action: 1
.Lcst_end20:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase8:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE17_M_complete_asyncEv
	.type	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE17_M_complete_asyncEv,@function
_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE17_M_complete_asyncEv: // @"_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE17_M_complete_asyncEv"
.Lfunc_begin21:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception21
// %bb.0:
	sub	sp, sp, #64
	.cfi_def_cfa_offset 64
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	str	x19, [sp, #48]                  // 8-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	.cfi_remember_state
	add	x9, x0, #32
	add	x10, x0, #40
	adrp	x8, _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE9_M_invokeERKSt9_Any_data
	add	x8, x8, :lo12:_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE9_M_invokeERKSt9_Any_data
	stp	x9, x10, [sp]
	adrp	x9, _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	add	x9, x9, :lo12:_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	stp	x9, x8, [sp, #16]
.Ltmp465:
	mov	x1, sp
	mov	w2, #1                          // =0x1
	bl	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
.Ltmp466:
// %bb.1:
	ldr	x8, [sp, #16]
	cbz	x8, .LBB71_3
// %bb.2:
.Ltmp471:
	mov	x0, sp
	mov	x1, sp
	mov	w2, #3                          // =0x3
	blr	x8
.Ltmp472:
.LBB71_3:
	.cfi_def_cfa wsp, 64
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	ldr	x19, [sp, #48]                  // 8-byte Folded Reload
	add	sp, sp, #64
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB71_4:
	.cfi_restore_state
.Ltmp473:
	bl	__clang_call_terminate
.LBB71_5:
.Ltmp467:
	ldr	x8, [sp, #16]
	mov	x19, x0
	cbz	x8, .LBB71_7
// %bb.6:
.Ltmp468:
	mov	x0, sp
	mov	x1, sp
	mov	w2, #3                          // =0x3
	blr	x8
.Ltmp469:
.LBB71_7:
	mov	x0, x19
	bl	_Unwind_Resume
.LBB71_8:
.Ltmp470:
	bl	__clang_call_terminate
.Lfunc_end71:
	.size	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE17_M_complete_asyncEv, .Lfunc_end71-_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE17_M_complete_asyncEv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table71:
.Lexception21:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase9-.Lttbaseref9
.Lttbaseref9:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end21-.Lcst_begin21
.Lcst_begin21:
	.uleb128 .Ltmp465-.Lfunc_begin21        // >> Call Site 1 <<
	.uleb128 .Ltmp466-.Ltmp465              //   Call between .Ltmp465 and .Ltmp466
	.uleb128 .Ltmp467-.Lfunc_begin21        //     jumps to .Ltmp467
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp471-.Lfunc_begin21        // >> Call Site 2 <<
	.uleb128 .Ltmp472-.Ltmp471              //   Call between .Ltmp471 and .Ltmp472
	.uleb128 .Ltmp473-.Lfunc_begin21        //     jumps to .Ltmp473
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp468-.Lfunc_begin21        // >> Call Site 3 <<
	.uleb128 .Ltmp469-.Ltmp468              //   Call between .Ltmp468 and .Ltmp469
	.uleb128 .Ltmp470-.Lfunc_begin21        //     jumps to .Ltmp470
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp469-.Lfunc_begin21        // >> Call Site 4 <<
	.uleb128 .Lfunc_end71-.Ltmp469          //   Call between .Ltmp469 and .Lfunc_end71
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end21:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase9:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE21_M_is_deferred_futureEv
	.type	_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE21_M_is_deferred_futureEv,@function
_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE21_M_is_deferred_futureEv: // @"_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE21_M_is_deferred_futureEv"
	.cfi_startproc
// %bb.0:
	mov	w0, #1                          // =0x1
	ret
.Lfunc_end72:
	.size	_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE21_M_is_deferred_futureEv, .Lfunc_end72-_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE21_M_is_deferred_futureEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EED0Ev,"axG",@progbits,_ZNSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EED0Ev,comdat
	.weak	_ZNSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EED0Ev // -- Begin function _ZNSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EED0Ev
	.p2align	2
	.type	_ZNSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EED0Ev,@function
_ZNSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EED0Ev: // @_ZNSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EED0Ev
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
	bl	_ZNSt19__codecvt_utf8_baseIwED2Ev
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.Lfunc_end73:
	.size	_ZNSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EED0Ev, .Lfunc_end73-_ZNSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EED0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_,"axG",@progbits,_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_,comdat
	.weak	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_ // -- Begin function _ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_
	.p2align	2
	.type	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_,@function
_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_: // @_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_
.Lfunc_begin22:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception22
// %bb.0:
	sub	sp, sp, #64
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
	.cfi_remember_state
	ldrb	w10, [x0, #40]
	mov	x9, x2
	mov	x20, x0
	mov	x19, x8
	cbnz	w10, .LBB74_2
// %bb.1:
	str	xzr, [x20, #24]
.LBB74_2:
	adrp	x21, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x21, x21, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	mov	x5, x20
	add	x8, x21, #24
	ldr	x3, [x5], #32
	str	x8, [sp, #8]
.Ltmp474:
	adrp	x6, _ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_
	add	x6, x6, :lo12:_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_
	add	x2, sp, #8
	add	x4, x20, #24
	mov	x0, x1
	mov	x1, x9
	mov	x7, xzr
	bl	_ZSt16__do_str_codecvtISswSt7codecvtIwc11__mbstate_tES1_MS2_KFNSt12codecvt_base6resultERS1_PKwS7_RS7_PcS9_RS9_EEbPKT0_SF_RT_RKT1_RT2_RmT3_
.Ltmp475:
// %bb.3:
	tbz	w0, #0, .LBB74_5
// %bb.4:
	ldr	x9, [sp, #8]
	add	x8, x21, #24
	str	x8, [sp, #8]
	str	x9, [x19]
	b	.LBB74_12
.LBB74_5:
	ldrb	w8, [x20, #41]
	cbz	w8, .LBB74_20
// %bb.6:
	ldr	x0, [x20, #8]
	ldur	w9, [x0, #-8]
	sub	x8, x0, #24
	tbnz	w9, #31, .LBB74_10
// %bb.7:
	cmp	x8, x21
	b.eq	.LBB74_11
// %bb.8:
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB74_19
// %bb.9:
	add	w8, w9, #1
	stur	w8, [x0, #-8]
	b	.LBB74_11
.LBB74_10:
.Ltmp476:
	add	x1, x29, #31
	mov	x0, x8
	mov	x2, xzr
	bl	_ZNSs4_Rep8_M_cloneERKSaIcEm
.Ltmp477:
.LBB74_11:
	ldr	x8, [sp, #8]
	str	x0, [x19]
.LBB74_12:
	sub	x19, x8, #24
	cmp	x19, x21
	b.ne	.LBB74_14
.LBB74_13:
	.cfi_def_cfa wsp, 64
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	ldr	x21, [sp, #32]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #64
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB74_14:
	.cfi_restore_state
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB74_16
// %bb.15:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB74_17
.LBB74_16:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB74_17:
	cmp	w0, #0
	b.gt	.LBB74_13
// %bb.18:
	mov	x0, x19
	bl	_ZdlPv
	b	.LBB74_13
.LBB74_19:
	sub	x1, x0, #8
	mov	x20, x0
	mov	w0, #1                          // =0x1
	bl	__aarch64_ldadd4_acq_rel
	mov	x0, x20
	b	.LBB74_11
.LBB74_20:
.Ltmp478:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	_ZSt19__throw_range_errorPKc
.Ltmp479:
// %bb.21:
.LBB74_22:
.Ltmp480:
	mov	x19, x0
	add	x0, sp, #8
	bl	_ZNSsD2Ev
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end74:
	.size	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_, .Lfunc_end74-_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_,"aG",@progbits,_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_,comdat
	.p2align	2, 0x0
GCC_except_table74:
.Lexception22:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end22-.Lcst_begin22
.Lcst_begin22:
	.uleb128 .Ltmp474-.Lfunc_begin22        // >> Call Site 1 <<
	.uleb128 .Ltmp477-.Ltmp474              //   Call between .Ltmp474 and .Ltmp477
	.uleb128 .Ltmp480-.Lfunc_begin22        //     jumps to .Ltmp480
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp477-.Lfunc_begin22        // >> Call Site 2 <<
	.uleb128 .Ltmp478-.Ltmp477              //   Call between .Ltmp477 and .Ltmp478
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp478-.Lfunc_begin22        // >> Call Site 3 <<
	.uleb128 .Ltmp479-.Ltmp478              //   Call between .Ltmp478 and .Ltmp479
	.uleb128 .Ltmp480-.Lfunc_begin22        //     jumps to .Ltmp480
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp479-.Lfunc_begin22        // >> Call Site 4 <<
	.uleb128 .Lfunc_end74-.Ltmp479          //   Call between .Ltmp479 and .Lfunc_end74
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end22:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_,"axG",@progbits,_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_,comdat
	.weak	_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_ // -- Begin function _ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_
	.p2align	2
	.type	_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_,@function
_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_: // @_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_
	.cfi_startproc
// %bb.0:
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
	br	x8
.Lfunc_end75:
	.size	_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_, .Lfunc_end75-_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZSt16__do_str_codecvtISswSt7codecvtIwc11__mbstate_tES1_MS2_KFNSt12codecvt_base6resultERS1_PKwS7_RS7_PcS9_RS9_EEbPKT0_SF_RT_RKT1_RT2_RmT3_,"axG",@progbits,_ZSt16__do_str_codecvtISswSt7codecvtIwc11__mbstate_tES1_MS2_KFNSt12codecvt_base6resultERS1_PKwS7_RS7_PcS9_RS9_EEbPKT0_SF_RT_RKT1_RT2_RmT3_,comdat
	.weak	_ZSt16__do_str_codecvtISswSt7codecvtIwc11__mbstate_tES1_MS2_KFNSt12codecvt_base6resultERS1_PKwS7_RS7_PcS9_RS9_EEbPKT0_SF_RT_RKT1_RT2_RmT3_ // -- Begin function _ZSt16__do_str_codecvtISswSt7codecvtIwc11__mbstate_tES1_MS2_KFNSt12codecvt_base6resultERS1_PKwS7_RS7_PcS9_RS9_EEbPKT0_SF_RT_RKT1_RT2_RmT3_
	.p2align	2
	.type	_ZSt16__do_str_codecvtISswSt7codecvtIwc11__mbstate_tES1_MS2_KFNSt12codecvt_base6resultERS1_PKwS7_RS7_PcS9_RS9_EEbPKT0_SF_RT_RKT1_RT2_RmT3_,@function
_ZSt16__do_str_codecvtISswSt7codecvtIwc11__mbstate_tES1_MS2_KFNSt12codecvt_base6resultERS1_PKwS7_RS7_PcS9_RS9_EEbPKT0_SF_RT_RKT1_RT2_RmT3_: // @_ZSt16__do_str_codecvtISswSt7codecvtIwc11__mbstate_tES1_MS2_KFNSt12codecvt_base6resultERS1_PKwS7_RS7_PcS9_RS9_EEbPKT0_SF_RT_RKT1_RT2_RmT3_
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #128
	.cfi_def_cfa_offset 128
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	stp	x28, x27, [sp, #48]             // 16-byte Folded Spill
	stp	x26, x25, [sp, #64]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #80]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #96]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #112]            // 16-byte Folded Spill
	add	x29, sp, #32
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
	mov	x20, x2
	cmp	x0, x1
	adrp	x10, __libc_single_threaded
	b.eq	.LBB76_33
// %bb.1:
	ldr	x8, [x3]
	stur	x0, [x29, #-8]
	mov	x28, x0
	mov	x0, x3
	mov	x22, x7
	mov	x23, x6
	ldr	x8, [x8, #64]
	mov	x24, x1
	mov	x25, x4
	str	x5, [sp, #8]                    // 8-byte Folded Spill
	mov	x19, x3
	blr	x8
	ldr	x8, [x20]
	add	w9, w0, #1
	add	x26, x19, x22, asr #1
	sxtw	x21, w9
	mov	x27, xzr
	mov	w19, #-1                        // =0xffffffff
	ldur	x9, [x8, #-24]
	str	x28, [sp]                       // 8-byte Folded Spill
	mov	x8, x28
	adrp	x28, __libc_single_threaded
.LBB76_2:                               // =>This Inner Loop Header: Depth=1
	sub	x8, x24, x8
	mov	x10, #-7                        // =0xfffffffffffffff9
	asr	x8, x8, #2
	movk	x10, #16383, lsl #48
	mul	x1, x8, x21
	add	x8, x1, x9
	cmp	x8, x10
	b.hi	.LBB76_58
// %bb.3:                               //   in Loop: Header=BB76_2 Depth=1
	cmp	x9, x8
	b.hs	.LBB76_5
// %bb.4:                               //   in Loop: Header=BB76_2 Depth=1
	mov	x0, x20
	mov	w2, wzr
	bl	_ZNSs6appendEmc
	b	.LBB76_7
.LBB76_5:                               //   in Loop: Header=BB76_2 Depth=1
	b.ls	.LBB76_7
// %bb.6:                               //   in Loop: Header=BB76_2 Depth=1
	neg	x2, x1
	mov	x0, x20
	mov	x1, x8
	mov	x3, xzr
	bl	_ZNSs9_M_mutateEmmm
.LBB76_7:                               //   in Loop: Header=BB76_2 Depth=1
	ldr	x8, [x20]
	ldur	w9, [x8, #-8]
	tbnz	w9, #31, .LBB76_13
// %bb.8:                               //   in Loop: Header=BB76_2 Depth=1
	ldur	x10, [x8, #-24]
	cbz	x10, .LBB76_13
// %bb.9:                               //   in Loop: Header=BB76_2 Depth=1
	ldrb	w10, [x28, :lo12:__libc_single_threaded]
	cbz	w10, .LBB76_31
// %bb.10:                              //   in Loop: Header=BB76_2 Depth=1
	cmp	w9, #1
	b.lt	.LBB76_12
.LBB76_11:                              //   in Loop: Header=BB76_2 Depth=1
	mov	x0, x20
	mov	x1, xzr
	mov	x2, xzr
	mov	x3, xzr
	bl	_ZNSs9_M_mutateEmmm
.LBB76_12:                              //   in Loop: Header=BB76_2 Depth=1
	ldr	x8, [x20]
	stur	w19, [x8, #-8]
.LBB76_13:                              //   in Loop: Header=BB76_2 Depth=1
	add	x9, x8, x27
	ldur	x27, [x8, #-24]
	str	x9, [sp, #16]
	ldur	w9, [x8, #-8]
	tbnz	w9, #31, .LBB76_19
// %bb.14:                              //   in Loop: Header=BB76_2 Depth=1
	cbz	x27, .LBB76_19
// %bb.15:                              //   in Loop: Header=BB76_2 Depth=1
	ldrb	w10, [x28, :lo12:__libc_single_threaded]
	cbz	w10, .LBB76_30
// %bb.16:                              //   in Loop: Header=BB76_2 Depth=1
	cmp	w9, #1
	b.lt	.LBB76_18
.LBB76_17:                              //   in Loop: Header=BB76_2 Depth=1
	mov	x0, x20
	mov	x1, xzr
	mov	x2, xzr
	mov	x3, xzr
	bl	_ZNSs9_M_mutateEmmm
.LBB76_18:                              //   in Loop: Header=BB76_2 Depth=1
	ldr	x8, [x20]
	stur	w19, [x8, #-8]
.LBB76_19:                              //   in Loop: Header=BB76_2 Depth=1
	mov	x9, x23
	tbz	w22, #0, .LBB76_21
// %bb.20:                              //   in Loop: Header=BB76_2 Depth=1
	ldr	x9, [x26]
	ldr	x9, [x9, x23]
.LBB76_21:                              //   in Loop: Header=BB76_2 Depth=1
	ldur	x2, [x29, #-8]
	ldr	x5, [sp, #16]
	sub	x4, x29, #8
	add	x6, x27, x8
	add	x7, sp, #16
	mov	x0, x26
	mov	x1, x25
	mov	x3, x24
	blr	x9
	ldr	x9, [x20]
	ldr	x27, [sp, #16]
	ldur	w8, [x9, #-8]
	tbnz	w8, #31, .LBB76_27
// %bb.22:                              //   in Loop: Header=BB76_2 Depth=1
	ldur	x10, [x9, #-24]
	cbz	x10, .LBB76_27
// %bb.23:                              //   in Loop: Header=BB76_2 Depth=1
	ldrb	w10, [x28, :lo12:__libc_single_threaded]
	cbz	w10, .LBB76_32
// %bb.24:                              //   in Loop: Header=BB76_2 Depth=1
	cmp	w8, #1
	b.lt	.LBB76_26
.LBB76_25:                              //   in Loop: Header=BB76_2 Depth=1
	mov	w28, w0
	mov	x0, x20
	mov	x1, xzr
	mov	x2, xzr
	mov	x3, xzr
	bl	_ZNSs9_M_mutateEmmm
	mov	w0, w28
	adrp	x28, __libc_single_threaded
.LBB76_26:                              //   in Loop: Header=BB76_2 Depth=1
	ldr	x9, [x20]
	stur	w19, [x9, #-8]
.LBB76_27:                              //   in Loop: Header=BB76_2 Depth=1
	ldur	x8, [x29, #-8]
	cmp	w0, #1
	sub	x27, x27, x9
	b.ne	.LBB76_35
// %bb.28:                              //   in Loop: Header=BB76_2 Depth=1
	cmp	x8, x24
	b.eq	.LBB76_35
// %bb.29:                              //   in Loop: Header=BB76_2 Depth=1
	ldur	x9, [x9, #-24]
	sub	x10, x9, x27
	cmp	x10, x21
	b.lt	.LBB76_2
	b	.LBB76_38
.LBB76_30:                              //   in Loop: Header=BB76_2 Depth=1
	sub	x8, x8, #8
	ldar	w9, [x8]
	cmp	w9, #1
	b.ge	.LBB76_17
	b	.LBB76_18
.LBB76_31:                              //   in Loop: Header=BB76_2 Depth=1
	sub	x8, x8, #8
	ldar	w9, [x8]
	cmp	w9, #1
	b.ge	.LBB76_11
	b	.LBB76_12
.LBB76_32:                              //   in Loop: Header=BB76_2 Depth=1
	sub	x8, x9, #8
	ldar	w8, [x8]
	cmp	w8, #1
	b.ge	.LBB76_25
	b	.LBB76_26
.LBB76_33:
	ldrb	w9, [x10, :lo12:__libc_single_threaded]
	ldr	x8, [x20]
	cbz	w9, .LBB76_45
// %bb.34:
	ldur	w9, [x8, #-8]
	b	.LBB76_46
.LBB76_35:
	cmp	w0, #2
	b.ne	.LBB76_37
// %bb.36:
	ldr	x19, [sp, #8]                   // 8-byte Folded Reload
	mov	w0, wzr
	b	.LBB76_44
.LBB76_37:
	ldur	x9, [x9, #-24]
.LBB76_38:
	mov	x8, #-7                         // =0xfffffffffffffff9
	movk	x8, #16383, lsl #48
	cmp	x27, x8
	b.hi	.LBB76_58
// %bb.39:
	ldr	x19, [sp, #8]                   // 8-byte Folded Reload
	subs	x2, x9, x27
	b.hs	.LBB76_41
// %bb.40:
	sub	x1, x27, x9
	mov	x0, x20
	mov	w2, wzr
	bl	_ZNSs6appendEmc
	b	.LBB76_43
.LBB76_41:
	b.ls	.LBB76_43
// %bb.42:
	mov	x0, x20
	mov	x1, x27
	mov	x3, xzr
	bl	_ZNSs9_M_mutateEmmm
.LBB76_43:
	ldur	x8, [x29, #-8]
	mov	w0, #1                          // =0x1
.LBB76_44:
	ldr	x9, [sp]                        // 8-byte Folded Reload
	sub	x8, x8, x9
	asr	x8, x8, #2
	str	x8, [x19]
	b	.LBB76_51
.LBB76_45:
	sub	x8, x8, #8
	ldar	w9, [x8]
	ldr	x8, [x20]
.LBB76_46:
	cmp	w9, #1
	sub	x21, x8, #24
	b.lt	.LBB76_49
// %bb.47:
	adrp	x19, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x19, x19, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	cmp	x21, x19
	b.ne	.LBB76_52
.LBB76_48:
	add	x8, x19, #24
	str	x8, [x20]
	b	.LBB76_50
.LBB76_49:
	adrp	x9, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x9, x9, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	cmp	x21, x9
	b.ne	.LBB76_54
.LBB76_50:
	str	xzr, [x5]
	mov	w0, #1                          // =0x1
.LBB76_51:
	.cfi_def_cfa wsp, 128
	ldp	x20, x19, [sp, #112]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             // 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             // 16-byte Folded Reload
	ldp	x28, x27, [sp, #48]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #128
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
.LBB76_52:
	.cfi_restore_state
	ldrb	w9, [x10, :lo12:__libc_single_threaded]
	mov	x22, x5
	cbz	w9, .LBB76_55
// %bb.53:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB76_56
.LBB76_54:
	stur	wzr, [x8, #-8]
	stur	xzr, [x8, #-24]
	strb	wzr, [x8]
	b	.LBB76_50
.LBB76_55:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB76_56:
	cmp	w0, #0
	mov	x5, x22
	b.gt	.LBB76_48
// %bb.57:
	mov	x0, x21
	mov	x21, x5
	bl	_ZdlPv
	mov	x5, x21
	b	.LBB76_48
.LBB76_58:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end76:
	.size	_ZSt16__do_str_codecvtISswSt7codecvtIwc11__mbstate_tES1_MS2_KFNSt12codecvt_base6resultERS1_PKwS7_RS7_PcS9_RS9_EEbPKT0_SF_RT_RKT1_RT2_RmT3_, .Lfunc_end76-_ZSt16__do_str_codecvtISswSt7codecvtIwc11__mbstate_tES1_MS2_KFNSt12codecvt_base6resultERS1_PKwS7_RS7_PcS9_RS9_EEbPKT0_SF_RT_RKT1_RT2_RmT3_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_,"axG",@progbits,_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_,comdat
	.weak	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_ // -- Begin function _ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_
	.p2align	2
	.type	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_,@function
_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_: // @_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_
.Lfunc_begin23:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception23
// %bb.0:
	sub	sp, sp, #64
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
	.cfi_remember_state
	ldrb	w10, [x0, #40]
	mov	x9, x2
	mov	x20, x0
	mov	x19, x8
	cbnz	w10, .LBB77_2
// %bb.1:
	str	xzr, [x20, #24]
.LBB77_2:
	adrp	x21, _ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE
	add	x21, x21, :lo12:_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE
	mov	x5, x20
	add	x8, x21, #24
	ldr	x3, [x5], #32
	str	x8, [sp, #8]
.Ltmp481:
	adrp	x6, _ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_
	add	x6, x6, :lo12:_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_
	add	x2, sp, #8
	add	x4, x20, #24
	mov	x0, x1
	mov	x1, x9
	mov	x7, xzr
	bl	_ZSt16__do_str_codecvtISbIwSt11char_traitsIwESaIwEEcSt7codecvtIwc11__mbstate_tES5_MS6_KFNSt12codecvt_base6resultERS5_PKcSB_RSB_PwSD_RSD_EEbPKT0_SJ_RT_RKT1_RT2_RmT3_
.Ltmp482:
// %bb.3:
	tbz	w0, #0, .LBB77_5
// %bb.4:
	ldr	x9, [sp, #8]
	add	x8, x21, #24
	str	x8, [sp, #8]
	str	x9, [x19]
	b	.LBB77_12
.LBB77_5:
	ldrb	w8, [x20, #41]
	cbz	w8, .LBB77_20
// %bb.6:
	ldr	x0, [x20, #16]
	ldur	w9, [x0, #-8]
	sub	x8, x0, #24
	tbnz	w9, #31, .LBB77_10
// %bb.7:
	cmp	x8, x21
	b.eq	.LBB77_11
// %bb.8:
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB77_19
// %bb.9:
	add	w8, w9, #1
	stur	w8, [x0, #-8]
	b	.LBB77_11
.LBB77_10:
.Ltmp483:
	add	x1, x29, #31
	mov	x0, x8
	mov	x2, xzr
	bl	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_m
.Ltmp484:
.LBB77_11:
	ldr	x8, [sp, #8]
	str	x0, [x19]
.LBB77_12:
	sub	x19, x8, #24
	cmp	x19, x21
	b.ne	.LBB77_14
.LBB77_13:
	.cfi_def_cfa wsp, 64
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	ldr	x21, [sp, #32]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #64
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB77_14:
	.cfi_restore_state
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB77_16
// %bb.15:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB77_17
.LBB77_16:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB77_17:
	cmp	w0, #0
	b.gt	.LBB77_13
// %bb.18:
	mov	x0, x19
	bl	_ZdlPv
	b	.LBB77_13
.LBB77_19:
	sub	x1, x0, #8
	mov	x20, x0
	mov	w0, #1                          // =0x1
	bl	__aarch64_ldadd4_acq_rel
	mov	x0, x20
	b	.LBB77_11
.LBB77_20:
.Ltmp485:
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	bl	_ZSt19__throw_range_errorPKc
.Ltmp486:
// %bb.21:
.LBB77_22:
.Ltmp487:
	mov	x19, x0
	add	x0, sp, #8
	bl	_ZNSbIwSt11char_traitsIwESaIwEED2Ev
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end77:
	.size	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_, .Lfunc_end77-_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_,"aG",@progbits,_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_,comdat
	.p2align	2, 0x0
GCC_except_table77:
.Lexception23:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end23-.Lcst_begin23
.Lcst_begin23:
	.uleb128 .Ltmp481-.Lfunc_begin23        // >> Call Site 1 <<
	.uleb128 .Ltmp484-.Ltmp481              //   Call between .Ltmp481 and .Ltmp484
	.uleb128 .Ltmp487-.Lfunc_begin23        //     jumps to .Ltmp487
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp484-.Lfunc_begin23        // >> Call Site 2 <<
	.uleb128 .Ltmp485-.Ltmp484              //   Call between .Ltmp484 and .Ltmp485
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp485-.Lfunc_begin23        // >> Call Site 3 <<
	.uleb128 .Ltmp486-.Ltmp485              //   Call between .Ltmp485 and .Ltmp486
	.uleb128 .Ltmp487-.Lfunc_begin23        //     jumps to .Ltmp487
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp486-.Lfunc_begin23        // >> Call Site 4 <<
	.uleb128 .Lfunc_end77-.Ltmp486          //   Call between .Ltmp486 and .Lfunc_end77
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end23:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_,"axG",@progbits,_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_,comdat
	.weak	_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_ // -- Begin function _ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_
	.p2align	2
	.type	_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_,@function
_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_: // @_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_
	.cfi_startproc
// %bb.0:
	ldr	x8, [x0]
	ldr	x8, [x8, #32]
	br	x8
.Lfunc_end78:
	.size	_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_, .Lfunc_end78-_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZSt16__do_str_codecvtISbIwSt11char_traitsIwESaIwEEcSt7codecvtIwc11__mbstate_tES5_MS6_KFNSt12codecvt_base6resultERS5_PKcSB_RSB_PwSD_RSD_EEbPKT0_SJ_RT_RKT1_RT2_RmT3_,"axG",@progbits,_ZSt16__do_str_codecvtISbIwSt11char_traitsIwESaIwEEcSt7codecvtIwc11__mbstate_tES5_MS6_KFNSt12codecvt_base6resultERS5_PKcSB_RSB_PwSD_RSD_EEbPKT0_SJ_RT_RKT1_RT2_RmT3_,comdat
	.weak	_ZSt16__do_str_codecvtISbIwSt11char_traitsIwESaIwEEcSt7codecvtIwc11__mbstate_tES5_MS6_KFNSt12codecvt_base6resultERS5_PKcSB_RSB_PwSD_RSD_EEbPKT0_SJ_RT_RKT1_RT2_RmT3_ // -- Begin function _ZSt16__do_str_codecvtISbIwSt11char_traitsIwESaIwEEcSt7codecvtIwc11__mbstate_tES5_MS6_KFNSt12codecvt_base6resultERS5_PKcSB_RSB_PwSD_RSD_EEbPKT0_SJ_RT_RKT1_RT2_RmT3_
	.p2align	2
	.type	_ZSt16__do_str_codecvtISbIwSt11char_traitsIwESaIwEEcSt7codecvtIwc11__mbstate_tES5_MS6_KFNSt12codecvt_base6resultERS5_PKcSB_RSB_PwSD_RSD_EEbPKT0_SJ_RT_RKT1_RT2_RmT3_,@function
_ZSt16__do_str_codecvtISbIwSt11char_traitsIwESaIwEEcSt7codecvtIwc11__mbstate_tES5_MS6_KFNSt12codecvt_base6resultERS5_PKcSB_RSB_PwSD_RSD_EEbPKT0_SJ_RT_RKT1_RT2_RmT3_: // @_ZSt16__do_str_codecvtISbIwSt11char_traitsIwESaIwEEcSt7codecvtIwc11__mbstate_tES5_MS6_KFNSt12codecvt_base6resultERS5_PKcSB_RSB_PwSD_RSD_EEbPKT0_SJ_RT_RKT1_RT2_RmT3_
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #128
	.cfi_def_cfa_offset 128
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	stp	x28, x27, [sp, #48]             // 16-byte Folded Spill
	stp	x26, x25, [sp, #64]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #80]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #96]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #112]            // 16-byte Folded Spill
	add	x29, sp, #32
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
	mov	x20, x2
	cmp	x0, x1
	adrp	x10, __libc_single_threaded
	b.eq	.LBB79_33
// %bb.1:
	ldr	x8, [x3]
	stur	x0, [x29, #-8]
	mov	x28, x0
	mov	x0, x3
	mov	x22, x7
	mov	x23, x6
	ldr	x8, [x8, #64]
	mov	x24, x1
	mov	x25, x4
	str	x5, [sp, #8]                    // 8-byte Folded Spill
	mov	x21, x3
	blr	x8
	ldr	x8, [x20]
	add	w9, w0, #1
	add	x26, x21, x22, asr #1
	sxtw	x19, w9
	mov	x27, xzr
	mov	w21, #-1                        // =0xffffffff
	ldur	x9, [x8, #-24]
	str	x28, [sp]                       // 8-byte Folded Spill
	mov	x10, x28
	adrp	x28, __libc_single_threaded
.LBB79_2:                               // =>This Inner Loop Header: Depth=1
	sub	x8, x24, x10
	mov	x10, #1152921504606846975       // =0xfffffffffffffff
	mul	x1, x8, x19
	add	x8, x1, x9
	cmp	x8, x10
	b.hs	.LBB79_58
// %bb.3:                               //   in Loop: Header=BB79_2 Depth=1
	cmp	x9, x8
	b.hs	.LBB79_5
// %bb.4:                               //   in Loop: Header=BB79_2 Depth=1
	mov	x0, x20
	mov	w2, wzr
	bl	_ZNSbIwSt11char_traitsIwESaIwEE6appendEmw
	b	.LBB79_7
.LBB79_5:                               //   in Loop: Header=BB79_2 Depth=1
	b.ls	.LBB79_7
// %bb.6:                               //   in Loop: Header=BB79_2 Depth=1
	neg	x2, x1
	mov	x0, x20
	mov	x1, x8
	mov	x3, xzr
	bl	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEmmm
.LBB79_7:                               //   in Loop: Header=BB79_2 Depth=1
	ldr	x8, [x20]
	ldur	w9, [x8, #-8]
	tbnz	w9, #31, .LBB79_13
// %bb.8:                               //   in Loop: Header=BB79_2 Depth=1
	ldur	x10, [x8, #-24]
	cbz	x10, .LBB79_13
// %bb.9:                               //   in Loop: Header=BB79_2 Depth=1
	ldrb	w10, [x28, :lo12:__libc_single_threaded]
	cbz	w10, .LBB79_31
// %bb.10:                              //   in Loop: Header=BB79_2 Depth=1
	cmp	w9, #1
	b.lt	.LBB79_12
.LBB79_11:                              //   in Loop: Header=BB79_2 Depth=1
	mov	x0, x20
	mov	x1, xzr
	mov	x2, xzr
	mov	x3, xzr
	bl	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEmmm
.LBB79_12:                              //   in Loop: Header=BB79_2 Depth=1
	ldr	x8, [x20]
	stur	w21, [x8, #-8]
.LBB79_13:                              //   in Loop: Header=BB79_2 Depth=1
	add	x9, x8, x27, lsl #2
	ldur	x27, [x8, #-24]
	str	x9, [sp, #16]
	ldur	w9, [x8, #-8]
	tbnz	w9, #31, .LBB79_19
// %bb.14:                              //   in Loop: Header=BB79_2 Depth=1
	cbz	x27, .LBB79_19
// %bb.15:                              //   in Loop: Header=BB79_2 Depth=1
	ldrb	w10, [x28, :lo12:__libc_single_threaded]
	cbz	w10, .LBB79_30
// %bb.16:                              //   in Loop: Header=BB79_2 Depth=1
	cmp	w9, #1
	b.lt	.LBB79_18
.LBB79_17:                              //   in Loop: Header=BB79_2 Depth=1
	mov	x0, x20
	mov	x1, xzr
	mov	x2, xzr
	mov	x3, xzr
	bl	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEmmm
.LBB79_18:                              //   in Loop: Header=BB79_2 Depth=1
	ldr	x8, [x20]
	stur	w21, [x8, #-8]
.LBB79_19:                              //   in Loop: Header=BB79_2 Depth=1
	mov	x9, x23
	tbz	w22, #0, .LBB79_21
// %bb.20:                              //   in Loop: Header=BB79_2 Depth=1
	ldr	x9, [x26]
	ldr	x9, [x9, x23]
.LBB79_21:                              //   in Loop: Header=BB79_2 Depth=1
	add	x6, x8, x27, lsl #2
	ldur	x2, [x29, #-8]
	ldr	x5, [sp, #16]
	sub	x4, x29, #8
	add	x7, sp, #16
	mov	x0, x26
	mov	x1, x25
	mov	x3, x24
	blr	x9
	ldr	x8, [x20]
	ldr	x27, [sp, #16]
	ldur	w9, [x8, #-8]
	tbnz	w9, #31, .LBB79_27
// %bb.22:                              //   in Loop: Header=BB79_2 Depth=1
	ldur	x10, [x8, #-24]
	cbz	x10, .LBB79_27
// %bb.23:                              //   in Loop: Header=BB79_2 Depth=1
	ldrb	w10, [x28, :lo12:__libc_single_threaded]
	cbz	w10, .LBB79_32
// %bb.24:                              //   in Loop: Header=BB79_2 Depth=1
	cmp	w9, #1
	b.lt	.LBB79_26
.LBB79_25:                              //   in Loop: Header=BB79_2 Depth=1
	mov	w28, w0
	mov	x0, x20
	mov	x1, xzr
	mov	x2, xzr
	mov	x3, xzr
	bl	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEmmm
	mov	w0, w28
	adrp	x28, __libc_single_threaded
.LBB79_26:                              //   in Loop: Header=BB79_2 Depth=1
	ldr	x8, [x20]
	stur	w21, [x8, #-8]
.LBB79_27:                              //   in Loop: Header=BB79_2 Depth=1
	sub	x9, x27, x8
	ldur	x10, [x29, #-8]
	cmp	w0, #1
	asr	x27, x9, #2
	b.ne	.LBB79_35
// %bb.28:                              //   in Loop: Header=BB79_2 Depth=1
	cmp	x10, x24
	b.eq	.LBB79_35
// %bb.29:                              //   in Loop: Header=BB79_2 Depth=1
	ldur	x9, [x8, #-24]
	sub	x8, x9, x27
	cmp	x8, x19
	b.lt	.LBB79_2
	b	.LBB79_38
.LBB79_30:                              //   in Loop: Header=BB79_2 Depth=1
	sub	x8, x8, #8
	ldar	w9, [x8]
	cmp	w9, #1
	b.ge	.LBB79_17
	b	.LBB79_18
.LBB79_31:                              //   in Loop: Header=BB79_2 Depth=1
	sub	x8, x8, #8
	ldar	w9, [x8]
	cmp	w9, #1
	b.ge	.LBB79_11
	b	.LBB79_12
.LBB79_32:                              //   in Loop: Header=BB79_2 Depth=1
	sub	x8, x8, #8
	ldar	w9, [x8]
	cmp	w9, #1
	b.ge	.LBB79_25
	b	.LBB79_26
.LBB79_33:
	ldrb	w9, [x10, :lo12:__libc_single_threaded]
	ldr	x8, [x20]
	cbz	w9, .LBB79_45
// %bb.34:
	ldur	w9, [x8, #-8]
	b	.LBB79_46
.LBB79_35:
	cmp	w0, #2
	b.ne	.LBB79_37
// %bb.36:
	ldr	x19, [sp, #8]                   // 8-byte Folded Reload
	mov	w0, wzr
	b	.LBB79_44
.LBB79_37:
	ldur	x9, [x8, #-24]
.LBB79_38:
	mov	x8, #1152921504606846975        // =0xfffffffffffffff
	cmp	x27, x8
	b.hs	.LBB79_58
// %bb.39:
	ldr	x19, [sp, #8]                   // 8-byte Folded Reload
	subs	x2, x9, x27
	b.hs	.LBB79_41
// %bb.40:
	sub	x1, x27, x9
	mov	x0, x20
	mov	w2, wzr
	bl	_ZNSbIwSt11char_traitsIwESaIwEE6appendEmw
	b	.LBB79_43
.LBB79_41:
	b.ls	.LBB79_43
// %bb.42:
	mov	x0, x20
	mov	x1, x27
	mov	x3, xzr
	bl	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEmmm
.LBB79_43:
	ldur	x10, [x29, #-8]
	mov	w0, #1                          // =0x1
.LBB79_44:
	ldr	x8, [sp]                        // 8-byte Folded Reload
	sub	x8, x10, x8
	str	x8, [x19]
	b	.LBB79_51
.LBB79_45:
	sub	x8, x8, #8
	ldar	w9, [x8]
	ldr	x8, [x20]
.LBB79_46:
	cmp	w9, #1
	sub	x21, x8, #24
	b.lt	.LBB79_49
// %bb.47:
	adrp	x19, _ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE
	add	x19, x19, :lo12:_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE
	cmp	x21, x19
	b.ne	.LBB79_52
.LBB79_48:
	add	x8, x19, #24
	str	x8, [x20]
	b	.LBB79_50
.LBB79_49:
	adrp	x9, _ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE
	add	x9, x9, :lo12:_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE
	cmp	x21, x9
	b.ne	.LBB79_54
.LBB79_50:
	str	xzr, [x5]
	mov	w0, #1                          // =0x1
.LBB79_51:
	.cfi_def_cfa wsp, 128
	ldp	x20, x19, [sp, #112]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             // 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             // 16-byte Folded Reload
	ldp	x28, x27, [sp, #48]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #128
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
.LBB79_52:
	.cfi_restore_state
	ldrb	w9, [x10, :lo12:__libc_single_threaded]
	mov	x22, x5
	cbz	w9, .LBB79_55
// %bb.53:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB79_56
.LBB79_54:
	stur	wzr, [x8, #-8]
	stur	xzr, [x8, #-24]
	str	wzr, [x8]
	b	.LBB79_50
.LBB79_55:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB79_56:
	cmp	w0, #0
	mov	x5, x22
	b.gt	.LBB79_48
// %bb.57:
	mov	x0, x21
	mov	x21, x5
	bl	_ZdlPv
	mov	x5, x21
	b	.LBB79_48
.LBB79_58:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end79:
	.size	_ZSt16__do_str_codecvtISbIwSt11char_traitsIwESaIwEEcSt7codecvtIwc11__mbstate_tES5_MS6_KFNSt12codecvt_base6resultERS5_PKcSB_RSB_PwSD_RSD_EEbPKT0_SJ_RT_RKT1_RT2_RmT3_, .Lfunc_end79-_ZSt16__do_str_codecvtISbIwSt11char_traitsIwESaIwEEcSt7codecvtIwc11__mbstate_tES5_MS6_KFNSt12codecvt_base6resultERS5_PKcSB_RSB_PwSD_RSD_EEbPKT0_SJ_RT_RKT1_RT2_RmT3_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSbIwSt11char_traitsIwESaIwEE6appendEmw,"axG",@progbits,_ZNSbIwSt11char_traitsIwESaIwEE6appendEmw,comdat
	.weak	_ZNSbIwSt11char_traitsIwESaIwEE6appendEmw // -- Begin function _ZNSbIwSt11char_traitsIwESaIwEE6appendEmw
	.p2align	2
	.type	_ZNSbIwSt11char_traitsIwESaIwEE6appendEmw,@function
_ZNSbIwSt11char_traitsIwESaIwEE6appendEmw: // @_ZNSbIwSt11char_traitsIwESaIwEE6appendEmw
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #80
	.cfi_def_cfa_offset 80
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	str	x23, [sp, #32]                  // 8-byte Folded Spill
	stp	x22, x21, [sp, #48]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             // 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	.cfi_remember_state
	mov	x19, x0
	cbz	x1, .LBB80_18
// %bb.1:
	ldr	x0, [x19]
	mov	x8, #1152921504606846974        // =0xffffffffffffffe
	mov	x21, x1
	ldur	x9, [x0, #-24]
	sub	x8, x8, x9
	cmp	x8, x1
	b.lo	.LBB80_25
// %bb.2:
	ldur	x8, [x0, #-16]
	add	x22, x9, x21
	mov	w20, w2
	adrp	x23, _ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE
	add	x23, x23, :lo12:_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE
	cmp	x22, x8
	b.hi	.LBB80_7
// %bb.3:
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB80_5
// %bb.4:
	ldur	w8, [x0, #-8]
	cmp	w8, #1
	b.ge	.LBB80_6
	b	.LBB80_14
.LBB80_5:
	sub	x8, x0, #8
	ldar	w8, [x8]
	ldr	x0, [x19]
	cmp	w8, #1
	b.lt	.LBB80_14
.LBB80_6:
	ldur	x8, [x0, #-16]
.LBB80_7:
	cmp	x8, x22
	b.hs	.LBB80_9
// %bb.8:
	mov	x8, x22
	b	.LBB80_12
.LBB80_9:
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB80_11
// %bb.10:
	ldur	w9, [x0, #-8]
	cmp	w9, #1
	b.ge	.LBB80_12
	b	.LBB80_14
.LBB80_11:
	sub	x9, x0, #8
	ldar	w9, [x9]
	ldr	x0, [x19]
	cmp	w9, #1
	b.lt	.LBB80_14
.LBB80_12:
	ldr	x9, [x0, #-24]!
	add	x1, x29, #31
	sub	x2, x8, x9
	bl	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_m
	ldr	x10, [x19]
	sub	x8, x10, #24
	cmp	x8, x23
	b.ne	.LBB80_20
.LBB80_13:
	str	x0, [x19]
.LBB80_14:
	ldur	x8, [x0, #-24]
	cmp	x21, #1
	add	x8, x0, x8, lsl #2
	b.ne	.LBB80_16
// %bb.15:
	str	w20, [x8]
	b	.LBB80_17
.LBB80_16:
	mov	x0, x8
	mov	w1, w20
	mov	x2, x21
	bl	wmemset
	ldr	x0, [x19]
.LBB80_17:
	sub	x8, x0, #24
	cmp	x8, x23
	b.ne	.LBB80_19
.LBB80_18:
	mov	x0, x19
	.cfi_def_cfa wsp, 80
	ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
	ldr	x23, [sp, #32]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #80
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB80_19:
	.cfi_restore_state
	stur	wzr, [x0, #-8]
	stur	x22, [x0, #-24]
	str	wzr, [x0, x22, lsl #2]
	b	.LBB80_18
.LBB80_20:
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB80_22
// %bb.21:
	ldur	w9, [x10, #-8]
	sub	w11, w9, #1
	stur	w11, [x10, #-8]
	b	.LBB80_23
.LBB80_22:
	sub	x1, x10, #8
	stp	x8, x0, [sp]                    // 16-byte Folded Spill
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
	mov	w9, w0
	ldp	x8, x0, [sp]                    // 16-byte Folded Reload
.LBB80_23:
	cmp	w9, #0
	b.gt	.LBB80_13
// %bb.24:
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	mov	x0, x8
	bl	_ZdlPv
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	b	.LBB80_13
.LBB80_25:
	adrp	x0, .L.str.35
	add	x0, x0, :lo12:.L.str.35
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end80:
	.size	_ZNSbIwSt11char_traitsIwESaIwEE6appendEmw, .Lfunc_end80-_ZNSbIwSt11char_traitsIwESaIwEE6appendEmw
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_m,"axG",@progbits,_ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_m,comdat
	.weak	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_m // -- Begin function _ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_m
	.p2align	2
	.type	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_m,@function
_ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_m: // @_ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_m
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
	ldr	x20, [x0]
	mov	x9, #1152921504606846975        // =0xfffffffffffffff
	add	x8, x20, x2
	cmp	x8, x9
	b.hs	.LBB81_13
// %bb.1:
	ldr	x9, [x0, #8]
	mov	x19, x0
	lsl	x10, x9, #1
	cmp	x10, x8
	csel	x10, x10, x8, hi
	cmp	x8, x9
	csel	x21, x10, x8, hi
	lsl	x8, x21, #2
	cmp	x21, x9
	b.ls	.LBB81_4
// %bb.2:
	add	x9, x8, #60
	cmp	x9, #1, lsl #12                 // =4096
	b.ls	.LBB81_4
// %bb.3:
	and	x8, x9, #0xffc
	mov	w9, #4096                       // =0x1000
	sub	x8, x9, x8
	mov	x9, #1152921504606846974        // =0xffffffffffffffe
	add	x8, x21, x8, lsr #2
	cmp	x8, x9
	csel	x21, x8, x9, lo
	lsl	x8, x21, #2
.LBB81_4:
	adds	x0, x8, #28
	b.mi	.LBB81_11
// %bb.5:
	bl	_Znwm
	str	x21, [x0, #8]
	str	wzr, [x0, #16]
	cbz	x20, .LBB81_9
// %bb.6:
	cmp	x20, #1
	b.ne	.LBB81_8
// %bb.7:
	ldur	w8, [x19, #24]
	stur	w8, [x0, #24]
	b	.LBB81_9
.LBB81_8:
	mov	x21, x0
	add	x0, x0, #24
	add	x1, x19, #24
	mov	x2, x20
	bl	wmemcpy
	mov	x0, x21
.LBB81_9:
	adrp	x8, _ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE
	add	x8, x8, :lo12:_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE
	cmp	x0, x8
	b.ne	.LBB81_12
.LBB81_10:
	add	x0, x0, #24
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
.LBB81_11:
	.cfi_restore_state
	bl	_ZSt17__throw_bad_allocv
.LBB81_12:
	ldr	x8, [x19]
	str	wzr, [x0, #16]
	add	x9, x0, x8, lsl #2
	str	x8, [x0]
	str	wzr, [x9, #24]
	b	.LBB81_10
.LBB81_13:
	adrp	x0, .L.str.31
	add	x0, x0, :lo12:.L.str.31
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end81:
	.size	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_m, .Lfunc_end81-_ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_m
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEmmm,"axG",@progbits,_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEmmm,comdat
	.weak	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEmmm // -- Begin function _ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEmmm
	.p2align	2
	.type	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEmmm,@function
_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEmmm: // @_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEmmm
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	stp	x28, x27, [sp, #32]             // 16-byte Folded Spill
	stp	x26, x25, [sp, #48]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #64]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #80]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             // 16-byte Folded Spill
	add	x29, sp, #16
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
	ldr	x22, [x0]
	sub	x8, x3, x2
	add	x27, x2, x1
	mov	x23, x3
	mov	x21, x2
	mov	x24, x1
	ldp	x28, x9, [x22, #-24]
	mov	x19, x0
	adrp	x11, _ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE
	add	x11, x11, :lo12:_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE
	add	x26, x8, x28
	sub	x8, x28, x27
	cmp	x26, x9
	str	x8, [sp, #8]                    // 8-byte Folded Spill
	b.hi	.LBB82_4
// %bb.1:
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB82_17
// %bb.2:
	ldur	w8, [x22, #-8]
	cmp	w8, #1
	b.lt	.LBB82_18
.LBB82_3:
	ldr	x22, [x19]
.LBB82_4:
	mov	x8, #1152921504606846975        // =0xfffffffffffffff
	cmp	x26, x8
	b.hs	.LBB82_36
// %bb.5:
	ldur	x9, [x22, #-16]
	lsl	x8, x9, #1
	cmp	x8, x26
	csel	x8, x8, x26, hi
	cmp	x26, x9
	csel	x20, x8, x26, hi
	lsl	x8, x20, #2
	cmp	x20, x9
	b.ls	.LBB82_8
// %bb.6:
	add	x9, x8, #60
	cmp	x9, #1, lsl #12                 // =4096
	b.ls	.LBB82_8
// %bb.7:
	and	x8, x9, #0xffc
	mov	w9, #4096                       // =0x1000
	sub	x8, x9, x8
	mov	x9, #1152921504606846974        // =0xffffffffffffffe
	add	x8, x20, x8, lsr #2
	cmp	x8, x9
	csel	x20, x8, x9, lo
	lsl	x8, x20, #2
.LBB82_8:
	adds	x0, x8, #28
	b.mi	.LBB82_30
// %bb.9:
	bl	_Znwm
	mov	x25, x0
	str	x20, [x0, #8]
	str	wzr, [x0, #16]
	cbz	x24, .LBB82_13
// %bb.10:
	cmp	x24, #1
	b.ne	.LBB82_12
// %bb.11:
	ldr	w8, [x22]
	stur	w8, [x25, #24]
	b	.LBB82_13
.LBB82_12:
	add	x0, x25, #24
	mov	x1, x22
	mov	x2, x24
	bl	wmemcpy
	ldr	x22, [x19]
.LBB82_13:
	adrp	x11, _ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE
	add	x11, x11, :lo12:_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE
	cmp	x28, x27
	b.eq	.LBB82_24
// %bb.14:
	ldr	x2, [sp, #8]                    // 8-byte Folded Reload
	cbz	x2, .LBB82_24
// %bb.15:
	lsl	x8, x24, #2
	cmp	x2, #1
	add	x9, x25, x8
	add	x10, x22, x8
	add	x8, x9, x23, lsl #2
	add	x1, x10, x21, lsl #2
	b.ne	.LBB82_23
// %bb.16:
	ldr	w9, [x1]
	stur	w9, [x8, #24]
	b	.LBB82_24
.LBB82_17:
	sub	x8, x22, #8
	ldar	w8, [x8]
	cmp	w8, #1
	b.ge	.LBB82_3
.LBB82_18:
	ldr	x8, [x19]
	cmp	x23, x21
	b.eq	.LBB82_26
// %bb.19:
	cmp	x28, x27
	b.eq	.LBB82_26
// %bb.20:
	ldr	x2, [sp, #8]                    // 8-byte Folded Reload
	cbz	x2, .LBB82_26
// %bb.21:
	add	x9, x8, x24, lsl #2
	cmp	x2, #1
	add	x0, x9, x23, lsl #2
	add	x1, x9, x21, lsl #2
	b.ne	.LBB82_28
// %bb.22:
	ldr	w9, [x1]
	str	w9, [x0]
	b	.LBB82_26
.LBB82_23:
	add	x0, x8, #24
	bl	wmemcpy
	ldr	x22, [x19]
	adrp	x11, _ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE
	add	x11, x11, :lo12:_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE
.LBB82_24:
	sub	x20, x22, #24
	cmp	x20, x11
	b.ne	.LBB82_31
.LBB82_25:
	add	x8, x25, #24
	str	x8, [x19]
.LBB82_26:
	sub	x9, x8, #24
	cmp	x9, x11
	b.ne	.LBB82_29
.LBB82_27:
	.cfi_def_cfa wsp, 112
	ldp	x20, x19, [sp, #96]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             // 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             // 16-byte Folded Reload
	ldp	x28, x27, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #112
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
.LBB82_28:
	.cfi_restore_state
	mov	x20, x11
	bl	wmemmove
	ldr	x8, [x19]
	mov	x11, x20
	b	.LBB82_26
.LBB82_29:
	stur	wzr, [x8, #-8]
	stur	x26, [x8, #-24]
	str	wzr, [x8, x26, lsl #2]
	b	.LBB82_27
.LBB82_30:
	bl	_ZSt17__throw_bad_allocv
.LBB82_31:
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB82_33
// %bb.32:
	ldur	w0, [x22, #-8]
	sub	w8, w0, #1
	stur	w8, [x22, #-8]
	b	.LBB82_34
.LBB82_33:
	sub	x1, x22, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
	adrp	x11, _ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE
	add	x11, x11, :lo12:_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE
.LBB82_34:
	cmp	w0, #0
	b.gt	.LBB82_25
// %bb.35:
	mov	x0, x20
	bl	_ZdlPv
	adrp	x11, _ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE
	add	x11, x11, :lo12:_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE
	b	.LBB82_25
.LBB82_36:
	adrp	x0, .L.str.31
	add	x0, x0, :lo12:.L.str.31
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end82:
	.size	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEmmm, .Lfunc_end82-_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEmmm
	.cfi_endproc
                                        // -- End function
	.section	.text._ZSt9to_stringi,"axG",@progbits,_ZSt9to_stringi,comdat
	.weak	_ZSt9to_stringi                 // -- Begin function _ZSt9to_stringi
	.p2align	2
	.type	_ZSt9to_stringi,@function
_ZSt9to_stringi:                        // @_ZSt9to_stringi
.Lfunc_begin24:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception24
// %bb.0:
	stp	x29, x30, [sp, #-80]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 80
	stp	x26, x25, [sp, #16]             // 16-byte Folded Spill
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
	.cfi_offset w26, -64
	.cfi_offset w30, -72
	.cfi_offset w29, -80
	.cfi_remember_state
	cmp	w0, #0
	mov	x19, x8
	cneg	w23, w0, mi
	cmp	w23, #10
	b.hs	.LBB83_2
// %bb.1:
	mov	w24, #1                         // =0x1
	b	.LBB83_10
.LBB83_2:
	mov	w8, #5977                       // =0x1759
	mov	w24, #4                         // =0x4
	mov	w9, w23
	movk	w8, #53687, lsl #16
.LBB83_3:                               // =>This Inner Loop Header: Depth=1
	cmp	w9, #99
	b.ls	.LBB83_8
// %bb.4:                               //   in Loop: Header=BB83_3 Depth=1
	cmp	w9, #999
	b.ls	.LBB83_9
// %bb.5:                               //   in Loop: Header=BB83_3 Depth=1
	lsr	w10, w9, #4
	cmp	w10, #625
	b.lo	.LBB83_10
// %bb.6:                               //   in Loop: Header=BB83_3 Depth=1
	umull	x10, w9, w8
	lsr	w9, w9, #5
	add	w24, w24, #4
	cmp	w9, #3124
	lsr	x10, x10, #45
	mov	w9, w10
	b.hi	.LBB83_3
// %bb.7:
	sub	w24, w24, #3
	b	.LBB83_10
.LBB83_8:
	sub	w24, w24, #2
	b	.LBB83_10
.LBB83_9:
	sub	w24, w24, #1
.LBB83_10:
	lsr	w25, w0, #31
	adrp	x26, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x26, x26, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	adds	w21, w24, w25
	b.eq	.LBB83_13
// %bb.11:
	add	w8, w21, #57
	cmp	w21, #4039
	and	x8, x8, #0xfff
	sub	x8, x21, x8
	add	x8, x8, #1, lsl #12             // =4096
	csel	x20, x8, x21, hi
	add	x0, x20, #25
	bl	_Znwm
	mov	x22, x0
	cmp	w21, #1
	str	x20, [x0, #8]
	add	x20, x0, #24
	str	wzr, [x0, #16]
	b.ne	.LBB83_14
// %bb.12:
	mov	w8, #45                         // =0x2d
	strb	w8, [x20]
	cmp	x22, x26
	b.eq	.LBB83_15
	b	.LBB83_30
.LBB83_13:
	add	x20, x26, #24
	b	.LBB83_15
.LBB83_14:
	mov	x0, x20
	mov	w1, #45                         // =0x2d
	mov	x2, x21
	bl	memset
	cmp	x22, x26
	b.ne	.LBB83_30
.LBB83_15:
	str	x20, [x19]
	ldur	w8, [x20, #-8]
	tbnz	w8, #31, .LBB83_22
// %bb.16:
	ldur	x9, [x20, #-24]
	cbz	x9, .LBB83_22
// %bb.17:
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB83_19
// %bb.18:
	cmp	w8, #1
	b.ge	.LBB83_20
	b	.LBB83_21
.LBB83_19:
	sub	x8, x20, #8
	ldar	w8, [x8]
	cmp	w8, #1
	b.lt	.LBB83_21
.LBB83_20:
.Ltmp488:
	mov	x0, x19
	mov	x1, xzr
	mov	x2, xzr
	mov	x3, xzr
	bl	_ZNSs9_M_mutateEmmm
.Ltmp489:
.LBB83_21:
	ldr	x20, [x19]
	mov	w8, #-1                         // =0xffffffff
	stur	w8, [x20, #-8]
.LBB83_22:
	cmp	w23, #100
	add	x8, x20, x25
	adrp	x9, .L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
	add	x9, x9, :lo12:.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
	b.lo	.LBB83_27
// %bb.23:
	mov	w12, #34079                     // =0x851f
	sub	w10, w24, #2
	mov	w13, #100                       // =0x64
	movk	w12, #20971, lsl #16
.LBB83_24:                              // =>This Inner Loop Header: Depth=1
	umull	x11, w23, w12
	add	w16, w10, #1
	lsr	w17, w23, #4
	cmp	w17, #624
	lsr	x11, x11, #37
	msub	w14, w11, w13, w23
	mov	w23, w11
	ubfiz	x14, x14, #1, #32
	and	x15, x14, #0xfffffffe
	add	x15, x9, x15
	ldrb	w15, [x15, #1]
	strb	w15, [x8, w16, uxtw]
	ldrb	w14, [x9, x14]
	strb	w14, [x8, w10, uxtw]
	sub	w10, w10, #2
	b.hi	.LBB83_24
// %bb.25:
	cmp	w11, #10
	b.lo	.LBB83_28
.LBB83_26:
                                        // kill: def $w11 killed $w11 killed $x11 def $x11
	ubfiz	x10, x11, #1, #32
	and	x11, x10, #0xfffffffe
	add	x11, x9, x11
	ldrb	w11, [x11, #1]
	strb	w11, [x8, #1]
	ldrb	w9, [x9, x10]
	b	.LBB83_29
.LBB83_27:
	mov	w11, w23
	cmp	w11, #10
	b.hs	.LBB83_26
.LBB83_28:
	orr	w9, w11, #0x30
.LBB83_29:
	strb	w9, [x8]
	.cfi_def_cfa wsp, 80
	ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #80             // 16-byte Folded Reload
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
.LBB83_30:
	.cfi_restore_state
	str	wzr, [x22, #16]
	str	x21, [x22]
	strb	wzr, [x20, x21]
	b	.LBB83_15
.LBB83_31:
.Ltmp490:
	mov	x20, x0
	mov	x0, x19
	bl	_ZNSsD2Ev
	mov	x0, x20
	bl	_Unwind_Resume
.Lfunc_end83:
	.size	_ZSt9to_stringi, .Lfunc_end83-_ZSt9to_stringi
	.cfi_endproc
	.section	.gcc_except_table._ZSt9to_stringi,"aG",@progbits,_ZSt9to_stringi,comdat
	.p2align	2, 0x0
GCC_except_table83:
.Lexception24:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end24-.Lcst_begin24
.Lcst_begin24:
	.uleb128 .Lfunc_begin24-.Lfunc_begin24  // >> Call Site 1 <<
	.uleb128 .Ltmp488-.Lfunc_begin24        //   Call between .Lfunc_begin24 and .Ltmp488
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp488-.Lfunc_begin24        // >> Call Site 2 <<
	.uleb128 .Ltmp489-.Ltmp488              //   Call between .Ltmp488 and .Ltmp489
	.uleb128 .Ltmp490-.Lfunc_begin24        //     jumps to .Ltmp490
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp489-.Lfunc_begin24        // >> Call Site 3 <<
	.uleb128 .Lfunc_end83-.Ltmp489          //   Call between .Ltmp489 and .Lfunc_end83
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end24:
	.p2align	2, 0x0
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d "
	.size	.L.str, 4

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"yz"
	.size	.L.str.1, 3

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"%s %s %zu\n"
	.size	.L.str.2, 11

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"q"
	.size	.L.str.3, 2

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"rs"
	.size	.L.str.4, 3

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"s"
	.size	.L.str.5, 2

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"/none/x"
	.size	.L.str.6, 8

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"failure "
	.size	.L.str.7, 9

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"a"
	.size	.L.str.8, 2

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"exception "
	.size	.L.str.9, 11

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"own"
	.size	.L.str.10, 4

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"disk"
	.size	.L.str.11, 5

	.type	_ZZ4mainE3cat,@object           // @_ZZ4mainE3cat
	.data
	.p2align	3, 0x0
_ZZ4mainE3cat:
	.xword	_ZTV3Cat+16
	.size	_ZZ4mainE3cat, 8

	.type	_ZTV3Cat,@object                // @_ZTV3Cat
	.section	.rodata._ZTV3Cat,"aG",@progbits,_ZTV3Cat,comdat
	.weak	_ZTV3Cat
	.p2align	3, 0x0
_ZTV3Cat:
	.xword	0
	.xword	_ZTI3Cat
	.xword	_ZNSt3_V214error_categoryD2Ev
	.xword	_ZN3CatD0Ev
	.xword	_ZNK3Cat4nameEv
	.xword	_ZNK3Cat7messageEi
	.xword	_ZNKSt3_V214error_category10_M_messageEi
	.xword	_ZNKSt3_V214error_category23default_error_conditionEi
	.xword	_ZNKSt3_V214error_category10equivalentEiRKSt15error_condition
	.xword	_ZNKSt3_V214error_category10equivalentERKSt10error_codei
	.size	_ZTV3Cat, 80

	.type	_ZGVZ4mainE3cat,@object         // @_ZGVZ4mainE3cat
	.local	_ZGVZ4mainE3cat
	.comm	_ZGVZ4mainE3cat,8,8
	.hidden	__dso_handle
	.type	.L.str.12,@object               // @.str.12
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.12:
	.asciz	"bad "
	.size	.L.str.12, 5

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"arg"
	.size	.L.str.13, 4

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"zz"
	.size	.L.str.14, 3

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"abc"
	.size	.L.str.15, 4

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"one\ntwo words\n\nend"
	.size	.L.str.16, 19

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"["
	.size	.L.str.17, 2

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"]"
	.size	.L.str.18, 2

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"old.txt"
	.size	.L.str.19, 8

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"hi "
	.size	.L.str.20, 4

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"2.5"
	.size	.L.str.21, 4

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"a\"b"
	.size	.L.str.22, 4

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"10110"
	.size	.L.str.23, 6

	.type	.L.str.24,@object               // @.str.24
	.section	.rodata.str2.2,"aMS",@progbits,2
	.p2align	1, 0x0
.L.str.24:
	.hword	97                              // 0x61
	.hword	98                              // 0x62
	.hword	0                               // 0x0
	.size	.L.str.24, 6

	.type	.L.str.25,@object               // @.str.25
	.p2align	1, 0x0
.L.str.25:
	.hword	99                              // 0x63
	.hword	0                               // 0x0
	.size	.L.str.25, 4

	.type	.L.str.27,@object               // @.str.27
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.27:
	.asciz	"later"
	.size	.L.str.27, 6

	.type	.L.str.28,@object               // @.str.28
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2, 0x0
.L.str.28:
	.word	233                             // 0xe9
	.word	0                               // 0x0
	.size	.L.str.28, 8

	.type	.L.str.29,@object               // @.str.29
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.29:
	.asciz	"\303\251"
	.size	.L.str.29, 3

	.type	_ZTS3Cat,@object                // @_ZTS3Cat
	.section	.rodata._ZTS3Cat,"aG",@progbits,_ZTS3Cat,comdat
	.weak	_ZTS3Cat
_ZTS3Cat:
	.asciz	"3Cat"
	.size	_ZTS3Cat, 5

	.type	_ZTI3Cat,@object                // @_ZTI3Cat
	.section	.rodata._ZTI3Cat,"aG",@progbits,_ZTI3Cat,comdat
	.weak	_ZTI3Cat
	.p2align	3, 0x0
_ZTI3Cat:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTS3Cat
	.xword	_ZTINSt3_V214error_categoryE
	.size	_ZTI3Cat, 24

	.type	.L.str.30,@object               // @.str.30
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.30:
	.asciz	"basic_string::_S_construct null not valid"
	.size	.L.str.30, 42

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	"basic_string::_S_create"
	.size	.L.str.31, 24

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	": "
	.size	.L.str.32, 3

	.type	.L.str.33,@object               // @.str.33
.L.str.33:
	.asciz	"basic_string::insert"
	.size	.L.str.33, 21

	.type	.L.str.34,@object               // @.str.34
.L.str.34:
	.asciz	"%s: __pos (which is %zu) > this->size() (which is %zu)"
	.size	.L.str.34, 55

	.type	.L.str.35,@object               // @.str.35
.L.str.35:
	.asciz	"basic_string::append"
	.size	.L.str.35, 21

	.type	.L.str.36,@object               // @.str.36
.L.str.36:
	.asciz	"stoi"
	.size	.L.str.36, 5

	.type	.L.str.37,@object               // @.str.37
.L.str.37:
	.asciz	"%f"
	.size	.L.str.37, 3

	.type	.L.str.38,@object               // @.str.38
.L.str.38:
	.asciz	"stod"
	.size	.L.str.38, 5

	.type	_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE,@object // @_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE
	.section	.bss._ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE,"awG",@nobits,_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE,comdat
	.weak	_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE
	.p2align	3, 0x0
_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE:
	.zero	32
	.size	_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE, 32

	.type	_ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE,@object // @_ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE
	.section	.bss._ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE,"awG",@nobits,_ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE,comdat
	.weak	_ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE
	.p2align	3, 0x0
_ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE:
	.zero	32
	.size	_ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE, 32

	.type	.L.str.41,@object               // @.str.41
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.41:
	.asciz	"basic_string::substr"
	.size	.L.str.41, 21

	.type	.L.str.42,@object               // @.str.42
.L.str.42:
	.asciz	"basic_string::basic_string"
	.size	.L.str.42, 27

	.type	.L.str.43,@object               // @.str.43
.L.str.43:
	.asciz	"basic_string::assign"
	.size	.L.str.43, 21

	.type	.L.str.44,@object               // @.str.44
.L.str.44:
	.asciz	"basic_string::_M_replace_aux"
	.size	.L.str.44, 29

	.type	.L.str.45,@object               // @.str.45
.L.str.45:
	.asciz	"basic_string::resize"
	.size	.L.str.45, 21

	.type	.L.str.49,@object               // @.str.49
.L.str.49:
	.asciz	"bitset::_M_copy_from_ptr"
	.size	.L.str.49, 25

	.type	_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,@object // @_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,"aG",@progbits,_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE, 52

	.type	_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,@object // @_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,"aG",@progbits,_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE, 47

	.type	_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,@object // @_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,"aG",@progbits,_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.p2align	3, 0x0
_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE:
	.xword	_ZTVN10__cxxabiv117__class_type_infoE+16
	.xword	_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE, 16

	.type	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,@object // @_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,"aG",@progbits,_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.p2align	3, 0x0
_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.xword	_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE, 24

	.type	_ZTSNSt13__future_base13_State_baseV2E,@object // @_ZTSNSt13__future_base13_State_baseV2E
	.section	.rodata._ZTSNSt13__future_base13_State_baseV2E,"aG",@progbits,_ZTSNSt13__future_base13_State_baseV2E,comdat
	.weak	_ZTSNSt13__future_base13_State_baseV2E
_ZTSNSt13__future_base13_State_baseV2E:
	.asciz	"NSt13__future_base13_State_baseV2E"
	.size	_ZTSNSt13__future_base13_State_baseV2E, 35

	.type	_ZTINSt13__future_base13_State_baseV2E,@object // @_ZTINSt13__future_base13_State_baseV2E
	.section	.rodata._ZTINSt13__future_base13_State_baseV2E,"aG",@progbits,_ZTINSt13__future_base13_State_baseV2E,comdat
	.weak	_ZTINSt13__future_base13_State_baseV2E
	.p2align	3, 0x0
_ZTINSt13__future_base13_State_baseV2E:
	.xword	_ZTVN10__cxxabiv117__class_type_infoE+16
	.xword	_ZTSNSt13__future_base13_State_baseV2E
	.size	_ZTINSt13__future_base13_State_baseV2E, 16

	.type	_ZTVNSt13__future_base13_State_baseV2E,@object // @_ZTVNSt13__future_base13_State_baseV2E
	.section	.rodata._ZTVNSt13__future_base13_State_baseV2E,"aG",@progbits,_ZTVNSt13__future_base13_State_baseV2E,comdat
	.weak	_ZTVNSt13__future_base13_State_baseV2E
	.p2align	3, 0x0
_ZTVNSt13__future_base13_State_baseV2E:
	.xword	0
	.xword	_ZTINSt13__future_base13_State_baseV2E
	.xword	_ZNSt13__future_base13_State_baseV2D2Ev
	.xword	_ZNSt13__future_base13_State_baseV2D0Ev
	.xword	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
	.xword	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.size	_ZTVNSt13__future_base13_State_baseV2E, 48

	.type	_ZTVNSt13__future_base7_ResultIvEE,@object // @_ZTVNSt13__future_base7_ResultIvEE
	.section	.rodata._ZTVNSt13__future_base7_ResultIvEE,"aG",@progbits,_ZTVNSt13__future_base7_ResultIvEE,comdat
	.weak	_ZTVNSt13__future_base7_ResultIvEE
	.p2align	3, 0x0
_ZTVNSt13__future_base7_ResultIvEE:
	.xword	0
	.xword	_ZTINSt13__future_base7_ResultIvEE
	.xword	_ZNSt13__future_base7_ResultIvE10_M_destroyEv
	.xword	_ZNSt13__future_base12_Result_baseD2Ev
	.xword	_ZNSt13__future_base7_ResultIvED0Ev
	.size	_ZTVNSt13__future_base7_ResultIvEE, 40

	.type	_ZTSNSt13__future_base7_ResultIvEE,@object // @_ZTSNSt13__future_base7_ResultIvEE
	.section	.rodata._ZTSNSt13__future_base7_ResultIvEE,"aG",@progbits,_ZTSNSt13__future_base7_ResultIvEE,comdat
	.weak	_ZTSNSt13__future_base7_ResultIvEE
_ZTSNSt13__future_base7_ResultIvEE:
	.asciz	"NSt13__future_base7_ResultIvEE"
	.size	_ZTSNSt13__future_base7_ResultIvEE, 31

	.type	_ZTINSt13__future_base7_ResultIvEE,@object // @_ZTINSt13__future_base7_ResultIvEE
	.section	.rodata._ZTINSt13__future_base7_ResultIvEE,"aG",@progbits,_ZTINSt13__future_base7_ResultIvEE,comdat
	.weak	_ZTINSt13__future_base7_ResultIvEE
	.p2align	3, 0x0
_ZTINSt13__future_base7_ResultIvEE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSNSt13__future_base7_ResultIvEE
	.xword	_ZTINSt13__future_base12_Result_baseE
	.size	_ZTINSt13__future_base7_ResultIvEE, 24

	.type	.L.str.50,@object               // @.str.50
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.50:
	.asciz	"async\n"
	.size	.L.str.50, 7

	.type	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE,@object // @"_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE"
	.section	.rodata,"a",@progbits
_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE:
	.asciz	"NSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE"
	.size	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE, 140

	.type	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE,@object // @"_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE"
	.p2align	3, 0x0
_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE:
	.xword	_ZTVN10__cxxabiv117__class_type_infoE+16
	.xword	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE
	.size	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE, 16

	.type	_ZTSSt19_Sp_make_shared_tag,@object // @_ZTSSt19_Sp_make_shared_tag
	.section	.rodata._ZTSSt19_Sp_make_shared_tag,"aG",@progbits,_ZTSSt19_Sp_make_shared_tag,comdat
	.weak	_ZTSSt19_Sp_make_shared_tag
_ZTSSt19_Sp_make_shared_tag:
	.asciz	"St19_Sp_make_shared_tag"
	.size	_ZTSSt19_Sp_make_shared_tag, 24

	.type	_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag,@object // @_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
	.section	.rodata._ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag,"aG",@progbits,_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag,comdat
	.weak	_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
	.p2align	3, 0x0
_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag:
	.zero	16
	.size	_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag, 16

	.type	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE,@object // @"_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.xword	0
	.xword	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.xword	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.xword	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.xword	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.xword	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.xword	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.size	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 56

	.type	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE,@object // @"_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 148

	.type	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE,@object // @"_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.p2align	3, 0x0
_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.xword	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 24

	.type	_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE,@object // @"_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE"
	.p2align	3, 0x0
_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE:
	.xword	0
	.xword	_ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE
	.xword	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED2Ev
	.xword	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED0Ev
	.xword	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE17_M_complete_asyncEv
	.xword	_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE21_M_is_deferred_futureEv
	.size	_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE, 48

	.type	_ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE,@object // @"_ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE"
_ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE:
	.asciz	"NSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE"
	.size	_ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE, 85

	.type	_ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE,@object // @"_ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE"
	.p2align	3, 0x0
_ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE
	.xword	_ZTINSt13__future_base13_State_baseV2E
	.size	_ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE, 24

	.type	_ZTVSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE,@object // @_ZTVSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE
	.section	.rodata._ZTVSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE,"aG",@progbits,_ZTVSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE,comdat
	.weak	_ZTVSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE
	.p2align	3, 0x0
_ZTVSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE:
	.xword	0
	.xword	_ZTISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE
	.xword	_ZNSt19__codecvt_utf8_baseIwED2Ev
	.xword	_ZNSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EED0Ev
	.xword	_ZNKSt19__codecvt_utf8_baseIwE6do_outER11__mbstate_tPKwS4_RS4_PcS6_RS6_
	.xword	_ZNKSt19__codecvt_utf8_baseIwE10do_unshiftER11__mbstate_tPcS3_RS3_
	.xword	_ZNKSt19__codecvt_utf8_baseIwE5do_inER11__mbstate_tPKcS4_RS4_PwS6_RS6_
	.xword	_ZNKSt19__codecvt_utf8_baseIwE11do_encodingEv
	.xword	_ZNKSt19__codecvt_utf8_baseIwE16do_always_noconvEv
	.xword	_ZNKSt19__codecvt_utf8_baseIwE9do_lengthER11__mbstate_tPKcS4_m
	.xword	_ZNKSt19__codecvt_utf8_baseIwE13do_max_lengthEv
	.size	_ZTVSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE, 88

	.type	_ZTSSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE,@object // @_ZTSSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE
	.section	.rodata._ZTSSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE,"aG",@progbits,_ZTSSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE,comdat
	.weak	_ZTSSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE
_ZTSSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE:
	.asciz	"St12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE"
	.size	_ZTSSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE, 49

	.type	_ZTISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE,@object // @_ZTISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE
	.section	.rodata._ZTISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE,"aG",@progbits,_ZTISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE,comdat
	.weak	_ZTISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE
	.p2align	3, 0x0
_ZTISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTSSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE
	.xword	_ZTISt19__codecvt_utf8_baseIwE
	.size	_ZTISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE, 24

	.type	.L.str.52,@object               // @.str.52
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.52:
	.asciz	"wstring_convert::to_bytes"
	.size	.L.str.52, 26

	.type	.L.str.53,@object               // @.str.53
.L.str.53:
	.asciz	"wstring_convert::from_bytes"
	.size	.L.str.53, 28

	.type	.L.str.54,@object               // @.str.54
.L.str.54:
	.asciz	"mine"
	.size	.L.str.54, 5

	.type	.L.str.55,@object               // @.str.55
.L.str.55:
	.asciz	"code "
	.size	.L.str.55, 6

	.type	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits,@object // @__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits:
	.asciz	"00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899"
	.size	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits, 201

	.section	".linker-options","e",@llvm_linker_options
	.data
	.p2align	3, 0x0
.L_ZTIN10__cxxabiv115__forced_unwindE.DW.stub:
	.xword	_ZTIN10__cxxabiv115__forced_unwindE
.L_ZTINSt8ios_base7failureE.DW.stub:
	.xword	_ZTINSt8ios_base7failureE
.L_ZTISt11logic_error.DW.stub:
	.xword	_ZTISt11logic_error
.L_ZTISt12out_of_range.DW.stub:
	.xword	_ZTISt12out_of_range
.L_ZTISt12system_error.DW.stub:
	.xword	_ZTISt12system_error
.L_ZTISt13runtime_error.DW.stub:
	.xword	_ZTISt13runtime_error
.L_ZTISt9exception.DW.stub:
	.xword	_ZTISt9exception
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
	.addrsig_sym vsnprintf
	.addrsig_sym _ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv
	.addrsig_sym _ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
	.addrsig_sym __once_proxy
	.addrsig_sym _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	.addrsig_sym _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE9_M_invokeERKSt9_Any_data
	.addrsig_sym _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	.addrsig_sym _ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_
	.addrsig_sym _ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_
	.addrsig_sym _Unwind_Resume
	.addrsig_sym _ZSt4cout
	.addrsig_sym _ZTINSt8ios_base7failureE
	.addrsig_sym _ZTISt9exception
	.addrsig_sym _ZTISt12system_error
	.addrsig_sym _ZZ4mainE3cat
	.addrsig_sym _ZGVZ4mainE3cat
	.addrsig_sym __dso_handle
	.addrsig_sym _ZTISt11logic_error
	.addrsig_sym _ZTISt16invalid_argument
	.addrsig_sym _ZTISt12out_of_range
	.addrsig_sym _ZTISt13runtime_error
	.addrsig_sym _ZTVN10__cxxabiv120__si_class_type_infoE
	.addrsig_sym _ZTS3Cat
	.addrsig_sym _ZTINSt3_V214error_categoryE
	.addrsig_sym _ZTI3Cat
	.addrsig_sym _ZNSs4_Rep20_S_empty_rep_storageE
	.addrsig_sym _ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE
	.addrsig_sym _ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE
	.addrsig_sym _ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE
	.addrsig_sym _ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTVN10__cxxabiv117__class_type_infoE
	.addrsig_sym _ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTSNSt13__future_base13_State_baseV2E
	.addrsig_sym _ZTINSt13__future_base13_State_baseV2E
	.addrsig_sym _ZTSNSt13__future_base7_ResultIvEE
	.addrsig_sym _ZTINSt13__future_base12_Result_baseE
	.addrsig_sym _ZTINSt13__future_base7_ResultIvEE
	.addrsig_sym _ZTIN10__cxxabiv115__forced_unwindE
	.addrsig_sym _ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE
	.addrsig_sym _ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE
	.addrsig_sym _ZTSSt19_Sp_make_shared_tag
	.addrsig_sym _ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
	.addrsig_sym _ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE
	.addrsig_sym _ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE
	.addrsig_sym _ZTSSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE
	.addrsig_sym _ZTISt19__codecvt_utf8_baseIwE
	.addrsig_sym _ZTISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE

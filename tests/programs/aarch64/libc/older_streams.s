	.text
	.file	"older_streams.cpp"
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
	stp	x29, x30, [sp, #-80]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 80
	str	x28, [sp, #16]                  // 8-byte Folded Spill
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
	.cfi_offset w28, -64
	.cfi_offset w30, -72
	.cfi_offset w29, -80
	.cfi_remember_state
	sub	sp, sp, #2656
	add	x0, sp, #2296
	bl	_ZNSt10ostrstreamC1Ev
.Ltmp0:
	adrp	x1, .L.str
	add	x1, x1, :lo12:.L.str
	add	x0, sp, #2296
	mov	w2, #8                          // =0x8
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp1:
// %bb.1:
.Ltmp2:
	add	x0, sp, #2296
	mov	w1, #42                         // =0x2a
	bl	_ZNSolsEi
.Ltmp3:
// %bb.2:
	mov	w8, #32                         // =0x20
	strb	w8, [sp, #368]
	ldr	x8, [x0]
	ldur	x8, [x8, #-24]
	add	x8, x0, x8
	ldr	x8, [x8, #16]
	cbz	x8, .LBB0_4
// %bb.3:
.Ltmp4:
	add	x1, sp, #368
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp5:
	b	.LBB0_5
.LBB0_4:
.Ltmp6:
	mov	w1, #32                         // =0x20
	mov	x19, x0
	bl	_ZNSo3putEc
	mov	x0, x19
.Ltmp7:
.LBB0_5:
.Ltmp8:
	fmov	d0, #2.50000000
	bl	_ZNSo9_M_insertIdEERSoT_
.Ltmp9:
// %bb.6:
.Ltmp10:
	adrp	x1, .L.str.1
	add	x1, x1, :lo12:.L.str.1
	mov	w2, #41                         // =0x29
	mov	x19, x0
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp11:
// %bb.7:
.Ltmp12:
	mov	x0, x19
	mov	w1, wzr
	bl	_ZNSo3putEc
.Ltmp13:
// %bb.8:
	add	x0, sp, #2296
	bl	_ZNSt10ostrstream3strEv
	cbz	x0, .LBB0_10
// %bb.9:
	mov	x19, x0
	bl	strlen
	mov	x2, x0
.Ltmp14:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	mov	x1, x19
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp15:
	b	.LBB0_11
.LBB0_10:
	adrp	x8, _ZSt4cout
	add	x8, x8, :lo12:_ZSt4cout
	ldr	x9, [x8]
	ldur	x9, [x9, #-24]
	add	x0, x8, x9
	ldr	w8, [x0, #32]
.Ltmp16:
	orr	w1, w8, #0x1
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.Ltmp17:
.LBB0_11:
.Ltmp18:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	mov	w2, #3                          // =0x3
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp19:
// %bb.12:
	add	x0, sp, #2296
	bl	_ZNKSt10ostrstream6pcountEv
	mov	w1, w0
.Ltmp20:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSolsEi
.Ltmp21:
// %bb.13:
.Ltmp22:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp23:
// %bb.14:
	add	x0, sp, #2296
	mov	w1, wzr
	bl	_ZNSt10ostrstream6freezeEb
.Ltmp25:
	add	x0, sp, #1920
	add	x1, sp, #2284
	mov	w2, #12                         // =0xc
	mov	w3, #16                         // =0x10
	bl	_ZNSt10ostrstreamC1EPciSt13_Ios_Openmode
.Ltmp26:
// %bb.15:
.Ltmp28:
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	add	x0, sp, #1920
	mov	w2, #16                         // =0x10
	add	x19, sp, #1920
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp29:
// %bb.16:
	ldr	x8, [sp, #1920]
	ldur	x8, [x8, #-24]
	add	x8, x19, x8
	ldr	w8, [x8, #32]
	cmp	w8, #0
	cset	w1, eq
.Ltmp30:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp31:
// %bb.17:
	ldr	x8, [sp, #1920]
	add	x9, sp, #1920
	ldur	x8, [x8, #-24]
	add	x8, x9, x8
	ldr	w8, [x8, #32]
.Ltmp32:
	and	w1, w8, #0x1
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp33:
// %bb.18:
	mov	x19, x0
	add	x0, sp, #1920
	bl	_ZNKSt10ostrstream6pcountEv
	mov	w1, w0
.Ltmp34:
	mov	x0, x19
	bl	_ZNSolsEi
.Ltmp35:
// %bb.19:
	mov	x19, x0
	add	x0, sp, #1920
	bl	_ZNKSt10ostrstream6pcountEv
	add	x8, sp, #368
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x20, w0
	cmp	w0, #16
	add	x22, x8, #16
	mov	x21, x22
	str	x22, [sp, #368]
	b.lo	.LBB0_23
// %bb.20:
	tbnz	w20, #31, .LBB0_164
// %bb.21:
.Ltmp37:
	add	x0, x20, #1
	bl	_Znwm
.Ltmp38:
// %bb.22:
	mov	x21, x0
	str	x0, [sp, #368]
	str	x20, [sp, #384]
.LBB0_23:
	cbz	w20, .LBB0_27
// %bb.24:
	cmp	w20, #1
	b.ne	.LBB0_26
// %bb.25:
	ldrb	w8, [sp, #2284]
	strb	w8, [x21]
	b	.LBB0_27
.LBB0_26:
	add	x1, sp, #2284
	mov	x0, x21
	mov	x2, x20
	bl	memcpy
.LBB0_27:
	str	x20, [sp, #376]
	strb	wzr, [x21, x20]
	ldp	x1, x2, [sp, #368]
.Ltmp39:
	mov	x0, x19
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp40:
// %bb.28:
.Ltmp41:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp42:
// %bb.29:
	ldr	x0, [sp, #368]
	cmp	x0, x22
	b.eq	.LBB0_31
// %bb.30:
	bl	_ZdlPv
.LBB0_31:
	adrp	x8, .L__const.main.more
	add	x8, x8, :lo12:.L__const.main.more
	ldr	q0, [x8]
	str	q0, [sp, #1904]
.Ltmp44:
	add	x0, sp, #1544
	add	x1, sp, #1904
	mov	w2, #14                         // =0xe
	mov	w3, #1                          // =0x1
	bl	_ZNSt10ostrstreamC1EPciSt13_Ios_Openmode
.Ltmp45:
// %bb.32:
.Ltmp47:
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	add	x0, sp, #1544
	mov	w2, #2                          // =0x2
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp48:
// %bb.33:
.Ltmp49:
	add	x0, sp, #1544
	mov	w1, wzr
	bl	_ZNSo3putEc
.Ltmp50:
// %bb.34:
	add	x0, sp, #1904
	bl	strlen
	mov	x2, x0
.Ltmp51:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	add	x1, sp, #1904
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp52:
// %bb.35:
	add	x0, sp, #1544
	bl	_ZNKSt10ostrstream6pcountEv
	mov	w1, w0
.Ltmp53:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSolsEi
.Ltmp54:
// %bb.36:
.Ltmp55:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp56:
// %bb.37:
.Ltmp58:
	adrp	x1, .L.str.6
	add	x1, x1, :lo12:.L.str.6
	add	x0, sp, #1176
	bl	_ZNSt10istrstreamC1EPKc
.Ltmp59:
// %bb.38:
	add	x8, sp, #1144
	str	xzr, [sp, #1152]
	add	x21, x8, #16
	strb	wzr, [sp, #1160]
	str	x21, [sp, #1144]
.Ltmp61:
	add	x0, sp, #1176
	add	x1, x29, #28
	bl	_ZNSirsERi
.Ltmp62:
// %bb.39:
	ldr	x8, [x0]
	mov	w10, #-75                       // =0xffffffb5
	ldur	x8, [x8, #-24]
	add	x8, x0, x8
	ldr	w9, [x8, #24]
	and	w9, w9, w10
	orr	w9, w9, #0x8
	str	w9, [x8, #24]
.Ltmp63:
	add	x1, x29, #24
	bl	_ZNSirsERi
.Ltmp64:
// %bb.40:
.Ltmp65:
	add	x1, sp, #1144
	bl	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE
.Ltmp66:
// %bb.41:
	ldr	w1, [x29, #28]
.Ltmp67:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSolsEi
.Ltmp68:
// %bb.42:
.Ltmp69:
	adrp	x1, .L.str.7
	add	x1, x1, :lo12:.L.str.7
	mov	w2, #1                          // =0x1
	mov	x19, x0
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp70:
// %bb.43:
	ldr	w1, [x29, #24]
.Ltmp71:
	mov	x0, x19
	bl	_ZNSolsEi
.Ltmp72:
// %bb.44:
.Ltmp73:
	adrp	x1, .L.str.7
	add	x1, x1, :lo12:.L.str.7
	mov	w2, #1                          // =0x1
	mov	x19, x0
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp74:
// %bb.45:
	ldr	x1, [sp, #1144]
	ldr	x2, [sp, #1152]
.Ltmp75:
	mov	x0, x19
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp76:
// %bb.46:
.Ltmp77:
	mov	x19, x0
	add	x0, sp, #1176
	bl	_ZNSi5tellgEv
	mov	x1, x0
.Ltmp78:
// %bb.47:
.Ltmp79:
	mov	x0, x19
	bl	_ZNSo9_M_insertIlEERSoT_
.Ltmp80:
// %bb.48:
.Ltmp82:
	add	x0, sp, #1176
	mov	w1, #3                          // =0x3
	mov	x2, xzr
	bl	_ZNSi5seekgESt4fposI11__mbstate_tE
.Ltmp83:
// %bb.49:
.Ltmp84:
	add	x0, sp, #1176
	add	x1, sp, #1144
	bl	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE
.Ltmp85:
// %bb.50:
.Ltmp86:
	add	x0, sp, #1176
	mov	x1, #-4                         // =0xfffffffffffffffc
	mov	w2, #2                          // =0x2
	bl	_ZNSi5seekgElSt12_Ios_Seekdir
.Ltmp87:
// %bb.51:
	add	x8, sp, #1112
	str	xzr, [sp, #1120]
	add	x22, x8, #16
	strb	wzr, [sp, #1128]
	str	x22, [sp, #1112]
.Ltmp89:
	add	x0, sp, #1176
	add	x1, sp, #1112
	bl	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE
.Ltmp90:
// %bb.52:
	ldr	x1, [sp, #1144]
	ldr	x2, [sp, #1152]
.Ltmp91:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp92:
// %bb.53:
	ldr	x1, [sp, #1112]
	ldr	x2, [sp, #1120]
.Ltmp93:
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp94:
// %bb.54:
	ldr	x8, [sp, #1176]
	add	x9, sp, #1176
	ldur	x8, [x8, #-24]
	add	x8, x9, x8
	ldr	w8, [x8, #32]
	ubfx	w1, w8, #1, #1
.Ltmp95:
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp96:
// %bb.55:
.Ltmp97:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp98:
// %bb.56:
.Ltmp100:
	adrp	x1, .L.str.8
	add	x1, x1, :lo12:.L.str.8
	add	x0, sp, #744
	mov	w2, #3                          // =0x3
	bl	_ZNSt10istrstreamC1EPKcl
.Ltmp101:
// %bb.57:
.Ltmp103:
	add	x0, sp, #744
	add	x1, sp, #1144
	bl	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE
.Ltmp104:
// %bb.58:
	ldr	x1, [sp, #1144]
	ldr	x2, [sp, #1152]
.Ltmp105:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp106:
// %bb.59:
.Ltmp107:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp108:
// %bb.60:
.Ltmp110:
	add	x0, sp, #368
	add	x20, sp, #368
	bl	_ZNSt9strstreamC1Ev
.Ltmp111:
// %bb.61:
.Ltmp113:
	adrp	x1, .L.str.9
	add	x1, x1, :lo12:.L.str.9
	add	x0, x20, #16
	mov	w2, #8                          // =0x8
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp114:
// %bb.62:
.Ltmp115:
	add	x0, x20, #16
	mov	w1, #3                          // =0x3
	bl	_ZNSolsEi
.Ltmp116:
// %bb.63:
.Ltmp117:
	add	x0, sp, #368
	add	x1, sp, #1144
	bl	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE
.Ltmp118:
// %bb.64:
	ldr	x1, [sp, #1144]
	ldr	x2, [sp, #1152]
.Ltmp119:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp120:
// %bb.65:
	mov	x19, x0
	add	x0, sp, #368
	bl	_ZNKSt9strstream6pcountEv
	mov	w1, w0
.Ltmp121:
	mov	x0, x19
	bl	_ZNSolsEi
.Ltmp122:
// %bb.66:
.Ltmp123:
	add	x0, sp, #368
	add	x1, sp, #1144
	bl	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE
.Ltmp124:
// %bb.67:
.Ltmp125:
	add	x1, x29, #28
	bl	_ZNSirsERi
.Ltmp126:
// %bb.68:
	ldr	x1, [sp, #1144]
	ldr	x2, [sp, #1152]
.Ltmp127:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp128:
// %bb.69:
	ldr	w1, [x29, #28]
.Ltmp129:
	bl	_ZNSolsEi
.Ltmp130:
// %bb.70:
	ldr	x8, [sp, #368]
	add	x19, sp, #368
	ldur	x8, [x8, #-24]
	add	x8, x19, x8
	ldr	w8, [x8, #32]
	ubfx	w1, w8, #1, #1
.Ltmp131:
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp132:
// %bb.71:
	ldr	x8, [sp, #368]
	ldur	x8, [x8, #-24]
.Ltmp133:
	add	x0, x19, x8
	mov	w1, wzr
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.Ltmp134:
// %bb.72:
.Ltmp135:
	add	x0, x20, #16
	mov	w1, #4                          // =0x4
	mov	x2, xzr
	bl	_ZNSo5seekpESt4fposI11__mbstate_tE
.Ltmp136:
// %bb.73:
.Ltmp137:
	adrp	x1, .L.str.10
	add	x1, x1, :lo12:.L.str.10
	add	x0, x20, #16
	mov	w2, #3                          // =0x3
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp138:
// %bb.74:
.Ltmp139:
	add	x0, sp, #368
	mov	x1, xzr
	mov	x2, xzr
	bl	_ZNSi5seekgESt4fposI11__mbstate_tE
.Ltmp140:
// %bb.75:
.Ltmp141:
	add	x0, sp, #368
	add	x1, sp, #1144
	bl	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE
.Ltmp142:
// %bb.76:
.Ltmp143:
	add	x1, sp, #1144
	bl	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE
.Ltmp144:
// %bb.77:
	ldr	x1, [sp, #1144]
	ldr	x2, [sp, #1152]
.Ltmp145:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp146:
// %bb.78:
.Ltmp147:
	mov	x19, x0
	add	x0, sp, #368
	bl	_ZNSi5tellgEv
	mov	x1, x0
.Ltmp148:
// %bb.79:
.Ltmp149:
	mov	x0, x19
	bl	_ZNSo9_M_insertIlEERSoT_
.Ltmp150:
// %bb.80:
.Ltmp152:
	mov	x19, x0
	add	x0, x20, #16
	bl	_ZNSo5tellpEv
	mov	x1, x0
.Ltmp153:
// %bb.81:
.Ltmp154:
	mov	x0, x19
	bl	_ZNSo9_M_insertIlEERSoT_
.Ltmp155:
// %bb.82:
.Ltmp156:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp157:
// %bb.83:
.Ltmp159:
	add	x0, x20, #16
	mov	w1, wzr
	bl	_ZNSo3putEc
.Ltmp160:
// %bb.84:
.Ltmp161:
	adrp	x1, _ZL4makem
	add	x1, x1, :lo12:_ZL4makem
	adrp	x2, _ZL4dropPv
	add	x2, x2, :lo12:_ZL4dropPv
	add	x0, sp, #280
	bl	_ZNSt12strstreambufC1EPFPvmEPFvS0_E
.Ltmp162:
// %bb.85:
	add	x20, sp, #8
	add	x0, x20, #8
	bl	_ZNSt8ios_baseC2Ev
	movi	v0.2d, #0000000000000000
	adrp	x8, _ZTVSo
	add	x8, x8, :lo12:_ZTVSo
	add	x9, x8, #64
	add	x10, sp, #9
	str	xzr, [sp, #232]
	strh	wzr, [sp, #240]
	stur	q0, [sp, #248]
	stur	q0, [x10, #255]
	ldr	x10, [x8], #24
	stp	x8, x9, [sp, #8]
.Ltmp164:
	add	x0, x20, x10
	add	x1, sp, #280
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E
.Ltmp165:
// %bb.86:
.Ltmp167:
	add	x0, sp, #8
	mov	w1, wzr
	bl	_ZNSolsEi
.Ltmp168:
// %bb.87:
.Ltmp169:
	add	x0, sp, #8
	mov	w1, #1                          // =0x1
	bl	_ZNSolsEi
.Ltmp170:
// %bb.88:
.Ltmp171:
	add	x0, sp, #8
	mov	w1, #2                          // =0x2
	bl	_ZNSolsEi
.Ltmp172:
// %bb.89:
.Ltmp173:
	add	x0, sp, #8
	mov	w1, #3                          // =0x3
	bl	_ZNSolsEi
.Ltmp174:
// %bb.90:
.Ltmp175:
	add	x0, sp, #8
	mov	w1, #4                          // =0x4
	bl	_ZNSolsEi
.Ltmp176:
// %bb.91:
.Ltmp177:
	add	x0, sp, #8
	mov	w1, #5                          // =0x5
	bl	_ZNSolsEi
.Ltmp178:
// %bb.92:
.Ltmp179:
	add	x0, sp, #8
	mov	w1, #6                          // =0x6
	bl	_ZNSolsEi
.Ltmp180:
// %bb.93:
.Ltmp181:
	add	x0, sp, #8
	mov	w1, #7                          // =0x7
	bl	_ZNSolsEi
.Ltmp182:
// %bb.94:
.Ltmp183:
	add	x0, sp, #8
	mov	w1, #8                          // =0x8
	bl	_ZNSolsEi
.Ltmp184:
// %bb.95:
.Ltmp185:
	add	x0, sp, #8
	mov	w1, #9                          // =0x9
	bl	_ZNSolsEi
.Ltmp186:
// %bb.96:
.Ltmp187:
	add	x0, sp, #8
	mov	w1, #10                         // =0xa
	bl	_ZNSolsEi
.Ltmp188:
// %bb.97:
.Ltmp189:
	add	x0, sp, #8
	mov	w1, #11                         // =0xb
	bl	_ZNSolsEi
.Ltmp190:
// %bb.98:
.Ltmp191:
	add	x0, sp, #8
	mov	w1, #12                         // =0xc
	bl	_ZNSolsEi
.Ltmp192:
// %bb.99:
.Ltmp193:
	add	x0, sp, #8
	mov	w1, #13                         // =0xd
	bl	_ZNSolsEi
.Ltmp194:
// %bb.100:
.Ltmp195:
	add	x0, sp, #8
	mov	w1, #14                         // =0xe
	bl	_ZNSolsEi
.Ltmp196:
// %bb.101:
.Ltmp197:
	add	x0, sp, #8
	mov	w1, #15                         // =0xf
	bl	_ZNSolsEi
.Ltmp198:
// %bb.102:
.Ltmp199:
	add	x0, sp, #8
	mov	w1, #16                         // =0x10
	bl	_ZNSolsEi
.Ltmp200:
// %bb.103:
.Ltmp201:
	add	x0, sp, #8
	mov	w1, #17                         // =0x11
	bl	_ZNSolsEi
.Ltmp202:
// %bb.104:
.Ltmp203:
	add	x0, sp, #8
	mov	w1, #18                         // =0x12
	bl	_ZNSolsEi
.Ltmp204:
// %bb.105:
.Ltmp205:
	add	x0, sp, #8
	mov	w1, #19                         // =0x13
	bl	_ZNSolsEi
.Ltmp206:
// %bb.106:
.Ltmp207:
	add	x0, sp, #8
	mov	w1, #20                         // =0x14
	bl	_ZNSolsEi
.Ltmp208:
// %bb.107:
.Ltmp209:
	add	x0, sp, #8
	mov	w1, #21                         // =0x15
	bl	_ZNSolsEi
.Ltmp210:
// %bb.108:
.Ltmp211:
	add	x0, sp, #8
	mov	w1, #22                         // =0x16
	bl	_ZNSolsEi
.Ltmp212:
// %bb.109:
.Ltmp213:
	add	x0, sp, #8
	mov	w1, #23                         // =0x17
	bl	_ZNSolsEi
.Ltmp214:
// %bb.110:
.Ltmp215:
	add	x0, sp, #8
	mov	w1, #24                         // =0x18
	bl	_ZNSolsEi
.Ltmp216:
// %bb.111:
.Ltmp217:
	add	x0, sp, #8
	mov	w1, #25                         // =0x19
	bl	_ZNSolsEi
.Ltmp218:
// %bb.112:
.Ltmp219:
	add	x0, sp, #8
	mov	w1, #26                         // =0x1a
	bl	_ZNSolsEi
.Ltmp220:
// %bb.113:
.Ltmp221:
	add	x0, sp, #8
	mov	w1, #27                         // =0x1b
	bl	_ZNSolsEi
.Ltmp222:
// %bb.114:
.Ltmp223:
	add	x0, sp, #8
	mov	w1, #28                         // =0x1c
	bl	_ZNSolsEi
.Ltmp224:
// %bb.115:
.Ltmp225:
	add	x0, sp, #8
	mov	w1, #29                         // =0x1d
	bl	_ZNSolsEi
.Ltmp226:
// %bb.116:
	add	x0, sp, #280
	bl	_ZNKSt12strstreambuf6pcountEv
	mov	w1, w0
.Ltmp228:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSolsEi
.Ltmp229:
// %bb.117:
.Ltmp230:
	adrp	x1, .L.str.7
	add	x1, x1, :lo12:.L.str.7
	mov	w2, #1                          // =0x1
	mov	x19, x0
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp231:
// %bb.118:
	adrp	x23, _ZL4made
	ldr	w1, [x23, :lo12:_ZL4made]
.Ltmp232:
	mov	x0, x19
	bl	_ZNSolsEi
.Ltmp233:
// %bb.119:
	adrp	x24, _ZL7dropped
	ldr	w1, [x24, :lo12:_ZL7dropped]
.Ltmp234:
	bl	_ZNSolsEi
.Ltmp235:
// %bb.120:
	add	x0, x20, #8
	bl	_ZNSt8ios_baseD2Ev
	add	x0, sp, #280
	bl	_ZNSt12strstreambufD1Ev
.Ltmp237:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	adrp	x1, .L.str.7
	add	x1, x1, :lo12:.L.str.7
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp238:
// %bb.121:
	ldr	w1, [x23, :lo12:_ZL4made]
.Ltmp239:
	adrp	x19, _ZSt4cout
	add	x19, x19, :lo12:_ZSt4cout
	mov	x0, x19
	bl	_ZNSolsEi
.Ltmp240:
// %bb.122:
	ldr	w1, [x24, :lo12:_ZL7dropped]
.Ltmp241:
	bl	_ZNSolsEi
.Ltmp242:
// %bb.123:
.Ltmp243:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp244:
// %bb.124:
	adrp	x1, .L.str.11
	add	x1, x1, :lo12:.L.str.11
	add	x0, sp, #8
	mov	x2, xzr
	bl	_ZNSt12strstreambufC2EPKcl
	ldp	x8, x9, [sp, #24]
	cmp	x8, x9
	adrp	x9, _ZTV11open_buffer+16
	add	x9, x9, :lo12:_ZTV11open_buffer+16
	str	x9, [sp, #8]
	b.hs	.LBB0_158
.LBB0_125:
	ldrb	w1, [x8], #1
	str	x8, [sp, #24]
.LBB0_126:
	ldr	x8, [x19]
	strb	w1, [sp, #280]
	ldur	x8, [x8, #-24]
	add	x8, x19, x8
	ldr	x8, [x8, #16]
	cbz	x8, .LBB0_128
// %bb.127:
.Ltmp248:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	add	x1, sp, #280
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp249:
	b	.LBB0_129
.LBB0_128:
.Ltmp250:
	mov	x0, x19
	bl	_ZNSo3putEc
	mov	x0, x19
.Ltmp251:
.LBB0_129:
	ldp	x8, x9, [sp, #24]
	cmp	x8, x9
	b.hs	.LBB0_161
// %bb.130:
	ldrb	w1, [x8], #1
	str	x8, [sp, #24]
.LBB0_131:
	strb	w1, [sp, #280]
	ldr	x8, [x0]
	ldur	x8, [x8, #-24]
	add	x8, x0, x8
	ldr	x8, [x8, #16]
	cbz	x8, .LBB0_133
// %bb.132:
.Ltmp254:
	add	x1, sp, #280
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp255:
	b	.LBB0_134
.LBB0_133:
.Ltmp256:
	mov	x19, x0
	bl	_ZNSo3putEc
	mov	x0, x19
.Ltmp257:
.LBB0_134:
	ldp	x9, x8, [sp, #16]
	cmp	x9, x8
	b.hs	.LBB0_156
// %bb.135:
	ldrb	w9, [x8, #-1]!
	cmp	w9, #120
	b.ne	.LBB0_156
// %bb.136:
	str	x8, [sp, #24]
	ldrb	w1, [x8]
.LBB0_137:
.Ltmp260:
	bl	_ZNSolsEi
.Ltmp261:
// %bb.138:
	ldp	x9, x8, [sp, #16]
	cmp	x9, x8
	b.hs	.LBB0_157
// %bb.139:
	ldrb	w9, [x8, #-1]!
	cmp	w9, #101
	b.ne	.LBB0_157
// %bb.140:
	str	x8, [sp, #24]
	ldrb	w1, [x8]
.LBB0_141:
	strb	w1, [sp, #280]
	ldr	x8, [x0]
	ldur	x8, [x8, #-24]
	add	x8, x0, x8
	ldr	x8, [x8, #16]
	cbz	x8, .LBB0_143
// %bb.142:
.Ltmp264:
	add	x1, sp, #280
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp265:
	b	.LBB0_144
.LBB0_143:
.Ltmp266:
	mov	x19, x0
	bl	_ZNSo3putEc
	mov	x0, x19
.Ltmp267:
.LBB0_144:
	ldp	x8, x9, [sp, #48]
	cmp	x8, x9
	b.hs	.LBB0_162
// %bb.145:
	mov	w1, #122                        // =0x7a
	strb	w1, [x8]
	ldr	x8, [sp, #48]
	add	x8, x8, #1
	str	x8, [sp, #48]
.LBB0_146:
.Ltmp270:
	bl	_ZNSolsEi
.Ltmp271:
// %bb.147:
	ldp	x9, x8, [sp, #24]
	subs	x1, x8, x9
	b.ne	.LBB0_149
// %bb.148:
	ldr	x8, [sp, #8]
	ldr	x8, [x8, #56]
.Ltmp272:
	mov	x19, x0
	add	x0, sp, #8
	blr	x8
	mov	x1, x0
	mov	x0, x19
.Ltmp273:
.LBB0_149:
.Ltmp274:
	bl	_ZNSo9_M_insertIlEERSoT_
.Ltmp275:
// %bb.150:
.Ltmp276:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp277:
// %bb.151:
	mov	w8, #49152                      // =0xc000
	movk	w8, #15820, lsl #16
	fmov	s0, w8
	bl	_ZL4halff
	mov	w8, #57344                      // =0xe000
	movk	w8, #18303, lsl #16
	fmov	s0, w8
	bl	_ZL4halff
	mov	w8, #864026624                  // =0x33800000
	fmov	s0, w8
	bl	_ZL4halff
	mov	w8, #-1068957696                // =0xc0490000
	fmov	s0, w8
	bl	_ZL4halff
	mov	w8, #1036845056                 // =0x3dcd0000
	fmov	s0, w8
	bl	_ZL5brainf
	mov	w8, #-241762304                 // =0xf1970000
	fmov	s0, w8
	bl	_ZL5brainf
	mov	w8, #65536                      // =0x10000
	fmov	s0, w8
	bl	_ZL5brainf
	adrp	x20, .L.str.12
	add	x20, x20, :lo12:.L.str.12
	mov	w23, #1109917696                // =0x42280000
	add	x1, x20, #8
	add	x2, sp, #280
	mov	x0, x20
	mov	w3, #3                          // =0x3
	str	w23, [sp, #280]
	bl	_ZSt22__from_chars_float16_tPKcS0_RfSt12chars_format
	ldr	s0, [sp, #280]
	adrp	x19, .L.str.28
	add	x19, x19, :lo12:.L.str.28
	mov	x3, x1
	sub	w2, w0, w20
	mov	x0, x19
	fcvt	d0, s0
	mov	x1, x20
                                        // kill: def $w3 killed $w3 killed $x3
	bl	printf
	adrp	x20, .L.str.13
	add	x20, x20, :lo12:.L.str.13
	add	x2, sp, #280
	add	x1, x20, #5
	mov	x0, x20
	mov	w3, #3                          // =0x3
	str	w23, [sp, #280]
	bl	_ZSt22__from_chars_float16_tPKcS0_RfSt12chars_format
	ldr	s0, [sp, #280]
	mov	x3, x1
	sub	w2, w0, w20
	mov	x0, x19
	mov	x1, x20
                                        // kill: def $w3 killed $w3 killed $x3
	fcvt	d0, s0
	bl	printf
	adrp	x20, .L.str.14
	add	x20, x20, :lo12:.L.str.14
	add	x2, sp, #280
	add	x1, x20, #13
	mov	x0, x20
	mov	w3, #3                          // =0x3
	str	w23, [sp, #280]
	bl	_ZSt22__from_chars_float16_tPKcS0_RfSt12chars_format
	ldr	s0, [sp, #280]
	mov	x3, x1
	sub	w2, w0, w20
	mov	x0, x19
	mov	x1, x20
                                        // kill: def $w3 killed $w3 killed $x3
	fcvt	d0, s0
	bl	printf
	adrp	x20, .L.str.15
	add	x20, x20, :lo12:.L.str.15
	add	x2, sp, #280
	add	x1, x20, #38
	mov	x0, x20
	mov	w3, #3                          // =0x3
	str	w23, [sp, #280]
	bl	_ZSt22__from_chars_float16_tPKcS0_RfSt12chars_format
	ldr	s0, [sp, #280]
	mov	x3, x1
	sub	w2, w0, w20
	mov	x0, x19
	mov	x1, x20
                                        // kill: def $w3 killed $w3 killed $x3
	fcvt	d0, s0
	bl	printf
	adrp	x20, .L.str.16
	add	x20, x20, :lo12:.L.str.16
	add	x2, sp, #280
	add	x1, x20, #7
	mov	x0, x20
	mov	w3, #4                          // =0x4
	str	w23, [sp, #280]
	bl	_ZSt22__from_chars_float16_tPKcS0_RfSt12chars_format
	ldr	s0, [sp, #280]
	mov	x3, x1
	sub	w2, w0, w20
	mov	x0, x19
	mov	x1, x20
                                        // kill: def $w3 killed $w3 killed $x3
	fcvt	d0, s0
	bl	printf
	adrp	x20, .L.str.17
	add	x20, x20, :lo12:.L.str.17
	add	x2, sp, #280
	add	x1, x20, #23
	mov	x0, x20
	mov	w3, #4                          // =0x4
	str	w23, [sp, #280]
	bl	_ZSt22__from_chars_float16_tPKcS0_RfSt12chars_format
	ldr	s0, [sp, #280]
	mov	x3, x1
	sub	w2, w0, w20
	mov	x0, x19
	mov	x1, x20
                                        // kill: def $w3 killed $w3 killed $x3
	fcvt	d0, s0
	bl	printf
	adrp	x20, .L.str.18
	add	x20, x20, :lo12:.L.str.18
	add	x2, sp, #280
	add	x1, x20, #4
	mov	x0, x20
	mov	w3, #3                          // =0x3
	str	w23, [sp, #280]
	bl	_ZSt22__from_chars_float16_tPKcS0_RfSt12chars_format
	ldr	s0, [sp, #280]
	mov	x3, x1
	sub	w2, w0, w20
	mov	x0, x19
	mov	x1, x20
                                        // kill: def $w3 killed $w3 killed $x3
	fcvt	d0, s0
	bl	printf
	adrp	x20, .L.str.19
	add	x20, x20, :lo12:.L.str.19
	add	x2, sp, #280
	add	x1, x20, #6
	mov	x0, x20
	mov	w3, #3                          // =0x3
	str	w23, [sp, #280]
	bl	_ZSt23__from_chars_bfloat16_tPKcS0_RfSt12chars_format
	ldr	s0, [sp, #280]
	mov	x3, x1
	sub	w2, w0, w20
	mov	x0, x19
	mov	x1, x20
                                        // kill: def $w3 killed $w3 killed $x3
	fcvt	d0, s0
	bl	printf
	adrp	x20, .L.str.20
	add	x20, x20, :lo12:.L.str.20
	add	x2, sp, #280
	add	x1, x20, #10
	mov	x0, x20
	mov	w3, #3                          // =0x3
	str	w23, [sp, #280]
	bl	_ZSt23__from_chars_bfloat16_tPKcS0_RfSt12chars_format
	ldr	s0, [sp, #280]
	mov	x3, x1
	sub	w2, w0, w20
	mov	x0, x19
	mov	x1, x20
                                        // kill: def $w3 killed $w3 killed $x3
	fcvt	d0, s0
	bl	printf
	adrp	x20, .L.str.21
	add	x20, x20, :lo12:.L.str.21
	add	x2, sp, #280
	add	x1, x20, #36
	mov	x0, x20
	mov	w3, #3                          // =0x3
	str	w23, [sp, #280]
	bl	_ZSt23__from_chars_bfloat16_tPKcS0_RfSt12chars_format
	ldr	s0, [sp, #280]
	mov	x3, x1
	sub	w2, w0, w20
	mov	x0, x19
	mov	x1, x20
                                        // kill: def $w3 killed $w3 killed $x3
	fcvt	d0, s0
	bl	printf
	adrp	x20, .L.str.22
	add	x20, x20, :lo12:.L.str.22
	add	x2, sp, #280
	add	x1, x20, #4
	mov	x0, x20
	mov	w3, #3                          // =0x3
	str	w23, [sp, #280]
	bl	_ZSt23__from_chars_bfloat16_tPKcS0_RfSt12chars_format
	ldr	s0, [sp, #280]
	mov	x3, x1
	sub	w2, w0, w20
	mov	x0, x19
	mov	x1, x20
                                        // kill: def $w3 killed $w3 killed $x3
	fcvt	d0, s0
	bl	printf
	add	x0, sp, #8
	bl	_ZNSt12strstreambufD2Ev
	add	x0, sp, #368
	bl	_ZNSt9strstreamD1Ev
	add	x0, sp, #744
	bl	_ZNSt10istrstreamD1Ev
	ldr	x0, [sp, #1112]
	cmp	x0, x22
	b.eq	.LBB0_153
// %bb.152:
	bl	_ZdlPv
.LBB0_153:
	ldr	x0, [sp, #1144]
	cmp	x0, x21
	b.eq	.LBB0_155
// %bb.154:
	bl	_ZdlPv
.LBB0_155:
	add	x0, sp, #1176
	bl	_ZNSt10istrstreamD1Ev
	add	x0, sp, #1544
	bl	_ZNSt10ostrstreamD1Ev
	add	x0, sp, #1920
	bl	_ZNSt10ostrstreamD1Ev
	add	x0, sp, #2296
	bl	_ZNSt10ostrstreamD1Ev
	mov	w0, wzr
	add	sp, sp, #2656
	.cfi_def_cfa wsp, 80
	ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
	ldr	x28, [sp, #16]                  // 8-byte Folded Reload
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
	.cfi_restore w28
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB0_156:
	.cfi_restore_state
	ldr	x8, [sp, #8]
	ldr	x8, [x8, #88]
.Ltmp258:
	mov	x19, x0
	add	x0, sp, #8
	mov	w1, #120                        // =0x78
	blr	x8
	mov	w1, w0
	mov	x0, x19
.Ltmp259:
	b	.LBB0_137
.LBB0_157:
	ldr	x8, [sp, #8]
	ldr	x8, [x8, #88]
.Ltmp262:
	mov	x19, x0
	add	x0, sp, #8
	mov	w1, #101                        // =0x65
	blr	x8
	mov	w1, w0
	mov	x0, x19
.Ltmp263:
	b	.LBB0_141
.LBB0_158:
.Ltmp246:
	add	x0, sp, #8
	bl	_ZNSt12strstreambuf9underflowEv
.Ltmp247:
// %bb.159:
	cmn	w0, #1
	b.eq	.LBB0_163
// %bb.160:
	ldr	x8, [sp, #24]
	b	.LBB0_125
.LBB0_161:
	ldr	x8, [sp, #8]
	ldr	x8, [x8, #80]
.Ltmp252:
	mov	x19, x0
	add	x0, sp, #8
	blr	x8
	mov	w1, w0
	mov	x0, x19
.Ltmp253:
	b	.LBB0_131
.LBB0_162:
	ldr	x8, [sp, #8]
	ldr	x8, [x8, #104]
.Ltmp268:
	mov	x19, x0
	add	x0, sp, #8
	mov	w1, #122                        // =0x7a
	blr	x8
	mov	w1, w0
	mov	x0, x19
.Ltmp269:
	b	.LBB0_146
.LBB0_163:
	mov	w1, #255                        // =0xff
	b	.LBB0_126
.LBB0_164:
.Ltmp279:
	adrp	x0, .L.str.24
	add	x0, x0, :lo12:.L.str.24
	bl	_ZSt20__throw_length_errorPKc
.Ltmp280:
// %bb.165:
.LBB0_166:
.Ltmp166:
	b	.LBB0_189
.LBB0_167:
.Ltmp163:
	mov	x19, x0
	b	.LBB0_190
.LBB0_168:
.Ltmp112:
	mov	x19, x0
	b	.LBB0_191
.LBB0_169:
.Ltmp102:
	mov	x19, x0
	b	.LBB0_192
.LBB0_170:
.Ltmp60:
	mov	x19, x0
	b	.LBB0_197
.LBB0_171:
.Ltmp46:
	mov	x19, x0
	b	.LBB0_198
.LBB0_172:
.Ltmp281:
	mov	x19, x0
	b	.LBB0_198
.LBB0_173:
.Ltmp27:
	mov	x19, x0
	b	.LBB0_199
.LBB0_174:
.Ltmp151:
	mov	x19, x0
	b	.LBB0_190
.LBB0_175:
.Ltmp81:
	mov	x19, x0
	b	.LBB0_194
.LBB0_176:
.Ltmp43:
	ldr	x8, [sp, #368]
	mov	x19, x0
	cmp	x8, x22
	b.eq	.LBB0_198
// %bb.177:
	mov	x0, x8
	bl	_ZdlPv
	b	.LBB0_198
.LBB0_178:
.Ltmp158:
	mov	x19, x0
	b	.LBB0_190
.LBB0_179:
.Ltmp109:
	mov	x19, x0
	b	.LBB0_191
.LBB0_180:
.Ltmp236:
	b	.LBB0_189
.LBB0_181:
.Ltmp36:
	mov	x19, x0
	b	.LBB0_198
.LBB0_182:
.Ltmp99:
	mov	x19, x0
	b	.LBB0_192
.LBB0_183:
.Ltmp57:
	mov	x19, x0
	b	.LBB0_197
.LBB0_184:
.Ltmp278:
	mov	x19, x0
	add	x0, sp, #8
	bl	_ZNSt12strstreambufD2Ev
	b	.LBB0_190
.LBB0_185:
.Ltmp24:
	mov	x19, x0
	b	.LBB0_199
.LBB0_186:
.Ltmp88:
	mov	x19, x0
	b	.LBB0_194
.LBB0_187:
.Ltmp245:
	mov	x19, x0
	b	.LBB0_190
.LBB0_188:
.Ltmp227:
.LBB0_189:
	mov	x19, x0
	add	x0, x20, #8
	bl	_ZNSt8ios_baseD2Ev
	add	x0, sp, #280
	bl	_ZNSt12strstreambufD1Ev
.LBB0_190:
	add	x0, sp, #368
	bl	_ZNSt9strstreamD1Ev
.LBB0_191:
	add	x0, sp, #744
	bl	_ZNSt10istrstreamD1Ev
.LBB0_192:
	ldr	x0, [sp, #1112]
	cmp	x0, x22
	b.eq	.LBB0_194
// %bb.193:
	bl	_ZdlPv
.LBB0_194:
	ldr	x0, [sp, #1144]
	cmp	x0, x21
	b.eq	.LBB0_196
// %bb.195:
	bl	_ZdlPv
.LBB0_196:
	add	x0, sp, #1176
	bl	_ZNSt10istrstreamD1Ev
.LBB0_197:
	add	x0, sp, #1544
	bl	_ZNSt10ostrstreamD1Ev
.LBB0_198:
	add	x0, sp, #1920
	bl	_ZNSt10ostrstreamD1Ev
.LBB0_199:
	add	x0, sp, #2296
	bl	_ZNSt10ostrstreamD1Ev
	mov	x0, x19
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
	.uleb128 .Ltmp23-.Ltmp0                 //   Call between .Ltmp0 and .Ltmp23
	.uleb128 .Ltmp24-.Lfunc_begin0          //     jumps to .Ltmp24
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp25-.Lfunc_begin0          // >> Call Site 3 <<
	.uleb128 .Ltmp26-.Ltmp25                //   Call between .Ltmp25 and .Ltmp26
	.uleb128 .Ltmp27-.Lfunc_begin0          //     jumps to .Ltmp27
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp28-.Lfunc_begin0          // >> Call Site 4 <<
	.uleb128 .Ltmp35-.Ltmp28                //   Call between .Ltmp28 and .Ltmp35
	.uleb128 .Ltmp36-.Lfunc_begin0          //     jumps to .Ltmp36
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp37-.Lfunc_begin0          // >> Call Site 5 <<
	.uleb128 .Ltmp38-.Ltmp37                //   Call between .Ltmp37 and .Ltmp38
	.uleb128 .Ltmp281-.Lfunc_begin0         //     jumps to .Ltmp281
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp38-.Lfunc_begin0          // >> Call Site 6 <<
	.uleb128 .Ltmp39-.Ltmp38                //   Call between .Ltmp38 and .Ltmp39
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp39-.Lfunc_begin0          // >> Call Site 7 <<
	.uleb128 .Ltmp42-.Ltmp39                //   Call between .Ltmp39 and .Ltmp42
	.uleb128 .Ltmp43-.Lfunc_begin0          //     jumps to .Ltmp43
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp44-.Lfunc_begin0          // >> Call Site 8 <<
	.uleb128 .Ltmp45-.Ltmp44                //   Call between .Ltmp44 and .Ltmp45
	.uleb128 .Ltmp46-.Lfunc_begin0          //     jumps to .Ltmp46
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp47-.Lfunc_begin0          // >> Call Site 9 <<
	.uleb128 .Ltmp56-.Ltmp47                //   Call between .Ltmp47 and .Ltmp56
	.uleb128 .Ltmp57-.Lfunc_begin0          //     jumps to .Ltmp57
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp58-.Lfunc_begin0          // >> Call Site 10 <<
	.uleb128 .Ltmp59-.Ltmp58                //   Call between .Ltmp58 and .Ltmp59
	.uleb128 .Ltmp60-.Lfunc_begin0          //     jumps to .Ltmp60
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp61-.Lfunc_begin0          // >> Call Site 11 <<
	.uleb128 .Ltmp76-.Ltmp61                //   Call between .Ltmp61 and .Ltmp76
	.uleb128 .Ltmp88-.Lfunc_begin0          //     jumps to .Ltmp88
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp77-.Lfunc_begin0          // >> Call Site 12 <<
	.uleb128 .Ltmp80-.Ltmp77                //   Call between .Ltmp77 and .Ltmp80
	.uleb128 .Ltmp81-.Lfunc_begin0          //     jumps to .Ltmp81
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp82-.Lfunc_begin0          // >> Call Site 13 <<
	.uleb128 .Ltmp87-.Ltmp82                //   Call between .Ltmp82 and .Ltmp87
	.uleb128 .Ltmp88-.Lfunc_begin0          //     jumps to .Ltmp88
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp89-.Lfunc_begin0          // >> Call Site 14 <<
	.uleb128 .Ltmp98-.Ltmp89                //   Call between .Ltmp89 and .Ltmp98
	.uleb128 .Ltmp99-.Lfunc_begin0          //     jumps to .Ltmp99
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp100-.Lfunc_begin0         // >> Call Site 15 <<
	.uleb128 .Ltmp101-.Ltmp100              //   Call between .Ltmp100 and .Ltmp101
	.uleb128 .Ltmp102-.Lfunc_begin0         //     jumps to .Ltmp102
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp103-.Lfunc_begin0         // >> Call Site 16 <<
	.uleb128 .Ltmp108-.Ltmp103              //   Call between .Ltmp103 and .Ltmp108
	.uleb128 .Ltmp109-.Lfunc_begin0         //     jumps to .Ltmp109
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp110-.Lfunc_begin0         // >> Call Site 17 <<
	.uleb128 .Ltmp111-.Ltmp110              //   Call between .Ltmp110 and .Ltmp111
	.uleb128 .Ltmp112-.Lfunc_begin0         //     jumps to .Ltmp112
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp113-.Lfunc_begin0         // >> Call Site 18 <<
	.uleb128 .Ltmp146-.Ltmp113              //   Call between .Ltmp113 and .Ltmp146
	.uleb128 .Ltmp245-.Lfunc_begin0         //     jumps to .Ltmp245
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp147-.Lfunc_begin0         // >> Call Site 19 <<
	.uleb128 .Ltmp150-.Ltmp147              //   Call between .Ltmp147 and .Ltmp150
	.uleb128 .Ltmp151-.Lfunc_begin0         //     jumps to .Ltmp151
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp152-.Lfunc_begin0         // >> Call Site 20 <<
	.uleb128 .Ltmp157-.Ltmp152              //   Call between .Ltmp152 and .Ltmp157
	.uleb128 .Ltmp158-.Lfunc_begin0         //     jumps to .Ltmp158
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp159-.Lfunc_begin0         // >> Call Site 21 <<
	.uleb128 .Ltmp160-.Ltmp159              //   Call between .Ltmp159 and .Ltmp160
	.uleb128 .Ltmp245-.Lfunc_begin0         //     jumps to .Ltmp245
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp161-.Lfunc_begin0         // >> Call Site 22 <<
	.uleb128 .Ltmp162-.Ltmp161              //   Call between .Ltmp161 and .Ltmp162
	.uleb128 .Ltmp163-.Lfunc_begin0         //     jumps to .Ltmp163
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp164-.Lfunc_begin0         // >> Call Site 23 <<
	.uleb128 .Ltmp165-.Ltmp164              //   Call between .Ltmp164 and .Ltmp165
	.uleb128 .Ltmp166-.Lfunc_begin0         //     jumps to .Ltmp166
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp167-.Lfunc_begin0         // >> Call Site 24 <<
	.uleb128 .Ltmp226-.Ltmp167              //   Call between .Ltmp167 and .Ltmp226
	.uleb128 .Ltmp227-.Lfunc_begin0         //     jumps to .Ltmp227
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp228-.Lfunc_begin0         // >> Call Site 25 <<
	.uleb128 .Ltmp235-.Ltmp228              //   Call between .Ltmp228 and .Ltmp235
	.uleb128 .Ltmp236-.Lfunc_begin0         //     jumps to .Ltmp236
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp237-.Lfunc_begin0         // >> Call Site 26 <<
	.uleb128 .Ltmp244-.Ltmp237              //   Call between .Ltmp237 and .Ltmp244
	.uleb128 .Ltmp245-.Lfunc_begin0         //     jumps to .Ltmp245
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp248-.Lfunc_begin0         // >> Call Site 27 <<
	.uleb128 .Ltmp269-.Ltmp248              //   Call between .Ltmp248 and .Ltmp269
	.uleb128 .Ltmp278-.Lfunc_begin0         //     jumps to .Ltmp278
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp279-.Lfunc_begin0         // >> Call Site 28 <<
	.uleb128 .Ltmp280-.Ltmp279              //   Call between .Ltmp279 and .Ltmp280
	.uleb128 .Ltmp281-.Lfunc_begin0         //     jumps to .Ltmp281
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp280-.Lfunc_begin0         // >> Call Site 29 <<
	.uleb128 .Lfunc_end0-.Ltmp280           //   Call between .Ltmp280 and .Lfunc_end0
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end0:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZL4makem
	.type	_ZL4makem,@function
_ZL4makem:                              // @_ZL4makem
	.cfi_startproc
// %bb.0:
	adrp	x8, _ZL4made
	ldr	w9, [x8, :lo12:_ZL4made]
	add	w9, w9, #1
	str	w9, [x8, :lo12:_ZL4made]
	b	malloc
.Lfunc_end1:
	.size	_ZL4makem, .Lfunc_end1-_ZL4makem
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL4dropPv
	.type	_ZL4dropPv,@function
_ZL4dropPv:                             // @_ZL4dropPv
	.cfi_startproc
// %bb.0:
	adrp	x8, _ZL7dropped
	ldr	w9, [x8, :lo12:_ZL7dropped]
	add	w9, w9, #1
	str	w9, [x8, :lo12:_ZL7dropped]
	b	free
.Lfunc_end2:
	.size	_ZL4dropPv, .Lfunc_end2-_ZL4dropPv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL4halff
	.type	_ZL4halff,@function
_ZL4halff:                              // @_ZL4halff
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	str	d8, [sp, #64]                   // 8-byte Folded Spill
	stp	x29, x30, [sp, #80]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             // 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	.cfi_offset b8, -48
	mov	x20, sp
	mov	x0, sp
	mov	w2, wzr
	add	x1, x20, #64
	fmov	s8, s0
	bl	_ZSt20__to_chars_float16_tPcS_fSt12chars_format
	mov	x19, x0
	mov	x0, sp
	sub	x2, x29, #4
	mov	x1, x19
	mov	w3, #3                          // =0x3
	stur	wzr, [x29, #-4]
	bl	_ZSt22__from_chars_float16_tPKcS0_RfSt12chars_format
	strb	wzr, [x19]
	adrp	x0, .L.str.25
	add	x0, x0, :lo12:.L.str.25
	ldur	s0, [x29, #-4]
	fcmp	s0, s8
	cset	w2, eq
	cmp	w1, #0
	mov	x1, sp
	cset	w3, eq
	bl	printf
	fmov	s0, s8
	mov	x0, sp
	add	x1, x20, #64
	mov	w2, #1                          // =0x1
	bl	_ZSt20__to_chars_float16_tPcS_fSt12chars_format
	strb	wzr, [x0]
	adrp	x0, .L.str.26
	add	x0, x0, :lo12:.L.str.26
	mov	x1, sp
	bl	printf
	fmov	s0, s8
	mov	x0, sp
	add	x1, x20, #64
	mov	w2, #4                          // =0x4
	bl	_ZSt20__to_chars_float16_tPcS_fSt12chars_format
	strb	wzr, [x0]
	adrp	x0, .L.str.27
	add	x0, x0, :lo12:.L.str.27
	mov	x1, sp
	bl	printf
	.cfi_def_cfa wsp, 112
	ldp	x20, x19, [sp, #96]             // 16-byte Folded Reload
	ldr	d8, [sp, #64]                   // 8-byte Folded Reload
	ldp	x29, x30, [sp, #80]             // 16-byte Folded Reload
	add	sp, sp, #112
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	.cfi_restore b8
	ret
.Lfunc_end3:
	.size	_ZL4halff, .Lfunc_end3-_ZL4halff
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL5brainf
	.type	_ZL5brainf,@function
_ZL5brainf:                             // @_ZL5brainf
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	str	d8, [sp, #64]                   // 8-byte Folded Spill
	stp	x29, x30, [sp, #80]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             // 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	.cfi_offset b8, -48
	mov	x20, sp
	mov	x0, sp
	mov	w2, wzr
	add	x1, x20, #64
	fmov	s8, s0
	bl	_ZSt21__to_chars_bfloat16_tPcS_fSt12chars_format
	mov	x19, x0
	mov	x0, sp
	sub	x2, x29, #4
	mov	x1, x19
	mov	w3, #3                          // =0x3
	stur	wzr, [x29, #-4]
	bl	_ZSt23__from_chars_bfloat16_tPKcS0_RfSt12chars_format
	strb	wzr, [x19]
	adrp	x0, .L.str.25
	add	x0, x0, :lo12:.L.str.25
	ldur	s0, [x29, #-4]
	fcmp	s0, s8
	cset	w2, eq
	cmp	w1, #0
	mov	x1, sp
	cset	w3, eq
	bl	printf
	fmov	s0, s8
	mov	x0, sp
	add	x1, x20, #64
	mov	w2, #1                          // =0x1
	bl	_ZSt21__to_chars_bfloat16_tPcS_fSt12chars_format
	strb	wzr, [x0]
	adrp	x0, .L.str.26
	add	x0, x0, :lo12:.L.str.26
	mov	x1, sp
	bl	printf
	fmov	s0, s8
	mov	x0, sp
	add	x1, x20, #64
	mov	w2, #4                          // =0x4
	bl	_ZSt21__to_chars_bfloat16_tPcS_fSt12chars_format
	strb	wzr, [x0]
	adrp	x0, .L.str.27
	add	x0, x0, :lo12:.L.str.27
	mov	x1, sp
	bl	printf
	.cfi_def_cfa wsp, 112
	ldp	x20, x19, [sp, #96]             // 16-byte Folded Reload
	ldr	d8, [sp, #64]                   // 8-byte Folded Reload
	ldp	x29, x30, [sp, #80]             // 16-byte Folded Reload
	add	sp, sp, #112
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	.cfi_restore b8
	ret
.Lfunc_end4:
	.size	_ZL5brainf, .Lfunc_end4-_ZL5brainf
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN11open_bufferD0Ev,"axG",@progbits,_ZN11open_bufferD0Ev,comdat
	.weak	_ZN11open_bufferD0Ev            // -- Begin function _ZN11open_bufferD0Ev
	.p2align	2
	.type	_ZN11open_bufferD0Ev,@function
_ZN11open_bufferD0Ev:                   // @_ZN11open_bufferD0Ev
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
	bl	_ZNSt12strstreambufD2Ev
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.Lfunc_end5:
	.size	_ZN11open_bufferD0Ev, .Lfunc_end5-_ZN11open_bufferD0Ev
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"numbers "
	.size	.L.str, 9

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	" and enough text to grow the buffer twice"
	.size	.L.str.1, 42

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	" | "
	.size	.L.str.2, 4

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"\n"
	.size	.L.str.3, 2

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"0123456789abcdef"
	.size	.L.str.4, 17

	.type	.L__const.main.more,@object     // @__const.main.more
	.section	.rodata.cst16,"aM",@progbits,16
.L__const.main.more:
	.asciz	"ab\000\000\000\000\000\000\000\000\000\000\000\000\000"
	.size	.L__const.main.more, 16

	.type	.L.str.5,@object                // @.str.5
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.5:
	.asciz	"cd"
	.size	.L.str.5, 3

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"12 0x1f word rest"
	.size	.L.str.6, 18

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	" "
	.size	.L.str.7, 2

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"abcdef"
	.size	.L.str.8, 7

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"one two "
	.size	.L.str.9, 9

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"TWO"
	.size	.L.str.10, 4

	.type	_ZL4made,@object                // @_ZL4made
	.local	_ZL4made
	.comm	_ZL4made,4,4
	.type	_ZL7dropped,@object             // @_ZL7dropped
	.local	_ZL7dropped
	.comm	_ZL7dropped,4,4
	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"read"
	.size	.L.str.11, 5

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"65519.99"
	.size	.L.str.12, 9

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"65520"
	.size	.L.str.13, 6

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"1.00048828125"
	.size	.L.str.14, 14

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"1.000488281250000000000000000000000001"
	.size	.L.str.15, 39

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"1.001p3"
	.size	.L.str.16, 8

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"1.0020000000000000001p3"
	.size	.L.str.17, 24

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"1e-9"
	.size	.L.str.18, 5

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"3.4e38"
	.size	.L.str.19, 7

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"1.00390625"
	.size	.L.str.20, 11

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"1.0039062500000000000000000000000001"
	.size	.L.str.21, 37

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"-inf"
	.size	.L.str.22, 5

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"basic_string::_M_create"
	.size	.L.str.24, 24

	.type	_ZTV11open_buffer,@object       // @_ZTV11open_buffer
	.section	.rodata._ZTV11open_buffer,"aG",@progbits,_ZTV11open_buffer,comdat
	.weak	_ZTV11open_buffer
	.p2align	3, 0x0
_ZTV11open_buffer:
	.xword	0
	.xword	_ZTI11open_buffer
	.xword	_ZNSt12strstreambufD2Ev
	.xword	_ZN11open_bufferD0Ev
	.xword	_ZNSt15basic_streambufIcSt11char_traitsIcEE5imbueERKSt6locale
	.xword	_ZNSt12strstreambuf6setbufEPcl
	.xword	_ZNSt12strstreambuf7seekoffElSt12_Ios_SeekdirSt13_Ios_Openmode
	.xword	_ZNSt12strstreambuf7seekposESt4fposI11__mbstate_tESt13_Ios_Openmode
	.xword	_ZNSt15basic_streambufIcSt11char_traitsIcEE4syncEv
	.xword	_ZNSt15basic_streambufIcSt11char_traitsIcEE9showmanycEv
	.xword	_ZNSt15basic_streambufIcSt11char_traitsIcEE6xsgetnEPcl
	.xword	_ZNSt12strstreambuf9underflowEv
	.xword	_ZNSt15basic_streambufIcSt11char_traitsIcEE5uflowEv
	.xword	_ZNSt12strstreambuf9pbackfailEi
	.xword	_ZNSt15basic_streambufIcSt11char_traitsIcEE6xsputnEPKcl
	.xword	_ZNSt12strstreambuf8overflowEi
	.size	_ZTV11open_buffer, 128

	.type	_ZTS11open_buffer,@object       // @_ZTS11open_buffer
	.section	.rodata._ZTS11open_buffer,"aG",@progbits,_ZTS11open_buffer,comdat
	.weak	_ZTS11open_buffer
_ZTS11open_buffer:
	.asciz	"11open_buffer"
	.size	_ZTS11open_buffer, 14

	.type	_ZTI11open_buffer,@object       // @_ZTI11open_buffer
	.section	.rodata._ZTI11open_buffer,"aG",@progbits,_ZTI11open_buffer,comdat
	.weak	_ZTI11open_buffer
	.p2align	3, 0x0
_ZTI11open_buffer:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTS11open_buffer
	.xword	_ZTISt12strstreambuf
	.size	_ZTI11open_buffer, 24

	.type	.L.str.25,@object               // @.str.25
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.25:
	.asciz	"%s %d %d"
	.size	.L.str.25, 9

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	" %s"
	.size	.L.str.26, 4

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	" %s\n"
	.size	.L.str.27, 5

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"%s: %d %d %a\n"
	.size	.L.str.28, 14

	.section	".linker-options","e",@llvm_linker_options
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
	.addrsig_sym _ZL4makem
	.addrsig_sym _ZL4dropPv
	.addrsig_sym _Unwind_Resume
	.addrsig_sym _ZSt4cout
	.addrsig_sym _ZTVN10__cxxabiv120__si_class_type_infoE
	.addrsig_sym _ZTS11open_buffer
	.addrsig_sym _ZTISt12strstreambuf
	.addrsig_sym _ZTI11open_buffer

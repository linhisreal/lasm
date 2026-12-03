	.text
	.file	"folders_cpp.cpp"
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
	sub	sp, sp, #1376
	add	x8, sp, #552
	bl	_ZNSt10filesystem19temp_directory_pathB5cxx11Ev
.Ltmp0:
	adrp	x1, .L.str
	add	x1, x1, :lo12:.L.str
	add	x0, sp, #136
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE
.Ltmp1:
// %bb.1:
.Ltmp3:
	add	x0, sp, #512
	add	x1, sp, #552
	bl	_ZNSt10filesystem7__cxx114pathC2ERKS1_
.Ltmp4:
// %bb.2:
.Ltmp6:
	add	x0, sp, #512
	add	x1, sp, #136
	add	x19, sp, #136
	bl	_ZNSt10filesystem7__cxx114pathdVERKS1_
.Ltmp7:
// %bb.3:
	ldr	x1, [sp, #168]
	cbz	x1, .LBB0_5
// %bb.4:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_5:
	ldr	x0, [sp, #136]
	add	x8, sp, #136
	str	xzr, [sp, #168]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_7
// %bb.6:
	bl	_ZdlPv
.LBB0_7:
	ldr	x1, [sp, #584]
	add	x19, sp, #552
	cbz	x1, .LBB0_9
// %bb.8:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_9:
	ldr	x0, [sp, #552]
	add	x8, x19, #16
	str	xzr, [sp, #584]
	cmp	x0, x8
	b.eq	.LBB0_11
// %bb.10:
	bl	_ZdlPv
.LBB0_11:
	str	wzr, [sp, #496]
	bl	_ZNSt3_V215system_categoryEv
	str	x0, [sp, #504]
.Ltmp9:
	add	x0, sp, #512
	bl	_ZNSt10filesystem10remove_allERKNS_7__cxx114pathE
.Ltmp10:
// %bb.12:
.Ltmp11:
	add	x0, sp, #512
	bl	_ZNSt10filesystem6statusERKNS_7__cxx114pathE
.Ltmp12:
// %bb.13:
	ands	x8, x0, #0xff
	cset	w9, ne
	cmp	x8, #255
	csel	w1, wzr, w9, eq
.Ltmp13:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp14:
// %bb.14:
.Ltmp15:
	mov	x19, x0
	add	x0, sp, #512
	bl	_ZNSt10filesystem16create_directoryERKNS_7__cxx114pathE
.Ltmp16:
// %bb.15:
.Ltmp17:
	and	w1, w0, #0x1
	mov	x0, x19
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp18:
// %bb.16:
.Ltmp19:
	mov	x19, x0
	add	x0, sp, #512
	bl	_ZNSt10filesystem16create_directoryERKNS_7__cxx114pathE
.Ltmp20:
// %bb.17:
.Ltmp21:
	and	w1, w0, #0x1
	mov	x0, x19
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp22:
// %bb.18:
.Ltmp23:
	mov	x19, x0
	adrp	x1, .L.str.1
	add	x1, x1, :lo12:.L.str.1
	add	x0, sp, #136
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE
.Ltmp24:
// %bb.19:
.Ltmp26:
	add	x0, sp, #552
	add	x1, sp, #512
	bl	_ZNSt10filesystem7__cxx114pathC2ERKS1_
.Ltmp27:
// %bb.20:
.Ltmp29:
	add	x0, sp, #552
	add	x1, sp, #136
	bl	_ZNSt10filesystem7__cxx114pathdVERKS1_
.Ltmp30:
// %bb.21:
.Ltmp32:
	add	x0, sp, #552
	bl	_ZNSt10filesystem18create_directoriesERKNS_7__cxx114pathE
.Ltmp33:
// %bb.22:
.Ltmp34:
	and	w1, w0, #0x1
	mov	x0, x19
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp35:
// %bb.23:
.Ltmp36:
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp37:
// %bb.24:
	ldr	x1, [sp, #584]
	add	x19, sp, #552
	cbz	x1, .LBB0_26
// %bb.25:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_26:
	ldr	x0, [sp, #552]
	add	x8, x19, #16
	str	xzr, [sp, #584]
	cmp	x0, x8
	b.eq	.LBB0_28
// %bb.27:
	bl	_ZdlPv
.LBB0_28:
	ldr	x1, [sp, #168]
	add	x19, sp, #136
	cbz	x1, .LBB0_30
// %bb.29:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_30:
	ldr	x0, [sp, #136]
	add	x8, x19, #16
	str	xzr, [sp, #168]
	cmp	x0, x8
	b.eq	.LBB0_32
// %bb.31:
	bl	_ZdlPv
.LBB0_32:
.Ltmp39:
	add	x0, sp, #512
	bl	_ZNSt10filesystem12current_pathERKNS_7__cxx114pathE
.Ltmp40:
// %bb.33:
.Ltmp41:
	add	x8, sp, #552
	bl	_ZNSt10filesystem12current_pathB5cxx11Ev
.Ltmp42:
// %bb.34:
.Ltmp44:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	add	x1, sp, #552
	bl	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Ltmp45:
// %bb.35:
.Ltmp47:
	mov	x19, x0
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	add	x0, sp, #88
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp48:
// %bb.36:
.Ltmp50:
	add	x8, sp, #136
	add	x0, sp, #88
	bl	_ZNSt10filesystem8absoluteERKNS_7__cxx114pathE
.Ltmp51:
// %bb.37:
.Ltmp53:
	add	x1, sp, #136
	mov	x0, x19
	bl	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Ltmp54:
// %bb.38:
.Ltmp55:
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp56:
// %bb.39:
	ldr	x1, [sp, #168]
	add	x19, sp, #136
	cbz	x1, .LBB0_41
// %bb.40:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_41:
	ldr	x0, [sp, #136]
	add	x8, x19, #16
	str	xzr, [sp, #168]
	cmp	x0, x8
	b.eq	.LBB0_43
// %bb.42:
	bl	_ZdlPv
.LBB0_43:
	ldr	x1, [sp, #120]
	add	x19, sp, #88
	cbz	x1, .LBB0_45
// %bb.44:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_45:
	ldr	x0, [sp, #88]
	add	x8, x19, #16
	str	xzr, [sp, #120]
	cmp	x0, x8
	b.eq	.LBB0_47
// %bb.46:
	bl	_ZdlPv
.LBB0_47:
	ldr	x1, [sp, #584]
	add	x19, sp, #552
	cbz	x1, .LBB0_49
// %bb.48:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_49:
	ldr	x0, [sp, #552]
	add	x8, x19, #16
	str	xzr, [sp, #584]
	cmp	x0, x8
	b.eq	.LBB0_51
// %bb.50:
	bl	_ZdlPv
.LBB0_51:
.Ltmp58:
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	add	x0, sp, #136
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp59:
// %bb.52:
	mov	w8, #25960                      // =0x6568
	add	x9, sp, #464
	ldr	x1, [sp, #136]
	movk	w8, #27756, lsl #16
	mov	w10, #111                       // =0x6f
	add	x20, x9, #16
	str	w8, [sp, #480]
	mov	w8, #5                          // =0x5
	strh	w10, [sp, #484]
	stp	x20, x8, [sp, #464]
.Ltmp61:
	add	x0, sp, #552
	mov	w2, #16                         // =0x10
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEEC1EPKcSt13_Ios_Openmode
.Ltmp62:
// %bb.53:
	ldp	x1, x2, [sp, #464]
.Ltmp64:
	add	x0, sp, #552
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp65:
// %bb.54:
	add	x0, sp, #552
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	ldr	x0, [sp, #464]
	cmp	x0, x20
	b.eq	.LBB0_56
// %bb.55:
	bl	_ZdlPv
.LBB0_56:
	ldr	x1, [sp, #168]
	add	x19, sp, #136
	cbz	x1, .LBB0_58
// %bb.57:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_58:
	ldr	x0, [sp, #136]
	add	x8, x19, #16
	str	xzr, [sp, #168]
	cmp	x0, x8
	b.eq	.LBB0_60
// %bb.59:
	bl	_ZdlPv
.LBB0_60:
.Ltmp67:
	adrp	x1, .L.str.6
	add	x1, x1, :lo12:.L.str.6
	add	x0, sp, #136
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Ltmp68:
// %bb.61:
	mov	w8, #30580                      // =0x7774
	add	x9, sp, #432
	ldr	x1, [sp, #136]
	movk	w8, #29807, lsl #16
	mov	w10, #28535                     // =0x6f77
	add	x20, x9, #16
	str	w8, [sp, #448]
	mov	w8, #6                          // =0x6
	strh	w10, [sp, #452]
	stp	x20, x8, [sp, #432]
	strb	wzr, [sp, #454]
.Ltmp70:
	add	x0, sp, #552
	mov	w2, #16                         // =0x10
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEEC1EPKcSt13_Ios_Openmode
.Ltmp71:
// %bb.62:
	ldp	x1, x2, [sp, #432]
.Ltmp73:
	add	x0, sp, #552
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp74:
// %bb.63:
	add	x0, sp, #552
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	ldr	x0, [sp, #432]
	cmp	x0, x20
	b.eq	.LBB0_65
// %bb.64:
	bl	_ZdlPv
.LBB0_65:
	ldr	x1, [sp, #168]
	add	x19, sp, #136
	cbz	x1, .LBB0_67
// %bb.66:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_67:
	ldr	x0, [sp, #136]
	add	x8, x19, #16
	str	xzr, [sp, #168]
	cmp	x0, x8
	b.eq	.LBB0_69
// %bb.68:
	bl	_ZdlPv
.LBB0_69:
.Ltmp76:
	adrp	x1, .L.str.8
	add	x1, x1, :lo12:.L.str.8
	add	x0, sp, #136
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Ltmp77:
// %bb.70:
	add	x8, sp, #400
	ldr	x1, [sp, #136]
	strb	wzr, [sp, #416]
	add	x20, x8, #16
	stp	x20, xzr, [sp, #400]
.Ltmp79:
	add	x0, sp, #552
	mov	w2, #16                         // =0x10
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEEC1EPKcSt13_Ios_Openmode
.Ltmp80:
// %bb.71:
	ldp	x1, x2, [sp, #400]
.Ltmp82:
	add	x0, sp, #552
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp83:
// %bb.72:
	add	x0, sp, #552
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	ldr	x0, [sp, #400]
	cmp	x0, x20
	b.eq	.LBB0_74
// %bb.73:
	bl	_ZdlPv
.LBB0_74:
	ldr	x1, [sp, #168]
	add	x19, sp, #136
	cbz	x1, .LBB0_76
// %bb.75:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_76:
	ldr	x0, [sp, #136]
	add	x8, x19, #16
	str	xzr, [sp, #168]
	cmp	x0, x8
	b.eq	.LBB0_78
// %bb.77:
	bl	_ZdlPv
.LBB0_78:
.Ltmp85:
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp86:
// %bb.79:
.Ltmp88:
	adrp	x1, .L.str.10
	add	x1, x1, :lo12:.L.str.10
	add	x0, sp, #136
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp89:
// %bb.80:
.Ltmp91:
	add	x0, sp, #552
	add	x1, sp, #136
	add	x19, sp, #136
	bl	_ZNSt10filesystem14create_symlinkERKNS_7__cxx114pathES3_
.Ltmp92:
// %bb.81:
	ldr	x1, [sp, #168]
	cbz	x1, .LBB0_83
// %bb.82:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_83:
	ldr	x0, [sp, #136]
	add	x8, sp, #136
	str	xzr, [sp, #168]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_85
// %bb.84:
	bl	_ZdlPv
.LBB0_85:
	ldr	x1, [sp, #584]
	add	x19, sp, #552
	cbz	x1, .LBB0_87
// %bb.86:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_87:
	ldr	x0, [sp, #552]
	add	x8, x19, #16
	str	xzr, [sp, #584]
	cmp	x0, x8
	b.eq	.LBB0_89
// %bb.88:
	bl	_ZdlPv
.LBB0_89:
.Ltmp94:
	adrp	x1, .L.str.11
	add	x1, x1, :lo12:.L.str.11
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp95:
// %bb.90:
.Ltmp97:
	adrp	x1, .L.str.12
	add	x1, x1, :lo12:.L.str.12
	add	x0, sp, #136
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE
.Ltmp98:
// %bb.91:
.Ltmp100:
	add	x0, sp, #552
	add	x1, sp, #136
	add	x19, sp, #136
	bl	_ZNSt10filesystem24create_directory_symlinkERKNS_7__cxx114pathES3_
.Ltmp101:
// %bb.92:
	ldr	x1, [sp, #168]
	cbz	x1, .LBB0_94
// %bb.93:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_94:
	ldr	x0, [sp, #136]
	add	x8, sp, #136
	str	xzr, [sp, #168]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_96
// %bb.95:
	bl	_ZdlPv
.LBB0_96:
	ldr	x1, [sp, #584]
	add	x19, sp, #552
	cbz	x1, .LBB0_98
// %bb.97:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_98:
	ldr	x0, [sp, #552]
	add	x8, x19, #16
	str	xzr, [sp, #584]
	cmp	x0, x8
	b.eq	.LBB0_100
// %bb.99:
	bl	_ZdlPv
.LBB0_100:
.Ltmp103:
	adrp	x1, .L.str.13
	add	x1, x1, :lo12:.L.str.13
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp104:
// %bb.101:
.Ltmp106:
	adrp	x1, .L.str.14
	add	x1, x1, :lo12:.L.str.14
	add	x0, sp, #136
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp107:
// %bb.102:
.Ltmp109:
	add	x0, sp, #552
	add	x1, sp, #136
	add	x19, sp, #136
	bl	_ZNSt10filesystem14create_symlinkERKNS_7__cxx114pathES3_
.Ltmp110:
// %bb.103:
	ldr	x1, [sp, #168]
	cbz	x1, .LBB0_105
// %bb.104:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_105:
	ldr	x0, [sp, #136]
	add	x8, sp, #136
	str	xzr, [sp, #168]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_107
// %bb.106:
	bl	_ZdlPv
.LBB0_107:
	ldr	x1, [sp, #584]
	add	x19, sp, #552
	cbz	x1, .LBB0_109
// %bb.108:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_109:
	ldr	x0, [sp, #552]
	add	x8, x19, #16
	str	xzr, [sp, #584]
	cmp	x0, x8
	b.eq	.LBB0_111
// %bb.110:
	bl	_ZdlPv
.LBB0_111:
.Ltmp112:
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp113:
// %bb.112:
.Ltmp115:
	adrp	x1, .L.str.15
	add	x1, x1, :lo12:.L.str.15
	add	x0, sp, #136
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp116:
// %bb.113:
.Ltmp118:
	add	x0, sp, #552
	add	x1, sp, #136
	add	x19, sp, #136
	bl	_ZNSt10filesystem16create_hard_linkERKNS_7__cxx114pathES3_
.Ltmp119:
// %bb.114:
	ldr	x1, [sp, #168]
	cbz	x1, .LBB0_116
// %bb.115:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_116:
	ldr	x0, [sp, #136]
	add	x8, sp, #136
	str	xzr, [sp, #168]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_118
// %bb.117:
	bl	_ZdlPv
.LBB0_118:
	ldr	x1, [sp, #584]
	add	x19, sp, #552
	cbz	x1, .LBB0_120
// %bb.119:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_120:
	ldr	x0, [sp, #552]
	add	x8, x19, #16
	str	xzr, [sp, #584]
	cmp	x0, x8
	b.eq	.LBB0_122
// %bb.121:
	bl	_ZdlPv
.LBB0_122:
.Ltmp121:
	adrp	x1, .L.str.16
	add	x1, x1, :lo12:.L.str.16
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp122:
// %bb.123:
.Ltmp124:
	add	x0, sp, #552
	mov	w1, wzr
	add	x19, sp, #552
	bl	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE
.Ltmp125:
// %bb.124:
	ldr	x1, [sp, #584]
	cbz	x1, .LBB0_126
// %bb.125:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_126:
	ldr	x0, [sp, #552]
	add	x8, sp, #552
	str	xzr, [sp, #584]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_128
// %bb.127:
	bl	_ZdlPv
.LBB0_128:
	adrp	x0, .L.str.17
	add	x0, x0, :lo12:.L.str.17
	bl	puts
.Ltmp127:
	adrp	x1, .L.str.16
	add	x1, x1, :lo12:.L.str.16
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp128:
// %bb.129:
.Ltmp130:
	add	x0, sp, #552
	mov	w1, #1                          // =0x1
	add	x19, sp, #552
	bl	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE
.Ltmp131:
// %bb.130:
	ldr	x1, [sp, #584]
	cbz	x1, .LBB0_132
// %bb.131:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_132:
	ldr	x0, [sp, #552]
	add	x8, sp, #552
	str	xzr, [sp, #584]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_134
// %bb.133:
	bl	_ZdlPv
.LBB0_134:
.Ltmp133:
	adrp	x1, .L.str.10
	add	x1, x1, :lo12:.L.str.10
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp134:
// %bb.135:
.Ltmp136:
	add	x0, sp, #552
	bl	_ZNSt10filesystem6statusERKNS_7__cxx114pathE
.Ltmp137:
// %bb.136:
.Ltmp139:
	mov	x19, x0
	adrp	x1, .L.str.10
	add	x1, x1, :lo12:.L.str.10
	add	x0, sp, #136
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp140:
// %bb.137:
.Ltmp142:
	add	x0, sp, #136
	bl	_ZNSt10filesystem14symlink_statusERKNS_7__cxx114pathE
.Ltmp143:
// %bb.138:
.Ltmp145:
	mov	x20, x0
	adrp	x1, .L.str.14
	add	x1, x1, :lo12:.L.str.14
	add	x0, sp, #88
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp146:
// %bb.139:
.Ltmp148:
	add	x0, sp, #88
	bl	_ZNSt10filesystem6statusERKNS_7__cxx114pathE
.Ltmp149:
// %bb.140:
.Ltmp151:
	mov	x21, x0
	adrp	x1, .L.str.11
	add	x1, x1, :lo12:.L.str.11
	sub	x0, x29, #48
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp152:
// %bb.141:
.Ltmp154:
	sub	x0, x29, #48
	sub	x22, x29, #48
	bl	_ZNSt10filesystem6statusERKNS_7__cxx114pathE
.Ltmp155:
// %bb.142:
	sxtb	w1, w19
	sxtb	w2, w20
	sxtb	w3, w21
	sxtb	w4, w0
	adrp	x0, .L.str.18
	add	x0, x0, :lo12:.L.str.18
	bl	printf
	ldur	x1, [x29, #-16]
	cbz	x1, .LBB0_144
// %bb.143:
	add	x0, x22, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_144:
	ldur	x0, [x29, #-48]
	sub	x8, x29, #48
	stur	xzr, [x29, #-16]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_146
// %bb.145:
	bl	_ZdlPv
.LBB0_146:
	ldr	x1, [sp, #120]
	add	x19, sp, #88
	cbz	x1, .LBB0_148
// %bb.147:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_148:
	ldr	x0, [sp, #88]
	add	x8, x19, #16
	str	xzr, [sp, #120]
	cmp	x0, x8
	b.eq	.LBB0_150
// %bb.149:
	bl	_ZdlPv
.LBB0_150:
	ldr	x1, [sp, #168]
	add	x19, sp, #136
	cbz	x1, .LBB0_152
// %bb.151:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_152:
	ldr	x0, [sp, #136]
	add	x8, x19, #16
	str	xzr, [sp, #168]
	cmp	x0, x8
	b.eq	.LBB0_154
// %bb.153:
	bl	_ZdlPv
.LBB0_154:
	ldr	x1, [sp, #584]
	add	x19, sp, #552
	cbz	x1, .LBB0_156
// %bb.155:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_156:
	ldr	x0, [sp, #552]
	add	x8, x19, #16
	str	xzr, [sp, #584]
	cmp	x0, x8
	b.eq	.LBB0_158
// %bb.157:
	bl	_ZdlPv
.LBB0_158:
.Ltmp157:
	adrp	x1, .L.str.20
	add	x1, x1, :lo12:.L.str.20
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE
.Ltmp158:
// %bb.159:
.Ltmp160:
	add	x0, sp, #552
	bl	_ZNSt10filesystem9file_sizeERKNS_7__cxx114pathE
.Ltmp161:
// %bb.160:
.Ltmp163:
	mov	x19, x0
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	add	x0, sp, #136
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp164:
// %bb.161:
.Ltmp166:
	add	x0, sp, #136
	bl	_ZNSt10filesystem15hard_link_countERKNS_7__cxx114pathE
.Ltmp167:
// %bb.162:
.Ltmp169:
	mov	x20, x0
	adrp	x1, .L.str.8
	add	x1, x1, :lo12:.L.str.8
	add	x0, sp, #88
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Ltmp170:
// %bb.163:
.Ltmp172:
	add	x0, sp, #88
	bl	_ZNSt10filesystem8is_emptyERKNS_7__cxx114pathE
.Ltmp173:
// %bb.164:
.Ltmp175:
	mov	w21, w0
	adrp	x1, .L.str.21
	add	x1, x1, :lo12:.L.str.21
	sub	x0, x29, #48
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE
.Ltmp176:
// %bb.165:
.Ltmp178:
	sub	x0, x29, #48
	bl	_ZNSt10filesystem8is_emptyERKNS_7__cxx114pathE
.Ltmp179:
// %bb.166:
.Ltmp181:
	mov	w22, w0
	adrp	x1, .L.str.11
	add	x1, x1, :lo12:.L.str.11
	sub	x0, x29, #88
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp182:
// %bb.167:
.Ltmp184:
	sub	x0, x29, #88
	sub	x23, x29, #88
	bl	_ZNSt10filesystem8is_emptyERKNS_7__cxx114pathE
.Ltmp185:
// %bb.168:
	adrp	x8, .L.str.19
	add	x8, x8, :lo12:.L.str.19
	and	w3, w21, #0x1
	and	w4, w22, #0x1
	and	w5, w0, #0x1
	mov	x0, x8
	mov	x1, x19
	mov	x2, x20
	bl	printf
	ldur	x1, [x29, #-56]
	cbz	x1, .LBB0_170
// %bb.169:
	add	x0, x23, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_170:
	ldur	x0, [x29, #-88]
	sub	x8, x29, #88
	stur	xzr, [x29, #-56]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_172
// %bb.171:
	bl	_ZdlPv
.LBB0_172:
	ldur	x1, [x29, #-16]
	sub	x19, x29, #48
	cbz	x1, .LBB0_174
// %bb.173:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_174:
	ldur	x0, [x29, #-48]
	add	x8, x19, #16
	stur	xzr, [x29, #-16]
	cmp	x0, x8
	b.eq	.LBB0_176
// %bb.175:
	bl	_ZdlPv
.LBB0_176:
	ldr	x1, [sp, #120]
	add	x19, sp, #88
	cbz	x1, .LBB0_178
// %bb.177:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_178:
	ldr	x0, [sp, #88]
	add	x8, x19, #16
	str	xzr, [sp, #120]
	cmp	x0, x8
	b.eq	.LBB0_180
// %bb.179:
	bl	_ZdlPv
.LBB0_180:
	ldr	x1, [sp, #168]
	add	x19, sp, #136
	cbz	x1, .LBB0_182
// %bb.181:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_182:
	ldr	x0, [sp, #136]
	add	x8, x19, #16
	str	xzr, [sp, #168]
	cmp	x0, x8
	b.eq	.LBB0_184
// %bb.183:
	bl	_ZdlPv
.LBB0_184:
	ldr	x1, [sp, #584]
	add	x19, sp, #552
	cbz	x1, .LBB0_186
// %bb.185:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_186:
	ldr	x0, [sp, #552]
	add	x8, x19, #16
	str	xzr, [sp, #584]
	cmp	x0, x8
	b.eq	.LBB0_188
// %bb.187:
	bl	_ZdlPv
.LBB0_188:
.Ltmp187:
	adrp	x1, .L.str.12
	add	x1, x1, :lo12:.L.str.12
	add	x0, sp, #136
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE
.Ltmp188:
// %bb.189:
.Ltmp190:
	add	x8, sp, #552
	add	x0, sp, #136
	bl	_ZNSt10filesystem12read_symlinkERKNS_7__cxx114pathE
.Ltmp191:
// %bb.190:
.Ltmp193:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	add	x1, sp, #552
	bl	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Ltmp194:
// %bb.191:
.Ltmp196:
	mov	x19, x0
	adrp	x1, .L.str.10
	add	x1, x1, :lo12:.L.str.10
	add	x0, sp, #88
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp197:
// %bb.192:
.Ltmp199:
	adrp	x1, .L.str.15
	add	x1, x1, :lo12:.L.str.15
	sub	x0, x29, #48
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp200:
// %bb.193:
.Ltmp202:
	add	x0, sp, #88
	sub	x1, x29, #48
	bl	_ZNSt10filesystem10equivalentERKNS_7__cxx114pathES3_
.Ltmp203:
// %bb.194:
.Ltmp204:
	and	w1, w0, #0x1
	mov	x0, x19
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp205:
// %bb.195:
.Ltmp207:
	mov	x19, x0
	adrp	x1, .L.str.11
	add	x1, x1, :lo12:.L.str.11
	sub	x0, x29, #88
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp208:
// %bb.196:
.Ltmp210:
	adrp	x1, .L.str.22
	add	x1, x1, :lo12:.L.str.22
	sub	x0, x29, #128
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE
.Ltmp211:
// %bb.197:
.Ltmp213:
	sub	x0, x29, #88
	sub	x1, x29, #128
	bl	_ZNSt10filesystem10equivalentERKNS_7__cxx114pathES3_
.Ltmp214:
// %bb.198:
.Ltmp215:
	and	w1, w0, #0x1
	mov	x0, x19
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp216:
// %bb.199:
.Ltmp218:
	mov	x19, x0
	adrp	x1, .L.str.11
	add	x1, x1, :lo12:.L.str.11
	sub	x0, x29, #184
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp219:
// %bb.200:
.Ltmp221:
	adrp	x1, .L.str.23
	add	x1, x1, :lo12:.L.str.23
	sub	x0, x29, #224
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp222:
// %bb.201:
	sub	x0, x29, #184
	sub	x1, x29, #224
	add	x2, sp, #496
	bl	_ZNSt10filesystem10equivalentERKNS_7__cxx114pathES3_RSt10error_code
.Ltmp224:
	and	w1, w0, #0x1
	mov	x0, x19
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp225:
// %bb.202:
	ldr	w1, [sp, #496]
.Ltmp226:
	bl	_ZNSolsEi
.Ltmp227:
// %bb.203:
.Ltmp228:
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp229:
// %bb.204:
	ldur	x1, [x29, #-192]
	sub	x19, x29, #224
	cbz	x1, .LBB0_206
// %bb.205:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_206:
	ldur	x0, [x29, #-224]
	add	x8, x19, #16
	stur	xzr, [x29, #-192]
	cmp	x0, x8
	b.eq	.LBB0_208
// %bb.207:
	bl	_ZdlPv
.LBB0_208:
	ldur	x1, [x29, #-152]
	sub	x19, x29, #184
	cbz	x1, .LBB0_210
// %bb.209:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_210:
	ldur	x0, [x29, #-184]
	add	x8, x19, #16
	stur	xzr, [x29, #-152]
	cmp	x0, x8
	b.eq	.LBB0_212
// %bb.211:
	bl	_ZdlPv
.LBB0_212:
	ldur	x1, [x29, #-96]
	sub	x19, x29, #128
	cbz	x1, .LBB0_214
// %bb.213:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_214:
	ldur	x0, [x29, #-128]
	add	x8, x19, #16
	stur	xzr, [x29, #-96]
	cmp	x0, x8
	b.eq	.LBB0_216
// %bb.215:
	bl	_ZdlPv
.LBB0_216:
	ldur	x1, [x29, #-56]
	sub	x19, x29, #88
	cbz	x1, .LBB0_218
// %bb.217:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_218:
	ldur	x0, [x29, #-88]
	add	x8, x19, #16
	stur	xzr, [x29, #-56]
	cmp	x0, x8
	b.eq	.LBB0_220
// %bb.219:
	bl	_ZdlPv
.LBB0_220:
	ldur	x1, [x29, #-16]
	sub	x19, x29, #48
	cbz	x1, .LBB0_222
// %bb.221:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_222:
	ldur	x0, [x29, #-48]
	add	x8, x19, #16
	stur	xzr, [x29, #-16]
	cmp	x0, x8
	b.eq	.LBB0_224
// %bb.223:
	bl	_ZdlPv
.LBB0_224:
	ldr	x1, [sp, #120]
	add	x19, sp, #88
	cbz	x1, .LBB0_226
// %bb.225:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_226:
	ldr	x0, [sp, #88]
	add	x8, x19, #16
	str	xzr, [sp, #120]
	cmp	x0, x8
	b.eq	.LBB0_228
// %bb.227:
	bl	_ZdlPv
.LBB0_228:
	ldr	x1, [sp, #584]
	add	x19, sp, #552
	cbz	x1, .LBB0_230
// %bb.229:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_230:
	ldr	x0, [sp, #552]
	add	x8, x19, #16
	str	xzr, [sp, #584]
	cmp	x0, x8
	b.eq	.LBB0_232
// %bb.231:
	bl	_ZdlPv
.LBB0_232:
	ldr	x1, [sp, #168]
	add	x19, sp, #136
	cbz	x1, .LBB0_234
// %bb.233:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_234:
	ldr	x0, [sp, #136]
	add	x8, x19, #16
	str	xzr, [sp, #168]
	cmp	x0, x8
	b.eq	.LBB0_236
// %bb.235:
	bl	_ZdlPv
.LBB0_236:
.Ltmp231:
	adrp	x1, .L.str.24
	add	x1, x1, :lo12:.L.str.24
	add	x0, sp, #136
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE
.Ltmp232:
// %bb.237:
.Ltmp234:
	add	x8, sp, #552
	add	x0, sp, #136
	bl	_ZNSt10filesystem9canonicalERKNS_7__cxx114pathE
.Ltmp235:
// %bb.238:
.Ltmp237:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	add	x1, sp, #552
	bl	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Ltmp238:
// %bb.239:
.Ltmp240:
	mov	x19, x0
	adrp	x1, .L.str.25
	add	x1, x1, :lo12:.L.str.25
	sub	x0, x29, #48
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE
.Ltmp241:
// %bb.240:
.Ltmp243:
	add	x8, sp, #88
	sub	x0, x29, #48
	bl	_ZNSt10filesystem16weakly_canonicalERKNS_7__cxx114pathE
.Ltmp244:
// %bb.241:
.Ltmp246:
	add	x1, sp, #88
	mov	x0, x19
	bl	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Ltmp247:
// %bb.242:
.Ltmp249:
	mov	x19, x0
	adrp	x1, .L.str.20
	add	x1, x1, :lo12:.L.str.20
	sub	x0, x29, #128
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE
.Ltmp250:
// %bb.243:
.Ltmp252:
	adrp	x1, .L.str.26
	add	x1, x1, :lo12:.L.str.26
	sub	x0, x29, #184
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE
.Ltmp253:
// %bb.244:
.Ltmp255:
	sub	x8, x29, #88
	sub	x0, x29, #128
	sub	x1, x29, #184
	bl	_ZNSt10filesystem8relativeERKNS_7__cxx114pathES3_
.Ltmp256:
// %bb.245:
.Ltmp258:
	sub	x1, x29, #88
	mov	x0, x19
	bl	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Ltmp259:
// %bb.246:
.Ltmp261:
	mov	x19, x0
	adrp	x1, .L.str.11
	add	x1, x1, :lo12:.L.str.11
	add	x0, sp, #1112
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp262:
// %bb.247:
.Ltmp264:
	adrp	x1, .L.str.21
	add	x1, x1, :lo12:.L.str.21
	add	x0, sp, #1072
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE
.Ltmp265:
// %bb.248:
.Ltmp267:
	sub	x8, x29, #224
	add	x0, sp, #1112
	add	x1, sp, #1072
	bl	_ZNSt10filesystem9proximateERKNS_7__cxx114pathES3_
.Ltmp268:
// %bb.249:
.Ltmp270:
	sub	x1, x29, #224
	mov	x0, x19
	bl	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Ltmp271:
// %bb.250:
.Ltmp272:
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp273:
// %bb.251:
	ldur	x1, [x29, #-192]
	sub	x19, x29, #224
	cbz	x1, .LBB0_253
// %bb.252:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_253:
	ldur	x0, [x29, #-224]
	add	x8, x19, #16
	stur	xzr, [x29, #-192]
	cmp	x0, x8
	b.eq	.LBB0_255
// %bb.254:
	bl	_ZdlPv
.LBB0_255:
	ldr	x1, [sp, #1104]
	add	x19, sp, #1072
	cbz	x1, .LBB0_257
// %bb.256:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_257:
	ldr	x0, [sp, #1072]
	add	x8, x19, #16
	str	xzr, [sp, #1104]
	cmp	x0, x8
	b.eq	.LBB0_259
// %bb.258:
	bl	_ZdlPv
.LBB0_259:
	ldr	x1, [sp, #1144]
	add	x19, sp, #1112
	cbz	x1, .LBB0_261
// %bb.260:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_261:
	ldr	x0, [sp, #1112]
	add	x8, x19, #16
	str	xzr, [sp, #1144]
	cmp	x0, x8
	b.eq	.LBB0_263
// %bb.262:
	bl	_ZdlPv
.LBB0_263:
	ldur	x1, [x29, #-56]
	sub	x19, x29, #88
	cbz	x1, .LBB0_265
// %bb.264:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_265:
	ldur	x0, [x29, #-88]
	add	x8, x19, #16
	stur	xzr, [x29, #-56]
	cmp	x0, x8
	b.eq	.LBB0_267
// %bb.266:
	bl	_ZdlPv
.LBB0_267:
	ldur	x1, [x29, #-152]
	sub	x19, x29, #184
	cbz	x1, .LBB0_269
// %bb.268:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_269:
	ldur	x0, [x29, #-184]
	add	x8, x19, #16
	stur	xzr, [x29, #-152]
	cmp	x0, x8
	b.eq	.LBB0_271
// %bb.270:
	bl	_ZdlPv
.LBB0_271:
	ldur	x1, [x29, #-96]
	sub	x19, x29, #128
	cbz	x1, .LBB0_273
// %bb.272:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_273:
	ldur	x0, [x29, #-128]
	add	x8, x19, #16
	stur	xzr, [x29, #-96]
	cmp	x0, x8
	b.eq	.LBB0_275
// %bb.274:
	bl	_ZdlPv
.LBB0_275:
	ldr	x1, [sp, #120]
	add	x19, sp, #88
	cbz	x1, .LBB0_277
// %bb.276:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_277:
	ldr	x0, [sp, #88]
	add	x8, x19, #16
	str	xzr, [sp, #120]
	cmp	x0, x8
	b.eq	.LBB0_279
// %bb.278:
	bl	_ZdlPv
.LBB0_279:
	ldur	x1, [x29, #-16]
	sub	x19, x29, #48
	cbz	x1, .LBB0_281
// %bb.280:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_281:
	ldur	x0, [x29, #-48]
	add	x8, x19, #16
	stur	xzr, [x29, #-16]
	cmp	x0, x8
	b.eq	.LBB0_283
// %bb.282:
	bl	_ZdlPv
.LBB0_283:
	ldr	x1, [sp, #584]
	add	x19, sp, #552
	cbz	x1, .LBB0_285
// %bb.284:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_285:
	ldr	x0, [sp, #552]
	add	x8, x19, #16
	str	xzr, [sp, #584]
	cmp	x0, x8
	b.eq	.LBB0_287
// %bb.286:
	bl	_ZdlPv
.LBB0_287:
	ldr	x1, [sp, #168]
	add	x19, sp, #136
	cbz	x1, .LBB0_289
// %bb.288:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_289:
	ldr	x0, [sp, #136]
	add	x8, x19, #16
	str	xzr, [sp, #168]
	cmp	x0, x8
	b.eq	.LBB0_291
// %bb.290:
	bl	_ZdlPv
.LBB0_291:
.Ltmp275:
	adrp	x1, .L.str.11
	add	x1, x1, :lo12:.L.str.11
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp276:
// %bb.292:
	add	x0, sp, #552
	add	x1, sp, #496
	bl	_ZNSt10filesystem9file_sizeERKNS_7__cxx114pathERSt10error_code
	ldr	w19, [sp, #496]
	cbz	w19, .LBB0_296
// %bb.293:
	ldr	x0, [sp, #504]
	ldr	x8, [x0]
	ldr	x9, [x8, #32]
.Ltmp278:
	add	x8, sp, #136
	mov	w1, w19
	add	x20, sp, #136
	blr	x9
.Ltmp279:
// %bb.294:
	ldr	x3, [sp, #136]
	adrp	x0, .L.str.62
	add	x0, x0, :lo12:.L.str.62
	adrp	x1, .L.str.27
	add	x1, x1, :lo12:.L.str.27
	mov	w2, w19
	bl	printf
	ldr	x0, [sp, #136]
	add	x8, x20, #16
	cmp	x0, x8
	b.eq	.LBB0_297
// %bb.295:
	bl	_ZdlPv
	b	.LBB0_297
.LBB0_296:
	adrp	x0, .L.str.62
	add	x0, x0, :lo12:.L.str.62
	adrp	x1, .L.str.27
	add	x1, x1, :lo12:.L.str.27
	adrp	x3, .L.str.63
	add	x3, x3, :lo12:.L.str.63
	mov	w2, wzr
	bl	printf
.LBB0_297:
	ldr	x1, [sp, #584]
	add	x19, sp, #552
	cbz	x1, .LBB0_299
// %bb.298:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_299:
	ldr	x0, [sp, #552]
	add	x8, x19, #16
	str	xzr, [sp, #584]
	cmp	x0, x8
	b.eq	.LBB0_301
// %bb.300:
	bl	_ZdlPv
.LBB0_301:
.Ltmp281:
	adrp	x1, .L.str.23
	add	x1, x1, :lo12:.L.str.23
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp282:
// %bb.302:
	add	x0, sp, #552
	add	x1, sp, #496
	bl	_ZNSt10filesystem9file_sizeERKNS_7__cxx114pathERSt10error_code
	ldr	w19, [sp, #496]
	cbz	w19, .LBB0_306
// %bb.303:
	ldr	x0, [sp, #504]
	ldr	x8, [x0]
	ldr	x9, [x8, #32]
.Ltmp284:
	add	x8, sp, #136
	mov	w1, w19
	add	x20, sp, #136
	blr	x9
.Ltmp285:
// %bb.304:
	ldr	x3, [sp, #136]
	adrp	x0, .L.str.62
	add	x0, x0, :lo12:.L.str.62
	adrp	x1, .L.str.28
	add	x1, x1, :lo12:.L.str.28
	mov	w2, w19
	bl	printf
	ldr	x0, [sp, #136]
	add	x8, x20, #16
	cmp	x0, x8
	b.eq	.LBB0_307
// %bb.305:
	bl	_ZdlPv
	b	.LBB0_307
.LBB0_306:
	adrp	x0, .L.str.62
	add	x0, x0, :lo12:.L.str.62
	adrp	x1, .L.str.28
	add	x1, x1, :lo12:.L.str.28
	adrp	x3, .L.str.63
	add	x3, x3, :lo12:.L.str.63
	mov	w2, wzr
	bl	printf
.LBB0_307:
	ldr	x1, [sp, #584]
	add	x19, sp, #552
	cbz	x1, .LBB0_309
// %bb.308:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_309:
	ldr	x0, [sp, #552]
	add	x8, x19, #16
	str	xzr, [sp, #584]
	cmp	x0, x8
	b.eq	.LBB0_311
// %bb.310:
	bl	_ZdlPv
.LBB0_311:
.Ltmp287:
	adrp	x1, .L.str.29
	add	x1, x1, :lo12:.L.str.29
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Ltmp288:
// %bb.312:
.Ltmp290:
	add	x0, sp, #552
	add	x1, sp, #496
	bl	_ZNSt10filesystem18create_directoriesERKNS_7__cxx114pathERSt10error_code
.Ltmp291:
// %bb.313:
	ldr	w19, [sp, #496]
	cbz	w19, .LBB0_317
// %bb.314:
	ldr	x0, [sp, #504]
	ldr	x8, [x0]
	ldr	x9, [x8, #32]
.Ltmp292:
	add	x8, sp, #136
	mov	w1, w19
	add	x20, sp, #136
	blr	x9
.Ltmp293:
// %bb.315:
	ldr	x3, [sp, #136]
	adrp	x0, .L.str.62
	add	x0, x0, :lo12:.L.str.62
	adrp	x1, .L.str.30
	add	x1, x1, :lo12:.L.str.30
	mov	w2, w19
	bl	printf
	ldr	x0, [sp, #136]
	add	x8, x20, #16
	cmp	x0, x8
	b.eq	.LBB0_318
// %bb.316:
	bl	_ZdlPv
	b	.LBB0_318
.LBB0_317:
	adrp	x0, .L.str.62
	add	x0, x0, :lo12:.L.str.62
	adrp	x1, .L.str.30
	add	x1, x1, :lo12:.L.str.30
	adrp	x3, .L.str.63
	add	x3, x3, :lo12:.L.str.63
	mov	w2, wzr
	bl	printf
.LBB0_318:
	ldr	x1, [sp, #584]
	add	x19, sp, #552
	cbz	x1, .LBB0_320
// %bb.319:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_320:
	ldr	x0, [sp, #552]
	add	x8, x19, #16
	str	xzr, [sp, #584]
	cmp	x0, x8
	b.eq	.LBB0_322
// %bb.321:
	bl	_ZdlPv
.LBB0_322:
.Ltmp295:
	adrp	x1, .L.str.11
	add	x1, x1, :lo12:.L.str.11
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp296:
// %bb.323:
	add	x0, sp, #552
	add	x1, sp, #496
	bl	_ZNSt10filesystem6removeERKNS_7__cxx114pathERSt10error_code
	ldr	w19, [sp, #496]
	cbz	w19, .LBB0_327
// %bb.324:
	ldr	x0, [sp, #504]
	ldr	x8, [x0]
	ldr	x9, [x8, #32]
.Ltmp298:
	add	x8, sp, #136
	mov	w1, w19
	add	x20, sp, #136
	blr	x9
.Ltmp299:
// %bb.325:
	ldr	x3, [sp, #136]
	adrp	x0, .L.str.62
	add	x0, x0, :lo12:.L.str.62
	adrp	x1, .L.str.31
	add	x1, x1, :lo12:.L.str.31
	mov	w2, w19
	bl	printf
	ldr	x0, [sp, #136]
	add	x8, x20, #16
	cmp	x0, x8
	b.eq	.LBB0_328
// %bb.326:
	bl	_ZdlPv
	b	.LBB0_328
.LBB0_327:
	adrp	x0, .L.str.62
	add	x0, x0, :lo12:.L.str.62
	adrp	x1, .L.str.31
	add	x1, x1, :lo12:.L.str.31
	adrp	x3, .L.str.63
	add	x3, x3, :lo12:.L.str.63
	mov	w2, wzr
	bl	printf
.LBB0_328:
	ldr	x1, [sp, #584]
	add	x19, sp, #552
	cbz	x1, .LBB0_330
// %bb.329:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_330:
	ldr	x0, [sp, #552]
	add	x8, x19, #16
	str	xzr, [sp, #584]
	cmp	x0, x8
	b.eq	.LBB0_332
// %bb.331:
	bl	_ZdlPv
.LBB0_332:
.Ltmp301:
	adrp	x1, .L.str.23
	add	x1, x1, :lo12:.L.str.23
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp302:
// %bb.333:
	add	x0, sp, #552
	add	x1, sp, #496
	bl	_ZNSt10filesystem6removeERKNS_7__cxx114pathERSt10error_code
.Ltmp304:
	adrp	x8, _ZSt4cout
	add	x8, x8, :lo12:_ZSt4cout
	and	w1, w0, #0x1
	mov	x0, x8
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp305:
// %bb.334:
.Ltmp307:
	mov	x19, x0
	adrp	x1, .L.str.14
	add	x1, x1, :lo12:.L.str.14
	add	x0, sp, #136
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp308:
// %bb.335:
.Ltmp310:
	add	x0, sp, #136
	bl	_ZNSt10filesystem6removeERKNS_7__cxx114pathE
.Ltmp311:
// %bb.336:
.Ltmp312:
	and	w1, w0, #0x1
	mov	x0, x19
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp313:
// %bb.337:
.Ltmp314:
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp315:
// %bb.338:
	ldr	x1, [sp, #168]
	add	x19, sp, #136
	cbz	x1, .LBB0_340
// %bb.339:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_340:
	ldr	x0, [sp, #136]
	add	x8, x19, #16
	str	xzr, [sp, #168]
	cmp	x0, x8
	b.eq	.LBB0_342
// %bb.341:
	bl	_ZdlPv
.LBB0_342:
	ldr	x1, [sp, #584]
	add	x19, sp, #552
	cbz	x1, .LBB0_344
// %bb.343:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_344:
	ldr	x0, [sp, #552]
	add	x8, x19, #16
	str	xzr, [sp, #584]
	cmp	x0, x8
	b.eq	.LBB0_346
// %bb.345:
	bl	_ZdlPv
.LBB0_346:
.Ltmp317:
	adrp	x1, .L.str.23
	add	x1, x1, :lo12:.L.str.23
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp318:
// %bb.347:
.Ltmp320:
	add	x0, sp, #384
	add	x1, sp, #552
	add	x3, sp, #496
	mov	w2, wzr
	bl	_ZNSt10filesystem7__cxx1118directory_iteratorC2ERKNS0_4pathENS_17directory_optionsEPSt10error_code
.Ltmp321:
// %bb.348:
	ldr	w19, [sp, #496]
	cbz	w19, .LBB0_352
// %bb.349:
	ldr	x0, [sp, #504]
	ldr	x8, [x0]
	ldr	x9, [x8, #32]
.Ltmp323:
	add	x8, sp, #136
	mov	w1, w19
	add	x20, sp, #136
	blr	x9
.Ltmp324:
// %bb.350:
	ldr	x3, [sp, #136]
	adrp	x0, .L.str.62
	add	x0, x0, :lo12:.L.str.62
	adrp	x1, .L.str.32
	add	x1, x1, :lo12:.L.str.32
	mov	w2, w19
	bl	printf
	ldr	x0, [sp, #136]
	add	x8, x20, #16
	cmp	x0, x8
	b.eq	.LBB0_353
// %bb.351:
	bl	_ZdlPv
	b	.LBB0_353
.LBB0_352:
	adrp	x0, .L.str.62
	add	x0, x0, :lo12:.L.str.62
	adrp	x1, .L.str.32
	add	x1, x1, :lo12:.L.str.32
	adrp	x3, .L.str.63
	add	x3, x3, :lo12:.L.str.63
	mov	w2, wzr
	bl	printf
.LBB0_353:
	ldr	x19, [sp, #392]
	adrp	x25, __libc_single_threaded
	cbz	x19, .LBB0_358
// %bb.354:
	add	x8, x19, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB0_356
// %bb.355:
	ldr	x8, [x19]
	str	xzr, [x19, #8]
	mov	x0, x19
	ldr	x8, [x8, #16]
	blr	x8
	ldr	x8, [x19]
	mov	x0, x19
	ldr	x8, [x8, #24]
	blr	x8
	b	.LBB0_358
.LBB0_356:
	ldrb	w8, [x25, :lo12:__libc_single_threaded]
	cbz	w8, .LBB0_879
// %bb.357:
	sub	w8, w0, #1
	str	w8, [x19, #8]
	cmp	w0, #1
	b.eq	.LBB0_880
.LBB0_358:
	ldr	x1, [sp, #584]
	add	x19, sp, #552
	cbz	x1, .LBB0_360
// %bb.359:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_360:
	ldr	x0, [sp, #552]
	add	x8, x19, #16
	str	xzr, [sp, #584]
	cmp	x0, x8
	b.eq	.LBB0_362
// %bb.361:
	bl	_ZdlPv
.LBB0_362:
.Ltmp326:
	adrp	x1, .L.str.11
	add	x1, x1, :lo12:.L.str.11
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp327:
// %bb.363:
.Ltmp329:
	add	x8, sp, #344
	add	x0, sp, #552
	add	x1, sp, #496
	bl	_ZNSt10filesystem12read_symlinkERKNS_7__cxx114pathERSt10error_code
.Ltmp330:
// %bb.364:
	ldr	w19, [sp, #496]
	cbz	w19, .LBB0_368
// %bb.365:
	ldr	x0, [sp, #504]
	ldr	x8, [x0]
	ldr	x9, [x8, #32]
.Ltmp332:
	add	x8, sp, #136
	mov	w1, w19
	add	x20, sp, #136
	blr	x9
.Ltmp333:
// %bb.366:
	ldr	x3, [sp, #136]
	adrp	x0, .L.str.62
	add	x0, x0, :lo12:.L.str.62
	adrp	x1, .L.str.33
	add	x1, x1, :lo12:.L.str.33
	mov	w2, w19
	bl	printf
	ldr	x0, [sp, #136]
	add	x8, x20, #16
	cmp	x0, x8
	b.eq	.LBB0_369
// %bb.367:
	bl	_ZdlPv
	b	.LBB0_369
.LBB0_368:
	adrp	x0, .L.str.62
	add	x0, x0, :lo12:.L.str.62
	adrp	x1, .L.str.33
	add	x1, x1, :lo12:.L.str.33
	adrp	x3, .L.str.63
	add	x3, x3, :lo12:.L.str.63
	mov	w2, wzr
	bl	printf
.LBB0_369:
	ldr	x1, [sp, #376]
	add	x19, sp, #344
	cbz	x1, .LBB0_371
// %bb.370:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_371:
	ldr	x0, [sp, #344]
	add	x8, x19, #16
	str	xzr, [sp, #376]
	cmp	x0, x8
	b.eq	.LBB0_373
// %bb.372:
	bl	_ZdlPv
.LBB0_373:
	ldr	x1, [sp, #584]
	add	x19, sp, #552
	cbz	x1, .LBB0_375
// %bb.374:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_375:
	ldr	x0, [sp, #552]
	add	x8, x19, #16
	str	xzr, [sp, #584]
	cmp	x0, x8
	b.eq	.LBB0_377
// %bb.376:
	bl	_ZdlPv
.LBB0_377:
.Ltmp335:
	adrp	x1, .L.str.23
	add	x1, x1, :lo12:.L.str.23
	add	x0, sp, #1072
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp336:
// %bb.378:
.Ltmp338:
	adrp	x1, .L.str.66
	add	x1, x1, :lo12:.L.str.66
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE
.Ltmp339:
// %bb.379:
.Ltmp341:
	add	x0, sp, #1072
	add	x1, sp, #552
	add	x19, sp, #552
	bl	_ZNSt10filesystem6renameERKNS_7__cxx114pathES3_
.Ltmp342:
// %bb.380:
	ldr	x1, [sp, #584]
	cbz	x1, .LBB0_382
// %bb.381:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_382:
	ldr	x0, [sp, #552]
	add	x8, sp, #552
	str	xzr, [sp, #584]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_384
// %bb.383:
	bl	_ZdlPv
.LBB0_384:
	ldr	x1, [sp, #1104]
	add	x19, sp, #1072
	cbz	x1, .LBB0_386
// %bb.385:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_386:
	ldr	x0, [sp, #1072]
	add	x8, x19, #16
	str	xzr, [sp, #1104]
	cmp	x0, x8
	b.eq	.LBB0_388
// %bb.387:
	bl	_ZdlPv
.LBB0_388:
	adrp	x0, .L.str.64
	add	x0, x0, :lo12:.L.str.64
	bl	puts
.LBB0_389:
.Ltmp346:
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	add	x0, sp, #1112
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp347:
// %bb.390:
.Ltmp349:
	adrp	x1, .L.str.6
	add	x1, x1, :lo12:.L.str.6
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Ltmp350:
// %bb.391:
.Ltmp352:
	add	x0, sp, #1112
	add	x1, sp, #552
	mov	w2, wzr
	add	x19, sp, #552
	bl	_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE
.Ltmp353:
// %bb.392:
	ldr	x1, [sp, #584]
	cbz	x1, .LBB0_394
// %bb.393:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_394:
	ldr	x0, [sp, #552]
	add	x8, sp, #552
	str	xzr, [sp, #584]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_396
// %bb.395:
	bl	_ZdlPv
.LBB0_396:
	ldr	x1, [sp, #1144]
	add	x19, sp, #1112
	cbz	x1, .LBB0_398
// %bb.397:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_398:
	ldr	x0, [sp, #1112]
	add	x8, x19, #16
	str	xzr, [sp, #1144]
	cmp	x0, x8
	b.eq	.LBB0_400
// %bb.399:
	bl	_ZdlPv
.LBB0_400:
	adrp	x0, .L.str.64
	add	x0, x0, :lo12:.L.str.64
	bl	puts
.LBB0_401:
.Ltmp357:
	adrp	x1, .L.str.67
	add	x1, x1, :lo12:.L.str.67
	sub	x0, x29, #224
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp358:
// %bb.402:
.Ltmp360:
	sub	x0, x29, #224
	sub	x19, x29, #224
	bl	_ZNSt10filesystem16create_directoryERKNS_7__cxx114pathE
.Ltmp361:
// %bb.403:
	ldur	x1, [x29, #-192]
	cbz	x1, .LBB0_405
// %bb.404:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_405:
	ldur	x0, [x29, #-224]
	sub	x8, x29, #224
	stur	xzr, [x29, #-192]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_407
// %bb.406:
	bl	_ZdlPv
.LBB0_407:
	adrp	x0, .L.str.64
	add	x0, x0, :lo12:.L.str.64
	bl	puts
.LBB0_408:
.Ltmp365:
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	sub	x0, x29, #184
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp366:
// %bb.409:
.Ltmp368:
	sub	x0, x29, #144
	sub	x1, x29, #184
	mov	w2, wzr
	mov	x3, xzr
	bl	_ZNSt10filesystem7__cxx1118directory_iteratorC2ERKNS0_4pathENS_17directory_optionsEPSt10error_code
.Ltmp369:
// %bb.410:
	ldur	x19, [x29, #-136]
	cbz	x19, .LBB0_415
// %bb.411:
	add	x8, x19, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB0_413
// %bb.412:
	ldr	x8, [x19]
	str	xzr, [x19, #8]
	mov	x0, x19
	ldr	x8, [x8, #16]
	blr	x8
	ldr	x8, [x19]
	mov	x0, x19
	ldr	x8, [x8, #24]
	blr	x8
	b	.LBB0_415
.LBB0_413:
	ldrb	w8, [x25, :lo12:__libc_single_threaded]
	cbz	w8, .LBB0_881
// %bb.414:
	sub	w8, w0, #1
	str	w8, [x19, #8]
	cmp	w0, #1
	b.eq	.LBB0_882
.LBB0_415:
	ldur	x1, [x29, #-152]
	sub	x19, x29, #184
	cbz	x1, .LBB0_417
// %bb.416:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_417:
	ldur	x0, [x29, #-184]
	add	x8, x19, #16
	stur	xzr, [x29, #-152]
	cmp	x0, x8
	b.eq	.LBB0_419
// %bb.418:
	bl	_ZdlPv
.LBB0_419:
	adrp	x0, .L.str.64
	add	x0, x0, :lo12:.L.str.64
	bl	puts
.LBB0_420:
.Ltmp373:
	adrp	x1, .L.str.23
	add	x1, x1, :lo12:.L.str.23
	sub	x0, x29, #128
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp374:
// %bb.421:
.Ltmp376:
	sub	x8, x29, #88
	sub	x0, x29, #128
	sub	x19, x29, #88
	bl	_ZNSt10filesystem9canonicalERKNS_7__cxx114pathE
.Ltmp377:
// %bb.422:
	ldur	x1, [x29, #-56]
	cbz	x1, .LBB0_424
// %bb.423:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_424:
	ldur	x0, [x29, #-88]
	sub	x8, x29, #88
	stur	xzr, [x29, #-56]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_426
// %bb.425:
	bl	_ZdlPv
.LBB0_426:
	ldur	x1, [x29, #-96]
	sub	x19, x29, #128
	cbz	x1, .LBB0_428
// %bb.427:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_428:
	ldur	x0, [x29, #-128]
	add	x8, x19, #16
	stur	xzr, [x29, #-96]
	cmp	x0, x8
	b.eq	.LBB0_430
// %bb.429:
	bl	_ZdlPv
.LBB0_430:
	adrp	x0, .L.str.64
	add	x0, x0, :lo12:.L.str.64
	bl	puts
.LBB0_431:
.Ltmp381:
	adrp	x1, .L.str.11
	add	x1, x1, :lo12:.L.str.11
	sub	x0, x29, #48
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp382:
// %bb.432:
.Ltmp384:
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp385:
// %bb.433:
.Ltmp387:
	sub	x0, x29, #48
	add	x1, sp, #552
	mov	w2, wzr
	add	x19, sp, #552
	bl	_ZNSt10filesystem4copyERKNS_7__cxx114pathES3_NS_12copy_optionsE
.Ltmp388:
// %bb.434:
	ldr	x1, [sp, #584]
	cbz	x1, .LBB0_436
// %bb.435:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_436:
	ldr	x0, [sp, #552]
	add	x8, sp, #552
	str	xzr, [sp, #584]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_438
// %bb.437:
	bl	_ZdlPv
.LBB0_438:
	ldur	x1, [x29, #-16]
	sub	x19, x29, #48
	cbz	x1, .LBB0_440
// %bb.439:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_440:
	ldur	x0, [x29, #-48]
	add	x8, x19, #16
	stur	xzr, [x29, #-16]
	cmp	x0, x8
	b.eq	.LBB0_442
// %bb.441:
	bl	_ZdlPv
.LBB0_442:
	adrp	x0, .L.str.64
	add	x0, x0, :lo12:.L.str.64
	bl	puts
.LBB0_443:
.Ltmp393:
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp394:
// %bb.444:
.Ltmp396:
	adrp	x1, .L.str.34
	add	x1, x1, :lo12:.L.str.34
	add	x0, sp, #136
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp397:
// %bb.445:
.Ltmp399:
	add	x0, sp, #552
	add	x1, sp, #136
	mov	w2, wzr
	bl	_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE
.Ltmp400:
// %bb.446:
.Ltmp401:
	adrp	x8, _ZSt4cout
	add	x8, x8, :lo12:_ZSt4cout
	and	w1, w0, #0x1
	mov	x0, x8
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp402:
// %bb.447:
.Ltmp404:
	mov	x19, x0
	adrp	x1, .L.str.6
	add	x1, x1, :lo12:.L.str.6
	add	x0, sp, #88
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Ltmp405:
// %bb.448:
.Ltmp407:
	adrp	x1, .L.str.34
	add	x1, x1, :lo12:.L.str.34
	add	x0, sp, #304
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp408:
// %bb.449:
.Ltmp410:
	add	x0, sp, #88
	add	x1, sp, #304
	mov	w2, #1                          // =0x1
	bl	_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE
.Ltmp411:
// %bb.450:
.Ltmp412:
	and	w1, w0, #0x1
	mov	x0, x19
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp413:
// %bb.451:
.Ltmp415:
	mov	x19, x0
	adrp	x1, .L.str.34
	add	x1, x1, :lo12:.L.str.34
	add	x0, sp, #264
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp416:
// %bb.452:
.Ltmp418:
	add	x8, sp, #48
	add	x0, sp, #264
	bl	_ZL3getRKNSt10filesystem7__cxx114pathE
.Ltmp419:
// %bb.453:
	ldp	x1, x2, [sp, #48]
.Ltmp421:
	mov	x0, x19
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp422:
// %bb.454:
	ldr	x0, [sp, #48]
	add	x8, sp, #48
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_456
// %bb.455:
	bl	_ZdlPv
.LBB0_456:
	ldr	x1, [sp, #296]
	add	x19, sp, #264
	cbz	x1, .LBB0_458
// %bb.457:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_458:
	ldr	x0, [sp, #264]
	add	x8, x19, #16
	str	xzr, [sp, #296]
	cmp	x0, x8
	b.eq	.LBB0_460
// %bb.459:
	bl	_ZdlPv
.LBB0_460:
	ldr	x1, [sp, #336]
	add	x19, sp, #304
	cbz	x1, .LBB0_462
// %bb.461:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_462:
	ldr	x0, [sp, #304]
	add	x8, x19, #16
	str	xzr, [sp, #336]
	cmp	x0, x8
	b.eq	.LBB0_464
// %bb.463:
	bl	_ZdlPv
.LBB0_464:
	ldr	x1, [sp, #120]
	add	x19, sp, #88
	cbz	x1, .LBB0_466
// %bb.465:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_466:
	ldr	x0, [sp, #88]
	add	x8, x19, #16
	str	xzr, [sp, #120]
	cmp	x0, x8
	b.eq	.LBB0_468
// %bb.467:
	bl	_ZdlPv
.LBB0_468:
	ldr	x1, [sp, #168]
	add	x19, sp, #136
	cbz	x1, .LBB0_470
// %bb.469:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_470:
	ldr	x0, [sp, #136]
	add	x8, x19, #16
	str	xzr, [sp, #168]
	cmp	x0, x8
	b.eq	.LBB0_472
// %bb.471:
	bl	_ZdlPv
.LBB0_472:
	ldr	x1, [sp, #584]
	add	x19, sp, #552
	cbz	x1, .LBB0_474
// %bb.473:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_474:
	ldr	x0, [sp, #552]
	add	x8, x19, #16
	str	xzr, [sp, #584]
	cmp	x0, x8
	b.eq	.LBB0_476
// %bb.475:
	bl	_ZdlPv
.LBB0_476:
.Ltmp424:
	adrp	x1, .L.str.6
	add	x1, x1, :lo12:.L.str.6
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Ltmp425:
// %bb.477:
.Ltmp427:
	adrp	x1, .L.str.34
	add	x1, x1, :lo12:.L.str.34
	add	x0, sp, #136
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp428:
// %bb.478:
.Ltmp430:
	add	x0, sp, #552
	add	x1, sp, #136
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE
.Ltmp431:
// %bb.479:
.Ltmp432:
	adrp	x8, _ZSt4cout
	add	x8, x8, :lo12:_ZSt4cout
	and	w1, w0, #0x1
	mov	x0, x8
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp433:
// %bb.480:
.Ltmp435:
	mov	x19, x0
	adrp	x1, .L.str.34
	add	x1, x1, :lo12:.L.str.34
	add	x0, sp, #88
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp436:
// %bb.481:
.Ltmp438:
	add	x8, sp, #304
	add	x0, sp, #88
	bl	_ZL3getRKNSt10filesystem7__cxx114pathE
.Ltmp439:
// %bb.482:
	ldp	x1, x2, [sp, #304]
.Ltmp441:
	mov	x0, x19
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp442:
// %bb.483:
.Ltmp443:
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp444:
// %bb.484:
	ldr	x0, [sp, #304]
	add	x8, sp, #304
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_486
// %bb.485:
	bl	_ZdlPv
.LBB0_486:
	ldr	x1, [sp, #120]
	add	x19, sp, #88
	cbz	x1, .LBB0_488
// %bb.487:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_488:
	ldr	x0, [sp, #88]
	add	x8, x19, #16
	str	xzr, [sp, #120]
	cmp	x0, x8
	b.eq	.LBB0_490
// %bb.489:
	bl	_ZdlPv
.LBB0_490:
	ldr	x1, [sp, #168]
	add	x19, sp, #136
	cbz	x1, .LBB0_492
// %bb.491:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_492:
	ldr	x0, [sp, #136]
	add	x8, x19, #16
	str	xzr, [sp, #168]
	cmp	x0, x8
	b.eq	.LBB0_494
// %bb.493:
	bl	_ZdlPv
.LBB0_494:
	ldr	x1, [sp, #584]
	add	x19, sp, #552
	cbz	x1, .LBB0_496
// %bb.495:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_496:
	ldr	x0, [sp, #552]
	add	x8, x19, #16
	str	xzr, [sp, #584]
	cmp	x0, x8
	b.eq	.LBB0_498
// %bb.497:
	bl	_ZdlPv
.LBB0_498:
.Ltmp446:
	adrp	x1, .L.str.11
	add	x1, x1, :lo12:.L.str.11
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp447:
// %bb.499:
.Ltmp449:
	adrp	x1, .L.str.35
	add	x1, x1, :lo12:.L.str.35
	add	x0, sp, #136
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp450:
// %bb.500:
.Ltmp452:
	add	x0, sp, #552
	add	x1, sp, #136
	mov	w2, wzr
	add	x19, sp, #136
	bl	_ZNSt10filesystem4copyERKNS_7__cxx114pathES3_NS_12copy_optionsE
.Ltmp453:
// %bb.501:
	ldr	x1, [sp, #168]
	cbz	x1, .LBB0_503
// %bb.502:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_503:
	ldr	x0, [sp, #136]
	add	x8, sp, #136
	str	xzr, [sp, #168]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_505
// %bb.504:
	bl	_ZdlPv
.LBB0_505:
	ldr	x1, [sp, #584]
	add	x19, sp, #552
	cbz	x1, .LBB0_507
// %bb.506:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_507:
	ldr	x0, [sp, #552]
	add	x8, x19, #16
	str	xzr, [sp, #584]
	cmp	x0, x8
	b.eq	.LBB0_509
// %bb.508:
	bl	_ZdlPv
.LBB0_509:
.Ltmp455:
	adrp	x1, .L.str.11
	add	x1, x1, :lo12:.L.str.11
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp456:
// %bb.510:
.Ltmp458:
	adrp	x1, .L.str.36
	add	x1, x1, :lo12:.L.str.36
	add	x0, sp, #136
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp459:
// %bb.511:
.Ltmp461:
	add	x0, sp, #552
	add	x1, sp, #136
	mov	w2, #8                          // =0x8
	add	x19, sp, #136
	bl	_ZNSt10filesystem4copyERKNS_7__cxx114pathES3_NS_12copy_optionsE
.Ltmp462:
// %bb.512:
	ldr	x1, [sp, #168]
	cbz	x1, .LBB0_514
// %bb.513:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_514:
	ldr	x0, [sp, #136]
	add	x8, sp, #136
	str	xzr, [sp, #168]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_516
// %bb.515:
	bl	_ZdlPv
.LBB0_516:
	ldr	x1, [sp, #584]
	add	x19, sp, #552
	cbz	x1, .LBB0_518
// %bb.517:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_518:
	ldr	x0, [sp, #552]
	add	x8, x19, #16
	str	xzr, [sp, #584]
	cmp	x0, x8
	b.eq	.LBB0_520
// %bb.519:
	bl	_ZdlPv
.LBB0_520:
.Ltmp464:
	adrp	x1, .L.str.10
	add	x1, x1, :lo12:.L.str.10
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp465:
// %bb.521:
.Ltmp467:
	adrp	x1, .L.str.37
	add	x1, x1, :lo12:.L.str.37
	add	x0, sp, #136
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Ltmp468:
// %bb.522:
.Ltmp470:
	add	x0, sp, #552
	add	x1, sp, #136
	mov	w2, #16                         // =0x10
	add	x19, sp, #136
	bl	_ZNSt10filesystem4copyERKNS_7__cxx114pathES3_NS_12copy_optionsE
.Ltmp471:
// %bb.523:
	ldr	x1, [sp, #168]
	cbz	x1, .LBB0_525
// %bb.524:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_525:
	ldr	x0, [sp, #136]
	add	x8, sp, #136
	str	xzr, [sp, #168]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_527
// %bb.526:
	bl	_ZdlPv
.LBB0_527:
	ldr	x1, [sp, #584]
	add	x19, sp, #552
	cbz	x1, .LBB0_529
// %bb.528:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_529:
	ldr	x0, [sp, #552]
	add	x8, x19, #16
	str	xzr, [sp, #584]
	cmp	x0, x8
	b.eq	.LBB0_531
// %bb.530:
	bl	_ZdlPv
.LBB0_531:
.Ltmp473:
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp474:
// %bb.532:
.Ltmp476:
	adrp	x1, .L.str.38
	add	x1, x1, :lo12:.L.str.38
	add	x0, sp, #136
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp477:
// %bb.533:
.Ltmp479:
	add	x0, sp, #552
	add	x1, sp, #136
	mov	w2, wzr
	add	x19, sp, #136
	bl	_ZNSt10filesystem4copyERKNS_7__cxx114pathES3_NS_12copy_optionsE
.Ltmp480:
// %bb.534:
	ldr	x1, [sp, #168]
	cbz	x1, .LBB0_536
// %bb.535:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_536:
	ldr	x0, [sp, #136]
	add	x8, sp, #136
	str	xzr, [sp, #168]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_538
// %bb.537:
	bl	_ZdlPv
.LBB0_538:
	ldr	x1, [sp, #584]
	add	x19, sp, #552
	cbz	x1, .LBB0_540
// %bb.539:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_540:
	ldr	x0, [sp, #552]
	add	x8, x19, #16
	str	xzr, [sp, #584]
	cmp	x0, x8
	b.eq	.LBB0_542
// %bb.541:
	bl	_ZdlPv
.LBB0_542:
	adrp	x0, .L.str.39
	add	x0, x0, :lo12:.L.str.39
	bl	puts
.Ltmp482:
	adrp	x1, .L.str.35
	add	x1, x1, :lo12:.L.str.35
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp483:
// %bb.543:
.Ltmp485:
	add	x0, sp, #552
	mov	w1, wzr
	add	x19, sp, #552
	bl	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE
.Ltmp486:
// %bb.544:
	ldr	x1, [sp, #584]
	cbz	x1, .LBB0_546
// %bb.545:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_546:
	ldr	x0, [sp, #552]
	add	x8, sp, #552
	str	xzr, [sp, #584]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_548
// %bb.547:
	bl	_ZdlPv
.LBB0_548:
	adrp	x0, .L.str.40
	add	x0, x0, :lo12:.L.str.40
	bl	puts
.Ltmp488:
	adrp	x1, .L.str.36
	add	x1, x1, :lo12:.L.str.36
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp489:
// %bb.549:
.Ltmp491:
	add	x0, sp, #552
	mov	w1, wzr
	add	x19, sp, #552
	bl	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE
.Ltmp492:
// %bb.550:
	ldr	x1, [sp, #584]
	cbz	x1, .LBB0_552
// %bb.551:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_552:
	ldr	x0, [sp, #552]
	add	x8, sp, #552
	str	xzr, [sp, #584]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_554
// %bb.553:
	bl	_ZdlPv
.LBB0_554:
.Ltmp494:
	adrp	x1, .L.str.38
	add	x1, x1, :lo12:.L.str.38
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp495:
// %bb.555:
.Ltmp497:
	adrp	x1, .L.str.41
	add	x1, x1, :lo12:.L.str.41
	add	x0, sp, #136
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE
.Ltmp498:
// %bb.556:
.Ltmp500:
	add	x0, sp, #552
	add	x1, sp, #136
	add	x19, sp, #136
	bl	_ZNSt10filesystem6renameERKNS_7__cxx114pathES3_
.Ltmp501:
// %bb.557:
	ldr	x1, [sp, #168]
	cbz	x1, .LBB0_559
// %bb.558:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_559:
	ldr	x0, [sp, #136]
	add	x8, sp, #136
	str	xzr, [sp, #168]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_561
// %bb.560:
	bl	_ZdlPv
.LBB0_561:
	ldr	x1, [sp, #584]
	add	x19, sp, #552
	cbz	x1, .LBB0_563
// %bb.562:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_563:
	ldr	x0, [sp, #552]
	add	x8, x19, #16
	str	xzr, [sp, #584]
	cmp	x0, x8
	b.eq	.LBB0_565
// %bb.564:
	bl	_ZdlPv
.LBB0_565:
.Ltmp503:
	adrp	x1, .L.str.34
	add	x1, x1, :lo12:.L.str.34
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp504:
// %bb.566:
.Ltmp506:
	add	x0, sp, #552
	mov	w1, #9                          // =0x9
	add	x19, sp, #552
	bl	_ZNSt10filesystem11resize_fileERKNS_7__cxx114pathEm
.Ltmp507:
// %bb.567:
	ldr	x1, [sp, #584]
	cbz	x1, .LBB0_569
// %bb.568:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_569:
	ldr	x0, [sp, #552]
	add	x8, sp, #552
	str	xzr, [sp, #584]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_571
// %bb.570:
	bl	_ZdlPv
.LBB0_571:
.Ltmp509:
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp510:
// %bb.572:
.Ltmp512:
	add	x0, sp, #552
	mov	w1, #2                          // =0x2
	add	x19, sp, #552
	bl	_ZNSt10filesystem11resize_fileERKNS_7__cxx114pathEm
.Ltmp513:
// %bb.573:
	ldr	x1, [sp, #584]
	cbz	x1, .LBB0_575
// %bb.574:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_575:
	ldr	x0, [sp, #552]
	add	x8, sp, #552
	str	xzr, [sp, #584]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_577
// %bb.576:
	bl	_ZdlPv
.LBB0_577:
.Ltmp515:
	adrp	x1, .L.str.34
	add	x1, x1, :lo12:.L.str.34
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp516:
// %bb.578:
.Ltmp518:
	add	x8, sp, #304
	add	x0, sp, #552
	bl	_ZL3getRKNSt10filesystem7__cxx114pathE
.Ltmp519:
// %bb.579:
	ldr	x19, [sp, #312]
.Ltmp521:
	adrp	x1, .L.str.15
	add	x1, x1, :lo12:.L.str.15
	add	x0, sp, #136
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp522:
// %bb.580:
.Ltmp524:
	add	x8, sp, #264
	add	x0, sp, #136
	bl	_ZL3getRKNSt10filesystem7__cxx114pathE
.Ltmp525:
// %bb.581:
	ldr	x20, [sp, #264]
.Ltmp527:
	adrp	x1, .L.str.43
	add	x1, x1, :lo12:.L.str.43
	add	x0, sp, #88
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Ltmp528:
// %bb.582:
.Ltmp530:
	add	x8, sp, #48
	add	x0, sp, #88
	add	x21, sp, #48
	bl	_ZL3getRKNSt10filesystem7__cxx114pathE
.Ltmp531:
// %bb.583:
	ldr	x3, [sp, #48]
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	mov	x1, x19
	mov	x2, x20
	bl	printf
	ldr	x0, [sp, #48]
	add	x8, x21, #16
	cmp	x0, x8
	b.eq	.LBB0_585
// %bb.584:
	bl	_ZdlPv
.LBB0_585:
	ldr	x1, [sp, #120]
	add	x19, sp, #88
	cbz	x1, .LBB0_587
// %bb.586:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_587:
	ldr	x0, [sp, #88]
	add	x8, x19, #16
	str	xzr, [sp, #120]
	cmp	x0, x8
	b.eq	.LBB0_589
// %bb.588:
	bl	_ZdlPv
.LBB0_589:
	ldr	x0, [sp, #264]
	add	x8, sp, #264
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_591
// %bb.590:
	bl	_ZdlPv
.LBB0_591:
	ldr	x1, [sp, #168]
	add	x19, sp, #136
	cbz	x1, .LBB0_593
// %bb.592:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_593:
	ldr	x0, [sp, #136]
	add	x8, x19, #16
	str	xzr, [sp, #168]
	cmp	x0, x8
	b.eq	.LBB0_595
// %bb.594:
	bl	_ZdlPv
.LBB0_595:
	ldr	x0, [sp, #304]
	add	x8, sp, #304
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_597
// %bb.596:
	bl	_ZdlPv
.LBB0_597:
	ldr	x1, [sp, #584]
	add	x19, sp, #552
	cbz	x1, .LBB0_599
// %bb.598:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_599:
	ldr	x0, [sp, #552]
	add	x8, x19, #16
	str	xzr, [sp, #584]
	cmp	x0, x8
	b.eq	.LBB0_601
// %bb.600:
	bl	_ZdlPv
.LBB0_601:
.Ltmp533:
	adrp	x1, .L.str.34
	add	x1, x1, :lo12:.L.str.34
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp534:
// %bb.602:
.Ltmp536:
	add	x0, sp, #552
	mov	w1, #384                        // =0x180
	mov	w2, #1                          // =0x1
	add	x19, sp, #552
	bl	_ZNSt10filesystem11permissionsERKNS_7__cxx114pathENS_5permsENS_12perm_optionsE
.Ltmp537:
// %bb.603:
	ldr	x1, [sp, #584]
	cbz	x1, .LBB0_605
// %bb.604:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_605:
	ldr	x0, [sp, #552]
	add	x8, sp, #552
	str	xzr, [sp, #584]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_607
// %bb.606:
	bl	_ZdlPv
.LBB0_607:
.Ltmp539:
	adrp	x1, .L.str.34
	add	x1, x1, :lo12:.L.str.34
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp540:
// %bb.608:
.Ltmp542:
	add	x0, sp, #552
	mov	w1, #33                         // =0x21
	mov	w2, #2                          // =0x2
	add	x19, sp, #552
	bl	_ZNSt10filesystem11permissionsERKNS_7__cxx114pathENS_5permsENS_12perm_optionsE
.Ltmp543:
// %bb.609:
	ldr	x1, [sp, #584]
	cbz	x1, .LBB0_611
// %bb.610:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_611:
	ldr	x0, [sp, #552]
	add	x8, sp, #552
	str	xzr, [sp, #584]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_613
// %bb.612:
	bl	_ZdlPv
.LBB0_613:
.Ltmp545:
	adrp	x1, .L.str.34
	add	x1, x1, :lo12:.L.str.34
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp546:
// %bb.614:
.Ltmp548:
	add	x0, sp, #552
	mov	w1, #128                        // =0x80
	mov	w2, #4                          // =0x4
	add	x19, sp, #552
	bl	_ZNSt10filesystem11permissionsERKNS_7__cxx114pathENS_5permsENS_12perm_optionsE
.Ltmp549:
// %bb.615:
	ldr	x1, [sp, #584]
	cbz	x1, .LBB0_617
// %bb.616:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_617:
	ldr	x0, [sp, #552]
	add	x8, sp, #552
	str	xzr, [sp, #584]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_619
// %bb.618:
	bl	_ZdlPv
.LBB0_619:
.Ltmp551:
	adrp	x1, .L.str.34
	add	x1, x1, :lo12:.L.str.34
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp552:
// %bb.620:
.Ltmp554:
	add	x0, sp, #552
	add	x19, sp, #552
	bl	_ZNSt10filesystem6statusERKNS_7__cxx114pathE
.Ltmp555:
// %bb.621:
	lsr	x1, x0, #32
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ldr	x1, [sp, #584]
	cbz	x1, .LBB0_623
// %bb.622:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_623:
	ldr	x0, [sp, #552]
	add	x8, sp, #552
	str	xzr, [sp, #584]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_625
// %bb.624:
	bl	_ZdlPv
.LBB0_625:
.Ltmp557:
	adrp	x1, .L.str.34
	add	x1, x1, :lo12:.L.str.34
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp558:
// %bb.626:
.Ltmp560:
	add	x0, sp, #552
	mov	w1, #448                        // =0x1c0
	mov	w2, #1                          // =0x1
	add	x19, sp, #552
	bl	_ZNSt10filesystem11permissionsERKNS_7__cxx114pathENS_5permsENS_12perm_optionsE
.Ltmp561:
// %bb.627:
	ldr	x1, [sp, #584]
	cbz	x1, .LBB0_629
// %bb.628:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_629:
	ldr	x0, [sp, #552]
	add	x8, sp, #552
	str	xzr, [sp, #584]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_631
// %bb.630:
	bl	_ZdlPv
.LBB0_631:
.Ltmp563:
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp564:
// %bb.632:
.Ltmp566:
	mov	x19, #27925                     // =0x6d15
	add	x0, sp, #552
	add	x20, sp, #552
	movk	x19, #44929, lsl #16
	movk	x19, #35948, lsl #32
	movk	x19, #48288, lsl #48
	mov	x1, x19
	bl	_ZNSt10filesystem15last_write_timeERKNS_7__cxx114pathENSt6chrono10time_pointINS_12__file_clockENS4_8durationIlSt5ratioILl1ELl1000000000EEEEEE
.Ltmp567:
// %bb.633:
	ldr	x1, [sp, #584]
	cbz	x1, .LBB0_635
// %bb.634:
	add	x0, x20, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_635:
	ldr	x0, [sp, #552]
	add	x8, sp, #552
	str	xzr, [sp, #584]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_637
// %bb.636:
	bl	_ZdlPv
.LBB0_637:
.Ltmp569:
	adrp	x1, .L.str.15
	add	x1, x1, :lo12:.L.str.15
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp570:
// %bb.638:
.Ltmp572:
	add	x0, sp, #552
	bl	_ZNSt10filesystem15last_write_timeERKNS_7__cxx114pathE
.Ltmp573:
// %bb.639:
	cmp	x0, x19
	cset	w1, eq
.Ltmp574:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp575:
// %bb.640:
.Ltmp577:
	mov	x20, x0
	adrp	x1, .L.str.34
	add	x1, x1, :lo12:.L.str.34
	add	x0, sp, #136
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp578:
// %bb.641:
.Ltmp580:
	add	x0, sp, #136
	bl	_ZNSt10filesystem15last_write_timeERKNS_7__cxx114pathE
.Ltmp581:
// %bb.642:
	cmp	x0, x19
	cset	w1, gt
.Ltmp582:
	mov	x0, x20
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp583:
// %bb.643:
	mov	x20, x0
	bl	_ZNSt6chrono3_V212system_clock3nowEv
	mov	x8, #1085145088                 // =0x40ae0000
	movk	x8, #53939, lsl #32
	movk	x8, #42664, lsl #48
	add	x8, x0, x8
	cmp	x8, x19
	cset	w1, gt
.Ltmp585:
	mov	x0, x20
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp586:
// %bb.644:
.Ltmp587:
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp588:
// %bb.645:
	ldr	x1, [sp, #168]
	add	x19, sp, #136
	cbz	x1, .LBB0_647
// %bb.646:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_647:
	ldr	x0, [sp, #136]
	add	x8, x19, #16
	str	xzr, [sp, #168]
	cmp	x0, x8
	b.eq	.LBB0_649
// %bb.648:
	bl	_ZdlPv
.LBB0_649:
	ldr	x1, [sp, #584]
	add	x19, sp, #552
	cbz	x1, .LBB0_651
// %bb.650:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_651:
	ldr	x0, [sp, #552]
	add	x8, x19, #16
	str	xzr, [sp, #584]
	cmp	x0, x8
	b.eq	.LBB0_653
// %bb.652:
	bl	_ZdlPv
.LBB0_653:
.Ltmp590:
	adrp	x1, .L.str.34
	add	x1, x1, :lo12:.L.str.34
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp591:
// %bb.654:
.Ltmp593:
	mov	x19, #3647406080                // =0xd9670000
	add	x0, sp, #552
	add	x20, sp, #552
	movk	x19, #34124, lsl #32
	movk	x19, #40422, lsl #48
	mov	x1, x19
	bl	_ZNSt10filesystem15last_write_timeERKNS_7__cxx114pathENSt6chrono10time_pointINS_12__file_clockENS4_8durationIlSt5ratioILl1ELl1000000000EEEEEE
.Ltmp594:
// %bb.655:
	ldr	x1, [sp, #584]
	cbz	x1, .LBB0_657
// %bb.656:
	add	x0, x20, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_657:
	ldr	x0, [sp, #552]
	add	x8, sp, #552
	str	xzr, [sp, #584]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_659
// %bb.658:
	bl	_ZdlPv
.LBB0_659:
.Ltmp596:
	adrp	x1, .L.str.34
	add	x1, x1, :lo12:.L.str.34
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp597:
// %bb.660:
.Ltmp599:
	add	x0, sp, #552
	bl	_ZNSt10filesystem15last_write_timeERKNS_7__cxx114pathE
.Ltmp600:
// %bb.661:
	cmp	x0, x19
	cset	w1, eq
.Ltmp601:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp602:
// %bb.662:
.Ltmp604:
	mov	x19, x0
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	add	x0, sp, #136
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp605:
// %bb.663:
.Ltmp607:
	adrp	x1, .L.str.34
	add	x1, x1, :lo12:.L.str.34
	add	x0, sp, #88
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp608:
// %bb.664:
.Ltmp610:
	add	x0, sp, #136
	add	x1, sp, #88
	mov	w2, #4                          // =0x4
	bl	_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE
.Ltmp611:
// %bb.665:
.Ltmp612:
	and	w1, w0, #0x1
	mov	x0, x19
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp613:
// %bb.666:
.Ltmp615:
	mov	x19, x0
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	add	x0, sp, #304
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp616:
// %bb.667:
.Ltmp618:
	adrp	x1, .L.str.34
	add	x1, x1, :lo12:.L.str.34
	add	x0, sp, #264
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp619:
// %bb.668:
.Ltmp621:
	add	x0, sp, #304
	add	x1, sp, #264
	mov	w2, #4                          // =0x4
	bl	_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE
.Ltmp622:
// %bb.669:
.Ltmp623:
	and	w1, w0, #0x1
	mov	x0, x19
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp624:
// %bb.670:
.Ltmp625:
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp626:
// %bb.671:
	ldr	x1, [sp, #296]
	add	x19, sp, #264
	cbz	x1, .LBB0_673
// %bb.672:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_673:
	ldr	x0, [sp, #264]
	add	x8, x19, #16
	str	xzr, [sp, #296]
	cmp	x0, x8
	b.eq	.LBB0_675
// %bb.674:
	bl	_ZdlPv
.LBB0_675:
	ldr	x1, [sp, #336]
	add	x19, sp, #304
	cbz	x1, .LBB0_677
// %bb.676:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_677:
	ldr	x0, [sp, #304]
	add	x8, x19, #16
	str	xzr, [sp, #336]
	cmp	x0, x8
	b.eq	.LBB0_679
// %bb.678:
	bl	_ZdlPv
.LBB0_679:
	ldr	x1, [sp, #120]
	add	x19, sp, #88
	cbz	x1, .LBB0_681
// %bb.680:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_681:
	ldr	x0, [sp, #88]
	add	x8, x19, #16
	str	xzr, [sp, #120]
	cmp	x0, x8
	b.eq	.LBB0_683
// %bb.682:
	bl	_ZdlPv
.LBB0_683:
	ldr	x1, [sp, #168]
	add	x19, sp, #136
	cbz	x1, .LBB0_685
// %bb.684:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_685:
	ldr	x0, [sp, #136]
	add	x8, x19, #16
	str	xzr, [sp, #168]
	cmp	x0, x8
	b.eq	.LBB0_687
// %bb.686:
	bl	_ZdlPv
.LBB0_687:
	ldr	x1, [sp, #584]
	add	x19, sp, #552
	cbz	x1, .LBB0_689
// %bb.688:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_689:
	ldr	x0, [sp, #552]
	add	x8, x19, #16
	str	xzr, [sp, #584]
	cmp	x0, x8
	b.eq	.LBB0_691
// %bb.690:
	bl	_ZdlPv
.LBB0_691:
.Ltmp628:
	adrp	x1, .L.str.16
	add	x1, x1, :lo12:.L.str.16
	add	x0, sp, #552
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp629:
// %bb.692:
.Ltmp631:
	add	x8, sp, #240
	add	x0, sp, #552
	add	x19, sp, #552
	bl	_ZNSt10filesystem5spaceERKNS_7__cxx114pathE
.Ltmp632:
// %bb.693:
	ldr	x1, [sp, #584]
	cbz	x1, .LBB0_695
// %bb.694:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_695:
	ldr	x0, [sp, #552]
	add	x8, sp, #552
	str	xzr, [sp, #584]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_697
// %bb.696:
	bl	_ZdlPv
.LBB0_697:
	ldp	x8, x9, [sp, #240]
	cmp	x8, x9
	cset	w1, hs
.Ltmp634:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp635:
// %bb.698:
	ldp	x8, x9, [sp, #248]
	cmp	x8, x9
	cset	w1, hs
.Ltmp636:
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp637:
// %bb.699:
	ldr	x8, [sp, #256]
	cmp	x8, #0
	cset	w1, ne
.Ltmp638:
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp639:
// %bb.700:
	mov	x19, x0
	adrp	x0, .L.str.16
	add	x0, x0, :lo12:.L.str.16
	add	x1, sp, #552
	bl	statvfs
	mov	w1, w0
.Ltmp640:
	mov	x0, x19
	bl	_ZNSolsEi
.Ltmp641:
// %bb.701:
	ldr	x8, [sp, #568]
	ldr	x9, [sp, #560]
	mul	x8, x9, x8
	ldr	x9, [sp, #240]
	cmp	x8, x9
	cset	w1, eq
.Ltmp642:
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp643:
// %bb.702:
	ldr	x1, [sp, #632]
.Ltmp644:
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp645:
// %bb.703:
.Ltmp646:
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp647:
// %bb.704:
	stp	xzr, xzr, [sp, #216]
	str	xzr, [sp, #232]
.Ltmp649:
	adrp	x1, .L.str.16
	add	x1, x1, :lo12:.L.str.16
	add	x0, sp, #136
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp650:
// %bb.705:
.Ltmp652:
	add	x0, sp, #304
	add	x1, sp, #136
	mov	w2, wzr
	mov	x3, xzr
	add	x19, sp, #136
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorC2ERKNS0_4pathENS_17directory_optionsEPSt10error_code
.Ltmp653:
// %bb.706:
	ldr	x1, [sp, #168]
	cbz	x1, .LBB0_708
// %bb.707:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_708:
	ldr	x0, [sp, #136]
	add	x26, sp, #136
	str	xzr, [sp, #168]
	add	x19, x26, #16
	cmp	x0, x19
	b.eq	.LBB0_710
// %bb.709:
	bl	_ZdlPv
.LBB0_710:
	add	x27, sp, #88
	adrp	x20, .L.str.35
	add	x20, x20, :lo12:.L.str.35
	add	x28, x27, #16
	adrp	x21, .L.str.45
	add	x21, x21, :lo12:.L.str.45
	b	.LBB0_714
.LBB0_711:                              //   in Loop: Header=BB0_714 Depth=1
	add	x1, x22, #8
	mov	w0, #1                          // =0x1
	bl	__aarch64_ldadd4_acq_rel
	ldr	x22, [sp, #312]
.LBB0_712:                              //   in Loop: Header=BB0_714 Depth=1
	add	x0, sp, #136
	stp	xzr, xzr, [sp, #136]
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev
	add	x0, sp, #184
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev
	cbz	x22, .LBB0_765
.LBB0_713:                              //   in Loop: Header=BB0_714 Depth=1
.Ltmp675:
	add	x0, sp, #304
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorppEv
.Ltmp676:
.LBB0_714:                              // =>This Inner Loop Header: Depth=1
	ldp	x8, x22, [sp, #304]
	stp	x8, x22, [sp, #200]
	cbz	x22, .LBB0_718
// %bb.715:                             //   in Loop: Header=BB0_714 Depth=1
	ldrb	w8, [x25, :lo12:__libc_single_threaded]
	cbz	w8, .LBB0_717
// %bb.716:                             //   in Loop: Header=BB0_714 Depth=1
	ldr	w8, [x22, #8]
	add	w8, w8, #1
	str	w8, [x22, #8]
	b	.LBB0_718
.LBB0_717:                              //   in Loop: Header=BB0_714 Depth=1
	add	x1, x22, #8
	mov	w0, #1                          // =0x1
	bl	__aarch64_ldadd4_acq_rel
	ldr	x22, [sp, #312]
.LBB0_718:                              //   in Loop: Header=BB0_714 Depth=1
	add	x0, sp, #136
	stp	xzr, xzr, [sp, #136]
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev
	add	x0, sp, #200
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev
	cbz	x22, .LBB0_765
// %bb.719:                             //   in Loop: Header=BB0_714 Depth=1
	add	x0, sp, #304
	bl	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv
.Ltmp655:
	add	x8, sp, #136
	bl	_ZNKSt10filesystem7__cxx114path8filenameEv
.Ltmp656:
// %bb.720:                             //   in Loop: Header=BB0_714 Depth=1
.Ltmp658:
	add	x0, sp, #88
	mov	x1, x20
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp659:
// %bb.721:                             //   in Loop: Header=BB0_714 Depth=1
	add	x0, sp, #136
	add	x1, sp, #88
	bl	_ZNKSt10filesystem7__cxx114path7compareERKS1_
	ldr	x1, [sp, #120]
	mov	w22, w0
	cbz	x1, .LBB0_723
// %bb.722:                             //   in Loop: Header=BB0_714 Depth=1
	add	x0, x27, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_723:                              //   in Loop: Header=BB0_714 Depth=1
	ldr	x0, [sp, #88]
	str	xzr, [sp, #120]
	cmp	x0, x28
	b.eq	.LBB0_725
// %bb.724:                             //   in Loop: Header=BB0_714 Depth=1
	bl	_ZdlPv
.LBB0_725:                              //   in Loop: Header=BB0_714 Depth=1
	ldr	x1, [sp, #168]
	cbz	x1, .LBB0_727
// %bb.726:                             //   in Loop: Header=BB0_714 Depth=1
	add	x0, x26, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_727:                              //   in Loop: Header=BB0_714 Depth=1
	ldr	x0, [sp, #136]
	str	xzr, [sp, #168]
	cmp	x0, x19
	b.eq	.LBB0_729
// %bb.728:                             //   in Loop: Header=BB0_714 Depth=1
	bl	_ZdlPv
.LBB0_729:                              //   in Loop: Header=BB0_714 Depth=1
	cbnz	w22, .LBB0_731
// %bb.730:                             //   in Loop: Header=BB0_714 Depth=1
	add	x0, sp, #304
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iterator25disable_recursion_pendingEv
.LBB0_731:                              //   in Loop: Header=BB0_714 Depth=1
	add	x0, sp, #304
	bl	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv
.Ltmp661:
	add	x8, sp, #136
	bl	_ZNKSt10filesystem7__cxx114path8filenameEv
.Ltmp662:
// %bb.732:                             //   in Loop: Header=BB0_714 Depth=1
.Ltmp664:
	add	x0, sp, #88
	mov	x1, x21
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp665:
// %bb.733:                             //   in Loop: Header=BB0_714 Depth=1
	add	x0, sp, #136
	add	x1, sp, #88
	bl	_ZNKSt10filesystem7__cxx114path7compareERKS1_
	ldr	x1, [sp, #120]
	mov	w22, w0
	cbz	x1, .LBB0_735
// %bb.734:                             //   in Loop: Header=BB0_714 Depth=1
	add	x0, x27, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_735:                              //   in Loop: Header=BB0_714 Depth=1
	ldr	x0, [sp, #88]
	str	xzr, [sp, #120]
	cmp	x0, x28
	b.eq	.LBB0_737
// %bb.736:                             //   in Loop: Header=BB0_714 Depth=1
	bl	_ZdlPv
.LBB0_737:                              //   in Loop: Header=BB0_714 Depth=1
	ldr	x1, [sp, #168]
	cbz	x1, .LBB0_739
// %bb.738:                             //   in Loop: Header=BB0_714 Depth=1
	add	x0, x26, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_739:                              //   in Loop: Header=BB0_714 Depth=1
	ldr	x0, [sp, #136]
	str	xzr, [sp, #168]
	cmp	x0, x19
	b.eq	.LBB0_741
// %bb.740:                             //   in Loop: Header=BB0_714 Depth=1
	bl	_ZdlPv
.LBB0_741:                              //   in Loop: Header=BB0_714 Depth=1
	cbnz	w22, .LBB0_713
// %bb.742:                             //   in Loop: Header=BB0_714 Depth=1
	add	x0, sp, #304
	bl	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv
	ldp	x23, x22, [x0]
	str	x19, [sp, #136]
	cbnz	x23, .LBB0_744
// %bb.743:                             //   in Loop: Header=BB0_714 Depth=1
	cbnz	x22, .LBB0_885
.LBB0_744:                              //   in Loop: Header=BB0_714 Depth=1
	cmp	x22, #16
	mov	x24, x19
	b.lo	.LBB0_749
// %bb.745:                             //   in Loop: Header=BB0_714 Depth=1
	tbnz	x22, #63, .LBB0_887
// %bb.746:                             //   in Loop: Header=BB0_714 Depth=1
	adds	x0, x22, #1
	b.mi	.LBB0_883
// %bb.747:                             //   in Loop: Header=BB0_714 Depth=1
.Ltmp667:
	bl	_Znwm
.Ltmp668:
// %bb.748:                             //   in Loop: Header=BB0_714 Depth=1
	mov	x24, x0
	str	x0, [sp, #136]
	str	x22, [sp, #152]
.LBB0_749:                              //   in Loop: Header=BB0_714 Depth=1
	cbz	x22, .LBB0_753
// %bb.750:                             //   in Loop: Header=BB0_714 Depth=1
	cmp	x22, #1
	b.ne	.LBB0_752
// %bb.751:                             //   in Loop: Header=BB0_714 Depth=1
	ldrb	w8, [x23]
	strb	w8, [x24]
	b	.LBB0_753
.LBB0_752:                              //   in Loop: Header=BB0_714 Depth=1
	mov	x0, x24
	mov	x1, x23
	mov	x2, x22
	bl	memcpy
.LBB0_753:                              //   in Loop: Header=BB0_714 Depth=1
	ldp	x23, x8, [sp, #224]
	str	x22, [sp, #144]
	strb	wzr, [x24, x22]
	cmp	x23, x8
	b.eq	.LBB0_756
// %bb.754:                             //   in Loop: Header=BB0_714 Depth=1
	add	x0, x23, #16
	str	x0, [x23]
	ldr	x8, [sp, #136]
	cmp	x8, x19
	b.eq	.LBB0_759
// %bb.755:                             //   in Loop: Header=BB0_714 Depth=1
	str	x8, [x23]
	ldp	x22, x8, [sp, #144]
	str	x8, [x23, #16]
	b	.LBB0_760
.LBB0_756:                              //   in Loop: Header=BB0_714 Depth=1
.Ltmp670:
	add	x0, sp, #216
	add	x2, sp, #136
	mov	x1, x23
	bl	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
.Ltmp671:
// %bb.757:                             //   in Loop: Header=BB0_714 Depth=1
	ldr	x0, [sp, #136]
	cmp	x0, x19
	b.eq	.LBB0_761
// %bb.758:                             //   in Loop: Header=BB0_714 Depth=1
	bl	_ZdlPv
	b	.LBB0_761
.LBB0_759:                              //   in Loop: Header=BB0_714 Depth=1
	ldr	x22, [sp, #144]
	mov	x1, x19
	add	x2, x22, #1
	bl	memcpy
.LBB0_760:                              //   in Loop: Header=BB0_714 Depth=1
	add	x8, x23, #32
	str	x22, [x23, #8]
	stp	x19, xzr, [sp, #136]
	str	x8, [sp, #224]
.LBB0_761:                              //   in Loop: Header=BB0_714 Depth=1
.Ltmp673:
	add	x0, sp, #304
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iterator3popEv
.Ltmp674:
// %bb.762:                             //   in Loop: Header=BB0_714 Depth=1
	ldp	x8, x22, [sp, #304]
	stp	x8, x22, [sp, #184]
	cbz	x22, .LBB0_712
// %bb.763:                             //   in Loop: Header=BB0_714 Depth=1
	ldrb	w8, [x25, :lo12:__libc_single_threaded]
	cbz	w8, .LBB0_711
// %bb.764:                             //   in Loop: Header=BB0_714 Depth=1
	ldr	w8, [x22, #8]
	add	w8, w8, #1
	str	w8, [x22, #8]
	b	.LBB0_712
.LBB0_765:
	add	x0, sp, #304
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev
	ldp	x9, x8, [sp, #216]
	sub	x8, x8, x9
	asr	x1, x8, #5
.Ltmp685:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp686:
// %bb.766:
.Ltmp687:
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp688:
// %bb.767:
.Ltmp690:
	adrp	x1, .L.str.6
	add	x1, x1, :lo12:.L.str.6
	add	x0, sp, #88
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Ltmp691:
// %bb.768:
.Ltmp693:
	add	x0, sp, #136
	add	x1, sp, #88
	bl	_ZNSt10filesystem7__cxx114pathC2ERKS1_
.Ltmp694:
// %bb.769:
	strb	wzr, [sp, #176]
.Ltmp696:
	add	x0, sp, #136
	bl	_ZNSt10filesystem14symlink_statusERKNS_7__cxx114pathE
.Ltmp697:
// %bb.770:
	ldr	x1, [sp, #120]
	add	x19, sp, #88
	strb	w0, [sp, #176]
	cbz	x1, .LBB0_772
// %bb.771:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_772:
	ldr	x0, [sp, #88]
	add	x8, x19, #16
	str	xzr, [sp, #120]
	cmp	x0, x8
	b.eq	.LBB0_774
// %bb.773:
	bl	_ZdlPv
.LBB0_774:
.Ltmp699:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	add	x1, sp, #136
	bl	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Ltmp700:
// %bb.775:
	ldrb	w8, [sp, #176]
	mov	x19, x0
	cmp	w8, #3
	b.eq	.LBB0_777
// %bb.776:
	cbnz	w8, .LBB0_779
.LBB0_777:
.Ltmp701:
	add	x0, sp, #136
	bl	_ZNSt10filesystem6statusERKNS_7__cxx114pathE
.Ltmp702:
// %bb.778:
	and	w8, w0, #0xff
.LBB0_779:
	sub	w8, w8, #1
	cmp	w8, #254
	cset	w1, lo
.Ltmp703:
	mov	x0, x19
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp704:
// %bb.780:
	ldrb	w8, [sp, #176]
	mov	x19, x0
	cmp	w8, #3
	b.eq	.LBB0_782
// %bb.781:
	cbnz	w8, .LBB0_784
.LBB0_782:
.Ltmp705:
	add	x0, sp, #136
	bl	_ZNSt10filesystem6statusERKNS_7__cxx114pathE
.Ltmp706:
// %bb.783:
	and	w8, w0, #0xff
.LBB0_784:
	cmp	w8, #1
	cset	w1, eq
.Ltmp707:
	mov	x0, x19
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp708:
// %bb.785:
.Ltmp709:
	mov	x19, x0
	add	x0, sp, #136
	bl	_ZNSt10filesystem9file_sizeERKNS_7__cxx114pathE
	mov	x1, x0
.Ltmp710:
// %bb.786:
.Ltmp711:
	mov	x0, x19
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp712:
// %bb.787:
.Ltmp713:
	mov	x19, x0
	adrp	x1, .L.str.46
	add	x1, x1, :lo12:.L.str.46
	add	x0, sp, #304
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp714:
// %bb.788:
.Ltmp716:
	add	x0, sp, #88
	add	x1, sp, #304
	bl	_ZNSt10filesystem7__cxx114pathC2ERKS1_
.Ltmp717:
// %bb.789:
	strb	wzr, [sp, #128]
.Ltmp719:
	add	x0, sp, #88
	bl	_ZNSt10filesystem14symlink_statusERKNS_7__cxx114pathE
.Ltmp720:
// %bb.790:
	strb	w0, [sp, #128]
	add	x0, sp, #136
	add	x1, sp, #88
	bl	_ZNKSt10filesystem7__cxx114path7compareERKS1_
	lsr	w1, w0, #31
.Ltmp722:
	mov	x0, x19
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp723:
// %bb.791:
.Ltmp724:
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp725:
// %bb.792:
	ldr	x1, [sp, #120]
	add	x19, sp, #88
	cbz	x1, .LBB0_794
// %bb.793:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_794:
	ldr	x0, [sp, #88]
	add	x8, x19, #16
	str	xzr, [sp, #120]
	cmp	x0, x8
	b.eq	.LBB0_796
// %bb.795:
	bl	_ZdlPv
.LBB0_796:
	ldr	x1, [sp, #336]
	add	x19, sp, #304
	cbz	x1, .LBB0_798
// %bb.797:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_798:
	ldr	x0, [sp, #304]
	add	x8, x19, #16
	str	xzr, [sp, #336]
	cmp	x0, x8
	b.eq	.LBB0_800
// %bb.799:
	bl	_ZdlPv
.LBB0_800:
.Ltmp727:
	adrp	x1, .L.str.36
	add	x1, x1, :lo12:.L.str.36
	add	x0, sp, #88
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp728:
// %bb.801:
.Ltmp730:
	add	x0, sp, #88
	bl	_ZNSt10filesystem10remove_allERKNS_7__cxx114pathE
	mov	x1, x0
.Ltmp731:
// %bb.802:
.Ltmp732:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp733:
// %bb.803:
.Ltmp734:
	adrp	x1, .L.str.47
	add	x1, x1, :lo12:.L.str.47
	mov	w2, #1                          // =0x1
	mov	x19, x0
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp735:
// %bb.804:
.Ltmp737:
	adrp	x1, .L.str.23
	add	x1, x1, :lo12:.L.str.23
	add	x0, sp, #304
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp738:
// %bb.805:
.Ltmp740:
	add	x0, sp, #304
	bl	_ZNSt10filesystem10remove_allERKNS_7__cxx114pathE
	mov	x1, x0
.Ltmp741:
// %bb.806:
.Ltmp742:
	mov	x0, x19
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp743:
// %bb.807:
.Ltmp744:
	adrp	x1, .L.str.47
	add	x1, x1, :lo12:.L.str.47
	mov	w2, #1                          // =0x1
	mov	x19, x0
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp745:
// %bb.808:
.Ltmp747:
	adrp	x1, .L.str.36
	add	x1, x1, :lo12:.L.str.36
	add	x0, sp, #264
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp748:
// %bb.809:
.Ltmp750:
	add	x0, sp, #264
	bl	_ZNSt10filesystem6statusERKNS_7__cxx114pathE
.Ltmp751:
// %bb.810:
	ands	x8, x0, #0xff
	cset	w9, ne
	cmp	x8, #255
	csel	w1, wzr, w9, eq
.Ltmp752:
	mov	x0, x19
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp753:
// %bb.811:
.Ltmp754:
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp755:
// %bb.812:
	ldr	x1, [sp, #296]
	add	x19, sp, #264
	cbz	x1, .LBB0_814
// %bb.813:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_814:
	ldr	x0, [sp, #264]
	add	x8, x19, #16
	str	xzr, [sp, #296]
	cmp	x0, x8
	b.eq	.LBB0_816
// %bb.815:
	bl	_ZdlPv
.LBB0_816:
	ldr	x1, [sp, #336]
	add	x19, sp, #304
	cbz	x1, .LBB0_818
// %bb.817:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_818:
	ldr	x0, [sp, #304]
	add	x8, x19, #16
	str	xzr, [sp, #336]
	cmp	x0, x8
	b.eq	.LBB0_820
// %bb.819:
	bl	_ZdlPv
.LBB0_820:
	ldr	x1, [sp, #120]
	add	x19, sp, #88
	cbz	x1, .LBB0_822
// %bb.821:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_822:
	ldr	x0, [sp, #88]
	add	x8, x19, #16
	str	xzr, [sp, #120]
	cmp	x0, x8
	b.eq	.LBB0_824
// %bb.823:
	bl	_ZdlPv
.LBB0_824:
.Ltmp757:
	adrp	x1, .L.str.48
	add	x1, x1, :lo12:.L.str.48
	add	x0, sp, #88
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp758:
// %bb.825:
.Ltmp760:
	add	x0, sp, #88
	add	x19, sp, #88
	bl	_ZNSt10filesystem12current_pathERKNS_7__cxx114pathE
.Ltmp761:
// %bb.826:
	ldr	x1, [sp, #120]
	cbz	x1, .LBB0_828
// %bb.827:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_828:
	ldr	x0, [sp, #88]
	add	x8, sp, #88
	str	xzr, [sp, #120]
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_830
// %bb.829:
	bl	_ZdlPv
.LBB0_830:
.Ltmp763:
	add	x0, sp, #512
	bl	_ZNSt10filesystem10remove_allERKNS_7__cxx114pathE
.Ltmp764:
// %bb.831:
	cmp	x0, #10
	cset	w1, hi
.Ltmp765:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp766:
// %bb.832:
.Ltmp767:
	mov	x19, x0
	add	x0, sp, #512
	bl	_ZNSt10filesystem6statusERKNS_7__cxx114pathE
.Ltmp768:
// %bb.833:
	ands	x8, x0, #0xff
	cset	w9, ne
	cmp	x8, #255
	csel	w1, wzr, w9, eq
.Ltmp769:
	mov	x0, x19
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp770:
// %bb.834:
.Ltmp771:
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp772:
// %bb.835:
.Ltmp774:
	adrp	x1, .L.str.49
	add	x1, x1, :lo12:.L.str.49
	add	x0, sp, #304
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE
.Ltmp775:
// %bb.836:
.Ltmp777:
	add	x8, sp, #88
	add	x0, sp, #304
	bl	_ZNKSt10filesystem7__cxx114path16lexically_normalEv
.Ltmp778:
// %bb.837:
.Ltmp780:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	add	x1, sp, #88
	bl	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Ltmp781:
// %bb.838:
.Ltmp783:
	mov	x19, x0
	adrp	x1, .L.str.50
	add	x1, x1, :lo12:.L.str.50
	add	x0, sp, #48
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp784:
// %bb.839:
.Ltmp786:
	adrp	x1, .L.str.51
	add	x1, x1, :lo12:.L.str.51
	add	x0, sp, #8
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp787:
// %bb.840:
.Ltmp789:
	add	x8, sp, #264
	add	x0, sp, #48
	add	x1, sp, #8
	bl	_ZNKSt10filesystem7__cxx114path18lexically_relativeERKS1_
.Ltmp790:
// %bb.841:
.Ltmp792:
	add	x1, sp, #264
	mov	x0, x19
	bl	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Ltmp793:
// %bb.842:
.Ltmp794:
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp795:
// %bb.843:
	ldr	x1, [sp, #296]
	add	x19, sp, #264
	cbz	x1, .LBB0_845
// %bb.844:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_845:
	ldr	x0, [sp, #264]
	add	x8, x19, #16
	str	xzr, [sp, #296]
	cmp	x0, x8
	b.eq	.LBB0_847
// %bb.846:
	bl	_ZdlPv
.LBB0_847:
	ldr	x1, [sp, #40]
	add	x19, sp, #8
	cbz	x1, .LBB0_849
// %bb.848:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_849:
	ldr	x0, [sp, #8]
	add	x8, x19, #16
	str	xzr, [sp, #40]
	cmp	x0, x8
	b.eq	.LBB0_851
// %bb.850:
	bl	_ZdlPv
.LBB0_851:
	ldr	x1, [sp, #80]
	add	x19, sp, #48
	cbz	x1, .LBB0_853
// %bb.852:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_853:
	ldr	x0, [sp, #48]
	add	x8, x19, #16
	str	xzr, [sp, #80]
	cmp	x0, x8
	b.eq	.LBB0_855
// %bb.854:
	bl	_ZdlPv
.LBB0_855:
	ldr	x1, [sp, #120]
	add	x19, sp, #88
	cbz	x1, .LBB0_857
// %bb.856:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_857:
	ldr	x0, [sp, #88]
	add	x8, x19, #16
	str	xzr, [sp, #120]
	cmp	x0, x8
	b.eq	.LBB0_859
// %bb.858:
	bl	_ZdlPv
.LBB0_859:
	ldr	x1, [sp, #336]
	add	x19, sp, #304
	cbz	x1, .LBB0_861
// %bb.860:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_861:
	ldr	x0, [sp, #304]
	add	x8, x19, #16
	str	xzr, [sp, #336]
	cmp	x0, x8
	b.eq	.LBB0_863
// %bb.862:
	bl	_ZdlPv
.LBB0_863:
	ldr	x1, [sp, #168]
	add	x19, sp, #136
	cbz	x1, .LBB0_865
// %bb.864:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_865:
	ldr	x0, [sp, #136]
	add	x8, x19, #16
	str	xzr, [sp, #168]
	cmp	x0, x8
	b.eq	.LBB0_867
// %bb.866:
	bl	_ZdlPv
.LBB0_867:
	ldp	x19, x20, [sp, #216]
	cmp	x19, x20
	b.ne	.LBB0_876
// %bb.868:
	cbz	x19, .LBB0_870
.LBB0_869:
	mov	x0, x19
	bl	_ZdlPv
.LBB0_870:
	ldr	x1, [sp, #544]
	add	x19, sp, #512
	cbz	x1, .LBB0_872
// %bb.871:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_872:
	ldr	x0, [sp, #512]
	add	x8, x19, #16
	str	xzr, [sp, #544]
	cmp	x0, x8
	b.eq	.LBB0_874
// %bb.873:
	bl	_ZdlPv
.LBB0_874:
	mov	w0, wzr
	add	sp, sp, #1376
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
.LBB0_875:                              //   in Loop: Header=BB0_876 Depth=1
	.cfi_restore_state
	add	x19, x19, #16
	cmp	x19, x20
	b.eq	.LBB0_878
.LBB0_876:                              // =>This Inner Loop Header: Depth=1
	ldr	x0, [x19], #16
	cmp	x0, x19
	b.eq	.LBB0_875
// %bb.877:                             //   in Loop: Header=BB0_876 Depth=1
	bl	_ZdlPv
	b	.LBB0_875
.LBB0_878:
	ldr	x19, [sp, #216]
	cbnz	x19, .LBB0_869
	b	.LBB0_870
.LBB0_879:
	add	x1, x19, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.ne	.LBB0_358
.LBB0_880:
	mov	x0, x19
	bl	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
	b	.LBB0_358
.LBB0_881:
	add	x1, x19, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.ne	.LBB0_415
.LBB0_882:
	mov	x0, x19
	bl	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
	b	.LBB0_415
.LBB0_883:
.Ltmp678:
	bl	_ZSt17__throw_bad_allocv
.Ltmp679:
// %bb.884:
.LBB0_885:
.Ltmp682:
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	bl	_ZSt19__throw_logic_errorPKc
.Ltmp683:
// %bb.886:
.LBB0_887:
.Ltmp680:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	_ZSt20__throw_length_errorPKc
.Ltmp681:
// %bb.888:
.LBB0_889:
.Ltmp334:
	mov	x19, x0
	add	x0, sp, #344
	b	.LBB0_1154
.LBB0_890:
.Ltmp325:
	mov	x19, x0
	add	x0, sp, #384
	bl	_ZNSt10filesystem7__cxx1118directory_iteratorD2Ev
	b	.LBB0_1155
.LBB0_891:
.Ltmp300:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_892:
.Ltmp286:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_893:
.Ltmp280:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_894:
.Ltmp791:
	mov	x19, x0
	b	.LBB0_1108
.LBB0_895:
.Ltmp788:
	mov	x19, x0
	b	.LBB0_1109
.LBB0_896:
.Ltmp785:
	mov	x19, x0
	b	.LBB0_1110
.LBB0_897:
.Ltmp782:
	mov	x19, x0
	b	.LBB0_1110
.LBB0_898:
.Ltmp779:
	mov	x19, x0
	b	.LBB0_1112
.LBB0_899:
.Ltmp776:
	b	.LBB0_1172
.LBB0_900:
.Ltmp762:
	b	.LBB0_1142
.LBB0_901:
.Ltmp759:
	b	.LBB0_1172
.LBB0_902:
.Ltmp749:
	b	.LBB0_1139
.LBB0_903:
.Ltmp739:
	b	.LBB0_1142
.LBB0_904:
.Ltmp729:
	b	.LBB0_1172
.LBB0_905:
.Ltmp721:
	mov	x19, x0
	b	.LBB0_1110
.LBB0_906:
.Ltmp718:
	mov	x19, x0
	b	.LBB0_1112
.LBB0_907:
.Ltmp715:
	b	.LBB0_1172
.LBB0_908:
.Ltmp698:
	mov	x19, x0
	add	x0, sp, #136
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_910
.LBB0_909:
.Ltmp695:
	mov	x19, x0
.LBB0_910:
	add	x0, sp, #88
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1183
.LBB0_911:
.Ltmp692:
	mov	x19, x0
	b	.LBB0_1183
.LBB0_912:
.Ltmp654:
	mov	x19, x0
	add	x0, sp, #136
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1183
.LBB0_913:
.Ltmp651:
	mov	x19, x0
	b	.LBB0_1183
.LBB0_914:
.Ltmp633:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_915:
.Ltmp630:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_916:
.Ltmp620:
	b	.LBB0_1123
.LBB0_917:
.Ltmp617:
	mov	x19, x0
	b	.LBB0_1150
.LBB0_918:
.Ltmp609:
	b	.LBB0_1152
.LBB0_919:
.Ltmp606:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_920:
.Ltmp598:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_921:
.Ltmp595:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_922:
.Ltmp592:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_923:
.Ltmp579:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_924:
.Ltmp571:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_925:
.Ltmp568:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_926:
.Ltmp565:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_927:
.Ltmp562:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_928:
.Ltmp559:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_929:
.Ltmp556:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_930:
.Ltmp553:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_931:
.Ltmp550:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_932:
.Ltmp547:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_933:
.Ltmp544:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_934:
.Ltmp541:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_935:
.Ltmp538:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_936:
.Ltmp535:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_937:
.Ltmp532:
	mov	x19, x0
	add	x0, sp, #88
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_939
.LBB0_938:
.Ltmp529:
	mov	x19, x0
.LBB0_939:
	ldr	x0, [sp, #264]
	add	x8, sp, #264
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_942
// %bb.940:
	bl	_ZdlPv
	b	.LBB0_942
.LBB0_941:
.Ltmp526:
	mov	x19, x0
.LBB0_942:
	add	x0, sp, #136
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_944
.LBB0_943:
.Ltmp523:
	mov	x19, x0
.LBB0_944:
	ldr	x0, [sp, #304]
	add	x8, sp, #304
	add	x8, x8, #16
	cmp	x0, x8
	b.eq	.LBB0_1155
// %bb.945:
	bl	_ZdlPv
	b	.LBB0_1155
.LBB0_946:
.Ltmp520:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_947:
.Ltmp517:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_948:
.Ltmp514:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_949:
.Ltmp511:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_950:
.Ltmp508:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_951:
.Ltmp505:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_952:
.Ltmp502:
	b	.LBB0_1152
.LBB0_953:
.Ltmp499:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_954:
.Ltmp496:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_955:
.Ltmp493:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_956:
.Ltmp490:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_957:
.Ltmp487:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_958:
.Ltmp484:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_959:
.Ltmp481:
	b	.LBB0_1152
.LBB0_960:
.Ltmp478:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_961:
.Ltmp475:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_962:
.Ltmp472:
	b	.LBB0_1152
.LBB0_963:
.Ltmp469:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_964:
.Ltmp466:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_965:
.Ltmp463:
	b	.LBB0_1152
.LBB0_966:
.Ltmp460:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_967:
.Ltmp457:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_968:
.Ltmp454:
	b	.LBB0_1152
.LBB0_969:
.Ltmp451:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_970:
.Ltmp448:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_971:
.Ltmp440:
	mov	x19, x0
	b	.LBB0_1150
.LBB0_972:
.Ltmp437:
	b	.LBB0_1152
.LBB0_973:
.Ltmp429:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_974:
.Ltmp426:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_975:
.Ltmp423:
	ldr	x8, [sp, #48]
	add	x9, sp, #48
	mov	x19, x0
	add	x9, x9, #16
	cmp	x8, x9
	b.eq	.LBB0_1147
// %bb.976:
	mov	x0, x8
	bl	_ZdlPv
	b	.LBB0_1147
.LBB0_977:
.Ltmp420:
	b	.LBB0_1146
.LBB0_978:
.Ltmp417:
	b	.LBB0_1123
.LBB0_979:
.Ltmp409:
	mov	x19, x0
	b	.LBB0_1150
.LBB0_980:
.Ltmp406:
	b	.LBB0_1152
.LBB0_981:
.Ltmp389:
	mov	x19, x0
	add	x0, sp, #552
	mov	x20, x1
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_986
.LBB0_982:
.Ltmp354:
	mov	x19, x0
	add	x0, sp, #552
	mov	x20, x1
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_991
.LBB0_983:
.Ltmp343:
	mov	x19, x0
	add	x0, sp, #552
	mov	x20, x1
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_993
.LBB0_984:
.Ltmp398:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_985:
.Ltmp386:
	mov	x20, x1
	mov	x19, x0
.LBB0_986:
	sub	x0, x29, #48
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_996
.LBB0_987:
.Ltmp378:
	mov	x19, x0
	sub	x0, x29, #128
	mov	x20, x1
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_999
.LBB0_988:
.Ltmp370:
	mov	x19, x0
	sub	x0, x29, #184
	mov	x20, x1
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1002
.LBB0_989:
.Ltmp362:
	mov	x19, x0
	sub	x0, x29, #224
	mov	x20, x1
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1005
.LBB0_990:
.Ltmp351:
	mov	x20, x1
	mov	x19, x0
.LBB0_991:
	add	x0, sp, #1112
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1008
.LBB0_992:
.Ltmp340:
	mov	x20, x1
	mov	x19, x0
.LBB0_993:
	add	x0, sp, #1072
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1011
.LBB0_994:
.Ltmp395:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_995:
.Ltmp383:
	mov	x20, x1
	mov	x19, x0
.LBB0_996:
	cmp	w20, #1
	b.ne	.LBB0_1184
// %bb.997:
	mov	x0, x19
	bl	__cxa_begin_catch
	ldr	x8, [x0]
	mov	x19, x0
	ldr	x8, [x8, #16]
	blr	x8
	mov	x20, x0
	mov	x0, x19
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path1Ev
	ldr	x21, [x0]
	mov	x0, x19
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path2Ev
	ldr	w4, [x19, #16]
	ldr	x3, [x0]
	adrp	x0, .L.str.65
	add	x0, x0, :lo12:.L.str.65
	mov	x1, x20
	mov	x2, x21
	bl	printf
.Ltmp390:
	bl	__cxa_end_catch
.Ltmp391:
	b	.LBB0_443
.LBB0_998:
.Ltmp375:
	mov	x20, x1
	mov	x19, x0
.LBB0_999:
	cmp	w20, #1
	b.ne	.LBB0_1184
// %bb.1000:
	mov	x0, x19
	bl	__cxa_begin_catch
	ldr	x8, [x0]
	mov	x19, x0
	ldr	x8, [x8, #16]
	blr	x8
	mov	x20, x0
	mov	x0, x19
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path1Ev
	ldr	x21, [x0]
	mov	x0, x19
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path2Ev
	ldr	w4, [x19, #16]
	ldr	x3, [x0]
	adrp	x0, .L.str.65
	add	x0, x0, :lo12:.L.str.65
	mov	x1, x20
	mov	x2, x21
	bl	printf
.Ltmp379:
	bl	__cxa_end_catch
.Ltmp380:
	b	.LBB0_431
.LBB0_1001:
.Ltmp367:
	mov	x20, x1
	mov	x19, x0
.LBB0_1002:
	cmp	w20, #1
	b.ne	.LBB0_1184
// %bb.1003:
	mov	x0, x19
	bl	__cxa_begin_catch
	ldr	x8, [x0]
	mov	x19, x0
	ldr	x8, [x8, #16]
	blr	x8
	mov	x20, x0
	mov	x0, x19
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path1Ev
	ldr	x21, [x0]
	mov	x0, x19
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path2Ev
	ldr	w4, [x19, #16]
	ldr	x3, [x0]
	adrp	x0, .L.str.65
	add	x0, x0, :lo12:.L.str.65
	mov	x1, x20
	mov	x2, x21
	bl	printf
.Ltmp371:
	bl	__cxa_end_catch
.Ltmp372:
	b	.LBB0_420
.LBB0_1004:
.Ltmp359:
	mov	x20, x1
	mov	x19, x0
.LBB0_1005:
	cmp	w20, #1
	b.ne	.LBB0_1184
// %bb.1006:
	mov	x0, x19
	bl	__cxa_begin_catch
	ldr	x8, [x0]
	mov	x19, x0
	ldr	x8, [x8, #16]
	blr	x8
	mov	x20, x0
	mov	x0, x19
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path1Ev
	ldr	x21, [x0]
	mov	x0, x19
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path2Ev
	ldr	w4, [x19, #16]
	ldr	x3, [x0]
	adrp	x0, .L.str.65
	add	x0, x0, :lo12:.L.str.65
	mov	x1, x20
	mov	x2, x21
	bl	printf
.Ltmp363:
	bl	__cxa_end_catch
.Ltmp364:
	b	.LBB0_408
.LBB0_1007:
.Ltmp348:
	mov	x20, x1
	mov	x19, x0
.LBB0_1008:
	cmp	w20, #1
	b.ne	.LBB0_1184
// %bb.1009:
	mov	x0, x19
	bl	__cxa_begin_catch
	ldr	x8, [x0]
	mov	x19, x0
	ldr	x8, [x8, #16]
	blr	x8
	mov	x20, x0
	mov	x0, x19
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path1Ev
	ldr	x21, [x0]
	mov	x0, x19
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path2Ev
	ldr	w4, [x19, #16]
	ldr	x3, [x0]
	adrp	x0, .L.str.65
	add	x0, x0, :lo12:.L.str.65
	mov	x1, x20
	mov	x2, x21
	bl	printf
.Ltmp355:
	bl	__cxa_end_catch
.Ltmp356:
	b	.LBB0_401
.LBB0_1010:
.Ltmp337:
	mov	x20, x1
	mov	x19, x0
.LBB0_1011:
	cmp	w20, #1
	b.ne	.LBB0_1184
// %bb.1012:
	mov	x0, x19
	bl	__cxa_begin_catch
	ldr	x8, [x0]
	mov	x19, x0
	ldr	x8, [x8, #16]
	blr	x8
	mov	x20, x0
	mov	x0, x19
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path1Ev
	ldr	x21, [x0]
	mov	x0, x19
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path2Ev
	ldr	w4, [x19, #16]
	ldr	x3, [x0]
	adrp	x0, .L.str.65
	add	x0, x0, :lo12:.L.str.65
	mov	x1, x20
	mov	x2, x21
	bl	printf
.Ltmp344:
	bl	__cxa_end_catch
.Ltmp345:
	b	.LBB0_389
.LBB0_1013:
.Ltmp331:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_1014:
.Ltmp328:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_1015:
.Ltmp322:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_1016:
.Ltmp319:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_1017:
.Ltmp309:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_1018:
.Ltmp306:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_1019:
.Ltmp303:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_1020:
.Ltmp297:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_1021:
.Ltmp289:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_1022:
.Ltmp283:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_1023:
.Ltmp277:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_1024:
.Ltmp269:
	mov	x19, x0
	b	.LBB0_1126
.LBB0_1025:
.Ltmp266:
	mov	x19, x0
	b	.LBB0_1127
.LBB0_1026:
.Ltmp263:
	mov	x19, x0
	b	.LBB0_1128
.LBB0_1027:
.Ltmp260:
	mov	x19, x0
	b	.LBB0_1128
.LBB0_1028:
.Ltmp257:
	mov	x19, x0
	b	.LBB0_1129
.LBB0_1029:
.Ltmp254:
	mov	x19, x0
	b	.LBB0_1130
.LBB0_1030:
.Ltmp251:
	mov	x19, x0
	b	.LBB0_1131
.LBB0_1031:
.Ltmp248:
	mov	x19, x0
	b	.LBB0_1131
.LBB0_1032:
.Ltmp245:
	mov	x19, x0
	b	.LBB0_1132
.LBB0_1033:
.Ltmp242:
	b	.LBB0_1163
.LBB0_1034:
.Ltmp239:
	b	.LBB0_1163
.LBB0_1035:
.Ltmp236:
	mov	x19, x0
	b	.LBB0_1165
.LBB0_1036:
.Ltmp233:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_1037:
.Ltmp223:
	mov	x19, x0
	b	.LBB0_1157
.LBB0_1038:
.Ltmp220:
	mov	x19, x0
	b	.LBB0_1158
.LBB0_1039:
.Ltmp212:
	mov	x19, x0
	b	.LBB0_1159
.LBB0_1040:
.Ltmp209:
	mov	x19, x0
	b	.LBB0_1160
.LBB0_1041:
.Ltmp201:
	mov	x19, x0
	b	.LBB0_1161
.LBB0_1042:
.Ltmp198:
	b	.LBB0_1163
.LBB0_1043:
.Ltmp195:
	b	.LBB0_1163
.LBB0_1044:
.Ltmp192:
	mov	x19, x0
	b	.LBB0_1165
.LBB0_1045:
.Ltmp189:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_1046:
.Ltmp186:
	mov	x19, x0
	sub	x0, x29, #88
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1058
.LBB0_1047:
.Ltmp183:
	b	.LBB0_1057
.LBB0_1048:
.Ltmp180:
	b	.LBB0_1057
.LBB0_1049:
.Ltmp177:
	mov	x19, x0
	b	.LBB0_1150
.LBB0_1050:
.Ltmp174:
	mov	x19, x0
	b	.LBB0_1150
.LBB0_1051:
.Ltmp171:
	b	.LBB0_1152
.LBB0_1052:
.Ltmp168:
	b	.LBB0_1152
.LBB0_1053:
.Ltmp165:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_1054:
.Ltmp162:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_1055:
.Ltmp159:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_1056:
.Ltmp156:
.LBB0_1057:
	mov	x19, x0
.LBB0_1058:
	sub	x0, x29, #48
	b	.LBB0_1149
.LBB0_1059:
.Ltmp153:
	mov	x19, x0
	b	.LBB0_1150
.LBB0_1060:
.Ltmp150:
	mov	x19, x0
	b	.LBB0_1150
.LBB0_1061:
.Ltmp147:
	b	.LBB0_1152
.LBB0_1062:
.Ltmp144:
	b	.LBB0_1152
.LBB0_1063:
.Ltmp141:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_1064:
.Ltmp138:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_1065:
.Ltmp135:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_1066:
.Ltmp132:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_1067:
.Ltmp129:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_1068:
.Ltmp126:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_1069:
.Ltmp123:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_1070:
.Ltmp120:
	b	.LBB0_1152
.LBB0_1071:
.Ltmp117:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_1072:
.Ltmp114:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_1073:
.Ltmp111:
	b	.LBB0_1152
.LBB0_1074:
.Ltmp108:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_1075:
.Ltmp105:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_1076:
.Ltmp102:
	b	.LBB0_1152
.LBB0_1077:
.Ltmp99:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_1078:
.Ltmp96:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_1079:
.Ltmp93:
	b	.LBB0_1152
.LBB0_1080:
.Ltmp90:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_1081:
.Ltmp87:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_1082:
.Ltmp84:
	mov	x19, x0
	add	x0, sp, #552
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	b	.LBB0_1084
.LBB0_1083:
.Ltmp81:
	mov	x19, x0
.LBB0_1084:
	ldr	x0, [sp, #400]
	cmp	x0, x20
	b.ne	.LBB0_1093
	b	.LBB0_1165
.LBB0_1085:
.Ltmp78:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_1086:
.Ltmp75:
	mov	x19, x0
	add	x0, sp, #552
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	b	.LBB0_1088
.LBB0_1087:
.Ltmp72:
	mov	x19, x0
.LBB0_1088:
	ldr	x0, [sp, #432]
	cmp	x0, x20
	b.ne	.LBB0_1093
	b	.LBB0_1165
.LBB0_1089:
.Ltmp69:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_1090:
.Ltmp66:
	mov	x19, x0
	add	x0, sp, #552
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	b	.LBB0_1092
.LBB0_1091:
.Ltmp63:
	mov	x19, x0
.LBB0_1092:
	ldr	x0, [sp, #464]
	cmp	x0, x20
	b.eq	.LBB0_1165
.LBB0_1093:
	bl	_ZdlPv
	b	.LBB0_1165
.LBB0_1094:
.Ltmp60:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_1095:
.Ltmp52:
	mov	x19, x0
	b	.LBB0_1136
.LBB0_1096:
.Ltmp49:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_1097:
.Ltmp46:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_1098:
.Ltmp43:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_1099:
.Ltmp31:
	b	.LBB0_1163
.LBB0_1100:
.Ltmp28:
	mov	x19, x0
	b	.LBB0_1165
.LBB0_1101:
.Ltmp25:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_1102:
.Ltmp8:
	mov	x19, x0
	add	x0, sp, #512
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1104
.LBB0_1103:
.Ltmp5:
	mov	x19, x0
.LBB0_1104:
	add	x0, sp, #136
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	add	x0, sp, #552
	b	.LBB0_1185
.LBB0_1105:
.Ltmp2:
	mov	x19, x0
	add	x0, sp, #552
	b	.LBB0_1185
.LBB0_1106:
.Ltmp294:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_1107:
.Ltmp796:
	mov	x19, x0
	add	x0, sp, #264
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1108:
	add	x0, sp, #8
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1109:
	add	x0, sp, #48
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1110:
	add	x0, sp, #88
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1112
.LBB0_1111:
.Ltmp726:
	mov	x19, x0
	add	x0, sp, #88
	bl	_ZNSt10filesystem7__cxx1115directory_entryD2Ev
.LBB0_1112:
	add	x0, sp, #304
	b	.LBB0_1144
.LBB0_1113:
.Ltmp689:
	mov	x19, x0
	b	.LBB0_1183
.LBB0_1114:
.Ltmp614:
	mov	x19, x0
	b	.LBB0_1150
.LBB0_1115:
.Ltmp603:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_1116:
.Ltmp589:
	b	.LBB0_1152
.LBB0_1117:
.Ltmp584:
	b	.LBB0_1152
.LBB0_1118:
.Ltmp576:
	mov	x19, x0
	b	.LBB0_1155
.LBB0_1119:
.Ltmp445:
	ldr	x8, [sp, #304]
	add	x9, sp, #304
	mov	x19, x0
	add	x9, x9, #16
	cmp	x8, x9
	b.eq	.LBB0_1150
// %bb.1120:
	mov	x0, x8
	bl	_ZdlPv
	b	.LBB0_1150
.LBB0_1121:
.Ltmp434:
	b	.LBB0_1152
.LBB0_1122:
.Ltmp414:
.LBB0_1123:
	mov	x19, x0
	b	.LBB0_1148
.LBB0_1124:
.Ltmp403:
	b	.LBB0_1152
.LBB0_1125:
.Ltmp274:
	mov	x19, x0
	sub	x0, x29, #224
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1126:
	add	x0, sp, #1072
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1127:
	add	x0, sp, #1112
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1128:
	sub	x0, x29, #88
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1129:
	sub	x0, x29, #184
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1130:
	sub	x0, x29, #128
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1131:
	add	x0, sp, #88
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1132:
	sub	x0, x29, #48
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1164
.LBB0_1133:
.Ltmp217:
	mov	x19, x0
	b	.LBB0_1158
.LBB0_1134:
.Ltmp206:
	mov	x19, x0
	b	.LBB0_1160
.LBB0_1135:
.Ltmp57:
	mov	x19, x0
	add	x0, sp, #136
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1136:
	add	x0, sp, #88
	b	.LBB0_1154
.LBB0_1137:
.Ltmp756:
	mov	x19, x0
	add	x0, sp, #264
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1140
.LBB0_1138:
.Ltmp746:
.LBB0_1139:
	mov	x19, x0
.LBB0_1140:
	add	x0, sp, #304
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1143
.LBB0_1141:
.Ltmp736:
.LBB0_1142:
	mov	x19, x0
.LBB0_1143:
	add	x0, sp, #88
.LBB0_1144:
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1173
.LBB0_1145:
.Ltmp627:
.LBB0_1146:
	mov	x19, x0
.LBB0_1147:
	add	x0, sp, #264
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1148:
	add	x0, sp, #304
.LBB0_1149:
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1150:
	add	x0, sp, #88
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1153
.LBB0_1151:
.Ltmp316:
.LBB0_1152:
	mov	x19, x0
.LBB0_1153:
	add	x0, sp, #136
.LBB0_1154:
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1155:
	add	x0, sp, #552
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1184
.LBB0_1156:
.Ltmp230:
	mov	x19, x0
	sub	x0, x29, #224
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1157:
	sub	x0, x29, #184
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1158:
	sub	x0, x29, #128
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1159:
	sub	x0, x29, #88
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1160:
	sub	x0, x29, #48
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1161:
	add	x0, sp, #88
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1164
.LBB0_1162:
.Ltmp38:
.LBB0_1163:
	mov	x19, x0
.LBB0_1164:
	add	x0, sp, #552
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1165:
	add	x0, sp, #136
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1184
.LBB0_1166:
.Ltmp672:
	ldr	x8, [sp, #136]
	cmp	x8, x19
	mov	x19, x0
	b.eq	.LBB0_1182
// %bb.1167:
	mov	x0, x8
	bl	_ZdlPv
	b	.LBB0_1182
.LBB0_1168:
.Ltmp669:
	b	.LBB0_1181
.LBB0_1169:
.Ltmp648:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_1170:
.Ltmp392:
	mov	x19, x0
	b	.LBB0_1184
.LBB0_1171:
.Ltmp773:
.LBB0_1172:
	mov	x19, x0
.LBB0_1173:
	add	x0, sp, #136
	bl	_ZNSt10filesystem7__cxx1115directory_entryD2Ev
	b	.LBB0_1183
.LBB0_1174:
.Ltmp666:
	b	.LBB0_1177
.LBB0_1175:
.Ltmp663:
	b	.LBB0_1181
.LBB0_1176:
.Ltmp660:
.LBB0_1177:
	mov	x19, x0
	add	x0, sp, #136
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1182
.LBB0_1178:
.Ltmp657:
	b	.LBB0_1181
.LBB0_1179:
.Ltmp677:
	b	.LBB0_1181
.LBB0_1180:
.Ltmp684:
.LBB0_1181:
	mov	x19, x0
.LBB0_1182:
	add	x0, sp, #304
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev
.LBB0_1183:
	add	x0, sp, #216
	bl	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
.LBB0_1184:
	add	x0, sp, #512
.LBB0_1185:
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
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
	.uleb128 .Ltmp3-.Lfunc_begin0           // >> Call Site 3 <<
	.uleb128 .Ltmp4-.Ltmp3                  //   Call between .Ltmp3 and .Ltmp4
	.uleb128 .Ltmp5-.Lfunc_begin0           //     jumps to .Ltmp5
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp6-.Lfunc_begin0           // >> Call Site 4 <<
	.uleb128 .Ltmp7-.Ltmp6                  //   Call between .Ltmp6 and .Ltmp7
	.uleb128 .Ltmp8-.Lfunc_begin0           //     jumps to .Ltmp8
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp9-.Lfunc_begin0           // >> Call Site 5 <<
	.uleb128 .Ltmp22-.Ltmp9                 //   Call between .Ltmp9 and .Ltmp22
	.uleb128 .Ltmp392-.Lfunc_begin0         //     jumps to .Ltmp392
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp23-.Lfunc_begin0          // >> Call Site 6 <<
	.uleb128 .Ltmp24-.Ltmp23                //   Call between .Ltmp23 and .Ltmp24
	.uleb128 .Ltmp25-.Lfunc_begin0          //     jumps to .Ltmp25
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp26-.Lfunc_begin0          // >> Call Site 7 <<
	.uleb128 .Ltmp27-.Ltmp26                //   Call between .Ltmp26 and .Ltmp27
	.uleb128 .Ltmp28-.Lfunc_begin0          //     jumps to .Ltmp28
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp29-.Lfunc_begin0          // >> Call Site 8 <<
	.uleb128 .Ltmp30-.Ltmp29                //   Call between .Ltmp29 and .Ltmp30
	.uleb128 .Ltmp31-.Lfunc_begin0          //     jumps to .Ltmp31
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp32-.Lfunc_begin0          // >> Call Site 9 <<
	.uleb128 .Ltmp37-.Ltmp32                //   Call between .Ltmp32 and .Ltmp37
	.uleb128 .Ltmp38-.Lfunc_begin0          //     jumps to .Ltmp38
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp39-.Lfunc_begin0          // >> Call Site 10 <<
	.uleb128 .Ltmp40-.Ltmp39                //   Call between .Ltmp39 and .Ltmp40
	.uleb128 .Ltmp392-.Lfunc_begin0         //     jumps to .Ltmp392
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp41-.Lfunc_begin0          // >> Call Site 11 <<
	.uleb128 .Ltmp42-.Ltmp41                //   Call between .Ltmp41 and .Ltmp42
	.uleb128 .Ltmp43-.Lfunc_begin0          //     jumps to .Ltmp43
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp44-.Lfunc_begin0          // >> Call Site 12 <<
	.uleb128 .Ltmp45-.Ltmp44                //   Call between .Ltmp44 and .Ltmp45
	.uleb128 .Ltmp46-.Lfunc_begin0          //     jumps to .Ltmp46
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp47-.Lfunc_begin0          // >> Call Site 13 <<
	.uleb128 .Ltmp48-.Ltmp47                //   Call between .Ltmp47 and .Ltmp48
	.uleb128 .Ltmp49-.Lfunc_begin0          //     jumps to .Ltmp49
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp50-.Lfunc_begin0          // >> Call Site 14 <<
	.uleb128 .Ltmp51-.Ltmp50                //   Call between .Ltmp50 and .Ltmp51
	.uleb128 .Ltmp52-.Lfunc_begin0          //     jumps to .Ltmp52
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp53-.Lfunc_begin0          // >> Call Site 15 <<
	.uleb128 .Ltmp56-.Ltmp53                //   Call between .Ltmp53 and .Ltmp56
	.uleb128 .Ltmp57-.Lfunc_begin0          //     jumps to .Ltmp57
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp58-.Lfunc_begin0          // >> Call Site 16 <<
	.uleb128 .Ltmp59-.Ltmp58                //   Call between .Ltmp58 and .Ltmp59
	.uleb128 .Ltmp60-.Lfunc_begin0          //     jumps to .Ltmp60
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp61-.Lfunc_begin0          // >> Call Site 17 <<
	.uleb128 .Ltmp62-.Ltmp61                //   Call between .Ltmp61 and .Ltmp62
	.uleb128 .Ltmp63-.Lfunc_begin0          //     jumps to .Ltmp63
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp64-.Lfunc_begin0          // >> Call Site 18 <<
	.uleb128 .Ltmp65-.Ltmp64                //   Call between .Ltmp64 and .Ltmp65
	.uleb128 .Ltmp66-.Lfunc_begin0          //     jumps to .Ltmp66
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp67-.Lfunc_begin0          // >> Call Site 19 <<
	.uleb128 .Ltmp68-.Ltmp67                //   Call between .Ltmp67 and .Ltmp68
	.uleb128 .Ltmp69-.Lfunc_begin0          //     jumps to .Ltmp69
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp70-.Lfunc_begin0          // >> Call Site 20 <<
	.uleb128 .Ltmp71-.Ltmp70                //   Call between .Ltmp70 and .Ltmp71
	.uleb128 .Ltmp72-.Lfunc_begin0          //     jumps to .Ltmp72
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp73-.Lfunc_begin0          // >> Call Site 21 <<
	.uleb128 .Ltmp74-.Ltmp73                //   Call between .Ltmp73 and .Ltmp74
	.uleb128 .Ltmp75-.Lfunc_begin0          //     jumps to .Ltmp75
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp76-.Lfunc_begin0          // >> Call Site 22 <<
	.uleb128 .Ltmp77-.Ltmp76                //   Call between .Ltmp76 and .Ltmp77
	.uleb128 .Ltmp78-.Lfunc_begin0          //     jumps to .Ltmp78
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp79-.Lfunc_begin0          // >> Call Site 23 <<
	.uleb128 .Ltmp80-.Ltmp79                //   Call between .Ltmp79 and .Ltmp80
	.uleb128 .Ltmp81-.Lfunc_begin0          //     jumps to .Ltmp81
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp82-.Lfunc_begin0          // >> Call Site 24 <<
	.uleb128 .Ltmp83-.Ltmp82                //   Call between .Ltmp82 and .Ltmp83
	.uleb128 .Ltmp84-.Lfunc_begin0          //     jumps to .Ltmp84
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp85-.Lfunc_begin0          // >> Call Site 25 <<
	.uleb128 .Ltmp86-.Ltmp85                //   Call between .Ltmp85 and .Ltmp86
	.uleb128 .Ltmp87-.Lfunc_begin0          //     jumps to .Ltmp87
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp88-.Lfunc_begin0          // >> Call Site 26 <<
	.uleb128 .Ltmp89-.Ltmp88                //   Call between .Ltmp88 and .Ltmp89
	.uleb128 .Ltmp90-.Lfunc_begin0          //     jumps to .Ltmp90
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp91-.Lfunc_begin0          // >> Call Site 27 <<
	.uleb128 .Ltmp92-.Ltmp91                //   Call between .Ltmp91 and .Ltmp92
	.uleb128 .Ltmp93-.Lfunc_begin0          //     jumps to .Ltmp93
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp94-.Lfunc_begin0          // >> Call Site 28 <<
	.uleb128 .Ltmp95-.Ltmp94                //   Call between .Ltmp94 and .Ltmp95
	.uleb128 .Ltmp96-.Lfunc_begin0          //     jumps to .Ltmp96
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp97-.Lfunc_begin0          // >> Call Site 29 <<
	.uleb128 .Ltmp98-.Ltmp97                //   Call between .Ltmp97 and .Ltmp98
	.uleb128 .Ltmp99-.Lfunc_begin0          //     jumps to .Ltmp99
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp100-.Lfunc_begin0         // >> Call Site 30 <<
	.uleb128 .Ltmp101-.Ltmp100              //   Call between .Ltmp100 and .Ltmp101
	.uleb128 .Ltmp102-.Lfunc_begin0         //     jumps to .Ltmp102
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp103-.Lfunc_begin0         // >> Call Site 31 <<
	.uleb128 .Ltmp104-.Ltmp103              //   Call between .Ltmp103 and .Ltmp104
	.uleb128 .Ltmp105-.Lfunc_begin0         //     jumps to .Ltmp105
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp106-.Lfunc_begin0         // >> Call Site 32 <<
	.uleb128 .Ltmp107-.Ltmp106              //   Call between .Ltmp106 and .Ltmp107
	.uleb128 .Ltmp108-.Lfunc_begin0         //     jumps to .Ltmp108
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp109-.Lfunc_begin0         // >> Call Site 33 <<
	.uleb128 .Ltmp110-.Ltmp109              //   Call between .Ltmp109 and .Ltmp110
	.uleb128 .Ltmp111-.Lfunc_begin0         //     jumps to .Ltmp111
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp112-.Lfunc_begin0         // >> Call Site 34 <<
	.uleb128 .Ltmp113-.Ltmp112              //   Call between .Ltmp112 and .Ltmp113
	.uleb128 .Ltmp114-.Lfunc_begin0         //     jumps to .Ltmp114
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp115-.Lfunc_begin0         // >> Call Site 35 <<
	.uleb128 .Ltmp116-.Ltmp115              //   Call between .Ltmp115 and .Ltmp116
	.uleb128 .Ltmp117-.Lfunc_begin0         //     jumps to .Ltmp117
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp118-.Lfunc_begin0         // >> Call Site 36 <<
	.uleb128 .Ltmp119-.Ltmp118              //   Call between .Ltmp118 and .Ltmp119
	.uleb128 .Ltmp120-.Lfunc_begin0         //     jumps to .Ltmp120
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp121-.Lfunc_begin0         // >> Call Site 37 <<
	.uleb128 .Ltmp122-.Ltmp121              //   Call between .Ltmp121 and .Ltmp122
	.uleb128 .Ltmp123-.Lfunc_begin0         //     jumps to .Ltmp123
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp124-.Lfunc_begin0         // >> Call Site 38 <<
	.uleb128 .Ltmp125-.Ltmp124              //   Call between .Ltmp124 and .Ltmp125
	.uleb128 .Ltmp126-.Lfunc_begin0         //     jumps to .Ltmp126
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp127-.Lfunc_begin0         // >> Call Site 39 <<
	.uleb128 .Ltmp128-.Ltmp127              //   Call between .Ltmp127 and .Ltmp128
	.uleb128 .Ltmp129-.Lfunc_begin0         //     jumps to .Ltmp129
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp130-.Lfunc_begin0         // >> Call Site 40 <<
	.uleb128 .Ltmp131-.Ltmp130              //   Call between .Ltmp130 and .Ltmp131
	.uleb128 .Ltmp132-.Lfunc_begin0         //     jumps to .Ltmp132
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp133-.Lfunc_begin0         // >> Call Site 41 <<
	.uleb128 .Ltmp134-.Ltmp133              //   Call between .Ltmp133 and .Ltmp134
	.uleb128 .Ltmp135-.Lfunc_begin0         //     jumps to .Ltmp135
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp136-.Lfunc_begin0         // >> Call Site 42 <<
	.uleb128 .Ltmp137-.Ltmp136              //   Call between .Ltmp136 and .Ltmp137
	.uleb128 .Ltmp138-.Lfunc_begin0         //     jumps to .Ltmp138
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp139-.Lfunc_begin0         // >> Call Site 43 <<
	.uleb128 .Ltmp140-.Ltmp139              //   Call between .Ltmp139 and .Ltmp140
	.uleb128 .Ltmp141-.Lfunc_begin0         //     jumps to .Ltmp141
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp142-.Lfunc_begin0         // >> Call Site 44 <<
	.uleb128 .Ltmp143-.Ltmp142              //   Call between .Ltmp142 and .Ltmp143
	.uleb128 .Ltmp144-.Lfunc_begin0         //     jumps to .Ltmp144
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp145-.Lfunc_begin0         // >> Call Site 45 <<
	.uleb128 .Ltmp146-.Ltmp145              //   Call between .Ltmp145 and .Ltmp146
	.uleb128 .Ltmp147-.Lfunc_begin0         //     jumps to .Ltmp147
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp148-.Lfunc_begin0         // >> Call Site 46 <<
	.uleb128 .Ltmp149-.Ltmp148              //   Call between .Ltmp148 and .Ltmp149
	.uleb128 .Ltmp150-.Lfunc_begin0         //     jumps to .Ltmp150
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp151-.Lfunc_begin0         // >> Call Site 47 <<
	.uleb128 .Ltmp152-.Ltmp151              //   Call between .Ltmp151 and .Ltmp152
	.uleb128 .Ltmp153-.Lfunc_begin0         //     jumps to .Ltmp153
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp154-.Lfunc_begin0         // >> Call Site 48 <<
	.uleb128 .Ltmp155-.Ltmp154              //   Call between .Ltmp154 and .Ltmp155
	.uleb128 .Ltmp156-.Lfunc_begin0         //     jumps to .Ltmp156
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp157-.Lfunc_begin0         // >> Call Site 49 <<
	.uleb128 .Ltmp158-.Ltmp157              //   Call between .Ltmp157 and .Ltmp158
	.uleb128 .Ltmp159-.Lfunc_begin0         //     jumps to .Ltmp159
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp160-.Lfunc_begin0         // >> Call Site 50 <<
	.uleb128 .Ltmp161-.Ltmp160              //   Call between .Ltmp160 and .Ltmp161
	.uleb128 .Ltmp162-.Lfunc_begin0         //     jumps to .Ltmp162
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp163-.Lfunc_begin0         // >> Call Site 51 <<
	.uleb128 .Ltmp164-.Ltmp163              //   Call between .Ltmp163 and .Ltmp164
	.uleb128 .Ltmp165-.Lfunc_begin0         //     jumps to .Ltmp165
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp166-.Lfunc_begin0         // >> Call Site 52 <<
	.uleb128 .Ltmp167-.Ltmp166              //   Call between .Ltmp166 and .Ltmp167
	.uleb128 .Ltmp168-.Lfunc_begin0         //     jumps to .Ltmp168
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp169-.Lfunc_begin0         // >> Call Site 53 <<
	.uleb128 .Ltmp170-.Ltmp169              //   Call between .Ltmp169 and .Ltmp170
	.uleb128 .Ltmp171-.Lfunc_begin0         //     jumps to .Ltmp171
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp172-.Lfunc_begin0         // >> Call Site 54 <<
	.uleb128 .Ltmp173-.Ltmp172              //   Call between .Ltmp172 and .Ltmp173
	.uleb128 .Ltmp174-.Lfunc_begin0         //     jumps to .Ltmp174
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp175-.Lfunc_begin0         // >> Call Site 55 <<
	.uleb128 .Ltmp176-.Ltmp175              //   Call between .Ltmp175 and .Ltmp176
	.uleb128 .Ltmp177-.Lfunc_begin0         //     jumps to .Ltmp177
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp178-.Lfunc_begin0         // >> Call Site 56 <<
	.uleb128 .Ltmp179-.Ltmp178              //   Call between .Ltmp178 and .Ltmp179
	.uleb128 .Ltmp180-.Lfunc_begin0         //     jumps to .Ltmp180
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp181-.Lfunc_begin0         // >> Call Site 57 <<
	.uleb128 .Ltmp182-.Ltmp181              //   Call between .Ltmp181 and .Ltmp182
	.uleb128 .Ltmp183-.Lfunc_begin0         //     jumps to .Ltmp183
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp184-.Lfunc_begin0         // >> Call Site 58 <<
	.uleb128 .Ltmp185-.Ltmp184              //   Call between .Ltmp184 and .Ltmp185
	.uleb128 .Ltmp186-.Lfunc_begin0         //     jumps to .Ltmp186
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp187-.Lfunc_begin0         // >> Call Site 59 <<
	.uleb128 .Ltmp188-.Ltmp187              //   Call between .Ltmp187 and .Ltmp188
	.uleb128 .Ltmp189-.Lfunc_begin0         //     jumps to .Ltmp189
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp190-.Lfunc_begin0         // >> Call Site 60 <<
	.uleb128 .Ltmp191-.Ltmp190              //   Call between .Ltmp190 and .Ltmp191
	.uleb128 .Ltmp192-.Lfunc_begin0         //     jumps to .Ltmp192
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp193-.Lfunc_begin0         // >> Call Site 61 <<
	.uleb128 .Ltmp194-.Ltmp193              //   Call between .Ltmp193 and .Ltmp194
	.uleb128 .Ltmp195-.Lfunc_begin0         //     jumps to .Ltmp195
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp196-.Lfunc_begin0         // >> Call Site 62 <<
	.uleb128 .Ltmp197-.Ltmp196              //   Call between .Ltmp196 and .Ltmp197
	.uleb128 .Ltmp198-.Lfunc_begin0         //     jumps to .Ltmp198
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp199-.Lfunc_begin0         // >> Call Site 63 <<
	.uleb128 .Ltmp200-.Ltmp199              //   Call between .Ltmp199 and .Ltmp200
	.uleb128 .Ltmp201-.Lfunc_begin0         //     jumps to .Ltmp201
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp202-.Lfunc_begin0         // >> Call Site 64 <<
	.uleb128 .Ltmp205-.Ltmp202              //   Call between .Ltmp202 and .Ltmp205
	.uleb128 .Ltmp206-.Lfunc_begin0         //     jumps to .Ltmp206
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp207-.Lfunc_begin0         // >> Call Site 65 <<
	.uleb128 .Ltmp208-.Ltmp207              //   Call between .Ltmp207 and .Ltmp208
	.uleb128 .Ltmp209-.Lfunc_begin0         //     jumps to .Ltmp209
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp210-.Lfunc_begin0         // >> Call Site 66 <<
	.uleb128 .Ltmp211-.Ltmp210              //   Call between .Ltmp210 and .Ltmp211
	.uleb128 .Ltmp212-.Lfunc_begin0         //     jumps to .Ltmp212
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp213-.Lfunc_begin0         // >> Call Site 67 <<
	.uleb128 .Ltmp216-.Ltmp213              //   Call between .Ltmp213 and .Ltmp216
	.uleb128 .Ltmp217-.Lfunc_begin0         //     jumps to .Ltmp217
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp218-.Lfunc_begin0         // >> Call Site 68 <<
	.uleb128 .Ltmp219-.Ltmp218              //   Call between .Ltmp218 and .Ltmp219
	.uleb128 .Ltmp220-.Lfunc_begin0         //     jumps to .Ltmp220
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp221-.Lfunc_begin0         // >> Call Site 69 <<
	.uleb128 .Ltmp222-.Ltmp221              //   Call between .Ltmp221 and .Ltmp222
	.uleb128 .Ltmp223-.Lfunc_begin0         //     jumps to .Ltmp223
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp224-.Lfunc_begin0         // >> Call Site 70 <<
	.uleb128 .Ltmp229-.Ltmp224              //   Call between .Ltmp224 and .Ltmp229
	.uleb128 .Ltmp230-.Lfunc_begin0         //     jumps to .Ltmp230
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp231-.Lfunc_begin0         // >> Call Site 71 <<
	.uleb128 .Ltmp232-.Ltmp231              //   Call between .Ltmp231 and .Ltmp232
	.uleb128 .Ltmp233-.Lfunc_begin0         //     jumps to .Ltmp233
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp234-.Lfunc_begin0         // >> Call Site 72 <<
	.uleb128 .Ltmp235-.Ltmp234              //   Call between .Ltmp234 and .Ltmp235
	.uleb128 .Ltmp236-.Lfunc_begin0         //     jumps to .Ltmp236
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp237-.Lfunc_begin0         // >> Call Site 73 <<
	.uleb128 .Ltmp238-.Ltmp237              //   Call between .Ltmp237 and .Ltmp238
	.uleb128 .Ltmp239-.Lfunc_begin0         //     jumps to .Ltmp239
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp240-.Lfunc_begin0         // >> Call Site 74 <<
	.uleb128 .Ltmp241-.Ltmp240              //   Call between .Ltmp240 and .Ltmp241
	.uleb128 .Ltmp242-.Lfunc_begin0         //     jumps to .Ltmp242
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp243-.Lfunc_begin0         // >> Call Site 75 <<
	.uleb128 .Ltmp244-.Ltmp243              //   Call between .Ltmp243 and .Ltmp244
	.uleb128 .Ltmp245-.Lfunc_begin0         //     jumps to .Ltmp245
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp246-.Lfunc_begin0         // >> Call Site 76 <<
	.uleb128 .Ltmp247-.Ltmp246              //   Call between .Ltmp246 and .Ltmp247
	.uleb128 .Ltmp248-.Lfunc_begin0         //     jumps to .Ltmp248
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp249-.Lfunc_begin0         // >> Call Site 77 <<
	.uleb128 .Ltmp250-.Ltmp249              //   Call between .Ltmp249 and .Ltmp250
	.uleb128 .Ltmp251-.Lfunc_begin0         //     jumps to .Ltmp251
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp252-.Lfunc_begin0         // >> Call Site 78 <<
	.uleb128 .Ltmp253-.Ltmp252              //   Call between .Ltmp252 and .Ltmp253
	.uleb128 .Ltmp254-.Lfunc_begin0         //     jumps to .Ltmp254
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp255-.Lfunc_begin0         // >> Call Site 79 <<
	.uleb128 .Ltmp256-.Ltmp255              //   Call between .Ltmp255 and .Ltmp256
	.uleb128 .Ltmp257-.Lfunc_begin0         //     jumps to .Ltmp257
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp258-.Lfunc_begin0         // >> Call Site 80 <<
	.uleb128 .Ltmp259-.Ltmp258              //   Call between .Ltmp258 and .Ltmp259
	.uleb128 .Ltmp260-.Lfunc_begin0         //     jumps to .Ltmp260
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp261-.Lfunc_begin0         // >> Call Site 81 <<
	.uleb128 .Ltmp262-.Ltmp261              //   Call between .Ltmp261 and .Ltmp262
	.uleb128 .Ltmp263-.Lfunc_begin0         //     jumps to .Ltmp263
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp264-.Lfunc_begin0         // >> Call Site 82 <<
	.uleb128 .Ltmp265-.Ltmp264              //   Call between .Ltmp264 and .Ltmp265
	.uleb128 .Ltmp266-.Lfunc_begin0         //     jumps to .Ltmp266
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp267-.Lfunc_begin0         // >> Call Site 83 <<
	.uleb128 .Ltmp268-.Ltmp267              //   Call between .Ltmp267 and .Ltmp268
	.uleb128 .Ltmp269-.Lfunc_begin0         //     jumps to .Ltmp269
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp270-.Lfunc_begin0         // >> Call Site 84 <<
	.uleb128 .Ltmp273-.Ltmp270              //   Call between .Ltmp270 and .Ltmp273
	.uleb128 .Ltmp274-.Lfunc_begin0         //     jumps to .Ltmp274
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp275-.Lfunc_begin0         // >> Call Site 85 <<
	.uleb128 .Ltmp276-.Ltmp275              //   Call between .Ltmp275 and .Ltmp276
	.uleb128 .Ltmp277-.Lfunc_begin0         //     jumps to .Ltmp277
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp278-.Lfunc_begin0         // >> Call Site 86 <<
	.uleb128 .Ltmp279-.Ltmp278              //   Call between .Ltmp278 and .Ltmp279
	.uleb128 .Ltmp280-.Lfunc_begin0         //     jumps to .Ltmp280
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp281-.Lfunc_begin0         // >> Call Site 87 <<
	.uleb128 .Ltmp282-.Ltmp281              //   Call between .Ltmp281 and .Ltmp282
	.uleb128 .Ltmp283-.Lfunc_begin0         //     jumps to .Ltmp283
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp284-.Lfunc_begin0         // >> Call Site 88 <<
	.uleb128 .Ltmp285-.Ltmp284              //   Call between .Ltmp284 and .Ltmp285
	.uleb128 .Ltmp286-.Lfunc_begin0         //     jumps to .Ltmp286
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp287-.Lfunc_begin0         // >> Call Site 89 <<
	.uleb128 .Ltmp288-.Ltmp287              //   Call between .Ltmp287 and .Ltmp288
	.uleb128 .Ltmp289-.Lfunc_begin0         //     jumps to .Ltmp289
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp290-.Lfunc_begin0         // >> Call Site 90 <<
	.uleb128 .Ltmp293-.Ltmp290              //   Call between .Ltmp290 and .Ltmp293
	.uleb128 .Ltmp294-.Lfunc_begin0         //     jumps to .Ltmp294
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp295-.Lfunc_begin0         // >> Call Site 91 <<
	.uleb128 .Ltmp296-.Ltmp295              //   Call between .Ltmp295 and .Ltmp296
	.uleb128 .Ltmp297-.Lfunc_begin0         //     jumps to .Ltmp297
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp298-.Lfunc_begin0         // >> Call Site 92 <<
	.uleb128 .Ltmp299-.Ltmp298              //   Call between .Ltmp298 and .Ltmp299
	.uleb128 .Ltmp300-.Lfunc_begin0         //     jumps to .Ltmp300
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp301-.Lfunc_begin0         // >> Call Site 93 <<
	.uleb128 .Ltmp302-.Ltmp301              //   Call between .Ltmp301 and .Ltmp302
	.uleb128 .Ltmp303-.Lfunc_begin0         //     jumps to .Ltmp303
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp304-.Lfunc_begin0         // >> Call Site 94 <<
	.uleb128 .Ltmp305-.Ltmp304              //   Call between .Ltmp304 and .Ltmp305
	.uleb128 .Ltmp306-.Lfunc_begin0         //     jumps to .Ltmp306
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp307-.Lfunc_begin0         // >> Call Site 95 <<
	.uleb128 .Ltmp308-.Ltmp307              //   Call between .Ltmp307 and .Ltmp308
	.uleb128 .Ltmp309-.Lfunc_begin0         //     jumps to .Ltmp309
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp310-.Lfunc_begin0         // >> Call Site 96 <<
	.uleb128 .Ltmp315-.Ltmp310              //   Call between .Ltmp310 and .Ltmp315
	.uleb128 .Ltmp316-.Lfunc_begin0         //     jumps to .Ltmp316
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp317-.Lfunc_begin0         // >> Call Site 97 <<
	.uleb128 .Ltmp318-.Ltmp317              //   Call between .Ltmp317 and .Ltmp318
	.uleb128 .Ltmp319-.Lfunc_begin0         //     jumps to .Ltmp319
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp320-.Lfunc_begin0         // >> Call Site 98 <<
	.uleb128 .Ltmp321-.Ltmp320              //   Call between .Ltmp320 and .Ltmp321
	.uleb128 .Ltmp322-.Lfunc_begin0         //     jumps to .Ltmp322
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp323-.Lfunc_begin0         // >> Call Site 99 <<
	.uleb128 .Ltmp324-.Ltmp323              //   Call between .Ltmp323 and .Ltmp324
	.uleb128 .Ltmp325-.Lfunc_begin0         //     jumps to .Ltmp325
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp324-.Lfunc_begin0         // >> Call Site 100 <<
	.uleb128 .Ltmp326-.Ltmp324              //   Call between .Ltmp324 and .Ltmp326
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp326-.Lfunc_begin0         // >> Call Site 101 <<
	.uleb128 .Ltmp327-.Ltmp326              //   Call between .Ltmp326 and .Ltmp327
	.uleb128 .Ltmp328-.Lfunc_begin0         //     jumps to .Ltmp328
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp329-.Lfunc_begin0         // >> Call Site 102 <<
	.uleb128 .Ltmp330-.Ltmp329              //   Call between .Ltmp329 and .Ltmp330
	.uleb128 .Ltmp331-.Lfunc_begin0         //     jumps to .Ltmp331
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp332-.Lfunc_begin0         // >> Call Site 103 <<
	.uleb128 .Ltmp333-.Ltmp332              //   Call between .Ltmp332 and .Ltmp333
	.uleb128 .Ltmp334-.Lfunc_begin0         //     jumps to .Ltmp334
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp335-.Lfunc_begin0         // >> Call Site 104 <<
	.uleb128 .Ltmp336-.Ltmp335              //   Call between .Ltmp335 and .Ltmp336
	.uleb128 .Ltmp337-.Lfunc_begin0         //     jumps to .Ltmp337
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp338-.Lfunc_begin0         // >> Call Site 105 <<
	.uleb128 .Ltmp339-.Ltmp338              //   Call between .Ltmp338 and .Ltmp339
	.uleb128 .Ltmp340-.Lfunc_begin0         //     jumps to .Ltmp340
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp341-.Lfunc_begin0         // >> Call Site 106 <<
	.uleb128 .Ltmp342-.Ltmp341              //   Call between .Ltmp341 and .Ltmp342
	.uleb128 .Ltmp343-.Lfunc_begin0         //     jumps to .Ltmp343
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp346-.Lfunc_begin0         // >> Call Site 107 <<
	.uleb128 .Ltmp347-.Ltmp346              //   Call between .Ltmp346 and .Ltmp347
	.uleb128 .Ltmp348-.Lfunc_begin0         //     jumps to .Ltmp348
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp349-.Lfunc_begin0         // >> Call Site 108 <<
	.uleb128 .Ltmp350-.Ltmp349              //   Call between .Ltmp349 and .Ltmp350
	.uleb128 .Ltmp351-.Lfunc_begin0         //     jumps to .Ltmp351
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp352-.Lfunc_begin0         // >> Call Site 109 <<
	.uleb128 .Ltmp353-.Ltmp352              //   Call between .Ltmp352 and .Ltmp353
	.uleb128 .Ltmp354-.Lfunc_begin0         //     jumps to .Ltmp354
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp357-.Lfunc_begin0         // >> Call Site 110 <<
	.uleb128 .Ltmp358-.Ltmp357              //   Call between .Ltmp357 and .Ltmp358
	.uleb128 .Ltmp359-.Lfunc_begin0         //     jumps to .Ltmp359
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp360-.Lfunc_begin0         // >> Call Site 111 <<
	.uleb128 .Ltmp361-.Ltmp360              //   Call between .Ltmp360 and .Ltmp361
	.uleb128 .Ltmp362-.Lfunc_begin0         //     jumps to .Ltmp362
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp365-.Lfunc_begin0         // >> Call Site 112 <<
	.uleb128 .Ltmp366-.Ltmp365              //   Call between .Ltmp365 and .Ltmp366
	.uleb128 .Ltmp367-.Lfunc_begin0         //     jumps to .Ltmp367
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp368-.Lfunc_begin0         // >> Call Site 113 <<
	.uleb128 .Ltmp369-.Ltmp368              //   Call between .Ltmp368 and .Ltmp369
	.uleb128 .Ltmp370-.Lfunc_begin0         //     jumps to .Ltmp370
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp369-.Lfunc_begin0         // >> Call Site 114 <<
	.uleb128 .Ltmp373-.Ltmp369              //   Call between .Ltmp369 and .Ltmp373
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp373-.Lfunc_begin0         // >> Call Site 115 <<
	.uleb128 .Ltmp374-.Ltmp373              //   Call between .Ltmp373 and .Ltmp374
	.uleb128 .Ltmp375-.Lfunc_begin0         //     jumps to .Ltmp375
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp376-.Lfunc_begin0         // >> Call Site 116 <<
	.uleb128 .Ltmp377-.Ltmp376              //   Call between .Ltmp376 and .Ltmp377
	.uleb128 .Ltmp378-.Lfunc_begin0         //     jumps to .Ltmp378
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp381-.Lfunc_begin0         // >> Call Site 117 <<
	.uleb128 .Ltmp382-.Ltmp381              //   Call between .Ltmp381 and .Ltmp382
	.uleb128 .Ltmp383-.Lfunc_begin0         //     jumps to .Ltmp383
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp384-.Lfunc_begin0         // >> Call Site 118 <<
	.uleb128 .Ltmp385-.Ltmp384              //   Call between .Ltmp384 and .Ltmp385
	.uleb128 .Ltmp386-.Lfunc_begin0         //     jumps to .Ltmp386
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp387-.Lfunc_begin0         // >> Call Site 119 <<
	.uleb128 .Ltmp388-.Ltmp387              //   Call between .Ltmp387 and .Ltmp388
	.uleb128 .Ltmp389-.Lfunc_begin0         //     jumps to .Ltmp389
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp393-.Lfunc_begin0         // >> Call Site 120 <<
	.uleb128 .Ltmp394-.Ltmp393              //   Call between .Ltmp393 and .Ltmp394
	.uleb128 .Ltmp395-.Lfunc_begin0         //     jumps to .Ltmp395
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp396-.Lfunc_begin0         // >> Call Site 121 <<
	.uleb128 .Ltmp397-.Ltmp396              //   Call between .Ltmp396 and .Ltmp397
	.uleb128 .Ltmp398-.Lfunc_begin0         //     jumps to .Ltmp398
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp399-.Lfunc_begin0         // >> Call Site 122 <<
	.uleb128 .Ltmp402-.Ltmp399              //   Call between .Ltmp399 and .Ltmp402
	.uleb128 .Ltmp403-.Lfunc_begin0         //     jumps to .Ltmp403
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp404-.Lfunc_begin0         // >> Call Site 123 <<
	.uleb128 .Ltmp405-.Ltmp404              //   Call between .Ltmp404 and .Ltmp405
	.uleb128 .Ltmp406-.Lfunc_begin0         //     jumps to .Ltmp406
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp407-.Lfunc_begin0         // >> Call Site 124 <<
	.uleb128 .Ltmp408-.Ltmp407              //   Call between .Ltmp407 and .Ltmp408
	.uleb128 .Ltmp409-.Lfunc_begin0         //     jumps to .Ltmp409
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp410-.Lfunc_begin0         // >> Call Site 125 <<
	.uleb128 .Ltmp413-.Ltmp410              //   Call between .Ltmp410 and .Ltmp413
	.uleb128 .Ltmp414-.Lfunc_begin0         //     jumps to .Ltmp414
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp415-.Lfunc_begin0         // >> Call Site 126 <<
	.uleb128 .Ltmp416-.Ltmp415              //   Call between .Ltmp415 and .Ltmp416
	.uleb128 .Ltmp417-.Lfunc_begin0         //     jumps to .Ltmp417
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp418-.Lfunc_begin0         // >> Call Site 127 <<
	.uleb128 .Ltmp419-.Ltmp418              //   Call between .Ltmp418 and .Ltmp419
	.uleb128 .Ltmp420-.Lfunc_begin0         //     jumps to .Ltmp420
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp421-.Lfunc_begin0         // >> Call Site 128 <<
	.uleb128 .Ltmp422-.Ltmp421              //   Call between .Ltmp421 and .Ltmp422
	.uleb128 .Ltmp423-.Lfunc_begin0         //     jumps to .Ltmp423
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp424-.Lfunc_begin0         // >> Call Site 129 <<
	.uleb128 .Ltmp425-.Ltmp424              //   Call between .Ltmp424 and .Ltmp425
	.uleb128 .Ltmp426-.Lfunc_begin0         //     jumps to .Ltmp426
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp427-.Lfunc_begin0         // >> Call Site 130 <<
	.uleb128 .Ltmp428-.Ltmp427              //   Call between .Ltmp427 and .Ltmp428
	.uleb128 .Ltmp429-.Lfunc_begin0         //     jumps to .Ltmp429
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp430-.Lfunc_begin0         // >> Call Site 131 <<
	.uleb128 .Ltmp433-.Ltmp430              //   Call between .Ltmp430 and .Ltmp433
	.uleb128 .Ltmp434-.Lfunc_begin0         //     jumps to .Ltmp434
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp435-.Lfunc_begin0         // >> Call Site 132 <<
	.uleb128 .Ltmp436-.Ltmp435              //   Call between .Ltmp435 and .Ltmp436
	.uleb128 .Ltmp437-.Lfunc_begin0         //     jumps to .Ltmp437
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp438-.Lfunc_begin0         // >> Call Site 133 <<
	.uleb128 .Ltmp439-.Ltmp438              //   Call between .Ltmp438 and .Ltmp439
	.uleb128 .Ltmp440-.Lfunc_begin0         //     jumps to .Ltmp440
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp441-.Lfunc_begin0         // >> Call Site 134 <<
	.uleb128 .Ltmp444-.Ltmp441              //   Call between .Ltmp441 and .Ltmp444
	.uleb128 .Ltmp445-.Lfunc_begin0         //     jumps to .Ltmp445
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp446-.Lfunc_begin0         // >> Call Site 135 <<
	.uleb128 .Ltmp447-.Ltmp446              //   Call between .Ltmp446 and .Ltmp447
	.uleb128 .Ltmp448-.Lfunc_begin0         //     jumps to .Ltmp448
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp449-.Lfunc_begin0         // >> Call Site 136 <<
	.uleb128 .Ltmp450-.Ltmp449              //   Call between .Ltmp449 and .Ltmp450
	.uleb128 .Ltmp451-.Lfunc_begin0         //     jumps to .Ltmp451
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp452-.Lfunc_begin0         // >> Call Site 137 <<
	.uleb128 .Ltmp453-.Ltmp452              //   Call between .Ltmp452 and .Ltmp453
	.uleb128 .Ltmp454-.Lfunc_begin0         //     jumps to .Ltmp454
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp455-.Lfunc_begin0         // >> Call Site 138 <<
	.uleb128 .Ltmp456-.Ltmp455              //   Call between .Ltmp455 and .Ltmp456
	.uleb128 .Ltmp457-.Lfunc_begin0         //     jumps to .Ltmp457
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp458-.Lfunc_begin0         // >> Call Site 139 <<
	.uleb128 .Ltmp459-.Ltmp458              //   Call between .Ltmp458 and .Ltmp459
	.uleb128 .Ltmp460-.Lfunc_begin0         //     jumps to .Ltmp460
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp461-.Lfunc_begin0         // >> Call Site 140 <<
	.uleb128 .Ltmp462-.Ltmp461              //   Call between .Ltmp461 and .Ltmp462
	.uleb128 .Ltmp463-.Lfunc_begin0         //     jumps to .Ltmp463
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp464-.Lfunc_begin0         // >> Call Site 141 <<
	.uleb128 .Ltmp465-.Ltmp464              //   Call between .Ltmp464 and .Ltmp465
	.uleb128 .Ltmp466-.Lfunc_begin0         //     jumps to .Ltmp466
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp467-.Lfunc_begin0         // >> Call Site 142 <<
	.uleb128 .Ltmp468-.Ltmp467              //   Call between .Ltmp467 and .Ltmp468
	.uleb128 .Ltmp469-.Lfunc_begin0         //     jumps to .Ltmp469
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp470-.Lfunc_begin0         // >> Call Site 143 <<
	.uleb128 .Ltmp471-.Ltmp470              //   Call between .Ltmp470 and .Ltmp471
	.uleb128 .Ltmp472-.Lfunc_begin0         //     jumps to .Ltmp472
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp473-.Lfunc_begin0         // >> Call Site 144 <<
	.uleb128 .Ltmp474-.Ltmp473              //   Call between .Ltmp473 and .Ltmp474
	.uleb128 .Ltmp475-.Lfunc_begin0         //     jumps to .Ltmp475
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp476-.Lfunc_begin0         // >> Call Site 145 <<
	.uleb128 .Ltmp477-.Ltmp476              //   Call between .Ltmp476 and .Ltmp477
	.uleb128 .Ltmp478-.Lfunc_begin0         //     jumps to .Ltmp478
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp479-.Lfunc_begin0         // >> Call Site 146 <<
	.uleb128 .Ltmp480-.Ltmp479              //   Call between .Ltmp479 and .Ltmp480
	.uleb128 .Ltmp481-.Lfunc_begin0         //     jumps to .Ltmp481
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp482-.Lfunc_begin0         // >> Call Site 147 <<
	.uleb128 .Ltmp483-.Ltmp482              //   Call between .Ltmp482 and .Ltmp483
	.uleb128 .Ltmp484-.Lfunc_begin0         //     jumps to .Ltmp484
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp485-.Lfunc_begin0         // >> Call Site 148 <<
	.uleb128 .Ltmp486-.Ltmp485              //   Call between .Ltmp485 and .Ltmp486
	.uleb128 .Ltmp487-.Lfunc_begin0         //     jumps to .Ltmp487
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp488-.Lfunc_begin0         // >> Call Site 149 <<
	.uleb128 .Ltmp489-.Ltmp488              //   Call between .Ltmp488 and .Ltmp489
	.uleb128 .Ltmp490-.Lfunc_begin0         //     jumps to .Ltmp490
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp491-.Lfunc_begin0         // >> Call Site 150 <<
	.uleb128 .Ltmp492-.Ltmp491              //   Call between .Ltmp491 and .Ltmp492
	.uleb128 .Ltmp493-.Lfunc_begin0         //     jumps to .Ltmp493
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp494-.Lfunc_begin0         // >> Call Site 151 <<
	.uleb128 .Ltmp495-.Ltmp494              //   Call between .Ltmp494 and .Ltmp495
	.uleb128 .Ltmp496-.Lfunc_begin0         //     jumps to .Ltmp496
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp497-.Lfunc_begin0         // >> Call Site 152 <<
	.uleb128 .Ltmp498-.Ltmp497              //   Call between .Ltmp497 and .Ltmp498
	.uleb128 .Ltmp499-.Lfunc_begin0         //     jumps to .Ltmp499
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp500-.Lfunc_begin0         // >> Call Site 153 <<
	.uleb128 .Ltmp501-.Ltmp500              //   Call between .Ltmp500 and .Ltmp501
	.uleb128 .Ltmp502-.Lfunc_begin0         //     jumps to .Ltmp502
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp503-.Lfunc_begin0         // >> Call Site 154 <<
	.uleb128 .Ltmp504-.Ltmp503              //   Call between .Ltmp503 and .Ltmp504
	.uleb128 .Ltmp505-.Lfunc_begin0         //     jumps to .Ltmp505
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp506-.Lfunc_begin0         // >> Call Site 155 <<
	.uleb128 .Ltmp507-.Ltmp506              //   Call between .Ltmp506 and .Ltmp507
	.uleb128 .Ltmp508-.Lfunc_begin0         //     jumps to .Ltmp508
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp509-.Lfunc_begin0         // >> Call Site 156 <<
	.uleb128 .Ltmp510-.Ltmp509              //   Call between .Ltmp509 and .Ltmp510
	.uleb128 .Ltmp511-.Lfunc_begin0         //     jumps to .Ltmp511
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp512-.Lfunc_begin0         // >> Call Site 157 <<
	.uleb128 .Ltmp513-.Ltmp512              //   Call between .Ltmp512 and .Ltmp513
	.uleb128 .Ltmp514-.Lfunc_begin0         //     jumps to .Ltmp514
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp515-.Lfunc_begin0         // >> Call Site 158 <<
	.uleb128 .Ltmp516-.Ltmp515              //   Call between .Ltmp515 and .Ltmp516
	.uleb128 .Ltmp517-.Lfunc_begin0         //     jumps to .Ltmp517
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp518-.Lfunc_begin0         // >> Call Site 159 <<
	.uleb128 .Ltmp519-.Ltmp518              //   Call between .Ltmp518 and .Ltmp519
	.uleb128 .Ltmp520-.Lfunc_begin0         //     jumps to .Ltmp520
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp521-.Lfunc_begin0         // >> Call Site 160 <<
	.uleb128 .Ltmp522-.Ltmp521              //   Call between .Ltmp521 and .Ltmp522
	.uleb128 .Ltmp523-.Lfunc_begin0         //     jumps to .Ltmp523
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp524-.Lfunc_begin0         // >> Call Site 161 <<
	.uleb128 .Ltmp525-.Ltmp524              //   Call between .Ltmp524 and .Ltmp525
	.uleb128 .Ltmp526-.Lfunc_begin0         //     jumps to .Ltmp526
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp527-.Lfunc_begin0         // >> Call Site 162 <<
	.uleb128 .Ltmp528-.Ltmp527              //   Call between .Ltmp527 and .Ltmp528
	.uleb128 .Ltmp529-.Lfunc_begin0         //     jumps to .Ltmp529
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp530-.Lfunc_begin0         // >> Call Site 163 <<
	.uleb128 .Ltmp531-.Ltmp530              //   Call between .Ltmp530 and .Ltmp531
	.uleb128 .Ltmp532-.Lfunc_begin0         //     jumps to .Ltmp532
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp533-.Lfunc_begin0         // >> Call Site 164 <<
	.uleb128 .Ltmp534-.Ltmp533              //   Call between .Ltmp533 and .Ltmp534
	.uleb128 .Ltmp535-.Lfunc_begin0         //     jumps to .Ltmp535
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp536-.Lfunc_begin0         // >> Call Site 165 <<
	.uleb128 .Ltmp537-.Ltmp536              //   Call between .Ltmp536 and .Ltmp537
	.uleb128 .Ltmp538-.Lfunc_begin0         //     jumps to .Ltmp538
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp539-.Lfunc_begin0         // >> Call Site 166 <<
	.uleb128 .Ltmp540-.Ltmp539              //   Call between .Ltmp539 and .Ltmp540
	.uleb128 .Ltmp541-.Lfunc_begin0         //     jumps to .Ltmp541
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp542-.Lfunc_begin0         // >> Call Site 167 <<
	.uleb128 .Ltmp543-.Ltmp542              //   Call between .Ltmp542 and .Ltmp543
	.uleb128 .Ltmp544-.Lfunc_begin0         //     jumps to .Ltmp544
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp545-.Lfunc_begin0         // >> Call Site 168 <<
	.uleb128 .Ltmp546-.Ltmp545              //   Call between .Ltmp545 and .Ltmp546
	.uleb128 .Ltmp547-.Lfunc_begin0         //     jumps to .Ltmp547
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp548-.Lfunc_begin0         // >> Call Site 169 <<
	.uleb128 .Ltmp549-.Ltmp548              //   Call between .Ltmp548 and .Ltmp549
	.uleb128 .Ltmp550-.Lfunc_begin0         //     jumps to .Ltmp550
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp551-.Lfunc_begin0         // >> Call Site 170 <<
	.uleb128 .Ltmp552-.Ltmp551              //   Call between .Ltmp551 and .Ltmp552
	.uleb128 .Ltmp553-.Lfunc_begin0         //     jumps to .Ltmp553
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp554-.Lfunc_begin0         // >> Call Site 171 <<
	.uleb128 .Ltmp555-.Ltmp554              //   Call between .Ltmp554 and .Ltmp555
	.uleb128 .Ltmp556-.Lfunc_begin0         //     jumps to .Ltmp556
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp557-.Lfunc_begin0         // >> Call Site 172 <<
	.uleb128 .Ltmp558-.Ltmp557              //   Call between .Ltmp557 and .Ltmp558
	.uleb128 .Ltmp559-.Lfunc_begin0         //     jumps to .Ltmp559
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp560-.Lfunc_begin0         // >> Call Site 173 <<
	.uleb128 .Ltmp561-.Ltmp560              //   Call between .Ltmp560 and .Ltmp561
	.uleb128 .Ltmp562-.Lfunc_begin0         //     jumps to .Ltmp562
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp563-.Lfunc_begin0         // >> Call Site 174 <<
	.uleb128 .Ltmp564-.Ltmp563              //   Call between .Ltmp563 and .Ltmp564
	.uleb128 .Ltmp565-.Lfunc_begin0         //     jumps to .Ltmp565
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp566-.Lfunc_begin0         // >> Call Site 175 <<
	.uleb128 .Ltmp567-.Ltmp566              //   Call between .Ltmp566 and .Ltmp567
	.uleb128 .Ltmp568-.Lfunc_begin0         //     jumps to .Ltmp568
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp569-.Lfunc_begin0         // >> Call Site 176 <<
	.uleb128 .Ltmp570-.Ltmp569              //   Call between .Ltmp569 and .Ltmp570
	.uleb128 .Ltmp571-.Lfunc_begin0         //     jumps to .Ltmp571
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp572-.Lfunc_begin0         // >> Call Site 177 <<
	.uleb128 .Ltmp575-.Ltmp572              //   Call between .Ltmp572 and .Ltmp575
	.uleb128 .Ltmp576-.Lfunc_begin0         //     jumps to .Ltmp576
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp577-.Lfunc_begin0         // >> Call Site 178 <<
	.uleb128 .Ltmp578-.Ltmp577              //   Call between .Ltmp577 and .Ltmp578
	.uleb128 .Ltmp579-.Lfunc_begin0         //     jumps to .Ltmp579
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp580-.Lfunc_begin0         // >> Call Site 179 <<
	.uleb128 .Ltmp583-.Ltmp580              //   Call between .Ltmp580 and .Ltmp583
	.uleb128 .Ltmp584-.Lfunc_begin0         //     jumps to .Ltmp584
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp585-.Lfunc_begin0         // >> Call Site 180 <<
	.uleb128 .Ltmp588-.Ltmp585              //   Call between .Ltmp585 and .Ltmp588
	.uleb128 .Ltmp589-.Lfunc_begin0         //     jumps to .Ltmp589
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp590-.Lfunc_begin0         // >> Call Site 181 <<
	.uleb128 .Ltmp591-.Ltmp590              //   Call between .Ltmp590 and .Ltmp591
	.uleb128 .Ltmp592-.Lfunc_begin0         //     jumps to .Ltmp592
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp593-.Lfunc_begin0         // >> Call Site 182 <<
	.uleb128 .Ltmp594-.Ltmp593              //   Call between .Ltmp593 and .Ltmp594
	.uleb128 .Ltmp595-.Lfunc_begin0         //     jumps to .Ltmp595
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp596-.Lfunc_begin0         // >> Call Site 183 <<
	.uleb128 .Ltmp597-.Ltmp596              //   Call between .Ltmp596 and .Ltmp597
	.uleb128 .Ltmp598-.Lfunc_begin0         //     jumps to .Ltmp598
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp599-.Lfunc_begin0         // >> Call Site 184 <<
	.uleb128 .Ltmp602-.Ltmp599              //   Call between .Ltmp599 and .Ltmp602
	.uleb128 .Ltmp603-.Lfunc_begin0         //     jumps to .Ltmp603
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp604-.Lfunc_begin0         // >> Call Site 185 <<
	.uleb128 .Ltmp605-.Ltmp604              //   Call between .Ltmp604 and .Ltmp605
	.uleb128 .Ltmp606-.Lfunc_begin0         //     jumps to .Ltmp606
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp607-.Lfunc_begin0         // >> Call Site 186 <<
	.uleb128 .Ltmp608-.Ltmp607              //   Call between .Ltmp607 and .Ltmp608
	.uleb128 .Ltmp609-.Lfunc_begin0         //     jumps to .Ltmp609
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp610-.Lfunc_begin0         // >> Call Site 187 <<
	.uleb128 .Ltmp613-.Ltmp610              //   Call between .Ltmp610 and .Ltmp613
	.uleb128 .Ltmp614-.Lfunc_begin0         //     jumps to .Ltmp614
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp615-.Lfunc_begin0         // >> Call Site 188 <<
	.uleb128 .Ltmp616-.Ltmp615              //   Call between .Ltmp615 and .Ltmp616
	.uleb128 .Ltmp617-.Lfunc_begin0         //     jumps to .Ltmp617
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp618-.Lfunc_begin0         // >> Call Site 189 <<
	.uleb128 .Ltmp619-.Ltmp618              //   Call between .Ltmp618 and .Ltmp619
	.uleb128 .Ltmp620-.Lfunc_begin0         //     jumps to .Ltmp620
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp621-.Lfunc_begin0         // >> Call Site 190 <<
	.uleb128 .Ltmp626-.Ltmp621              //   Call between .Ltmp621 and .Ltmp626
	.uleb128 .Ltmp627-.Lfunc_begin0         //     jumps to .Ltmp627
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp628-.Lfunc_begin0         // >> Call Site 191 <<
	.uleb128 .Ltmp629-.Ltmp628              //   Call between .Ltmp628 and .Ltmp629
	.uleb128 .Ltmp630-.Lfunc_begin0         //     jumps to .Ltmp630
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp631-.Lfunc_begin0         // >> Call Site 192 <<
	.uleb128 .Ltmp632-.Ltmp631              //   Call between .Ltmp631 and .Ltmp632
	.uleb128 .Ltmp633-.Lfunc_begin0         //     jumps to .Ltmp633
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp634-.Lfunc_begin0         // >> Call Site 193 <<
	.uleb128 .Ltmp647-.Ltmp634              //   Call between .Ltmp634 and .Ltmp647
	.uleb128 .Ltmp648-.Lfunc_begin0         //     jumps to .Ltmp648
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp649-.Lfunc_begin0         // >> Call Site 194 <<
	.uleb128 .Ltmp650-.Ltmp649              //   Call between .Ltmp649 and .Ltmp650
	.uleb128 .Ltmp651-.Lfunc_begin0         //     jumps to .Ltmp651
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp652-.Lfunc_begin0         // >> Call Site 195 <<
	.uleb128 .Ltmp653-.Ltmp652              //   Call between .Ltmp652 and .Ltmp653
	.uleb128 .Ltmp654-.Lfunc_begin0         //     jumps to .Ltmp654
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp653-.Lfunc_begin0         // >> Call Site 196 <<
	.uleb128 .Ltmp675-.Ltmp653              //   Call between .Ltmp653 and .Ltmp675
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp675-.Lfunc_begin0         // >> Call Site 197 <<
	.uleb128 .Ltmp676-.Ltmp675              //   Call between .Ltmp675 and .Ltmp676
	.uleb128 .Ltmp677-.Lfunc_begin0         //     jumps to .Ltmp677
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp676-.Lfunc_begin0         // >> Call Site 198 <<
	.uleb128 .Ltmp655-.Ltmp676              //   Call between .Ltmp676 and .Ltmp655
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp655-.Lfunc_begin0         // >> Call Site 199 <<
	.uleb128 .Ltmp656-.Ltmp655              //   Call between .Ltmp655 and .Ltmp656
	.uleb128 .Ltmp657-.Lfunc_begin0         //     jumps to .Ltmp657
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp658-.Lfunc_begin0         // >> Call Site 200 <<
	.uleb128 .Ltmp659-.Ltmp658              //   Call between .Ltmp658 and .Ltmp659
	.uleb128 .Ltmp660-.Lfunc_begin0         //     jumps to .Ltmp660
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp661-.Lfunc_begin0         // >> Call Site 201 <<
	.uleb128 .Ltmp662-.Ltmp661              //   Call between .Ltmp661 and .Ltmp662
	.uleb128 .Ltmp663-.Lfunc_begin0         //     jumps to .Ltmp663
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp664-.Lfunc_begin0         // >> Call Site 202 <<
	.uleb128 .Ltmp665-.Ltmp664              //   Call between .Ltmp664 and .Ltmp665
	.uleb128 .Ltmp666-.Lfunc_begin0         //     jumps to .Ltmp666
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp667-.Lfunc_begin0         // >> Call Site 203 <<
	.uleb128 .Ltmp668-.Ltmp667              //   Call between .Ltmp667 and .Ltmp668
	.uleb128 .Ltmp669-.Lfunc_begin0         //     jumps to .Ltmp669
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp668-.Lfunc_begin0         // >> Call Site 204 <<
	.uleb128 .Ltmp670-.Ltmp668              //   Call between .Ltmp668 and .Ltmp670
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp670-.Lfunc_begin0         // >> Call Site 205 <<
	.uleb128 .Ltmp671-.Ltmp670              //   Call between .Ltmp670 and .Ltmp671
	.uleb128 .Ltmp672-.Lfunc_begin0         //     jumps to .Ltmp672
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp671-.Lfunc_begin0         // >> Call Site 206 <<
	.uleb128 .Ltmp673-.Ltmp671              //   Call between .Ltmp671 and .Ltmp673
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp673-.Lfunc_begin0         // >> Call Site 207 <<
	.uleb128 .Ltmp674-.Ltmp673              //   Call between .Ltmp673 and .Ltmp674
	.uleb128 .Ltmp677-.Lfunc_begin0         //     jumps to .Ltmp677
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp685-.Lfunc_begin0         // >> Call Site 208 <<
	.uleb128 .Ltmp688-.Ltmp685              //   Call between .Ltmp685 and .Ltmp688
	.uleb128 .Ltmp689-.Lfunc_begin0         //     jumps to .Ltmp689
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp690-.Lfunc_begin0         // >> Call Site 209 <<
	.uleb128 .Ltmp691-.Ltmp690              //   Call between .Ltmp690 and .Ltmp691
	.uleb128 .Ltmp692-.Lfunc_begin0         //     jumps to .Ltmp692
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp693-.Lfunc_begin0         // >> Call Site 210 <<
	.uleb128 .Ltmp694-.Ltmp693              //   Call between .Ltmp693 and .Ltmp694
	.uleb128 .Ltmp695-.Lfunc_begin0         //     jumps to .Ltmp695
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp696-.Lfunc_begin0         // >> Call Site 211 <<
	.uleb128 .Ltmp697-.Ltmp696              //   Call between .Ltmp696 and .Ltmp697
	.uleb128 .Ltmp698-.Lfunc_begin0         //     jumps to .Ltmp698
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp699-.Lfunc_begin0         // >> Call Site 212 <<
	.uleb128 .Ltmp712-.Ltmp699              //   Call between .Ltmp699 and .Ltmp712
	.uleb128 .Ltmp773-.Lfunc_begin0         //     jumps to .Ltmp773
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp713-.Lfunc_begin0         // >> Call Site 213 <<
	.uleb128 .Ltmp714-.Ltmp713              //   Call between .Ltmp713 and .Ltmp714
	.uleb128 .Ltmp715-.Lfunc_begin0         //     jumps to .Ltmp715
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp716-.Lfunc_begin0         // >> Call Site 214 <<
	.uleb128 .Ltmp717-.Ltmp716              //   Call between .Ltmp716 and .Ltmp717
	.uleb128 .Ltmp718-.Lfunc_begin0         //     jumps to .Ltmp718
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp719-.Lfunc_begin0         // >> Call Site 215 <<
	.uleb128 .Ltmp720-.Ltmp719              //   Call between .Ltmp719 and .Ltmp720
	.uleb128 .Ltmp721-.Lfunc_begin0         //     jumps to .Ltmp721
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp722-.Lfunc_begin0         // >> Call Site 216 <<
	.uleb128 .Ltmp725-.Ltmp722              //   Call between .Ltmp722 and .Ltmp725
	.uleb128 .Ltmp726-.Lfunc_begin0         //     jumps to .Ltmp726
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp727-.Lfunc_begin0         // >> Call Site 217 <<
	.uleb128 .Ltmp728-.Ltmp727              //   Call between .Ltmp727 and .Ltmp728
	.uleb128 .Ltmp729-.Lfunc_begin0         //     jumps to .Ltmp729
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp730-.Lfunc_begin0         // >> Call Site 218 <<
	.uleb128 .Ltmp735-.Ltmp730              //   Call between .Ltmp730 and .Ltmp735
	.uleb128 .Ltmp736-.Lfunc_begin0         //     jumps to .Ltmp736
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp737-.Lfunc_begin0         // >> Call Site 219 <<
	.uleb128 .Ltmp738-.Ltmp737              //   Call between .Ltmp737 and .Ltmp738
	.uleb128 .Ltmp739-.Lfunc_begin0         //     jumps to .Ltmp739
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp740-.Lfunc_begin0         // >> Call Site 220 <<
	.uleb128 .Ltmp745-.Ltmp740              //   Call between .Ltmp740 and .Ltmp745
	.uleb128 .Ltmp746-.Lfunc_begin0         //     jumps to .Ltmp746
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp747-.Lfunc_begin0         // >> Call Site 221 <<
	.uleb128 .Ltmp748-.Ltmp747              //   Call between .Ltmp747 and .Ltmp748
	.uleb128 .Ltmp749-.Lfunc_begin0         //     jumps to .Ltmp749
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp750-.Lfunc_begin0         // >> Call Site 222 <<
	.uleb128 .Ltmp755-.Ltmp750              //   Call between .Ltmp750 and .Ltmp755
	.uleb128 .Ltmp756-.Lfunc_begin0         //     jumps to .Ltmp756
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp757-.Lfunc_begin0         // >> Call Site 223 <<
	.uleb128 .Ltmp758-.Ltmp757              //   Call between .Ltmp757 and .Ltmp758
	.uleb128 .Ltmp759-.Lfunc_begin0         //     jumps to .Ltmp759
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp760-.Lfunc_begin0         // >> Call Site 224 <<
	.uleb128 .Ltmp761-.Ltmp760              //   Call between .Ltmp760 and .Ltmp761
	.uleb128 .Ltmp762-.Lfunc_begin0         //     jumps to .Ltmp762
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp763-.Lfunc_begin0         // >> Call Site 225 <<
	.uleb128 .Ltmp772-.Ltmp763              //   Call between .Ltmp763 and .Ltmp772
	.uleb128 .Ltmp773-.Lfunc_begin0         //     jumps to .Ltmp773
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp774-.Lfunc_begin0         // >> Call Site 226 <<
	.uleb128 .Ltmp775-.Ltmp774              //   Call between .Ltmp774 and .Ltmp775
	.uleb128 .Ltmp776-.Lfunc_begin0         //     jumps to .Ltmp776
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp777-.Lfunc_begin0         // >> Call Site 227 <<
	.uleb128 .Ltmp778-.Ltmp777              //   Call between .Ltmp777 and .Ltmp778
	.uleb128 .Ltmp779-.Lfunc_begin0         //     jumps to .Ltmp779
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp780-.Lfunc_begin0         // >> Call Site 228 <<
	.uleb128 .Ltmp781-.Ltmp780              //   Call between .Ltmp780 and .Ltmp781
	.uleb128 .Ltmp782-.Lfunc_begin0         //     jumps to .Ltmp782
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp783-.Lfunc_begin0         // >> Call Site 229 <<
	.uleb128 .Ltmp784-.Ltmp783              //   Call between .Ltmp783 and .Ltmp784
	.uleb128 .Ltmp785-.Lfunc_begin0         //     jumps to .Ltmp785
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp786-.Lfunc_begin0         // >> Call Site 230 <<
	.uleb128 .Ltmp787-.Ltmp786              //   Call between .Ltmp786 and .Ltmp787
	.uleb128 .Ltmp788-.Lfunc_begin0         //     jumps to .Ltmp788
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp789-.Lfunc_begin0         // >> Call Site 231 <<
	.uleb128 .Ltmp790-.Ltmp789              //   Call between .Ltmp789 and .Ltmp790
	.uleb128 .Ltmp791-.Lfunc_begin0         //     jumps to .Ltmp791
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp792-.Lfunc_begin0         // >> Call Site 232 <<
	.uleb128 .Ltmp795-.Ltmp792              //   Call between .Ltmp792 and .Ltmp795
	.uleb128 .Ltmp796-.Lfunc_begin0         //     jumps to .Ltmp796
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp795-.Lfunc_begin0         // >> Call Site 233 <<
	.uleb128 .Ltmp678-.Ltmp795              //   Call between .Ltmp795 and .Ltmp678
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp678-.Lfunc_begin0         // >> Call Site 234 <<
	.uleb128 .Ltmp681-.Ltmp678              //   Call between .Ltmp678 and .Ltmp681
	.uleb128 .Ltmp684-.Lfunc_begin0         //     jumps to .Ltmp684
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp681-.Lfunc_begin0         // >> Call Site 235 <<
	.uleb128 .Ltmp390-.Ltmp681              //   Call between .Ltmp681 and .Ltmp390
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp390-.Lfunc_begin0         // >> Call Site 236 <<
	.uleb128 .Ltmp391-.Ltmp390              //   Call between .Ltmp390 and .Ltmp391
	.uleb128 .Ltmp392-.Lfunc_begin0         //     jumps to .Ltmp392
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp391-.Lfunc_begin0         // >> Call Site 237 <<
	.uleb128 .Ltmp379-.Ltmp391              //   Call between .Ltmp391 and .Ltmp379
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp379-.Lfunc_begin0         // >> Call Site 238 <<
	.uleb128 .Ltmp380-.Ltmp379              //   Call between .Ltmp379 and .Ltmp380
	.uleb128 .Ltmp392-.Lfunc_begin0         //     jumps to .Ltmp392
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp380-.Lfunc_begin0         // >> Call Site 239 <<
	.uleb128 .Ltmp371-.Ltmp380              //   Call between .Ltmp380 and .Ltmp371
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp371-.Lfunc_begin0         // >> Call Site 240 <<
	.uleb128 .Ltmp372-.Ltmp371              //   Call between .Ltmp371 and .Ltmp372
	.uleb128 .Ltmp392-.Lfunc_begin0         //     jumps to .Ltmp392
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp372-.Lfunc_begin0         // >> Call Site 241 <<
	.uleb128 .Ltmp363-.Ltmp372              //   Call between .Ltmp372 and .Ltmp363
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp363-.Lfunc_begin0         // >> Call Site 242 <<
	.uleb128 .Ltmp364-.Ltmp363              //   Call between .Ltmp363 and .Ltmp364
	.uleb128 .Ltmp392-.Lfunc_begin0         //     jumps to .Ltmp392
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp364-.Lfunc_begin0         // >> Call Site 243 <<
	.uleb128 .Ltmp355-.Ltmp364              //   Call between .Ltmp364 and .Ltmp355
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp355-.Lfunc_begin0         // >> Call Site 244 <<
	.uleb128 .Ltmp356-.Ltmp355              //   Call between .Ltmp355 and .Ltmp356
	.uleb128 .Ltmp392-.Lfunc_begin0         //     jumps to .Ltmp392
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp356-.Lfunc_begin0         // >> Call Site 245 <<
	.uleb128 .Ltmp344-.Ltmp356              //   Call between .Ltmp356 and .Ltmp344
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp344-.Lfunc_begin0         // >> Call Site 246 <<
	.uleb128 .Ltmp345-.Ltmp344              //   Call between .Ltmp344 and .Ltmp345
	.uleb128 .Ltmp392-.Lfunc_begin0         //     jumps to .Ltmp392
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp345-.Lfunc_begin0         // >> Call Site 247 <<
	.uleb128 .Lfunc_end0-.Ltmp345           //   Call between .Ltmp345 and .Lfunc_end0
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
.Ltmp1023:                              // TypeInfo 1
	.xword	.L_ZTINSt10filesystem7__cxx1116filesystem_errorE.DW.stub-.Ltmp1023
.Lttbase0:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE // -- Begin function _ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE
	.p2align	2
	.type	_ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE,@function
_ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE: // @_ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE
.Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception1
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
	mov	x19, x0
	mov	x0, x1
	mov	x21, x1
	bl	strlen
	add	x23, x19, #16
	mov	x20, x0
	cmp	x0, #16
	mov	x22, x23
	str	x23, [x19]
	b.lo	.LBB1_4
// %bb.1:
	tbnz	x20, #63, .LBB1_12
// %bb.2:
	adds	x0, x20, #1
	b.mi	.LBB1_11
// %bb.3:
	bl	_Znwm
	mov	x22, x0
	str	x20, [x19, #16]
	str	x0, [x19]
.LBB1_4:
	cbz	x20, .LBB1_8
// %bb.5:
	cmp	x20, #1
	b.ne	.LBB1_7
// %bb.6:
	ldrb	w8, [x21]
	strb	w8, [x22]
	b	.LBB1_8
.LBB1_7:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	bl	memcpy
.LBB1_8:
	str	x20, [x19, #8]
	strb	wzr, [x22, x20]
.Ltmp797:
	add	x0, x19, #32
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp798:
// %bb.9:
.Ltmp800:
	mov	x0, x19
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp801:
// %bb.10:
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
.LBB1_11:
	.cfi_restore_state
	bl	_ZSt17__throw_bad_allocv
.LBB1_12:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	_ZSt20__throw_length_errorPKc
.LBB1_13:
.Ltmp802:
	ldur	x1, [x19, #32]
	mov	x20, x0
	cbz	x1, .LBB1_15
// %bb.14:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB1_15:
	stur	xzr, [x19, #32]
	b	.LBB1_17
.LBB1_16:
.Ltmp799:
	mov	x20, x0
.LBB1_17:
	ldr	x0, [x19]
	cmp	x0, x23
	b.eq	.LBB1_19
// %bb.18:
	bl	_ZdlPv
.LBB1_19:
	mov	x0, x20
	bl	_Unwind_Resume
.Lfunc_end1:
	.size	_ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE, .Lfunc_end1-_ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE,"aG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table1:
.Lexception1:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.uleb128 .Lfunc_begin1-.Lfunc_begin1    // >> Call Site 1 <<
	.uleb128 .Ltmp797-.Lfunc_begin1         //   Call between .Lfunc_begin1 and .Ltmp797
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp797-.Lfunc_begin1         // >> Call Site 2 <<
	.uleb128 .Ltmp798-.Ltmp797              //   Call between .Ltmp797 and .Ltmp798
	.uleb128 .Ltmp799-.Lfunc_begin1         //     jumps to .Ltmp799
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp800-.Lfunc_begin1         // >> Call Site 3 <<
	.uleb128 .Ltmp801-.Ltmp800              //   Call between .Ltmp800 and .Ltmp801
	.uleb128 .Ltmp802-.Lfunc_begin1         //     jumps to .Ltmp802
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp801-.Lfunc_begin1         // >> Call Site 4 <<
	.uleb128 .Lfunc_end1-.Ltmp801           //   Call between .Ltmp801 and .Lfunc_end1
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end1:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathD2Ev,"axG",@progbits,_ZNSt10filesystem7__cxx114pathD2Ev,comdat
	.weak	_ZNSt10filesystem7__cxx114pathD2Ev // -- Begin function _ZNSt10filesystem7__cxx114pathD2Ev
	.p2align	2
	.type	_ZNSt10filesystem7__cxx114pathD2Ev,@function
_ZNSt10filesystem7__cxx114pathD2Ev:     // @_ZNSt10filesystem7__cxx114pathD2Ev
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
	ldr	x1, [x0, #32]!
	cbz	x1, .LBB2_2
// %bb.1:
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB2_2:
	ldr	x0, [x19]
	add	x8, x19, #16
	str	xzr, [x19, #32]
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
	.size	_ZNSt10filesystem7__cxx114pathD2Ev, .Lfunc_end2-_ZNSt10filesystem7__cxx114pathD2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE // -- Begin function _ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE
	.p2align	2
	.type	_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE,@function
_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE: // @_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE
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
	mov	x19, x0
	mov	x0, x1
	mov	x21, x1
	bl	strlen
	add	x23, x19, #16
	mov	x20, x0
	cmp	x0, #16
	mov	x22, x23
	str	x23, [x19]
	b.lo	.LBB3_4
// %bb.1:
	tbnz	x20, #63, .LBB3_12
// %bb.2:
	adds	x0, x20, #1
	b.mi	.LBB3_11
// %bb.3:
	bl	_Znwm
	mov	x22, x0
	str	x20, [x19, #16]
	str	x0, [x19]
.LBB3_4:
	cbz	x20, .LBB3_8
// %bb.5:
	cmp	x20, #1
	b.ne	.LBB3_7
// %bb.6:
	ldrb	w8, [x21]
	strb	w8, [x22]
	b	.LBB3_8
.LBB3_7:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	bl	memcpy
.LBB3_8:
	str	x20, [x19, #8]
	strb	wzr, [x22, x20]
.Ltmp803:
	add	x0, x19, #32
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp804:
// %bb.9:
.Ltmp806:
	mov	x0, x19
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp807:
// %bb.10:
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
.LBB3_11:
	.cfi_restore_state
	bl	_ZSt17__throw_bad_allocv
.LBB3_12:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	_ZSt20__throw_length_errorPKc
.LBB3_13:
.Ltmp808:
	ldur	x1, [x19, #32]
	mov	x20, x0
	cbz	x1, .LBB3_15
// %bb.14:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB3_15:
	stur	xzr, [x19, #32]
	b	.LBB3_17
.LBB3_16:
.Ltmp805:
	mov	x20, x0
.LBB3_17:
	ldr	x0, [x19]
	cmp	x0, x23
	b.eq	.LBB3_19
// %bb.18:
	bl	_ZdlPv
.LBB3_19:
	mov	x0, x20
	bl	_Unwind_Resume
.Lfunc_end3:
	.size	_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE, .Lfunc_end3-_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE,"aG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table3:
.Lexception2:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end2-.Lcst_begin2
.Lcst_begin2:
	.uleb128 .Lfunc_begin2-.Lfunc_begin2    // >> Call Site 1 <<
	.uleb128 .Ltmp803-.Lfunc_begin2         //   Call between .Lfunc_begin2 and .Ltmp803
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp803-.Lfunc_begin2         // >> Call Site 2 <<
	.uleb128 .Ltmp804-.Ltmp803              //   Call between .Ltmp803 and .Ltmp804
	.uleb128 .Ltmp805-.Lfunc_begin2         //     jumps to .Ltmp805
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp806-.Lfunc_begin2         // >> Call Site 3 <<
	.uleb128 .Ltmp807-.Ltmp806              //   Call between .Ltmp806 and .Ltmp807
	.uleb128 .Ltmp808-.Lfunc_begin2         //     jumps to .Ltmp808
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp807-.Lfunc_begin2         // >> Call Site 4 <<
	.uleb128 .Lfunc_end3-.Ltmp807           //   Call between .Ltmp807 and .Lfunc_end3
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end2:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE,"axG",@progbits,_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE,comdat
	.weak	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE // -- Begin function _ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
	.p2align	2
	.type	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE,@function
_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE: // @_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception3
// %bb.0:
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	stp	x29, x30, [sp, #48]             // 16-byte Folded Spill
	str	x23, [sp, #64]                  // 8-byte Folded Spill
	stp	x22, x21, [sp, #80]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             // 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	.cfi_remember_state
	ldp	x21, x20, [x1]
	mov	x8, sp
	mov	x19, x0
	add	x23, x8, #16
	str	x23, [sp]
	cbnz	x21, .LBB4_2
// %bb.1:
	cbnz	x20, .LBB4_15
.LBB4_2:
	cmp	x20, #16
	mov	x22, x23
	b.lo	.LBB4_6
// %bb.3:
	tbnz	x20, #63, .LBB4_16
// %bb.4:
	adds	x0, x20, #1
	b.mi	.LBB4_14
// %bb.5:
	bl	_Znwm
	mov	x22, x0
	str	x20, [sp, #16]
	str	x0, [sp]
.LBB4_6:
	cbz	x20, .LBB4_10
// %bb.7:
	cmp	x20, #1
	b.ne	.LBB4_9
// %bb.8:
	ldrb	w8, [x21]
	strb	w8, [x22]
	b	.LBB4_10
.LBB4_9:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	bl	memcpy
.LBB4_10:
	mov	x8, sp
	mov	w9, #23586                      // =0x5c22
	str	x20, [sp, #8]
	strb	wzr, [x22, x20]
	stp	x8, x9, [x29, #-16]
.Ltmp809:
	sub	x1, x29, #16
	mov	x0, x19
	bl	_ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE
.Ltmp810:
// %bb.11:
	ldr	x0, [sp]
	cmp	x0, x23
	b.eq	.LBB4_13
// %bb.12:
	bl	_ZdlPv
.LBB4_13:
	mov	x0, x19
	.cfi_def_cfa wsp, 112
	ldp	x20, x19, [sp, #96]             // 16-byte Folded Reload
	ldr	x23, [sp, #64]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #80]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #48]             // 16-byte Folded Reload
	add	sp, sp, #112
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB4_14:
	.cfi_restore_state
	bl	_ZSt17__throw_bad_allocv
.LBB4_15:
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	bl	_ZSt19__throw_logic_errorPKc
.LBB4_16:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	_ZSt20__throw_length_errorPKc
.LBB4_17:
.Ltmp811:
	ldr	x8, [sp]
	mov	x19, x0
	cmp	x8, x23
	b.eq	.LBB4_19
// %bb.18:
	mov	x0, x8
	bl	_ZdlPv
.LBB4_19:
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end4:
	.size	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE, .Lfunc_end4-_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE,"aG",@progbits,_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE,comdat
	.p2align	2, 0x0
GCC_except_table4:
.Lexception3:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end3-.Lcst_begin3
.Lcst_begin3:
	.uleb128 .Lfunc_begin3-.Lfunc_begin3    // >> Call Site 1 <<
	.uleb128 .Ltmp809-.Lfunc_begin3         //   Call between .Lfunc_begin3 and .Ltmp809
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp809-.Lfunc_begin3         // >> Call Site 2 <<
	.uleb128 .Ltmp810-.Ltmp809              //   Call between .Ltmp809 and .Ltmp810
	.uleb128 .Ltmp811-.Lfunc_begin3         //     jumps to .Ltmp811
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp810-.Lfunc_begin3         // >> Call Site 3 <<
	.uleb128 .Lfunc_end4-.Ltmp810           //   Call between .Ltmp810 and .Lfunc_end4
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end3:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE // -- Begin function _ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
	.p2align	2
	.type	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE,@function
_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE: // @_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception4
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
	mov	x19, x0
	mov	x0, x1
	mov	x21, x1
	bl	strlen
	add	x23, x19, #16
	mov	x20, x0
	cmp	x0, #16
	mov	x22, x23
	str	x23, [x19]
	b.lo	.LBB5_4
// %bb.1:
	tbnz	x20, #63, .LBB5_12
// %bb.2:
	adds	x0, x20, #1
	b.mi	.LBB5_11
// %bb.3:
	bl	_Znwm
	mov	x22, x0
	str	x20, [x19, #16]
	str	x0, [x19]
.LBB5_4:
	cbz	x20, .LBB5_8
// %bb.5:
	cmp	x20, #1
	b.ne	.LBB5_7
// %bb.6:
	ldrb	w8, [x21]
	strb	w8, [x22]
	b	.LBB5_8
.LBB5_7:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	bl	memcpy
.LBB5_8:
	str	x20, [x19, #8]
	strb	wzr, [x22, x20]
.Ltmp812:
	add	x0, x19, #32
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp813:
// %bb.9:
.Ltmp815:
	mov	x0, x19
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp816:
// %bb.10:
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
.LBB5_11:
	.cfi_restore_state
	bl	_ZSt17__throw_bad_allocv
.LBB5_12:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	_ZSt20__throw_length_errorPKc
.LBB5_13:
.Ltmp817:
	ldur	x1, [x19, #32]
	mov	x20, x0
	cbz	x1, .LBB5_15
// %bb.14:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB5_15:
	stur	xzr, [x19, #32]
	b	.LBB5_17
.LBB5_16:
.Ltmp814:
	mov	x20, x0
.LBB5_17:
	ldr	x0, [x19]
	cmp	x0, x23
	b.eq	.LBB5_19
// %bb.18:
	bl	_ZdlPv
.LBB5_19:
	mov	x0, x20
	bl	_Unwind_Resume
.Lfunc_end5:
	.size	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE, .Lfunc_end5-_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE,"aG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table5:
.Lexception4:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end4-.Lcst_begin4
.Lcst_begin4:
	.uleb128 .Lfunc_begin4-.Lfunc_begin4    // >> Call Site 1 <<
	.uleb128 .Ltmp812-.Lfunc_begin4         //   Call between .Lfunc_begin4 and .Ltmp812
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp812-.Lfunc_begin4         // >> Call Site 2 <<
	.uleb128 .Ltmp813-.Ltmp812              //   Call between .Ltmp812 and .Ltmp813
	.uleb128 .Ltmp814-.Lfunc_begin4         //     jumps to .Ltmp814
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp815-.Lfunc_begin4         // >> Call Site 3 <<
	.uleb128 .Ltmp816-.Ltmp815              //   Call between .Ltmp815 and .Ltmp816
	.uleb128 .Ltmp817-.Lfunc_begin4         //     jumps to .Ltmp817
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp816-.Lfunc_begin4         // >> Call Site 4 <<
	.uleb128 .Lfunc_end5-.Ltmp816           //   Call between .Ltmp816 and .Lfunc_end5
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end4:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE // -- Begin function _ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
	.p2align	2
	.type	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE,@function
_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE: // @_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception5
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
	mov	x19, x0
	mov	x0, x1
	mov	x21, x1
	bl	strlen
	add	x23, x19, #16
	mov	x20, x0
	cmp	x0, #16
	mov	x22, x23
	str	x23, [x19]
	b.lo	.LBB6_4
// %bb.1:
	tbnz	x20, #63, .LBB6_12
// %bb.2:
	adds	x0, x20, #1
	b.mi	.LBB6_11
// %bb.3:
	bl	_Znwm
	mov	x22, x0
	str	x20, [x19, #16]
	str	x0, [x19]
.LBB6_4:
	cbz	x20, .LBB6_8
// %bb.5:
	cmp	x20, #1
	b.ne	.LBB6_7
// %bb.6:
	ldrb	w8, [x21]
	strb	w8, [x22]
	b	.LBB6_8
.LBB6_7:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	bl	memcpy
.LBB6_8:
	str	x20, [x19, #8]
	strb	wzr, [x22, x20]
.Ltmp818:
	add	x0, x19, #32
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp819:
// %bb.9:
.Ltmp821:
	mov	x0, x19
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp822:
// %bb.10:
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
.LBB6_11:
	.cfi_restore_state
	bl	_ZSt17__throw_bad_allocv
.LBB6_12:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	_ZSt20__throw_length_errorPKc
.LBB6_13:
.Ltmp823:
	ldur	x1, [x19, #32]
	mov	x20, x0
	cbz	x1, .LBB6_15
// %bb.14:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB6_15:
	stur	xzr, [x19, #32]
	b	.LBB6_17
.LBB6_16:
.Ltmp820:
	mov	x20, x0
.LBB6_17:
	ldr	x0, [x19]
	cmp	x0, x23
	b.eq	.LBB6_19
// %bb.18:
	bl	_ZdlPv
.LBB6_19:
	mov	x0, x20
	bl	_Unwind_Resume
.Lfunc_end6:
	.size	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE, .Lfunc_end6-_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE,"aG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table6:
.Lexception5:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end5-.Lcst_begin5
.Lcst_begin5:
	.uleb128 .Lfunc_begin5-.Lfunc_begin5    // >> Call Site 1 <<
	.uleb128 .Ltmp818-.Lfunc_begin5         //   Call between .Lfunc_begin5 and .Ltmp818
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp818-.Lfunc_begin5         // >> Call Site 2 <<
	.uleb128 .Ltmp819-.Ltmp818              //   Call between .Ltmp818 and .Ltmp819
	.uleb128 .Ltmp820-.Lfunc_begin5         //     jumps to .Ltmp820
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp821-.Lfunc_begin5         // >> Call Site 3 <<
	.uleb128 .Ltmp822-.Ltmp821              //   Call between .Ltmp821 and .Ltmp822
	.uleb128 .Ltmp823-.Lfunc_begin5         //     jumps to .Ltmp823
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp822-.Lfunc_begin5         // >> Call Site 4 <<
	.uleb128 .Lfunc_end6-.Ltmp822           //   Call between .Ltmp822 and .Lfunc_end6
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end5:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE // -- Begin function _ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
	.p2align	2
	.type	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE,@function
_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE: // @_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception6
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
	mov	x19, x0
	mov	x0, x1
	mov	x21, x1
	bl	strlen
	add	x23, x19, #16
	mov	x20, x0
	cmp	x0, #16
	mov	x22, x23
	str	x23, [x19]
	b.lo	.LBB7_4
// %bb.1:
	tbnz	x20, #63, .LBB7_12
// %bb.2:
	adds	x0, x20, #1
	b.mi	.LBB7_11
// %bb.3:
	bl	_Znwm
	mov	x22, x0
	str	x20, [x19, #16]
	str	x0, [x19]
.LBB7_4:
	cbz	x20, .LBB7_8
// %bb.5:
	cmp	x20, #1
	b.ne	.LBB7_7
// %bb.6:
	ldrb	w8, [x21]
	strb	w8, [x22]
	b	.LBB7_8
.LBB7_7:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	bl	memcpy
.LBB7_8:
	str	x20, [x19, #8]
	strb	wzr, [x22, x20]
.Ltmp824:
	add	x0, x19, #32
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp825:
// %bb.9:
.Ltmp827:
	mov	x0, x19
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp828:
// %bb.10:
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
.LBB7_11:
	.cfi_restore_state
	bl	_ZSt17__throw_bad_allocv
.LBB7_12:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	_ZSt20__throw_length_errorPKc
.LBB7_13:
.Ltmp829:
	ldur	x1, [x19, #32]
	mov	x20, x0
	cbz	x1, .LBB7_15
// %bb.14:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB7_15:
	stur	xzr, [x19, #32]
	b	.LBB7_17
.LBB7_16:
.Ltmp826:
	mov	x20, x0
.LBB7_17:
	ldr	x0, [x19]
	cmp	x0, x23
	b.eq	.LBB7_19
// %bb.18:
	bl	_ZdlPv
.LBB7_19:
	mov	x0, x20
	bl	_Unwind_Resume
.Lfunc_end7:
	.size	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE, .Lfunc_end7-_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE,"aG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table7:
.Lexception6:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end6-.Lcst_begin6
.Lcst_begin6:
	.uleb128 .Lfunc_begin6-.Lfunc_begin6    // >> Call Site 1 <<
	.uleb128 .Ltmp824-.Lfunc_begin6         //   Call between .Lfunc_begin6 and .Ltmp824
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp824-.Lfunc_begin6         // >> Call Site 2 <<
	.uleb128 .Ltmp825-.Ltmp824              //   Call between .Ltmp824 and .Ltmp825
	.uleb128 .Ltmp826-.Lfunc_begin6         //     jumps to .Ltmp826
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp827-.Lfunc_begin6         // >> Call Site 3 <<
	.uleb128 .Ltmp828-.Ltmp827              //   Call between .Ltmp827 and .Ltmp828
	.uleb128 .Ltmp829-.Lfunc_begin6         //     jumps to .Ltmp829
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp828-.Lfunc_begin6         // >> Call Site 4 <<
	.uleb128 .Lfunc_end7-.Ltmp828           //   Call between .Ltmp828 and .Lfunc_end7
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end6:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE // -- Begin function _ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
	.p2align	2
	.type	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE,@function
_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE: // @_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Lfunc_begin7:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception7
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
	mov	x19, x0
	mov	x0, x1
	mov	x21, x1
	bl	strlen
	add	x23, x19, #16
	mov	x20, x0
	cmp	x0, #16
	mov	x22, x23
	str	x23, [x19]
	b.lo	.LBB8_4
// %bb.1:
	tbnz	x20, #63, .LBB8_12
// %bb.2:
	adds	x0, x20, #1
	b.mi	.LBB8_11
// %bb.3:
	bl	_Znwm
	mov	x22, x0
	str	x20, [x19, #16]
	str	x0, [x19]
.LBB8_4:
	cbz	x20, .LBB8_8
// %bb.5:
	cmp	x20, #1
	b.ne	.LBB8_7
// %bb.6:
	ldrb	w8, [x21]
	strb	w8, [x22]
	b	.LBB8_8
.LBB8_7:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	bl	memcpy
.LBB8_8:
	str	x20, [x19, #8]
	strb	wzr, [x22, x20]
.Ltmp830:
	add	x0, x19, #32
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp831:
// %bb.9:
.Ltmp833:
	mov	x0, x19
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp834:
// %bb.10:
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
.LBB8_11:
	.cfi_restore_state
	bl	_ZSt17__throw_bad_allocv
.LBB8_12:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	_ZSt20__throw_length_errorPKc
.LBB8_13:
.Ltmp835:
	ldur	x1, [x19, #32]
	mov	x20, x0
	cbz	x1, .LBB8_15
// %bb.14:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB8_15:
	stur	xzr, [x19, #32]
	b	.LBB8_17
.LBB8_16:
.Ltmp832:
	mov	x20, x0
.LBB8_17:
	ldr	x0, [x19]
	cmp	x0, x23
	b.eq	.LBB8_19
// %bb.18:
	bl	_ZdlPv
.LBB8_19:
	mov	x0, x20
	bl	_Unwind_Resume
.Lfunc_end8:
	.size	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE, .Lfunc_end8-_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE,"aG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table8:
.Lexception7:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end7-.Lcst_begin7
.Lcst_begin7:
	.uleb128 .Lfunc_begin7-.Lfunc_begin7    // >> Call Site 1 <<
	.uleb128 .Ltmp830-.Lfunc_begin7         //   Call between .Lfunc_begin7 and .Ltmp830
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp830-.Lfunc_begin7         // >> Call Site 2 <<
	.uleb128 .Ltmp831-.Ltmp830              //   Call between .Ltmp830 and .Ltmp831
	.uleb128 .Ltmp832-.Lfunc_begin7         //     jumps to .Ltmp832
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp833-.Lfunc_begin7         // >> Call Site 3 <<
	.uleb128 .Ltmp834-.Ltmp833              //   Call between .Ltmp833 and .Ltmp834
	.uleb128 .Ltmp835-.Lfunc_begin7         //     jumps to .Ltmp835
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp834-.Lfunc_begin7         // >> Call Site 4 <<
	.uleb128 .Lfunc_end8-.Ltmp834           //   Call between .Ltmp834 and .Lfunc_end8
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end7:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE // -- Begin function _ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
	.p2align	2
	.type	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE,@function
_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE: // @_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Lfunc_begin8:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception8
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
	mov	x19, x0
	mov	x0, x1
	mov	x21, x1
	bl	strlen
	add	x23, x19, #16
	mov	x20, x0
	cmp	x0, #16
	mov	x22, x23
	str	x23, [x19]
	b.lo	.LBB9_4
// %bb.1:
	tbnz	x20, #63, .LBB9_12
// %bb.2:
	adds	x0, x20, #1
	b.mi	.LBB9_11
// %bb.3:
	bl	_Znwm
	mov	x22, x0
	str	x20, [x19, #16]
	str	x0, [x19]
.LBB9_4:
	cbz	x20, .LBB9_8
// %bb.5:
	cmp	x20, #1
	b.ne	.LBB9_7
// %bb.6:
	ldrb	w8, [x21]
	strb	w8, [x22]
	b	.LBB9_8
.LBB9_7:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	bl	memcpy
.LBB9_8:
	str	x20, [x19, #8]
	strb	wzr, [x22, x20]
.Ltmp836:
	add	x0, x19, #32
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp837:
// %bb.9:
.Ltmp839:
	mov	x0, x19
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp840:
// %bb.10:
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
.LBB9_11:
	.cfi_restore_state
	bl	_ZSt17__throw_bad_allocv
.LBB9_12:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	_ZSt20__throw_length_errorPKc
.LBB9_13:
.Ltmp841:
	ldur	x1, [x19, #32]
	mov	x20, x0
	cbz	x1, .LBB9_15
// %bb.14:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB9_15:
	stur	xzr, [x19, #32]
	b	.LBB9_17
.LBB9_16:
.Ltmp838:
	mov	x20, x0
.LBB9_17:
	ldr	x0, [x19]
	cmp	x0, x23
	b.eq	.LBB9_19
// %bb.18:
	bl	_ZdlPv
.LBB9_19:
	mov	x0, x20
	bl	_Unwind_Resume
.Lfunc_end9:
	.size	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE, .Lfunc_end9-_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE,"aG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table9:
.Lexception8:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end8-.Lcst_begin8
.Lcst_begin8:
	.uleb128 .Lfunc_begin8-.Lfunc_begin8    // >> Call Site 1 <<
	.uleb128 .Ltmp836-.Lfunc_begin8         //   Call between .Lfunc_begin8 and .Ltmp836
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp836-.Lfunc_begin8         // >> Call Site 2 <<
	.uleb128 .Ltmp837-.Ltmp836              //   Call between .Ltmp836 and .Ltmp837
	.uleb128 .Ltmp838-.Lfunc_begin8         //     jumps to .Ltmp838
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp839-.Lfunc_begin8         // >> Call Site 3 <<
	.uleb128 .Ltmp840-.Ltmp839              //   Call between .Ltmp839 and .Ltmp840
	.uleb128 .Ltmp841-.Lfunc_begin8         //     jumps to .Ltmp841
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp840-.Lfunc_begin8         // >> Call Site 4 <<
	.uleb128 .Lfunc_end9-.Ltmp840           //   Call between .Ltmp840 and .Lfunc_end9
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end8:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE // -- Begin function _ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE
	.p2align	2
	.type	_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE,@function
_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE: // @_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE
.Lfunc_begin9:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception9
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
	mov	x19, x0
	mov	x0, x1
	mov	x21, x1
	bl	strlen
	add	x23, x19, #16
	mov	x20, x0
	cmp	x0, #16
	mov	x22, x23
	str	x23, [x19]
	b.lo	.LBB10_4
// %bb.1:
	tbnz	x20, #63, .LBB10_12
// %bb.2:
	adds	x0, x20, #1
	b.mi	.LBB10_11
// %bb.3:
	bl	_Znwm
	mov	x22, x0
	str	x20, [x19, #16]
	str	x0, [x19]
.LBB10_4:
	cbz	x20, .LBB10_8
// %bb.5:
	cmp	x20, #1
	b.ne	.LBB10_7
// %bb.6:
	ldrb	w8, [x21]
	strb	w8, [x22]
	b	.LBB10_8
.LBB10_7:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	bl	memcpy
.LBB10_8:
	str	x20, [x19, #8]
	strb	wzr, [x22, x20]
.Ltmp842:
	add	x0, x19, #32
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp843:
// %bb.9:
.Ltmp845:
	mov	x0, x19
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp846:
// %bb.10:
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
.LBB10_11:
	.cfi_restore_state
	bl	_ZSt17__throw_bad_allocv
.LBB10_12:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	_ZSt20__throw_length_errorPKc
.LBB10_13:
.Ltmp847:
	ldur	x1, [x19, #32]
	mov	x20, x0
	cbz	x1, .LBB10_15
// %bb.14:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB10_15:
	stur	xzr, [x19, #32]
	b	.LBB10_17
.LBB10_16:
.Ltmp844:
	mov	x20, x0
.LBB10_17:
	ldr	x0, [x19]
	cmp	x0, x23
	b.eq	.LBB10_19
// %bb.18:
	bl	_ZdlPv
.LBB10_19:
	mov	x0, x20
	bl	_Unwind_Resume
.Lfunc_end10:
	.size	_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE, .Lfunc_end10-_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE,"aG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table10:
.Lexception9:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end9-.Lcst_begin9
.Lcst_begin9:
	.uleb128 .Lfunc_begin9-.Lfunc_begin9    // >> Call Site 1 <<
	.uleb128 .Ltmp842-.Lfunc_begin9         //   Call between .Lfunc_begin9 and .Ltmp842
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp842-.Lfunc_begin9         // >> Call Site 2 <<
	.uleb128 .Ltmp843-.Ltmp842              //   Call between .Ltmp842 and .Ltmp843
	.uleb128 .Ltmp844-.Lfunc_begin9         //     jumps to .Ltmp844
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp845-.Lfunc_begin9         // >> Call Site 3 <<
	.uleb128 .Ltmp846-.Ltmp845              //   Call between .Ltmp845 and .Ltmp846
	.uleb128 .Ltmp847-.Lfunc_begin9         //     jumps to .Ltmp847
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp846-.Lfunc_begin9         // >> Call Site 4 <<
	.uleb128 .Lfunc_end10-.Ltmp846          //   Call between .Ltmp846 and .Lfunc_end10
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end9:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE
	.type	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE,@function
_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE: // @_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE
.Lfunc_begin10:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception10
// %bb.0:
	sub	sp, sp, #400
	.cfi_def_cfa_offset 400
	stp	x29, x30, [sp, #304]            // 16-byte Folded Spill
	stp	x28, x27, [sp, #320]            // 16-byte Folded Spill
	stp	x26, x25, [sp, #336]            // 16-byte Folded Spill
	stp	x24, x23, [sp, #352]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #368]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #384]            // 16-byte Folded Spill
	add	x29, sp, #304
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
	mov	w2, w1
	mov	x1, x0
	stp	xzr, xzr, [x29, #-32]
	stur	xzr, [x29, #-16]
.Ltmp848:
	sub	x0, x29, #48
	mov	x3, xzr
	str	x1, [sp]                        // 8-byte Folded Spill
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorC2ERKNS0_4pathENS_17directory_optionsEPSt10error_code
.Ltmp849:
// %bb.1:
	add	x8, sp, #144
	sub	x9, x29, #128
	add	x10, sp, #112
	add	x19, x8, #16
	add	x20, x9, #16
	add	x8, x10, #16
	stp	x20, x8, [sp, #24]              // 16-byte Folded Spill
	add	x10, sp, #72
	add	x8, sp, #40
	sub	x9, x29, #96
	mov	w24, #34079                     // =0x851f
	mov	w23, #5977                      // =0x1759
	add	x22, x10, #16
	add	x10, x8, #16
	add	x8, x9, #16
	movk	w24, #20971, lsl #16
	mov	w21, #100                       // =0x64
	adrp	x28, .L__const._ZNSt8__detail18__to_chars_10_implImEEvPcjT_.__digits
	add	x28, x28, :lo12:.L__const._ZNSt8__detail18__to_chars_10_implImEEvPcjT_.__digits
	movk	w23, #53687, lsl #16
	stp	xzr, xzr, [x29, #-64]
	stp	x10, x8, [sp, #8]               // 16-byte Folded Spill
	b	.LBB11_3
.LBB11_2:                               //   in Loop: Header=BB11_3 Depth=1
.Ltmp886:
	sub	x0, x29, #48
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorppEv
.Ltmp887:
.LBB11_3:                               // =>This Loop Header: Depth=1
                                        //     Child Loop BB11_7 Depth 2
                                        //     Child Loop BB11_23 Depth 2
                                        //     Child Loop BB11_75 Depth 2
                                        //     Child Loop BB11_90 Depth 2
	ldur	x8, [x29, #-56]
	ldur	x9, [x29, #-40]
	cmp	x9, x8
	b.eq	.LBB11_115
// %bb.4:                               //   in Loop: Header=BB11_3 Depth=1
	sub	x0, x29, #48
	bl	_ZNKSt10filesystem7__cxx1128recursive_directory_iterator5depthEv
	cmp	w0, #0
	cneg	w27, w0, mi
	cmp	w27, #10
	b.hs	.LBB11_6
// %bb.5:                               //   in Loop: Header=BB11_3 Depth=1
	mov	w20, #1                         // =0x1
	b	.LBB11_14
.LBB11_6:                               //   in Loop: Header=BB11_3 Depth=1
	mov	w20, #4                         // =0x4
	mov	w8, w27
.LBB11_7:                               //   Parent Loop BB11_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	cmp	w8, #99
	b.ls	.LBB11_12
// %bb.8:                               //   in Loop: Header=BB11_7 Depth=2
	cmp	w8, #999
	b.ls	.LBB11_13
// %bb.9:                               //   in Loop: Header=BB11_7 Depth=2
	lsr	w9, w8, #4
	cmp	w9, #625
	b.lo	.LBB11_14
// %bb.10:                              //   in Loop: Header=BB11_7 Depth=2
	umull	x9, w8, w23
	lsr	w8, w8, #5
	add	w20, w20, #4
	cmp	w8, #3124
	lsr	x9, x9, #45
	mov	w8, w9
	b.hi	.LBB11_7
// %bb.11:                              //   in Loop: Header=BB11_3 Depth=1
	sub	w20, w20, #3
	b	.LBB11_14
.LBB11_12:                              //   in Loop: Header=BB11_3 Depth=1
	sub	w20, w20, #2
	b	.LBB11_14
.LBB11_13:                              //   in Loop: Header=BB11_3 Depth=1
	sub	w20, w20, #1
.LBB11_14:                              //   in Loop: Header=BB11_3 Depth=1
	lsr	w23, w0, #31
	str	x19, [sp, #144]
	add	w25, w20, w23
	cmp	w25, #16
	b.lo	.LBB11_17
// %bb.15:                              //   in Loop: Header=BB11_3 Depth=1
.Ltmp851:
	add	x0, x25, #1
	bl	_Znwm
.Ltmp852:
// %bb.16:                              //   in Loop: Header=BB11_3 Depth=1
	mov	x26, x0
	str	x0, [sp, #144]
	str	x25, [sp, #160]
	b	.LBB11_20
.LBB11_17:                              //   in Loop: Header=BB11_3 Depth=1
	mov	x26, x19
	cbz	w25, .LBB11_21
// %bb.18:                              //   in Loop: Header=BB11_3 Depth=1
	cmp	w25, #1
	mov	x26, x19
	b.ne	.LBB11_20
// %bb.19:                              //   in Loop: Header=BB11_3 Depth=1
	mov	w8, #45                         // =0x2d
	mov	x26, x19
	strb	w8, [sp, #160]
	b	.LBB11_21
.LBB11_20:                              //   in Loop: Header=BB11_3 Depth=1
	mov	x0, x26
	mov	w1, #45                         // =0x2d
	mov	x2, x25
	bl	memset
.LBB11_21:                              //   in Loop: Header=BB11_3 Depth=1
	str	x25, [sp, #152]
	cmp	w27, #100
	strb	wzr, [x26, x25]
	ldr	x8, [sp, #144]
	add	x8, x8, w23, uxtw
	b.lo	.LBB11_26
// %bb.22:                              //   in Loop: Header=BB11_3 Depth=1
	ldr	x23, [sp, #8]                   // 8-byte Folded Reload
	sub	w10, w20, #2
.LBB11_23:                              //   Parent Loop BB11_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	umull	x9, w27, w24
	add	w13, w10, #1
	lsr	w14, w27, #4
	cmp	w14, #624
	lsr	x9, x9, #37
	msub	w11, w9, w21, w27
	mov	w27, w9
	ubfiz	x11, x11, #1, #32
	and	x12, x11, #0xfffffffe
	add	x12, x28, x12
	ldrb	w12, [x12, #1]
	strb	w12, [x8, w13, uxtw]
	ldrb	w11, [x28, x11]
	strb	w11, [x8, w10, uxtw]
	sub	w10, w10, #2
	b.hi	.LBB11_23
// %bb.24:                              //   in Loop: Header=BB11_3 Depth=1
	cmp	w9, #10
	b.lo	.LBB11_27
.LBB11_25:                              //   in Loop: Header=BB11_3 Depth=1
                                        // kill: def $w9 killed $w9 killed $x9 def $x9
	ubfiz	x9, x9, #1, #32
	and	x10, x9, #0xfffffffe
	add	x10, x28, x10
	ldrb	w10, [x10, #1]
	strb	w10, [x8, #1]
	ldrb	w9, [x28, x9]
	b	.LBB11_28
.LBB11_26:                              //   in Loop: Header=BB11_3 Depth=1
	ldr	x23, [sp, #8]                   // 8-byte Folded Reload
	mov	w9, w27
	cmp	w9, #10
	b.hs	.LBB11_25
.LBB11_27:                              //   in Loop: Header=BB11_3 Depth=1
	orr	w9, w9, #0x30
.LBB11_28:                              //   in Loop: Header=BB11_3 Depth=1
	strb	w9, [x8]
	mov	x8, #9223372036854775807        // =0x7fffffffffffffff
	ldr	x1, [sp, #152]
	cmp	x1, x8
	b.eq	.LBB11_136
// %bb.29:                              //   in Loop: Header=BB11_3 Depth=1
	ldr	x8, [sp, #144]
	ldr	x9, [sp, #160]
	mov	w10, #15                        // =0xf
	add	x20, x1, #1
	cmp	x8, x19
	csel	x9, x10, x9, eq
	cmp	x20, x9
	b.ls	.LBB11_31
// %bb.30:                              //   in Loop: Header=BB11_3 Depth=1
.Ltmp854:
	add	x0, sp, #144
	mov	x2, xzr
	adrp	x3, .L.str.47
	add	x3, x3, :lo12:.L.str.47
	mov	w4, #1                          // =0x1
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm
.Ltmp855:
	b	.LBB11_32
.LBB11_31:                              //   in Loop: Header=BB11_3 Depth=1
	mov	w9, #32                         // =0x20
	strb	w9, [x8, x1]
.LBB11_32:                              //   in Loop: Header=BB11_3 Depth=1
	ldr	x8, [sp, #144]
	str	x20, [sp, #152]
	ldr	x0, [sp, #24]                   // 8-byte Folded Reload
	strb	wzr, [x8, x20]
	ldr	x8, [sp, #144]
	stur	x0, [x29, #-128]
	cmp	x8, x19
	b.eq	.LBB11_34
// %bb.33:                              //   in Loop: Header=BB11_3 Depth=1
	ldp	x20, x9, [sp, #152]
	stur	x8, [x29, #-128]
	stur	x9, [x29, #-112]
	b	.LBB11_35
.LBB11_34:                              //   in Loop: Header=BB11_3 Depth=1
	ldr	x20, [sp, #152]
	mov	x1, x19
	add	x2, x20, #1
	bl	memcpy
.LBB11_35:                              //   in Loop: Header=BB11_3 Depth=1
	sub	x0, x29, #48
	stur	x20, [x29, #-120]
	stp	x19, xzr, [sp, #144]
	strb	wzr, [sp, #160]
	bl	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv
.Ltmp857:
	ldr	x1, [sp]                        // 8-byte Folded Reload
	add	x8, sp, #72
	bl	_ZNKSt10filesystem7__cxx114path18lexically_relativeERKS1_
.Ltmp858:
// %bb.36:                              //   in Loop: Header=BB11_3 Depth=1
	ldp	x26, x25, [sp, #72]
	ldp	x20, x8, [sp, #24]              // 16-byte Folded Reload
	str	x8, [sp, #112]
	cbnz	x26, .LBB11_38
// %bb.37:                              //   in Loop: Header=BB11_3 Depth=1
	cbnz	x25, .LBB11_138
.LBB11_38:                              //   in Loop: Header=BB11_3 Depth=1
	ldr	x27, [sp, #32]                  // 8-byte Folded Reload
	cmp	x25, #16
	b.lo	.LBB11_43
// %bb.39:                              //   in Loop: Header=BB11_3 Depth=1
	tbnz	x25, #63, .LBB11_142
// %bb.40:                              //   in Loop: Header=BB11_3 Depth=1
	adds	x0, x25, #1
	b.mi	.LBB11_134
// %bb.41:                              //   in Loop: Header=BB11_3 Depth=1
.Ltmp860:
	bl	_Znwm
.Ltmp861:
// %bb.42:                              //   in Loop: Header=BB11_3 Depth=1
	mov	x27, x0
	str	x0, [sp, #112]
	str	x25, [sp, #128]
.LBB11_43:                              //   in Loop: Header=BB11_3 Depth=1
	cbz	x25, .LBB11_47
// %bb.44:                              //   in Loop: Header=BB11_3 Depth=1
	cmp	x25, #1
	b.ne	.LBB11_46
// %bb.45:                              //   in Loop: Header=BB11_3 Depth=1
	ldrb	w8, [x26]
	strb	w8, [x27]
	b	.LBB11_47
.LBB11_46:                              //   in Loop: Header=BB11_3 Depth=1
	mov	x0, x27
	mov	x1, x26
	mov	x2, x25
	bl	memcpy
.LBB11_47:                              //   in Loop: Header=BB11_3 Depth=1
	str	x25, [sp, #120]
	strb	wzr, [x27, x25]
.Ltmp863:
	sub	x8, x29, #96
	sub	x0, x29, #128
	add	x1, sp, #112
	bl	_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_S9_
.Ltmp864:
// %bb.48:                              //   in Loop: Header=BB11_3 Depth=1
	ldr	x0, [sp, #112]
	ldr	x8, [sp, #32]                   // 8-byte Folded Reload
	cmp	x0, x8
	b.eq	.LBB11_50
// %bb.49:                              //   in Loop: Header=BB11_3 Depth=1
	bl	_ZdlPv
.LBB11_50:                              //   in Loop: Header=BB11_3 Depth=1
	ldr	x1, [sp, #104]
	cbz	x1, .LBB11_52
// %bb.51:                              //   in Loop: Header=BB11_3 Depth=1
	add	x8, sp, #72
	add	x0, x8, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB11_52:                              //   in Loop: Header=BB11_3 Depth=1
	ldr	x0, [sp, #72]
	str	xzr, [sp, #104]
	cmp	x0, x22
	b.eq	.LBB11_54
// %bb.53:                              //   in Loop: Header=BB11_3 Depth=1
	bl	_ZdlPv
.LBB11_54:                              //   in Loop: Header=BB11_3 Depth=1
	ldur	x0, [x29, #-128]
	cmp	x0, x20
	b.eq	.LBB11_56
// %bb.55:                              //   in Loop: Header=BB11_3 Depth=1
	bl	_ZdlPv
.LBB11_56:                              //   in Loop: Header=BB11_3 Depth=1
	mov	x20, #62915                     // =0xf5c3
	ldr	x0, [sp, #144]
	movk	x20, #23592, lsl #16
	movk	x20, #49807, lsl #32
	cmp	x0, x19
	movk	x20, #10485, lsl #48
	b.eq	.LBB11_58
// %bb.57:                              //   in Loop: Header=BB11_3 Depth=1
	bl	_ZdlPv
.LBB11_58:                              //   in Loop: Header=BB11_3 Depth=1
	sub	x0, x29, #48
	bl	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv
	ldrb	w8, [x0, #40]
	cbz	w8, .LBB11_61
// %bb.59:                              //   in Loop: Header=BB11_3 Depth=1
	cmp	w8, #3
	b.ne	.LBB11_63
.LBB11_60:                              //   in Loop: Header=BB11_3 Depth=1
	mov	w8, #27680                      // =0x6c20
	mov	w25, wzr
	mov	w4, #5                          // =0x5
	movk	w8, #28265, lsl #16
	mov	x3, x22
	strb	wzr, [sp, #93]
	str	w8, [x22]
	mov	w8, #107                        // =0x6b
	strb	w8, [x22, #4]
	mov	w8, #5                          // =0x5
	stp	x22, x8, [sp, #72]
	b	.LBB11_100
.LBB11_61:                              //   in Loop: Header=BB11_3 Depth=1
.Ltmp866:
	bl	_ZNSt10filesystem14symlink_statusERKNS_7__cxx114pathE
.Ltmp867:
// %bb.62:                              //   in Loop: Header=BB11_3 Depth=1
	and	w8, w0, #0xff
	cmp	w8, #3
	b.eq	.LBB11_60
.LBB11_63:                              //   in Loop: Header=BB11_3 Depth=1
	sub	x0, x29, #48
	bl	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv
	ldrb	w8, [x0, #40]
	cmp	w8, #3
	b.eq	.LBB11_65
// %bb.64:                              //   in Loop: Header=BB11_3 Depth=1
	cbnz	w8, .LBB11_67
.LBB11_65:                              //   in Loop: Header=BB11_3 Depth=1
.Ltmp869:
	bl	_ZNSt10filesystem6statusERKNS_7__cxx114pathE
.Ltmp870:
// %bb.66:                              //   in Loop: Header=BB11_3 Depth=1
	and	w8, w0, #0xff
.LBB11_67:                              //   in Loop: Header=BB11_3 Depth=1
	cmp	w8, #2
	b.ne	.LBB11_69
// %bb.68:                              //   in Loop: Header=BB11_3 Depth=1
	mov	w8, #26144                      // =0x6620
	mov	w25, wzr
	mov	w4, #7                          // =0x7
	movk	w8, #27759, lsl #16
	mov	x3, x22
	strb	wzr, [sp, #95]
	str	w8, [x22]
	mov	w8, #25708                      // =0x646c
	movk	w8, #29285, lsl #16
	stur	w8, [x22, #3]
	mov	w8, #7                          // =0x7
	stp	x22, x8, [sp, #72]
	b	.LBB11_100
.LBB11_69:                              //   in Loop: Header=BB11_3 Depth=1
	sub	x0, x29, #48
	bl	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv
.Ltmp872:
	bl	_ZNSt10filesystem9file_sizeERKNS_7__cxx114pathE
.Ltmp873:
// %bb.70:                              //   in Loop: Header=BB11_3 Depth=1
	mov	x25, x0
	cmp	x0, #10
	b.hs	.LBB11_74
// %bb.71:                              //   in Loop: Header=BB11_3 Depth=1
	str	x23, [sp, #40]
.LBB11_72:                              //   in Loop: Header=BB11_3 Depth=1
	mov	w26, #1                         // =0x1
	strb	wzr, [sp, #56]
.LBB11_73:                              //   in Loop: Header=BB11_3 Depth=1
	mov	x27, x23
	b	.LBB11_88
.LBB11_74:                              //   in Loop: Header=BB11_3 Depth=1
	mov	w8, #4                          // =0x4
	mov	x9, x25
.LBB11_75:                              //   Parent Loop BB11_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	cmp	x9, #99
	b.ls	.LBB11_80
// %bb.76:                              //   in Loop: Header=BB11_75 Depth=2
	cmp	x9, #999
	b.ls	.LBB11_81
// %bb.77:                              //   in Loop: Header=BB11_75 Depth=2
	lsr	x10, x9, #4
	cmp	x10, #625
	b.lo	.LBB11_82
// %bb.78:                              //   in Loop: Header=BB11_75 Depth=2
	mov	x10, #22859                     // =0x594b
	add	w8, w8, #4
	movk	x10, #14470, lsl #16
	movk	x10, #50646, lsl #32
	movk	x10, #13421, lsl #48
	umulh	x10, x9, x10
	lsr	x9, x9, #5
	cmp	x9, #3124
	lsr	x10, x10, #11
	mov	x9, x10
	b.hi	.LBB11_75
// %bb.79:                              //   in Loop: Header=BB11_3 Depth=1
	sub	w8, w8, #3
	b	.LBB11_82
.LBB11_80:                              //   in Loop: Header=BB11_3 Depth=1
	sub	w8, w8, #2
	b	.LBB11_82
.LBB11_81:                              //   in Loop: Header=BB11_3 Depth=1
	sub	w8, w8, #1
.LBB11_82:                              //   in Loop: Header=BB11_3 Depth=1
	cmp	w8, #16
	mov	w26, w8
	str	x23, [sp, #40]
	b.lo	.LBB11_85
// %bb.83:                              //   in Loop: Header=BB11_3 Depth=1
.Ltmp874:
	add	x0, x26, #1
	bl	_Znwm
.Ltmp875:
// %bb.84:                              //   in Loop: Header=BB11_3 Depth=1
	mov	x27, x0
	str	x0, [sp, #40]
	str	x26, [sp, #56]
	b	.LBB11_87
.LBB11_85:                              //   in Loop: Header=BB11_3 Depth=1
	cbz	w26, .LBB11_73
// %bb.86:                              //   in Loop: Header=BB11_3 Depth=1
	cmp	w26, #1
	mov	x27, x23
	b.eq	.LBB11_72
.LBB11_87:                              //   in Loop: Header=BB11_3 Depth=1
	mov	x0, x27
	mov	w1, wzr
	mov	x2, x26
	bl	memset
.LBB11_88:                              //   in Loop: Header=BB11_3 Depth=1
	str	x26, [sp, #48]
	cmp	x25, #100
	strb	wzr, [x27, x26]
	ldr	x8, [sp, #40]
	b.lo	.LBB11_93
// %bb.89:                              //   in Loop: Header=BB11_3 Depth=1
	ldr	w9, [sp, #48]
	sub	w10, w9, #2
.LBB11_90:                              //   Parent Loop BB11_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	lsr	x9, x25, #2
	add	w12, w10, #1
	lsr	x14, x25, #4
	umulh	x9, x9, x20
	cmp	x14, #624
	lsr	x9, x9, #2
	msub	x11, x9, x21, x25
	mov	x25, x9
	add	x11, x28, x11, lsl #1
	ldrb	w13, [x11, #1]
	strb	w13, [x8, w12, uxtw]
	ldrb	w11, [x11]
	strb	w11, [x8, w10, uxtw]
	sub	w10, w10, #2
	b.hi	.LBB11_90
// %bb.91:                              //   in Loop: Header=BB11_3 Depth=1
	cmp	x9, #10
	b.lo	.LBB11_94
.LBB11_92:                              //   in Loop: Header=BB11_3 Depth=1
	add	x9, x28, x9, lsl #1
	ldrb	w10, [x9, #1]
	strb	w10, [x8, #1]
	ldrb	w9, [x9]
	b	.LBB11_95
.LBB11_93:                              //   in Loop: Header=BB11_3 Depth=1
	mov	x9, x25
	cmp	x9, #10
	b.hs	.LBB11_92
.LBB11_94:                              //   in Loop: Header=BB11_3 Depth=1
	orr	w9, w9, #0x30
.LBB11_95:                              //   in Loop: Header=BB11_3 Depth=1
	strb	w9, [x8]
.Ltmp877:
	add	x0, sp, #40
	mov	x1, xzr
	mov	x2, xzr
	adrp	x3, .L.str.56
	add	x3, x3, :lo12:.L.str.56
	mov	w4, #6                          // =0x6
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm
.Ltmp878:
// %bb.96:                              //   in Loop: Header=BB11_3 Depth=1
	str	x22, [sp, #72]
	mov	x20, x0
	ldr	x1, [x20], #16
	cmp	x1, x20
	b.eq	.LBB11_98
// %bb.97:                              //   in Loop: Header=BB11_3 Depth=1
	ldr	x8, [x0, #16]
	str	x1, [sp, #72]
	str	x8, [sp, #88]
	ldr	x23, [x0, #8]
	b	.LBB11_99
.LBB11_98:                              //   in Loop: Header=BB11_3 Depth=1
	ldr	x23, [x0, #8]
	mov	x25, x0
	mov	x0, x22
	add	x2, x23, #1
	bl	memcpy
	mov	x0, x25
.LBB11_99:                              //   in Loop: Header=BB11_3 Depth=1
	str	x23, [sp, #80]
	ldr	x23, [sp, #8]                   // 8-byte Folded Reload
	mov	w25, #1                         // =0x1
	stp	x20, xzr, [x0]
	ldp	x3, x4, [sp, #72]
	strb	wzr, [x0, #16]
.LBB11_100:                             //   in Loop: Header=BB11_3 Depth=1
	ldur	x1, [x29, #-88]
	eor	x8, x1, #0x7fffffffffffffff
	cmp	x8, x4
	b.lo	.LBB11_140
// %bb.101:                             //   in Loop: Header=BB11_3 Depth=1
	ldur	x8, [x29, #-96]
	ldr	x10, [sp, #16]                  // 8-byte Folded Reload
	add	x20, x1, x4
	ldur	x9, [x29, #-80]
	cmp	x8, x10
	mov	w10, #15                        // =0xf
	csel	x9, x10, x9, eq
	cmp	x20, x9
	b.ls	.LBB11_103
// %bb.102:                             //   in Loop: Header=BB11_3 Depth=1
.Ltmp880:
	sub	x0, x29, #96
	mov	x2, xzr
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm
.Ltmp881:
	b	.LBB11_107
.LBB11_103:                             //   in Loop: Header=BB11_3 Depth=1
	cbz	x4, .LBB11_107
// %bb.104:                             //   in Loop: Header=BB11_3 Depth=1
	cmp	x4, #1
	b.ne	.LBB11_106
// %bb.105:                             //   in Loop: Header=BB11_3 Depth=1
	ldrb	w9, [x3]
	strb	w9, [x8, x1]
	b	.LBB11_107
.LBB11_106:                             //   in Loop: Header=BB11_3 Depth=1
	add	x0, x8, x1
	mov	x1, x3
	mov	x2, x4
	bl	memcpy
.LBB11_107:                             //   in Loop: Header=BB11_3 Depth=1
	ldur	x8, [x29, #-96]
	stur	x20, [x29, #-88]
	strb	wzr, [x8, x20]
	ldr	x0, [sp, #72]
	cmp	x0, x22
	b.eq	.LBB11_109
// %bb.108:                             //   in Loop: Header=BB11_3 Depth=1
	bl	_ZdlPv
.LBB11_109:                             //   in Loop: Header=BB11_3 Depth=1
	cbz	w25, .LBB11_112
// %bb.110:                             //   in Loop: Header=BB11_3 Depth=1
	ldr	x0, [sp, #40]
	cmp	x0, x23
	b.eq	.LBB11_112
// %bb.111:                             //   in Loop: Header=BB11_3 Depth=1
	bl	_ZdlPv
.LBB11_112:                             //   in Loop: Header=BB11_3 Depth=1
.Ltmp883:
	sub	x0, x29, #32
	sub	x1, x29, #96
	bl	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE9push_backERKS5_
.Ltmp884:
// %bb.113:                             //   in Loop: Header=BB11_3 Depth=1
	ldur	x0, [x29, #-96]
	ldr	x8, [sp, #16]                   // 8-byte Folded Reload
	mov	w23, #5977                      // =0x1759
	movk	w23, #53687, lsl #16
	cmp	x0, x8
	b.eq	.LBB11_2
// %bb.114:                             //   in Loop: Header=BB11_3 Depth=1
	bl	_ZdlPv
	b	.LBB11_2
.LBB11_115:
	sub	x0, x29, #64
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev
	sub	x0, x29, #48
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev
	ldp	x20, x19, [x29, #-32]
	cmp	x20, x19
	b.eq	.LBB11_124
// %bb.116:
	sub	x21, x19, x20
	mov	w9, #126                        // =0x7e
	asr	x8, x21, #5
	clz	x8, x8
	sub	x2, x9, x8, lsl #1
.Ltmp902:
	mov	x0, x20
	mov	x1, x19
	bl	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_
.Ltmp903:
// %bb.117:
	cmp	x21, #513
	b.lt	.LBB11_123
// %bb.118:
	add	x21, x20, #512
.Ltmp906:
	mov	x0, x20
	mov	x1, x21
	bl	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_
.Ltmp907:
// %bb.119:
	cmp	x21, x19
	b.eq	.LBB11_124
// %bb.120:
	add	x20, x20, #512
.LBB11_121:                             // =>This Inner Loop Header: Depth=1
.Ltmp909:
	mov	x0, x20
	bl	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_
.Ltmp910:
// %bb.122:                             //   in Loop: Header=BB11_121 Depth=1
	add	x21, x21, #32
	add	x20, x20, #32
	cmp	x21, x19
	b.ne	.LBB11_121
	b	.LBB11_124
.LBB11_123:
.Ltmp904:
	mov	x0, x20
	mov	x1, x19
	bl	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_
.Ltmp905:
.LBB11_124:
	ldp	x19, x20, [x29, #-32]
	cmp	x19, x20
	b.eq	.LBB11_131
.LBB11_125:                             // =>This Inner Loop Header: Depth=1
	ldr	x0, [x19], #32
	bl	puts
	cmp	x19, x20
	b.ne	.LBB11_125
// %bb.126:
	ldp	x20, x19, [x29, #-32]
	cmp	x20, x19
	b.ne	.LBB11_128
	b	.LBB11_131
.LBB11_127:                             //   in Loop: Header=BB11_128 Depth=1
	add	x20, x20, #16
	cmp	x20, x19
	b.eq	.LBB11_130
.LBB11_128:                             // =>This Inner Loop Header: Depth=1
	ldr	x0, [x20], #16
	cmp	x0, x20
	b.eq	.LBB11_127
// %bb.129:                             //   in Loop: Header=BB11_128 Depth=1
	bl	_ZdlPv
	b	.LBB11_127
.LBB11_130:
	ldur	x19, [x29, #-32]
.LBB11_131:
	cbz	x19, .LBB11_133
// %bb.132:
	mov	x0, x19
	bl	_ZdlPv
.LBB11_133:
	.cfi_def_cfa wsp, 400
	ldp	x20, x19, [sp, #384]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #368]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #352]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #336]            // 16-byte Folded Reload
	ldp	x28, x27, [sp, #320]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #304]            // 16-byte Folded Reload
	add	sp, sp, #400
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
.LBB11_134:
	.cfi_restore_state
.Ltmp892:
	bl	_ZSt17__throw_bad_allocv
.Ltmp893:
// %bb.135:
.LBB11_136:
.Ltmp899:
	adrp	x0, .L.str.60
	add	x0, x0, :lo12:.L.str.60
	bl	_ZSt20__throw_length_errorPKc
.Ltmp900:
// %bb.137:
.LBB11_138:
.Ltmp896:
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	bl	_ZSt19__throw_logic_errorPKc
.Ltmp897:
// %bb.139:
.LBB11_140:
.Ltmp889:
	adrp	x0, .L.str.60
	add	x0, x0, :lo12:.L.str.60
	bl	_ZSt20__throw_length_errorPKc
.Ltmp890:
// %bb.141:
.LBB11_142:
.Ltmp894:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	_ZSt20__throw_length_errorPKc
.Ltmp895:
// %bb.143:
.LBB11_144:
.Ltmp850:
	b	.LBB11_147
.LBB11_145:
.Ltmp908:
	b	.LBB11_147
.LBB11_146:
.Ltmp911:
.LBB11_147:
	mov	x21, x0
	b	.LBB11_180
.LBB11_148:
.Ltmp879:
	ldr	x8, [sp, #40]
	mov	x21, x0
	cmp	x8, x23
	b.eq	.LBB11_159
// %bb.149:
	mov	x0, x8
	bl	_ZdlPv
	b	.LBB11_159
.LBB11_150:
.Ltmp876:
	b	.LBB11_158
.LBB11_151:
.Ltmp871:
	b	.LBB11_158
.LBB11_152:
.Ltmp868:
	b	.LBB11_158
.LBB11_153:
.Ltmp862:
	b	.LBB11_173
.LBB11_154:
.Ltmp882:
	b	.LBB11_165
.LBB11_155:
.Ltmp853:
	bl	__clang_call_terminate
.LBB11_156:
.Ltmp856:
	mov	x21, x0
	b	.LBB11_177
.LBB11_157:
.Ltmp885:
.LBB11_158:
	mov	x21, x0
.LBB11_159:
	ldur	x0, [x29, #-96]
	ldr	x8, [sp, #16]                   // 8-byte Folded Reload
	cmp	x0, x8
	b.ne	.LBB11_178
	b	.LBB11_179
.LBB11_160:
.Ltmp865:
	ldr	x8, [sp, #112]
	ldr	x9, [sp, #32]                   // 8-byte Folded Reload
	mov	x21, x0
	cmp	x8, x9
	b.eq	.LBB11_162
// %bb.161:
	mov	x0, x8
	bl	_ZdlPv
.LBB11_162:
	ldr	x20, [sp, #24]                  // 8-byte Folded Reload
	b	.LBB11_174
.LBB11_163:
.Ltmp888:
	mov	x21, x0
	b	.LBB11_179
.LBB11_164:
.Ltmp891:
.LBB11_165:
	mov	x21, x0
	ldr	x0, [sp, #72]
	cmp	x0, x22
	b.ne	.LBB11_167
// %bb.166:
	tbz	w25, #0, .LBB11_159
	b	.LBB11_168
.LBB11_167:
	bl	_ZdlPv
	cbz	w25, .LBB11_159
.LBB11_168:
	ldr	x0, [sp, #40]
	ldr	x8, [sp, #8]                    // 8-byte Folded Reload
	cmp	x0, x8
	b.eq	.LBB11_159
// %bb.169:
	bl	_ZdlPv
	b	.LBB11_159
.LBB11_170:
.Ltmp901:
	mov	x21, x0
	b	.LBB11_177
.LBB11_171:
.Ltmp859:
	ldr	x20, [sp, #24]                  // 8-byte Folded Reload
	mov	x21, x0
	b	.LBB11_175
.LBB11_172:
.Ltmp898:
.LBB11_173:
	mov	x21, x0
.LBB11_174:
	add	x0, sp, #72
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB11_175:
	ldur	x0, [x29, #-128]
	cmp	x0, x20
	b.eq	.LBB11_177
// %bb.176:
	bl	_ZdlPv
.LBB11_177:
	ldr	x0, [sp, #144]
	cmp	x0, x19
	b.eq	.LBB11_179
.LBB11_178:
	bl	_ZdlPv
.LBB11_179:
	sub	x0, x29, #64
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev
	sub	x0, x29, #48
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev
.LBB11_180:
	sub	x0, x29, #32
	bl	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	mov	x0, x21
	bl	_Unwind_Resume
.Lfunc_end11:
	.size	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE, .Lfunc_end11-_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table11:
.Lexception10:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase1-.Lttbaseref1
.Lttbaseref1:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end10-.Lcst_begin10
.Lcst_begin10:
	.uleb128 .Ltmp848-.Lfunc_begin10        // >> Call Site 1 <<
	.uleb128 .Ltmp849-.Ltmp848              //   Call between .Ltmp848 and .Ltmp849
	.uleb128 .Ltmp850-.Lfunc_begin10        //     jumps to .Ltmp850
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp886-.Lfunc_begin10        // >> Call Site 2 <<
	.uleb128 .Ltmp887-.Ltmp886              //   Call between .Ltmp886 and .Ltmp887
	.uleb128 .Ltmp888-.Lfunc_begin10        //     jumps to .Ltmp888
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp851-.Lfunc_begin10        // >> Call Site 3 <<
	.uleb128 .Ltmp852-.Ltmp851              //   Call between .Ltmp851 and .Ltmp852
	.uleb128 .Ltmp853-.Lfunc_begin10        //     jumps to .Ltmp853
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp852-.Lfunc_begin10        // >> Call Site 4 <<
	.uleb128 .Ltmp854-.Ltmp852              //   Call between .Ltmp852 and .Ltmp854
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp854-.Lfunc_begin10        // >> Call Site 5 <<
	.uleb128 .Ltmp855-.Ltmp854              //   Call between .Ltmp854 and .Ltmp855
	.uleb128 .Ltmp856-.Lfunc_begin10        //     jumps to .Ltmp856
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp855-.Lfunc_begin10        // >> Call Site 6 <<
	.uleb128 .Ltmp857-.Ltmp855              //   Call between .Ltmp855 and .Ltmp857
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp857-.Lfunc_begin10        // >> Call Site 7 <<
	.uleb128 .Ltmp858-.Ltmp857              //   Call between .Ltmp857 and .Ltmp858
	.uleb128 .Ltmp859-.Lfunc_begin10        //     jumps to .Ltmp859
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp860-.Lfunc_begin10        // >> Call Site 8 <<
	.uleb128 .Ltmp861-.Ltmp860              //   Call between .Ltmp860 and .Ltmp861
	.uleb128 .Ltmp862-.Lfunc_begin10        //     jumps to .Ltmp862
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp861-.Lfunc_begin10        // >> Call Site 9 <<
	.uleb128 .Ltmp863-.Ltmp861              //   Call between .Ltmp861 and .Ltmp863
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp863-.Lfunc_begin10        // >> Call Site 10 <<
	.uleb128 .Ltmp864-.Ltmp863              //   Call between .Ltmp863 and .Ltmp864
	.uleb128 .Ltmp865-.Lfunc_begin10        //     jumps to .Ltmp865
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp866-.Lfunc_begin10        // >> Call Site 11 <<
	.uleb128 .Ltmp867-.Ltmp866              //   Call between .Ltmp866 and .Ltmp867
	.uleb128 .Ltmp868-.Lfunc_begin10        //     jumps to .Ltmp868
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp869-.Lfunc_begin10        // >> Call Site 12 <<
	.uleb128 .Ltmp870-.Ltmp869              //   Call between .Ltmp869 and .Ltmp870
	.uleb128 .Ltmp871-.Lfunc_begin10        //     jumps to .Ltmp871
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp872-.Lfunc_begin10        // >> Call Site 13 <<
	.uleb128 .Ltmp875-.Ltmp872              //   Call between .Ltmp872 and .Ltmp875
	.uleb128 .Ltmp876-.Lfunc_begin10        //     jumps to .Ltmp876
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp875-.Lfunc_begin10        // >> Call Site 14 <<
	.uleb128 .Ltmp877-.Ltmp875              //   Call between .Ltmp875 and .Ltmp877
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp877-.Lfunc_begin10        // >> Call Site 15 <<
	.uleb128 .Ltmp878-.Ltmp877              //   Call between .Ltmp877 and .Ltmp878
	.uleb128 .Ltmp879-.Lfunc_begin10        //     jumps to .Ltmp879
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp878-.Lfunc_begin10        // >> Call Site 16 <<
	.uleb128 .Ltmp880-.Ltmp878              //   Call between .Ltmp878 and .Ltmp880
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp880-.Lfunc_begin10        // >> Call Site 17 <<
	.uleb128 .Ltmp881-.Ltmp880              //   Call between .Ltmp880 and .Ltmp881
	.uleb128 .Ltmp882-.Lfunc_begin10        //     jumps to .Ltmp882
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp881-.Lfunc_begin10        // >> Call Site 18 <<
	.uleb128 .Ltmp883-.Ltmp881              //   Call between .Ltmp881 and .Ltmp883
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp883-.Lfunc_begin10        // >> Call Site 19 <<
	.uleb128 .Ltmp884-.Ltmp883              //   Call between .Ltmp883 and .Ltmp884
	.uleb128 .Ltmp885-.Lfunc_begin10        //     jumps to .Ltmp885
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp902-.Lfunc_begin10        // >> Call Site 20 <<
	.uleb128 .Ltmp907-.Ltmp902              //   Call between .Ltmp902 and .Ltmp907
	.uleb128 .Ltmp908-.Lfunc_begin10        //     jumps to .Ltmp908
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp909-.Lfunc_begin10        // >> Call Site 21 <<
	.uleb128 .Ltmp910-.Ltmp909              //   Call between .Ltmp909 and .Ltmp910
	.uleb128 .Ltmp911-.Lfunc_begin10        //     jumps to .Ltmp911
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp904-.Lfunc_begin10        // >> Call Site 22 <<
	.uleb128 .Ltmp905-.Ltmp904              //   Call between .Ltmp904 and .Ltmp905
	.uleb128 .Ltmp908-.Lfunc_begin10        //     jumps to .Ltmp908
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp892-.Lfunc_begin10        // >> Call Site 23 <<
	.uleb128 .Ltmp893-.Ltmp892              //   Call between .Ltmp892 and .Ltmp893
	.uleb128 .Ltmp898-.Lfunc_begin10        //     jumps to .Ltmp898
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp899-.Lfunc_begin10        // >> Call Site 24 <<
	.uleb128 .Ltmp900-.Ltmp899              //   Call between .Ltmp899 and .Ltmp900
	.uleb128 .Ltmp901-.Lfunc_begin10        //     jumps to .Ltmp901
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp896-.Lfunc_begin10        // >> Call Site 25 <<
	.uleb128 .Ltmp897-.Ltmp896              //   Call between .Ltmp896 and .Ltmp897
	.uleb128 .Ltmp898-.Lfunc_begin10        //     jumps to .Ltmp898
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp889-.Lfunc_begin10        // >> Call Site 26 <<
	.uleb128 .Ltmp890-.Ltmp889              //   Call between .Ltmp889 and .Ltmp890
	.uleb128 .Ltmp891-.Lfunc_begin10        //     jumps to .Ltmp891
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp894-.Lfunc_begin10        // >> Call Site 27 <<
	.uleb128 .Ltmp895-.Ltmp894              //   Call between .Ltmp894 and .Ltmp895
	.uleb128 .Ltmp898-.Lfunc_begin10        //     jumps to .Ltmp898
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp895-.Lfunc_begin10        // >> Call Site 28 <<
	.uleb128 .Lfunc_end11-.Ltmp895          //   Call between .Ltmp895 and .Lfunc_end11
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end10:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase1:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE // -- Begin function _ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE
	.p2align	2
	.type	_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE,@function
_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE: // @_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE
.Lfunc_begin11:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception11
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
	mov	x19, x0
	mov	x0, x1
	mov	x21, x1
	bl	strlen
	add	x23, x19, #16
	mov	x20, x0
	cmp	x0, #16
	mov	x22, x23
	str	x23, [x19]
	b.lo	.LBB12_4
// %bb.1:
	tbnz	x20, #63, .LBB12_12
// %bb.2:
	adds	x0, x20, #1
	b.mi	.LBB12_11
// %bb.3:
	bl	_Znwm
	mov	x22, x0
	str	x20, [x19, #16]
	str	x0, [x19]
.LBB12_4:
	cbz	x20, .LBB12_8
// %bb.5:
	cmp	x20, #1
	b.ne	.LBB12_7
// %bb.6:
	ldrb	w8, [x21]
	strb	w8, [x22]
	b	.LBB12_8
.LBB12_7:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	bl	memcpy
.LBB12_8:
	str	x20, [x19, #8]
	strb	wzr, [x22, x20]
.Ltmp912:
	add	x0, x19, #32
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp913:
// %bb.9:
.Ltmp915:
	mov	x0, x19
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp916:
// %bb.10:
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
.LBB12_11:
	.cfi_restore_state
	bl	_ZSt17__throw_bad_allocv
.LBB12_12:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	_ZSt20__throw_length_errorPKc
.LBB12_13:
.Ltmp917:
	ldur	x1, [x19, #32]
	mov	x20, x0
	cbz	x1, .LBB12_15
// %bb.14:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB12_15:
	stur	xzr, [x19, #32]
	b	.LBB12_17
.LBB12_16:
.Ltmp914:
	mov	x20, x0
.LBB12_17:
	ldr	x0, [x19]
	cmp	x0, x23
	b.eq	.LBB12_19
// %bb.18:
	bl	_ZdlPv
.LBB12_19:
	mov	x0, x20
	bl	_Unwind_Resume
.Lfunc_end12:
	.size	_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE, .Lfunc_end12-_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE,"aG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table12:
.Lexception11:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end11-.Lcst_begin11
.Lcst_begin11:
	.uleb128 .Lfunc_begin11-.Lfunc_begin11  // >> Call Site 1 <<
	.uleb128 .Ltmp912-.Lfunc_begin11        //   Call between .Lfunc_begin11 and .Ltmp912
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp912-.Lfunc_begin11        // >> Call Site 2 <<
	.uleb128 .Ltmp913-.Ltmp912              //   Call between .Ltmp912 and .Ltmp913
	.uleb128 .Ltmp914-.Lfunc_begin11        //     jumps to .Ltmp914
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp915-.Lfunc_begin11        // >> Call Site 3 <<
	.uleb128 .Ltmp916-.Ltmp915              //   Call between .Ltmp915 and .Ltmp916
	.uleb128 .Ltmp917-.Lfunc_begin11        //     jumps to .Ltmp917
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp916-.Lfunc_begin11        // >> Call Site 4 <<
	.uleb128 .Lfunc_end12-.Ltmp916          //   Call between .Ltmp916 and .Lfunc_end12
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end11:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE // -- Begin function _ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE
	.p2align	2
	.type	_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE,@function
_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE: // @_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE
.Lfunc_begin12:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception12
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
	mov	x19, x0
	mov	x0, x1
	mov	x21, x1
	bl	strlen
	add	x23, x19, #16
	mov	x20, x0
	cmp	x0, #16
	mov	x22, x23
	str	x23, [x19]
	b.lo	.LBB13_4
// %bb.1:
	tbnz	x20, #63, .LBB13_12
// %bb.2:
	adds	x0, x20, #1
	b.mi	.LBB13_11
// %bb.3:
	bl	_Znwm
	mov	x22, x0
	str	x20, [x19, #16]
	str	x0, [x19]
.LBB13_4:
	cbz	x20, .LBB13_8
// %bb.5:
	cmp	x20, #1
	b.ne	.LBB13_7
// %bb.6:
	ldrb	w8, [x21]
	strb	w8, [x22]
	b	.LBB13_8
.LBB13_7:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	bl	memcpy
.LBB13_8:
	str	x20, [x19, #8]
	strb	wzr, [x22, x20]
.Ltmp918:
	add	x0, x19, #32
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp919:
// %bb.9:
.Ltmp921:
	mov	x0, x19
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp922:
// %bb.10:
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
.LBB13_11:
	.cfi_restore_state
	bl	_ZSt17__throw_bad_allocv
.LBB13_12:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	_ZSt20__throw_length_errorPKc
.LBB13_13:
.Ltmp923:
	ldur	x1, [x19, #32]
	mov	x20, x0
	cbz	x1, .LBB13_15
// %bb.14:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB13_15:
	stur	xzr, [x19, #32]
	b	.LBB13_17
.LBB13_16:
.Ltmp920:
	mov	x20, x0
.LBB13_17:
	ldr	x0, [x19]
	cmp	x0, x23
	b.eq	.LBB13_19
// %bb.18:
	bl	_ZdlPv
.LBB13_19:
	mov	x0, x20
	bl	_Unwind_Resume
.Lfunc_end13:
	.size	_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE, .Lfunc_end13-_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE,"aG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table13:
.Lexception12:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end12-.Lcst_begin12
.Lcst_begin12:
	.uleb128 .Lfunc_begin12-.Lfunc_begin12  // >> Call Site 1 <<
	.uleb128 .Ltmp918-.Lfunc_begin12        //   Call between .Lfunc_begin12 and .Ltmp918
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp918-.Lfunc_begin12        // >> Call Site 2 <<
	.uleb128 .Ltmp919-.Ltmp918              //   Call between .Ltmp918 and .Ltmp919
	.uleb128 .Ltmp920-.Lfunc_begin12        //     jumps to .Ltmp920
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp921-.Lfunc_begin12        // >> Call Site 3 <<
	.uleb128 .Ltmp922-.Ltmp921              //   Call between .Ltmp921 and .Ltmp922
	.uleb128 .Ltmp923-.Lfunc_begin12        //     jumps to .Ltmp923
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp922-.Lfunc_begin12        // >> Call Site 4 <<
	.uleb128 .Lfunc_end13-.Ltmp922          //   Call between .Ltmp922 and .Lfunc_end13
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end12:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE // -- Begin function _ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE
	.p2align	2
	.type	_ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE,@function
_ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE: // @_ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE
.Lfunc_begin13:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception13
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
	mov	x19, x0
	mov	x0, x1
	mov	x21, x1
	bl	strlen
	add	x23, x19, #16
	mov	x20, x0
	cmp	x0, #16
	mov	x22, x23
	str	x23, [x19]
	b.lo	.LBB14_4
// %bb.1:
	tbnz	x20, #63, .LBB14_12
// %bb.2:
	adds	x0, x20, #1
	b.mi	.LBB14_11
// %bb.3:
	bl	_Znwm
	mov	x22, x0
	str	x20, [x19, #16]
	str	x0, [x19]
.LBB14_4:
	cbz	x20, .LBB14_8
// %bb.5:
	cmp	x20, #1
	b.ne	.LBB14_7
// %bb.6:
	ldrb	w8, [x21]
	strb	w8, [x22]
	b	.LBB14_8
.LBB14_7:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	bl	memcpy
.LBB14_8:
	str	x20, [x19, #8]
	strb	wzr, [x22, x20]
.Ltmp924:
	add	x0, x19, #32
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp925:
// %bb.9:
.Ltmp927:
	mov	x0, x19
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp928:
// %bb.10:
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
.LBB14_11:
	.cfi_restore_state
	bl	_ZSt17__throw_bad_allocv
.LBB14_12:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	_ZSt20__throw_length_errorPKc
.LBB14_13:
.Ltmp929:
	ldur	x1, [x19, #32]
	mov	x20, x0
	cbz	x1, .LBB14_15
// %bb.14:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB14_15:
	stur	xzr, [x19, #32]
	b	.LBB14_17
.LBB14_16:
.Ltmp926:
	mov	x20, x0
.LBB14_17:
	ldr	x0, [x19]
	cmp	x0, x23
	b.eq	.LBB14_19
// %bb.18:
	bl	_ZdlPv
.LBB14_19:
	mov	x0, x20
	bl	_Unwind_Resume
.Lfunc_end14:
	.size	_ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE, .Lfunc_end14-_ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE,"aG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table14:
.Lexception13:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end13-.Lcst_begin13
.Lcst_begin13:
	.uleb128 .Lfunc_begin13-.Lfunc_begin13  // >> Call Site 1 <<
	.uleb128 .Ltmp924-.Lfunc_begin13        //   Call between .Lfunc_begin13 and .Ltmp924
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp924-.Lfunc_begin13        // >> Call Site 2 <<
	.uleb128 .Ltmp925-.Ltmp924              //   Call between .Ltmp924 and .Ltmp925
	.uleb128 .Ltmp926-.Lfunc_begin13        //     jumps to .Ltmp926
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp927-.Lfunc_begin13        // >> Call Site 3 <<
	.uleb128 .Ltmp928-.Ltmp927              //   Call between .Ltmp927 and .Ltmp928
	.uleb128 .Ltmp929-.Lfunc_begin13        //     jumps to .Ltmp929
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp928-.Lfunc_begin13        // >> Call Site 4 <<
	.uleb128 .Lfunc_end14-.Ltmp928          //   Call between .Ltmp928 and .Lfunc_end14
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end13:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE // -- Begin function _ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE
	.p2align	2
	.type	_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE,@function
_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE: // @_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE
.Lfunc_begin14:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception14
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
	mov	x19, x0
	mov	x0, x1
	mov	x21, x1
	bl	strlen
	add	x23, x19, #16
	mov	x20, x0
	cmp	x0, #16
	mov	x22, x23
	str	x23, [x19]
	b.lo	.LBB15_4
// %bb.1:
	tbnz	x20, #63, .LBB15_12
// %bb.2:
	adds	x0, x20, #1
	b.mi	.LBB15_11
// %bb.3:
	bl	_Znwm
	mov	x22, x0
	str	x20, [x19, #16]
	str	x0, [x19]
.LBB15_4:
	cbz	x20, .LBB15_8
// %bb.5:
	cmp	x20, #1
	b.ne	.LBB15_7
// %bb.6:
	ldrb	w8, [x21]
	strb	w8, [x22]
	b	.LBB15_8
.LBB15_7:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	bl	memcpy
.LBB15_8:
	str	x20, [x19, #8]
	strb	wzr, [x22, x20]
.Ltmp930:
	add	x0, x19, #32
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp931:
// %bb.9:
.Ltmp933:
	mov	x0, x19
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp934:
// %bb.10:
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
.LBB15_11:
	.cfi_restore_state
	bl	_ZSt17__throw_bad_allocv
.LBB15_12:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	_ZSt20__throw_length_errorPKc
.LBB15_13:
.Ltmp935:
	ldur	x1, [x19, #32]
	mov	x20, x0
	cbz	x1, .LBB15_15
// %bb.14:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB15_15:
	stur	xzr, [x19, #32]
	b	.LBB15_17
.LBB15_16:
.Ltmp932:
	mov	x20, x0
.LBB15_17:
	ldr	x0, [x19]
	cmp	x0, x23
	b.eq	.LBB15_19
// %bb.18:
	bl	_ZdlPv
.LBB15_19:
	mov	x0, x20
	bl	_Unwind_Resume
.Lfunc_end15:
	.size	_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE, .Lfunc_end15-_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE,"aG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table15:
.Lexception14:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end14-.Lcst_begin14
.Lcst_begin14:
	.uleb128 .Lfunc_begin14-.Lfunc_begin14  // >> Call Site 1 <<
	.uleb128 .Ltmp930-.Lfunc_begin14        //   Call between .Lfunc_begin14 and .Ltmp930
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp930-.Lfunc_begin14        // >> Call Site 2 <<
	.uleb128 .Ltmp931-.Ltmp930              //   Call between .Ltmp930 and .Ltmp931
	.uleb128 .Ltmp932-.Lfunc_begin14        //     jumps to .Ltmp932
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp933-.Lfunc_begin14        // >> Call Site 3 <<
	.uleb128 .Ltmp934-.Ltmp933              //   Call between .Ltmp933 and .Ltmp934
	.uleb128 .Ltmp935-.Lfunc_begin14        //     jumps to .Ltmp935
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp934-.Lfunc_begin14        // >> Call Site 4 <<
	.uleb128 .Lfunc_end15-.Ltmp934          //   Call between .Ltmp934 and .Lfunc_end15
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end14:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt10filesystem7__cxx1118directory_iteratorD2Ev,"axG",@progbits,_ZNSt10filesystem7__cxx1118directory_iteratorD2Ev,comdat
	.weak	_ZNSt10filesystem7__cxx1118directory_iteratorD2Ev // -- Begin function _ZNSt10filesystem7__cxx1118directory_iteratorD2Ev
	.p2align	2
	.type	_ZNSt10filesystem7__cxx1118directory_iteratorD2Ev,@function
_ZNSt10filesystem7__cxx1118directory_iteratorD2Ev: // @_ZNSt10filesystem7__cxx1118directory_iteratorD2Ev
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
	cbz	x19, .LBB16_5
// %bb.1:
	add	x8, x19, #8
	ldar	x0, [x8]
	mov	x8, #4294967297                 // =0x100000001
	cmp	x0, x8
	b.ne	.LBB16_3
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
.LBB16_3:
	.cfi_restore_state
	.cfi_remember_state
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB16_6
// %bb.4:
	sub	w8, w0, #1
	str	w8, [x19, #8]
	cmp	w0, #1
	b.eq	.LBB16_7
.LBB16_5:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB16_6:
	.cfi_restore_state
	add	x1, x19, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.ne	.LBB16_5
.LBB16_7:
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
.Lfunc_end16:
	.size	_ZNSt10filesystem7__cxx1118directory_iteratorD2Ev, .Lfunc_end16-_ZNSt10filesystem7__cxx1118directory_iteratorD2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE // -- Begin function _ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
	.p2align	2
	.type	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE,@function
_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE: // @_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Lfunc_begin15:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception15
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
	mov	x19, x0
	mov	x0, x1
	mov	x21, x1
	bl	strlen
	add	x23, x19, #16
	mov	x20, x0
	cmp	x0, #16
	mov	x22, x23
	str	x23, [x19]
	b.lo	.LBB17_4
// %bb.1:
	tbnz	x20, #63, .LBB17_12
// %bb.2:
	adds	x0, x20, #1
	b.mi	.LBB17_11
// %bb.3:
	bl	_Znwm
	mov	x22, x0
	str	x20, [x19, #16]
	str	x0, [x19]
.LBB17_4:
	cbz	x20, .LBB17_8
// %bb.5:
	cmp	x20, #1
	b.ne	.LBB17_7
// %bb.6:
	ldrb	w8, [x21]
	strb	w8, [x22]
	b	.LBB17_8
.LBB17_7:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	bl	memcpy
.LBB17_8:
	str	x20, [x19, #8]
	strb	wzr, [x22, x20]
.Ltmp936:
	add	x0, x19, #32
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp937:
// %bb.9:
.Ltmp939:
	mov	x0, x19
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp940:
// %bb.10:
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
.LBB17_11:
	.cfi_restore_state
	bl	_ZSt17__throw_bad_allocv
.LBB17_12:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	_ZSt20__throw_length_errorPKc
.LBB17_13:
.Ltmp941:
	ldur	x1, [x19, #32]
	mov	x20, x0
	cbz	x1, .LBB17_15
// %bb.14:
	add	x0, x19, #32
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB17_15:
	stur	xzr, [x19, #32]
	b	.LBB17_17
.LBB17_16:
.Ltmp938:
	mov	x20, x0
.LBB17_17:
	ldr	x0, [x19]
	cmp	x0, x23
	b.eq	.LBB17_19
// %bb.18:
	bl	_ZdlPv
.LBB17_19:
	mov	x0, x20
	bl	_Unwind_Resume
.Lfunc_end17:
	.size	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE, .Lfunc_end17-_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE,"aG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table17:
.Lexception15:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end15-.Lcst_begin15
.Lcst_begin15:
	.uleb128 .Lfunc_begin15-.Lfunc_begin15  // >> Call Site 1 <<
	.uleb128 .Ltmp936-.Lfunc_begin15        //   Call between .Lfunc_begin15 and .Ltmp936
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp936-.Lfunc_begin15        // >> Call Site 2 <<
	.uleb128 .Ltmp937-.Ltmp936              //   Call between .Ltmp936 and .Ltmp937
	.uleb128 .Ltmp938-.Lfunc_begin15        //     jumps to .Ltmp938
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp939-.Lfunc_begin15        // >> Call Site 3 <<
	.uleb128 .Ltmp940-.Ltmp939              //   Call between .Ltmp939 and .Ltmp940
	.uleb128 .Ltmp941-.Lfunc_begin15        //     jumps to .Ltmp941
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp940-.Lfunc_begin15        // >> Call Site 4 <<
	.uleb128 .Lfunc_end17-.Ltmp940          //   Call between .Ltmp940 and .Lfunc_end17
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end15:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZL3getRKNSt10filesystem7__cxx114pathE
	.type	_ZL3getRKNSt10filesystem7__cxx114pathE,@function
_ZL3getRKNSt10filesystem7__cxx114pathE: // @_ZL3getRKNSt10filesystem7__cxx114pathE
.Lfunc_begin16:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception16
// %bb.0:
	stp	x29, x30, [sp, #-48]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	str	x28, [sp, #16]                  // 8-byte Folded Spill
	stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w28, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	.cfi_remember_state
	sub	sp, sp, #528
	ldr	x1, [x0]
	mov	x0, sp
	mov	w2, #8                          // =0x8
	mov	x19, x8
	mov	x20, sp
	bl	_ZNSt14basic_ifstreamIcSt11char_traitsIcEEC1EPKcSt13_Ios_Openmode
	ldr	x8, [sp]
	add	x9, x19, #16
	ldur	x8, [x8, #-24]
	stp	x9, xzr, [x19]
	add	x8, x20, x8
	ldr	x1, [x8, #232]
.Ltmp942:
	mov	x0, x19
	mov	w2, #-1                         // =0xffffffff
	mov	x3, xzr
	mov	w4, #-1                         // =0xffffffff
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag
.Ltmp943:
// %bb.1:
	adrp	x1, _ZTTSt14basic_ifstreamIcSt11char_traitsIcEE
	add	x1, x1, :lo12:_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE
	mov	x0, sp
	bl	_ZNSt14basic_ifstreamIcSt11char_traitsIcEED2Ev
	add	x0, x20, #264
	bl	_ZNSt8ios_baseD2Ev
	add	sp, sp, #528
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldr	x28, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #48             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w28
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB18_2:
	.cfi_restore_state
.Ltmp944:
	mov	x19, x0
	adrp	x1, _ZTTSt14basic_ifstreamIcSt11char_traitsIcEE
	add	x1, x1, :lo12:_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE
	mov	x0, sp
	bl	_ZNSt14basic_ifstreamIcSt11char_traitsIcEED2Ev
	add	x0, x20, #264
	bl	_ZNSt8ios_baseD2Ev
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end18:
	.size	_ZL3getRKNSt10filesystem7__cxx114pathE, .Lfunc_end18-_ZL3getRKNSt10filesystem7__cxx114pathE
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table18:
.Lexception16:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end16-.Lcst_begin16
.Lcst_begin16:
	.uleb128 .Lfunc_begin16-.Lfunc_begin16  // >> Call Site 1 <<
	.uleb128 .Ltmp942-.Lfunc_begin16        //   Call between .Lfunc_begin16 and .Ltmp942
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp942-.Lfunc_begin16        // >> Call Site 2 <<
	.uleb128 .Ltmp943-.Ltmp942              //   Call between .Ltmp942 and .Ltmp943
	.uleb128 .Ltmp944-.Lfunc_begin16        //     jumps to .Ltmp944
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp943-.Lfunc_begin16        // >> Call Site 3 <<
	.uleb128 .Lfunc_end18-.Ltmp943          //   Call between .Ltmp943 and .Lfunc_end18
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end16:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNKSt10filesystem7__cxx114path8filenameEv,"axG",@progbits,_ZNKSt10filesystem7__cxx114path8filenameEv,comdat
	.weak	_ZNKSt10filesystem7__cxx114path8filenameEv // -- Begin function _ZNKSt10filesystem7__cxx114path8filenameEv
	.p2align	2
	.type	_ZNKSt10filesystem7__cxx114path8filenameEv,@function
_ZNKSt10filesystem7__cxx114path8filenameEv: // @_ZNKSt10filesystem7__cxx114path8filenameEv
.Lfunc_begin17:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception17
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
	ldr	x10, [x0, #8]
	cbz	x10, .LBB19_5
// %bb.1:
	mov	x9, x0
	ldr	x11, [x9, #32]!
	and	w12, w11, #0x3
	cmp	w12, #3
	b.eq	.LBB19_9
// %bb.2:
	cbnz	w12, .LBB19_10
// %bb.3:
	ldr	x12, [x0]
	add	x10, x12, x10
	ldurb	w10, [x10, #-1]
	cmp	w10, #47
	b.ne	.LBB19_6
// %bb.4:
	mov	x9, x8
	strb	wzr, [x9, #16]!
	stp	x9, xzr, [x8]
.Ltmp945:
	add	x0, x8, #32
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp946:
	b	.LBB19_11
.LBB19_5:
	mov	x9, x8
	strb	wzr, [x9, #16]!
	stp	x9, xzr, [x8]
.Ltmp951:
	add	x0, x8, #32
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp952:
	b	.LBB19_11
.LBB19_6:
	tst	x11, #0x3
	b.ne	.LBB19_8
// %bb.7:
	mov	x19, x0
	mov	x0, x9
	mov	x20, x8
	bl	_ZNKSt10filesystem7__cxx114path5_List3endEv
	ldr	x9, [x19, #32]
	mov	w11, #48                        // =0x30
	mov	x8, x20
	tst	x9, #0x3
	mov	x9, x0
	mov	x0, x19
	csetm	x10, eq
	madd	x9, x10, x11, x9
	csel	x0, x9, x19, eq
.LBB19_8:
	ldr	w9, [x0, #32]
	mvn	w9, w9
	tst	x9, #0x3
	b.ne	.LBB19_10
.LBB19_9:
	mov	x1, x0
	mov	x0, x8
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	b	_ZNSt10filesystem7__cxx114pathC2ERKS1_
.LBB19_10:
	.cfi_restore_state
	.cfi_remember_state
	mov	x9, x8
	strb	wzr, [x9, #16]!
	stp	x9, xzr, [x8]
.Ltmp948:
	add	x0, x8, #32
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp949:
.LBB19_11:
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB19_12:
	.cfi_restore_state
.Ltmp947:
	bl	__clang_call_terminate
.LBB19_13:
.Ltmp950:
	bl	__clang_call_terminate
.LBB19_14:
.Ltmp953:
	bl	__clang_call_terminate
.Lfunc_end19:
	.size	_ZNKSt10filesystem7__cxx114path8filenameEv, .Lfunc_end19-_ZNKSt10filesystem7__cxx114path8filenameEv
	.cfi_endproc
	.section	.gcc_except_table._ZNKSt10filesystem7__cxx114path8filenameEv,"aG",@progbits,_ZNKSt10filesystem7__cxx114path8filenameEv,comdat
	.p2align	2, 0x0
GCC_except_table19:
.Lexception17:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase2-.Lttbaseref2
.Lttbaseref2:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end17-.Lcst_begin17
.Lcst_begin17:
	.uleb128 .Ltmp945-.Lfunc_begin17        // >> Call Site 1 <<
	.uleb128 .Ltmp946-.Ltmp945              //   Call between .Ltmp945 and .Ltmp946
	.uleb128 .Ltmp947-.Lfunc_begin17        //     jumps to .Ltmp947
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp951-.Lfunc_begin17        // >> Call Site 2 <<
	.uleb128 .Ltmp952-.Ltmp951              //   Call between .Ltmp951 and .Ltmp952
	.uleb128 .Ltmp953-.Lfunc_begin17        //     jumps to .Ltmp953
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp952-.Lfunc_begin17        // >> Call Site 3 <<
	.uleb128 .Ltmp948-.Ltmp952              //   Call between .Ltmp952 and .Ltmp948
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp948-.Lfunc_begin17        // >> Call Site 4 <<
	.uleb128 .Ltmp949-.Ltmp948              //   Call between .Ltmp948 and .Ltmp949
	.uleb128 .Ltmp950-.Lfunc_begin17        //     jumps to .Ltmp950
	.byte	1                               //   On action: 1
.Lcst_end17:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase2:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt10filesystem7__cxx1115directory_entryD2Ev,"axG",@progbits,_ZNSt10filesystem7__cxx1115directory_entryD2Ev,comdat
	.weak	_ZNSt10filesystem7__cxx1115directory_entryD2Ev // -- Begin function _ZNSt10filesystem7__cxx1115directory_entryD2Ev
	.p2align	2
	.type	_ZNSt10filesystem7__cxx1115directory_entryD2Ev,@function
_ZNSt10filesystem7__cxx1115directory_entryD2Ev: // @_ZNSt10filesystem7__cxx1115directory_entryD2Ev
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
	ldr	x1, [x0, #32]!
	cbz	x1, .LBB20_2
// %bb.1:
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB20_2:
	ldr	x0, [x19]
	add	x8, x19, #16
	str	xzr, [x19, #32]
	cmp	x0, x8
	b.eq	.LBB20_4
// %bb.3:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.LBB20_4:
	.cfi_restore_state
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end20:
	.size	_ZNSt10filesystem7__cxx1115directory_entryD2Ev, .Lfunc_end20-_ZNSt10filesystem7__cxx1115directory_entryD2Ev
	.cfi_endproc
                                        // -- End function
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
	b.eq	.LBB21_6
// %bb.1:
	mov	x20, x0
	b	.LBB21_3
.LBB21_2:                               //   in Loop: Header=BB21_3 Depth=1
	add	x19, x19, #16
	cmp	x19, x21
	b.eq	.LBB21_5
.LBB21_3:                               // =>This Inner Loop Header: Depth=1
	ldr	x0, [x19], #16
	cmp	x0, x19
	b.eq	.LBB21_2
// %bb.4:                               //   in Loop: Header=BB21_3 Depth=1
	bl	_ZdlPv
	b	.LBB21_2
.LBB21_5:
	ldr	x19, [x20]
.LBB21_6:
	cbz	x19, .LBB21_8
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
.LBB21_8:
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
.Lfunc_end21:
	.size	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev, .Lfunc_end21-_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2ERKS1_,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC2ERKS1_,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2ERKS1_ // -- Begin function _ZNSt10filesystem7__cxx114pathC2ERKS1_
	.p2align	2
	.type	_ZNSt10filesystem7__cxx114pathC2ERKS1_,@function
_ZNSt10filesystem7__cxx114pathC2ERKS1_: // @_ZNSt10filesystem7__cxx114pathC2ERKS1_
.Lfunc_begin18:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception18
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
	add	x24, x0, #16
	ldr	x21, [x1, #8]
	mov	x20, x1
	str	x24, [x0]
	mov	x19, x0
	ldr	x22, [x1]
	cmp	x21, #16
	b.lo	.LBB22_4
// %bb.1:
	tbnz	x21, #63, .LBB22_11
// %bb.2:
	adds	x0, x21, #1
	b.mi	.LBB22_10
// %bb.3:
	bl	_Znwm
	mov	x23, x0
	str	x21, [x19, #16]
	str	x0, [x19]
	cbnz	x21, .LBB22_5
	b	.LBB22_8
.LBB22_4:
	mov	x23, x24
	cbz	x21, .LBB22_8
.LBB22_5:
	cmp	x21, #1
	b.ne	.LBB22_7
// %bb.6:
	ldrb	w8, [x22]
	strb	w8, [x23]
	b	.LBB22_8
.LBB22_7:
	mov	x0, x23
	mov	x1, x22
	mov	x2, x21
	bl	memcpy
.LBB22_8:
	str	x21, [x19, #8]
	strb	wzr, [x23, x21]
.Ltmp954:
	add	x0, x19, #32
	add	x1, x20, #32
	bl	_ZNSt10filesystem7__cxx114path5_ListC1ERKS2_
.Ltmp955:
// %bb.9:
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
.LBB22_10:
	.cfi_restore_state
	bl	_ZSt17__throw_bad_allocv
.LBB22_11:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	_ZSt20__throw_length_errorPKc
.LBB22_12:
.Ltmp956:
	ldr	x8, [x19]
	mov	x19, x0
	cmp	x8, x24
	b.eq	.LBB22_14
// %bb.13:
	mov	x0, x8
	bl	_ZdlPv
.LBB22_14:
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end22:
	.size	_ZNSt10filesystem7__cxx114pathC2ERKS1_, .Lfunc_end22-_ZNSt10filesystem7__cxx114pathC2ERKS1_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem7__cxx114pathC2ERKS1_,"aG",@progbits,_ZNSt10filesystem7__cxx114pathC2ERKS1_,comdat
	.p2align	2, 0x0
GCC_except_table22:
.Lexception18:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end18-.Lcst_begin18
.Lcst_begin18:
	.uleb128 .Lfunc_begin18-.Lfunc_begin18  // >> Call Site 1 <<
	.uleb128 .Ltmp954-.Lfunc_begin18        //   Call between .Lfunc_begin18 and .Ltmp954
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp954-.Lfunc_begin18        // >> Call Site 2 <<
	.uleb128 .Ltmp955-.Ltmp954              //   Call between .Ltmp954 and .Ltmp955
	.uleb128 .Ltmp956-.Lfunc_begin18        //     jumps to .Ltmp956
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp955-.Lfunc_begin18        // >> Call Site 3 <<
	.uleb128 .Lfunc_end22-.Ltmp955          //   Call between .Ltmp955 and .Lfunc_end22
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end18:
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
.Lfunc_end23:
	.size	__clang_call_terminate, .Lfunc_end23-__clang_call_terminate
	.cfi_endproc
                                        // -- End function
	.section	.text._ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_S9_,"axG",@progbits,_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_S9_,comdat
	.weak	_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_S9_ // -- Begin function _ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_S9_
	.p2align	2
	.type	_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_S9_,@function
_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_S9_: // @_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_S9_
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
	mov	x22, x0
	ldr	x3, [x0]
	mov	x19, x0
	ldp	x10, x4, [x1]
	mov	w11, #15                        // =0xf
	ldr	x9, [x22, #8]!
	mov	x21, x0
	ldr	x12, [x19, #16]!
	cmp	x3, x19
	add	x23, x4, x9
	mov	x20, x8
	csel	x11, x11, x12, eq
	cmp	x23, x11
	b.ls	.LBB24_2
// %bb.1:
	mov	x8, x1
	ldr	x12, [x8, #16]!
	cmp	x10, x8
	mov	w8, #15                         // =0xf
	csel	x8, x8, x12, eq
	cmp	x23, x8
	b.ls	.LBB24_8
.LBB24_2:
	eor	x8, x9, #0x7fffffffffffffff
	cmp	x8, x4
	b.lo	.LBB24_18
// %bb.3:
	cmp	x23, x11
	b.ls	.LBB24_5
// %bb.4:
	mov	x0, x21
	mov	x1, x9
	mov	x2, xzr
	mov	x3, x10
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm
	b	.LBB24_11
.LBB24_5:
	cbz	x4, .LBB24_11
// %bb.6:
	cmp	x4, #1
	b.ne	.LBB24_10
// %bb.7:
	ldrb	w8, [x10]
	strb	w8, [x3, x9]
	b	.LBB24_11
.LBB24_8:
	mov	x0, x1
	mov	x1, xzr
	mov	x2, xzr
	mov	x4, x9
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm
	mov	x21, x0
	add	x0, x20, #16
	str	x0, [x20]
	mov	x19, x21
	ldr	x1, [x19], #16
	cmp	x1, x19
	b.eq	.LBB24_15
// %bb.9:
	str	x1, [x20]
	ldr	x8, [x19]
	str	x8, [x20, #16]
	b	.LBB24_16
.LBB24_10:
	add	x0, x3, x9
	mov	x1, x10
	mov	x2, x4
	bl	memcpy
.LBB24_11:
	ldr	x8, [x21]
	str	x23, [x21, #8]
	add	x0, x20, #16
	strb	wzr, [x8, x23]
	ldr	x8, [x21]
	str	x0, [x20]
	cmp	x8, x19
	b.eq	.LBB24_13
// %bb.12:
	ldr	x9, [x19]
	ldr	x23, [x22]
	str	x8, [x20]
	str	x9, [x20, #16]
	b	.LBB24_14
.LBB24_13:
	ldr	x23, [x22]
	mov	x1, x19
	add	x2, x23, #1
	bl	memcpy
.LBB24_14:
	str	x23, [x20, #8]
	b	.LBB24_17
.LBB24_15:
	ldr	x8, [x21, #8]
	add	x2, x8, #1
	bl	memcpy
.LBB24_16:
	mov	x22, x21
	ldr	x8, [x22, #8]!
	str	x8, [x20, #8]
.LBB24_17:
	str	x19, [x21]
	str	xzr, [x22]
	strb	wzr, [x19]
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
.LBB24_18:
	.cfi_restore_state
	adrp	x0, .L.str.60
	add	x0, x0, :lo12:.L.str.60
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end24:
	.size	_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_S9_, .Lfunc_end24-_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_S9_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE9push_backERKS5_,"axG",@progbits,_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE9push_backERKS5_,comdat
	.weak	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE9push_backERKS5_ // -- Begin function _ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE9push_backERKS5_
	.p2align	2
	.type	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE9push_backERKS5_,@function
_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE9push_backERKS5_: // @_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE9push_backERKS5_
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
	ldp	x20, x8, [x0, #8]
	mov	x19, x0
	mov	x2, x1
	cmp	x20, x8
	b.eq	.LBB25_8
// %bb.1:
	add	x22, x20, #16
	ldr	x21, [x2, #8]
	str	x22, [x20]
	ldr	x23, [x2]
	cmp	x21, #16
	b.lo	.LBB25_5
// %bb.2:
	tbnz	x21, #63, .LBB25_12
// %bb.3:
	adds	x0, x21, #1
	b.mi	.LBB25_11
// %bb.4:
	bl	_Znwm
	mov	x22, x0
	str	x21, [x20, #16]
	str	x0, [x20]
.LBB25_5:
	cbz	x21, .LBB25_10
// %bb.6:
	cmp	x21, #1
	b.ne	.LBB25_9
// %bb.7:
	ldrb	w8, [x23]
	strb	w8, [x22]
	b	.LBB25_10
.LBB25_8:
	mov	x0, x19
	mov	x1, x20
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
	b	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
.LBB25_9:
	.cfi_restore_state
	.cfi_remember_state
	mov	x0, x22
	mov	x1, x23
	mov	x2, x21
	bl	memcpy
.LBB25_10:
	str	x21, [x20, #8]
	strb	wzr, [x22, x21]
	ldr	x8, [x19, #8]
	add	x8, x8, #32
	str	x8, [x19, #8]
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
.LBB25_11:
	.cfi_restore_state
	bl	_ZSt17__throw_bad_allocv
.LBB25_12:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end25:
	.size	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE9push_backERKS5_, .Lfunc_end25-_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE9push_backERKS5_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm // -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm
	.p2align	2
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm,@function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm: // @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm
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
	ldr	x8, [x0, #8]
	mov	x9, #9223372036854775807        // =0x7fffffffffffffff
	sub	x10, x2, x8
	add	x9, x10, x9
	cmp	x9, x4
	b.lo	.LBB26_17
// %bb.1:
	ldr	x9, [x0]
	mov	x10, x0
	sub	x12, x4, x2
	ldr	x11, [x10, #16]!
	add	x21, x12, x8
	cmp	x9, x10
	mov	w10, #15                        // =0xf
	mov	x19, x0
	csel	x10, x10, x11, eq
	cmp	x21, x10
	b.ls	.LBB26_3
// %bb.2:
	mov	x0, x19
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm
	b	.LBB26_14
.LBB26_3:
	add	x10, x2, x1
	cmp	x9, x3
	add	x20, x9, x1
	sub	x5, x8, x10
	b.hi	.LBB26_5
// %bb.4:
	add	x9, x9, x8
	cmp	x9, x3
	b.hs	.LBB26_16
.LBB26_5:
	cmp	x4, x2
	b.eq	.LBB26_10
// %bb.6:
	cmp	x8, x10
	b.eq	.LBB26_10
// %bb.7:
	cbz	x5, .LBB26_10
// %bb.8:
	cmp	x5, #1
	b.ne	.LBB26_15
// %bb.9:
	ldrb	w8, [x20, x2]
	strb	w8, [x20, x4]
.LBB26_10:
	cbz	x4, .LBB26_14
.LBB26_11:
	cmp	x4, #1
	b.ne	.LBB26_13
// %bb.12:
	ldrb	w8, [x3]
	strb	w8, [x20]
	b	.LBB26_14
.LBB26_13:
	mov	x0, x20
	mov	x1, x3
	mov	x2, x4
	bl	memcpy
.LBB26_14:
	ldr	x8, [x19]
	str	x21, [x19, #8]
	mov	x0, x19
	strb	wzr, [x8, x21]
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
.LBB26_15:
	.cfi_restore_state
	add	x0, x20, x4
	add	x1, x20, x2
	mov	x2, x5
	mov	x22, x4
	mov	x23, x3
	bl	memmove
	mov	x3, x23
	mov	x4, x22
	cbnz	x4, .LBB26_11
	b	.LBB26_14
.LBB26_16:
	mov	x0, x19
	mov	x1, x20
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE15_M_replace_coldEPcmPKcmm
	b	.LBB26_14
.LBB26_17:
	adrp	x0, .L.str.58
	add	x0, x0, :lo12:.L.str.58
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end26:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm, .Lfunc_end26-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm // -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm
	.p2align	2
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm,@function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm: // @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm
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
	ldp	x20, x28, [x0]
	mov	x27, x0
	sub	x8, x4, x2
	ldr	x9, [x27, #16]!
	str	x3, [sp, #8]                    // 8-byte Folded Spill
	add	x26, x8, x28
	cmp	x20, x27
	mov	w8, #15                         // =0xf
	csel	x8, x8, x9, eq
	tbnz	x26, #63, .LBB27_22
// %bb.1:
	mov	x21, x4
	mov	x22, x2
	mov	x19, x0
	mov	x23, x1
	cmp	x26, x8
	b.ls	.LBB27_3
// %bb.2:
	lsl	x8, x8, #1
	mov	x9, #9223372036854775807        // =0x7fffffffffffffff
	cmp	x8, x9
	csel	x9, x8, x9, lo
	cmp	x26, x8
	csel	x26, x9, x26, lo
.LBB27_3:
	adds	x0, x26, #1
	b.mi	.LBB27_21
// %bb.4:
	bl	_Znwm
	mov	x25, x0
	cbz	x23, .LBB27_8
// %bb.5:
	cmp	x23, #1
	b.ne	.LBB27_7
// %bb.6:
	ldrb	w8, [x20]
	strb	w8, [x25]
	b	.LBB27_8
.LBB27_7:
	mov	x0, x25
	mov	x1, x20
	mov	x2, x23
	bl	memcpy
.LBB27_8:
	ldr	x1, [sp, #8]                    // 8-byte Folded Reload
	add	x24, x22, x23
	cbz	x1, .LBB27_12
// %bb.9:
	cbz	x21, .LBB27_12
// %bb.10:
	cmp	x21, #1
	b.ne	.LBB27_16
// %bb.11:
	ldrb	w8, [x1]
	strb	w8, [x25, x23]
.LBB27_12:
	cmp	x28, x24
	b.eq	.LBB27_17
.LBB27_13:
	sub	x2, x28, x24
	cbz	x2, .LBB27_17
// %bb.14:
	cmp	x2, #1
	add	x8, x25, x23
	add	x9, x20, x23
	b.ne	.LBB27_20
// %bb.15:
	ldrb	w9, [x9, x22]
	strb	w9, [x8, x21]
	cmp	x20, x27
	b.ne	.LBB27_18
	b	.LBB27_19
.LBB27_16:
	add	x0, x25, x23
	mov	x2, x21
	bl	memcpy
	cmp	x28, x24
	b.ne	.LBB27_13
.LBB27_17:
	cmp	x20, x27
	b.eq	.LBB27_19
.LBB27_18:
	mov	x0, x20
	bl	_ZdlPv
.LBB27_19:
	str	x25, [x19]
	str	x26, [x19, #16]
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
.LBB27_20:
	.cfi_restore_state
	add	x0, x8, x21
	add	x1, x9, x22
	bl	memcpy
	cmp	x20, x27
	b.ne	.LBB27_18
	b	.LBB27_19
.LBB27_21:
	bl	_ZSt17__throw_bad_allocv
.LBB27_22:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end27:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm, .Lfunc_end27-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,"axG",@progbits,_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,comdat
	.weak	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_ // -- Begin function _ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
	.p2align	2
	.type	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,@function
_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_: // @_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
.Lfunc_begin19:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception19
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
	ldp	x21, x27, [x0]
	mov	x9, #9223372036854775776        // =0x7fffffffffffffe0
	sub	x8, x27, x21
	cmp	x8, x9
	b.eq	.LBB28_32
// %bb.1:
	asr	x8, x8, #5
	mov	x11, #288230376151711743        // =0x3ffffffffffffff
	mov	x24, x2
	mov	x19, x0
	mov	x22, x1
	cmp	x8, #1
	csinc	x9, x8, xzr, hi
	adds	x10, x9, x8
	cmp	x10, x11
	csel	x10, x10, x11, lo
	cmn	x9, x8
	sub	x8, x1, x21
	asr	x23, x8, #5
	csel	x26, x11, x10, hs
	cbz	x26, .LBB28_3
// %bb.2:
	lsl	x0, x26, #5
	bl	_Znwm
	mov	x20, x0
	b	.LBB28_4
.LBB28_3:
	mov	x20, xzr
.LBB28_4:
	add	x28, x20, x23, lsl #5
	ldp	x25, x23, [x24]
	add	x24, x28, #16
	cmp	x23, #16
	str	x24, [x28]
	b.lo	.LBB28_9
// %bb.5:
	tbnz	x23, #63, .LBB28_33
// %bb.6:
	adds	x0, x23, #1
	b.mi	.LBB28_30
// %bb.7:
.Ltmp957:
	bl	_Znwm
.Ltmp958:
// %bb.8:
	str	x23, [x24]
	mov	x24, x0
	str	x0, [x28]
.LBB28_9:
	cbz	x23, .LBB28_13
// %bb.10:
	cmp	x23, #1
	b.ne	.LBB28_12
// %bb.11:
	ldrb	w8, [x25]
	strb	w8, [x24]
	b	.LBB28_13
.LBB28_12:
	mov	x0, x24
	mov	x1, x25
	mov	x2, x23
	bl	memcpy
.LBB28_13:
	cmp	x21, x22
	mov	x25, x20
	str	x23, [x28, #8]
	strb	wzr, [x24, x23]
	b.eq	.LBB28_20
// %bb.14:
	mov	x23, xzr
	b	.LBB28_17
.LBB28_15:                              //   in Loop: Header=BB28_17 Depth=1
	ldr	x10, [x24]
	ldr	x25, [x8, #8]
	str	x1, [x9]
	str	x10, [x9, #16]
.LBB28_16:                              //   in Loop: Header=BB28_17 Depth=1
	add	x8, x20, x23
	add	x9, x21, x23
	add	x23, x23, #32
	str	x25, [x8, #8]
	add	x8, x21, x23
	cmp	x8, x22
	stp	x24, xzr, [x9]
	strb	wzr, [x24]
	b.eq	.LBB28_19
.LBB28_17:                              // =>This Inner Loop Header: Depth=1
	add	x8, x21, x23
	add	x9, x20, x23
	mov	x24, x8
	add	x0, x9, #16
	ldr	x1, [x24], #16
	str	x0, [x9]
	cmp	x24, x1
	b.ne	.LBB28_15
// %bb.18:                              //   in Loop: Header=BB28_17 Depth=1
	ldr	x25, [x8, #8]
	add	x2, x25, #1
	bl	memcpy
	b	.LBB28_16
.LBB28_19:
	add	x25, x20, x23
.LBB28_20:
	cmp	x27, x22
	b.eq	.LBB28_29
// %bb.21:
	mov	x23, xzr
	b	.LBB28_24
.LBB28_22:                              //   in Loop: Header=BB28_24 Depth=1
	ldr	x10, [x24]
	ldr	x28, [x8, #8]
	str	x1, [x9, #32]
	str	x10, [x9, #48]
.LBB28_23:                              //   in Loop: Header=BB28_24 Depth=1
	add	x8, x25, x23
	add	x9, x22, x23
	add	x23, x23, #32
	str	x28, [x8, #40]
	add	x8, x22, x23
	cmp	x8, x27
	stp	x24, xzr, [x9]
	strb	wzr, [x24]
	b.eq	.LBB28_26
.LBB28_24:                              // =>This Inner Loop Header: Depth=1
	add	x8, x22, x23
	add	x9, x25, x23
	mov	x24, x8
	add	x0, x9, #48
	ldr	x1, [x24], #16
	str	x0, [x9, #32]
	cmp	x24, x1
	b.ne	.LBB28_22
// %bb.25:                              //   in Loop: Header=BB28_24 Depth=1
	ldr	x28, [x8, #8]
	add	x2, x28, #1
	bl	memcpy
	b	.LBB28_23
.LBB28_26:
	add	x8, x25, x23
	add	x22, x8, #32
	cbz	x21, .LBB28_28
.LBB28_27:
	mov	x0, x21
	bl	_ZdlPv
.LBB28_28:
	add	x8, x20, x26, lsl #5
	stp	x20, x22, [x19]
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
.LBB28_29:
	.cfi_restore_state
	add	x22, x25, #32
	cbnz	x21, .LBB28_27
	b	.LBB28_28
.LBB28_30:
.Ltmp959:
	bl	_ZSt17__throw_bad_allocv
.Ltmp960:
// %bb.31:
.LBB28_32:
	adrp	x0, .L.str.61
	add	x0, x0, :lo12:.L.str.61
	bl	_ZSt20__throw_length_errorPKc
.LBB28_33:
.Ltmp961:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	_ZSt20__throw_length_errorPKc
.Ltmp962:
// %bb.34:
.LBB28_35:
.Ltmp963:
	bl	__cxa_begin_catch
	mov	x0, x20
	bl	_ZdlPv
.Ltmp964:
	bl	__cxa_rethrow
.Ltmp965:
// %bb.36:
.LBB28_37:
.Ltmp966:
	mov	x19, x0
.Ltmp967:
	bl	__cxa_end_catch
.Ltmp968:
// %bb.38:
	mov	x0, x19
	bl	_Unwind_Resume
.LBB28_39:
.Ltmp969:
	bl	__clang_call_terminate
.Lfunc_end28:
	.size	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_, .Lfunc_end28-_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,"aG",@progbits,_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,comdat
	.p2align	2, 0x0
GCC_except_table28:
.Lexception19:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase3-.Lttbaseref3
.Lttbaseref3:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end19-.Lcst_begin19
.Lcst_begin19:
	.uleb128 .Lfunc_begin19-.Lfunc_begin19  // >> Call Site 1 <<
	.uleb128 .Ltmp957-.Lfunc_begin19        //   Call between .Lfunc_begin19 and .Ltmp957
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp957-.Lfunc_begin19        // >> Call Site 2 <<
	.uleb128 .Ltmp958-.Ltmp957              //   Call between .Ltmp957 and .Ltmp958
	.uleb128 .Ltmp963-.Lfunc_begin19        //     jumps to .Ltmp963
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp958-.Lfunc_begin19        // >> Call Site 3 <<
	.uleb128 .Ltmp959-.Ltmp958              //   Call between .Ltmp958 and .Ltmp959
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp959-.Lfunc_begin19        // >> Call Site 4 <<
	.uleb128 .Ltmp960-.Ltmp959              //   Call between .Ltmp959 and .Ltmp960
	.uleb128 .Ltmp963-.Lfunc_begin19        //     jumps to .Ltmp963
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp960-.Lfunc_begin19        // >> Call Site 5 <<
	.uleb128 .Ltmp961-.Ltmp960              //   Call between .Ltmp960 and .Ltmp961
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp961-.Lfunc_begin19        // >> Call Site 6 <<
	.uleb128 .Ltmp962-.Ltmp961              //   Call between .Ltmp961 and .Ltmp962
	.uleb128 .Ltmp963-.Lfunc_begin19        //     jumps to .Ltmp963
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp962-.Lfunc_begin19        // >> Call Site 7 <<
	.uleb128 .Ltmp964-.Ltmp962              //   Call between .Ltmp962 and .Ltmp964
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp964-.Lfunc_begin19        // >> Call Site 8 <<
	.uleb128 .Ltmp965-.Ltmp964              //   Call between .Ltmp964 and .Ltmp965
	.uleb128 .Ltmp966-.Lfunc_begin19        //     jumps to .Ltmp966
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp967-.Lfunc_begin19        // >> Call Site 9 <<
	.uleb128 .Ltmp968-.Ltmp967              //   Call between .Ltmp967 and .Ltmp968
	.uleb128 .Ltmp969-.Lfunc_begin19        //     jumps to .Ltmp969
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp968-.Lfunc_begin19        // >> Call Site 10 <<
	.uleb128 .Lfunc_end28-.Ltmp968          //   Call between .Ltmp968 and .Lfunc_end28
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end19:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase3:
	.p2align	2, 0x0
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
	b.lt	.LBB29_7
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
.LBB29_2:                               // =>This Inner Loop Header: Depth=1
	cmn	x21, #1
	b.eq	.LBB29_4
// %bb.3:                               //   in Loop: Header=BB29_2 Depth=1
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
	b.gt	.LBB29_2
	b	.LBB29_6
.LBB29_4:
	sub	x2, x29, #1
	mov	x0, x19
	mov	x1, x20
	bl	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_
	neg	x21, x19
.LBB29_5:                               // =>This Inner Loop Header: Depth=1
	sub	x20, x20, #32
	sub	x3, x29, #2
	mov	x0, x19
	mov	x1, x20
	mov	x2, x20
	bl	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_
	add	x8, x21, x20
	cmp	x8, #32
	b.gt	.LBB29_5
.LBB29_6:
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
.LBB29_7:
	ret
.Lfunc_end29:
	.size	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_, .Lfunc_end29-_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_,"axG",@progbits,_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_,comdat
	.weak	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_ // -- Begin function _ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_
	.p2align	2
	.type	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_,@function
_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_: // @_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_
.Lfunc_begin20:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception20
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
	b.ge	.LBB30_2
.LBB30_1:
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
.LBB30_2:
	.cfi_restore_state
	lsr	x22, x8, #1
	add	x9, sp, #32
	mov	x10, sp
	mov	x19, x0
	add	x20, x9, #16
	add	x23, x10, #16
	add	x8, x0, x22, lsl #5
	add	x24, x8, #8
	b	.LBB30_4
.LBB30_3:                               //   in Loop: Header=BB30_4 Depth=1
	sub	x22, x22, #1
	sub	x24, x24, #32
	cmn	x22, #1
	b.eq	.LBB30_1
.LBB30_4:                               // =>This Inner Loop Header: Depth=1
	str	x20, [sp, #32]
	add	x26, x24, #8
	ldur	x1, [x24, #-8]
	cmp	x26, x1
	b.eq	.LBB30_6
// %bb.5:                               //   in Loop: Header=BB30_4 Depth=1
	str	x1, [sp, #32]
	ldr	x8, [x24, #8]
	str	x8, [sp, #48]
	ldr	x25, [x24]
	b	.LBB30_7
.LBB30_6:                               //   in Loop: Header=BB30_4 Depth=1
	ldr	x25, [x24]
	mov	x0, x20
	add	x2, x25, #1
	bl	memcpy
	mov	x1, x20
.LBB30_7:                               //   in Loop: Header=BB30_4 Depth=1
	cmp	x1, x20
	stp	x26, xzr, [x24, #-8]
	strb	wzr, [x24, #8]
	str	x23, [sp]
	b.eq	.LBB30_9
// %bb.8:                               //   in Loop: Header=BB30_4 Depth=1
	ldr	x8, [sp, #48]
	str	x1, [sp]
	str	x8, [sp, #16]
	b	.LBB30_10
.LBB30_9:                               //   in Loop: Header=BB30_4 Depth=1
	add	x2, x25, #1
	mov	x0, x23
	mov	x1, x20
	bl	memcpy
.LBB30_10:                              //   in Loop: Header=BB30_4 Depth=1
	str	x25, [sp, #8]
	stp	x20, xzr, [sp, #32]
	strb	wzr, [sp, #48]
.Ltmp970:
	mov	x3, sp
	mov	x0, x19
	mov	x1, x22
	mov	x2, x21
	bl	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_
.Ltmp971:
// %bb.11:                              //   in Loop: Header=BB30_4 Depth=1
	ldr	x0, [sp]
	cmp	x0, x23
	b.eq	.LBB30_13
// %bb.12:                              //   in Loop: Header=BB30_4 Depth=1
	bl	_ZdlPv
.LBB30_13:                              //   in Loop: Header=BB30_4 Depth=1
	ldr	x0, [sp, #32]
	cmp	x0, x20
	b.eq	.LBB30_3
// %bb.14:                              //   in Loop: Header=BB30_4 Depth=1
	bl	_ZdlPv
	b	.LBB30_3
.LBB30_15:
.Ltmp972:
	ldr	x8, [sp]
	mov	x19, x0
	cmp	x8, x23
	b.eq	.LBB30_17
// %bb.16:
	mov	x0, x8
	bl	_ZdlPv
.LBB30_17:
	ldr	x0, [sp, #32]
	cmp	x0, x20
	b.eq	.LBB30_19
// %bb.18:
	bl	_ZdlPv
.LBB30_19:
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end30:
	.size	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_, .Lfunc_end30-_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_
	.cfi_endproc
	.section	.gcc_except_table._ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_,"aG",@progbits,_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_,comdat
	.p2align	2, 0x0
GCC_except_table30:
.Lexception20:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end20-.Lcst_begin20
.Lcst_begin20:
	.uleb128 .Lfunc_begin20-.Lfunc_begin20  // >> Call Site 1 <<
	.uleb128 .Ltmp970-.Lfunc_begin20        //   Call between .Lfunc_begin20 and .Ltmp970
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp970-.Lfunc_begin20        // >> Call Site 2 <<
	.uleb128 .Ltmp971-.Ltmp970              //   Call between .Ltmp970 and .Ltmp971
	.uleb128 .Ltmp972-.Lfunc_begin20        //     jumps to .Ltmp972
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp971-.Lfunc_begin20        // >> Call Site 3 <<
	.uleb128 .Lfunc_end30-.Ltmp971          //   Call between .Ltmp971 and .Lfunc_end30
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end20:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_,"axG",@progbits,_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_,comdat
	.weak	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_ // -- Begin function _ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_
	.p2align	2
	.type	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_,@function
_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_: // @_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_
.Lfunc_begin21:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception21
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
	b.eq	.LBB31_2
// %bb.1:
	ldr	x8, [x22, #16]
	str	x1, [sp, #32]
	str	x8, [sp, #48]
	ldr	x24, [x22, #8]
	b	.LBB31_3
.LBB31_2:
	ldr	x24, [x22, #8]
	mov	x0, x19
	add	x2, x24, #1
	bl	memcpy
.LBB31_3:
	strb	wzr, [x22, #16]
	mov	x8, x20
	str	x23, [x22]
	ldr	x1, [x8], #16
	str	x24, [sp, #40]
	str	xzr, [x22, #8]
	cmp	x1, x8
	b.eq	.LBB31_5
// %bb.4:
	ldr	x9, [x20, #8]
	stp	x1, x9, [x22]
	mov	x1, x8
	ldr	x9, [x20, #16]
	str	x9, [x22, #16]
	str	x8, [x20]
	b	.LBB31_11
.LBB31_5:
	cmp	x20, x22
	b.eq	.LBB31_11
// %bb.6:
	ldr	x2, [x20, #8]
	cbz	x2, .LBB31_10
// %bb.7:
	cmp	x2, #1
	b.ne	.LBB31_9
// %bb.8:
	ldrb	w8, [x1]
	strb	w8, [x23]
	b	.LBB31_10
.LBB31_9:
	mov	x0, x23
	bl	memcpy
.LBB31_10:
	ldr	x8, [x20, #8]
	str	x8, [x22, #8]
	strb	wzr, [x23, x8]
	ldr	x1, [x20]
.LBB31_11:
	str	xzr, [x20, #8]
	sub	x9, x21, x20
	mov	x10, sp
	strb	wzr, [x1]
	asr	x22, x9, #5
	add	x21, x10, #16
	ldr	x8, [sp, #32]
	str	x21, [sp]
	cmp	x8, x19
	b.eq	.LBB31_13
// %bb.12:
	ldp	x23, x9, [sp, #40]
	str	x8, [sp]
	str	x9, [sp, #16]
	b	.LBB31_14
.LBB31_13:
	ldr	x23, [sp, #40]
	mov	x0, x21
	mov	x1, x19
	add	x2, x23, #1
	bl	memcpy
.LBB31_14:
	str	x23, [sp, #8]
	stp	x19, xzr, [sp, #32]
	strb	wzr, [sp, #48]
.Ltmp973:
	mov	x3, sp
	mov	x0, x20
	mov	x1, xzr
	mov	x2, x22
	bl	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_
.Ltmp974:
// %bb.15:
	ldr	x0, [sp]
	cmp	x0, x21
	b.eq	.LBB31_17
// %bb.16:
	bl	_ZdlPv
.LBB31_17:
	ldr	x0, [sp, #32]
	cmp	x0, x19
	b.eq	.LBB31_19
// %bb.18:
	bl	_ZdlPv
.LBB31_19:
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
.LBB31_20:
	.cfi_restore_state
.Ltmp975:
	ldr	x8, [sp]
	mov	x20, x0
	cmp	x8, x21
	b.eq	.LBB31_22
// %bb.21:
	mov	x0, x8
	bl	_ZdlPv
.LBB31_22:
	ldr	x0, [sp, #32]
	cmp	x0, x19
	b.eq	.LBB31_24
// %bb.23:
	bl	_ZdlPv
.LBB31_24:
	mov	x0, x20
	bl	_Unwind_Resume
.Lfunc_end31:
	.size	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_, .Lfunc_end31-_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_
	.cfi_endproc
	.section	.gcc_except_table._ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_,"aG",@progbits,_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_,comdat
	.p2align	2, 0x0
GCC_except_table31:
.Lexception21:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end21-.Lcst_begin21
.Lcst_begin21:
	.uleb128 .Lfunc_begin21-.Lfunc_begin21  // >> Call Site 1 <<
	.uleb128 .Ltmp973-.Lfunc_begin21        //   Call between .Lfunc_begin21 and .Ltmp973
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp973-.Lfunc_begin21        // >> Call Site 2 <<
	.uleb128 .Ltmp974-.Ltmp973              //   Call between .Ltmp973 and .Ltmp974
	.uleb128 .Ltmp975-.Lfunc_begin21        //     jumps to .Ltmp975
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp974-.Lfunc_begin21        // >> Call Site 3 <<
	.uleb128 .Lfunc_end31-.Ltmp974          //   Call between .Ltmp974 and .Lfunc_end31
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end21:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_,"axG",@progbits,_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_,comdat
	.weak	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_ // -- Begin function _ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_
	.p2align	2
	.type	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_,@function
_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_: // @_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_
.Lfunc_begin22:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception22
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
	b.le	.LBB32_21
// %bb.1:
	ldr	x28, [sp, #16]                  // 8-byte Folded Reload
	mov	x25, #-2147483648               // =0xffffffff80000000
	mov	w26, #2147483647                // =0x7fffffff
	b	.LBB32_5
.LBB32_2:                               //   in Loop: Header=BB32_5 Depth=1
	bl	memcpy
.LBB32_3:                               //   in Loop: Header=BB32_5 Depth=1
	ldr	x8, [x21]
	ldr	x9, [x19]
	str	x8, [x19, #8]
	strb	wzr, [x9, x8]
	ldr	x0, [x27]
.LBB32_4:                               //   in Loop: Header=BB32_5 Depth=1
	cmp	x22, x24
	mov	x28, x22
	str	xzr, [x27, #8]
	strb	wzr, [x0]
	b.ge	.LBB32_21
.LBB32_5:                               // =>This Inner Loop Header: Depth=1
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
	cbz	x2, .LBB32_7
// %bb.6:                               //   in Loop: Header=BB32_5 Depth=1
	lsl	x8, x22, #5
	lsl	x9, x27, #5
	ldr	x1, [x20, x8]
	ldr	x0, [x20, x9]
	bl	memcmp
                                        // kill: def $w0 killed $w0 def $x0
	cbnz	w0, .LBB32_8
.LBB32_7:                               //   in Loop: Header=BB32_5 Depth=1
	sub	x8, x19, x21
	cmp	x8, x25
	csel	x8, x8, x25, gt
	cmp	x8, x26
	csel	x0, x8, x26, lt
.LBB32_8:                               //   in Loop: Header=BB32_5 Depth=1
	add	x19, x20, x28, lsl #5
	cmp	w0, #0
	csel	x22, x22, x27, lt
	mov	x8, x19
	add	x27, x20, x22, lsl #5
	ldr	x0, [x8], #16
	cmp	x0, x8
	b.eq	.LBB32_12
// %bb.9:                               //   in Loop: Header=BB32_5 Depth=1
	ldr	x1, [x27]
	add	x9, x27, #16
	cmp	x1, x9
	b.eq	.LBB32_14
// %bb.10:                              //   in Loop: Header=BB32_5 Depth=1
	str	x1, [x19]
	ldr	x8, [x8]
	ldur	q0, [x27, #8]
	stur	q0, [x19, #8]
	cbz	x0, .LBB32_18
// %bb.11:                              //   in Loop: Header=BB32_5 Depth=1
	str	x0, [x27]
	str	x8, [x9]
	b	.LBB32_4
.LBB32_12:                              //   in Loop: Header=BB32_5 Depth=1
	ldr	x8, [x27]
	add	x1, x27, #16
	cmp	x8, x1
	b.eq	.LBB32_14
// %bb.13:                              //   in Loop: Header=BB32_5 Depth=1
	str	x8, [x19]
	ldr	x8, [x27, #8]
	ldr	x9, [x1]
	stur	x8, [x19, #8]
	str	x9, [x0]
	b	.LBB32_19
.LBB32_14:                              //   in Loop: Header=BB32_5 Depth=1
	cmp	x22, x28
	b.eq	.LBB32_20
// %bb.15:                              //   in Loop: Header=BB32_5 Depth=1
	mov	x21, x27
	ldr	x2, [x21, #8]!
	cbz	x2, .LBB32_3
// %bb.16:                              //   in Loop: Header=BB32_5 Depth=1
	cmp	x2, #1
	b.ne	.LBB32_2
// %bb.17:                              //   in Loop: Header=BB32_5 Depth=1
	ldrb	w8, [x1]
	strb	w8, [x0]
	b	.LBB32_3
.LBB32_18:                              //   in Loop: Header=BB32_5 Depth=1
	mov	x1, x9
.LBB32_19:                              //   in Loop: Header=BB32_5 Depth=1
	str	x1, [x27]
.LBB32_20:                              //   in Loop: Header=BB32_5 Depth=1
	mov	x0, x1
	b	.LBB32_4
.LBB32_21:
	tbnz	w23, #0, .LBB32_39
// %bb.22:
	sub	x8, x23, #2
	cmp	x22, x8, asr #1
	b.ne	.LBB32_39
// %bb.23:
	add	x19, x20, x22, lsl #5
	mov	w9, #1                          // =0x1
	orr	x23, x9, x22, lsl #1
	mov	x8, x19
	ldr	x0, [x8], #16
	add	x24, x20, x23, lsl #5
	cmp	x0, x8
	b.eq	.LBB32_27
// %bb.24:
	ldr	x1, [x24]
	add	x9, x24, #16
	cmp	x1, x9
	b.eq	.LBB32_29
// %bb.25:
	str	x1, [x19]
	ldr	x8, [x8]
	ldur	q0, [x24, #8]
	stur	q0, [x19, #8]
	cbz	x0, .LBB32_33
// %bb.26:
	str	x0, [x24]
	str	x8, [x9]
	b	.LBB32_38
.LBB32_27:
	ldr	x8, [x24]
	add	x1, x24, #16
	cmp	x8, x1
	b.eq	.LBB32_29
// %bb.28:
	str	x8, [x19]
	ldr	x8, [x24, #8]
	ldr	x9, [x1]
	stur	x8, [x19, #8]
	str	x9, [x0]
	b	.LBB32_34
.LBB32_29:
	cmp	x23, x22
	b.eq	.LBB32_35
// %bb.30:
	mov	x21, x24
	ldr	x2, [x21, #8]!
	cbz	x2, .LBB32_37
// %bb.31:
	cmp	x2, #1
	b.ne	.LBB32_36
// %bb.32:
	ldrb	w8, [x1]
	strb	w8, [x0]
	b	.LBB32_37
.LBB32_33:
	mov	x1, x9
.LBB32_34:
	str	x1, [x24]
.LBB32_35:
	mov	x0, x1
	b	.LBB32_38
.LBB32_36:
	bl	memcpy
.LBB32_37:
	ldr	x8, [x21]
	ldr	x9, [x19]
	str	x8, [x19, #8]
	strb	wzr, [x9, x8]
	ldr	x0, [x24]
.LBB32_38:
	mov	x22, x23
	str	xzr, [x24, #8]
	strb	wzr, [x0]
.LBB32_39:
	ldr	x24, [sp, #8]                   // 8-byte Folded Reload
	add	x8, sp, #24
	add	x23, x8, #16
	mov	x19, x24
	str	x23, [sp, #24]
	ldr	x1, [x19], #16
	cmp	x1, x19
	b.eq	.LBB32_41
// %bb.40:
	ldp	x21, x8, [x24, #8]
	str	x1, [sp, #24]
	str	x8, [sp, #40]
	b	.LBB32_42
.LBB32_41:
	ldr	x21, [x24, #8]
	mov	x0, x23
	add	x2, x21, #1
	bl	memcpy
.LBB32_42:
	str	x21, [sp, #32]
	stp	x19, xzr, [x24]
	strb	wzr, [x24, #16]
.Ltmp976:
	ldr	x2, [sp, #16]                   // 8-byte Folded Reload
	add	x3, sp, #24
	sub	x4, x29, #1
	mov	x0, x20
	mov	x1, x22
	bl	_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_
.Ltmp977:
// %bb.43:
	ldr	x0, [sp, #24]
	cmp	x0, x23
	b.eq	.LBB32_45
// %bb.44:
	bl	_ZdlPv
.LBB32_45:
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
.LBB32_46:
	.cfi_restore_state
.Ltmp978:
	ldr	x8, [sp, #24]
	mov	x19, x0
	cmp	x8, x23
	b.eq	.LBB32_48
// %bb.47:
	mov	x0, x8
	bl	_ZdlPv
.LBB32_48:
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end32:
	.size	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_, .Lfunc_end32-_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_
	.cfi_endproc
	.section	.gcc_except_table._ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_,"aG",@progbits,_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_,comdat
	.p2align	2, 0x0
GCC_except_table32:
.Lexception22:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end22-.Lcst_begin22
.Lcst_begin22:
	.uleb128 .Lfunc_begin22-.Lfunc_begin22  // >> Call Site 1 <<
	.uleb128 .Ltmp976-.Lfunc_begin22        //   Call between .Lfunc_begin22 and .Ltmp976
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp976-.Lfunc_begin22        // >> Call Site 2 <<
	.uleb128 .Ltmp977-.Ltmp976              //   Call between .Ltmp976 and .Ltmp977
	.uleb128 .Ltmp978-.Lfunc_begin22        //     jumps to .Ltmp978
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp977-.Lfunc_begin22        // >> Call Site 3 <<
	.uleb128 .Lfunc_end32-.Ltmp977          //   Call between .Ltmp977 and .Lfunc_end32
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end22:
	.p2align	2, 0x0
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
	b.le	.LBB33_22
// %bb.1:
	mov	x21, x2
	mov	w25, #2147483647                // =0x7fffffff
	b	.LBB33_5
.LBB33_2:                               //   in Loop: Header=BB33_5 Depth=1
	mov	x2, x23
	bl	memcpy
.LBB33_3:                               //   in Loop: Header=BB33_5 Depth=1
	ldr	x8, [x27]
	ldr	x9, [x24]
	str	x8, [x24, #8]
	strb	wzr, [x9, x8]
	ldr	x0, [x28]
.LBB33_4:                               //   in Loop: Header=BB33_5 Depth=1
	cmp	x26, x21
	mov	x22, x26
	str	xzr, [x27]
	strb	wzr, [x0]
	b.le	.LBB33_23
.LBB33_5:                               // =>This Inner Loop Header: Depth=1
	subs	x8, x22, #1
	ldr	x24, [x19, #8]
	csel	x8, x22, x8, lt
	asr	x26, x8, #1
	add	x28, x20, x26, lsl #5
	mov	x27, x28
	ldr	x23, [x27, #8]!
	cmp	x24, x23
	csel	x2, x24, x23, lo
	cbz	x2, .LBB33_7
// %bb.6:                               //   in Loop: Header=BB33_5 Depth=1
	ldr	x1, [x19]
	ldr	x0, [x28]
	bl	memcmp
                                        // kill: def $w0 killed $w0 def $x0
	cbnz	w0, .LBB33_8
.LBB33_7:                               //   in Loop: Header=BB33_5 Depth=1
	sub	x8, x23, x24
	mov	x9, #-2147483648                // =0xffffffff80000000
	cmp	x8, x9
	csel	x8, x8, x9, gt
	cmp	x8, x25
	csel	x0, x8, x25, lt
.LBB33_8:                               //   in Loop: Header=BB33_5 Depth=1
	tbz	w0, #31, .LBB33_22
// %bb.9:                               //   in Loop: Header=BB33_5 Depth=1
	add	x24, x20, x22, lsl #5
	mov	x8, x24
	ldr	x0, [x8], #16
	cmp	x0, x8
	b.eq	.LBB33_13
// %bb.10:                              //   in Loop: Header=BB33_5 Depth=1
	ldr	x1, [x28]
	add	x9, x28, #16
	cmp	x1, x9
	b.eq	.LBB33_15
// %bb.11:                              //   in Loop: Header=BB33_5 Depth=1
	ldr	x10, [x8]
	stp	x1, x23, [x24]
	ldr	x11, [x9]
	str	x11, [x8]
	cbz	x0, .LBB33_19
// %bb.12:                              //   in Loop: Header=BB33_5 Depth=1
	str	x0, [x28]
	str	x10, [x9]
	b	.LBB33_4
.LBB33_13:                              //   in Loop: Header=BB33_5 Depth=1
	ldr	x8, [x28]
	add	x1, x28, #16
	cmp	x8, x1
	b.eq	.LBB33_15
// %bb.14:                              //   in Loop: Header=BB33_5 Depth=1
	stp	x8, x23, [x24]
	ldr	x8, [x1]
	str	x8, [x0]
	b	.LBB33_20
.LBB33_15:                              //   in Loop: Header=BB33_5 Depth=1
	cmp	x26, x22
	b.eq	.LBB33_21
// %bb.16:                              //   in Loop: Header=BB33_5 Depth=1
	cbz	x23, .LBB33_3
// %bb.17:                              //   in Loop: Header=BB33_5 Depth=1
	cmp	x23, #1
	b.ne	.LBB33_2
// %bb.18:                              //   in Loop: Header=BB33_5 Depth=1
	ldrb	w8, [x1]
	strb	w8, [x0]
	b	.LBB33_3
.LBB33_19:                              //   in Loop: Header=BB33_5 Depth=1
	mov	x1, x9
.LBB33_20:                              //   in Loop: Header=BB33_5 Depth=1
	str	x1, [x28]
.LBB33_21:                              //   in Loop: Header=BB33_5 Depth=1
	mov	x0, x1
	b	.LBB33_4
.LBB33_22:
	mov	x26, x22
.LBB33_23:
	add	x20, x20, x26, lsl #5
	mov	x8, x20
	ldr	x0, [x8], #16
	cmp	x0, x8
	b.eq	.LBB33_27
// %bb.24:
	mov	x9, x19
	ldr	x1, [x9], #16
	cmp	x1, x9
	b.eq	.LBB33_29
// %bb.25:
	ldr	x11, [x19, #8]
	ldr	x10, [x8]
	stp	x1, x11, [x20]
	ldr	x11, [x19, #16]
	str	x11, [x8]
	cbz	x0, .LBB33_33
// %bb.26:
	str	x0, [x19]
	str	x10, [x19, #16]
	b	.LBB33_38
.LBB33_27:
	mov	x1, x19
	ldr	x8, [x1], #16
	cmp	x8, x1
	b.eq	.LBB33_29
// %bb.28:
	ldr	x9, [x19, #8]
	stp	x8, x9, [x20]
	ldr	x8, [x19, #16]
	str	x8, [x0]
	b	.LBB33_34
.LBB33_29:
	cmp	x20, x19
	b.eq	.LBB33_35
// %bb.30:
	ldr	x2, [x19, #8]
	cbz	x2, .LBB33_37
// %bb.31:
	cmp	x2, #1
	b.ne	.LBB33_36
// %bb.32:
	ldrb	w8, [x1]
	strb	w8, [x0]
	b	.LBB33_37
.LBB33_33:
	mov	x1, x9
.LBB33_34:
	str	x1, [x19]
.LBB33_35:
	mov	x0, x1
	b	.LBB33_38
.LBB33_36:
	bl	memcpy
.LBB33_37:
	ldr	x8, [x19, #8]
	ldr	x9, [x20]
	str	x8, [x20, #8]
	strb	wzr, [x9, x8]
	ldr	x0, [x19]
.LBB33_38:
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
.Lfunc_end33:
	.size	_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_, .Lfunc_end33-_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_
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
	cbz	x2, .LBB34_6
// %bb.1:
	ldr	x1, [x21]
	ldr	x0, [x22]
	bl	memcmp
                                        // kill: def $w0 killed $w0 def $x0
	cbz	w0, .LBB34_6
// %bb.2:
	ldr	x24, [x19, #8]
	tbnz	w0, #31, .LBB34_7
.LBB34_3:
	cmp	x24, x23
	csel	x2, x24, x23, lo
	cbz	x2, .LBB34_10
// %bb.4:
	ldr	x1, [x19]
	ldr	x0, [x22]
	bl	memcmp
                                        // kill: def $w0 killed $w0 def $x0
	cbz	w0, .LBB34_10
// %bb.5:
	tbz	w0, #31, .LBB34_11
	b	.LBB34_20
.LBB34_6:
	sub	x8, x23, x25
	mov	x9, #-2147483648                // =0xffffffff80000000
	cmp	x8, x9
	csel	x8, x8, x9, gt
	mov	w9, #2147483647                 // =0x7fffffff
	cmp	x8, x9
	csel	x0, x8, x9, lt
	ldr	x24, [x19, #8]
	tbz	w0, #31, .LBB34_3
.LBB34_7:
	cmp	x24, x25
	csel	x2, x24, x25, lo
	cbz	x2, .LBB34_15
// %bb.8:
	ldr	x1, [x19]
	ldr	x0, [x21]
	bl	memcmp
                                        // kill: def $w0 killed $w0 def $x0
	cbz	w0, .LBB34_15
// %bb.9:
	tbz	w0, #31, .LBB34_16
	b	.LBB34_21
.LBB34_10:
	sub	x8, x23, x24
	mov	x9, #-2147483648                // =0xffffffff80000000
	cmp	x8, x9
	csel	x8, x8, x9, gt
	mov	w9, #2147483647                 // =0x7fffffff
	cmp	x8, x9
	csel	x0, x8, x9, lt
	tbnz	w0, #31, .LBB34_20
.LBB34_11:
	cmp	x24, x25
	csel	x2, x24, x25, lo
	cbz	x2, .LBB34_14
// %bb.12:
	ldr	x1, [x19]
	ldr	x0, [x21]
	bl	memcmp
                                        // kill: def $w0 killed $w0 def $x0
	cbz	w0, .LBB34_14
// %bb.13:
	tbz	w0, #31, .LBB34_21
	b	.LBB34_22
.LBB34_14:
	sub	x8, x25, x24
	mov	x9, #-2147483648                // =0xffffffff80000000
	cmp	x8, x9
	csel	x8, x8, x9, gt
	mov	w9, #2147483647                 // =0x7fffffff
	cmp	x8, x9
	csel	x0, x8, x9, lt
	tbz	w0, #31, .LBB34_21
	b	.LBB34_22
.LBB34_15:
	sub	x8, x25, x24
	mov	x9, #-2147483648                // =0xffffffff80000000
	cmp	x8, x9
	csel	x8, x8, x9, gt
	mov	w9, #2147483647                 // =0x7fffffff
	cmp	x8, x9
	csel	x0, x8, x9, lt
	tbnz	w0, #31, .LBB34_21
.LBB34_16:
	cmp	x24, x23
	csel	x2, x24, x23, lo
	cbz	x2, .LBB34_18
// %bb.17:
	ldr	x1, [x19]
	ldr	x0, [x22]
	bl	memcmp
                                        // kill: def $w0 killed $w0 def $x0
	cbnz	w0, .LBB34_19
.LBB34_18:
	sub	x8, x23, x24
	mov	x9, #-2147483648                // =0xffffffff80000000
	cmp	x8, x9
	csel	x8, x8, x9, gt
	mov	w9, #2147483647                 // =0x7fffffff
	cmp	x8, x9
	csel	x0, x8, x9, lt
.LBB34_19:
	tbnz	w0, #31, .LBB34_22
.LBB34_20:
	mov	x0, x20
	mov	x1, x22
	.cfi_def_cfa wsp, 80
	b	.LBB34_23
.LBB34_21:
	.cfi_restore_state
	.cfi_remember_state
	mov	x0, x20
	mov	x1, x21
	.cfi_def_cfa wsp, 80
	b	.LBB34_23
.LBB34_22:
	.cfi_restore_state
	mov	x0, x20
	mov	x1, x19
	.cfi_def_cfa wsp, 80
.LBB34_23:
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
.Lfunc_end34:
	.size	_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_, .Lfunc_end34-_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_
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
.LBB35_1:                               // =>This Loop Header: Depth=1
                                        //     Child Loop BB35_4 Depth 2
                                        //     Child Loop BB35_9 Depth 2
	ldr	x26, [x19, #8]
	sub	x22, x21, #32
	b	.LBB35_4
.LBB35_2:                               //   in Loop: Header=BB35_4 Depth=2
	sub	x8, x23, x26
	cmp	x8, x24
	csel	x8, x8, x24, gt
	cmp	x8, x25
	csel	x0, x8, x25, lt
.LBB35_3:                               //   in Loop: Header=BB35_4 Depth=2
	add	x21, x21, #32
	add	x22, x22, #32
	tbz	w0, #31, .LBB35_6
.LBB35_4:                               //   Parent Loop BB35_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	ldr	x23, [x21, #8]
	cmp	x26, x23
	csel	x2, x26, x23, lo
	cbz	x2, .LBB35_2
// %bb.5:                               //   in Loop: Header=BB35_4 Depth=2
	ldr	x1, [x19]
	ldr	x0, [x21]
	bl	memcmp
                                        // kill: def $w0 killed $w0 def $x0
	cbnz	w0, .LBB35_3
	b	.LBB35_2
.LBB35_6:                               //   in Loop: Header=BB35_1 Depth=1
	sub	x23, x21, #32
	b	.LBB35_9
.LBB35_7:                               //   in Loop: Header=BB35_9 Depth=2
	sub	x8, x26, x27
	cmp	x8, x24
	csel	x8, x8, x24, gt
	cmp	x8, x25
	csel	x0, x8, x25, lt
.LBB35_8:                               //   in Loop: Header=BB35_9 Depth=2
	sub	x20, x20, #32
	tbz	w0, #31, .LBB35_11
.LBB35_9:                               //   Parent Loop BB35_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	ldur	x27, [x20, #-24]
	cmp	x27, x26
	csel	x2, x27, x26, lo
	cbz	x2, .LBB35_7
// %bb.10:                              //   in Loop: Header=BB35_9 Depth=2
	ldur	x1, [x20, #-32]
	ldr	x0, [x19]
	bl	memcmp
                                        // kill: def $w0 killed $w0 def $x0
	cbnz	w0, .LBB35_8
	b	.LBB35_7
.LBB35_11:                              //   in Loop: Header=BB35_1 Depth=1
	cmp	x23, x20
	b.hs	.LBB35_13
// %bb.12:                              //   in Loop: Header=BB35_1 Depth=1
	mov	x0, x23
	mov	x1, x20
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
	b	.LBB35_1
.LBB35_13:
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
.Lfunc_end35:
	.size	_ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEET_SF_SF_SF_T0_, .Lfunc_end35-_ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEET_SF_SF_SF_T0_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_ // -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
	.p2align	2
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_,@function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_: // @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
	.cfi_startproc
// %bb.0:
	cmp	x0, x1
	b.eq	.LBB36_10
// %bb.1:
	sub	sp, sp, #80
	.cfi_def_cfa_offset 80
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             // 16-byte Folded Spill
	add	x29, sp, #16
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
	mov	x20, x0
	ldr	x19, [x20], #16
	cmp	x19, x20
	b.eq	.LBB36_4
// %bb.2:
	mov	x21, x1
	ldr	x22, [x20]
	ldr	x8, [x21], #16
	cmp	x8, x21
	b.eq	.LBB36_6
// %bb.3:
	str	x8, [x0]
	ldr	x8, [x1, #16]
	str	x19, [x1]
	str	x8, [x0, #16]
	b	.LBB36_7
.LBB36_4:
	mov	x20, x1
	ldr	x22, [x0, #8]
	ldr	x21, [x20], #16
	cmp	x21, x20
	b.eq	.LBB36_11
// %bb.5:
	ldr	x24, [x1, #16]
	add	x2, x22, #1
	mov	x22, x0
	mov	x0, x20
	mov	x23, x1
	mov	x1, x19
	bl	memcpy
	mov	x0, x22
	mov	x1, x23
	str	x21, [x22]
	str	x20, [x23]
	str	x24, [x19]
	b	.LBB36_8
.LBB36_6:
	ldr	x9, [x1, #8]
	mov	x23, x0
	mov	x0, x20
	mov	x24, x1
	mov	x1, x8
	add	x2, x9, #1
	bl	memcpy
	mov	x0, x23
	mov	x1, x24
	str	x19, [x24]
	str	x20, [x23]
.LBB36_7:
	str	x22, [x21]
.LBB36_8:
	ldr	x8, [x1, #8]
	ldr	x9, [x0, #8]
	str	x8, [x0, #8]
	str	x9, [x1, #8]
.LBB36_9:
	.cfi_def_cfa wsp, 80
	ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #80
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w24
	.cfi_restore w30
	.cfi_restore w29
.LBB36_10:
	ret
.LBB36_11:
	.cfi_restore_state
	ldr	x24, [x1, #8]
	cbz	x22, .LBB36_14
// %bb.12:
	mov	x23, x0
	mov	x21, x1
	cbz	x24, .LBB36_16
// %bb.13:
	mov	x0, sp
	add	x2, x24, #1
	mov	x1, x20
	bl	memcpy
	add	x2, x22, #1
	mov	x0, x20
	mov	x1, x19
	bl	memcpy
	mov	x1, sp
	add	x2, x24, #1
	mov	x0, x19
	bl	memcpy
	mov	x1, x21
	mov	x0, x23
	b	.LBB36_8
.LBB36_14:
	cbz	x24, .LBB36_8
// %bb.15:
	add	x2, x24, #1
	mov	x21, x0
	mov	x0, x19
	mov	x19, x1
	mov	x1, x20
	bl	memcpy
	ldp	x9, x8, [x19]
	str	x8, [x21, #8]
	str	xzr, [x19, #8]
	b	.LBB36_17
.LBB36_16:
	add	x2, x22, #1
	mov	x0, x20
	mov	x1, x19
	bl	memcpy
	ldp	x9, x8, [x23]
	str	x8, [x21, #8]
	str	xzr, [x23, #8]
.LBB36_17:
	strb	wzr, [x9]
	b	.LBB36_9
.Lfunc_end36:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_, .Lfunc_end36-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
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
	b.eq	.LBB37_44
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
	b.eq	.LBB37_43
// %bb.2:
	add	x9, sp, #16
	add	x10, x20, #16
	add	x23, x20, #48
	add	x21, x9, #16
	mov	x26, #-2147483648               // =0xffffffff80000000
	mov	w27, #2147483647                // =0x7fffffff
	mov	x22, x20
	str	x10, [sp, #8]                   // 8-byte Folded Spill
	b	.LBB37_5
.LBB37_3:                               //   in Loop: Header=BB37_5 Depth=1
	mov	x0, x24
	bl	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_
.LBB37_4:                               //   in Loop: Header=BB37_5 Depth=1
	add	x8, x24, #32
	add	x23, x23, #32
	mov	x22, x24
	cmp	x8, x19
	b.eq	.LBB37_43
.LBB37_5:                               // =>This Loop Header: Depth=1
                                        //     Child Loop BB37_17 Depth 2
	ldr	x25, [x22, #40]
	ldr	x28, [x20, #8]
	mov	x24, x8
	cmp	x28, x25
	csel	x2, x28, x25, lo
	cbz	x2, .LBB37_8
// %bb.6:                               //   in Loop: Header=BB37_5 Depth=1
	ldr	x1, [x20]
	ldr	x0, [x24]
	bl	memcmp
                                        // kill: def $w0 killed $w0 def $x0
	cbz	w0, .LBB37_8
// %bb.7:                               //   in Loop: Header=BB37_5 Depth=1
	tbz	w0, #31, .LBB37_3
	b	.LBB37_9
.LBB37_8:                               //   in Loop: Header=BB37_5 Depth=1
	sub	x8, x25, x28
	cmp	x8, x26
	csel	x8, x8, x26, gt
	cmp	x8, x27
	csel	x0, x8, x27, lt
	tbz	w0, #31, .LBB37_3
.LBB37_9:                               //   in Loop: Header=BB37_5 Depth=1
	str	x21, [sp, #16]
	add	x28, x22, #48
	ldr	x1, [x24]
	cmp	x1, x28
	b.eq	.LBB37_11
// %bb.10:                              //   in Loop: Header=BB37_5 Depth=1
	ldr	x8, [x28]
	str	x1, [sp, #16]
	str	x8, [sp, #32]
	b	.LBB37_12
.LBB37_11:                              //   in Loop: Header=BB37_5 Depth=1
	add	x2, x25, #1
	mov	x0, x21
	bl	memcpy
	ldr	x25, [x22, #40]
.LBB37_12:                              //   in Loop: Header=BB37_5 Depth=1
	sub	x8, x24, x20
	str	x25, [sp, #24]
	asr	x8, x8, #5
	str	x28, [x24]
	str	xzr, [x22, #40]
	cmp	x8, #1
	strb	wzr, [x22, #48]
	b.lt	.LBB37_28
// %bb.13:                              //   in Loop: Header=BB37_5 Depth=1
	add	x28, x8, #1
	mov	x25, x23
	mov	x22, x24
	b	.LBB37_17
.LBB37_14:                              //   in Loop: Header=BB37_17 Depth=2
	ldrb	w8, [x1]
	strb	w8, [x0]
.LBB37_15:                              //   in Loop: Header=BB37_17 Depth=2
	ldur	x8, [x25, #-40]
	ldur	x9, [x25, #-16]
	stur	x8, [x25, #-8]
	strb	wzr, [x9, x8]
	ldur	x0, [x25, #-48]
.LBB37_16:                              //   in Loop: Header=BB37_17 Depth=2
	sub	x28, x28, #1
	stur	xzr, [x25, #-40]
	sub	x22, x22, #32
	cmp	x28, #1
	sub	x25, x25, #32
	strb	wzr, [x0]
	b.le	.LBB37_28
.LBB37_17:                              //   Parent Loop BB37_5 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	ldur	x0, [x25, #-16]
	cmp	x25, x0
	b.eq	.LBB37_21
// %bb.18:                              //   in Loop: Header=BB37_17 Depth=2
	ldur	x1, [x25, #-48]
	sub	x8, x25, #32
	cmp	x8, x1
	b.eq	.LBB37_23
// %bb.19:                              //   in Loop: Header=BB37_17 Depth=2
	ldp	x9, x10, [x25, #-40]
	ldr	x8, [x25]
	stp	x1, x9, [x25, #-16]
	str	x10, [x25]
	cbz	x0, .LBB37_26
// %bb.20:                              //   in Loop: Header=BB37_17 Depth=2
	stur	x0, [x25, #-48]
	stur	x8, [x25, #-32]
	b	.LBB37_16
.LBB37_21:                              //   in Loop: Header=BB37_17 Depth=2
	ldur	x8, [x25, #-48]
	sub	x1, x25, #32
	cmp	x1, x8
	b.eq	.LBB37_23
// %bb.22:                              //   in Loop: Header=BB37_17 Depth=2
	ldp	x9, x10, [x25, #-40]
	stp	x8, x9, [x25, #-16]
	str	x10, [x0]
	b	.LBB37_27
.LBB37_23:                              //   in Loop: Header=BB37_17 Depth=2
	ldur	x2, [x25, #-40]
	cbz	x2, .LBB37_15
// %bb.24:                              //   in Loop: Header=BB37_17 Depth=2
	cmp	x2, #1
	b.eq	.LBB37_14
// %bb.25:                              //   in Loop: Header=BB37_17 Depth=2
	bl	memcpy
	b	.LBB37_15
.LBB37_26:                              //   in Loop: Header=BB37_17 Depth=2
	sub	x1, x22, #16
.LBB37_27:                              //   in Loop: Header=BB37_17 Depth=2
	mov	x0, x1
	stur	x1, [x25, #-48]
	b	.LBB37_16
.LBB37_28:                              //   in Loop: Header=BB37_5 Depth=1
	ldr	x0, [x20]
	ldr	x8, [sp, #8]                    // 8-byte Folded Reload
	cmp	x0, x8
	b.eq	.LBB37_32
// %bb.29:                              //   in Loop: Header=BB37_5 Depth=1
	ldp	x8, x2, [sp, #16]
	cmp	x8, x21
	b.eq	.LBB37_35
// %bb.30:                              //   in Loop: Header=BB37_5 Depth=1
	stp	x8, x2, [x20]
	ldr	x9, [x20, #16]
	ldr	x8, [sp, #32]
	str	x8, [x20, #16]
	cbz	x0, .LBB37_34
// %bb.31:                              //   in Loop: Header=BB37_5 Depth=1
	mov	x8, x0
	str	x0, [sp, #16]
	str	x9, [sp, #32]
	b	.LBB37_41
.LBB37_32:                              //   in Loop: Header=BB37_5 Depth=1
	ldp	x8, x2, [sp, #16]
	cmp	x8, x21
	b.eq	.LBB37_35
// %bb.33:                              //   in Loop: Header=BB37_5 Depth=1
	stp	x8, x2, [x20]
	ldr	x8, [sp, #32]
	str	x8, [x20, #16]
.LBB37_34:                              //   in Loop: Header=BB37_5 Depth=1
	str	x21, [sp, #16]
	mov	x8, x21
	b	.LBB37_41
.LBB37_35:                              //   in Loop: Header=BB37_5 Depth=1
	add	x8, sp, #16
	cmp	x8, x20
	mov	x8, x21
	b.eq	.LBB37_41
// %bb.36:                              //   in Loop: Header=BB37_5 Depth=1
	cbz	x2, .LBB37_40
// %bb.37:                              //   in Loop: Header=BB37_5 Depth=1
	cmp	x2, #1
	b.ne	.LBB37_39
// %bb.38:                              //   in Loop: Header=BB37_5 Depth=1
	ldrb	w8, [sp, #32]
	strb	w8, [x0]
	b	.LBB37_40
.LBB37_39:                              //   in Loop: Header=BB37_5 Depth=1
	mov	x1, x21
	bl	memcpy
.LBB37_40:                              //   in Loop: Header=BB37_5 Depth=1
	ldr	x8, [sp, #24]
	ldr	x9, [x20]
	str	x8, [x20, #8]
	strb	wzr, [x9, x8]
	ldr	x8, [sp, #16]
.LBB37_41:                              //   in Loop: Header=BB37_5 Depth=1
	str	xzr, [sp, #24]
	strb	wzr, [x8]
	ldr	x0, [sp, #16]
	cmp	x0, x21
	b.eq	.LBB37_4
// %bb.42:                              //   in Loop: Header=BB37_5 Depth=1
	bl	_ZdlPv
	b	.LBB37_4
.LBB37_43:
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
.LBB37_44:
	ret
.Lfunc_end37:
	.size	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_, .Lfunc_end37-_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_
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
	b.eq	.LBB38_2
// %bb.1:
	ldr	x8, [x20, #16]
	str	x1, [sp]
	str	x8, [sp, #16]
	ldr	x21, [x20, #8]
	b	.LBB38_3
.LBB38_2:
	ldr	x21, [x20, #8]
	mov	x0, x19
	add	x2, x21, #1
	bl	memcpy
.LBB38_3:
	mov	x24, #-2147483648               // =0xffffffff80000000
	mov	w25, #2147483647                // =0x7fffffff
	str	x21, [sp, #8]
	stp	x22, xzr, [x20]
	strb	wzr, [x20, #16]
	b	.LBB38_7
.LBB38_4:                               //   in Loop: Header=BB38_7 Depth=1
	ldrb	w8, [x1]
	strb	w8, [x0]
.LBB38_5:                               //   in Loop: Header=BB38_7 Depth=1
	ldur	x8, [x20, #-24]
	ldr	x9, [x20]
	str	x8, [x20, #8]
	strb	wzr, [x9, x8]
	ldur	x0, [x20, #-32]
.LBB38_6:                               //   in Loop: Header=BB38_7 Depth=1
	stur	xzr, [x20, #-24]
	sub	x20, x20, #32
	strb	wzr, [x0]
	ldr	x21, [sp, #8]
.LBB38_7:                               // =>This Inner Loop Header: Depth=1
	ldur	x22, [x20, #-24]
	cmp	x22, x21
	csel	x2, x22, x21, lo
	cbz	x2, .LBB38_9
// %bb.8:                               //   in Loop: Header=BB38_7 Depth=1
	ldur	x1, [x20, #-32]
	ldr	x0, [sp]
	bl	memcmp
	mov	w8, w0
	cbnz	w0, .LBB38_10
.LBB38_9:                               //   in Loop: Header=BB38_7 Depth=1
	sub	x8, x21, x22
	cmp	x8, x24
	csel	x8, x8, x24, gt
	cmp	x8, x25
	csel	x8, x8, x25, lt
.LBB38_10:                              //   in Loop: Header=BB38_7 Depth=1
	mov	x9, x20
	ldr	x0, [x9], #16
	cmp	x9, x0
	tbz	w8, #31, .LBB38_22
// %bb.11:                              //   in Loop: Header=BB38_7 Depth=1
	b.eq	.LBB38_15
// %bb.12:                              //   in Loop: Header=BB38_7 Depth=1
	ldur	x1, [x20, #-32]
	sub	x8, x20, #16
	cmp	x8, x1
	b.eq	.LBB38_17
// %bb.13:                              //   in Loop: Header=BB38_7 Depth=1
	ldur	x10, [x20, #-16]
	ldr	x9, [x20, #16]
	stp	x1, x22, [x20]
	str	x10, [x20, #16]
	cbz	x0, .LBB38_20
// %bb.14:                              //   in Loop: Header=BB38_7 Depth=1
	stur	x0, [x20, #-32]
	stur	x9, [x20, #-16]
	b	.LBB38_6
.LBB38_15:                              //   in Loop: Header=BB38_7 Depth=1
	ldur	x8, [x20, #-32]
	sub	x1, x20, #16
	cmp	x1, x8
	b.eq	.LBB38_17
// %bb.16:                              //   in Loop: Header=BB38_7 Depth=1
	ldur	x9, [x20, #-16]
	stp	x8, x22, [x20]
	str	x9, [x20, #16]
	b	.LBB38_21
.LBB38_17:                              //   in Loop: Header=BB38_7 Depth=1
	cbz	x22, .LBB38_5
// %bb.18:                              //   in Loop: Header=BB38_7 Depth=1
	cmp	x22, #1
	b.eq	.LBB38_4
// %bb.19:                              //   in Loop: Header=BB38_7 Depth=1
	mov	x2, x22
	bl	memcpy
	b	.LBB38_5
.LBB38_20:                              //   in Loop: Header=BB38_7 Depth=1
	mov	x1, x8
.LBB38_21:                              //   in Loop: Header=BB38_7 Depth=1
	mov	x0, x1
	stur	x1, [x20, #-32]
	b	.LBB38_6
.LBB38_22:
	b.eq	.LBB38_26
// %bb.23:
	ldr	x8, [sp]
	cmp	x8, x23
	b.eq	.LBB38_29
// %bb.24:
	stp	x8, x21, [x20]
	ldr	x8, [x20, #16]
	ldr	x9, [sp, #16]
	str	x9, [x20, #16]
	cbz	x0, .LBB38_28
// %bb.25:
	mov	x19, x0
	str	x0, [sp]
	str	x8, [sp, #16]
	b	.LBB38_35
.LBB38_26:
	ldr	x8, [sp]
	cmp	x8, x23
	b.eq	.LBB38_29
// %bb.27:
	stp	x8, x21, [x20]
	ldr	x8, [sp, #16]
	str	x8, [x0]
.LBB38_28:
	str	x19, [sp]
	b	.LBB38_35
.LBB38_29:
	mov	x8, sp
	cmp	x20, x8
	b.eq	.LBB38_35
// %bb.30:
	cbz	x21, .LBB38_34
// %bb.31:
	cmp	x21, #1
	b.ne	.LBB38_33
// %bb.32:
	ldrb	w8, [sp, #16]
	strb	w8, [x0]
	b	.LBB38_34
.LBB38_33:
	mov	x1, x19
	mov	x2, x21
	bl	memcpy
.LBB38_34:
	ldr	x8, [sp, #8]
	ldr	x9, [x20]
	str	x8, [x20, #8]
	strb	wzr, [x9, x8]
	ldr	x19, [sp]
.LBB38_35:
	str	xzr, [sp, #8]
	strb	wzr, [x19]
	ldr	x0, [sp]
	cmp	x0, x23
	b.eq	.LBB38_37
// %bb.36:
	bl	_ZdlPv
.LBB38_37:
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
.Lfunc_end38:
	.size	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_, .Lfunc_end38-_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_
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
	cbz	w8, .LBB39_3
// %bb.1:
	ldr	w0, [x19, #12]
	sub	w8, w0, #1
	str	w8, [x19, #12]
	cmp	w0, #1
	b.ne	.LBB39_4
.LBB39_2:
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
.LBB39_3:
	.cfi_restore_state
	add	x1, x19, #12
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
	cmp	w0, #1
	b.eq	.LBB39_2
.LBB39_4:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end39:
	.size	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv, .Lfunc_end39-_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag // -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag
	.p2align	2
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag,@function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag: // @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag
.Lfunc_begin23:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception23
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
	mov	x20, x4
	mov	x22, x3
	mov	x23, x2
	mov	x21, x1
	mov	x19, x0
	cbz	x1, .LBB40_4
// %bb.1:
	cmn	w23, #1
	mov	w24, w23
	b.ne	.LBB40_5
// %bb.2:
	ldp	x8, x9, [x21, #16]
	cmp	x8, x9
	b.hs	.LBB40_78
// %bb.3:
	ldrb	w24, [x8]
	b	.LBB40_5
.LBB40_4:
	mov	w24, w23
.LBB40_5:
	add	x8, x19, #16
	str	x8, [sp, #8]                    // 8-byte Folded Spill
	cbz	x22, .LBB40_10
// %bb.6:
	cmn	w20, #1
	mov	w0, w20
	b.ne	.LBB40_11
// %bb.7:
	ldp	x8, x9, [x22, #16]
	cmp	x8, x9
	b.hs	.LBB40_79
// %bb.8:
	cmn	w24, #1
	b.eq	.LBB40_12
.LBB40_9:
	mov	x28, xzr
	mov	w24, #15                        // =0xf
	cbnz	x21, .LBB40_39
	b	.LBB40_38
.LBB40_10:
	mov	w0, w20
.LBB40_11:
	cmn	w24, #1
	cset	w8, eq
	cmn	w0, #1
	cset	w9, eq
	cmp	w8, w9
	b.eq	.LBB40_9
.LBB40_12:
	cbz	x21, .LBB40_16
// %bb.13:
	cmn	w23, #1
	b.ne	.LBB40_16
// %bb.14:
	ldp	x8, x9, [x21, #16]
	cmp	x8, x9
	b.hs	.LBB40_81
// %bb.15:
	ldrb	w23, [x8]
.LBB40_16:
	ldr	x8, [sp, #8]                    // 8-byte Folded Reload
	strb	w23, [x8]
	ldp	x8, x9, [x21, #16]
	cmp	x8, x9
	b.hs	.LBB40_80
// %bb.17:
	add	x8, x8, #1
	str	x8, [x21, #16]
.LBB40_18:
	mov	w24, #17                        // =0x11
.LBB40_19:                              // =>This Inner Loop Header: Depth=1
	ldp	x8, x9, [x21, #16]
	cmp	x8, x9
	b.hs	.LBB40_24
// %bb.20:                              //   in Loop: Header=BB40_19 Depth=1
	ldrb	w23, [x8]
	cbz	x22, .LBB40_25
.LBB40_21:                              //   in Loop: Header=BB40_19 Depth=1
	cmn	w20, #1
	b.ne	.LBB40_25
// %bb.22:                              //   in Loop: Header=BB40_19 Depth=1
	ldp	x8, x9, [x22, #16]
	cmp	x8, x9
	b.hs	.LBB40_36
// %bb.23:                              //   in Loop: Header=BB40_19 Depth=1
	ldrb	w0, [x8]
	b	.LBB40_26
.LBB40_24:                              //   in Loop: Header=BB40_19 Depth=1
	ldr	x8, [x21]
	mov	x0, x21
	ldr	x8, [x8, #72]
	blr	x8
	cmn	w0, #1
	mov	w23, w0
	csel	x21, xzr, x21, eq
	cbnz	x22, .LBB40_21
.LBB40_25:                              //   in Loop: Header=BB40_19 Depth=1
	mov	w0, w20
.LBB40_26:                              //   in Loop: Header=BB40_19 Depth=1
	cmn	w23, #1
	sub	x28, x24, #16
	cset	w8, eq
	cmn	w0, #1
	cset	w9, eq
	cmp	w8, w9
	b.eq	.LBB40_37
// %bb.27:                              //   in Loop: Header=BB40_19 Depth=1
	cmp	x28, #15
	b.hs	.LBB40_37
// %bb.28:                              //   in Loop: Header=BB40_19 Depth=1
	cbz	x21, .LBB40_31
// %bb.29:                              //   in Loop: Header=BB40_19 Depth=1
	ldp	x8, x9, [x21, #16]
	cmp	x8, x9
	b.hs	.LBB40_35
// %bb.30:                              //   in Loop: Header=BB40_19 Depth=1
	ldrb	w0, [x8]
	b	.LBB40_32
.LBB40_31:                              //   in Loop: Header=BB40_19 Depth=1
	mov	w0, #-1                         // =0xffffffff
.LBB40_32:                              //   in Loop: Header=BB40_19 Depth=1
	strb	w0, [x19, x24]
	ldp	x8, x9, [x21, #16]
	cmp	x8, x9
	b.hs	.LBB40_34
// %bb.33:                              //   in Loop: Header=BB40_19 Depth=1
	add	x8, x8, #1
	add	x24, x24, #1
	str	x8, [x21, #16]
	b	.LBB40_19
.LBB40_34:                              //   in Loop: Header=BB40_19 Depth=1
	ldr	x8, [x21]
	mov	x0, x21
	ldr	x8, [x8, #80]
	blr	x8
	add	x24, x24, #1
	b	.LBB40_19
.LBB40_35:                              //   in Loop: Header=BB40_19 Depth=1
	ldr	x8, [x21]
	mov	x0, x21
	ldr	x8, [x8, #72]
	blr	x8
	cmn	w0, #1
	csel	x21, xzr, x21, eq
	b	.LBB40_32
.LBB40_36:                              //   in Loop: Header=BB40_19 Depth=1
	ldr	x8, [x22]
	mov	x0, x22
	ldr	x8, [x8, #72]
	blr	x8
	cmn	w0, #1
	csel	x22, xzr, x22, eq
	b	.LBB40_26
.LBB40_37:
	mov	w23, #-1                        // =0xffffffff
	mov	w24, #15                        // =0xf
	cbnz	x21, .LBB40_39
.LBB40_38:
	mov	w25, w23
	cbnz	x22, .LBB40_42
	b	.LBB40_47
.LBB40_39:
	cmn	w23, #1
	b.ne	.LBB40_38
// %bb.40:
	ldp	x8, x9, [x21, #16]
	cmp	x8, x9
	b.hs	.LBB40_45
// %bb.41:
	ldrb	w25, [x8]
	cbz	x22, .LBB40_47
.LBB40_42:
	cmn	w20, #1
	b.ne	.LBB40_47
// %bb.43:
	ldp	x8, x9, [x22, #16]
	cmp	x8, x9
	b.hs	.LBB40_61
.LBB40_44:
	cmn	w25, #1
	b.eq	.LBB40_48
	b	.LBB40_75
.LBB40_45:
	ldr	x8, [x21]
	ldr	x8, [x8, #72]
.Ltmp979:
	mov	x0, x21
	blr	x8
.Ltmp980:
// %bb.46:
	cmn	w0, #1
	mov	w25, w0
	csel	x21, xzr, x21, eq
	cbnz	x22, .LBB40_42
.LBB40_47:
	cmn	w20, #1
	cset	w8, ne
	cmn	w25, #1
	cset	w9, eq
	eor	w8, w8, w9
	tbnz	w8, #0, .LBB40_75
.LBB40_48:
	cmp	x28, x24
	b.ne	.LBB40_65
.LBB40_49:
	adds	x8, x24, #1
	b.mi	.LBB40_82
// %bb.50:
	cmn	x24, #1
	b.eq	.LBB40_52
// %bb.51:
	lsl	x9, x24, #1
	mov	x10, #9223372036854775807       // =0x7fffffffffffffff
	cmp	x9, x10
	csel	x10, x9, x10, lo
	cmp	x8, x9
	csel	x27, x10, x8, lo
	adds	x0, x27, #1
	b.pl	.LBB40_53
	b	.LBB40_76
.LBB40_52:
	mov	x27, xzr
	mov	w0, #1                          // =0x1
.LBB40_53:
.Ltmp985:
	bl	_Znwm
.Ltmp986:
// %bb.54:
	ldr	x26, [x19]
	mov	x25, x0
	cbz	x24, .LBB40_58
// %bb.55:
	cmp	x24, #1
	b.ne	.LBB40_57
// %bb.56:
	ldrb	w8, [x26]
	strb	w8, [x25]
	b	.LBB40_58
.LBB40_57:
	mov	x0, x25
	mov	x1, x26
	mov	x2, x24
	bl	memcpy
.LBB40_58:
	ldr	x8, [sp, #8]                    // 8-byte Folded Reload
	cmp	x26, x8
	b.eq	.LBB40_60
// %bb.59:
	mov	x0, x26
	bl	_ZdlPv
.LBB40_60:
	str	x25, [x19]
	str	x27, [x19, #16]
	cbnz	x21, .LBB40_66
	b	.LBB40_69
.LBB40_61:
	ldr	x8, [x22]
	ldr	x8, [x8, #72]
.Ltmp981:
	mov	x0, x22
	blr	x8
.Ltmp982:
// %bb.62:
	cmn	w0, #1
	b.ne	.LBB40_44
// %bb.63:
	cmn	w25, #1
	b.eq	.LBB40_75
// %bb.64:
	mov	x22, xzr
	cmp	x28, x24
	b.eq	.LBB40_49
.LBB40_65:
	ldr	x25, [x19]
	mov	x27, x24
	cbz	x21, .LBB40_69
.LBB40_66:
	cmn	w23, #1
	b.ne	.LBB40_69
// %bb.67:
	ldp	x8, x9, [x21, #16]
	cmp	x8, x9
	b.hs	.LBB40_73
// %bb.68:
	ldrb	w23, [x8]
.LBB40_69:
	strb	w23, [x25, x28]
	ldp	x8, x9, [x21, #16]
	cmp	x8, x9
	b.hs	.LBB40_72
// %bb.70:
	add	x8, x8, #1
	str	x8, [x21, #16]
.LBB40_71:
	add	x28, x28, #1
	mov	w23, #-1                        // =0xffffffff
	mov	x24, x27
	cbnz	x21, .LBB40_39
	b	.LBB40_38
.LBB40_72:
	ldr	x8, [x21]
	ldr	x8, [x8, #80]
.Ltmp991:
	mov	x0, x21
	blr	x8
.Ltmp992:
	b	.LBB40_71
.LBB40_73:
	ldr	x8, [x21]
	ldr	x8, [x8, #72]
.Ltmp988:
	mov	x0, x21
	blr	x8
.Ltmp989:
// %bb.74:
	cmn	w0, #1
	mov	w23, w0
	csel	x21, xzr, x21, eq
	b	.LBB40_69
.LBB40_75:
	ldr	x8, [x19]
	str	x28, [x19, #8]
	strb	wzr, [x8, x28]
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
.LBB40_76:
	.cfi_restore_state
.Ltmp983:
	bl	_ZSt17__throw_bad_allocv
.Ltmp984:
// %bb.77:
.LBB40_78:
	ldr	x8, [x21]
	mov	x0, x21
	ldr	x8, [x8, #72]
	blr	x8
	cmn	w0, #1
	mov	w24, w0
	csel	x21, xzr, x21, eq
	b	.LBB40_5
.LBB40_79:
	ldr	x8, [x22]
	mov	x0, x22
	ldr	x8, [x8, #72]
	blr	x8
	cmn	w0, #1
	csel	x22, xzr, x22, eq
	b	.LBB40_11
.LBB40_80:
	ldr	x8, [x21]
	mov	x0, x21
	ldr	x8, [x8, #80]
	blr	x8
	b	.LBB40_18
.LBB40_81:
	ldr	x8, [x21]
	mov	x0, x21
	ldr	x8, [x8, #72]
	blr	x8
	cmn	w0, #1
	mov	w23, w0
	csel	x21, xzr, x21, eq
	b	.LBB40_16
.LBB40_82:
.Ltmp994:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	_ZSt20__throw_length_errorPKc
.Ltmp995:
// %bb.83:
.LBB40_84:
.Ltmp990:
	b	.LBB40_88
.LBB40_85:
.Ltmp993:
	b	.LBB40_88
.LBB40_86:
.Ltmp987:
	b	.LBB40_88
.LBB40_87:
.Ltmp996:
.LBB40_88:
	ldr	x8, [x19]
	ldr	x9, [sp, #8]                    // 8-byte Folded Reload
	cmp	x8, x9
	b.eq	.LBB40_90
// %bb.89:
	mov	x19, x0
	mov	x0, x8
	bl	_ZdlPv
	mov	x0, x19
.LBB40_90:
	bl	_Unwind_Resume
.Lfunc_end40:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag, .Lfunc_end40-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag,"aG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag,comdat
	.p2align	2, 0x0
GCC_except_table40:
.Lexception23:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end23-.Lcst_begin23
.Lcst_begin23:
	.uleb128 .Lfunc_begin23-.Lfunc_begin23  // >> Call Site 1 <<
	.uleb128 .Ltmp979-.Lfunc_begin23        //   Call between .Lfunc_begin23 and .Ltmp979
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp979-.Lfunc_begin23        // >> Call Site 2 <<
	.uleb128 .Ltmp980-.Ltmp979              //   Call between .Ltmp979 and .Ltmp980
	.uleb128 .Ltmp993-.Lfunc_begin23        //     jumps to .Ltmp993
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp985-.Lfunc_begin23        // >> Call Site 3 <<
	.uleb128 .Ltmp986-.Ltmp985              //   Call between .Ltmp985 and .Ltmp986
	.uleb128 .Ltmp987-.Lfunc_begin23        //     jumps to .Ltmp987
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp986-.Lfunc_begin23        // >> Call Site 4 <<
	.uleb128 .Ltmp981-.Ltmp986              //   Call between .Ltmp986 and .Ltmp981
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp981-.Lfunc_begin23        // >> Call Site 5 <<
	.uleb128 .Ltmp992-.Ltmp981              //   Call between .Ltmp981 and .Ltmp992
	.uleb128 .Ltmp993-.Lfunc_begin23        //     jumps to .Ltmp993
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp988-.Lfunc_begin23        // >> Call Site 6 <<
	.uleb128 .Ltmp989-.Ltmp988              //   Call between .Ltmp988 and .Ltmp989
	.uleb128 .Ltmp990-.Lfunc_begin23        //     jumps to .Ltmp990
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp983-.Lfunc_begin23        // >> Call Site 7 <<
	.uleb128 .Ltmp984-.Ltmp983              //   Call between .Ltmp983 and .Ltmp984
	.uleb128 .Ltmp996-.Lfunc_begin23        //     jumps to .Ltmp996
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp984-.Lfunc_begin23        // >> Call Site 8 <<
	.uleb128 .Ltmp994-.Ltmp984              //   Call between .Ltmp984 and .Ltmp994
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp994-.Lfunc_begin23        // >> Call Site 9 <<
	.uleb128 .Ltmp995-.Ltmp994              //   Call between .Ltmp994 and .Ltmp995
	.uleb128 .Ltmp996-.Lfunc_begin23        //     jumps to .Ltmp996
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp995-.Lfunc_begin23        // >> Call Site 10 <<
	.uleb128 .Lfunc_end40-.Ltmp995          //   Call between .Ltmp995 and .Lfunc_end40
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end23:
	.p2align	2, 0x0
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
	b.eq	.LBB41_24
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
	cbz	x24, .LBB41_3
// %bb.2:
	lsl	x0, x24, #5
	bl	_Znwm
	mov	x22, x0
	b	.LBB41_4
.LBB41_3:
	mov	x22, xzr
.LBB41_4:
	mov	x26, x23
	add	x27, x22, x27, lsl #5
	ldr	x1, [x26], #16
	add	x0, x27, #16
	cmp	x1, x26
	str	x0, [x27]
	b.eq	.LBB41_6
// %bb.5:
	ldp	x28, x8, [x23, #8]
	str	x1, [x27]
	str	x8, [x0]
	b	.LBB41_7
.LBB41_6:
	ldr	x28, [x23, #8]
	add	x2, x28, #1
	bl	memcpy
.LBB41_7:
	stp	x26, xzr, [x23]
	cmp	x20, x21
	mov	x26, x22
	str	x28, [x27, #8]
	strb	wzr, [x23, #16]
	b.eq	.LBB41_14
// %bb.8:
	mov	x23, xzr
	b	.LBB41_11
.LBB41_9:                               //   in Loop: Header=BB41_11 Depth=1
	ldr	x10, [x26]
	ldr	x27, [x8, #8]
	str	x1, [x9]
	str	x10, [x9, #16]
.LBB41_10:                              //   in Loop: Header=BB41_11 Depth=1
	add	x8, x22, x23
	add	x9, x20, x23
	add	x23, x23, #32
	str	x27, [x8, #8]
	add	x8, x20, x23
	cmp	x8, x21
	stp	x26, xzr, [x9]
	strb	wzr, [x26]
	b.eq	.LBB41_13
.LBB41_11:                              // =>This Inner Loop Header: Depth=1
	add	x8, x20, x23
	add	x9, x22, x23
	mov	x26, x8
	add	x0, x9, #16
	ldr	x1, [x26], #16
	str	x0, [x9]
	cmp	x26, x1
	b.ne	.LBB41_9
// %bb.12:                              //   in Loop: Header=BB41_11 Depth=1
	ldr	x27, [x8, #8]
	add	x2, x27, #1
	bl	memcpy
	b	.LBB41_10
.LBB41_13:
	add	x26, x22, x23
.LBB41_14:
	cmp	x25, x21
	b.eq	.LBB41_23
// %bb.15:
	mov	x23, xzr
	b	.LBB41_18
.LBB41_16:                              //   in Loop: Header=BB41_18 Depth=1
	ldr	x10, [x27]
	ldr	x28, [x8, #8]
	str	x1, [x9, #32]
	str	x10, [x9, #48]
.LBB41_17:                              //   in Loop: Header=BB41_18 Depth=1
	add	x8, x26, x23
	add	x9, x21, x23
	add	x23, x23, #32
	str	x28, [x8, #40]
	add	x8, x21, x23
	cmp	x8, x25
	stp	x27, xzr, [x9]
	strb	wzr, [x27]
	b.eq	.LBB41_20
.LBB41_18:                              // =>This Inner Loop Header: Depth=1
	add	x8, x21, x23
	add	x9, x26, x23
	mov	x27, x8
	add	x0, x9, #48
	ldr	x1, [x27], #16
	str	x0, [x9, #32]
	cmp	x27, x1
	b.ne	.LBB41_16
// %bb.19:                              //   in Loop: Header=BB41_18 Depth=1
	ldr	x28, [x8, #8]
	add	x2, x28, #1
	bl	memcpy
	b	.LBB41_17
.LBB41_20:
	add	x8, x26, x23
	add	x21, x8, #32
	cbz	x20, .LBB41_22
.LBB41_21:
	mov	x0, x20
	bl	_ZdlPv
.LBB41_22:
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
.LBB41_23:
	.cfi_restore_state
	add	x21, x26, #32
	cbnz	x20, .LBB41_21
	b	.LBB41_22
.LBB41_24:
	adrp	x0, .L.str.61
	add	x0, x0, :lo12:.L.str.61
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end41:
	.size	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_, .Lfunc_end41-_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE,"axG",@progbits,_ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE,comdat
	.weak	_ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE // -- Begin function _ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE
	.p2align	2
	.type	_ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE,@function
_ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE: // @_ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE
.Lfunc_begin24:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception24
// %bb.0:
	sub	sp, sp, #496
	.cfi_def_cfa_offset 496
	stp	x29, x30, [sp, #416]            // 16-byte Folded Spill
	stp	x28, x25, [sp, #432]            // 16-byte Folded Spill
	stp	x24, x23, [sp, #448]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #464]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #480]            // 16-byte Folded Spill
	add	x29, sp, #416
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
	mov	x19, x0
	add	x0, sp, #40
	mov	x20, x1
	add	x21, sp, #40
	bl	_ZNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEC1Ev
	ldrb	w1, [x20, #8]
	ldr	x8, [sp, #40]
	strb	w1, [sp, #8]
	ldur	x8, [x8, #-24]
	add	x8, x21, x8
	ldr	x8, [x8, #16]
	cbz	x8, .LBB42_2
// %bb.1:
.Ltmp997:
	add	x0, sp, #40
	add	x1, sp, #8
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp998:
	b	.LBB42_3
.LBB42_2:
.Ltmp999:
	add	x0, sp, #40
	bl	_ZNSo3putEc
.Ltmp1000:
.LBB42_3:
	ldr	x8, [x20]
	add	x22, sp, #40
	ldr	x23, [x8, #8]
	cbz	x23, .LBB42_14
// %bb.4:
	ldr	x24, [x8]
	add	x25, x22, #16
	b	.LBB42_7
.LBB42_5:                               //   in Loop: Header=BB42_7 Depth=1
.Ltmp1007:
	add	x0, sp, #40
	mov	w1, w21
	bl	_ZNSo3putEc
.Ltmp1008:
.LBB42_6:                               //   in Loop: Header=BB42_7 Depth=1
	subs	x23, x23, #1
	add	x24, x24, #1
	b.eq	.LBB42_14
.LBB42_7:                               // =>This Inner Loop Header: Depth=1
	ldrb	w21, [x24]
	ldrb	w8, [x20, #8]
	ldrb	w1, [x20, #9]
	cmp	w21, w8
	b.eq	.LBB42_9
// %bb.8:                               //   in Loop: Header=BB42_7 Depth=1
	cmp	w21, w1
	b.ne	.LBB42_12
.LBB42_9:                               //   in Loop: Header=BB42_7 Depth=1
	ldr	x8, [sp, #40]
	strb	w1, [sp, #8]
	ldur	x8, [x8, #-24]
	ldr	x8, [x25, x8]
	cbz	x8, .LBB42_11
// %bb.10:                              //   in Loop: Header=BB42_7 Depth=1
.Ltmp1001:
	add	x0, sp, #40
	add	x1, sp, #8
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp1002:
	b	.LBB42_12
.LBB42_11:                              //   in Loop: Header=BB42_7 Depth=1
.Ltmp1003:
	add	x0, sp, #40
	bl	_ZNSo3putEc
.Ltmp1004:
.LBB42_12:                              //   in Loop: Header=BB42_7 Depth=1
	ldr	x8, [sp, #40]
	strb	w21, [sp, #8]
	ldur	x8, [x8, #-24]
	ldr	x8, [x25, x8]
	cbz	x8, .LBB42_5
// %bb.13:                              //   in Loop: Header=BB42_7 Depth=1
.Ltmp1005:
	add	x0, sp, #40
	add	x1, sp, #8
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp1006:
	b	.LBB42_6
.LBB42_14:
	ldrb	w1, [x20, #8]
	ldr	x8, [sp, #40]
	strb	w1, [sp, #8]
	ldur	x8, [x8, #-24]
	add	x8, x22, x8
	ldr	x8, [x8, #16]
	cbz	x8, .LBB42_16
// %bb.15:
.Ltmp1010:
	add	x0, sp, #40
	add	x1, sp, #8
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp1011:
	b	.LBB42_17
.LBB42_16:
.Ltmp1012:
	add	x0, sp, #40
	bl	_ZNSo3putEc
.Ltmp1013:
.LBB42_17:
	ldr	x9, [sp, #88]
	ldr	x10, [sp, #72]
	add	x8, sp, #8
	add	x20, x8, #16
	strb	wzr, [sp, #24]
	cmp	x9, x10
	stp	x20, xzr, [sp, #8]
	csel	x8, x9, x10, hi
	cbz	x9, .LBB42_20
// %bb.18:
	cbz	x8, .LBB42_20
// %bb.19:
	ldr	x3, [sp, #80]
	sub	x4, x8, x3
.Ltmp1015:
	add	x0, sp, #8
	mov	x1, xzr
	mov	x2, xzr
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm
.Ltmp1016:
	b	.LBB42_21
.LBB42_20:
	add	x8, sp, #40
.Ltmp1017:
	add	x0, sp, #8
	add	x1, x8, #80
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
.Ltmp1018:
.LBB42_21:
	ldp	x1, x2, [sp, #8]
.Ltmp1020:
	mov	x0, x19
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp1021:
// %bb.22:
	mov	x19, x0
	ldr	x0, [sp, #8]
	cmp	x0, x20
	b.eq	.LBB42_24
// %bb.23:
	bl	_ZdlPv
.LBB42_24:
	adrp	x8, _ZTTNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE
	add	x8, x8, :lo12:_ZTTNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE
	add	x20, sp, #40
	ldr	x9, [x8]
	ldr	x0, [sp, #120]
	ldr	x8, [x8, #24]
	add	x10, x20, #96
	str	x9, [sp, #40]
	cmp	x0, x10
	ldur	x9, [x9, #-24]
	str	x8, [x20, x9]
	adrp	x8, _ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE+16
	add	x8, x8, :lo12:_ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE+16
	str	x8, [sp, #48]
	b.eq	.LBB42_26
// %bb.25:
	bl	_ZdlPv
.LBB42_26:
	adrp	x8, _ZTVSt15basic_streambufIcSt11char_traitsIcEE+16
	add	x8, x8, :lo12:_ZTVSt15basic_streambufIcSt11char_traitsIcEE+16
	add	x0, x20, #64
	str	x8, [sp, #48]
	bl	_ZNSt6localeD1Ev
	add	x0, x20, #112
	bl	_ZNSt8ios_baseD2Ev
	mov	x0, x19
	.cfi_def_cfa wsp, 496
	ldp	x20, x19, [sp, #480]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #464]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #448]            // 16-byte Folded Reload
	ldp	x28, x25, [sp, #432]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #416]            // 16-byte Folded Reload
	add	sp, sp, #496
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
.LBB42_27:
	.cfi_restore_state
.Ltmp1022:
	b	.LBB42_29
.LBB42_28:
.Ltmp1019:
.LBB42_29:
	ldr	x8, [sp, #8]
	mov	x19, x0
	cmp	x8, x20
	b.eq	.LBB42_34
// %bb.30:
	mov	x0, x8
	bl	_ZdlPv
	b	.LBB42_34
.LBB42_31:
.Ltmp1014:
	b	.LBB42_33
.LBB42_32:
.Ltmp1009:
.LBB42_33:
	mov	x19, x0
.LBB42_34:
	add	x0, sp, #40
	bl	_ZNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEED1Ev
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end42:
	.size	_ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE, .Lfunc_end42-_ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE,"aG",@progbits,_ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE,comdat
	.p2align	2, 0x0
GCC_except_table42:
.Lexception24:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end24-.Lcst_begin24
.Lcst_begin24:
	.uleb128 .Lfunc_begin24-.Lfunc_begin24  // >> Call Site 1 <<
	.uleb128 .Ltmp997-.Lfunc_begin24        //   Call between .Lfunc_begin24 and .Ltmp997
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp997-.Lfunc_begin24        // >> Call Site 2 <<
	.uleb128 .Ltmp1000-.Ltmp997             //   Call between .Ltmp997 and .Ltmp1000
	.uleb128 .Ltmp1014-.Lfunc_begin24       //     jumps to .Ltmp1014
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp1007-.Lfunc_begin24       // >> Call Site 3 <<
	.uleb128 .Ltmp1006-.Ltmp1007            //   Call between .Ltmp1007 and .Ltmp1006
	.uleb128 .Ltmp1009-.Lfunc_begin24       //     jumps to .Ltmp1009
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp1010-.Lfunc_begin24       // >> Call Site 4 <<
	.uleb128 .Ltmp1013-.Ltmp1010            //   Call between .Ltmp1010 and .Ltmp1013
	.uleb128 .Ltmp1014-.Lfunc_begin24       //     jumps to .Ltmp1014
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp1015-.Lfunc_begin24       // >> Call Site 5 <<
	.uleb128 .Ltmp1018-.Ltmp1015            //   Call between .Ltmp1015 and .Ltmp1018
	.uleb128 .Ltmp1019-.Lfunc_begin24       //     jumps to .Ltmp1019
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp1020-.Lfunc_begin24       // >> Call Site 6 <<
	.uleb128 .Ltmp1021-.Ltmp1020            //   Call between .Ltmp1020 and .Ltmp1021
	.uleb128 .Ltmp1022-.Lfunc_begin24       //     jumps to .Ltmp1022
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp1021-.Lfunc_begin24       // >> Call Site 7 <<
	.uleb128 .Lfunc_end42-.Ltmp1021         //   Call between .Ltmp1021 and .Lfunc_end42
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end24:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_ // -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
	.p2align	2
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_,@function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_: // @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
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
	cmp	x0, x1
	b.eq	.LBB43_12
// %bb.1:
	ldr	x21, [x0]
	mov	x22, x0
	ldr	x20, [x1, #8]
	ldr	x8, [x22, #16]!
	mov	w9, #15                         // =0xf
	cmp	x21, x22
	mov	x19, x0
	csel	x8, x9, x8, eq
	cmp	x20, x8
	b.ls	.LBB43_7
// %bb.2:
	tbnz	x20, #63, .LBB43_14
// %bb.3:
	lsl	x8, x8, #1
	mov	x9, #9223372036854775807        // =0x7fffffffffffffff
	cmp	x8, x9
	csel	x9, x8, x9, lo
	cmp	x20, x8
	csel	x23, x9, x20, lo
	adds	x0, x23, #1
	b.mi	.LBB43_13
// %bb.4:
	mov	x24, x1
	bl	_Znwm
	cmp	x21, x22
	b.eq	.LBB43_6
// %bb.5:
	mov	x22, x0
	mov	x0, x21
	bl	_ZdlPv
	mov	x0, x22
.LBB43_6:
	str	x0, [x19]
	mov	x1, x24
	str	x23, [x19, #16]
	b	.LBB43_8
.LBB43_7:
	mov	x0, x21
	cbz	x20, .LBB43_11
.LBB43_8:
	ldr	x1, [x1]
	cmp	x20, #1
	b.ne	.LBB43_10
// %bb.9:
	ldrb	w8, [x1]
	strb	w8, [x0]
	b	.LBB43_11
.LBB43_10:
	mov	x2, x20
	bl	memcpy
.LBB43_11:
	ldr	x8, [x19]
	str	x20, [x19, #8]
	strb	wzr, [x8, x20]
.LBB43_12:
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
.LBB43_13:
	.cfi_restore_state
	bl	_ZSt17__throw_bad_allocv
.LBB43_14:
	adrp	x0, .L.str.52
	add	x0, x0, :lo12:.L.str.52
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end43:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_, .Lfunc_end43-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"lasm_folders"
	.size	.L.str, 13

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"a/b/../c/d"
	.size	.L.str.1, 11

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"\n"
	.size	.L.str.2, 2

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"x/../y"
	.size	.L.str.3, 7

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"one.txt"
	.size	.L.str.4, 8

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"hello"
	.size	.L.str.5, 6

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"a/two.txt"
	.size	.L.str.6, 10

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"twotwo"
	.size	.L.str.7, 7

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"a/c/three"
	.size	.L.str.8, 10

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"link"
	.size	.L.str.10, 5

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"a"
	.size	.L.str.11, 2

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"way"
	.size	.L.str.12, 4

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"nowhere"
	.size	.L.str.13, 8

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"broken"
	.size	.L.str.14, 7

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"a/same"
	.size	.L.str.15, 7

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"."
	.size	.L.str.16, 2

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"-- following"
	.size	.L.str.17, 13

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"%d %d %d %d\n"
	.size	.L.str.18, 13

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"%ju %ju %d %d %d\n"
	.size	.L.str.19, 18

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"way/two.txt"
	.size	.L.str.20, 12

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"a/c/d"
	.size	.L.str.21, 6

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"way/."
	.size	.L.str.22, 6

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"none"
	.size	.L.str.23, 5

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"way/c/../same"
	.size	.L.str.24, 14

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"way/c/../new/./x"
	.size	.L.str.25, 17

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	"a/c"
	.size	.L.str.26, 4

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"size of a folder"
	.size	.L.str.27, 17

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"size of nothing"
	.size	.L.str.28, 16

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"one.txt/x"
	.size	.L.str.29, 10

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"folder in a file"
	.size	.L.str.30, 17

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	"remove full"
	.size	.L.str.31, 12

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	"open nothing"
	.size	.L.str.32, 13

	.type	.L.str.33,@object               // @.str.33
.L.str.33:
	.asciz	"read no link"
	.size	.L.str.33, 13

	.type	.L.str.34,@object               // @.str.34
.L.str.34:
	.asciz	"copy.txt"
	.size	.L.str.34, 9

	.type	.L.str.35,@object               // @.str.35
.L.str.35:
	.asciz	"flat"
	.size	.L.str.35, 5

	.type	.L.str.36,@object               // @.str.36
.L.str.36:
	.asciz	"deep"
	.size	.L.str.36, 5

	.type	.L.str.37,@object               // @.str.37
.L.str.37:
	.asciz	"deep/link"
	.size	.L.str.37, 10

	.type	.L.str.38,@object               // @.str.38
.L.str.38:
	.asciz	"deep/c"
	.size	.L.str.38, 7

	.type	.L.str.39,@object               // @.str.39
.L.str.39:
	.asciz	"-- flat"
	.size	.L.str.39, 8

	.type	.L.str.40,@object               // @.str.40
.L.str.40:
	.asciz	"-- deep"
	.size	.L.str.40, 8

	.type	.L.str.41,@object               // @.str.41
.L.str.41:
	.asciz	"flat/moved"
	.size	.L.str.41, 11

	.type	.L.str.42,@object               // @.str.42
.L.str.42:
	.asciz	"%zu %s %s\n"
	.size	.L.str.42, 11

	.type	.L.str.43,@object               // @.str.43
.L.str.43:
	.asciz	"flat/same"
	.size	.L.str.43, 10

	.type	.L.str.44,@object               // @.str.44
.L.str.44:
	.asciz	"%o\n"
	.size	.L.str.44, 4

	.type	.L.str.45,@object               // @.str.45
.L.str.45:
	.asciz	"d"
	.size	.L.str.45, 2

	.type	.L.str.46,@object               // @.str.46
.L.str.46:
	.asciz	"b"
	.size	.L.str.46, 2

	.type	.L.str.47,@object               // @.str.47
.L.str.47:
	.asciz	" "
	.size	.L.str.47, 2

	.type	.L.str.48,@object               // @.str.48
.L.str.48:
	.asciz	"/"
	.size	.L.str.48, 2

	.type	.L.str.49,@object               // @.str.49
.L.str.49:
	.asciz	"a//b/../c.tar.gz"
	.size	.L.str.49, 17

	.type	.L.str.50,@object               // @.str.50
.L.str.50:
	.asciz	"/x/y"
	.size	.L.str.50, 5

	.type	.L.str.51,@object               // @.str.51
.L.str.51:
	.asciz	"/x/z/w"
	.size	.L.str.51, 7

	.type	.L.str.52,@object               // @.str.52
.L.str.52:
	.asciz	"basic_string::_M_create"
	.size	.L.str.52, 24

	.type	.L.str.53,@object               // @.str.53
.L.str.53:
	.asciz	"basic_string: construction from null is not valid"
	.size	.L.str.53, 50

	.type	.L.str.54,@object               // @.str.54
.L.str.54:
	.asciz	" link"
	.size	.L.str.54, 6

	.type	.L.str.55,@object               // @.str.55
.L.str.55:
	.asciz	" folder"
	.size	.L.str.55, 8

	.type	.L.str.56,@object               // @.str.56
.L.str.56:
	.asciz	" file "
	.size	.L.str.56, 7

	.type	.L.str.58,@object               // @.str.58
.L.str.58:
	.asciz	"basic_string::_M_replace"
	.size	.L.str.58, 25

	.type	.L.str.60,@object               // @.str.60
.L.str.60:
	.asciz	"basic_string::append"
	.size	.L.str.60, 21

	.type	.L__const._ZNSt8__detail18__to_chars_10_implImEEvPcjT_.__digits,@object // @__const._ZNSt8__detail18__to_chars_10_implImEEvPcjT_.__digits
.L__const._ZNSt8__detail18__to_chars_10_implImEEvPcjT_.__digits:
	.asciz	"00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899"
	.size	.L__const._ZNSt8__detail18__to_chars_10_implImEEvPcjT_.__digits, 201

	.type	.L.str.61,@object               // @.str.61
.L.str.61:
	.asciz	"vector::_M_realloc_insert"
	.size	.L.str.61, 26

	.type	.L.str.62,@object               // @.str.62
.L.str.62:
	.asciz	"%s: %d %s\n"
	.size	.L.str.62, 11

	.type	.L.str.63,@object               // @.str.63
.L.str.63:
	.asciz	"ok"
	.size	.L.str.63, 3

	.type	.L.str.64,@object               // @.str.64
.L.str.64:
	.asciz	"nothing thrown"
	.size	.L.str.64, 15

	.type	.L.str.65,@object               // @.str.65
.L.str.65:
	.asciz	"%s | %s | %s | %d\n"
	.size	.L.str.65, 19

	.type	.L.str.66,@object               // @.str.66
.L.str.66:
	.asciz	"other"
	.size	.L.str.66, 6

	.type	.L.str.67,@object               // @.str.67
.L.str.67:
	.asciz	"no/where"
	.size	.L.str.67, 9

	.section	".linker-options","e",@llvm_linker_options
	.data
	.p2align	3, 0x0
.L_ZTINSt10filesystem7__cxx1116filesystem_errorE.DW.stub:
	.xword	_ZTINSt10filesystem7__cxx1116filesystem_errorE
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
	.addrsig_sym _ZSt4cout
	.addrsig_sym _ZTINSt10filesystem7__cxx1116filesystem_errorE

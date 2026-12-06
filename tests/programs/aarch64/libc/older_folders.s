	.text
	.file	"older_folders.cpp"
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
	sub	sp, sp, #704
	adrp	x1, .L.str
	add	x1, x1, :lo12:.L.str
	sub	x0, x29, #24
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE
.Ltmp0:
	sub	x0, x29, #24
	bl	_ZNSt10filesystem10remove_allERKNS_4pathE
.Ltmp1:
// %bb.1:
.Ltmp3:
	adrp	x1, .L.str.1
	add	x1, x1, :lo12:.L.str.1
	sub	x0, x29, #56
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE
.Ltmp4:
// %bb.2:
.Ltmp6:
	sub	x8, x29, #40
	sub	x0, x29, #24
	sub	x1, x29, #56
	bl	_ZNSt10filesystemdvERKNS_4pathES2_
.Ltmp7:
// %bb.3:
.Ltmp9:
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	sub	x0, x29, #72
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE
.Ltmp10:
// %bb.4:
.Ltmp12:
	add	x8, sp, #112
	sub	x0, x29, #40
	sub	x1, x29, #72
	bl	_ZNSt10filesystemdvERKNS_4pathES2_
.Ltmp13:
// %bb.5:
.Ltmp15:
	add	x0, sp, #112
	add	x19, sp, #112
	bl	_ZNSt10filesystem18create_directoriesERKNS_4pathE
.Ltmp16:
// %bb.6:
	ldr	x1, [sp, #120]
	cbz	x1, .LBB0_8
// %bb.7:
	add	x0, x19, #8
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_8:
	ldr	x8, [sp, #112]
	adrp	x24, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x24, x24, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	adrp	x23, __libc_single_threaded
	str	xzr, [sp, #120]
	sub	x19, x8, #24
	cmp	x19, x24
	b.ne	.LBB0_134
.LBB0_9:
	ldur	x1, [x29, #-64]
	cbz	x1, .LBB0_11
// %bb.10:
	sub	x8, x29, #72
	add	x0, x8, #8
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_11:
	ldur	x8, [x29, #-72]
	stur	xzr, [x29, #-64]
	sub	x19, x8, #24
	cmp	x19, x24
	b.ne	.LBB0_136
.LBB0_12:
	ldur	x1, [x29, #-32]
	cbz	x1, .LBB0_14
// %bb.13:
	sub	x8, x29, #40
	add	x0, x8, #8
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_14:
	ldur	x8, [x29, #-40]
	stur	xzr, [x29, #-32]
	sub	x19, x8, #24
	cmp	x19, x24
	b.ne	.LBB0_138
.LBB0_15:
	ldur	x1, [x29, #-48]
	cbz	x1, .LBB0_17
// %bb.16:
	sub	x8, x29, #56
	add	x0, x8, #8
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_17:
	ldur	x8, [x29, #-56]
	stur	xzr, [x29, #-48]
	sub	x19, x8, #24
	cmp	x19, x24
	b.ne	.LBB0_140
.LBB0_18:
.Ltmp18:
	adrp	x1, .L.str.1
	add	x1, x1, :lo12:.L.str.1
	sub	x0, x29, #72
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE
.Ltmp19:
// %bb.19:
.Ltmp21:
	sub	x8, x29, #56
	sub	x0, x29, #24
	sub	x1, x29, #72
	bl	_ZNSt10filesystemdvERKNS_4pathES2_
.Ltmp22:
// %bb.20:
.Ltmp24:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	add	x0, sp, #96
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE
.Ltmp25:
// %bb.21:
.Ltmp27:
	sub	x8, x29, #40
	sub	x0, x29, #56
	add	x1, sp, #96
	bl	_ZNSt10filesystemdvERKNS_4pathES2_
.Ltmp28:
// %bb.22:
	ldur	x1, [x29, #-40]
.Ltmp30:
	add	x0, sp, #112
	mov	w2, #16                         // =0x10
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEEC1EPKcSt13_Ios_Openmode
.Ltmp31:
// %bb.23:
.Ltmp33:
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	add	x0, sp, #112
	mov	w2, #4                          // =0x4
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp34:
// %bb.24:
	add	x0, sp, #112
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	ldur	x1, [x29, #-32]
	cbz	x1, .LBB0_26
// %bb.25:
	sub	x8, x29, #40
	add	x0, x8, #8
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_26:
	ldur	x8, [x29, #-40]
	stur	xzr, [x29, #-32]
	sub	x19, x8, #24
	cmp	x19, x24
	b.ne	.LBB0_142
.LBB0_27:
	ldr	x1, [sp, #104]
	cbz	x1, .LBB0_29
// %bb.28:
	add	x8, sp, #96
	add	x0, x8, #8
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_29:
	ldr	x8, [sp, #96]
	str	xzr, [sp, #104]
	sub	x19, x8, #24
	cmp	x19, x24
	b.ne	.LBB0_144
.LBB0_30:
	ldur	x1, [x29, #-48]
	cbz	x1, .LBB0_32
// %bb.31:
	sub	x8, x29, #56
	add	x0, x8, #8
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_32:
	ldur	x8, [x29, #-56]
	stur	xzr, [x29, #-48]
	sub	x19, x8, #24
	cmp	x19, x24
	b.ne	.LBB0_146
.LBB0_33:
	ldur	x1, [x29, #-64]
	cbz	x1, .LBB0_35
// %bb.34:
	sub	x8, x29, #72
	add	x0, x8, #8
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_35:
	ldur	x8, [x29, #-72]
	stur	xzr, [x29, #-64]
	sub	x19, x8, #24
	cmp	x19, x24
	b.ne	.LBB0_148
.LBB0_36:
	add	x8, sp, #112
	str	wzr, [sp, #120]
	add	x25, x8, #8
	stp	xzr, x25, [sp, #128]
	stp	x25, xzr, [sp, #144]
.Ltmp36:
	sub	x0, x29, #40
	sub	x1, x29, #24
	mov	w2, wzr
	mov	x3, xzr
	bl	_ZNSt10filesystem28recursive_directory_iteratorC2ERKNS_4pathENS_17directory_optionsEPSt10error_code
.Ltmp37:
// %bb.37:
	ldp	x8, x9, [x29, #-40]
	stp	x8, x9, [sp, #80]
	cbz	x9, .LBB0_41
// %bb.38:
	ldrb	w10, [x23, :lo12:__libc_single_threaded]
	cbz	w10, .LBB0_40
// %bb.39:
	ldr	w10, [x9, #8]
	add	w10, w10, #1
	str	w10, [x9, #8]
	b	.LBB0_41
.LBB0_40:
	add	x1, x9, #8
	mov	w0, #1                          // =0x1
	bl	__aarch64_ldadd4_acq_rel
	ldp	x8, x9, [sp, #80]
.LBB0_41:
	add	x0, sp, #80
	stp	x8, x9, [x29, #-56]
	stp	xzr, xzr, [sp, #80]
	bl	_ZNSt10filesystem28recursive_directory_iteratorD1Ev
	ldp	x9, x8, [x29, #-40]
	stp	x9, x8, [sp, #64]
	cbz	x8, .LBB0_45
// %bb.42:
	ldrb	w9, [x23, :lo12:__libc_single_threaded]
	cbz	w9, .LBB0_44
// %bb.43:
	ldr	w9, [x8, #8]
	add	w9, w9, #1
	str	w9, [x8, #8]
	b	.LBB0_45
.LBB0_44:
	add	x1, x8, #8
	mov	w0, #1                          // =0x1
	bl	__aarch64_ldadd4_acq_rel
.LBB0_45:
	add	x0, sp, #64
	stp	xzr, xzr, [x29, #-72]
	bl	_ZNSt10filesystem28recursive_directory_iteratorD1Ev
	mov	x26, #-6                        // =0xfffffffffffffffa
	mov	x27, #-7                        // =0xfffffffffffffff9
	movk	x26, #16383, lsl #48
	movk	x27, #16383, lsl #48
.LBB0_46:                               // =>This Inner Loop Header: Depth=1
	ldur	x8, [x29, #-64]
	ldur	x9, [x29, #-48]
	cmp	x9, x8
	b.eq	.LBB0_65
// %bb.47:                              //   in Loop: Header=BB0_46 Depth=1
	sub	x0, x29, #56
	bl	_ZNKSt10filesystem28recursive_directory_iteratordeEv
	ldr	x20, [x0]
	ldur	x19, [x20, #-24]
	cbz	x19, .LBB0_54
// %bb.48:                              //   in Loop: Header=BB0_46 Depth=1
	cmp	x19, x26
	b.hs	.LBB0_229
// %bb.49:                              //   in Loop: Header=BB0_46 Depth=1
	cmp	x19, #4040
	mov	x21, x19
	b.lo	.LBB0_51
// %bb.50:                              //   in Loop: Header=BB0_46 Depth=1
	add	w8, w19, #57
	and	x8, x8, #0xfff
	sub	x8, x19, x8
	add	x8, x8, #1, lsl #12             // =4096
	cmp	x8, x27
	csel	x21, x8, x27, lo
.LBB0_51:                               //   in Loop: Header=BB0_46 Depth=1
.Ltmp39:
	add	x0, x21, #25
	bl	_Znwm
.Ltmp40:
// %bb.52:                              //   in Loop: Header=BB0_46 Depth=1
	mov	x22, x0
	str	x21, [x0, #8]
	cmp	x19, #1
	add	x21, x0, #24
	str	wzr, [x0, #16]
	b.ne	.LBB0_55
// %bb.53:                              //   in Loop: Header=BB0_46 Depth=1
	ldrb	w8, [x20]
	strb	w8, [x21]
	cmp	x22, x24
	b.eq	.LBB0_56
	b	.LBB0_61
.LBB0_54:                               //   in Loop: Header=BB0_46 Depth=1
	add	x21, x24, #24
	b	.LBB0_56
.LBB0_55:                               //   in Loop: Header=BB0_46 Depth=1
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	bl	memcpy
	cmp	x22, x24
	b.ne	.LBB0_61
.LBB0_56:                               //   in Loop: Header=BB0_46 Depth=1
	str	x21, [sp, #96]
.Ltmp45:
	add	x0, sp, #112
	add	x1, sp, #96
	bl	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_
.Ltmp46:
// %bb.57:                              //   in Loop: Header=BB0_46 Depth=1
	ldr	x8, [sp, #96]
	sub	x19, x8, #24
	cmp	x19, x24
	b.ne	.LBB0_59
.LBB0_58:                               //   in Loop: Header=BB0_46 Depth=1
.Ltmp48:
	sub	x0, x29, #56
	bl	_ZNSt10filesystem28recursive_directory_iteratorppEv
.Ltmp49:
	b	.LBB0_46
.LBB0_59:                               //   in Loop: Header=BB0_46 Depth=1
	ldrb	w9, [x23, :lo12:__libc_single_threaded]
	cbz	w9, .LBB0_62
// %bb.60:                              //   in Loop: Header=BB0_46 Depth=1
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB0_63
.LBB0_61:                               //   in Loop: Header=BB0_46 Depth=1
	str	wzr, [x22, #16]
	str	x19, [x22]
	strb	wzr, [x21, x19]
	b	.LBB0_56
.LBB0_62:                               //   in Loop: Header=BB0_46 Depth=1
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB0_63:                               //   in Loop: Header=BB0_46 Depth=1
	cmp	w0, #0
	b.gt	.LBB0_58
// %bb.64:                              //   in Loop: Header=BB0_46 Depth=1
	mov	x0, x19
	bl	_ZdlPv
	b	.LBB0_58
.LBB0_65:
	sub	x0, x29, #72
	bl	_ZNSt10filesystem28recursive_directory_iteratorD1Ev
	sub	x0, x29, #56
	bl	_ZNSt10filesystem28recursive_directory_iteratorD1Ev
	sub	x0, x29, #40
	bl	_ZNSt10filesystem28recursive_directory_iteratorD1Ev
	ldr	x19, [sp, #136]
	cmp	x19, x25
	b.eq	.LBB0_72
// %bb.66:
	adrp	x20, _ZSt4cout
	add	x20, x20, :lo12:_ZSt4cout
	mov	w21, #32                        // =0x20
	b	.LBB0_69
.LBB0_67:                               //   in Loop: Header=BB0_69 Depth=1
.Ltmp55:
	mov	w1, #32                         // =0x20
	bl	_ZNSo3putEc
.Ltmp56:
.LBB0_68:                               //   in Loop: Header=BB0_69 Depth=1
	mov	x0, x19
	bl	_ZSt18_Rb_tree_incrementPKSt18_Rb_tree_node_base
	mov	x19, x0
	cmp	x0, x25
	b.eq	.LBB0_72
.LBB0_69:                               // =>This Inner Loop Header: Depth=1
	ldr	x1, [x19, #32]
	ldur	x2, [x1, #-24]
.Ltmp51:
	mov	x0, x20
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp52:
// %bb.70:                              //   in Loop: Header=BB0_69 Depth=1
	sturb	w21, [x29, #-40]
	ldr	x8, [x0]
	ldur	x8, [x8, #-24]
	add	x8, x0, x8
	ldr	x8, [x8, #16]
	cbz	x8, .LBB0_67
// %bb.71:                              //   in Loop: Header=BB0_69 Depth=1
.Ltmp53:
	sub	x1, x29, #40
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp54:
	b	.LBB0_68
.LBB0_72:
.Ltmp58:
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	sub	x0, x29, #72
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE
.Ltmp59:
// %bb.73:
.Ltmp61:
	sub	x8, x29, #56
	sub	x0, x29, #24
	sub	x1, x29, #72
	bl	_ZNSt10filesystemdvERKNS_4pathES2_
.Ltmp62:
// %bb.74:
.Ltmp64:
	sub	x8, x29, #40
	sub	x0, x29, #56
	bl	_ZNKSt10filesystem4path16lexically_normalEv
.Ltmp65:
// %bb.75:
.Ltmp67:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	sub	x1, x29, #40
	bl	_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE
.Ltmp68:
// %bb.76:
.Ltmp70:
	mov	x19, x0
	adrp	x1, .L.str.6
	add	x1, x1, :lo12:.L.str.6
	add	x0, sp, #48
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE
.Ltmp71:
// %bb.77:
.Ltmp73:
	add	x8, sp, #96
	sub	x0, x29, #24
	add	x1, sp, #48
	bl	_ZNSt10filesystemdvERKNS_4pathES2_
.Ltmp74:
// %bb.78:
.Ltmp76:
	add	x0, sp, #96
	bl	_ZNSt10filesystem9file_sizeERKNS_4pathE
	mov	x1, x0
.Ltmp77:
// %bb.79:
.Ltmp78:
	mov	x0, x19
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp79:
// %bb.80:
	mov	w8, #32                         // =0x20
	mov	x19, x0
	strb	w8, [sp, #32]
	ldr	x8, [x0]
	ldur	x8, [x8, #-24]
	add	x8, x0, x8
	ldr	x8, [x8, #16]
	cbz	x8, .LBB0_83
// %bb.81:
.Ltmp80:
	add	x1, sp, #32
	mov	x0, x19
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp81:
// %bb.82:
	mov	x19, x0
	b	.LBB0_84
.LBB0_83:
.Ltmp82:
	mov	x0, x19
	mov	w1, #32                         // =0x20
	bl	_ZNSo3putEc
.Ltmp83:
.LBB0_84:
.Ltmp85:
	adrp	x1, .L.str.6
	add	x1, x1, :lo12:.L.str.6
	mov	x0, sp
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE
.Ltmp86:
// %bb.85:
.Ltmp88:
	add	x8, sp, #16
	sub	x0, x29, #24
	mov	x1, sp
	bl	_ZNSt10filesystemdvERKNS_4pathES2_
.Ltmp89:
// %bb.86:
.Ltmp91:
	add	x8, sp, #32
	add	x0, sp, #16
	bl	_ZNKSt10filesystem4path9extensionEv
.Ltmp92:
// %bb.87:
.Ltmp94:
	add	x1, sp, #32
	mov	x0, x19
	bl	_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE
.Ltmp95:
// %bb.88:
	ldr	x8, [x0]
	mov	w9, #10                         // =0xa
	sturb	w9, [x29, #-4]
	ldur	x8, [x8, #-24]
	add	x8, x0, x8
	ldr	x8, [x8, #16]
	cbz	x8, .LBB0_90
// %bb.89:
.Ltmp96:
	sub	x1, x29, #4
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp97:
	b	.LBB0_91
.LBB0_90:
.Ltmp98:
	mov	w1, #10                         // =0xa
	bl	_ZNSo3putEc
.Ltmp99:
.LBB0_91:
	ldr	x1, [sp, #40]
	cbz	x1, .LBB0_93
// %bb.92:
	add	x8, sp, #32
	add	x0, x8, #8
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_93:
	ldr	x8, [sp, #32]
	str	xzr, [sp, #40]
	sub	x19, x8, #24
	cmp	x19, x24
	b.ne	.LBB0_150
.LBB0_94:
	ldr	x1, [sp, #24]
	cbz	x1, .LBB0_96
// %bb.95:
	add	x8, sp, #16
	add	x0, x8, #8
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_96:
	ldr	x8, [sp, #16]
	str	xzr, [sp, #24]
	sub	x19, x8, #24
	cmp	x19, x24
	b.ne	.LBB0_152
.LBB0_97:
	ldr	x1, [sp, #8]
	cbz	x1, .LBB0_99
// %bb.98:
	mov	x8, sp
	add	x0, x8, #8
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_99:
	ldr	x8, [sp]
	str	xzr, [sp, #8]
	sub	x19, x8, #24
	cmp	x19, x24
	b.ne	.LBB0_154
.LBB0_100:
	ldr	x1, [sp, #104]
	cbz	x1, .LBB0_102
// %bb.101:
	add	x8, sp, #96
	add	x0, x8, #8
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_102:
	ldr	x8, [sp, #96]
	str	xzr, [sp, #104]
	sub	x19, x8, #24
	cmp	x19, x24
	b.ne	.LBB0_156
.LBB0_103:
	ldr	x1, [sp, #56]
	cbz	x1, .LBB0_105
// %bb.104:
	add	x8, sp, #48
	add	x0, x8, #8
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_105:
	ldr	x8, [sp, #48]
	str	xzr, [sp, #56]
	sub	x19, x8, #24
	cmp	x19, x24
	b.ne	.LBB0_158
.LBB0_106:
	ldur	x1, [x29, #-32]
	cbz	x1, .LBB0_108
// %bb.107:
	sub	x8, x29, #40
	add	x0, x8, #8
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_108:
	ldur	x8, [x29, #-40]
	stur	xzr, [x29, #-32]
	sub	x19, x8, #24
	cmp	x19, x24
	b.ne	.LBB0_160
.LBB0_109:
	ldur	x1, [x29, #-48]
	cbz	x1, .LBB0_111
// %bb.110:
	sub	x8, x29, #56
	add	x0, x8, #8
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_111:
	ldur	x8, [x29, #-56]
	stur	xzr, [x29, #-48]
	sub	x19, x8, #24
	cmp	x19, x24
	b.ne	.LBB0_162
.LBB0_112:
	ldur	x1, [x29, #-64]
	cbz	x1, .LBB0_114
// %bb.113:
	sub	x8, x29, #72
	add	x0, x8, #8
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_114:
	ldur	x8, [x29, #-72]
	stur	xzr, [x29, #-64]
	sub	x19, x8, #24
	cmp	x19, x24
	b.ne	.LBB0_164
.LBB0_115:
.Ltmp101:
	adrp	x1, .L.str.7
	add	x1, x1, :lo12:.L.str.7
	sub	x0, x29, #56
	mov	w2, #2                          // =0x2
	bl	_ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE
.Ltmp102:
// %bb.116:
.Ltmp104:
	sub	x8, x29, #40
	sub	x0, x29, #24
	sub	x1, x29, #56
	bl	_ZNSt10filesystemdvERKNS_4pathES2_
.Ltmp105:
// %bb.117:
.Ltmp107:
	sub	x0, x29, #40
	sub	x19, x29, #40
	bl	_ZNSt10filesystem9file_sizeERKNS_4pathE
.Ltmp108:
// %bb.118:
	ldur	x1, [x29, #-32]
	cbz	x1, .LBB0_120
// %bb.119:
	add	x0, x19, #8
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_120:
	ldur	x8, [x29, #-40]
	stur	xzr, [x29, #-32]
	sub	x19, x8, #24
	cmp	x19, x24
	b.ne	.LBB0_166
.LBB0_121:
	ldur	x1, [x29, #-48]
	cbz	x1, .LBB0_123
// %bb.122:
	sub	x8, x29, #56
	add	x0, x8, #8
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_123:
	ldur	x8, [x29, #-56]
	stur	xzr, [x29, #-48]
	sub	x19, x8, #24
	cmp	x19, x24
	b.ne	.LBB0_168
.LBB0_124:
.Ltmp123:
	sub	x0, x29, #24
	bl	_ZNSt10filesystem10remove_allERKNS_4pathE
	mov	x1, x0
.Ltmp124:
// %bb.125:
.Ltmp125:
	adrp	x0, _ZSt4cout
	add	x0, x0, :lo12:_ZSt4cout
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp126:
// %bb.126:
	mov	w8, #10                         // =0xa
	sturb	w8, [x29, #-40]
	ldr	x8, [x0]
	ldur	x8, [x8, #-24]
	add	x8, x0, x8
	ldr	x8, [x8, #16]
	cbz	x8, .LBB0_128
// %bb.127:
.Ltmp127:
	sub	x1, x29, #40
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp128:
	b	.LBB0_129
.LBB0_128:
.Ltmp129:
	mov	w1, #10                         // =0xa
	bl	_ZNSo3putEc
.Ltmp130:
.LBB0_129:
	ldr	x1, [sp, #128]
.Ltmp132:
	add	x0, sp, #112
	bl	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE
.Ltmp133:
// %bb.130:
	ldur	x1, [x29, #-16]
	cbz	x1, .LBB0_132
// %bb.131:
	sub	x8, x29, #24
	add	x0, x8, #8
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_132:
	ldur	x8, [x29, #-24]
	stur	xzr, [x29, #-16]
	sub	x19, x8, #24
	cmp	x19, x24
	b.ne	.LBB0_170
.LBB0_133:
	mov	w0, wzr
	add	sp, sp, #704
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
.LBB0_134:
	.cfi_restore_state
	ldrb	w9, [x23, :lo12:__libc_single_threaded]
	cbz	w9, .LBB0_172
// %bb.135:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB0_173
.LBB0_136:
	ldrb	w9, [x23, :lo12:__libc_single_threaded]
	cbz	w9, .LBB0_175
// %bb.137:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB0_176
.LBB0_138:
	ldrb	w9, [x23, :lo12:__libc_single_threaded]
	cbz	w9, .LBB0_178
// %bb.139:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB0_179
.LBB0_140:
	ldrb	w9, [x23, :lo12:__libc_single_threaded]
	cbz	w9, .LBB0_181
// %bb.141:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB0_182
.LBB0_142:
	ldrb	w9, [x23, :lo12:__libc_single_threaded]
	cbz	w9, .LBB0_184
// %bb.143:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB0_185
.LBB0_144:
	ldrb	w9, [x23, :lo12:__libc_single_threaded]
	cbz	w9, .LBB0_187
// %bb.145:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB0_188
.LBB0_146:
	ldrb	w9, [x23, :lo12:__libc_single_threaded]
	cbz	w9, .LBB0_190
// %bb.147:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB0_191
.LBB0_148:
	ldrb	w9, [x23, :lo12:__libc_single_threaded]
	cbz	w9, .LBB0_193
// %bb.149:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB0_194
.LBB0_150:
	ldrb	w9, [x23, :lo12:__libc_single_threaded]
	cbz	w9, .LBB0_196
// %bb.151:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB0_197
.LBB0_152:
	ldrb	w9, [x23, :lo12:__libc_single_threaded]
	cbz	w9, .LBB0_199
// %bb.153:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB0_200
.LBB0_154:
	ldrb	w9, [x23, :lo12:__libc_single_threaded]
	cbz	w9, .LBB0_202
// %bb.155:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB0_203
.LBB0_156:
	ldrb	w9, [x23, :lo12:__libc_single_threaded]
	cbz	w9, .LBB0_205
// %bb.157:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB0_206
.LBB0_158:
	ldrb	w9, [x23, :lo12:__libc_single_threaded]
	cbz	w9, .LBB0_208
// %bb.159:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB0_209
.LBB0_160:
	ldrb	w9, [x23, :lo12:__libc_single_threaded]
	cbz	w9, .LBB0_211
// %bb.161:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB0_212
.LBB0_162:
	ldrb	w9, [x23, :lo12:__libc_single_threaded]
	cbz	w9, .LBB0_214
// %bb.163:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB0_215
.LBB0_164:
	ldrb	w9, [x23, :lo12:__libc_single_threaded]
	cbz	w9, .LBB0_217
// %bb.165:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB0_218
.LBB0_166:
	ldrb	w9, [x23, :lo12:__libc_single_threaded]
	cbz	w9, .LBB0_220
// %bb.167:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB0_221
.LBB0_168:
	ldrb	w9, [x23, :lo12:__libc_single_threaded]
	cbz	w9, .LBB0_223
// %bb.169:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB0_224
.LBB0_170:
	ldrb	w9, [x23, :lo12:__libc_single_threaded]
	cbz	w9, .LBB0_226
// %bb.171:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB0_227
.LBB0_172:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB0_173:
	cmp	w0, #0
	b.gt	.LBB0_9
// %bb.174:
	mov	x0, x19
	bl	_ZdlPv
	b	.LBB0_9
.LBB0_175:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB0_176:
	cmp	w0, #0
	b.gt	.LBB0_12
// %bb.177:
	mov	x0, x19
	bl	_ZdlPv
	b	.LBB0_12
.LBB0_178:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB0_179:
	cmp	w0, #0
	b.gt	.LBB0_15
// %bb.180:
	mov	x0, x19
	bl	_ZdlPv
	b	.LBB0_15
.LBB0_181:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB0_182:
	cmp	w0, #0
	b.gt	.LBB0_18
// %bb.183:
	mov	x0, x19
	bl	_ZdlPv
	b	.LBB0_18
.LBB0_184:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB0_185:
	cmp	w0, #0
	b.gt	.LBB0_27
// %bb.186:
	mov	x0, x19
	bl	_ZdlPv
	b	.LBB0_27
.LBB0_187:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB0_188:
	cmp	w0, #0
	b.gt	.LBB0_30
// %bb.189:
	mov	x0, x19
	bl	_ZdlPv
	b	.LBB0_30
.LBB0_190:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB0_191:
	cmp	w0, #0
	b.gt	.LBB0_33
// %bb.192:
	mov	x0, x19
	bl	_ZdlPv
	b	.LBB0_33
.LBB0_193:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB0_194:
	cmp	w0, #0
	b.gt	.LBB0_36
// %bb.195:
	mov	x0, x19
	bl	_ZdlPv
	b	.LBB0_36
.LBB0_196:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB0_197:
	cmp	w0, #0
	b.gt	.LBB0_94
// %bb.198:
	mov	x0, x19
	bl	_ZdlPv
	b	.LBB0_94
.LBB0_199:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB0_200:
	cmp	w0, #0
	b.gt	.LBB0_97
// %bb.201:
	mov	x0, x19
	bl	_ZdlPv
	b	.LBB0_97
.LBB0_202:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB0_203:
	cmp	w0, #0
	b.gt	.LBB0_100
// %bb.204:
	mov	x0, x19
	bl	_ZdlPv
	b	.LBB0_100
.LBB0_205:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB0_206:
	cmp	w0, #0
	b.gt	.LBB0_103
// %bb.207:
	mov	x0, x19
	bl	_ZdlPv
	b	.LBB0_103
.LBB0_208:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB0_209:
	cmp	w0, #0
	b.gt	.LBB0_106
// %bb.210:
	mov	x0, x19
	bl	_ZdlPv
	b	.LBB0_106
.LBB0_211:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB0_212:
	cmp	w0, #0
	b.gt	.LBB0_109
// %bb.213:
	mov	x0, x19
	bl	_ZdlPv
	b	.LBB0_109
.LBB0_214:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB0_215:
	cmp	w0, #0
	b.gt	.LBB0_112
// %bb.216:
	mov	x0, x19
	bl	_ZdlPv
	b	.LBB0_112
.LBB0_217:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB0_218:
	cmp	w0, #0
	b.gt	.LBB0_115
// %bb.219:
	mov	x0, x19
	bl	_ZdlPv
	b	.LBB0_115
.LBB0_220:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB0_221:
	cmp	w0, #0
	b.gt	.LBB0_121
// %bb.222:
	mov	x0, x19
	bl	_ZdlPv
	b	.LBB0_121
.LBB0_223:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB0_224:
	cmp	w0, #0
	b.gt	.LBB0_124
// %bb.225:
	mov	x0, x19
	bl	_ZdlPv
	b	.LBB0_124
.LBB0_226:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB0_227:
	cmp	w0, #0
	b.gt	.LBB0_133
// %bb.228:
	mov	x0, x19
	bl	_ZdlPv
	b	.LBB0_133
.LBB0_229:
.Ltmp42:
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	bl	_ZSt20__throw_length_errorPKc
.Ltmp43:
// %bb.230:
.LBB0_231:
.Ltmp134:
	bl	__clang_call_terminate
.LBB0_232:
.Ltmp109:
	mov	x19, x0
	sub	x0, x29, #40
	mov	x20, x1
	bl	_ZNSt10filesystem4pathD2Ev
	b	.LBB0_234
.LBB0_233:
.Ltmp106:
	mov	x20, x1
	mov	x19, x0
.LBB0_234:
	sub	x0, x29, #56
	bl	_ZNSt10filesystem4pathD2Ev
	b	.LBB0_236
.LBB0_235:
.Ltmp103:
	mov	x20, x1
	mov	x19, x0
.LBB0_236:
	cmp	w20, #1
	b.ne	.LBB0_292
// %bb.237:
	mov	x0, x19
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
// %bb.238:
	mov	x20, x0
	mov	x0, x19
	bl	_ZNKSt10filesystem16filesystem_error5path1Ev
	mov	x1, x0
.Ltmp112:
	mov	x0, x20
	bl	_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE
.Ltmp113:
// %bb.239:
.Ltmp114:
	mov	w1, #10                         // =0xa
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp115:
// %bb.240:
.Ltmp120:
	bl	__cxa_end_catch
.Ltmp121:
	b	.LBB0_124
.LBB0_241:
.Ltmp122:
	b	.LBB0_291
.LBB0_242:
.Ltmp116:
	mov	x19, x0
.Ltmp117:
	bl	__cxa_end_catch
.Ltmp118:
	b	.LBB0_292
.LBB0_243:
.Ltmp119:
	bl	__clang_call_terminate
.LBB0_244:
.Ltmp93:
	mov	x19, x0
	b	.LBB0_274
.LBB0_245:
.Ltmp90:
	mov	x19, x0
	b	.LBB0_275
.LBB0_246:
.Ltmp87:
	b	.LBB0_278
.LBB0_247:
.Ltmp75:
	mov	x19, x0
	b	.LBB0_280
.LBB0_248:
.Ltmp72:
	mov	x19, x0
	b	.LBB0_281
.LBB0_249:
.Ltmp69:
	mov	x19, x0
	b	.LBB0_281
.LBB0_250:
.Ltmp66:
	mov	x19, x0
	b	.LBB0_282
.LBB0_251:
.Ltmp63:
	mov	x19, x0
	b	.LBB0_283
.LBB0_252:
.Ltmp60:
	b	.LBB0_291
.LBB0_253:
.Ltmp38:
	b	.LBB0_291
.LBB0_254:
.Ltmp35:
	mov	x19, x0
	add	x0, sp, #112
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	b	.LBB0_256
.LBB0_255:
.Ltmp32:
	mov	x19, x0
.LBB0_256:
	sub	x0, x29, #40
	bl	_ZNSt10filesystem4pathD2Ev
	b	.LBB0_258
.LBB0_257:
.Ltmp29:
	mov	x19, x0
.LBB0_258:
	add	x0, sp, #96
	bl	_ZNSt10filesystem4pathD2Ev
	b	.LBB0_260
.LBB0_259:
.Ltmp26:
	mov	x19, x0
.LBB0_260:
	sub	x0, x29, #56
	bl	_ZNSt10filesystem4pathD2Ev
	b	.LBB0_262
.LBB0_261:
.Ltmp23:
	mov	x19, x0
.LBB0_262:
	sub	x0, x29, #72
	bl	_ZNSt10filesystem4pathD2Ev
	b	.LBB0_293
.LBB0_263:
.Ltmp20:
	mov	x19, x0
	b	.LBB0_293
.LBB0_264:
.Ltmp17:
	mov	x19, x0
	add	x0, sp, #112
	bl	_ZNSt10filesystem4pathD2Ev
	b	.LBB0_266
.LBB0_265:
.Ltmp14:
	mov	x19, x0
.LBB0_266:
	sub	x0, x29, #72
	bl	_ZNSt10filesystem4pathD2Ev
	b	.LBB0_268
.LBB0_267:
.Ltmp11:
	mov	x19, x0
.LBB0_268:
	sub	x0, x29, #40
	bl	_ZNSt10filesystem4pathD2Ev
	b	.LBB0_270
.LBB0_269:
.Ltmp8:
	mov	x19, x0
.LBB0_270:
	sub	x0, x29, #56
	bl	_ZNSt10filesystem4pathD2Ev
	b	.LBB0_293
.LBB0_271:
.Ltmp5:
	mov	x19, x0
	b	.LBB0_293
.LBB0_272:
.Ltmp2:
	mov	x19, x0
	b	.LBB0_293
.LBB0_273:
.Ltmp100:
	mov	x19, x0
	add	x0, sp, #32
	bl	_ZNSt10filesystem4pathD2Ev
.LBB0_274:
	add	x0, sp, #16
	bl	_ZNSt10filesystem4pathD2Ev
.LBB0_275:
	mov	x0, sp
	bl	_ZNSt10filesystem4pathD2Ev
	b	.LBB0_279
.LBB0_276:
.Ltmp131:
	b	.LBB0_291
.LBB0_277:
.Ltmp84:
.LBB0_278:
	mov	x19, x0
.LBB0_279:
	add	x0, sp, #96
	bl	_ZNSt10filesystem4pathD2Ev
.LBB0_280:
	add	x0, sp, #48
	bl	_ZNSt10filesystem4pathD2Ev
.LBB0_281:
	sub	x0, x29, #40
	bl	_ZNSt10filesystem4pathD2Ev
.LBB0_282:
	sub	x0, x29, #56
	bl	_ZNSt10filesystem4pathD2Ev
.LBB0_283:
	sub	x0, x29, #72
	bl	_ZNSt10filesystem4pathD2Ev
	b	.LBB0_292
.LBB0_284:
.Ltmp41:
	b	.LBB0_288
.LBB0_285:
.Ltmp44:
	b	.LBB0_288
.LBB0_286:
.Ltmp47:
	mov	x19, x0
	add	x0, sp, #96
	bl	_ZNSsD2Ev
	b	.LBB0_289
.LBB0_287:
.Ltmp50:
.LBB0_288:
	mov	x19, x0
.LBB0_289:
	sub	x0, x29, #72
	bl	_ZNSt10filesystem28recursive_directory_iteratorD1Ev
	sub	x0, x29, #56
	bl	_ZNSt10filesystem28recursive_directory_iteratorD1Ev
	sub	x0, x29, #40
	bl	_ZNSt10filesystem28recursive_directory_iteratorD1Ev
	b	.LBB0_292
.LBB0_290:
.Ltmp57:
.LBB0_291:
	mov	x19, x0
.LBB0_292:
	add	x0, sp, #112
	bl	_ZNSt3setISsSt4lessISsESaISsEED2Ev
.LBB0_293:
	sub	x0, x29, #24
	bl	_ZNSt10filesystem4pathD2Ev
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
	.uleb128 .Ltmp10-.Ltmp9                 //   Call between .Ltmp9 and .Ltmp10
	.uleb128 .Ltmp11-.Lfunc_begin0          //     jumps to .Ltmp11
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp12-.Lfunc_begin0          // >> Call Site 6 <<
	.uleb128 .Ltmp13-.Ltmp12                //   Call between .Ltmp12 and .Ltmp13
	.uleb128 .Ltmp14-.Lfunc_begin0          //     jumps to .Ltmp14
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp15-.Lfunc_begin0          // >> Call Site 7 <<
	.uleb128 .Ltmp16-.Ltmp15                //   Call between .Ltmp15 and .Ltmp16
	.uleb128 .Ltmp17-.Lfunc_begin0          //     jumps to .Ltmp17
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp18-.Lfunc_begin0          // >> Call Site 8 <<
	.uleb128 .Ltmp19-.Ltmp18                //   Call between .Ltmp18 and .Ltmp19
	.uleb128 .Ltmp20-.Lfunc_begin0          //     jumps to .Ltmp20
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp21-.Lfunc_begin0          // >> Call Site 9 <<
	.uleb128 .Ltmp22-.Ltmp21                //   Call between .Ltmp21 and .Ltmp22
	.uleb128 .Ltmp23-.Lfunc_begin0          //     jumps to .Ltmp23
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp24-.Lfunc_begin0          // >> Call Site 10 <<
	.uleb128 .Ltmp25-.Ltmp24                //   Call between .Ltmp24 and .Ltmp25
	.uleb128 .Ltmp26-.Lfunc_begin0          //     jumps to .Ltmp26
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp27-.Lfunc_begin0          // >> Call Site 11 <<
	.uleb128 .Ltmp28-.Ltmp27                //   Call between .Ltmp27 and .Ltmp28
	.uleb128 .Ltmp29-.Lfunc_begin0          //     jumps to .Ltmp29
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp30-.Lfunc_begin0          // >> Call Site 12 <<
	.uleb128 .Ltmp31-.Ltmp30                //   Call between .Ltmp30 and .Ltmp31
	.uleb128 .Ltmp32-.Lfunc_begin0          //     jumps to .Ltmp32
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp33-.Lfunc_begin0          // >> Call Site 13 <<
	.uleb128 .Ltmp34-.Ltmp33                //   Call between .Ltmp33 and .Ltmp34
	.uleb128 .Ltmp35-.Lfunc_begin0          //     jumps to .Ltmp35
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp36-.Lfunc_begin0          // >> Call Site 14 <<
	.uleb128 .Ltmp37-.Ltmp36                //   Call between .Ltmp36 and .Ltmp37
	.uleb128 .Ltmp38-.Lfunc_begin0          //     jumps to .Ltmp38
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp37-.Lfunc_begin0          // >> Call Site 15 <<
	.uleb128 .Ltmp39-.Ltmp37                //   Call between .Ltmp37 and .Ltmp39
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp39-.Lfunc_begin0          // >> Call Site 16 <<
	.uleb128 .Ltmp40-.Ltmp39                //   Call between .Ltmp39 and .Ltmp40
	.uleb128 .Ltmp41-.Lfunc_begin0          //     jumps to .Ltmp41
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp40-.Lfunc_begin0          // >> Call Site 17 <<
	.uleb128 .Ltmp45-.Ltmp40                //   Call between .Ltmp40 and .Ltmp45
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp45-.Lfunc_begin0          // >> Call Site 18 <<
	.uleb128 .Ltmp46-.Ltmp45                //   Call between .Ltmp45 and .Ltmp46
	.uleb128 .Ltmp47-.Lfunc_begin0          //     jumps to .Ltmp47
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp48-.Lfunc_begin0          // >> Call Site 19 <<
	.uleb128 .Ltmp49-.Ltmp48                //   Call between .Ltmp48 and .Ltmp49
	.uleb128 .Ltmp50-.Lfunc_begin0          //     jumps to .Ltmp50
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp49-.Lfunc_begin0          // >> Call Site 20 <<
	.uleb128 .Ltmp55-.Ltmp49                //   Call between .Ltmp49 and .Ltmp55
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp55-.Lfunc_begin0          // >> Call Site 21 <<
	.uleb128 .Ltmp54-.Ltmp55                //   Call between .Ltmp55 and .Ltmp54
	.uleb128 .Ltmp57-.Lfunc_begin0          //     jumps to .Ltmp57
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp58-.Lfunc_begin0          // >> Call Site 22 <<
	.uleb128 .Ltmp59-.Ltmp58                //   Call between .Ltmp58 and .Ltmp59
	.uleb128 .Ltmp60-.Lfunc_begin0          //     jumps to .Ltmp60
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp61-.Lfunc_begin0          // >> Call Site 23 <<
	.uleb128 .Ltmp62-.Ltmp61                //   Call between .Ltmp61 and .Ltmp62
	.uleb128 .Ltmp63-.Lfunc_begin0          //     jumps to .Ltmp63
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp64-.Lfunc_begin0          // >> Call Site 24 <<
	.uleb128 .Ltmp65-.Ltmp64                //   Call between .Ltmp64 and .Ltmp65
	.uleb128 .Ltmp66-.Lfunc_begin0          //     jumps to .Ltmp66
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp67-.Lfunc_begin0          // >> Call Site 25 <<
	.uleb128 .Ltmp68-.Ltmp67                //   Call between .Ltmp67 and .Ltmp68
	.uleb128 .Ltmp69-.Lfunc_begin0          //     jumps to .Ltmp69
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp70-.Lfunc_begin0          // >> Call Site 26 <<
	.uleb128 .Ltmp71-.Ltmp70                //   Call between .Ltmp70 and .Ltmp71
	.uleb128 .Ltmp72-.Lfunc_begin0          //     jumps to .Ltmp72
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp73-.Lfunc_begin0          // >> Call Site 27 <<
	.uleb128 .Ltmp74-.Ltmp73                //   Call between .Ltmp73 and .Ltmp74
	.uleb128 .Ltmp75-.Lfunc_begin0          //     jumps to .Ltmp75
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp76-.Lfunc_begin0          // >> Call Site 28 <<
	.uleb128 .Ltmp83-.Ltmp76                //   Call between .Ltmp76 and .Ltmp83
	.uleb128 .Ltmp84-.Lfunc_begin0          //     jumps to .Ltmp84
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp85-.Lfunc_begin0          // >> Call Site 29 <<
	.uleb128 .Ltmp86-.Ltmp85                //   Call between .Ltmp85 and .Ltmp86
	.uleb128 .Ltmp87-.Lfunc_begin0          //     jumps to .Ltmp87
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp88-.Lfunc_begin0          // >> Call Site 30 <<
	.uleb128 .Ltmp89-.Ltmp88                //   Call between .Ltmp88 and .Ltmp89
	.uleb128 .Ltmp90-.Lfunc_begin0          //     jumps to .Ltmp90
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp91-.Lfunc_begin0          // >> Call Site 31 <<
	.uleb128 .Ltmp92-.Ltmp91                //   Call between .Ltmp91 and .Ltmp92
	.uleb128 .Ltmp93-.Lfunc_begin0          //     jumps to .Ltmp93
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp94-.Lfunc_begin0          // >> Call Site 32 <<
	.uleb128 .Ltmp99-.Ltmp94                //   Call between .Ltmp94 and .Ltmp99
	.uleb128 .Ltmp100-.Lfunc_begin0         //     jumps to .Ltmp100
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp101-.Lfunc_begin0         // >> Call Site 33 <<
	.uleb128 .Ltmp102-.Ltmp101              //   Call between .Ltmp101 and .Ltmp102
	.uleb128 .Ltmp103-.Lfunc_begin0         //     jumps to .Ltmp103
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp104-.Lfunc_begin0         // >> Call Site 34 <<
	.uleb128 .Ltmp105-.Ltmp104              //   Call between .Ltmp104 and .Ltmp105
	.uleb128 .Ltmp106-.Lfunc_begin0         //     jumps to .Ltmp106
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp107-.Lfunc_begin0         // >> Call Site 35 <<
	.uleb128 .Ltmp108-.Ltmp107              //   Call between .Ltmp107 and .Ltmp108
	.uleb128 .Ltmp109-.Lfunc_begin0         //     jumps to .Ltmp109
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp123-.Lfunc_begin0         // >> Call Site 36 <<
	.uleb128 .Ltmp130-.Ltmp123              //   Call between .Ltmp123 and .Ltmp130
	.uleb128 .Ltmp131-.Lfunc_begin0         //     jumps to .Ltmp131
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp132-.Lfunc_begin0         // >> Call Site 37 <<
	.uleb128 .Ltmp133-.Ltmp132              //   Call between .Ltmp132 and .Ltmp133
	.uleb128 .Ltmp134-.Lfunc_begin0         //     jumps to .Ltmp134
	.byte	5                               //   On action: 3
	.uleb128 .Ltmp133-.Lfunc_begin0         // >> Call Site 38 <<
	.uleb128 .Ltmp42-.Ltmp133               //   Call between .Ltmp133 and .Ltmp42
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp42-.Lfunc_begin0          // >> Call Site 39 <<
	.uleb128 .Ltmp43-.Ltmp42                //   Call between .Ltmp42 and .Ltmp43
	.uleb128 .Ltmp44-.Lfunc_begin0          //     jumps to .Ltmp44
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp43-.Lfunc_begin0          // >> Call Site 40 <<
	.uleb128 .Ltmp110-.Ltmp43               //   Call between .Ltmp43 and .Ltmp110
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp110-.Lfunc_begin0         // >> Call Site 41 <<
	.uleb128 .Ltmp115-.Ltmp110              //   Call between .Ltmp110 and .Ltmp115
	.uleb128 .Ltmp116-.Lfunc_begin0         //     jumps to .Ltmp116
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp120-.Lfunc_begin0         // >> Call Site 42 <<
	.uleb128 .Ltmp121-.Ltmp120              //   Call between .Ltmp120 and .Ltmp121
	.uleb128 .Ltmp122-.Lfunc_begin0         //     jumps to .Ltmp122
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp117-.Lfunc_begin0         // >> Call Site 43 <<
	.uleb128 .Ltmp118-.Ltmp117              //   Call between .Ltmp117 and .Ltmp118
	.uleb128 .Ltmp119-.Lfunc_begin0         //     jumps to .Ltmp119
	.byte	5                               //   On action: 3
	.uleb128 .Ltmp118-.Lfunc_begin0         // >> Call Site 44 <<
	.uleb128 .Lfunc_end0-.Ltmp118           //   Call between .Ltmp118 and .Lfunc_end0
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
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 2
.Ltmp216:                               // TypeInfo 1
	.xword	.L_ZTINSt10filesystem16filesystem_errorE.DW.stub-.Ltmp216
.Lttbase0:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE,"axG",@progbits,_ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE,comdat
	.weak	_ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE // -- Begin function _ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE
	.p2align	2
	.type	_ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE,@function
_ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE: // @_ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE
.Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception1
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
	mov	x19, x0
	mov	x0, x1
	mov	x21, x1
	bl	strlen
	adrp	x24, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x24, x24, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	cbz	x0, .LBB1_6
// %bb.1:
	mov	x8, #-6                         // =0xfffffffffffffffa
	mov	x20, x0
	movk	x8, #16383, lsl #48
	cmp	x0, x8
	b.hs	.LBB1_12
// %bb.2:
	cmp	x20, #4040
	mov	x22, x20
	b.lo	.LBB1_4
// %bb.3:
	add	w8, w20, #57
	mov	x9, #-7                         // =0xfffffffffffffff9
	and	x8, x8, #0xfff
	movk	x9, #16383, lsl #48
	sub	x8, x20, x8
	add	x8, x8, #1, lsl #12             // =4096
	cmp	x8, x9
	csel	x22, x8, x9, lo
.LBB1_4:
	add	x0, x22, #25
	bl	_Znwm
	mov	x23, x0
	cmp	x20, #1
	str	x22, [x0, #8]
	add	x22, x0, #24
	str	wzr, [x0, #16]
	b.ne	.LBB1_7
// %bb.5:
	ldrb	w8, [x21]
	strb	w8, [x22]
	cmp	x23, x24
	b.eq	.LBB1_8
	b	.LBB1_11
.LBB1_6:
	add	x22, x24, #24
	b	.LBB1_8
.LBB1_7:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	bl	memcpy
	cmp	x23, x24
	b.ne	.LBB1_11
.LBB1_8:
	mov	x20, x19
	str	x22, [x20], #8
.Ltmp135:
	mov	x0, x20
	bl	_ZNSt10filesystem4path5_ListC1Ev
.Ltmp136:
// %bb.9:
.Ltmp138:
	mov	x0, x19
	bl	_ZNSt10filesystem4path14_M_split_cmptsEv
.Ltmp139:
// %bb.10:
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
.LBB1_11:
	.cfi_restore_state
	str	wzr, [x23, #16]
	str	x20, [x23]
	strb	wzr, [x22, x20]
	b	.LBB1_8
.LBB1_12:
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	bl	_ZSt20__throw_length_errorPKc
.LBB1_13:
.Ltmp140:
	ldr	x1, [x20]
	mov	x21, x0
	cbz	x1, .LBB1_15
// %bb.14:
	mov	x0, x20
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB1_15:
	str	xzr, [x20]
	b	.LBB1_17
.LBB1_16:
.Ltmp137:
	mov	x21, x0
.LBB1_17:
	mov	x0, x19
	bl	_ZNSsD2Ev
	mov	x0, x21
	bl	_Unwind_Resume
.Lfunc_end1:
	.size	_ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE, .Lfunc_end1-_ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE,"aG",@progbits,_ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table1:
.Lexception1:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.uleb128 .Lfunc_begin1-.Lfunc_begin1    // >> Call Site 1 <<
	.uleb128 .Ltmp135-.Lfunc_begin1         //   Call between .Lfunc_begin1 and .Ltmp135
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp135-.Lfunc_begin1         // >> Call Site 2 <<
	.uleb128 .Ltmp136-.Ltmp135              //   Call between .Ltmp135 and .Ltmp136
	.uleb128 .Ltmp137-.Lfunc_begin1         //     jumps to .Ltmp137
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp138-.Lfunc_begin1         // >> Call Site 3 <<
	.uleb128 .Ltmp139-.Ltmp138              //   Call between .Ltmp138 and .Ltmp139
	.uleb128 .Ltmp140-.Lfunc_begin1         //     jumps to .Ltmp140
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp139-.Lfunc_begin1         // >> Call Site 4 <<
	.uleb128 .Lfunc_end1-.Ltmp139           //   Call between .Ltmp139 and .Lfunc_end1
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end1:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt10filesystemdvERKNS_4pathES2_,"axG",@progbits,_ZNSt10filesystemdvERKNS_4pathES2_,comdat
	.weak	_ZNSt10filesystemdvERKNS_4pathES2_ // -- Begin function _ZNSt10filesystemdvERKNS_4pathES2_
	.p2align	2
	.type	_ZNSt10filesystemdvERKNS_4pathES2_,@function
_ZNSt10filesystemdvERKNS_4pathES2_:     // @_ZNSt10filesystemdvERKNS_4pathES2_
.Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception2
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
	mov	x21, x0
	ldr	x0, [x0]
	mov	x20, x1
	mov	x19, x8
	ldur	w9, [x0, #-8]
	sub	x8, x0, #24
	tbnz	w9, #31, .LBB2_4
// %bb.1:
	adrp	x10, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x10, x10, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	cmp	x8, x10
	b.eq	.LBB2_5
// %bb.2:
	adrp	x8, __libc_single_threaded
	ldrb	w8, [x8, :lo12:__libc_single_threaded]
	cbz	w8, .LBB2_8
// %bb.3:
	add	w8, w9, #1
	stur	w8, [x0, #-8]
	b	.LBB2_5
.LBB2_4:
	add	x1, x29, #31
	mov	x0, x8
	mov	x2, xzr
	bl	_ZNSs4_Rep8_M_cloneERKSaIcEm
.LBB2_5:
	mov	x8, x19
	str	x0, [x8], #8
.Ltmp141:
	add	x1, x21, #8
	mov	x0, x8
	bl	_ZNSt10filesystem4path5_ListC1ERKS1_
.Ltmp142:
// %bb.6:
.Ltmp144:
	mov	x0, x19
	mov	x1, x20
	bl	_ZNSt10filesystem4pathdVERKS0_
.Ltmp145:
// %bb.7:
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
.LBB2_8:
	.cfi_restore_state
	sub	x1, x0, #8
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	mov	w0, #1                          // =0x1
	bl	__aarch64_ldadd4_acq_rel
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	b	.LBB2_5
.LBB2_9:
.Ltmp146:
	mov	x20, x0
	mov	x0, x19
	bl	_ZNSt10filesystem4pathD2Ev
	mov	x0, x20
	bl	_Unwind_Resume
.LBB2_10:
.Ltmp143:
	mov	x20, x0
	mov	x0, x19
	bl	_ZNSsD2Ev
	mov	x0, x20
	bl	_Unwind_Resume
.Lfunc_end2:
	.size	_ZNSt10filesystemdvERKNS_4pathES2_, .Lfunc_end2-_ZNSt10filesystemdvERKNS_4pathES2_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystemdvERKNS_4pathES2_,"aG",@progbits,_ZNSt10filesystemdvERKNS_4pathES2_,comdat
	.p2align	2, 0x0
GCC_except_table2:
.Lexception2:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end2-.Lcst_begin2
.Lcst_begin2:
	.uleb128 .Lfunc_begin2-.Lfunc_begin2    // >> Call Site 1 <<
	.uleb128 .Ltmp141-.Lfunc_begin2         //   Call between .Lfunc_begin2 and .Ltmp141
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp141-.Lfunc_begin2         // >> Call Site 2 <<
	.uleb128 .Ltmp142-.Ltmp141              //   Call between .Ltmp141 and .Ltmp142
	.uleb128 .Ltmp143-.Lfunc_begin2         //     jumps to .Ltmp143
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp144-.Lfunc_begin2         // >> Call Site 3 <<
	.uleb128 .Ltmp145-.Ltmp144              //   Call between .Ltmp144 and .Ltmp145
	.uleb128 .Ltmp146-.Lfunc_begin2         //     jumps to .Ltmp146
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp145-.Lfunc_begin2         // >> Call Site 4 <<
	.uleb128 .Lfunc_end2-.Ltmp145           //   Call between .Ltmp145 and .Lfunc_end2
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end2:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE,"axG",@progbits,_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE,comdat
	.weak	_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE // -- Begin function _ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE
	.p2align	2
	.type	_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE,@function
_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE: // @_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE
.Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception3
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
	mov	x19, x0
	mov	x0, x1
	mov	x21, x1
	bl	strlen
	adrp	x24, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x24, x24, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	cbz	x0, .LBB3_6
// %bb.1:
	mov	x8, #-6                         // =0xfffffffffffffffa
	mov	x20, x0
	movk	x8, #16383, lsl #48
	cmp	x0, x8
	b.hs	.LBB3_12
// %bb.2:
	cmp	x20, #4040
	mov	x22, x20
	b.lo	.LBB3_4
// %bb.3:
	add	w8, w20, #57
	mov	x9, #-7                         // =0xfffffffffffffff9
	and	x8, x8, #0xfff
	movk	x9, #16383, lsl #48
	sub	x8, x20, x8
	add	x8, x8, #1, lsl #12             // =4096
	cmp	x8, x9
	csel	x22, x8, x9, lo
.LBB3_4:
	add	x0, x22, #25
	bl	_Znwm
	mov	x23, x0
	cmp	x20, #1
	str	x22, [x0, #8]
	add	x22, x0, #24
	str	wzr, [x0, #16]
	b.ne	.LBB3_7
// %bb.5:
	ldrb	w8, [x21]
	strb	w8, [x22]
	cmp	x23, x24
	b.eq	.LBB3_8
	b	.LBB3_11
.LBB3_6:
	add	x22, x24, #24
	b	.LBB3_8
.LBB3_7:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	bl	memcpy
	cmp	x23, x24
	b.ne	.LBB3_11
.LBB3_8:
	mov	x20, x19
	str	x22, [x20], #8
.Ltmp147:
	mov	x0, x20
	bl	_ZNSt10filesystem4path5_ListC1Ev
.Ltmp148:
// %bb.9:
.Ltmp150:
	mov	x0, x19
	bl	_ZNSt10filesystem4path14_M_split_cmptsEv
.Ltmp151:
// %bb.10:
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
.LBB3_11:
	.cfi_restore_state
	str	wzr, [x23, #16]
	str	x20, [x23]
	strb	wzr, [x22, x20]
	b	.LBB3_8
.LBB3_12:
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	bl	_ZSt20__throw_length_errorPKc
.LBB3_13:
.Ltmp152:
	ldr	x1, [x20]
	mov	x21, x0
	cbz	x1, .LBB3_15
// %bb.14:
	mov	x0, x20
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB3_15:
	str	xzr, [x20]
	b	.LBB3_17
.LBB3_16:
.Ltmp149:
	mov	x21, x0
.LBB3_17:
	mov	x0, x19
	bl	_ZNSsD2Ev
	mov	x0, x21
	bl	_Unwind_Resume
.Lfunc_end3:
	.size	_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE, .Lfunc_end3-_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE,"aG",@progbits,_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table3:
.Lexception3:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end3-.Lcst_begin3
.Lcst_begin3:
	.uleb128 .Lfunc_begin3-.Lfunc_begin3    // >> Call Site 1 <<
	.uleb128 .Ltmp147-.Lfunc_begin3         //   Call between .Lfunc_begin3 and .Ltmp147
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp147-.Lfunc_begin3         // >> Call Site 2 <<
	.uleb128 .Ltmp148-.Ltmp147              //   Call between .Ltmp147 and .Ltmp148
	.uleb128 .Ltmp149-.Lfunc_begin3         //     jumps to .Ltmp149
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp150-.Lfunc_begin3         // >> Call Site 3 <<
	.uleb128 .Ltmp151-.Ltmp150              //   Call between .Ltmp150 and .Ltmp151
	.uleb128 .Ltmp152-.Lfunc_begin3         //     jumps to .Ltmp152
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp151-.Lfunc_begin3         // >> Call Site 4 <<
	.uleb128 .Lfunc_end3-.Ltmp151           //   Call between .Ltmp151 and .Lfunc_end3
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end3:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt10filesystem4pathD2Ev,"axG",@progbits,_ZNSt10filesystem4pathD2Ev,comdat
	.weak	_ZNSt10filesystem4pathD2Ev      // -- Begin function _ZNSt10filesystem4pathD2Ev
	.p2align	2
	.type	_ZNSt10filesystem4pathD2Ev,@function
_ZNSt10filesystem4pathD2Ev:             // @_ZNSt10filesystem4pathD2Ev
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
	.cfi_remember_state
	mov	x20, x0
	ldr	x1, [x0, #8]!
	cbz	x1, .LBB4_2
// %bb.1:
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB4_2:
	ldr	x8, [x20]
	adrp	x9, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x9, x9, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	str	xzr, [x20, #8]
	sub	x19, x8, #24
	cmp	x19, x9
	b.ne	.LBB4_4
.LBB4_3:
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB4_4:
	.cfi_restore_state
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB4_6
// %bb.5:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB4_7
.LBB4_6:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB4_7:
	cmp	w0, #0
	b.gt	.LBB4_3
// %bb.8:
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.Lfunc_end4:
	.size	_ZNSt10filesystem4pathD2Ev, .Lfunc_end4-_ZNSt10filesystem4pathD2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE,"axG",@progbits,_ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE,comdat
	.weak	_ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE // -- Begin function _ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE
	.p2align	2
	.type	_ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE,@function
_ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE: // @_ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE
.Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception4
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
	mov	x19, x0
	mov	x0, x1
	mov	x21, x1
	bl	strlen
	adrp	x24, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x24, x24, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	cbz	x0, .LBB5_6
// %bb.1:
	mov	x8, #-6                         // =0xfffffffffffffffa
	mov	x20, x0
	movk	x8, #16383, lsl #48
	cmp	x0, x8
	b.hs	.LBB5_12
// %bb.2:
	cmp	x20, #4040
	mov	x22, x20
	b.lo	.LBB5_4
// %bb.3:
	add	w8, w20, #57
	mov	x9, #-7                         // =0xfffffffffffffff9
	and	x8, x8, #0xfff
	movk	x9, #16383, lsl #48
	sub	x8, x20, x8
	add	x8, x8, #1, lsl #12             // =4096
	cmp	x8, x9
	csel	x22, x8, x9, lo
.LBB5_4:
	add	x0, x22, #25
	bl	_Znwm
	mov	x23, x0
	cmp	x20, #1
	str	x22, [x0, #8]
	add	x22, x0, #24
	str	wzr, [x0, #16]
	b.ne	.LBB5_7
// %bb.5:
	ldrb	w8, [x21]
	strb	w8, [x22]
	cmp	x23, x24
	b.eq	.LBB5_8
	b	.LBB5_11
.LBB5_6:
	add	x22, x24, #24
	b	.LBB5_8
.LBB5_7:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	bl	memcpy
	cmp	x23, x24
	b.ne	.LBB5_11
.LBB5_8:
	mov	x20, x19
	str	x22, [x20], #8
.Ltmp153:
	mov	x0, x20
	bl	_ZNSt10filesystem4path5_ListC1Ev
.Ltmp154:
// %bb.9:
.Ltmp156:
	mov	x0, x19
	bl	_ZNSt10filesystem4path14_M_split_cmptsEv
.Ltmp157:
// %bb.10:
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
.LBB5_11:
	.cfi_restore_state
	str	wzr, [x23, #16]
	str	x20, [x23]
	strb	wzr, [x22, x20]
	b	.LBB5_8
.LBB5_12:
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	bl	_ZSt20__throw_length_errorPKc
.LBB5_13:
.Ltmp158:
	ldr	x1, [x20]
	mov	x21, x0
	cbz	x1, .LBB5_15
// %bb.14:
	mov	x0, x20
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB5_15:
	str	xzr, [x20]
	b	.LBB5_17
.LBB5_16:
.Ltmp155:
	mov	x21, x0
.LBB5_17:
	mov	x0, x19
	bl	_ZNSsD2Ev
	mov	x0, x21
	bl	_Unwind_Resume
.Lfunc_end5:
	.size	_ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE, .Lfunc_end5-_ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE,"aG",@progbits,_ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table5:
.Lexception4:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end4-.Lcst_begin4
.Lcst_begin4:
	.uleb128 .Lfunc_begin4-.Lfunc_begin4    // >> Call Site 1 <<
	.uleb128 .Ltmp153-.Lfunc_begin4         //   Call between .Lfunc_begin4 and .Ltmp153
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp153-.Lfunc_begin4         // >> Call Site 2 <<
	.uleb128 .Ltmp154-.Ltmp153              //   Call between .Ltmp153 and .Ltmp154
	.uleb128 .Ltmp155-.Lfunc_begin4         //     jumps to .Ltmp155
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp156-.Lfunc_begin4         // >> Call Site 3 <<
	.uleb128 .Ltmp157-.Ltmp156              //   Call between .Ltmp156 and .Ltmp157
	.uleb128 .Ltmp158-.Lfunc_begin4         //     jumps to .Ltmp158
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp157-.Lfunc_begin4         // >> Call Site 4 <<
	.uleb128 .Lfunc_end5-.Ltmp157           //   Call between .Ltmp157 and .Lfunc_end5
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end4:
	.p2align	2, 0x0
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
	b.ne	.LBB6_2
.LBB6_1:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB6_2:
	.cfi_restore_state
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB6_4
// %bb.3:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB6_5
.LBB6_4:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB6_5:
	cmp	w0, #0
	b.gt	.LBB6_1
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
.Lfunc_end6:
	.size	_ZNSsD2Ev, .Lfunc_end6-_ZNSsD2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE,"axG",@progbits,_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE,comdat
	.weak	_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE // -- Begin function _ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE
	.p2align	2
	.type	_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE,@function
_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE: // @_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE
.Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception5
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
	ldr	x21, [x1]
	mov	x19, x0
	adrp	x24, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x24, x24, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	ldur	x20, [x21, #-24]
	cbz	x20, .LBB7_6
// %bb.1:
	mov	x8, #-6                         // =0xfffffffffffffffa
	movk	x8, #16383, lsl #48
	cmp	x20, x8
	b.hs	.LBB7_17
// %bb.2:
	cmp	x20, #4040
	mov	x22, x20
	b.lo	.LBB7_4
// %bb.3:
	add	w8, w20, #57
	mov	x9, #-7                         // =0xfffffffffffffff9
	and	x8, x8, #0xfff
	movk	x9, #16383, lsl #48
	sub	x8, x20, x8
	add	x8, x8, #1, lsl #12             // =4096
	cmp	x8, x9
	csel	x22, x8, x9, lo
.LBB7_4:
	add	x0, x22, #25
	bl	_Znwm
	mov	x23, x0
	cmp	x20, #1
	str	x22, [x0, #8]
	add	x22, x0, #24
	str	wzr, [x0, #16]
	b.ne	.LBB7_7
// %bb.5:
	ldrb	w8, [x21]
	strb	w8, [x22]
	cmp	x23, x24
	b.eq	.LBB7_8
	b	.LBB7_13
.LBB7_6:
	add	x22, x24, #24
	b	.LBB7_8
.LBB7_7:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	bl	memcpy
	cmp	x23, x24
	b.ne	.LBB7_13
.LBB7_8:
	add	x8, sp, #8
	mov	w9, #23586                      // =0x5c22
	stp	x22, x8, [sp, #8]
	str	x9, [sp, #24]
.Ltmp159:
	add	x1, sp, #16
	mov	x0, x19
	bl	_ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE
.Ltmp160:
// %bb.9:
	ldr	x8, [sp, #8]
	sub	x20, x8, #24
	cmp	x20, x24
	b.ne	.LBB7_11
.LBB7_10:
	mov	x0, x19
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
.LBB7_11:
	.cfi_restore_state
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB7_14
// %bb.12:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB7_15
.LBB7_13:
	str	wzr, [x23, #16]
	str	x20, [x23]
	strb	wzr, [x22, x20]
	b	.LBB7_8
.LBB7_14:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB7_15:
	cmp	w0, #0
	b.gt	.LBB7_10
// %bb.16:
	mov	x0, x20
	bl	_ZdlPv
	b	.LBB7_10
.LBB7_17:
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	bl	_ZSt20__throw_length_errorPKc
.LBB7_18:
.Ltmp161:
	mov	x19, x0
	add	x0, sp, #8
	bl	_ZNSsD2Ev
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end7:
	.size	_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE, .Lfunc_end7-_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE,"aG",@progbits,_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE,comdat
	.p2align	2, 0x0
GCC_except_table7:
.Lexception5:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end5-.Lcst_begin5
.Lcst_begin5:
	.uleb128 .Lfunc_begin5-.Lfunc_begin5    // >> Call Site 1 <<
	.uleb128 .Ltmp159-.Lfunc_begin5         //   Call between .Lfunc_begin5 and .Ltmp159
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp159-.Lfunc_begin5         // >> Call Site 2 <<
	.uleb128 .Ltmp160-.Ltmp159              //   Call between .Ltmp159 and .Ltmp160
	.uleb128 .Ltmp161-.Lfunc_begin5         //     jumps to .Ltmp161
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp160-.Lfunc_begin5         // >> Call Site 3 <<
	.uleb128 .Lfunc_end7-.Ltmp160           //   Call between .Ltmp160 and .Lfunc_end7
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end5:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE,"axG",@progbits,_ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE,comdat
	.weak	_ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE // -- Begin function _ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE
	.p2align	2
	.type	_ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE,@function
_ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE: // @_ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE
.Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception6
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
	mov	x19, x0
	mov	x0, x1
	mov	x21, x1
	bl	strlen
	adrp	x24, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x24, x24, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	cbz	x0, .LBB8_6
// %bb.1:
	mov	x8, #-6                         // =0xfffffffffffffffa
	mov	x20, x0
	movk	x8, #16383, lsl #48
	cmp	x0, x8
	b.hs	.LBB8_12
// %bb.2:
	cmp	x20, #4040
	mov	x22, x20
	b.lo	.LBB8_4
// %bb.3:
	add	w8, w20, #57
	mov	x9, #-7                         // =0xfffffffffffffff9
	and	x8, x8, #0xfff
	movk	x9, #16383, lsl #48
	sub	x8, x20, x8
	add	x8, x8, #1, lsl #12             // =4096
	cmp	x8, x9
	csel	x22, x8, x9, lo
.LBB8_4:
	add	x0, x22, #25
	bl	_Znwm
	mov	x23, x0
	cmp	x20, #1
	str	x22, [x0, #8]
	add	x22, x0, #24
	str	wzr, [x0, #16]
	b.ne	.LBB8_7
// %bb.5:
	ldrb	w8, [x21]
	strb	w8, [x22]
	cmp	x23, x24
	b.eq	.LBB8_8
	b	.LBB8_11
.LBB8_6:
	add	x22, x24, #24
	b	.LBB8_8
.LBB8_7:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	bl	memcpy
	cmp	x23, x24
	b.ne	.LBB8_11
.LBB8_8:
	mov	x20, x19
	str	x22, [x20], #8
.Ltmp162:
	mov	x0, x20
	bl	_ZNSt10filesystem4path5_ListC1Ev
.Ltmp163:
// %bb.9:
.Ltmp165:
	mov	x0, x19
	bl	_ZNSt10filesystem4path14_M_split_cmptsEv
.Ltmp166:
// %bb.10:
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
.LBB8_11:
	.cfi_restore_state
	str	wzr, [x23, #16]
	str	x20, [x23]
	strb	wzr, [x22, x20]
	b	.LBB8_8
.LBB8_12:
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	bl	_ZSt20__throw_length_errorPKc
.LBB8_13:
.Ltmp167:
	ldr	x1, [x20]
	mov	x21, x0
	cbz	x1, .LBB8_15
// %bb.14:
	mov	x0, x20
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB8_15:
	str	xzr, [x20]
	b	.LBB8_17
.LBB8_16:
.Ltmp164:
	mov	x21, x0
.LBB8_17:
	mov	x0, x19
	bl	_ZNSsD2Ev
	mov	x0, x21
	bl	_Unwind_Resume
.Lfunc_end8:
	.size	_ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE, .Lfunc_end8-_ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE,"aG",@progbits,_ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table8:
.Lexception6:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end6-.Lcst_begin6
.Lcst_begin6:
	.uleb128 .Lfunc_begin6-.Lfunc_begin6    // >> Call Site 1 <<
	.uleb128 .Ltmp162-.Lfunc_begin6         //   Call between .Lfunc_begin6 and .Ltmp162
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp162-.Lfunc_begin6         // >> Call Site 2 <<
	.uleb128 .Ltmp163-.Ltmp162              //   Call between .Ltmp162 and .Ltmp163
	.uleb128 .Ltmp164-.Lfunc_begin6         //     jumps to .Ltmp164
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp165-.Lfunc_begin6         // >> Call Site 3 <<
	.uleb128 .Ltmp166-.Ltmp165              //   Call between .Ltmp165 and .Ltmp166
	.uleb128 .Ltmp167-.Lfunc_begin6         //     jumps to .Ltmp167
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp166-.Lfunc_begin6         // >> Call Site 4 <<
	.uleb128 .Lfunc_end8-.Ltmp166           //   Call between .Ltmp166 and .Lfunc_end8
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end6:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE,"axG",@progbits,_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE,comdat
	.weak	_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE // -- Begin function _ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE
	.p2align	2
	.type	_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE,@function
_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE: // @_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE
.Lfunc_begin7:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception7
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
	mov	x19, x0
	mov	x0, x1
	mov	x21, x1
	bl	strlen
	adrp	x24, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x24, x24, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	cbz	x0, .LBB9_6
// %bb.1:
	mov	x8, #-6                         // =0xfffffffffffffffa
	mov	x20, x0
	movk	x8, #16383, lsl #48
	cmp	x0, x8
	b.hs	.LBB9_12
// %bb.2:
	cmp	x20, #4040
	mov	x22, x20
	b.lo	.LBB9_4
// %bb.3:
	add	w8, w20, #57
	mov	x9, #-7                         // =0xfffffffffffffff9
	and	x8, x8, #0xfff
	movk	x9, #16383, lsl #48
	sub	x8, x20, x8
	add	x8, x8, #1, lsl #12             // =4096
	cmp	x8, x9
	csel	x22, x8, x9, lo
.LBB9_4:
	add	x0, x22, #25
	bl	_Znwm
	mov	x23, x0
	cmp	x20, #1
	str	x22, [x0, #8]
	add	x22, x0, #24
	str	wzr, [x0, #16]
	b.ne	.LBB9_7
// %bb.5:
	ldrb	w8, [x21]
	strb	w8, [x22]
	cmp	x23, x24
	b.eq	.LBB9_8
	b	.LBB9_11
.LBB9_6:
	add	x22, x24, #24
	b	.LBB9_8
.LBB9_7:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	bl	memcpy
	cmp	x23, x24
	b.ne	.LBB9_11
.LBB9_8:
	mov	x20, x19
	str	x22, [x20], #8
.Ltmp168:
	mov	x0, x20
	bl	_ZNSt10filesystem4path5_ListC1Ev
.Ltmp169:
// %bb.9:
.Ltmp171:
	mov	x0, x19
	bl	_ZNSt10filesystem4path14_M_split_cmptsEv
.Ltmp172:
// %bb.10:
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
.LBB9_11:
	.cfi_restore_state
	str	wzr, [x23, #16]
	str	x20, [x23]
	strb	wzr, [x22, x20]
	b	.LBB9_8
.LBB9_12:
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	bl	_ZSt20__throw_length_errorPKc
.LBB9_13:
.Ltmp173:
	ldr	x1, [x20]
	mov	x21, x0
	cbz	x1, .LBB9_15
// %bb.14:
	mov	x0, x20
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB9_15:
	str	xzr, [x20]
	b	.LBB9_17
.LBB9_16:
.Ltmp170:
	mov	x21, x0
.LBB9_17:
	mov	x0, x19
	bl	_ZNSsD2Ev
	mov	x0, x21
	bl	_Unwind_Resume
.Lfunc_end9:
	.size	_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE, .Lfunc_end9-_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE,"aG",@progbits,_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table9:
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
	.uleb128 .Ltmp171-.Lfunc_begin7         // >> Call Site 3 <<
	.uleb128 .Ltmp172-.Ltmp171              //   Call between .Ltmp171 and .Ltmp172
	.uleb128 .Ltmp173-.Lfunc_begin7         //     jumps to .Ltmp173
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp172-.Lfunc_begin7         // >> Call Site 4 <<
	.uleb128 .Lfunc_end9-.Ltmp172           //   Call between .Ltmp172 and .Lfunc_end9
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end7:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNKSt10filesystem4path9extensionEv,"axG",@progbits,_ZNKSt10filesystem4path9extensionEv,comdat
	.weak	_ZNKSt10filesystem4path9extensionEv // -- Begin function _ZNKSt10filesystem4path9extensionEv
	.p2align	2
	.type	_ZNKSt10filesystem4path9extensionEv,@function
_ZNKSt10filesystem4path9extensionEv:    // @_ZNKSt10filesystem4path9extensionEv
.Lfunc_begin8:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception8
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
	mov	x19, x8
	bl	_ZNKSt10filesystem4path17_M_find_extensionEv
	cbz	x0, .LBB10_8
// %bb.1:
	mov	x2, x1
	cmn	x1, #1
	b.eq	.LBB10_8
// %bb.2:
	ldr	x9, [x0]
	mov	x8, x0
	ldur	x3, [x9, #-24]
	cmp	x3, x2
	b.lo	.LBB10_13
// %bb.3:
	add	x0, x29, #24
	mov	x1, x8
	mov	x3, #-1                         // =0xffffffffffffffff
	bl	_ZNSsC2ERKSsmm
	ldr	x8, [x29, #24]
	adrp	x21, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x21, x21, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	mov	x20, x19
	add	x9, x21, #24
	str	x8, [x20], #8
	str	x9, [x29, #24]
.Ltmp177:
	mov	x0, x20
	bl	_ZNSt10filesystem4path5_ListC1Ev
.Ltmp178:
// %bb.4:
.Ltmp180:
	mov	x0, x19
	bl	_ZNSt10filesystem4path14_M_split_cmptsEv
.Ltmp181:
// %bb.5:
	ldr	x8, [x29, #24]
	sub	x19, x8, #24
	cmp	x19, x21
	b.eq	.LBB10_9
// %bb.6:
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB10_10
// %bb.7:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB10_11
.LBB10_8:
	adrp	x8, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x8, x8, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	add	x8, x8, #24
	str	x8, [x19], #8
.Ltmp174:
	mov	x0, x19
	bl	_ZNSt10filesystem4path5_ListC1Ev
.Ltmp175:
.LBB10_9:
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
.LBB10_10:
	.cfi_restore_state
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB10_11:
	cmp	w0, #0
	b.gt	.LBB10_9
// %bb.12:
	mov	x0, x19
	bl	_ZdlPv
	b	.LBB10_9
.LBB10_13:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.10
	add	x1, x1, :lo12:.L.str.10
	bl	_ZSt24__throw_out_of_range_fmtPKcz
.LBB10_14:
.Ltmp182:
	ldr	x1, [x20]
	mov	x21, x0
	cbz	x1, .LBB10_16
// %bb.15:
	mov	x0, x20
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB10_16:
	str	xzr, [x20]
	b	.LBB10_18
.LBB10_17:
.Ltmp179:
	mov	x21, x0
.LBB10_18:
	mov	x0, x19
	bl	_ZNSsD2Ev
	add	x0, x29, #24
	bl	_ZNSsD2Ev
	mov	x0, x21
	bl	_Unwind_Resume
.LBB10_19:
.Ltmp176:
	bl	__clang_call_terminate
.Lfunc_end10:
	.size	_ZNKSt10filesystem4path9extensionEv, .Lfunc_end10-_ZNKSt10filesystem4path9extensionEv
	.cfi_endproc
	.section	.gcc_except_table._ZNKSt10filesystem4path9extensionEv,"aG",@progbits,_ZNKSt10filesystem4path9extensionEv,comdat
	.p2align	2, 0x0
GCC_except_table10:
.Lexception8:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase1-.Lttbaseref1
.Lttbaseref1:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end8-.Lcst_begin8
.Lcst_begin8:
	.uleb128 .Lfunc_begin8-.Lfunc_begin8    // >> Call Site 1 <<
	.uleb128 .Ltmp177-.Lfunc_begin8         //   Call between .Lfunc_begin8 and .Ltmp177
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp177-.Lfunc_begin8         // >> Call Site 2 <<
	.uleb128 .Ltmp178-.Ltmp177              //   Call between .Ltmp177 and .Ltmp178
	.uleb128 .Ltmp179-.Lfunc_begin8         //     jumps to .Ltmp179
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp180-.Lfunc_begin8         // >> Call Site 3 <<
	.uleb128 .Ltmp181-.Ltmp180              //   Call between .Ltmp180 and .Ltmp181
	.uleb128 .Ltmp182-.Lfunc_begin8         //     jumps to .Ltmp182
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp174-.Lfunc_begin8         // >> Call Site 4 <<
	.uleb128 .Ltmp175-.Ltmp174              //   Call between .Ltmp174 and .Ltmp175
	.uleb128 .Ltmp176-.Lfunc_begin8         //     jumps to .Ltmp176
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp175-.Lfunc_begin8         // >> Call Site 5 <<
	.uleb128 .Lfunc_end10-.Ltmp175          //   Call between .Ltmp175 and .Lfunc_end10
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end8:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase1:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE,"axG",@progbits,_ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE,comdat
	.weak	_ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE // -- Begin function _ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE
	.p2align	2
	.type	_ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE,@function
_ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE: // @_ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE
.Lfunc_begin9:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception9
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
	mov	x19, x0
	mov	x0, x1
	mov	x21, x1
	bl	strlen
	adrp	x24, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x24, x24, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	cbz	x0, .LBB11_6
// %bb.1:
	mov	x8, #-6                         // =0xfffffffffffffffa
	mov	x20, x0
	movk	x8, #16383, lsl #48
	cmp	x0, x8
	b.hs	.LBB11_12
// %bb.2:
	cmp	x20, #4040
	mov	x22, x20
	b.lo	.LBB11_4
// %bb.3:
	add	w8, w20, #57
	mov	x9, #-7                         // =0xfffffffffffffff9
	and	x8, x8, #0xfff
	movk	x9, #16383, lsl #48
	sub	x8, x20, x8
	add	x8, x8, #1, lsl #12             // =4096
	cmp	x8, x9
	csel	x22, x8, x9, lo
.LBB11_4:
	add	x0, x22, #25
	bl	_Znwm
	mov	x23, x0
	cmp	x20, #1
	str	x22, [x0, #8]
	add	x22, x0, #24
	str	wzr, [x0, #16]
	b.ne	.LBB11_7
// %bb.5:
	ldrb	w8, [x21]
	strb	w8, [x22]
	cmp	x23, x24
	b.eq	.LBB11_8
	b	.LBB11_11
.LBB11_6:
	add	x22, x24, #24
	b	.LBB11_8
.LBB11_7:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	bl	memcpy
	cmp	x23, x24
	b.ne	.LBB11_11
.LBB11_8:
	mov	x20, x19
	str	x22, [x20], #8
.Ltmp183:
	mov	x0, x20
	bl	_ZNSt10filesystem4path5_ListC1Ev
.Ltmp184:
// %bb.9:
.Ltmp186:
	mov	x0, x19
	bl	_ZNSt10filesystem4path14_M_split_cmptsEv
.Ltmp187:
// %bb.10:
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
.LBB11_11:
	.cfi_restore_state
	str	wzr, [x23, #16]
	str	x20, [x23]
	strb	wzr, [x22, x20]
	b	.LBB11_8
.LBB11_12:
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	bl	_ZSt20__throw_length_errorPKc
.LBB11_13:
.Ltmp188:
	ldr	x1, [x20]
	mov	x21, x0
	cbz	x1, .LBB11_15
// %bb.14:
	mov	x0, x20
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB11_15:
	str	xzr, [x20]
	b	.LBB11_17
.LBB11_16:
.Ltmp185:
	mov	x21, x0
.LBB11_17:
	mov	x0, x19
	bl	_ZNSsD2Ev
	mov	x0, x21
	bl	_Unwind_Resume
.Lfunc_end11:
	.size	_ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE, .Lfunc_end11-_ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE,"aG",@progbits,_ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table11:
.Lexception9:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end9-.Lcst_begin9
.Lcst_begin9:
	.uleb128 .Lfunc_begin9-.Lfunc_begin9    // >> Call Site 1 <<
	.uleb128 .Ltmp183-.Lfunc_begin9         //   Call between .Lfunc_begin9 and .Ltmp183
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp183-.Lfunc_begin9         // >> Call Site 2 <<
	.uleb128 .Ltmp184-.Ltmp183              //   Call between .Ltmp183 and .Ltmp184
	.uleb128 .Ltmp185-.Lfunc_begin9         //     jumps to .Ltmp185
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp186-.Lfunc_begin9         // >> Call Site 3 <<
	.uleb128 .Ltmp187-.Ltmp186              //   Call between .Ltmp186 and .Ltmp187
	.uleb128 .Ltmp188-.Lfunc_begin9         //     jumps to .Ltmp188
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp187-.Lfunc_begin9         // >> Call Site 4 <<
	.uleb128 .Lfunc_end11-.Ltmp187          //   Call between .Ltmp187 and .Lfunc_end11
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end9:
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
.Lfunc_end12:
	.size	__clang_call_terminate, .Lfunc_end12-__clang_call_terminate
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt3setISsSt4lessISsESaISsEED2Ev,"axG",@progbits,_ZNSt3setISsSt4lessISsESaISsEED2Ev,comdat
	.weak	_ZNSt3setISsSt4lessISsESaISsEED2Ev // -- Begin function _ZNSt3setISsSt4lessISsESaISsEED2Ev
	.p2align	2
	.type	_ZNSt3setISsSt4lessISsESaISsEED2Ev,@function
_ZNSt3setISsSt4lessISsESaISsEED2Ev:     // @_ZNSt3setISsSt4lessISsESaISsEED2Ev
.Lfunc_begin10:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception10
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_remember_state
	ldr	x1, [x0, #16]
.Ltmp189:
	bl	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE
.Ltmp190:
// %bb.1:
	.cfi_def_cfa wsp, 16
	ldp	x29, x30, [sp], #16             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB13_2:
	.cfi_restore_state
.Ltmp191:
	bl	__clang_call_terminate
.Lfunc_end13:
	.size	_ZNSt3setISsSt4lessISsESaISsEED2Ev, .Lfunc_end13-_ZNSt3setISsSt4lessISsESaISsEED2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt3setISsSt4lessISsESaISsEED2Ev,"aG",@progbits,_ZNSt3setISsSt4lessISsESaISsEED2Ev,comdat
	.p2align	2, 0x0
GCC_except_table13:
.Lexception10:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase2-.Lttbaseref2
.Lttbaseref2:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end10-.Lcst_begin10
.Lcst_begin10:
	.uleb128 .Ltmp189-.Lfunc_begin10        // >> Call Site 1 <<
	.uleb128 .Ltmp190-.Ltmp189              //   Call between .Ltmp189 and .Ltmp190
	.uleb128 .Ltmp191-.Lfunc_begin10        //     jumps to .Ltmp191
	.byte	1                               //   On action: 1
.Lcst_end10:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase2:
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
	b.hs	.LBB14_12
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
	b.ls	.LBB14_3
// %bb.2:
	add	w8, w21, #57
	mov	x9, #-7                         // =0xfffffffffffffff9
	and	x8, x8, #0xfff
	movk	x9, #16383, lsl #48
	sub	x8, x21, x8
	add	x8, x8, #1, lsl #12             // =4096
	cmp	x8, x9
	csel	x21, x8, x9, lo
.LBB14_3:
	adds	x0, x21, #25
	b.mi	.LBB14_10
// %bb.4:
	bl	_Znwm
	str	x21, [x0, #8]
	str	wzr, [x0, #16]
	cbz	x19, .LBB14_8
// %bb.5:
	cmp	x19, #1
	b.ne	.LBB14_7
// %bb.6:
	ldurb	w8, [x20, #24]
	sturb	w8, [x0, #24]
	b	.LBB14_8
.LBB14_7:
	mov	x21, x0
	add	x0, x0, #24
	add	x1, x20, #24
	mov	x2, x19
	bl	memcpy
	mov	x0, x21
.LBB14_8:
	adrp	x8, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x8, x8, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	cmp	x0, x8
	b.ne	.LBB14_11
.LBB14_9:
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
.LBB14_10:
	.cfi_restore_state
	bl	_ZSt17__throw_bad_allocv
.LBB14_11:
	add	x8, x0, x19
	str	wzr, [x0, #16]
	str	x19, [x0]
	strb	wzr, [x8, #24]
	b	.LBB14_9
.LBB14_12:
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end14:
	.size	_ZNSs4_Rep8_M_cloneERKSaIcEm, .Lfunc_end14-_ZNSs4_Rep8_M_cloneERKSaIcEm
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
	b.lo	.LBB15_13
// %bb.1:
	cmp	x10, x8
	mov	x19, x0
	adrp	x23, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x23, x23, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	csel	x8, x10, x8, lo
	cbz	x8, .LBB15_9
// %bb.2:
	add	x8, x9, x8
	add	x21, x9, x2
	add	x8, x8, x2
	sub	x20, x8, x21
	mov	x8, #-6                         // =0xfffffffffffffffa
	movk	x8, #16383, lsl #48
	cmp	x20, x8
	b.hs	.LBB15_14
// %bb.3:
	cmp	x20, #4040
	mov	x22, x20
	b.lo	.LBB15_5
// %bb.4:
	add	w8, w20, #57
	mov	x9, #-7                         // =0xfffffffffffffff9
	and	x8, x8, #0xfff
	movk	x9, #16383, lsl #48
	sub	x8, x20, x8
	add	x8, x8, #1, lsl #12             // =4096
	cmp	x8, x9
	csel	x22, x8, x9, lo
.LBB15_5:
	add	x0, x22, #25
	bl	_Znwm
	str	x22, [x0, #8]
	add	x22, x0, #24
	str	wzr, [x0, #16]
	cbz	x20, .LBB15_8
// %bb.6:
	cmp	x20, #1
	b.ne	.LBB15_10
// %bb.7:
	ldrb	w8, [x21]
	strb	w8, [x22]
.LBB15_8:
	cmp	x0, x23
	b.eq	.LBB15_11
	b	.LBB15_12
.LBB15_9:
	add	x22, x23, #24
	b	.LBB15_11
.LBB15_10:
	mov	x24, x0
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	bl	memcpy
	mov	x0, x24
	cmp	x0, x23
	b.ne	.LBB15_12
.LBB15_11:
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
.LBB15_12:
	.cfi_restore_state
	str	wzr, [x0, #16]
	str	x20, [x0]
	strb	wzr, [x22, x20]
	b	.LBB15_11
.LBB15_13:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.12
	add	x1, x1, :lo12:.L.str.12
	bl	_ZSt24__throw_out_of_range_fmtPKcz
.LBB15_14:
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	bl	_ZSt20__throw_length_errorPKc
.Lfunc_end15:
	.size	_ZNSsC2ERKSsmm, .Lfunc_end15-_ZNSsC2ERKSsmm
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE,"axG",@progbits,_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE,comdat
	.weak	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE // -- Begin function _ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE
	.p2align	2
	.type	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE,@function
_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE: // @_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE
	.cfi_startproc
// %bb.0:
	cbz	x1, .LBB16_10
// %bb.1:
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
	mov	x20, x1
	mov	x19, x0
	adrp	x23, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x23, x23, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	adrp	x24, __libc_single_threaded
.LBB16_2:                               // =>This Inner Loop Header: Depth=1
	ldr	x1, [x20, #24]
	mov	x0, x19
	mov	x21, x20
	bl	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE
	ldr	x8, [x20, #32]
	ldr	x20, [x20, #16]
	sub	x22, x8, #24
	cmp	x22, x23
	b.ne	.LBB16_4
.LBB16_3:                               //   in Loop: Header=BB16_2 Depth=1
	mov	x0, x21
	bl	_ZdlPv
	cbnz	x20, .LBB16_2
	b	.LBB16_9
.LBB16_4:                               //   in Loop: Header=BB16_2 Depth=1
	ldrb	w9, [x24, :lo12:__libc_single_threaded]
	cbz	w9, .LBB16_6
// %bb.5:                               //   in Loop: Header=BB16_2 Depth=1
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB16_7
.LBB16_6:                               //   in Loop: Header=BB16_2 Depth=1
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB16_7:                               //   in Loop: Header=BB16_2 Depth=1
	cmp	w0, #0
	b.gt	.LBB16_3
// %bb.8:                               //   in Loop: Header=BB16_2 Depth=1
	mov	x0, x22
	bl	_ZdlPv
	b	.LBB16_3
.LBB16_9:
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
.LBB16_10:
	ret
.Lfunc_end16:
	.size	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE, .Lfunc_end16-_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_,"axG",@progbits,_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_,comdat
	.weak	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_ // -- Begin function _ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_
	.p2align	2
	.type	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_,@function
_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_: // @_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_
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
	mov	x20, x1
	mov	x19, x0
	bl	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE24_M_get_insert_unique_posERKSs
	cbz	x1, .LBB17_8
// %bb.1:
	ldr	x23, [x20]
	mov	x21, x1
	add	x22, x19, #8
	mov	w24, #1                         // =0x1
	cbnz	x0, .LBB17_7
// %bb.2:
	cmp	x22, x21
	b.eq	.LBB17_7
// %bb.3:
	ldr	x1, [x21, #32]
	ldur	x24, [x23, #-24]
	ldur	x25, [x1, #-24]
	cmp	x25, x24
	csel	x2, x25, x24, lo
	cbz	x2, .LBB17_5
// %bb.4:
	mov	x0, x23
	bl	memcmp
                                        // kill: def $w0 killed $w0 def $x0
	cbnz	w0, .LBB17_6
.LBB17_5:
	sub	x8, x24, x25
	mov	x9, #-2147483648                // =0xffffffff80000000
	cmp	x8, x9
	csel	x8, x8, x9, gt
	mov	w9, #2147483647                 // =0x7fffffff
	cmp	x8, x9
	csel	x0, x8, x9, lt
.LBB17_6:
	lsr	w24, w0, #31
.LBB17_7:
	mov	w0, #40                         // =0x28
	bl	_Znwm
	mov	x25, x0
	adrp	x8, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x8, x8, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	add	x8, x8, #24
	str	x23, [x0, #32]
	mov	w0, w24
	mov	x1, x25
	mov	x2, x21
	mov	x3, x22
	str	x8, [x20]
	bl	_ZSt29_Rb_tree_insert_and_rebalancebPSt18_Rb_tree_node_baseS0_RS_
	ldr	x8, [x19, #40]
	mov	x0, x25
	mov	w1, #1                          // =0x1
	add	x8, x8, #1
	str	x8, [x19, #40]
.LBB17_8:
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
.Lfunc_end17:
	.size	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_, .Lfunc_end17-_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE24_M_get_insert_unique_posERKSs,"axG",@progbits,_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE24_M_get_insert_unique_posERKSs,comdat
	.weak	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE24_M_get_insert_unique_posERKSs // -- Begin function _ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE24_M_get_insert_unique_posERKSs
	.p2align	2
	.type	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE24_M_get_insert_unique_posERKSs,@function
_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE24_M_get_insert_unique_posERKSs: // @_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE24_M_get_insert_unique_posERKSs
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
	ldr	x8, [x0, #16]
	mov	x21, x0
	mov	x20, x1
	cbz	x8, .LBB18_7
// %bb.1:
	ldr	x22, [x20]
	mov	x24, #-2147483648               // =0xffffffff80000000
	mov	w25, #2147483647                // =0x7fffffff
	mov	w26, #24                        // =0x18
	mov	w27, #16                        // =0x10
	ldur	x23, [x22, #-24]
	b	.LBB18_4
.LBB18_2:                               //   in Loop: Header=BB18_4 Depth=1
	sub	x8, x23, x28
	cmp	x8, x24
	csel	x8, x8, x24, gt
	cmp	x8, x25
	csel	x0, x8, x25, lt
.LBB18_3:                               //   in Loop: Header=BB18_4 Depth=1
	cmp	w0, #0
	csel	x8, x27, x26, lt
	ldr	x8, [x19, x8]
	cbz	x8, .LBB18_6
.LBB18_4:                               // =>This Inner Loop Header: Depth=1
	ldr	x1, [x8, #32]
	mov	x19, x8
	ldur	x28, [x1, #-24]
	cmp	x28, x23
	csel	x2, x28, x23, lo
	cbz	x2, .LBB18_2
// %bb.5:                               //   in Loop: Header=BB18_4 Depth=1
	mov	x0, x22
	bl	memcmp
                                        // kill: def $w0 killed $w0 def $x0
	cbnz	w0, .LBB18_3
	b	.LBB18_2
.LBB18_6:
	mov	x22, x19
	tbz	w0, #31, .LBB18_10
	b	.LBB18_8
.LBB18_7:
	add	x19, x21, #8
.LBB18_8:
	ldr	x8, [x21, #24]
	cmp	x19, x8
	b.eq	.LBB18_14
// %bb.9:
	mov	x0, x19
	bl	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base
	mov	x22, x0
.LBB18_10:
	ldr	x0, [x22, #32]
	ldr	x1, [x20]
	ldur	x20, [x0, #-24]
	ldur	x21, [x1, #-24]
	cmp	x21, x20
	csel	x2, x21, x20, lo
	cbz	x2, .LBB18_12
// %bb.11:
	bl	memcmp
                                        // kill: def $w0 killed $w0 def $x0
	cbnz	w0, .LBB18_13
.LBB18_12:
	sub	x8, x20, x21
	mov	x9, #-2147483648                // =0xffffffff80000000
	cmp	x8, x9
	csel	x8, x8, x9, gt
	mov	w9, #2147483647                 // =0x7fffffff
	cmp	x8, x9
	csel	x0, x8, x9, lt
.LBB18_13:
	cmp	w0, #0
	csel	x19, x19, xzr, lt
	csel	x0, xzr, x22, lt
	b	.LBB18_15
.LBB18_14:
	mov	x0, xzr
.LBB18_15:
	mov	x1, x19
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
.Lfunc_end18:
	.size	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE24_M_get_insert_unique_posERKSs, .Lfunc_end18-_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE24_M_get_insert_unique_posERKSs
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE,"axG",@progbits,_ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE,comdat
	.weak	_ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE // -- Begin function _ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE
	.p2align	2
	.type	_ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE,@function
_ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE: // @_ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE
.Lfunc_begin11:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception11
// %bb.0:
	sub	sp, sp, #448
	.cfi_def_cfa_offset 448
	stp	x29, x30, [sp, #368]            // 16-byte Folded Spill
	stp	x28, x25, [sp, #384]            // 16-byte Folded Spill
	stp	x24, x23, [sp, #400]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #416]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #432]            // 16-byte Folded Spill
	add	x29, sp, #368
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
.Ltmp192:
	add	x0, sp, #16
	add	x1, sp, #8
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp193:
	b	.LBB19_3
.LBB19_2:
.Ltmp194:
	add	x0, sp, #16
	bl	_ZNSo3putEc
.Ltmp195:
.LBB19_3:
	ldr	x8, [x20]
	add	x22, sp, #16
	ldr	x23, [x8]
	ldur	x24, [x23, #-24]
	cbz	x24, .LBB19_14
// %bb.4:
	add	x25, x22, #16
	b	.LBB19_7
.LBB19_5:                               //   in Loop: Header=BB19_7 Depth=1
.Ltmp202:
	add	x0, sp, #16
	mov	w1, w21
	bl	_ZNSo3putEc
.Ltmp203:
.LBB19_6:                               //   in Loop: Header=BB19_7 Depth=1
	subs	x24, x24, #1
	add	x23, x23, #1
	b.eq	.LBB19_14
.LBB19_7:                               // =>This Inner Loop Header: Depth=1
	ldrb	w21, [x23]
	ldrb	w8, [x20, #8]
	ldrb	w1, [x20, #9]
	cmp	w21, w8
	b.eq	.LBB19_9
// %bb.8:                               //   in Loop: Header=BB19_7 Depth=1
	cmp	w21, w1
	b.ne	.LBB19_12
.LBB19_9:                               //   in Loop: Header=BB19_7 Depth=1
	ldr	x8, [sp, #16]
	strb	w1, [sp, #8]
	ldur	x8, [x8, #-24]
	ldr	x8, [x25, x8]
	cbz	x8, .LBB19_11
// %bb.10:                              //   in Loop: Header=BB19_7 Depth=1
.Ltmp196:
	add	x0, sp, #16
	add	x1, sp, #8
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp197:
	b	.LBB19_12
.LBB19_11:                              //   in Loop: Header=BB19_7 Depth=1
.Ltmp198:
	add	x0, sp, #16
	bl	_ZNSo3putEc
.Ltmp199:
.LBB19_12:                              //   in Loop: Header=BB19_7 Depth=1
	ldr	x8, [sp, #16]
	strb	w21, [sp, #8]
	ldur	x8, [x8, #-24]
	ldr	x8, [x25, x8]
	cbz	x8, .LBB19_5
// %bb.13:                              //   in Loop: Header=BB19_7 Depth=1
.Ltmp200:
	add	x0, sp, #16
	add	x1, sp, #8
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp201:
	b	.LBB19_6
.LBB19_14:
	ldrb	w1, [x20, #8]
	ldr	x8, [sp, #16]
	strb	w1, [sp, #8]
	ldur	x8, [x8, #-24]
	add	x8, x22, x8
	ldr	x8, [x8, #16]
	cbz	x8, .LBB19_16
// %bb.15:
.Ltmp205:
	add	x0, sp, #16
	add	x1, sp, #8
	mov	w2, #1                          // =0x1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp206:
	b	.LBB19_17
.LBB19_16:
.Ltmp207:
	add	x0, sp, #16
	bl	_ZNSo3putEc
.Ltmp208:
.LBB19_17:
	add	x9, sp, #16
.Ltmp210:
	add	x8, sp, #8
	add	x0, x9, #8
	bl	_ZNKSt15basic_stringbufIcSt11char_traitsIcESaIcEE3strEv
.Ltmp211:
// %bb.18:
	ldr	x1, [sp, #8]
	ldur	x2, [x1, #-24]
.Ltmp213:
	mov	x0, x19
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
.Ltmp214:
// %bb.19:
	ldr	x8, [sp, #8]
	adrp	x21, _ZNSs4_Rep20_S_empty_rep_storageE
	add	x21, x21, :lo12:_ZNSs4_Rep20_S_empty_rep_storageE
	mov	x19, x0
	sub	x20, x8, #24
	cmp	x20, x21
	b.ne	.LBB19_22
.LBB19_20:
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
	b.ne	.LBB19_24
.LBB19_21:
	adrp	x8, _ZTVSt15basic_streambufIcSt11char_traitsIcEE+16
	add	x8, x8, :lo12:_ZTVSt15basic_streambufIcSt11char_traitsIcEE+16
	add	x0, x22, #64
	str	x8, [sp, #24]
	bl	_ZNSt6localeD1Ev
	add	x0, x22, #88
	bl	_ZNSt8ios_baseD2Ev
	mov	x0, x19
	.cfi_def_cfa wsp, 448
	ldp	x20, x19, [sp, #432]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #416]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #400]            // 16-byte Folded Reload
	ldp	x28, x25, [sp, #384]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #368]            // 16-byte Folded Reload
	add	sp, sp, #448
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
.LBB19_22:
	.cfi_restore_state
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB19_26
// %bb.23:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB19_27
.LBB19_24:
	adrp	x9, __libc_single_threaded
	ldrb	w9, [x9, :lo12:__libc_single_threaded]
	cbz	w9, .LBB19_29
// %bb.25:
	ldur	w0, [x8, #-8]
	sub	w9, w0, #1
	stur	w9, [x8, #-8]
	b	.LBB19_30
.LBB19_26:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB19_27:
	cmp	w0, #0
	b.gt	.LBB19_20
// %bb.28:
	mov	x0, x20
	bl	_ZdlPv
	b	.LBB19_20
.LBB19_29:
	sub	x1, x8, #8
	mov	w0, #-1                         // =0xffffffff
	bl	__aarch64_ldadd4_acq_rel
.LBB19_30:
	cmp	w0, #0
	b.gt	.LBB19_21
// %bb.31:
	mov	x0, x20
	bl	_ZdlPv
	b	.LBB19_21
.LBB19_32:
.Ltmp215:
	mov	x19, x0
	add	x0, sp, #8
	bl	_ZNSsD2Ev
	b	.LBB19_37
.LBB19_33:
.Ltmp212:
	b	.LBB19_36
.LBB19_34:
.Ltmp209:
	b	.LBB19_36
.LBB19_35:
.Ltmp204:
.LBB19_36:
	mov	x19, x0
.LBB19_37:
	add	x0, sp, #16
	bl	_ZNSt19basic_ostringstreamIcSt11char_traitsIcESaIcEED1Ev
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end19:
	.size	_ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE, .Lfunc_end19-_ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE,"aG",@progbits,_ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE,comdat
	.p2align	2, 0x0
GCC_except_table19:
.Lexception11:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end11-.Lcst_begin11
.Lcst_begin11:
	.uleb128 .Lfunc_begin11-.Lfunc_begin11  // >> Call Site 1 <<
	.uleb128 .Ltmp192-.Lfunc_begin11        //   Call between .Lfunc_begin11 and .Ltmp192
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp192-.Lfunc_begin11        // >> Call Site 2 <<
	.uleb128 .Ltmp195-.Ltmp192              //   Call between .Ltmp192 and .Ltmp195
	.uleb128 .Ltmp209-.Lfunc_begin11        //     jumps to .Ltmp209
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp202-.Lfunc_begin11        // >> Call Site 3 <<
	.uleb128 .Ltmp201-.Ltmp202              //   Call between .Ltmp202 and .Ltmp201
	.uleb128 .Ltmp204-.Lfunc_begin11        //     jumps to .Ltmp204
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp205-.Lfunc_begin11        // >> Call Site 4 <<
	.uleb128 .Ltmp208-.Ltmp205              //   Call between .Ltmp205 and .Ltmp208
	.uleb128 .Ltmp209-.Lfunc_begin11        //     jumps to .Ltmp209
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp210-.Lfunc_begin11        // >> Call Site 5 <<
	.uleb128 .Ltmp211-.Ltmp210              //   Call between .Ltmp210 and .Ltmp211
	.uleb128 .Ltmp212-.Lfunc_begin11        //     jumps to .Ltmp212
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp213-.Lfunc_begin11        // >> Call Site 6 <<
	.uleb128 .Ltmp214-.Ltmp213              //   Call between .Ltmp213 and .Ltmp214
	.uleb128 .Ltmp215-.Lfunc_begin11        //     jumps to .Ltmp215
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp214-.Lfunc_begin11        // >> Call Site 7 <<
	.uleb128 .Lfunc_end19-.Ltmp214          //   Call between .Ltmp214 and .Lfunc_end19
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end11:
	.p2align	2, 0x0
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"old"
	.size	.L.str, 4

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"a"
	.size	.L.str.1, 2

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"b"
	.size	.L.str.2, 2

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"f.txt"
	.size	.L.str.3, 6

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"text"
	.size	.L.str.4, 5

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"a/../x"
	.size	.L.str.5, 7

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"a/f.txt"
	.size	.L.str.6, 8

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"no"
	.size	.L.str.7, 3

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"basic_string::_S_create"
	.size	.L.str.8, 24

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"basic_string::substr"
	.size	.L.str.10, 21

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"%s: __pos (which is %zu) > this->size() (which is %zu)"
	.size	.L.str.11, 55

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"basic_string::basic_string"
	.size	.L.str.12, 27

	.section	".linker-options","e",@llvm_linker_options
	.data
	.p2align	3, 0x0
.L_ZTINSt10filesystem16filesystem_errorE.DW.stub:
	.xword	_ZTINSt10filesystem16filesystem_errorE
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
	.addrsig_sym _ZTINSt10filesystem16filesystem_errorE
	.addrsig_sym _ZNSs4_Rep20_S_empty_rep_storageE

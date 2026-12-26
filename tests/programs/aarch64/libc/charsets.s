# exit: 0
	.text
	.file	"charsets.cpp"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          // -- Begin function main
.LCPI0_0:
	.xword	8                               // 0x8
	.xword	3736362149488963713             // 0x33da399430813081
	.text
	.globl	main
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
	sub	sp, sp, #848
	sub	x8, x29, #112
	sub	x9, x29, #80
	mov	x10, xzr
	add	x19, x8, #16
	sub	x8, x29, #144
	add	x23, x9, #16
	add	x24, x8, #16
	sub	x8, x29, #208
	adrp	x25, .L__const.main.texts
	add	x25, x25, :lo12:.L__const.main.texts
	add	x21, x8, #16
	sub	x8, x29, #176
	add	x8, x8, #16
	str	x8, [sp, #16]                   // 8-byte Folded Spill
	sub	x8, x29, #48
	add	x22, x8, #16
	b	.LBB0_2
.LBB0_1:                                //   in Loop: Header=BB0_2 Depth=1
	ldr	x10, [sp, #8]                   // 8-byte Folded Reload
	add	x10, x10, #8
	cmp	x10, #248
	b.eq	.LBB0_49
.LBB0_2:                                // =>This Loop Header: Depth=1
                                        //     Child Loop BB0_4 Depth 2
	adrp	x8, .L__const.main.all
	add	x8, x8, :lo12:.L__const.main.all
	mov	x20, xzr
	ldr	x28, [x8, x10]
	str	x10, [sp, #8]                   // 8-byte Folded Spill
	str	x28, [sp, #48]                  // 8-byte Folded Spill
	b	.LBB0_4
.LBB0_3:                                //   in Loop: Header=BB0_4 Depth=2
	add	x20, x20, #8
	cmp	x20, #64
	b.eq	.LBB0_1
.LBB0_4:                                //   Parent Loop BB0_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	ldr	x26, [x25, x20]
	mov	x0, x28
	adrp	x1, .L.str.13
	add	x1, x1, :lo12:.L.str.13
	bl	strcmp
	cbz	w0, .LBB0_6
// %bb.5:                               //   in Loop: Header=BB0_4 Depth=2
	mov	x0, x28
	adrp	x1, .L.str.27
	add	x1, x1, :lo12:.L.str.27
	bl	strcmp
	cmp	w0, #0
	adrp	x8, .L.str.40
	add	x8, x8, :lo12:.L.str.40
	adrp	x9, .L.str.39
	add	x9, x9, :lo12:.L.str.39
	csel	x27, x8, x9, eq
	b	.LBB0_7
.LBB0_6:                                //   in Loop: Header=BB0_4 Depth=2
	adrp	x27, .L.str.40
	add	x27, x27, :lo12:.L.str.40
.LBB0_7:                                //   in Loop: Header=BB0_4 Depth=2
	mov	x0, x27
	stur	x19, [x29, #-112]
	bl	strlen
	mov	x28, x0
	mov	x0, x19
	cmp	x28, #16
	stur	x28, [x29, #-16]
	b.lo	.LBB0_10
// %bb.8:                               //   in Loop: Header=BB0_4 Depth=2
.Ltmp0:
	sub	x0, x29, #112
	sub	x1, x29, #16
	mov	x2, xzr
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm
.Ltmp1:
// %bb.9:                               //   in Loop: Header=BB0_4 Depth=2
	ldur	x8, [x29, #-16]
	stur	x0, [x29, #-112]
	stur	x8, [x29, #-96]
.LBB0_10:                               //   in Loop: Header=BB0_4 Depth=2
	str	x26, [sp, #32]                  // 8-byte Folded Spill
	cbz	x28, .LBB0_14
// %bb.11:                              //   in Loop: Header=BB0_4 Depth=2
	cmp	x28, #1
	b.ne	.LBB0_13
// %bb.12:                              //   in Loop: Header=BB0_4 Depth=2
	ldrb	w8, [x27]
	strb	w8, [x0]
	b	.LBB0_14
.LBB0_13:                               //   in Loop: Header=BB0_4 Depth=2
	mov	x1, x27
	mov	x2, x28
	bl	memcpy
.LBB0_14:                               //   in Loop: Header=BB0_4 Depth=2
	ldr	x26, [sp, #48]                  // 8-byte Folded Reload
	ldur	x8, [x29, #-16]
	ldur	x9, [x29, #-112]
	mov	x0, x26
	stur	x8, [x29, #-104]
	strb	wzr, [x9, x8]
	bl	strlen
	mov	x4, x0
.Ltmp3:
	sub	x0, x29, #112
	mov	x1, xzr
	mov	x2, xzr
	mov	x3, x26
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm
.Ltmp4:
// %bb.15:                              //   in Loop: Header=BB0_4 Depth=2
	stur	x23, [x29, #-80]
	mov	x27, x0
	ldr	x1, [x27], #16
	cmp	x1, x27
	b.eq	.LBB0_17
// %bb.16:                              //   in Loop: Header=BB0_4 Depth=2
	ldr	x8, [x0, #16]
	stur	x1, [x29, #-80]
	stur	x8, [x29, #-64]
	ldr	x28, [x0, #8]
	b	.LBB0_18
.LBB0_17:                               //   in Loop: Header=BB0_4 Depth=2
	ldr	x28, [x0, #8]
	mov	x26, x25
	mov	x25, x24
	mov	x24, x19
	mov	x19, x22
	mov	x22, x21
	add	x2, x28, #1
	mov	x21, x0
	mov	x0, x23
	bl	memcpy
	mov	x0, x21
	mov	x21, x22
	mov	x22, x19
	mov	x19, x24
	mov	x24, x25
	mov	x25, x26
.LBB0_18:                               //   in Loop: Header=BB0_4 Depth=2
	stur	x28, [x29, #-72]
	ldr	x26, [sp, #32]                  // 8-byte Folded Reload
	stp	x27, xzr, [x0]
	ldur	x27, [x29, #-80]
	strb	wzr, [x0, #16]
	stur	x24, [x29, #-144]
	cbz	x26, .LBB0_97
// %bb.19:                              //   in Loop: Header=BB0_4 Depth=2
	mov	x0, x26
	bl	strlen
	mov	x28, x0
	mov	x0, x24
	cmp	x28, #16
	stur	x28, [x29, #-16]
	b.lo	.LBB0_22
// %bb.20:                              //   in Loop: Header=BB0_4 Depth=2
.Ltmp6:
	sub	x0, x29, #144
	sub	x1, x29, #16
	mov	x2, xzr
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm
.Ltmp7:
// %bb.21:                              //   in Loop: Header=BB0_4 Depth=2
	ldur	x8, [x29, #-16]
	stur	x0, [x29, #-144]
	stur	x8, [x29, #-128]
.LBB0_22:                               //   in Loop: Header=BB0_4 Depth=2
	cbz	x28, .LBB0_26
// %bb.23:                              //   in Loop: Header=BB0_4 Depth=2
	cmp	x28, #1
	b.ne	.LBB0_25
// %bb.24:                              //   in Loop: Header=BB0_4 Depth=2
	ldrb	w8, [x26]
	strb	w8, [x0]
	b	.LBB0_26
.LBB0_25:                               //   in Loop: Header=BB0_4 Depth=2
	mov	x1, x26
	mov	x2, x28
	bl	memcpy
.LBB0_26:                               //   in Loop: Header=BB0_4 Depth=2
	ldur	x8, [x29, #-16]
	ldur	x9, [x29, #-144]
	stur	x8, [x29, #-136]
	strb	wzr, [x9, x8]
.Ltmp9:
	sub	x8, x29, #48
	sub	x2, x29, #144
	mov	x0, x27
	adrp	x1, .L.str.41
	add	x1, x1, :lo12:.L.str.41
	mov	w3, #200                        // =0xc8
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm
.Ltmp10:
// %bb.27:                              //   in Loop: Header=BB0_4 Depth=2
	ldur	x0, [x29, #-144]
	cmp	x0, x24
	b.eq	.LBB0_29
// %bb.28:                              //   in Loop: Header=BB0_4 Depth=2
	bl	_ZdlPv
.LBB0_29:                               //   in Loop: Header=BB0_4 Depth=2
	ldur	x0, [x29, #-80]
	ldr	x28, [sp, #48]                  // 8-byte Folded Reload
	cmp	x0, x23
	b.eq	.LBB0_31
// %bb.30:                              //   in Loop: Header=BB0_4 Depth=2
	bl	_ZdlPv
.LBB0_31:                               //   in Loop: Header=BB0_4 Depth=2
	ldur	x0, [x29, #-112]
	cmp	x0, x19
	b.eq	.LBB0_33
// %bb.32:                              //   in Loop: Header=BB0_4 Depth=2
	bl	_ZdlPv
.LBB0_33:                               //   in Loop: Header=BB0_4 Depth=2
	ldur	x26, [x29, #-40]
	cbz	x26, .LBB0_47
// %bb.34:                              //   in Loop: Header=BB0_4 Depth=2
	mov	x0, x28
	adrp	x1, .L.str.42
	add	x1, x1, :lo12:.L.str.42
	mov	w2, #5                          // =0x5
	bl	strncmp
	cbz	w0, .LBB0_47
// %bb.35:                              //   in Loop: Header=BB0_4 Depth=2
	mov	x0, x28
	adrp	x1, .L.str.43
	add	x1, x1, :lo12:.L.str.43
	mov	w2, #11                         // =0xb
	bl	strncmp
	cbz	w0, .LBB0_47
// %bb.36:                              //   in Loop: Header=BB0_4 Depth=2
	ldur	x27, [x29, #-48]
	cmp	x26, #16
	stur	x21, [x29, #-208]
	stur	x26, [x29, #-80]
	b.lo	.LBB0_39
// %bb.37:                              //   in Loop: Header=BB0_4 Depth=2
.Ltmp12:
	sub	x0, x29, #208
	sub	x1, x29, #80
	mov	x2, xzr
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm
.Ltmp13:
// %bb.38:                              //   in Loop: Header=BB0_4 Depth=2
	ldur	x8, [x29, #-80]
	stur	x0, [x29, #-208]
	stur	x8, [x29, #-192]
	b	.LBB0_41
.LBB0_39:                               //   in Loop: Header=BB0_4 Depth=2
	cmp	x26, #1
	mov	x0, x21
	b.ne	.LBB0_41
// %bb.40:                              //   in Loop: Header=BB0_4 Depth=2
	ldrb	w8, [x27]
	sturb	w8, [x29, #-192]
	b	.LBB0_42
.LBB0_41:                               //   in Loop: Header=BB0_4 Depth=2
	mov	x1, x27
	mov	x2, x26
	bl	memcpy
.LBB0_42:                               //   in Loop: Header=BB0_4 Depth=2
	ldur	x8, [x29, #-80]
	ldur	x9, [x29, #-208]
	stur	x8, [x29, #-200]
	strb	wzr, [x9, x8]
.Ltmp15:
	sub	x8, x29, #176
	sub	x2, x29, #208
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	mov	x1, x28
	mov	w3, #7                          // =0x7
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm
.Ltmp16:
// %bb.43:                              //   in Loop: Header=BB0_4 Depth=2
	ldur	x0, [x29, #-176]
	ldr	x8, [sp, #16]                   // 8-byte Folded Reload
	cmp	x0, x8
	b.eq	.LBB0_45
// %bb.44:                              //   in Loop: Header=BB0_4 Depth=2
	bl	_ZdlPv
.LBB0_45:                               //   in Loop: Header=BB0_4 Depth=2
	ldur	x0, [x29, #-208]
	cmp	x0, x21
	b.eq	.LBB0_47
// %bb.46:                              //   in Loop: Header=BB0_4 Depth=2
	bl	_ZdlPv
.LBB0_47:                               //   in Loop: Header=BB0_4 Depth=2
	ldur	x0, [x29, #-48]
	cmp	x0, x22
	b.eq	.LBB0_3
// %bb.48:                              //   in Loop: Header=BB0_4 Depth=2
	bl	_ZdlPv
	b	.LBB0_3
.LBB0_49:
	add	x8, sp, #576
	mov	w9, #130                        // =0x82
	add	x19, x8, #16
	mov	w8, #1                          // =0x1
	strh	w9, [sp, #592]
	str	x19, [sp, #576]
	str	x8, [sp, #584]
.Ltmp18:
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	adrp	x1, .L.str
	add	x1, x1, :lo12:.L.str
	sub	x8, x29, #240
	add	x2, sp, #576
	mov	w3, #200                        // =0xc8
	sub	x20, x29, #240
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm
.Ltmp19:
// %bb.50:
	ldur	x0, [x29, #-240]
	add	x8, x20, #16
	cmp	x0, x8
	b.eq	.LBB0_52
// %bb.51:
	bl	_ZdlPv
.LBB0_52:
	ldr	x0, [sp, #576]
	cmp	x0, x19
	b.eq	.LBB0_54
// %bb.53:
	bl	_ZdlPv
.LBB0_54:
	add	x8, sp, #512
	mov	w9, #65377                      // =0xff61
	movk	w9, #98, lsl #16
	add	x19, x8, #16
	mov	w8, #3                          // =0x3
	str	w9, [sp, #528]
	str	x19, [sp, #512]
	str	x8, [sp, #520]
.Ltmp21:
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	adrp	x1, .L.str
	add	x1, x1, :lo12:.L.str
	add	x8, sp, #544
	add	x2, sp, #512
	mov	w3, #200                        // =0xc8
	add	x20, sp, #544
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm
.Ltmp22:
// %bb.55:
	ldr	x0, [sp, #544]
	add	x8, x20, #16
	cmp	x0, x8
	b.eq	.LBB0_57
// %bb.56:
	bl	_ZdlPv
.LBB0_57:
	ldr	x0, [sp, #512]
	cmp	x0, x19
	b.eq	.LBB0_59
// %bb.58:
	bl	_ZdlPv
.LBB0_59:
	mov	w8, #42081                      // =0xa461
	add	x9, sp, #448
	mov	w10, #41636                     // =0xa2a4
	movk	w8, #25120, lsl #16
	add	x19, x9, #16
	strh	w10, [sp, #468]
	str	w8, [sp, #464]
	mov	w8, #6                          // =0x6
	stp	x19, x8, [sp, #448]
	strb	wzr, [sp, #470]
.Ltmp24:
	adrp	x0, .L.str.46
	add	x0, x0, :lo12:.L.str.46
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	add	x8, sp, #480
	add	x2, sp, #448
	mov	w3, #200                        // =0xc8
	add	x20, sp, #480
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm
.Ltmp25:
// %bb.60:
	ldr	x0, [sp, #480]
	add	x8, x20, #16
	cmp	x0, x8
	b.eq	.LBB0_62
// %bb.61:
	bl	_ZdlPv
.LBB0_62:
	ldr	x0, [sp, #448]
	cmp	x0, x19
	b.eq	.LBB0_64
// %bb.63:
	bl	_ZdlPv
.LBB0_64:
	adrp	x9, .LCPI0_0
	add	x8, sp, #384
	strb	wzr, [sp, #408]
	ldr	q0, [x9, :lo12:.LCPI0_0]
	add	x19, x8, #16
	add	x8, sp, #137
	str	x19, [sp, #384]
	stur	q0, [x8, #255]
.Ltmp27:
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	adrp	x1, .L.str.16
	add	x1, x1, :lo12:.L.str.16
	add	x8, sp, #416
	add	x2, sp, #384
	mov	w3, #200                        // =0xc8
	add	x20, sp, #416
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm
.Ltmp28:
// %bb.65:
	ldr	x0, [sp, #416]
	add	x8, x20, #16
	cmp	x0, x8
	b.eq	.LBB0_67
// %bb.66:
	bl	_ZdlPv
.LBB0_67:
	ldr	x0, [sp, #384]
	cmp	x0, x19
	b.eq	.LBB0_69
// %bb.68:
	bl	_ZdlPv
.LBB0_69:
	add	x8, sp, #320
	mov	w9, #38886                      // =0x97e6
	movk	w9, #165, lsl #16
	add	x19, x8, #16
	mov	w8, #3                          // =0x3
	str	w9, [sp, #336]
	stp	x19, x8, [sp, #320]
.Ltmp30:
	adrp	x0, .L.str.49
	add	x0, x0, :lo12:.L.str.49
	adrp	x1, .L.str.41
	add	x1, x1, :lo12:.L.str.41
	add	x8, sp, #352
	add	x2, sp, #320
	mov	w3, #200                        // =0xc8
	add	x20, sp, #352
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm
.Ltmp31:
// %bb.70:
	ldr	x0, [sp, #352]
	add	x8, x20, #16
	cmp	x0, x8
	b.eq	.LBB0_72
// %bb.71:
	bl	_ZdlPv
.LBB0_72:
	ldr	x0, [sp, #320]
	cmp	x0, x19
	b.eq	.LBB0_74
// %bb.73:
	bl	_ZdlPv
.LBB0_74:
	add	x8, sp, #256
	strb	wzr, [sp, #272]
	add	x19, x8, #16
	stp	x19, xzr, [sp, #256]
.Ltmp33:
	adrp	x0, .L.str.51
	add	x0, x0, :lo12:.L.str.51
	adrp	x1, .L.str.41
	add	x1, x1, :lo12:.L.str.41
	add	x8, sp, #288
	add	x2, sp, #256
	mov	w3, #200                        // =0xc8
	add	x20, sp, #288
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm
.Ltmp34:
// %bb.75:
	ldr	x0, [sp, #288]
	add	x8, x20, #16
	cmp	x0, x8
	b.eq	.LBB0_77
// %bb.76:
	bl	_ZdlPv
.LBB0_77:
	ldr	x0, [sp, #256]
	cmp	x0, x19
	b.eq	.LBB0_79
// %bb.78:
	bl	_ZdlPv
.LBB0_79:
	add	x8, sp, #192
	add	x9, sp, #224
	add	x10, sp, #128
	add	x26, x8, #16
	add	x8, x9, #16
	add	x9, sp, #64
	str	x8, [sp, #8]                    // 8-byte Folded Spill
	add	x8, sp, #160
	mov	x25, xzr
	add	x20, x8, #16
	add	x8, sp, #96
	add	x27, x10, #16
	add	x22, x8, #16
	adrp	x8, .L.str.60
	add	x8, x8, :lo12:.L.str.60
	ldp	q0, q1, [x8]
	ldur	x23, [x8, #45]
	add	x19, x9, #16
	adrp	x21, .L.str.41
	add	x21, x21, :lo12:.L.str.41
	adrp	x28, .L.str.64
	add	x28, x28, :lo12:.L.str.64
	stp	q0, q1, [sp, #32]               // 32-byte Folded Spill
	ldr	q0, [x8, #32]
	str	q0, [sp, #16]                   // 16-byte Folded Spill
	b	.LBB0_81
.LBB0_80:                               //   in Loop: Header=BB0_81 Depth=1
	add	x25, x25, #8
	cmp	x25, #48
	b.eq	.LBB0_96
.LBB0_81:                               // =>This Inner Loop Header: Depth=1
	adrp	x8, .Lconstinit
	add	x8, x8, :lo12:.Lconstinit
	mov	w0, #6                          // =0x6
	ldr	x24, [x8, x25]
	mov	x1, x24
	bl	setlocale
	cmp	x0, #0
	adrp	x0, .L.str.58
	add	x0, x0, :lo12:.L.str.58
	cset	w2, ne
	mov	x1, x24
	bl	printf
	mov	w8, #53                         // =0x35
	add	x0, sp, #192
	sub	x1, x29, #48
	mov	x2, xzr
	str	x26, [sp, #192]
	stur	x8, [x29, #-48]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm
	ldp	q0, q1, [sp, #32]               // 32-byte Folded Reload
	ldur	x8, [x29, #-48]
	str	x0, [sp, #192]
	str	x8, [sp, #208]
	stp	q0, q1, [x0]
	ldr	q0, [sp, #16]                   // 16-byte Folded Reload
	str	x8, [sp, #200]
	str	q0, [x0, #32]
	stur	x23, [x0, #45]
	strb	wzr, [x0, x8]
.Ltmp36:
	add	x8, sp, #224
	add	x2, sp, #192
	adrp	x0, .L.str.59
	add	x0, x0, :lo12:.L.str.59
	mov	x1, x21
	mov	w3, #200                        // =0xc8
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm
.Ltmp37:
// %bb.82:                              //   in Loop: Header=BB0_81 Depth=1
	ldr	x0, [sp, #224]
	ldr	x8, [sp, #8]                    // 8-byte Folded Reload
	cmp	x0, x8
	b.eq	.LBB0_84
// %bb.83:                              //   in Loop: Header=BB0_81 Depth=1
	bl	_ZdlPv
.LBB0_84:                               //   in Loop: Header=BB0_81 Depth=1
	ldr	x0, [sp, #192]
	cmp	x0, x26
	b.eq	.LBB0_86
// %bb.85:                              //   in Loop: Header=BB0_81 Depth=1
	bl	_ZdlPv
.LBB0_86:                               //   in Loop: Header=BB0_81 Depth=1
	adrp	x8, .L.str.62
	add	x8, x8, :lo12:.L.str.62
	mov	w9, #58144                      // =0xe320
	ldr	x8, [x8]
	movk	w9, #36750, lsl #16
	strb	wzr, [sp, #155]
	stur	w9, [x27, #7]
	str	x8, [x27]
	mov	w8, #11                         // =0xb
	stp	x27, x8, [sp, #128]
.Ltmp39:
	add	x8, sp, #160
	add	x2, sp, #128
	adrp	x0, .L.str.61
	add	x0, x0, :lo12:.L.str.61
	mov	x1, x21
	mov	w3, #200                        // =0xc8
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm
.Ltmp40:
// %bb.87:                              //   in Loop: Header=BB0_81 Depth=1
	ldr	x0, [sp, #160]
	cmp	x0, x20
	b.eq	.LBB0_89
// %bb.88:                              //   in Loop: Header=BB0_81 Depth=1
	bl	_ZdlPv
.LBB0_89:                               //   in Loop: Header=BB0_81 Depth=1
	ldr	x0, [sp, #128]
	cmp	x0, x27
	b.eq	.LBB0_91
// %bb.90:                              //   in Loop: Header=BB0_81 Depth=1
	bl	_ZdlPv
.LBB0_91:                               //   in Loop: Header=BB0_81 Depth=1
	ldr	x8, [x28]
	ldur	x9, [x28, #6]
	strb	wzr, [sp, #94]
	str	x8, [x19]
	mov	w8, #14                         // =0xe
	stur	x9, [x19, #6]
	stp	x19, x8, [sp, #64]
.Ltmp42:
	add	x8, sp, #96
	add	x2, sp, #64
	adrp	x0, .L.str.63
	add	x0, x0, :lo12:.L.str.63
	mov	x1, x21
	mov	w3, #200                        // =0xc8
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm
.Ltmp43:
// %bb.92:                              //   in Loop: Header=BB0_81 Depth=1
	ldr	x0, [sp, #96]
	cmp	x0, x22
	b.eq	.LBB0_94
// %bb.93:                              //   in Loop: Header=BB0_81 Depth=1
	bl	_ZdlPv
.LBB0_94:                               //   in Loop: Header=BB0_81 Depth=1
	ldr	x0, [sp, #64]
	cmp	x0, x19
	b.eq	.LBB0_80
// %bb.95:                              //   in Loop: Header=BB0_81 Depth=1
	bl	_ZdlPv
	b	.LBB0_80
.LBB0_96:
	mov	w0, wzr
	add	sp, sp, #848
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
.LBB0_97:
	.cfi_restore_state
.Ltmp45:
	adrp	x0, .L.str.70
	add	x0, x0, :lo12:.L.str.70
	bl	_ZSt19__throw_logic_errorPKc
.Ltmp46:
// %bb.98:
.LBB0_99:
.Ltmp35:
	ldr	x8, [sp, #256]
	b	.LBB0_108
.LBB0_100:
.Ltmp32:
	ldr	x8, [sp, #320]
	b	.LBB0_108
.LBB0_101:
.Ltmp29:
	ldr	x8, [sp, #384]
	b	.LBB0_108
.LBB0_102:
.Ltmp26:
	ldr	x8, [sp, #448]
	b	.LBB0_108
.LBB0_103:
.Ltmp23:
	ldr	x8, [sp, #512]
	b	.LBB0_108
.LBB0_104:
.Ltmp20:
	ldr	x8, [sp, #576]
	b	.LBB0_108
.LBB0_105:
.Ltmp38:
	ldr	x8, [sp, #192]
	cmp	x8, x26
	b	.LBB0_109
.LBB0_106:
.Ltmp41:
	ldr	x8, [sp, #128]
	cmp	x8, x27
	b	.LBB0_109
.LBB0_107:
.Ltmp44:
	ldr	x8, [sp, #64]
.LBB0_108:
	cmp	x8, x19
.LBB0_109:
	mov	x20, x0
	b.eq	.LBB0_125
// %bb.110:
	mov	x0, x8
	b	.LBB0_124
.LBB0_111:
.Ltmp14:
	mov	x20, x0
	b	.LBB0_114
.LBB0_112:
.Ltmp17:
	ldur	x8, [x29, #-208]
	mov	x20, x0
	cmp	x8, x21
	b.eq	.LBB0_114
// %bb.113:
	mov	x0, x8
	bl	_ZdlPv
.LBB0_114:
	ldur	x0, [x29, #-48]
	cmp	x0, x22
	b.ne	.LBB0_124
	b	.LBB0_125
.LBB0_115:
.Ltmp8:
	mov	x20, x0
	b	.LBB0_121
.LBB0_116:
.Ltmp2:
	bl	_Unwind_Resume
.LBB0_117:
.Ltmp47:
	mov	x20, x0
	b	.LBB0_121
.LBB0_118:
.Ltmp5:
	mov	x20, x0
	b	.LBB0_123
.LBB0_119:
.Ltmp11:
	ldur	x8, [x29, #-144]
	mov	x20, x0
	cmp	x8, x24
	b.eq	.LBB0_121
// %bb.120:
	mov	x0, x8
	bl	_ZdlPv
.LBB0_121:
	ldur	x0, [x29, #-80]
	cmp	x0, x23
	b.eq	.LBB0_123
// %bb.122:
	bl	_ZdlPv
.LBB0_123:
	ldur	x0, [x29, #-112]
	cmp	x0, x19
	b.eq	.LBB0_125
.LBB0_124:
	bl	_ZdlPv
.LBB0_125:
	mov	x0, x20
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
	.uleb128 .Ltmp6-.Ltmp4                  //   Call between .Ltmp4 and .Ltmp6
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp6-.Lfunc_begin0           // >> Call Site 5 <<
	.uleb128 .Ltmp7-.Ltmp6                  //   Call between .Ltmp6 and .Ltmp7
	.uleb128 .Ltmp8-.Lfunc_begin0           //     jumps to .Ltmp8
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp7-.Lfunc_begin0           // >> Call Site 6 <<
	.uleb128 .Ltmp9-.Ltmp7                  //   Call between .Ltmp7 and .Ltmp9
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp9-.Lfunc_begin0           // >> Call Site 7 <<
	.uleb128 .Ltmp10-.Ltmp9                 //   Call between .Ltmp9 and .Ltmp10
	.uleb128 .Ltmp11-.Lfunc_begin0          //     jumps to .Ltmp11
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp12-.Lfunc_begin0          // >> Call Site 8 <<
	.uleb128 .Ltmp13-.Ltmp12                //   Call between .Ltmp12 and .Ltmp13
	.uleb128 .Ltmp14-.Lfunc_begin0          //     jumps to .Ltmp14
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp13-.Lfunc_begin0          // >> Call Site 9 <<
	.uleb128 .Ltmp15-.Ltmp13                //   Call between .Ltmp13 and .Ltmp15
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp15-.Lfunc_begin0          // >> Call Site 10 <<
	.uleb128 .Ltmp16-.Ltmp15                //   Call between .Ltmp15 and .Ltmp16
	.uleb128 .Ltmp17-.Lfunc_begin0          //     jumps to .Ltmp17
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp18-.Lfunc_begin0          // >> Call Site 11 <<
	.uleb128 .Ltmp19-.Ltmp18                //   Call between .Ltmp18 and .Ltmp19
	.uleb128 .Ltmp20-.Lfunc_begin0          //     jumps to .Ltmp20
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp21-.Lfunc_begin0          // >> Call Site 12 <<
	.uleb128 .Ltmp22-.Ltmp21                //   Call between .Ltmp21 and .Ltmp22
	.uleb128 .Ltmp23-.Lfunc_begin0          //     jumps to .Ltmp23
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp24-.Lfunc_begin0          // >> Call Site 13 <<
	.uleb128 .Ltmp25-.Ltmp24                //   Call between .Ltmp24 and .Ltmp25
	.uleb128 .Ltmp26-.Lfunc_begin0          //     jumps to .Ltmp26
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp27-.Lfunc_begin0          // >> Call Site 14 <<
	.uleb128 .Ltmp28-.Ltmp27                //   Call between .Ltmp27 and .Ltmp28
	.uleb128 .Ltmp29-.Lfunc_begin0          //     jumps to .Ltmp29
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp30-.Lfunc_begin0          // >> Call Site 15 <<
	.uleb128 .Ltmp31-.Ltmp30                //   Call between .Ltmp30 and .Ltmp31
	.uleb128 .Ltmp32-.Lfunc_begin0          //     jumps to .Ltmp32
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp33-.Lfunc_begin0          // >> Call Site 16 <<
	.uleb128 .Ltmp34-.Ltmp33                //   Call between .Ltmp33 and .Ltmp34
	.uleb128 .Ltmp35-.Lfunc_begin0          //     jumps to .Ltmp35
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp34-.Lfunc_begin0          // >> Call Site 17 <<
	.uleb128 .Ltmp36-.Ltmp34                //   Call between .Ltmp34 and .Ltmp36
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp36-.Lfunc_begin0          // >> Call Site 18 <<
	.uleb128 .Ltmp37-.Ltmp36                //   Call between .Ltmp36 and .Ltmp37
	.uleb128 .Ltmp38-.Lfunc_begin0          //     jumps to .Ltmp38
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp39-.Lfunc_begin0          // >> Call Site 19 <<
	.uleb128 .Ltmp40-.Ltmp39                //   Call between .Ltmp39 and .Ltmp40
	.uleb128 .Ltmp41-.Lfunc_begin0          //     jumps to .Ltmp41
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp42-.Lfunc_begin0          // >> Call Site 20 <<
	.uleb128 .Ltmp43-.Ltmp42                //   Call between .Ltmp42 and .Ltmp43
	.uleb128 .Ltmp44-.Lfunc_begin0          //     jumps to .Ltmp44
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp45-.Lfunc_begin0          // >> Call Site 21 <<
	.uleb128 .Ltmp46-.Ltmp45                //   Call between .Ltmp45 and .Ltmp46
	.uleb128 .Ltmp47-.Lfunc_begin0          //     jumps to .Ltmp47
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp46-.Lfunc_begin0          // >> Call Site 22 <<
	.uleb128 .Lfunc_end0-.Ltmp46            //   Call between .Ltmp46 and .Lfunc_end0
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end0:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm
	.type	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm,@function
_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm: // @_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm
.Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception1
// %bb.0:
	sub	sp, sp, #416
	.cfi_def_cfa_offset 416
	stp	x29, x30, [sp, #320]            // 16-byte Folded Spill
	stp	x28, x27, [sp, #336]            // 16-byte Folded Spill
	stp	x26, x25, [sp, #352]            // 16-byte Folded Spill
	stp	x24, x23, [sp, #368]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #384]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #400]            // 16-byte Folded Spill
	add	x29, sp, #320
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
	mov	x25, x3
	mov	x23, x2
	mov	x20, x1
	mov	x21, x0
	mov	x19, x8
	bl	iconv_open
	cmn	x0, #1
	b.eq	.LBB1_18
// %bb.1:
	mov	x9, x19
	mov	x22, x0
	strb	wzr, [x9, #16]!
	stp	x9, x20, [sp, #8]               // 16-byte Folded Spill
	stp	x9, xzr, [x19]
	ldp	x8, x9, [x23]
	stp	x9, x8, [x29, #-24]
	bl	__errno_location
	mov	x26, x0
	mov	w28, wzr
	add	x27, sp, #40
	mov	x20, #4611686018427387903       // =0x3fffffffffffffff
.LBB1_2:                                // =>This Inner Loop Header: Depth=1
	stp	x25, x27, [sp, #24]
	str	wzr, [x26]
.Ltmp48:
	sub	x1, x29, #16
	sub	x2, x29, #24
	add	x3, sp, #32
	add	x4, sp, #24
	mov	x0, x22
	bl	iconv
.Ltmp49:
// %bb.3:                               //   in Loop: Header=BB1_2 Depth=1
	mov	x23, x0
	cmn	x0, #1
	b.eq	.LBB1_5
// %bb.4:                               //   in Loop: Header=BB1_2 Depth=1
	mov	w24, wzr
	b	.LBB1_6
.LBB1_5:                                //   in Loop: Header=BB1_2 Depth=1
	ldr	w24, [x26]
.LBB1_6:                                //   in Loop: Header=BB1_2 Depth=1
	ldr	x8, [sp, #32]
	ldr	x9, [x19, #8]
	sub	x2, x8, x27
	sub	x8, x20, x9
	cmp	x8, x2
	b.lo	.LBB1_20
// %bb.7:                               //   in Loop: Header=BB1_2 Depth=1
.Ltmp50:
	add	x1, sp, #40
	mov	x0, x19
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm
.Ltmp51:
// %bb.8:                               //   in Loop: Header=BB1_2 Depth=1
	cmp	w24, #7
	b.ne	.LBB1_10
// %bb.9:                               //   in Loop: Header=BB1_2 Depth=1
	cmp	w28, #49
	add	w28, w28, #1
	b.lo	.LBB1_2
.LBB1_10:
	add	x20, sp, #40
	mov	w8, #256                        // =0x100
	stp	x8, x20, [sp, #24]
.Ltmp53:
	add	x3, sp, #32
	add	x4, sp, #24
	mov	x0, x22
	mov	x1, xzr
	mov	x2, xzr
	bl	iconv
.Ltmp54:
// %bb.11:
	ldr	x8, [sp, #32]
	ldr	x9, [x19, #8]
	mov	x10, #4611686018427387903       // =0x3fffffffffffffff
	sub	x2, x8, x20
	sub	x8, x10, x9
	cmp	x8, x2
	b.lo	.LBB1_22
// %bb.12:
.Ltmp55:
	add	x1, sp, #40
	mov	x0, x19
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm
.Ltmp56:
// %bb.13:
.Ltmp57:
	mov	x0, x22
	bl	iconv_close
.Ltmp58:
// %bb.14:
	ldr	x2, [sp, #16]                   // 8-byte Folded Reload
	adrp	x0, .L.str.66
	add	x0, x0, :lo12:.L.str.66
	mov	x1, x21
	bl	printf
	ldr	x20, [x19, #8]
	cbz	x20, .LBB1_17
// %bb.15:
	ldr	x21, [x19]
	adrp	x19, .L.str.69
	add	x19, x19, :lo12:.L.str.69
.LBB1_16:                               // =>This Inner Loop Header: Depth=1
	ldrb	w1, [x21], #1
	mov	x0, x19
	bl	printf
	subs	x20, x20, #1
	b.ne	.LBB1_16
.LBB1_17:
	ldur	x2, [x29, #-24]
	adrp	x0, .L.str.67
	add	x0, x0, :lo12:.L.str.67
	mov	w1, w23
	mov	w3, w24
	bl	printf
	b	.LBB1_19
.LBB1_18:
	bl	__errno_location
	ldr	w3, [x0]
	adrp	x0, .L.str.65
	add	x0, x0, :lo12:.L.str.65
	mov	x1, x21
	mov	x2, x20
	bl	printf
	mov	x8, x19
	strb	wzr, [x8, #16]!
	stp	x8, xzr, [x19]
.LBB1_19:
	.cfi_def_cfa wsp, 416
	ldp	x20, x19, [sp, #400]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #384]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #368]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #352]            // 16-byte Folded Reload
	ldp	x28, x27, [sp, #336]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #320]            // 16-byte Folded Reload
	add	sp, sp, #416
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
.LBB1_20:
	.cfi_restore_state
.Ltmp62:
	adrp	x0, .L.str.68
	add	x0, x0, :lo12:.L.str.68
	bl	_ZSt20__throw_length_errorPKc
.Ltmp63:
// %bb.21:
.LBB1_22:
.Ltmp59:
	adrp	x0, .L.str.68
	add	x0, x0, :lo12:.L.str.68
	bl	_ZSt20__throw_length_errorPKc
.Ltmp60:
// %bb.23:
.LBB1_24:
.Ltmp61:
	b	.LBB1_27
.LBB1_25:
.Ltmp64:
	b	.LBB1_27
.LBB1_26:
.Ltmp52:
.LBB1_27:
	mov	x20, x0
	ldr	x0, [x19]
	ldr	x8, [sp, #8]                    // 8-byte Folded Reload
	cmp	x0, x8
	b.eq	.LBB1_29
// %bb.28:
	bl	_ZdlPv
.LBB1_29:
	mov	x0, x20
	bl	_Unwind_Resume
.Lfunc_end1:
	.size	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm, .Lfunc_end1-_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEm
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
	.uleb128 .Ltmp48-.Lfunc_begin1          //   Call between .Lfunc_begin1 and .Ltmp48
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp48-.Lfunc_begin1          // >> Call Site 2 <<
	.uleb128 .Ltmp51-.Ltmp48                //   Call between .Ltmp48 and .Ltmp51
	.uleb128 .Ltmp52-.Lfunc_begin1          //     jumps to .Ltmp52
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp53-.Lfunc_begin1          // >> Call Site 3 <<
	.uleb128 .Ltmp58-.Ltmp53                //   Call between .Ltmp53 and .Ltmp58
	.uleb128 .Ltmp61-.Lfunc_begin1          //     jumps to .Ltmp61
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp62-.Lfunc_begin1          // >> Call Site 4 <<
	.uleb128 .Ltmp63-.Ltmp62                //   Call between .Ltmp62 and .Ltmp63
	.uleb128 .Ltmp64-.Lfunc_begin1          //     jumps to .Ltmp64
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp59-.Lfunc_begin1          // >> Call Site 5 <<
	.uleb128 .Ltmp60-.Ltmp59                //   Call between .Ltmp59 and .Ltmp60
	.uleb128 .Ltmp61-.Lfunc_begin1          //     jumps to .Ltmp61
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp60-.Lfunc_begin1          // >> Call Site 6 <<
	.uleb128 .Lfunc_end1-.Ltmp60            //   Call between .Ltmp60 and .Lfunc_end1
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end1:
	.p2align	2, 0x0
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"SJIS"
	.size	.L.str, 5

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"CP932"
	.size	.L.str.1, 6

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"EUC-JP"
	.size	.L.str.2, 7

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"EUC-JP-MS"
	.size	.L.str.3, 10

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"ISO-2022-JP"
	.size	.L.str.4, 12

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"ISO-2022-JP-2"
	.size	.L.str.5, 14

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"ISO-2022-JP-3"
	.size	.L.str.6, 14

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"EUC-JISX0213"
	.size	.L.str.7, 13

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"SHIFT_JISX0213"
	.size	.L.str.8, 15

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"EUC-KR"
	.size	.L.str.9, 7

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"UHC"
	.size	.L.str.10, 4

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"CP949"
	.size	.L.str.11, 6

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"JOHAB"
	.size	.L.str.12, 6

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"ISO-2022-KR"
	.size	.L.str.13, 12

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"GB2312"
	.size	.L.str.14, 7

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"GBK"
	.size	.L.str.15, 4

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"GB18030"
	.size	.L.str.16, 8

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"BIG5"
	.size	.L.str.17, 5

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"BIG5-HKSCS"
	.size	.L.str.18, 11

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"EUC-TW"
	.size	.L.str.19, 7

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"ISO-2022-CN-EXT"
	.size	.L.str.20, 16

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"UTF-7"
	.size	.L.str.21, 6

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"UTF-7-IMAP"
	.size	.L.str.22, 11

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"CP1255"
	.size	.L.str.23, 7

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"CP1258"
	.size	.L.str.24, 7

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"TCVN"
	.size	.L.str.25, 5

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	"IBM037"
	.size	.L.str.26, 7

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"IBM1390"
	.size	.L.str.27, 8

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"ISO_6937"
	.size	.L.str.28, 9

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"MACINTOSH"
	.size	.L.str.29, 10

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"KOI8-R"
	.size	.L.str.30, 7

	.type	.L__const.main.all,@object      // @__const.main.all
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.L__const.main.all:
	.xword	.L.str
	.xword	.L.str.1
	.xword	.L.str.2
	.xword	.L.str.3
	.xword	.L.str.4
	.xword	.L.str.5
	.xword	.L.str.6
	.xword	.L.str.7
	.xword	.L.str.8
	.xword	.L.str.9
	.xword	.L.str.10
	.xword	.L.str.11
	.xword	.L.str.12
	.xword	.L.str.13
	.xword	.L.str.14
	.xword	.L.str.15
	.xword	.L.str.16
	.xword	.L.str.17
	.xword	.L.str.18
	.xword	.L.str.19
	.xword	.L.str.20
	.xword	.L.str.21
	.xword	.L.str.22
	.xword	.L.str.23
	.xword	.L.str.24
	.xword	.L.str.25
	.xword	.L.str.26
	.xword	.L.str.27
	.xword	.L.str.28
	.xword	.L.str.29
	.xword	.L.str.30
	.size	.L__const.main.all, 248

	.type	.L.str.31,@object               // @.str.31
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.31:
	.asciz	"A\303\251~1\\"
	.size	.L.str.31, 7

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	"\346\227\245\346\234\254\350\252\236\343\203\206\343\202\255\343\202\271\343\203\210\343\200\201\357\276\203\357\275\275\357\276\204"
	.size	.L.str.32, 34

	.type	.L.str.33,@object               // @.str.33
.L.str.33:
	.asciz	"\355\225\234\352\265\255\354\226\264 \352\260\200\352\260\201\355\236\243"
	.size	.L.str.33, 20

	.type	.L.str.34,@object               // @.str.34
.L.str.34:
	.asciz	"\347\256\200\344\275\223\344\270\255\346\226\207"
	.size	.L.str.34, 13

	.type	.L.str.35,@object               // @.str.35
.L.str.35:
	.asciz	"\347\271\201\351\253\224\344\270\255\346\226\207\357\274\214\350\207\272\347\201\243"
	.size	.L.str.35, 22

	.type	.L.str.36,@object               // @.str.36
.L.str.36:
	.asciz	"Ti\341\272\277ng Vi\341\273\207t"
	.size	.L.str.36, 15

	.type	.L.str.37,@object               // @.str.37
.L.str.37:
	.asciz	"\327\251\326\270\327\201\327\234\327\225\326\271\327\235"
	.size	.L.str.37, 15

	.type	.L.str.38,@object               // @.str.38
.L.str.38:
	.asciz	"\320\237\321\200\320\270\320\262\320\265\321\202"
	.size	.L.str.38, 13

	.type	.L__const.main.texts,@object    // @__const.main.texts
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.L__const.main.texts:
	.xword	.L.str.31
	.xword	.L.str.32
	.xword	.L.str.33
	.xword	.L.str.34
	.xword	.L.str.35
	.xword	.L.str.36
	.xword	.L.str.37
	.xword	.L.str.38
	.size	.L__const.main.texts, 64

	.type	.L.str.39,@object               // @.str.39
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.39:
	.asciz	"//TRANSLIT"
	.size	.L.str.39, 11

	.type	.L.str.40,@object               // @.str.40
.L.str.40:
	.zero	1
	.size	.L.str.40, 1

	.type	.L.str.41,@object               // @.str.41
.L.str.41:
	.asciz	"UTF-8"
	.size	.L.str.41, 6

	.type	.L.str.42,@object               // @.str.42
.L.str.42:
	.asciz	"IBM13"
	.size	.L.str.42, 6

	.type	.L.str.43,@object               // @.str.43
.L.str.43:
	.asciz	"ISO-2022-CN"
	.size	.L.str.43, 12

	.type	.L.str.45,@object               // @.str.45
.L.str.45:
	.asciz	"a\377b"
	.size	.L.str.45, 4

	.type	.L.str.46,@object               // @.str.46
.L.str.46:
	.asciz	"UTF-8//IGNORE"
	.size	.L.str.46, 14

	.type	.L.str.47,@object               // @.str.47
.L.str.47:
	.asciz	"a\244 b\244\242"
	.size	.L.str.47, 7

	.type	.L.str.49,@object               // @.str.49
.L.str.49:
	.asciz	"ASCII"
	.size	.L.str.49, 6

	.type	.L.str.50,@object               // @.str.50
.L.str.50:
	.asciz	"\346\227\245"
	.size	.L.str.50, 4

	.type	.L.str.51,@object               // @.str.51
.L.str.51:
	.asciz	"EUC-XX"
	.size	.L.str.51, 7

	.type	.L.str.52,@object               // @.str.52
.L.str.52:
	.asciz	"C"
	.size	.L.str.52, 2

	.type	.L.str.53,@object               // @.str.53
.L.str.53:
	.asciz	"de_DE.UTF-8"
	.size	.L.str.53, 12

	.type	.L.str.54,@object               // @.str.54
.L.str.54:
	.asciz	"da_DK.UTF-8"
	.size	.L.str.54, 12

	.type	.L.str.55,@object               // @.str.55
.L.str.55:
	.asciz	"ja_JP.UTF-8"
	.size	.L.str.55, 12

	.type	.L.str.56,@object               // @.str.56
.L.str.56:
	.asciz	"ko_KR.UTF-8"
	.size	.L.str.56, 12

	.type	.L.str.57,@object               // @.str.57
.L.str.57:
	.asciz	"tr_TR.UTF-8"
	.size	.L.str.57, 12

	.type	.Lconstinit,@object             // @constinit
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.Lconstinit:
	.xword	.L.str.52
	.xword	.L.str.53
	.xword	.L.str.54
	.xword	.L.str.55
	.xword	.L.str.56
	.xword	.L.str.57
	.size	.Lconstinit, 48

	.type	.L.str.58,@object               // @.str.58
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.58:
	.asciz	"%s %d\n"
	.size	.L.str.58, 7

	.type	.L.str.59,@object               // @.str.59
.L.str.59:
	.asciz	"ASCII//TRANSLIT"
	.size	.L.str.59, 16

	.type	.L.str.60,@object               // @.str.60
.L.str.60:
	.asciz	"\303\204pfel, \303\226l f\303\274r 5 \342\202\254 \342\200\223 \342\200\236Stra\303\237e\342\200\234 \303\205 \303\246 \302\275 \342\200\246"
	.size	.L.str.60, 54

	.type	.L.str.61,@object               // @.str.61
.L.str.61:
	.asciz	"EUC-KR//TRANSLIT"
	.size	.L.str.61, 17

	.type	.L.str.62,@object               // @.str.62
.L.str.62:
	.asciz	"\353\267\201 \342\221\240 \343\216\217"
	.size	.L.str.62, 12

	.type	.L.str.63,@object               // @.str.63
.L.str.63:
	.asciz	"SJIS//TRANSLIT"
	.size	.L.str.63, 15

	.type	.L.str.64,@object               // @.str.64
.L.str.64:
	.asciz	"\345\211\245\345\244\264 \342\200\230x\342\200\231"
	.size	.L.str.64, 15

	.type	.L.str.65,@object               // @.str.65
.L.str.65:
	.asciz	"%s from %s: error %d\n"
	.size	.L.str.65, 22

	.type	.L.str.66,@object               // @.str.66
.L.str.66:
	.asciz	"%s from %s: "
	.size	.L.str.66, 13

	.type	.L.str.67,@object               // @.str.67
.L.str.67:
	.asciz	" (%d, left %zu, error %d)\n"
	.size	.L.str.67, 27

	.type	.L.str.68,@object               // @.str.68
.L.str.68:
	.asciz	"basic_string::append"
	.size	.L.str.68, 21

	.type	.L.str.69,@object               // @.str.69
.L.str.69:
	.asciz	"%02x"
	.size	.L.str.69, 5

	.type	.L.str.70,@object               // @.str.70
.L.str.70:
	.asciz	"basic_string: construction from null is not valid"
	.size	.L.str.70, 50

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

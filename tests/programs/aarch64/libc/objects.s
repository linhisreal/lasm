# exit: 0
	.text
	.file	"objects.cpp"
	.globl	_Z4morev                        // -- Begin function _Z4morev
	.p2align	2
	.type	_Z4morev,@function
_Z4morev:                               // @_Z4morev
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
	adrp	x8, calls
	adrp	x19, spare
	ldr	w9, [x8, :lo12:calls]
	ldr	x0, [x19, :lo12:spare]
	add	w9, w9, #1
	str	w9, [x8, :lo12:calls]
	cbz	x0, .LBB0_2
// %bb.1:
	bl	_ZdaPv
.LBB0_2:
	mov	x0, xzr
	str	xzr, [x19, :lo12:spare]
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZSt15set_new_handlerPFvvE
.Lfunc_end0:
	.size	_Z4morev, .Lfunc_end0-_Z4morev
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0                          // -- Begin function main
.LCPI1_0:
	.word	7                               // 0x7
	.word	3                               // 0x3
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
	sub	sp, sp, #128
	.cfi_def_cfa_offset 128
	stp	x29, x30, [sp, #48]             // 16-byte Folded Spill
	stp	x26, x25, [sp, #64]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #80]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #96]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #112]            // 16-byte Folded Spill
	add	x29, sp, #48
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
	mov	w0, #16                         // =0x10
	bl	_Znwm
	adrp	x25, alive
	adrp	x8, _ZTV6Square+16
	add	x8, x8, :lo12:_ZTV6Square+16
	ldr	w22, [x25, :lo12:alive]
	mov	w9, #3                          // =0x3
	mov	x19, x0
	str	x8, [x0]
	add	w8, w22, #1
	str	w9, [x0, #8]
	mov	w0, #32                         // =0x20
	str	w8, [x25, :lo12:alive]
	bl	_Znwm
	mov	w9, #4                          // =0x4
	add	w8, w22, #2
	mov	x20, x0
	str	w9, [x0, #8]
	adrp	x9, _ZTV5Label+16
	add	x9, x9, :lo12:_ZTV5Label+16
	str	w8, [x25, :lo12:alive]
	adrp	x8, .L.str
	add	x8, x8, :lo12:.L.str
	str	x9, [x0]
	add	x9, x9, #40
	stp	x9, x8, [x0, #16]
	mov	w0, #8                          // =0x8
	bl	_Znwm
	adrp	x8, _ZTV6Twice1+16
	add	x8, x8, :lo12:_ZTV6Twice1+16
	mov	x21, x0
	add	w2, w22, #3
	str	x8, [x0]
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	mov	w1, #26                         // =0x1a
	str	w2, [x25, :lo12:alive]
	bl	printf
	adrp	x24, _ZTI5Shape
	add	x24, x24, :lo12:_ZTI5Shape
	adrp	x2, _ZTI5Named
	add	x2, x2, :lo12:_ZTI5Named
	mov	x0, x19
	mov	x1, x24
	mov	x3, #-2                         // =0xfffffffffffffffe
	bl	__dynamic_cast
	mov	x23, x0
	adrp	x2, _ZTI6Square
	add	x2, x2, :lo12:_ZTI6Square
	mov	x0, x19
	mov	x1, x24
	mov	x3, xzr
	bl	__dynamic_cast
	mov	x22, x0
	adrp	x2, _ZTI5Label
	add	x2, x2, :lo12:_ZTI5Label
	mov	x0, x19
	mov	x1, x24
	mov	x3, xzr
	bl	__dynamic_cast
	cbz	x23, .LBB1_3
// %bb.1:
	ldr	x1, [x23, #8]
	cbz	x22, .LBB1_4
.LBB1_2:
	ldr	w2, [x22, #8]
	b	.LBB1_5
.LBB1_3:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	cbnz	x22, .LBB1_2
.LBB1_4:
	mov	w2, wzr
.LBB1_5:
	cmp	x0, x22
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	cset	w3, eq
	mov	w4, wzr
	bl	printf
	adrp	x23, _ZTI5Shape
	add	x23, x23, :lo12:_ZTI5Shape
	adrp	x2, _ZTI5Named
	add	x2, x2, :lo12:_ZTI5Named
	mov	x0, x20
	mov	x1, x23
	mov	x3, #-2                         // =0xfffffffffffffffe
	bl	__dynamic_cast
	mov	x22, x0
	adrp	x2, _ZTI6Square
	add	x2, x2, :lo12:_ZTI6Square
	mov	x0, x20
	mov	x1, x23
	mov	x3, xzr
	bl	__dynamic_cast
	mov	x24, x0
	adrp	x2, _ZTI5Label
	add	x2, x2, :lo12:_ZTI5Label
	mov	x0, x20
	mov	x1, x23
	mov	x3, xzr
	bl	__dynamic_cast
	cbz	x22, .LBB1_8
// %bb.6:
	ldr	x22, [x22, #8]
	cbz	x24, .LBB1_9
.LBB1_7:
	ldr	w23, [x24, #8]
	b	.LBB1_10
.LBB1_8:
	adrp	x22, .L.str.3
	add	x22, x22, :lo12:.L.str.3
	cbnz	x24, .LBB1_7
.LBB1_9:
	mov	w23, wzr
.LBB1_10:
	ldr	x8, [x20]
	cmp	x0, x24
	adrp	x26, _ZTS5Label
	add	x26, x26, :lo12:_ZTS5Label
	cset	w24, eq
	ldur	x8, [x8, #-8]
	ldr	x0, [x8, #8]
	cmp	x0, x26
	b.eq	.LBB1_12
// %bb.11:
	adrp	x1, _ZTS5Label
	add	x1, x1, :lo12:_ZTS5Label
	bl	strcmp
	cmp	w0, #0
	cset	w4, eq
	b	.LBB1_13
.LBB1_12:
	mov	w4, #1                          // =0x1
.LBB1_13:
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	mov	x1, x22
	mov	w2, w23
	mov	w3, w24
	bl	printf
	adrp	x24, _ZTI5Shape
	add	x24, x24, :lo12:_ZTI5Shape
	adrp	x2, _ZTI5Named
	add	x2, x2, :lo12:_ZTI5Named
	mov	x0, x21
	mov	x1, x24
	mov	x3, #-2                         // =0xfffffffffffffffe
	bl	__dynamic_cast
	mov	x22, x0
	adrp	x2, _ZTI6Square
	add	x2, x2, :lo12:_ZTI6Square
	mov	x0, x21
	mov	x1, x24
	mov	x3, xzr
	bl	__dynamic_cast
	mov	x23, x0
	adrp	x2, _ZTI5Label
	add	x2, x2, :lo12:_ZTI5Label
	mov	x0, x21
	mov	x1, x24
	mov	x3, xzr
	bl	__dynamic_cast
	cbz	x22, .LBB1_16
// %bb.14:
	ldr	x22, [x22, #8]
	cbz	x23, .LBB1_17
.LBB1_15:
	ldr	w24, [x23, #8]
	b	.LBB1_18
.LBB1_16:
	adrp	x22, .L.str.3
	add	x22, x22, :lo12:.L.str.3
	cbnz	x23, .LBB1_15
.LBB1_17:
	mov	w24, wzr
.LBB1_18:
	ldr	x8, [x21]
	cmp	x0, x23
	cset	w23, eq
	ldur	x8, [x8, #-8]
	ldr	x8, [x8, #8]
	cmp	x8, x26
	b.eq	.LBB1_20
// %bb.19:
	adrp	x1, _ZTS5Label
	add	x1, x1, :lo12:_ZTS5Label
	mov	x0, x8
	bl	strcmp
	cmp	w0, #0
	cset	w4, eq
	b	.LBB1_21
.LBB1_20:
	mov	w4, #1                          // =0x1
.LBB1_21:
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	mov	x1, x22
	mov	w2, w24
	mov	w3, w23
	bl	printf
	adrp	x1, _ZTI5Shape
	add	x1, x1, :lo12:_ZTI5Shape
	adrp	x2, _ZTI5Named
	add	x2, x2, :lo12:_ZTI5Named
	mov	x0, x20
	mov	x3, #-2                         // =0xfffffffffffffffe
	bl	__dynamic_cast
	cbz	x0, .LBB1_23
// %bb.22:
	adrp	x1, _ZTI5Named
	add	x1, x1, :lo12:_ZTI5Named
	adrp	x2, _ZTI5Shape
	add	x2, x2, :lo12:_ZTI5Shape
	mov	x3, #-2                         // =0xfffffffffffffffe
	mov	x22, x0
	bl	__dynamic_cast
	cmp	x0, x20
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	cset	w1, eq
	bl	printf
	ldr	x8, [x22]
	ldur	x8, [x8, #-16]
	add	x8, x22, x8
	b	.LBB1_24
.LBB1_23:
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	mov	w1, wzr
	bl	printf
	mov	x8, xzr
.LBB1_24:
	cmp	x8, x20
	adrp	x22, .L.str.4
	add	x22, x22, :lo12:.L.str.4
	cset	w1, eq
	mov	x0, x22
	bl	printf
	ldr	x8, [x19]
	mov	x0, x19
	ldr	x8, [x8, #8]
	blr	x8
	ldr	x8, [x20]
	mov	x0, x20
	ldr	x8, [x8, #8]
	blr	x8
	ldr	x8, [x21]
	mov	x0, x21
	ldr	x8, [x8, #8]
	blr	x8
	ldr	w1, [x25, :lo12:alive]
	mov	x0, x22
	bl	printf
	mov	w0, #48                         // =0x30
	bl	_Znwm
	mov	w9, #7                          // =0x7
	adrp	x8, _ZTV4Both+24
	add	x8, x8, :lo12:_ZTV4Both+24
	str	w9, [x0, #40]
	mov	w9, #1                          // =0x1
	add	x10, x8, #80
	mov	x20, x0
	str	w9, [x0, #8]
	mov	w9, #2                          // =0x2
	str	x8, [x0]
	add	x8, x8, #40
	mov	x19, x0
	str	x10, [x20, #32]!
	adrp	x1, _ZTI4Root
	add	x1, x1, :lo12:_ZTI4Root
	str	w9, [x0, #24]
	adrp	x2, _ZTI4Left
	add	x2, x2, :lo12:_ZTI4Left
	str	x8, [x0, #16]
	mov	x0, x20
	mov	x3, #-1                         // =0xffffffffffffffff
	bl	__dynamic_cast
	mov	x21, x0
	cbz	x0, .LBB1_26
// %bb.25:
	adrp	x1, _ZTI4Left
	add	x1, x1, :lo12:_ZTI4Left
	adrp	x2, _ZTI5Right
	add	x2, x2, :lo12:_ZTI5Right
	mov	x0, x21
	mov	x3, #-2                         // =0xfffffffffffffffe
	bl	__dynamic_cast
.LBB1_26:
	ldr	w21, [x21, #8]
	ldr	w22, [x0, #8]
	adrp	x1, _ZTI5Right
	add	x1, x1, :lo12:_ZTI5Right
	adrp	x2, _ZTI4Both
	add	x2, x2, :lo12:_ZTI4Both
	mov	w3, #16                         // =0x10
	bl	__dynamic_cast
	cmp	x0, x19
	adrp	x0, .L.str.5
	add	x0, x0, :lo12:.L.str.5
	cset	w3, eq
	mov	w1, w21
	mov	w2, w22
	bl	printf
	ldr	x8, [x19, #32]
	mov	x0, x20
	ldr	x8, [x8, #8]
	blr	x8
	ldr	w8, [x25, :lo12:alive]
	adrp	x9, _ZTV3Two+16
	add	x9, x9, :lo12:_ZTV3Two+16
	adrp	x1, _ZTI5Shape
	add	x1, x1, :lo12:_ZTI5Shape
	adrp	x2, _ZTI6Twice2
	add	x2, x2, :lo12:_ZTI6Twice2
	add	w8, w8, #2
	sub	x0, x29, #16
	str	w8, [x25, :lo12:alive]
	add	x8, x9, #40
	mov	x3, xzr
	stp	x9, x8, [x29, #-16]
	bl	__dynamic_cast
	ldr	x8, [x0]
	ldr	x8, [x8, #16]
.Ltmp0:
	blr	x8
.Ltmp1:
// %bb.27:
	mov	w19, w0
	adrp	x1, _ZTI5Shape
	add	x1, x1, :lo12:_ZTI5Shape
	adrp	x2, _ZTI6Square
	add	x2, x2, :lo12:_ZTI6Square
	sub	x0, x29, #16
	mov	x3, xzr
	bl	__dynamic_cast
	cmp	x0, #0
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	cset	w2, eq
	mov	w1, w19
	bl	printf
	adrp	x8, .LCPI1_0
	adrp	x1, _ZTI4Root
	add	x1, x1, :lo12:_ZTI4Root
	ldr	d0, [x8, :lo12:.LCPI1_0]
	adrp	x8, _ZTV6Hidden+16
	add	x8, x8, :lo12:_ZTV6Hidden+16
	adrp	x2, _ZTI6Hidden
	add	x2, x2, :lo12:_ZTI6Hidden
	add	x0, sp, #16
	mov	x3, #-2                         // =0xfffffffffffffffe
	str	x8, [sp, #16]
	str	d0, [sp, #24]
	bl	__dynamic_cast
	cmp	x0, #0
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	cset	w1, eq
	bl	printf
	mov	x21, xzr
	mov	x19, xzr
	mov	w23, wzr
	mov	w22, #2                         // =0x2
	b	.LBB1_32
.LBB1_28:                               //   in Loop: Header=BB1_32 Depth=1
	cbz	x19, .LBB1_41
.LBB1_29:                               //   in Loop: Header=BB1_32 Depth=1
	mov	x0, x19
	bl	_ZdaPv
.LBB1_30:                               //   in Loop: Header=BB1_32 Depth=1
	mov	x19, x20
.LBB1_31:                               //   in Loop: Header=BB1_32 Depth=1
	mul	w8, w21, w21
	add	x9, x21, #1
	cmp	x9, #100
	str	w8, [x19, x21, lsl #2]
	mov	x21, x9
	b.eq	.LBB1_42
.LBB1_32:                               // =>This Loop Header: Depth=1
                                        //     Child Loop BB1_38 Depth 2
                                        //     Child Loop BB1_40 Depth 2
	cmp	x21, w23, uxtw
	b.ne	.LBB1_31
// %bb.33:                              //   in Loop: Header=BB1_32 Depth=1
	lsl	w8, w21, #1
	cmp	x21, #0
	csel	w23, w22, w8, eq
	ubfiz	x0, x23, #2, #32
.Ltmp3:
	bl	_Znam
.Ltmp4:
// %bb.34:                              //   in Loop: Header=BB1_32 Depth=1
	mov	x20, x0
	cbz	x21, .LBB1_28
// %bb.35:                              //   in Loop: Header=BB1_32 Depth=1
	cmp	x21, #4
	mov	x8, xzr
	b.lo	.LBB1_40
// %bb.36:                              //   in Loop: Header=BB1_32 Depth=1
	sub	x9, x20, x19
	cmp	x9, #16
	b.lo	.LBB1_40
// %bb.37:                              //   in Loop: Header=BB1_32 Depth=1
	and	x9, x21, #0xfffffffffffffffc
	and	x8, x21, #0x7ffffffffffffffc
	mov	x10, x20
	mov	x11, x19
.LBB1_38:                               //   Parent Loop BB1_32 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	ldr	q0, [x11], #16
	subs	x9, x9, #4
	str	q0, [x10], #16
	b.ne	.LBB1_38
// %bb.39:                              //   in Loop: Header=BB1_32 Depth=1
	cmp	x21, x8
	b.eq	.LBB1_29
.LBB1_40:                               //   Parent Loop BB1_32 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	lsl	x9, x8, #2
	add	x8, x8, #1
	cmp	x21, x8
	ldr	w10, [x19, x9]
	str	w10, [x20, x9]
	b.ne	.LBB1_40
	b	.LBB1_29
.LBB1_41:                               //   in Loop: Header=BB1_32 Depth=1
	mov	w23, #2                         // =0x2
	b	.LBB1_30
.LBB1_42:
	ldr	w1, [x19, #396]
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	mov	w2, #100                        // =0x64
	bl	printf
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	mov	w1, wzr
	bl	printf
	adrp	x8, _ZTIi+8
	adrp	x9, _ZTIPKc+8
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	ldr	x20, [x8, :lo12:_ZTIi+8]
	ldr	x2, [x9, :lo12:_ZTIPKc+8]
	adrp	x3, _ZTS4Both
	add	x3, x3, :lo12:_ZTS4Both
	mov	x1, x20
	bl	printf
	adrp	x8, _ZTIj+8
	ldr	x1, [x8, :lo12:_ZTIj+8]
	cmp	x20, x1
	b.eq	.LBB1_44
// %bb.43:
	mov	x0, x20
	bl	strcmp
	cmp	w0, #0
	cset	w1, eq
	b	.LBB1_45
.LBB1_44:
	mov	w1, #1                          // =0x1
.LBB1_45:
	adrp	x20, .L.str.4
	add	x20, x20, :lo12:.L.str.4
	mov	x0, x20
	bl	printf
	mov	x8, #-101                       // =0xffffffffffffff9b
	adrp	x1, _ZSt7nothrow
	add	x1, x1, :lo12:_ZSt7nothrow
	movk	x8, #32767, lsl #48
	str	x8, [sp, #8]
	ldr	x0, [sp, #8]
	bl	_ZnamRKSt9nothrow_t
	str	x0, [sp]
	mov	x0, x20
	ldr	x8, [sp]
	cmp	x8, #0
	cset	w1, eq
	bl	printf
.Ltmp6:
	mov	w0, #100                        // =0x64
	bl	_Znam
.Ltmp7:
// %bb.46:
	adrp	x8, spare
	str	x0, [x8, :lo12:spare]
	adrp	x0, _Z4morev
	add	x0, x0, :lo12:_Z4morev
	bl	_ZSt15set_new_handlerPFvvE
	ldr	x0, [sp, #8]
	adrp	x1, _ZSt7nothrow
	add	x1, x1, :lo12:_ZSt7nothrow
	bl	_ZnamRKSt9nothrow_t
	str	x0, [sp]
	adrp	x8, calls
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	ldr	x9, [sp]
	ldr	w2, [x8, :lo12:calls]
	cmp	x9, #0
	cset	w1, eq
	bl	printf
	mov	x0, x19
	bl	_ZdaPv
	ldr	w8, [x25, :lo12:alive]
	mov	w0, wzr
	sub	w8, w8, #2
	str	w8, [x25, :lo12:alive]
	.cfi_def_cfa wsp, 128
	ldp	x20, x19, [sp, #112]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             // 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #48]             // 16-byte Folded Reload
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
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB1_47:
	.cfi_restore_state
.Ltmp8:
	mov	x20, x0
	b	.LBB1_50
.LBB1_48:
.Ltmp2:
	mov	x20, x0
	b	.LBB1_51
.LBB1_49:
.Ltmp5:
	mov	x20, x0
	cbz	x19, .LBB1_51
.LBB1_50:
	mov	x0, x19
	bl	_ZdaPv
.LBB1_51:
	ldr	w8, [x25, :lo12:alive]
	mov	x0, x20
	sub	w8, w8, #2
	str	w8, [x25, :lo12:alive]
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
	.uleb128 .Ltmp7-.Lfunc_begin0           // >> Call Site 5 <<
	.uleb128 .Lfunc_end1-.Ltmp7             //   Call between .Ltmp7 and .Lfunc_end1
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end0:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZN4RootD2Ev,"axG",@progbits,_ZN4RootD2Ev,comdat
	.weak	_ZN4RootD2Ev                    // -- Begin function _ZN4RootD2Ev
	.p2align	2
	.type	_ZN4RootD2Ev,@function
_ZN4RootD2Ev:                           // @_ZN4RootD2Ev
	.cfi_startproc
// %bb.0:
	ret
.Lfunc_end2:
	.size	_ZN4RootD2Ev, .Lfunc_end2-_ZN4RootD2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN3TwoD2Ev,"axG",@progbits,_ZN3TwoD2Ev,comdat
	.weak	_ZN3TwoD2Ev                     // -- Begin function _ZN3TwoD2Ev
	.p2align	2
	.type	_ZN3TwoD2Ev,@function
_ZN3TwoD2Ev:                            // @_ZN3TwoD2Ev
	.cfi_startproc
// %bb.0:
	adrp	x8, alive
	adrp	x10, _ZTV5Shape+16
	add	x10, x10, :lo12:_ZTV5Shape+16
	ldr	w9, [x8, :lo12:alive]
	stp	x10, x10, [x0]
	sub	w9, w9, #2
	str	w9, [x8, :lo12:alive]
	ret
.Lfunc_end3:
	.size	_ZN3TwoD2Ev, .Lfunc_end3-_ZN3TwoD2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN6SquareD0Ev,"axG",@progbits,_ZN6SquareD0Ev,comdat
	.weak	_ZN6SquareD0Ev                  // -- Begin function _ZN6SquareD0Ev
	.p2align	2
	.type	_ZN6SquareD0Ev,@function
_ZN6SquareD0Ev:                         // @_ZN6SquareD0Ev
	.cfi_startproc
// %bb.0:
	adrp	x8, alive
	ldr	w9, [x8, :lo12:alive]
	sub	w9, w9, #1
	str	w9, [x8, :lo12:alive]
	b	_ZdlPv
.Lfunc_end4:
	.size	_ZN6SquareD0Ev, .Lfunc_end4-_ZN6SquareD0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNK6Square4areaEv,"axG",@progbits,_ZNK6Square4areaEv,comdat
	.weak	_ZNK6Square4areaEv              // -- Begin function _ZNK6Square4areaEv
	.p2align	2
	.type	_ZNK6Square4areaEv,@function
_ZNK6Square4areaEv:                     // @_ZNK6Square4areaEv
	.cfi_startproc
// %bb.0:
	ldr	w8, [x0, #8]
	mul	w0, w8, w8
	ret
.Lfunc_end5:
	.size	_ZNK6Square4areaEv, .Lfunc_end5-_ZNK6Square4areaEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN5ShapeD0Ev,"axG",@progbits,_ZN5ShapeD0Ev,comdat
	.weak	_ZN5ShapeD0Ev                   // -- Begin function _ZN5ShapeD0Ev
	.p2align	2
	.type	_ZN5ShapeD0Ev,@function
_ZN5ShapeD0Ev:                          // @_ZN5ShapeD0Ev
	.cfi_startproc
// %bb.0:
	brk	#0x1
.Lfunc_end6:
	.size	_ZN5ShapeD0Ev, .Lfunc_end6-_ZN5ShapeD0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN5LabelD2Ev,"axG",@progbits,_ZN5LabelD2Ev,comdat
	.weak	_ZN5LabelD2Ev                   // -- Begin function _ZN5LabelD2Ev
	.p2align	2
	.type	_ZN5LabelD2Ev,@function
_ZN5LabelD2Ev:                          // @_ZN5LabelD2Ev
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
	ldr	x1, [x0, #24]
	adrp	x8, _ZTV5Named+16
	add	x8, x8, :lo12:_ZTV5Named+16
	mov	x19, x0
	str	x8, [x0, #16]
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	bl	printf
	adrp	x8, alive
	adrp	x10, _ZTV5Shape+16
	add	x10, x10, :lo12:_ZTV5Shape+16
	ldr	w9, [x8, :lo12:alive]
	str	x10, [x19]
	sub	w9, w9, #1
	str	w9, [x8, :lo12:alive]
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end7:
	.size	_ZN5LabelD2Ev, .Lfunc_end7-_ZN5LabelD2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN5LabelD0Ev,"axG",@progbits,_ZN5LabelD0Ev,comdat
	.weak	_ZN5LabelD0Ev                   // -- Begin function _ZN5LabelD0Ev
	.p2align	2
	.type	_ZN5LabelD0Ev,@function
_ZN5LabelD0Ev:                          // @_ZN5LabelD0Ev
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
	ldr	x1, [x0, #24]
	adrp	x8, _ZTV5Named+16
	add	x8, x8, :lo12:_ZTV5Named+16
	mov	x19, x0
	str	x8, [x0, #16]
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	bl	printf
	adrp	x8, alive
	mov	x0, x19
	ldr	w9, [x8, :lo12:alive]
	sub	w9, w9, #1
	str	w9, [x8, :lo12:alive]
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.Lfunc_end8:
	.size	_ZN5LabelD0Ev, .Lfunc_end8-_ZN5LabelD0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZThn16_N5LabelD1Ev,"axG",@progbits,_ZThn16_N5LabelD1Ev,comdat
	.weak	_ZThn16_N5LabelD1Ev             // -- Begin function _ZThn16_N5LabelD1Ev
	.p2align	2
	.type	_ZThn16_N5LabelD1Ev,@function
_ZThn16_N5LabelD1Ev:                    // @_ZThn16_N5LabelD1Ev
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
	ldr	x1, [x0, #8]
	adrp	x8, _ZTV5Named+16
	add	x8, x8, :lo12:_ZTV5Named+16
	mov	x19, x0
	str	x8, [x0]
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	bl	printf
	adrp	x8, alive
	adrp	x10, _ZTV5Shape+16
	add	x10, x10, :lo12:_ZTV5Shape+16
	ldr	w9, [x8, :lo12:alive]
	stur	x10, [x19, #-16]
	sub	w9, w9, #1
	str	w9, [x8, :lo12:alive]
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end9:
	.size	_ZThn16_N5LabelD1Ev, .Lfunc_end9-_ZThn16_N5LabelD1Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZThn16_N5LabelD0Ev,"axG",@progbits,_ZThn16_N5LabelD0Ev,comdat
	.weak	_ZThn16_N5LabelD0Ev             // -- Begin function _ZThn16_N5LabelD0Ev
	.p2align	2
	.type	_ZThn16_N5LabelD0Ev,@function
_ZThn16_N5LabelD0Ev:                    // @_ZThn16_N5LabelD0Ev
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
	adrp	x8, _ZTV5Named+16
	add	x8, x8, :lo12:_ZTV5Named+16
	ldr	x1, [x0, #8]
	sub	x19, x0, #16
	str	x8, [x0]
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	bl	printf
	adrp	x8, alive
	mov	x0, x19
	ldr	w9, [x8, :lo12:alive]
	sub	w9, w9, #1
	str	w9, [x8, :lo12:alive]
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.Lfunc_end10:
	.size	_ZThn16_N5LabelD0Ev, .Lfunc_end10-_ZThn16_N5LabelD0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN5NamedD2Ev,"axG",@progbits,_ZN5NamedD2Ev,comdat
	.weak	_ZN5NamedD2Ev                   // -- Begin function _ZN5NamedD2Ev
	.p2align	2
	.type	_ZN5NamedD2Ev,@function
_ZN5NamedD2Ev:                          // @_ZN5NamedD2Ev
	.cfi_startproc
// %bb.0:
	ldr	x1, [x0, #8]
	mov	x8, x0
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	adrp	x9, _ZTV5Named+16
	add	x9, x9, :lo12:_ZTV5Named+16
	str	x9, [x8]
	b	printf
.Lfunc_end11:
	.size	_ZN5NamedD2Ev, .Lfunc_end11-_ZN5NamedD2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN5NamedD0Ev,"axG",@progbits,_ZN5NamedD0Ev,comdat
	.weak	_ZN5NamedD0Ev                   // -- Begin function _ZN5NamedD0Ev
	.p2align	2
	.type	_ZN5NamedD0Ev,@function
_ZN5NamedD0Ev:                          // @_ZN5NamedD0Ev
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
	ldr	x1, [x0, #8]
	adrp	x8, _ZTV5Named+16
	add	x8, x8, :lo12:_ZTV5Named+16
	mov	x19, x0
	str	x8, [x0]
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	bl	printf
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	_ZdlPv
.Lfunc_end12:
	.size	_ZN5NamedD0Ev, .Lfunc_end12-_ZN5NamedD0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN6Twice1D0Ev,"axG",@progbits,_ZN6Twice1D0Ev,comdat
	.weak	_ZN6Twice1D0Ev                  // -- Begin function _ZN6Twice1D0Ev
	.p2align	2
	.type	_ZN6Twice1D0Ev,@function
_ZN6Twice1D0Ev:                         // @_ZN6Twice1D0Ev
	.cfi_startproc
// %bb.0:
	adrp	x8, alive
	ldr	w9, [x8, :lo12:alive]
	sub	w9, w9, #1
	str	w9, [x8, :lo12:alive]
	b	_ZdlPv
.Lfunc_end13:
	.size	_ZN6Twice1D0Ev, .Lfunc_end13-_ZN6Twice1D0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNK6Twice14areaEv,"axG",@progbits,_ZNK6Twice14areaEv,comdat
	.weak	_ZNK6Twice14areaEv              // -- Begin function _ZNK6Twice14areaEv
	.p2align	2
	.type	_ZNK6Twice14areaEv,@function
_ZNK6Twice14areaEv:                     // @_ZNK6Twice14areaEv
	.cfi_startproc
// %bb.0:
	mov	w0, #1                          // =0x1
	ret
.Lfunc_end14:
	.size	_ZNK6Twice14areaEv, .Lfunc_end14-_ZNK6Twice14areaEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN4BothD1Ev,"axG",@progbits,_ZN4BothD1Ev,comdat
	.weak	_ZN4BothD1Ev                    // -- Begin function _ZN4BothD1Ev
	.p2align	2
	.type	_ZN4BothD1Ev,@function
_ZN4BothD1Ev:                           // @_ZN4BothD1Ev
	.cfi_startproc
// %bb.0:
	ret
.Lfunc_end15:
	.size	_ZN4BothD1Ev, .Lfunc_end15-_ZN4BothD1Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN4BothD0Ev,"axG",@progbits,_ZN4BothD0Ev,comdat
	.weak	_ZN4BothD0Ev                    // -- Begin function _ZN4BothD0Ev
	.p2align	2
	.type	_ZN4BothD0Ev,@function
_ZN4BothD0Ev:                           // @_ZN4BothD0Ev
	.cfi_startproc
// %bb.0:
	b	_ZdlPv
.Lfunc_end16:
	.size	_ZN4BothD0Ev, .Lfunc_end16-_ZN4BothD0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZThn16_N4BothD1Ev,"axG",@progbits,_ZThn16_N4BothD1Ev,comdat
	.weak	_ZThn16_N4BothD1Ev              // -- Begin function _ZThn16_N4BothD1Ev
	.p2align	2
	.type	_ZThn16_N4BothD1Ev,@function
_ZThn16_N4BothD1Ev:                     // @_ZThn16_N4BothD1Ev
	.cfi_startproc
// %bb.0:
	ret
.Lfunc_end17:
	.size	_ZThn16_N4BothD1Ev, .Lfunc_end17-_ZThn16_N4BothD1Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZThn16_N4BothD0Ev,"axG",@progbits,_ZThn16_N4BothD0Ev,comdat
	.weak	_ZThn16_N4BothD0Ev              // -- Begin function _ZThn16_N4BothD0Ev
	.p2align	2
	.type	_ZThn16_N4BothD0Ev,@function
_ZThn16_N4BothD0Ev:                     // @_ZThn16_N4BothD0Ev
	.cfi_startproc
// %bb.0:
	sub	x0, x0, #16
	b	_ZdlPv
.Lfunc_end18:
	.size	_ZThn16_N4BothD0Ev, .Lfunc_end18-_ZThn16_N4BothD0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZTv0_n24_N4BothD1Ev,"axG",@progbits,_ZTv0_n24_N4BothD1Ev,comdat
	.weak	_ZTv0_n24_N4BothD1Ev            // -- Begin function _ZTv0_n24_N4BothD1Ev
	.p2align	2
	.type	_ZTv0_n24_N4BothD1Ev,@function
_ZTv0_n24_N4BothD1Ev:                   // @_ZTv0_n24_N4BothD1Ev
	.cfi_startproc
// %bb.0:
	ret
.Lfunc_end19:
	.size	_ZTv0_n24_N4BothD1Ev, .Lfunc_end19-_ZTv0_n24_N4BothD1Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZTv0_n24_N4BothD0Ev,"axG",@progbits,_ZTv0_n24_N4BothD0Ev,comdat
	.weak	_ZTv0_n24_N4BothD0Ev            // -- Begin function _ZTv0_n24_N4BothD0Ev
	.p2align	2
	.type	_ZTv0_n24_N4BothD0Ev,@function
_ZTv0_n24_N4BothD0Ev:                   // @_ZTv0_n24_N4BothD0Ev
	.cfi_startproc
// %bb.0:
	ldr	x8, [x0]
	ldur	x8, [x8, #-24]
	add	x0, x0, x8
	b	_ZdlPv
.Lfunc_end20:
	.size	_ZTv0_n24_N4BothD0Ev, .Lfunc_end20-_ZTv0_n24_N4BothD0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN3TwoD0Ev,"axG",@progbits,_ZN3TwoD0Ev,comdat
	.weak	_ZN3TwoD0Ev                     // -- Begin function _ZN3TwoD0Ev
	.p2align	2
	.type	_ZN3TwoD0Ev,@function
_ZN3TwoD0Ev:                            // @_ZN3TwoD0Ev
	.cfi_startproc
// %bb.0:
	adrp	x8, alive
	ldr	w9, [x8, :lo12:alive]
	sub	w9, w9, #2
	str	w9, [x8, :lo12:alive]
	b	_ZdlPv
.Lfunc_end21:
	.size	_ZN3TwoD0Ev, .Lfunc_end21-_ZN3TwoD0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZThn8_N3TwoD1Ev,"axG",@progbits,_ZThn8_N3TwoD1Ev,comdat
	.weak	_ZThn8_N3TwoD1Ev                // -- Begin function _ZThn8_N3TwoD1Ev
	.p2align	2
	.type	_ZThn8_N3TwoD1Ev,@function
_ZThn8_N3TwoD1Ev:                       // @_ZThn8_N3TwoD1Ev
	.cfi_startproc
// %bb.0:
	adrp	x8, alive
	adrp	x10, _ZTV5Shape+16
	add	x10, x10, :lo12:_ZTV5Shape+16
	ldr	w9, [x8, :lo12:alive]
	stp	x10, x10, [x0, #-8]
	sub	w9, w9, #2
	str	w9, [x8, :lo12:alive]
	ret
.Lfunc_end22:
	.size	_ZThn8_N3TwoD1Ev, .Lfunc_end22-_ZThn8_N3TwoD1Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZThn8_N3TwoD0Ev,"axG",@progbits,_ZThn8_N3TwoD0Ev,comdat
	.weak	_ZThn8_N3TwoD0Ev                // -- Begin function _ZThn8_N3TwoD0Ev
	.p2align	2
	.type	_ZThn8_N3TwoD0Ev,@function
_ZThn8_N3TwoD0Ev:                       // @_ZThn8_N3TwoD0Ev
	.cfi_startproc
// %bb.0:
	adrp	x8, alive
	sub	x0, x0, #8
	ldr	w9, [x8, :lo12:alive]
	sub	w9, w9, #2
	str	w9, [x8, :lo12:alive]
	b	_ZdlPv
.Lfunc_end23:
	.size	_ZThn8_N3TwoD0Ev, .Lfunc_end23-_ZThn8_N3TwoD0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZNK6Twice24areaEv,"axG",@progbits,_ZNK6Twice24areaEv,comdat
	.weak	_ZNK6Twice24areaEv              // -- Begin function _ZNK6Twice24areaEv
	.p2align	2
	.type	_ZNK6Twice24areaEv,@function
_ZNK6Twice24areaEv:                     // @_ZNK6Twice24areaEv
	.cfi_startproc
// %bb.0:
	mov	w0, #2                          // =0x2
	ret
.Lfunc_end24:
	.size	_ZNK6Twice24areaEv, .Lfunc_end24-_ZNK6Twice24areaEv
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN5ShapeD2Ev,"axG",@progbits,_ZN5ShapeD2Ev,comdat
	.weak	_ZN5ShapeD2Ev                   // -- Begin function _ZN5ShapeD2Ev
	.p2align	2
	.type	_ZN5ShapeD2Ev,@function
_ZN5ShapeD2Ev:                          // @_ZN5ShapeD2Ev
	.cfi_startproc
// %bb.0:
	adrp	x8, alive
	adrp	x10, _ZTV5Shape+16
	add	x10, x10, :lo12:_ZTV5Shape+16
	ldr	w9, [x8, :lo12:alive]
	str	x10, [x0]
	sub	w9, w9, #1
	str	w9, [x8, :lo12:alive]
	ret
.Lfunc_end25:
	.size	_ZN5ShapeD2Ev, .Lfunc_end25-_ZN5ShapeD2Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN6HiddenD0Ev,"axG",@progbits,_ZN6HiddenD0Ev,comdat
	.weak	_ZN6HiddenD0Ev                  // -- Begin function _ZN6HiddenD0Ev
	.p2align	2
	.type	_ZN6HiddenD0Ev,@function
_ZN6HiddenD0Ev:                         // @_ZN6HiddenD0Ev
	.cfi_startproc
// %bb.0:
	b	_ZdlPv
.Lfunc_end26:
	.size	_ZN6HiddenD0Ev, .Lfunc_end26-_ZN6HiddenD0Ev
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN6Hidden1fEv,"axG",@progbits,_ZN6Hidden1fEv,comdat
	.weak	_ZN6Hidden1fEv                  // -- Begin function _ZN6Hidden1fEv
	.p2align	2
	.type	_ZN6Hidden1fEv,@function
_ZN6Hidden1fEv:                         // @_ZN6Hidden1fEv
	.cfi_startproc
// %bb.0:
	ret
.Lfunc_end27:
	.size	_ZN6Hidden1fEv, .Lfunc_end27-_ZN6Hidden1fEv
	.cfi_endproc
                                        // -- End function
	.type	alive,@object                   // @alive
	.bss
	.globl	alive
	.p2align	2, 0x0
alive:
	.word	0                               // 0x0
	.size	alive, 4

	.type	calls,@object                   // @calls
	.globl	calls
	.p2align	2, 0x0
calls:
	.word	0                               // 0x0
	.size	calls, 4

	.type	spare,@object                   // @spare
	.globl	spare
	.p2align	3, 0x0
spare:
	.xword	0
	.size	spare, 8

	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"label"
	.size	.L.str, 6

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"%d %d\n"
	.size	.L.str.1, 7

	.type	_ZTS5Shape,@object              // @_ZTS5Shape
	.section	.rodata._ZTS5Shape,"aG",@progbits,_ZTS5Shape,comdat
	.weak	_ZTS5Shape
_ZTS5Shape:
	.asciz	"5Shape"
	.size	_ZTS5Shape, 7

	.type	_ZTI5Shape,@object              // @_ZTI5Shape
	.section	.rodata._ZTI5Shape,"aG",@progbits,_ZTI5Shape,comdat
	.weak	_ZTI5Shape
	.p2align	3, 0x0
_ZTI5Shape:
	.xword	_ZTVN10__cxxabiv117__class_type_infoE+16
	.xword	_ZTS5Shape
	.size	_ZTI5Shape, 16

	.type	_ZTS5Named,@object              // @_ZTS5Named
	.section	.rodata._ZTS5Named,"aG",@progbits,_ZTS5Named,comdat
	.weak	_ZTS5Named
_ZTS5Named:
	.asciz	"5Named"
	.size	_ZTS5Named, 7

	.type	_ZTI5Named,@object              // @_ZTI5Named
	.section	.rodata._ZTI5Named,"aG",@progbits,_ZTI5Named,comdat
	.weak	_ZTI5Named
	.p2align	3, 0x0
_ZTI5Named:
	.xword	_ZTVN10__cxxabiv117__class_type_infoE+16
	.xword	_ZTS5Named
	.size	_ZTI5Named, 16

	.type	_ZTS6Square,@object             // @_ZTS6Square
	.section	.rodata._ZTS6Square,"aG",@progbits,_ZTS6Square,comdat
	.weak	_ZTS6Square
_ZTS6Square:
	.asciz	"6Square"
	.size	_ZTS6Square, 8

	.type	_ZTI6Square,@object             // @_ZTI6Square
	.section	.rodata._ZTI6Square,"aG",@progbits,_ZTI6Square,comdat
	.weak	_ZTI6Square
	.p2align	3, 0x0
_ZTI6Square:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTS6Square
	.xword	_ZTI5Shape
	.size	_ZTI6Square, 24

	.type	_ZTS5Label,@object              // @_ZTS5Label
	.section	.rodata._ZTS5Label,"aG",@progbits,_ZTS5Label,comdat
	.weak	_ZTS5Label
_ZTS5Label:
	.asciz	"5Label"
	.size	_ZTS5Label, 7

	.type	_ZTI5Label,@object              // @_ZTI5Label
	.section	.rodata._ZTI5Label,"aG",@progbits,_ZTI5Label,comdat
	.weak	_ZTI5Label
	.p2align	3, 0x0
_ZTI5Label:
	.xword	_ZTVN10__cxxabiv121__vmi_class_type_infoE+16
	.xword	_ZTS5Label
	.word	0                               // 0x0
	.word	2                               // 0x2
	.xword	_ZTI6Square
	.xword	2                               // 0x2
	.xword	_ZTI5Named
	.xword	4098                            // 0x1002
	.size	_ZTI5Label, 56

	.type	.L.str.2,@object                // @.str.2
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.2:
	.asciz	"%s %d %d %d\n"
	.size	.L.str.2, 13

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"-"
	.size	.L.str.3, 2

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"%d\n"
	.size	.L.str.4, 4

	.type	_ZTS4Root,@object               // @_ZTS4Root
	.section	.rodata._ZTS4Root,"aG",@progbits,_ZTS4Root,comdat
	.weak	_ZTS4Root
_ZTS4Root:
	.asciz	"4Root"
	.size	_ZTS4Root, 6

	.type	_ZTI4Root,@object               // @_ZTI4Root
	.section	.rodata._ZTI4Root,"aG",@progbits,_ZTI4Root,comdat
	.weak	_ZTI4Root
	.p2align	3, 0x0
_ZTI4Root:
	.xword	_ZTVN10__cxxabiv117__class_type_infoE+16
	.xword	_ZTS4Root
	.size	_ZTI4Root, 16

	.type	_ZTS4Left,@object               // @_ZTS4Left
	.section	.rodata._ZTS4Left,"aG",@progbits,_ZTS4Left,comdat
	.weak	_ZTS4Left
_ZTS4Left:
	.asciz	"4Left"
	.size	_ZTS4Left, 6

	.type	_ZTI4Left,@object               // @_ZTI4Left
	.section	.rodata._ZTI4Left,"aG",@progbits,_ZTI4Left,comdat
	.weak	_ZTI4Left
	.p2align	3, 0x0
_ZTI4Left:
	.xword	_ZTVN10__cxxabiv121__vmi_class_type_infoE+16
	.xword	_ZTS4Left
	.word	0                               // 0x0
	.word	1                               // 0x1
	.xword	_ZTI4Root
	.xword	-6141                           // 0xffffffffffffe803
	.size	_ZTI4Left, 40

	.type	_ZTS5Right,@object              // @_ZTS5Right
	.section	.rodata._ZTS5Right,"aG",@progbits,_ZTS5Right,comdat
	.weak	_ZTS5Right
_ZTS5Right:
	.asciz	"5Right"
	.size	_ZTS5Right, 7

	.type	_ZTI5Right,@object              // @_ZTI5Right
	.section	.rodata._ZTI5Right,"aG",@progbits,_ZTI5Right,comdat
	.weak	_ZTI5Right
	.p2align	3, 0x0
_ZTI5Right:
	.xword	_ZTVN10__cxxabiv121__vmi_class_type_infoE+16
	.xword	_ZTS5Right
	.word	0                               // 0x0
	.word	1                               // 0x1
	.xword	_ZTI4Root
	.xword	-6141                           // 0xffffffffffffe803
	.size	_ZTI5Right, 40

	.type	.L.str.5,@object                // @.str.5
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.5:
	.asciz	"%d %d %d\n"
	.size	.L.str.5, 10

	.type	_ZTS4Both,@object               // @_ZTS4Both
	.section	.rodata._ZTS4Both,"aG",@progbits,_ZTS4Both,comdat
	.weak	_ZTS4Both
_ZTS4Both:
	.asciz	"4Both"
	.size	_ZTS4Both, 6

	.type	_ZTI4Both,@object               // @_ZTI4Both
	.section	.rodata._ZTI4Both,"aG",@progbits,_ZTI4Both,comdat
	.weak	_ZTI4Both
	.p2align	3, 0x0
_ZTI4Both:
	.xword	_ZTVN10__cxxabiv121__vmi_class_type_infoE+16
	.xword	_ZTS4Both
	.word	2                               // 0x2
	.word	2                               // 0x2
	.xword	_ZTI4Left
	.xword	2                               // 0x2
	.xword	_ZTI5Right
	.xword	4098                            // 0x1002
	.size	_ZTI4Both, 56

	.type	_ZTS6Twice2,@object             // @_ZTS6Twice2
	.section	.rodata._ZTS6Twice2,"aG",@progbits,_ZTS6Twice2,comdat
	.weak	_ZTS6Twice2
_ZTS6Twice2:
	.asciz	"6Twice2"
	.size	_ZTS6Twice2, 8

	.type	_ZTI6Twice2,@object             // @_ZTI6Twice2
	.section	.rodata._ZTI6Twice2,"aG",@progbits,_ZTI6Twice2,comdat
	.weak	_ZTI6Twice2
	.p2align	3, 0x0
_ZTI6Twice2:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTS6Twice2
	.xword	_ZTI5Shape
	.size	_ZTI6Twice2, 24

	.type	_ZTS6Hidden,@object             // @_ZTS6Hidden
	.section	.rodata._ZTS6Hidden,"aG",@progbits,_ZTS6Hidden,comdat
	.weak	_ZTS6Hidden
_ZTS6Hidden:
	.asciz	"6Hidden"
	.size	_ZTS6Hidden, 8

	.type	_ZTI6Hidden,@object             // @_ZTI6Hidden
	.section	.rodata._ZTI6Hidden,"aG",@progbits,_ZTI6Hidden,comdat
	.weak	_ZTI6Hidden
	.p2align	3, 0x0
_ZTI6Hidden:
	.xword	_ZTVN10__cxxabiv121__vmi_class_type_infoE+16
	.xword	_ZTS6Hidden
	.word	0                               // 0x0
	.word	1                               // 0x1
	.xword	_ZTI4Root
	.xword	0                               // 0x0
	.size	_ZTI6Hidden, 40

	.type	.L.str.6,@object                // @.str.6
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.6:
	.asciz	"%s %s %s\n"
	.size	.L.str.6, 10

	.type	_ZTV6Square,@object             // @_ZTV6Square
	.section	.rodata._ZTV6Square,"aG",@progbits,_ZTV6Square,comdat
	.weak	_ZTV6Square
	.p2align	3, 0x0
_ZTV6Square:
	.xword	0
	.xword	_ZTI6Square
	.xword	_ZN5ShapeD2Ev
	.xword	_ZN6SquareD0Ev
	.xword	_ZNK6Square4areaEv
	.size	_ZTV6Square, 40

	.type	_ZTV5Shape,@object              // @_ZTV5Shape
	.section	.rodata._ZTV5Shape,"aG",@progbits,_ZTV5Shape,comdat
	.weak	_ZTV5Shape
	.p2align	3, 0x0
_ZTV5Shape:
	.xword	0
	.xword	_ZTI5Shape
	.xword	_ZN5ShapeD2Ev
	.xword	_ZN5ShapeD0Ev
	.xword	__cxa_pure_virtual
	.size	_ZTV5Shape, 40

	.type	_ZTV5Label,@object              // @_ZTV5Label
	.section	.rodata._ZTV5Label,"aG",@progbits,_ZTV5Label,comdat
	.weak	_ZTV5Label
	.p2align	3, 0x0
_ZTV5Label:
	.xword	0
	.xword	_ZTI5Label
	.xword	_ZN5LabelD2Ev
	.xword	_ZN5LabelD0Ev
	.xword	_ZNK6Square4areaEv
	.xword	-16
	.xword	_ZTI5Label
	.xword	_ZThn16_N5LabelD1Ev
	.xword	_ZThn16_N5LabelD0Ev
	.size	_ZTV5Label, 72

	.type	_ZTV5Named,@object              // @_ZTV5Named
	.section	.rodata._ZTV5Named,"aG",@progbits,_ZTV5Named,comdat
	.weak	_ZTV5Named
	.p2align	3, 0x0
_ZTV5Named:
	.xword	0
	.xword	_ZTI5Named
	.xword	_ZN5NamedD2Ev
	.xword	_ZN5NamedD0Ev
	.size	_ZTV5Named, 32

	.type	.L.str.7,@object                // @.str.7
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.7:
	.asciz	"bye %s\n"
	.size	.L.str.7, 8

	.type	_ZTV6Twice1,@object             // @_ZTV6Twice1
	.section	.rodata._ZTV6Twice1,"aG",@progbits,_ZTV6Twice1,comdat
	.weak	_ZTV6Twice1
	.p2align	3, 0x0
_ZTV6Twice1:
	.xword	0
	.xword	_ZTI6Twice1
	.xword	_ZN5ShapeD2Ev
	.xword	_ZN6Twice1D0Ev
	.xword	_ZNK6Twice14areaEv
	.size	_ZTV6Twice1, 40

	.type	_ZTS6Twice1,@object             // @_ZTS6Twice1
	.section	.rodata._ZTS6Twice1,"aG",@progbits,_ZTS6Twice1,comdat
	.weak	_ZTS6Twice1
_ZTS6Twice1:
	.asciz	"6Twice1"
	.size	_ZTS6Twice1, 8

	.type	_ZTI6Twice1,@object             // @_ZTI6Twice1
	.section	.rodata._ZTI6Twice1,"aG",@progbits,_ZTI6Twice1,comdat
	.weak	_ZTI6Twice1
	.p2align	3, 0x0
_ZTI6Twice1:
	.xword	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.xword	_ZTS6Twice1
	.xword	_ZTI5Shape
	.size	_ZTI6Twice1, 24

	.type	_ZTV4Both,@object               // @_ZTV4Both
	.section	.rodata._ZTV4Both,"aG",@progbits,_ZTV4Both,comdat
	.weak	_ZTV4Both
	.p2align	3, 0x0
_ZTV4Both:
	.xword	32
	.xword	0
	.xword	_ZTI4Both
	.xword	_ZN4BothD1Ev
	.xword	_ZN4BothD0Ev
	.xword	16
	.xword	-16
	.xword	_ZTI4Both
	.xword	_ZThn16_N4BothD1Ev
	.xword	_ZThn16_N4BothD0Ev
	.xword	-32
	.xword	-32
	.xword	_ZTI4Both
	.xword	_ZTv0_n24_N4BothD1Ev
	.xword	_ZTv0_n24_N4BothD0Ev
	.size	_ZTV4Both, 120

	.type	_ZTV3Two,@object                // @_ZTV3Two
	.section	.rodata._ZTV3Two,"aG",@progbits,_ZTV3Two,comdat
	.weak	_ZTV3Two
	.p2align	3, 0x0
_ZTV3Two:
	.xword	0
	.xword	_ZTI3Two
	.xword	_ZN3TwoD2Ev
	.xword	_ZN3TwoD0Ev
	.xword	_ZNK6Twice14areaEv
	.xword	-8
	.xword	_ZTI3Two
	.xword	_ZThn8_N3TwoD1Ev
	.xword	_ZThn8_N3TwoD0Ev
	.xword	_ZNK6Twice24areaEv
	.size	_ZTV3Two, 80

	.type	_ZTS3Two,@object                // @_ZTS3Two
	.section	.rodata._ZTS3Two,"aG",@progbits,_ZTS3Two,comdat
	.weak	_ZTS3Two
_ZTS3Two:
	.asciz	"3Two"
	.size	_ZTS3Two, 5

	.type	_ZTI3Two,@object                // @_ZTI3Two
	.section	.rodata._ZTI3Two,"aG",@progbits,_ZTI3Two,comdat
	.weak	_ZTI3Two
	.p2align	3, 0x0
_ZTI3Two:
	.xword	_ZTVN10__cxxabiv121__vmi_class_type_infoE+16
	.xword	_ZTS3Two
	.word	1                               // 0x1
	.word	2                               // 0x2
	.xword	_ZTI6Twice1
	.xword	2                               // 0x2
	.xword	_ZTI6Twice2
	.xword	2050                            // 0x802
	.size	_ZTI3Two, 56

	.type	_ZTV6Hidden,@object             // @_ZTV6Hidden
	.section	.rodata._ZTV6Hidden,"aG",@progbits,_ZTV6Hidden,comdat
	.weak	_ZTV6Hidden
	.p2align	3, 0x0
_ZTV6Hidden:
	.xword	0
	.xword	_ZTI6Hidden
	.xword	_ZN4RootD2Ev
	.xword	_ZN6HiddenD0Ev
	.xword	_ZN6Hidden1fEv
	.size	_ZTV6Hidden, 40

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
	.addrsig_sym _Z4morev
	.addrsig_sym __gxx_personality_v0
	.addrsig_sym _Unwind_Resume
	.addrsig_sym _ZTVN10__cxxabiv117__class_type_infoE
	.addrsig_sym _ZTS5Shape
	.addrsig_sym _ZTI5Shape
	.addrsig_sym _ZTS5Named
	.addrsig_sym _ZTI5Named
	.addrsig_sym _ZTVN10__cxxabiv120__si_class_type_infoE
	.addrsig_sym _ZTS6Square
	.addrsig_sym _ZTI6Square
	.addrsig_sym _ZTVN10__cxxabiv121__vmi_class_type_infoE
	.addrsig_sym _ZTS5Label
	.addrsig_sym _ZTI5Label
	.addrsig_sym _ZTS4Root
	.addrsig_sym _ZTI4Root
	.addrsig_sym _ZTS4Left
	.addrsig_sym _ZTI4Left
	.addrsig_sym _ZTS5Right
	.addrsig_sym _ZTI5Right
	.addrsig_sym _ZTS4Both
	.addrsig_sym _ZTI4Both
	.addrsig_sym _ZTS6Twice2
	.addrsig_sym _ZTI6Twice2
	.addrsig_sym _ZTS6Hidden
	.addrsig_sym _ZTI6Hidden
	.addrsig_sym _ZSt7nothrow
	.addrsig_sym _ZTS6Twice1
	.addrsig_sym _ZTI6Twice1
	.addrsig_sym _ZTS3Two
	.addrsig_sym _ZTI3Two

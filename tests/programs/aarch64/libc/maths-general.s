	.text
	.file	"maths.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #160
	.cfi_def_cfa_offset 160
	stp	x29, x30, [sp, #80]             // 16-byte Folded Spill
	str	x25, [sp, #96]                  // 8-byte Folded Spill
	stp	x24, x23, [sp, #112]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #128]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #144]            // 16-byte Folded Spill
	add	x29, sp, #80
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
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	bl	printf
	mov	x23, xzr
	adrp	x22, values
	add	x22, x22, :lo12:values
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, x23]
	bl	sin
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_4
// %bb.2:                               //   in Loop: Header=BB0_1 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_3:                                //   in Loop: Header=BB0_1 Depth=1
	add	x23, x23, #8
	cmp	x23, #144
	b.ne	.LBB0_1
	b	.LBB0_5
.LBB0_4:                                //   in Loop: Header=BB0_1 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_3
.LBB0_5:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	mov	x1, xzr
	mov	x0, x19
	bl	printf
	mov	x0, x19
	mov	x1, #-9223372036854775808       // =0x8000000000000000
	bl	printf
	mov	x1, #2684354560                 // =0xa0000000
	mov	x0, x19
	movk	x1, #59853, lsl #32
	movk	x1, #16338, lsl #48
	bl	printf
	mov	x1, #1610612736                 // =0x60000000
	mov	x0, x19
	movk	x1, #40302, lsl #32
	movk	x1, #49124, lsl #48
	bl	printf
	mov	x1, #2147483648                 // =0x80000000
	mov	x0, x19
	movk	x1, #60756, lsl #32
	movk	x1, #16362, lsl #48
	bl	printf
	mov	x1, #2684354560                 // =0xa0000000
	mov	x0, x19
	movk	x1, #60282, lsl #32
	movk	x1, #16367, lsl #48
	bl	printf
	mov	x1, #42533061132288             // =0x26af00000000
	mov	x0, x19
	movk	x1, #49123, lsl #48
	bl	printf
	mov	x1, #115032109088768            // =0x689f00000000
	mov	x0, x19
	movk	x1, #49121, lsl #48
	bl	printf
	mov	x1, #2684354560                 // =0xa0000000
	mov	x0, x19
	movk	x1, #64852, lsl #32
	movk	x1, #16307, lsl #48
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	bl	printf
	mov	x23, xzr
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_6:                                // =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, x23]
	bl	cos
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_9
// %bb.7:                               //   in Loop: Header=BB0_6 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_8:                                //   in Loop: Header=BB0_6 Depth=1
	add	x23, x23, #8
	cmp	x23, #144
	b.ne	.LBB0_6
	b	.LBB0_10
.LBB0_9:                                //   in Loop: Header=BB0_6 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_8
.LBB0_10:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	mov	x1, #4607182418800017408        // =0x3ff0000000000000
	mov	x0, x19
	bl	printf
	mov	x0, x19
	mov	x1, #4607182418800017408        // =0x3ff0000000000000
	bl	printf
	mov	x1, #3758096384                 // =0xe0000000
	mov	x0, x19
	movk	x1, #37405, lsl #32
	movk	x1, #16366, lsl #48
	bl	printf
	mov	x1, #1610612736                 // =0x60000000
	mov	x0, x19
	movk	x1, #31126, lsl #32
	movk	x1, #16360, lsl #48
	bl	printf
	mov	x1, #81535659147264             // =0x4a2800000000
	mov	x0, x19
	movk	x1, #16353, lsl #48
	bl	printf
	mov	x1, #1073741824                 // =0x40000000
	mov	x0, x19
	movk	x1, #7125, lsl #32
	movk	x1, #16306, lsl #48
	bl	printf
	mov	x1, #3758096384                 // =0xe0000000
	mov	x0, x19
	movk	x1, #41719, lsl #32
	movk	x1, #49129, lsl #48
	bl	printf
	mov	x1, #2147483648                 // =0x80000000
	mov	x0, x19
	movk	x1, #55724, lsl #32
	movk	x1, #49130, lsl #48
	bl	printf
	mov	x1, #3758096384                 // =0xe0000000
	mov	x0, x19
	movk	x1, #59132, lsl #32
	movk	x1, #49135, lsl #48
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	bl	printf
	mov	x23, xzr
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_11:                               // =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, x23]
	bl	tan
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_14
// %bb.12:                              //   in Loop: Header=BB0_11 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_13:                               //   in Loop: Header=BB0_11 Depth=1
	add	x23, x23, #8
	cmp	x23, #144
	b.ne	.LBB0_11
	b	.LBB0_15
.LBB0_14:                               //   in Loop: Header=BB0_11 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_13
.LBB0_15:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	mov	x1, xzr
	mov	x0, x19
	bl	printf
	mov	x0, x19
	mov	x1, #-9223372036854775808       // =0x8000000000000000
	bl	printf
	mov	x1, #1610612736                 // =0x60000000
	mov	x0, x19
	movk	x1, #52266, lsl #32
	movk	x1, #16339, lsl #48
	bl	printf
	mov	x1, #3221225472                 // =0xc0000000
	mov	x0, x19
	movk	x1, #62470, lsl #32
	movk	x1, #49130, lsl #48
	bl	printf
	mov	x1, #1610612736                 // =0x60000000
	mov	x0, x19
	movk	x1, #60196, lsl #32
	movk	x1, #16376, lsl #48
	bl	printf
	mov	x1, #1610612736                 // =0x60000000
	mov	x0, x19
	movk	x1, #13293, lsl #32
	movk	x1, #16428, lsl #48
	bl	printf
	mov	x1, #1073741824                 // =0x40000000
	mov	x0, x19
	movk	x1, #59291, lsl #32
	movk	x1, #16359, lsl #48
	bl	printf
	mov	x1, #1073741824                 // =0x40000000
	mov	x0, x19
	movk	x1, #48991, lsl #32
	movk	x1, #16356, lsl #48
	bl	printf
	mov	x1, #3221225472                 // =0xc0000000
	mov	x0, x19
	movk	x1, #3328, lsl #32
	movk	x1, #49076, lsl #48
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.5
	add	x0, x0, :lo12:.L.str.5
	bl	printf
	mov	x23, xzr
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_16:                               // =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, x23]
	bl	asin
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_19
// %bb.17:                              //   in Loop: Header=BB0_16 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_18:                               //   in Loop: Header=BB0_16 Depth=1
	add	x23, x23, #8
	cmp	x23, #144
	b.ne	.LBB0_16
	b	.LBB0_20
.LBB0_19:                               //   in Loop: Header=BB0_16 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_18
.LBB0_20:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	mov	x1, xzr
	mov	x0, x19
	bl	printf
	mov	x0, x19
	mov	x1, #-9223372036854775808       // =0x8000000000000000
	bl	printf
	mov	x1, #2684354560                 // =0xa0000000
	mov	x0, x19
	movk	x1, #32789, lsl #32
	movk	x1, #16339, lsl #48
	bl	printf
	mov	x1, #1610612736                 // =0x60000000
	mov	x0, x19
	movk	x1, #53262, lsl #32
	movk	x1, #49128, lsl #48
	bl	printf
	mov	x1, #1610612736                 // =0x60000000
	mov	x0, x19
	movk	x1, #8699, lsl #32
	movk	x1, #16377, lsl #48
	bl	printf
	mov	w0, #1069547520                 // =0x3fc00000
	bl	asinf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_411
// %bb.21:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_22:
	mov	w0, #-1071644672                // =0xc0200000
	bl	asinf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_412
// %bb.23:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_24:
	mov	w0, #1092616192                 // =0x41200000
	bl	asinf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_413
// %bb.25:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_26:
	mov	w0, #21035                      // =0x522b
	movk	w0, #17562, lsl #16
	bl	asinf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_414
// %bb.27:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_28:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	bl	printf
	mov	x23, xzr
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_29:                               // =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, x23]
	bl	acos
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_32
// %bb.30:                              //   in Loop: Header=BB0_29 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_31:                               //   in Loop: Header=BB0_29 Depth=1
	add	x23, x23, #8
	cmp	x23, #144
	b.ne	.LBB0_29
	b	.LBB0_33
.LBB0_32:                               //   in Loop: Header=BB0_29 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_31
.LBB0_33:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	mov	x20, #1610612736                // =0x60000000
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	movk	x20, #8699, lsl #32
	mov	x0, x19
	movk	x20, #16377, lsl #48
	mov	x1, x20
	bl	printf
	mov	x0, x19
	mov	x1, x20
	bl	printf
	mov	x1, #3758096384                 // =0xe0000000
	mov	x0, x19
	movk	x1, #16885, lsl #32
	movk	x1, #16372, lsl #48
	bl	printf
	mov	x1, #1073741824                 // =0x40000000
	mov	x0, x19
	movk	x1, #50433, lsl #32
	movk	x1, #16386, lsl #48
	bl	printf
	mov	x0, x19
	mov	x1, xzr
	bl	printf
	mov	w0, #1069547520                 // =0x3fc00000
	bl	acosf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_415
// %bb.34:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_35:
	mov	w0, #-1071644672                // =0xc0200000
	bl	acosf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_416
// %bb.36:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_37:
	mov	w0, #1092616192                 // =0x41200000
	bl	acosf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_417
// %bb.38:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_39:
	mov	w0, #21035                      // =0x522b
	movk	w0, #17562, lsl #16
	bl	acosf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_418
// %bb.40:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_41:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	bl	printf
	mov	x23, xzr
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_42:                               // =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, x23]
	bl	atan
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_45
// %bb.43:                              //   in Loop: Header=BB0_42 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_44:                               //   in Loop: Header=BB0_42 Depth=1
	add	x23, x23, #8
	cmp	x23, #144
	b.ne	.LBB0_42
	b	.LBB0_46
.LBB0_45:                               //   in Loop: Header=BB0_42 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_44
.LBB0_46:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	mov	x1, xzr
	mov	x0, x19
	bl	printf
	mov	x0, x19
	mov	x1, #-9223372036854775808       // =0x8000000000000000
	bl	printf
	mov	x1, #2147483648                 // =0x80000000
	mov	x0, x19
	movk	x1, #42810, lsl #32
	movk	x1, #16338, lsl #48
	bl	printf
	mov	x1, #536870912                  // =0x20000000
	mov	x0, x19
	movk	x1, #35601, lsl #32
	movk	x1, #49123, lsl #48
	bl	printf
	mov	x1, #1610612736                 // =0x60000000
	mov	x0, x19
	movk	x1, #8699, lsl #32
	movk	x1, #16361, lsl #48
	bl	printf
	mov	x1, #3758096384                 // =0xe0000000
	mov	x0, x19
	movk	x1, #29451, lsl #32
	movk	x1, #16367, lsl #48
	bl	printf
	mov	x1, #2147483648                 // =0x80000000
	mov	x0, x19
	movk	x1, #2925, lsl #32
	movk	x1, #49139, lsl #48
	bl	printf
	mov	x1, #536870912                  // =0x20000000
	mov	x0, x19
	movk	x1, #35261, lsl #32
	movk	x1, #16375, lsl #48
	bl	printf
	mov	x1, #33715493273600             // =0x1eaa00000000
	mov	x0, x19
	movk	x1, #16377, lsl #48
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	bl	printf
	mov	x23, xzr
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_47:                               // =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, x23]
	bl	sinh
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_50
// %bb.48:                              //   in Loop: Header=BB0_47 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_49:                               //   in Loop: Header=BB0_47 Depth=1
	add	x23, x23, #8
	cmp	x23, #144
	b.ne	.LBB0_47
	b	.LBB0_51
.LBB0_50:                               //   in Loop: Header=BB0_47 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_49
.LBB0_51:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	mov	x1, xzr
	mov	x0, x19
	bl	printf
	mov	x0, x19
	mov	x1, #-9223372036854775808       // =0x8000000000000000
	bl	printf
	mov	x1, #3221225472                 // =0xc0000000
	mov	x0, x19
	movk	x1, #32066, lsl #32
	movk	x1, #16339, lsl #48
	bl	printf
	mov	x1, #1073741824                 // =0x40000000
	mov	x0, x19
	movk	x1, #18001, lsl #32
	movk	x1, #49128, lsl #48
	bl	printf
	mov	x1, #3221225472                 // =0xc0000000
	mov	x0, x19
	movk	x1, #52639, lsl #32
	movk	x1, #16370, lsl #48
	bl	printf
	mov	x1, #2684354560                 // =0xa0000000
	mov	x0, x19
	movk	x1, #2243, lsl #32
	movk	x1, #16385, lsl #48
	bl	printf
	mov	x1, #3221225472                 // =0xc0000000
	mov	x0, x19
	movk	x1, #13160, lsl #32
	movk	x1, #49176, lsl #48
	bl	printf
	mov	x1, #3221225472                 // =0xc0000000
	mov	x0, x19
	movk	x1, #33437, lsl #32
	movk	x1, #16581, lsl #48
	bl	printf
	mov	w0, #21035                      // =0x522b
	movk	w0, #17562, lsl #16
	bl	sinhf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_419
// %bb.52:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_53:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.9
	add	x0, x0, :lo12:.L.str.9
	bl	printf
	mov	x23, xzr
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_54:                               // =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, x23]
	bl	cosh
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_57
// %bb.55:                              //   in Loop: Header=BB0_54 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_56:                               //   in Loop: Header=BB0_54 Depth=1
	add	x23, x23, #8
	cmp	x23, #144
	b.ne	.LBB0_54
	b	.LBB0_58
.LBB0_57:                               //   in Loop: Header=BB0_54 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_56
.LBB0_58:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	mov	x1, #4607182418800017408        // =0x3ff0000000000000
	mov	x0, x19
	bl	printf
	mov	x0, x19
	mov	x1, #4607182418800017408        // =0x3ff0000000000000
	bl	printf
	mov	x1, #3758096384                 // =0xe0000000
	mov	x0, x19
	movk	x1, #47540, lsl #32
	movk	x1, #16368, lsl #48
	bl	printf
	mov	x1, #536870912                  // =0x20000000
	mov	x0, x19
	movk	x1, #5420, lsl #32
	movk	x1, #16372, lsl #48
	bl	printf
	mov	x1, #1610612736                 // =0x60000000
	mov	x0, x19
	movk	x1, #45173, lsl #32
	movk	x1, #16376, lsl #48
	bl	printf
	mov	x1, #536870912                  // =0x20000000
	mov	x0, x19
	movk	x1, #53692, lsl #32
	movk	x1, #16386, lsl #48
	bl	printf
	mov	x1, #3758096384                 // =0xe0000000
	mov	x0, x19
	movk	x1, #34678, lsl #32
	movk	x1, #16408, lsl #48
	bl	printf
	mov	x1, #3758096384                 // =0xe0000000
	mov	x0, x19
	movk	x1, #33437, lsl #32
	movk	x1, #16581, lsl #48
	bl	printf
	mov	w0, #21035                      // =0x522b
	movk	w0, #17562, lsl #16
	bl	coshf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_420
// %bb.59:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_60:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.10
	add	x0, x0, :lo12:.L.str.10
	bl	printf
	mov	x23, xzr
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_61:                               // =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, x23]
	bl	tanh
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_64
// %bb.62:                              //   in Loop: Header=BB0_61 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_63:                               //   in Loop: Header=BB0_61 Depth=1
	add	x23, x23, #8
	cmp	x23, #144
	b.ne	.LBB0_61
	b	.LBB0_65
.LBB0_64:                               //   in Loop: Header=BB0_61 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_63
.LBB0_65:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	mov	w0, wzr
	bl	tanhf
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	mov	x1, xzr
	mov	x0, x19
	bl	printf
	mov	w0, #-2147483648                // =0x80000000
	bl	tanhf
	mov	x0, x19
	mov	x1, #-9223372036854775808       // =0x8000000000000000
	bl	printf
	mov	w0, #39322                      // =0x999a
	movk	w0, #16025, lsl #16
	bl	tanhf
	mov	x1, #3221225472                 // =0xc0000000
	mov	x0, x19
	movk	x1, #42205, lsl #32
	movk	x1, #16338, lsl #48
	bl	printf
	mov	w0, #13107                      // =0x3333
	movk	w0, #48947, lsl #16
	bl	tanhf
	mov	x1, #536870912                  // =0x20000000
	mov	x0, x19
	movk	x1, #22267, lsl #32
	movk	x1, #49123, lsl #48
	bl	printf
	mov	w0, #1065353216                 // =0x3f800000
	bl	tanhf
	mov	x1, #3221225472                 // =0xc0000000
	mov	x0, x19
	movk	x1, #24314, lsl #32
	movk	x1, #16360, lsl #48
	bl	printf
	mov	w0, #1069547520                 // =0x3fc00000
	bl	tanhf
	mov	x1, #2147483648                 // =0x80000000
	mov	x0, x19
	movk	x1, #63225, lsl #32
	movk	x1, #16364, lsl #48
	bl	printf
	mov	w0, #-1071644672                // =0xc0200000
	bl	tanhf
	mov	x1, #536870912                  // =0x20000000
	mov	x0, x19
	movk	x1, #37464, lsl #32
	movk	x1, #49135, lsl #48
	bl	printf
	mov	w0, #1092616192                 // =0x41200000
	bl	tanhf
	mov	x0, x19
	mov	x1, #4607182418800017408        // =0x3ff0000000000000
	bl	printf
	mov	w0, #21035                      // =0x522b
	movk	w0, #17562, lsl #16
	bl	tanhf
	mov	x0, x19
	mov	x1, #4607182418800017408        // =0x3ff0000000000000
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	bl	printf
	mov	x23, xzr
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_66:                               // =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, x23]
	bl	asinh
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_69
// %bb.67:                              //   in Loop: Header=BB0_66 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_68:                               //   in Loop: Header=BB0_66 Depth=1
	add	x23, x23, #8
	cmp	x23, #144
	b.ne	.LBB0_66
	b	.LBB0_70
.LBB0_69:                               //   in Loop: Header=BB0_66 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_68
.LBB0_70:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	mov	w0, wzr
	bl	asinhf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_421
// %bb.71:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_72:
	mov	w0, #-2147483648                // =0x80000000
	bl	asinhf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_422
// %bb.73:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_74:
	mov	w0, #39322                      // =0x999a
	movk	w0, #16025, lsl #16
	bl	asinhf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_423
// %bb.75:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_76:
	mov	w0, #13107                      // =0x3333
	movk	w0, #48947, lsl #16
	bl	asinhf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_424
// %bb.77:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_78:
	mov	w0, #1065353216                 // =0x3f800000
	bl	asinhf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_425
// %bb.79:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_80:
	mov	w0, #1069547520                 // =0x3fc00000
	bl	asinhf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_426
// %bb.81:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_82:
	mov	w0, #-1071644672                // =0xc0200000
	bl	asinhf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_427
// %bb.83:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_84:
	mov	w0, #1092616192                 // =0x41200000
	bl	asinhf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_428
// %bb.85:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_86:
	mov	w0, #21035                      // =0x522b
	movk	w0, #17562, lsl #16
	bl	asinhf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_429
// %bb.87:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_88:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	bl	printf
	mov	x23, xzr
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_89:                               // =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, x23]
	bl	acosh
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_92
// %bb.90:                              //   in Loop: Header=BB0_89 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_91:                               //   in Loop: Header=BB0_89 Depth=1
	add	x23, x23, #8
	cmp	x23, #144
	b.ne	.LBB0_89
	b	.LBB0_93
.LBB0_92:                               //   in Loop: Header=BB0_89 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_91
.LBB0_93:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	mov	w0, wzr
	bl	acoshf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_430
// %bb.94:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_95:
	mov	w0, #-2147483648                // =0x80000000
	bl	acoshf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_431
// %bb.96:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_97:
	mov	w0, #39322                      // =0x999a
	movk	w0, #16025, lsl #16
	bl	acoshf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_432
// %bb.98:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_99:
	mov	w0, #13107                      // =0x3333
	movk	w0, #48947, lsl #16
	bl	acoshf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_433
// %bb.100:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_101:
	mov	w0, #1065353216                 // =0x3f800000
	bl	acoshf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_434
// %bb.102:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_103:
	mov	w0, #1069547520                 // =0x3fc00000
	bl	acoshf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_435
// %bb.104:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_105:
	mov	w0, #-1071644672                // =0xc0200000
	bl	acoshf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_436
// %bb.106:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_107:
	mov	w0, #1092616192                 // =0x41200000
	bl	acoshf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_437
// %bb.108:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_109:
	mov	w0, #21035                      // =0x522b
	movk	w0, #17562, lsl #16
	bl	acoshf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_438
// %bb.110:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_111:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.13
	add	x0, x0, :lo12:.L.str.13
	bl	printf
	mov	x23, xzr
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_112:                              // =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, x23]
	bl	atanh
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_115
// %bb.113:                             //   in Loop: Header=BB0_112 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_114:                              //   in Loop: Header=BB0_112 Depth=1
	add	x23, x23, #8
	cmp	x23, #144
	b.ne	.LBB0_112
	b	.LBB0_116
.LBB0_115:                              //   in Loop: Header=BB0_112 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_114
.LBB0_116:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	mov	w0, wzr
	bl	atanhf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_439
// %bb.117:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_118:
	mov	w0, #-2147483648                // =0x80000000
	bl	atanhf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_440
// %bb.119:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_120:
	mov	w0, #39322                      // =0x999a
	movk	w0, #16025, lsl #16
	bl	atanhf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_441
// %bb.121:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_122:
	mov	w0, #13107                      // =0x3333
	movk	w0, #48947, lsl #16
	bl	atanhf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_442
// %bb.123:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_124:
	mov	w0, #1065353216                 // =0x3f800000
	bl	atanhf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_443
// %bb.125:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_126:
	mov	w0, #1069547520                 // =0x3fc00000
	bl	atanhf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_444
// %bb.127:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_128:
	mov	w0, #-1071644672                // =0xc0200000
	bl	atanhf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_445
// %bb.129:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_130:
	mov	w0, #1092616192                 // =0x41200000
	bl	atanhf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_446
// %bb.131:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_132:
	mov	w0, #21035                      // =0x522b
	movk	w0, #17562, lsl #16
	bl	atanhf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_447
// %bb.133:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_134:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.14
	add	x0, x0, :lo12:.L.str.14
	bl	printf
	mov	x23, xzr
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_135:                              // =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, x23]
	bl	exp
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_138
// %bb.136:                             //   in Loop: Header=BB0_135 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_137:                              //   in Loop: Header=BB0_135 Depth=1
	add	x23, x23, #8
	cmp	x23, #144
	b.ne	.LBB0_135
	b	.LBB0_139
.LBB0_138:                              //   in Loop: Header=BB0_135 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_137
.LBB0_139:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	mov	x1, #4607182418800017408        // =0x3ff0000000000000
	mov	x0, x19
	bl	printf
	mov	x0, x19
	mov	x1, #4607182418800017408        // =0x3ff0000000000000
	bl	printf
	mov	x1, #2684354560                 // =0xa0000000
	mov	x0, x19
	movk	x1, #39173, lsl #32
	movk	x1, #16373, lsl #48
	bl	printf
	mov	x1, #3221225472                 // =0xc0000000
	mov	x0, x19
	movk	x1, #51213, lsl #32
	movk	x1, #16351, lsl #48
	bl	printf
	mov	x1, #2147483648                 // =0x80000000
	mov	x0, x19
	movk	x1, #48906, lsl #32
	movk	x1, #16389, lsl #48
	bl	printf
	mov	x1, #3758096384                 // =0xe0000000
	mov	x0, x19
	movk	x1, #60735, lsl #32
	movk	x1, #16401, lsl #48
	bl	printf
	mov	x1, #3221225472                 // =0xc0000000
	mov	x0, x19
	movk	x1, #901, lsl #32
	movk	x1, #16309, lsl #48
	bl	printf
	mov	x1, #3221225472                 // =0xc0000000
	mov	x0, x19
	movk	x1, #33437, lsl #32
	movk	x1, #16597, lsl #48
	bl	printf
	mov	w0, #21035                      // =0x522b
	movk	w0, #17562, lsl #16
	bl	expf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_448
// %bb.140:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_141:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.15
	add	x0, x0, :lo12:.L.str.15
	bl	printf
	mov	x23, xzr
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_142:                              // =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, x23]
	bl	exp2
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_145
// %bb.143:                             //   in Loop: Header=BB0_142 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_144:                              //   in Loop: Header=BB0_142 Depth=1
	add	x23, x23, #8
	cmp	x23, #144
	b.ne	.LBB0_142
	b	.LBB0_146
.LBB0_145:                              //   in Loop: Header=BB0_142 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_144
.LBB0_146:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	mov	x1, #4607182418800017408        // =0x3ff0000000000000
	mov	x0, x19
	bl	printf
	mov	x0, x19
	mov	x1, #4607182418800017408        // =0x3ff0000000000000
	bl	printf
	mov	x1, #2147483648                 // =0x80000000
	mov	x0, x19
	movk	x1, #45764, lsl #32
	movk	x1, #16371, lsl #48
	bl	printf
	mov	x1, #2147483648                 // =0x80000000
	mov	x0, x19
	movk	x1, #45764, lsl #32
	movk	x1, #16355, lsl #48
	bl	printf
	mov	x0, x19
	mov	x1, #4611686018427387904        // =0x4000000000000000
	bl	printf
	mov	x1, #1610612736                 // =0x60000000
	mov	x0, x19
	movk	x1, #41118, lsl #32
	movk	x1, #16390, lsl #48
	bl	printf
	mov	x1, #1610612736                 // =0x60000000
	mov	x0, x19
	movk	x1, #41118, lsl #32
	movk	x1, #16326, lsl #48
	bl	printf
	mov	x0, x19
	mov	x1, #4652218415073722368        // =0x4090000000000000
	bl	printf
	mov	w0, #21035                      // =0x522b
	movk	w0, #17562, lsl #16
	bl	exp2f
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_449
// %bb.147:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_148:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.16
	add	x0, x0, :lo12:.L.str.16
	bl	printf
	mov	x23, xzr
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_149:                              // =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, x23]
	bl	expm1
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_152
// %bb.150:                             //   in Loop: Header=BB0_149 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_151:                              //   in Loop: Header=BB0_149 Depth=1
	add	x23, x23, #8
	cmp	x23, #144
	b.ne	.LBB0_149
	b	.LBB0_153
.LBB0_152:                              //   in Loop: Header=BB0_149 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_151
.LBB0_153:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	mov	w0, wzr
	bl	expm1f
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_450
// %bb.154:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_155:
	mov	w0, #-2147483648                // =0x80000000
	bl	expm1f
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_451
// %bb.156:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_157:
	mov	w0, #39322                      // =0x999a
	movk	w0, #16025, lsl #16
	bl	expm1f
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_452
// %bb.158:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_159:
	mov	w0, #13107                      // =0x3333
	movk	w0, #48947, lsl #16
	bl	expm1f
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_453
// %bb.160:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_161:
	mov	w0, #1065353216                 // =0x3f800000
	bl	expm1f
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_454
// %bb.162:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_163:
	mov	w0, #1069547520                 // =0x3fc00000
	bl	expm1f
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_455
// %bb.164:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_165:
	mov	w0, #-1071644672                // =0xc0200000
	bl	expm1f
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_456
// %bb.166:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_167:
	mov	w0, #1092616192                 // =0x41200000
	bl	expm1f
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_457
// %bb.168:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_169:
	mov	w0, #21035                      // =0x522b
	movk	w0, #17562, lsl #16
	bl	expm1f
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_458
// %bb.170:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_171:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.17
	add	x0, x0, :lo12:.L.str.17
	bl	printf
	mov	x23, xzr
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_172:                              // =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, x23]
	bl	log
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_175
// %bb.173:                             //   in Loop: Header=BB0_172 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_174:                              //   in Loop: Header=BB0_172 Depth=1
	add	x23, x23, #8
	cmp	x23, #144
	b.ne	.LBB0_172
	b	.LBB0_176
.LBB0_175:                              //   in Loop: Header=BB0_172 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_174
.LBB0_176:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	mov	w0, wzr
	bl	logf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_459
// %bb.177:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_178:
	mov	w0, #-2147483648                // =0x80000000
	bl	logf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_460
// %bb.179:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_180:
	mov	x1, #74186970103808             // =0x437900000000
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	movk	x1, #49139, lsl #48
	bl	printf
	mov	w0, #13107                      // =0x3333
	movk	w0, #48947, lsl #16
	bl	logf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_461
// %bb.181:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_182:
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	mov	x1, xzr
	mov	x0, x19
	bl	printf
	mov	x1, #3758096384                 // =0xe0000000
	mov	x0, x19
	movk	x1, #62243, lsl #32
	movk	x1, #16345, lsl #48
	bl	printf
	mov	w0, #-1071644672                // =0xc0200000
	bl	logf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_462
// %bb.183:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_184:
	mov	x1, #3221225472                 // =0xc0000000
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	movk	x1, #27569, lsl #32
	mov	x0, x19
	movk	x1, #16386, lsl #48
	bl	printf
	mov	x1, #3758096384                 // =0xe0000000
	mov	x0, x19
	movk	x1, #31057, lsl #32
	movk	x1, #16412, lsl #48
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.18
	add	x0, x0, :lo12:.L.str.18
	bl	printf
	mov	x23, xzr
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_185:                              // =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, x23]
	bl	log2
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_188
// %bb.186:                             //   in Loop: Header=BB0_185 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_187:                              //   in Loop: Header=BB0_185 Depth=1
	add	x23, x23, #8
	cmp	x23, #144
	b.ne	.LBB0_185
	b	.LBB0_189
.LBB0_188:                              //   in Loop: Header=BB0_185 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_187
.LBB0_189:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	mov	w0, wzr
	bl	log2f
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_463
// %bb.190:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_191:
	mov	w0, #-2147483648                // =0x80000000
	bl	log2f
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_464
// %bb.192:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_193:
	mov	x1, #1610612736                 // =0x60000000
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	movk	x1, #51868, lsl #32
	movk	x1, #49147, lsl #48
	bl	printf
	mov	w0, #13107                      // =0x3333
	movk	w0, #48947, lsl #16
	bl	log2f
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_465
// %bb.194:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_195:
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	mov	x1, xzr
	mov	x0, x19
	bl	printf
	mov	x1, #1073741824                 // =0x40000000
	mov	x0, x19
	movk	x1, #47107, lsl #32
	movk	x1, #16354, lsl #48
	bl	printf
	mov	w0, #-1071644672                // =0xc0200000
	bl	log2f
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_466
// %bb.196:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_197:
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	mov	x1, #161967511699456            // =0x934f00000000
	mov	x0, x19
	movk	x1, #16394, lsl #48
	bl	printf
	mov	x1, #151878633521152            // =0x8a2200000000
	mov	x0, x19
	movk	x1, #16420, lsl #48
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.19
	add	x0, x0, :lo12:.L.str.19
	bl	printf
	mov	x23, xzr
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_198:                              // =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, x23]
	bl	log10
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_201
// %bb.199:                             //   in Loop: Header=BB0_198 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_200:                              //   in Loop: Header=BB0_198 Depth=1
	add	x23, x23, #8
	cmp	x23, #144
	b.ne	.LBB0_198
	b	.LBB0_202
.LBB0_201:                              //   in Loop: Header=BB0_198 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_200
.LBB0_202:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	mov	w0, wzr
	bl	log10f
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_467
// %bb.203:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_204:
	mov	w0, #-2147483648                // =0x80000000
	bl	log10f
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_468
// %bb.205:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_206:
	mov	x1, #536870912                  // =0x20000000
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	movk	x1, #47980, lsl #32
	movk	x1, #49120, lsl #48
	bl	printf
	mov	w0, #13107                      // =0x3333
	movk	w0, #48947, lsl #16
	bl	log10f
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_469
// %bb.207:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_208:
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	mov	x1, xzr
	mov	x0, x19
	bl	printf
	mov	x1, #2147483648                 // =0x80000000
	mov	x0, x19
	movk	x1, #35368, lsl #32
	movk	x1, #16326, lsl #48
	bl	printf
	mov	w0, #-1071644672                // =0xc0200000
	bl	log10f
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_470
// %bb.209:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_210:
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	mov	x1, #4607182418800017408        // =0x3ff0000000000000
	mov	x0, x19
	bl	printf
	mov	x1, #536870912                  // =0x20000000
	mov	x0, x19
	movk	x1, #47980, lsl #32
	movk	x1, #16392, lsl #48
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.20
	add	x0, x0, :lo12:.L.str.20
	bl	printf
	mov	x23, xzr
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_211:                              // =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, x23]
	bl	log1p
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_214
// %bb.212:                             //   in Loop: Header=BB0_211 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_213:                              //   in Loop: Header=BB0_211 Depth=1
	add	x23, x23, #8
	cmp	x23, #144
	b.ne	.LBB0_211
	b	.LBB0_215
.LBB0_214:                              //   in Loop: Header=BB0_211 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_213
.LBB0_215:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	mov	w0, wzr
	bl	log1pf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_471
// %bb.216:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_217:
	mov	w0, #-2147483648                // =0x80000000
	bl	log1pf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_472
// %bb.218:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_219:
	mov	w0, #39322                      // =0x999a
	movk	w0, #16025, lsl #16
	bl	log1pf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_473
// %bb.220:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_221:
	mov	w0, #13107                      // =0x3333
	movk	w0, #48947, lsl #16
	bl	log1pf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_474
// %bb.222:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_223:
	mov	w0, #1065353216                 // =0x3f800000
	bl	log1pf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_475
// %bb.224:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_225:
	mov	w0, #1069547520                 // =0x3fc00000
	bl	log1pf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_476
// %bb.226:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_227:
	mov	w0, #-1071644672                // =0xc0200000
	bl	log1pf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_477
// %bb.228:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_229:
	mov	w0, #1092616192                 // =0x41200000
	bl	log1pf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_478
// %bb.230:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_231:
	mov	w0, #21035                      // =0x522b
	movk	w0, #17562, lsl #16
	bl	log1pf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_479
// %bb.232:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_233:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.21
	add	x0, x0, :lo12:.L.str.21
	bl	printf
	mov	x23, xzr
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_234:                              // =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, x23]
	bl	cbrt
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_237
// %bb.235:                             //   in Loop: Header=BB0_234 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_236:                              //   in Loop: Header=BB0_234 Depth=1
	add	x23, x23, #8
	cmp	x23, #144
	b.ne	.LBB0_234
	b	.LBB0_238
.LBB0_237:                              //   in Loop: Header=BB0_234 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_236
.LBB0_238:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	mov	w0, wzr
	bl	cbrtf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_480
// %bb.239:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_240:
	mov	w0, #-2147483648                // =0x80000000
	bl	cbrtf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_481
// %bb.241:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_242:
	mov	w0, #39322                      // =0x999a
	movk	w0, #16025, lsl #16
	bl	cbrtf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_482
// %bb.243:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_244:
	mov	w0, #13107                      // =0x3333
	movk	w0, #48947, lsl #16
	bl	cbrtf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_483
// %bb.245:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_246:
	mov	w0, #1065353216                 // =0x3f800000
	bl	cbrtf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_484
// %bb.247:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_248:
	mov	w0, #1069547520                 // =0x3fc00000
	bl	cbrtf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_485
// %bb.249:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_250:
	mov	w0, #-1071644672                // =0xc0200000
	bl	cbrtf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_486
// %bb.251:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_252:
	mov	w0, #1092616192                 // =0x41200000
	bl	cbrtf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_487
// %bb.253:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_254:
	mov	w0, #21035                      // =0x522b
	movk	w0, #17562, lsl #16
	bl	cbrtf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_488
// %bb.255:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_256:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.22
	add	x0, x0, :lo12:.L.str.22
	bl	printf
	mov	x23, xzr
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_257:                              // =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, x23]
	bl	sqrt
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_260
// %bb.258:                             //   in Loop: Header=BB0_257 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_259:                              //   in Loop: Header=BB0_257 Depth=1
	add	x23, x23, #8
	cmp	x23, #144
	b.ne	.LBB0_257
	b	.LBB0_261
.LBB0_260:                              //   in Loop: Header=BB0_257 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_259
.LBB0_261:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	mov	x1, xzr
	bl	printf
	mov	w0, #-2147483648                // =0x80000000
	bl	sqrtf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_489
// %bb.262:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_263:
	mov	x1, #2147483648                 // =0x80000000
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	movk	x1, #34545, lsl #32
	movk	x1, #16353, lsl #48
	bl	printf
	mov	w0, #13107                      // =0x3333
	movk	w0, #48947, lsl #16
	bl	sqrtf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_490
// %bb.264:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_265:
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	mov	x1, #4607182418800017408        // =0x3ff0000000000000
	mov	x0, x19
	bl	printf
	mov	x1, #536870912                  // =0x20000000
	mov	x0, x19
	movk	x1, #39054, lsl #32
	movk	x1, #16371, lsl #48
	bl	printf
	mov	w0, #-1071644672                // =0xc0200000
	bl	sqrtf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_491
// %bb.266:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_267:
	mov	x1, #1073741824                 // =0x40000000
	adrp	x20, .L.str.47
	add	x20, x20, :lo12:.L.str.47
	movk	x1, #19544, lsl #32
	mov	x0, x20
	movk	x1, #16393, lsl #48
	bl	printf
	mov	x1, #536870912                  // =0x20000000
	mov	x0, x20
	movk	x1, #37238, lsl #32
	movk	x1, #16449, lsl #48
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.23
	add	x0, x0, :lo12:.L.str.23
	bl	printf
	adrp	x19, .L.str.46
	add	x19, x19, :lo12:.L.str.46
	mov	x1, xzr
	mov	x0, x19
	bl	printf
	mov	x0, x19
	mov	x1, xzr
	bl	printf
	mov	x1, #3689348814741910323        // =0x3333333333333333
	mov	x0, x19
	movk	x1, #16339, lsl #48
	bl	printf
	mov	x1, #7378697629483820646        // =0x6666666666666666
	mov	x0, x19
	movk	x1, #16358, lsl #48
	bl	printf
	mov	x0, x19
	mov	x1, #4607182418800017408        // =0x3ff0000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #4609434218613702656        // =0x3ff8000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #4612811918334230528        // =0x4004000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #4621819117588971520        // =0x4024000000000000
	bl	printf
	mov	x1, #64173                      // =0xfaad
	mov	x0, x19
	movk	x1, #27996, lsl #16
	movk	x1, #19013, lsl #32
	movk	x1, #16531, lsl #48
	bl	printf
	mov	x1, #145685290680320            // =0x848000000000
	mov	x0, x19
	movk	x1, #16686, lsl #48
	bl	printf
	mov	x1, #54674                      // =0xd592
	mov	x0, x19
	movk	x1, #1613, lsl #16
	movk	x1, #61647, lsl #32
	movk	x1, #17536, lsl #48
	bl	printf
	mov	x1, #54933                      // =0xd695
	mov	x0, x19
	movk	x1, #59430, lsl #16
	movk	x1, #11787, lsl #32
	movk	x1, #15889, lsl #48
	bl	printf
	mov	x1, #57174604644352             // =0x340000000000
	mov	x0, x19
	movk	x1, #16518, lsl #48
	bl	printf
	mov	x1, #79164837199872             // =0x480000000000
	mov	x0, x19
	movk	x1, #16519, lsl #48
	bl	printf
	mov	x1, #30108                      // =0x759c
	mov	x0, x19
	movk	x1, #34816, lsl #16
	movk	x1, #58428, lsl #32
	movk	x1, #32311, lsl #48
	bl	printf
	mov	x1, #58923                      // =0xe62b
	mov	x0, x19
	movk	x1, #35696, lsl #16
	movk	x1, #4712, lsl #32
	bl	printf
	mov	x0, x19
	mov	x1, #9218868437227405312        // =0x7ff0000000000000
	bl	printf
	adrp	x21, .L.str.45
	add	x21, x21, :lo12:.L.str.45
	mov	x0, x21
	bl	printf
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	mov	x0, x20
	mov	x1, xzr
	bl	printf
	mov	x0, x20
	mov	x1, xzr
	bl	printf
	mov	x1, #1073741824                 // =0x40000000
	mov	x0, x20
	movk	x1, #13107, lsl #32
	movk	x1, #16339, lsl #48
	bl	printf
	mov	x1, #1610612736                 // =0x60000000
	mov	x0, x20
	movk	x1, #26214, lsl #32
	movk	x1, #16358, lsl #48
	bl	printf
	mov	x0, x20
	mov	x1, #4607182418800017408        // =0x3ff0000000000000
	bl	printf
	mov	x0, x20
	mov	x1, #4609434218613702656        // =0x3ff8000000000000
	bl	printf
	mov	x0, x20
	mov	x1, #4612811918334230528        // =0x4004000000000000
	bl	printf
	mov	x0, x20
	mov	x1, #4621819117588971520        // =0x4024000000000000
	bl	printf
	mov	x1, #1610612736                 // =0x60000000
	mov	x0, x20
	movk	x1, #19013, lsl #32
	movk	x1, #16531, lsl #48
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.24
	add	x0, x0, :lo12:.L.str.24
	bl	printf
	mov	x23, xzr
.LBB0_268:                              // =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, x23]
	bl	floor
	mov	x1, x0
	mov	x20, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_271
// %bb.269:                             //   in Loop: Header=BB0_268 Depth=1
	mov	x0, x19
	mov	x1, x20
	bl	printf
.LBB0_270:                              //   in Loop: Header=BB0_268 Depth=1
	add	x23, x23, #8
	cmp	x23, #144
	b.ne	.LBB0_268
	b	.LBB0_272
.LBB0_271:                              //   in Loop: Header=BB0_268 Depth=1
	mov	x0, x21
	bl	printf
	b	.LBB0_270
.LBB0_272:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	mov	x1, xzr
	mov	x0, x19
	bl	printf
	mov	x0, x19
	mov	x1, #-9223372036854775808       // =0x8000000000000000
	bl	printf
	mov	x0, x19
	mov	x1, xzr
	bl	printf
	mov	x0, x19
	mov	x1, #-4616189618054758400       // =0xbff0000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #4607182418800017408        // =0x3ff0000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #4607182418800017408        // =0x3ff0000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #-4609434218613702656       // =0xc008000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #4621819117588971520        // =0x4024000000000000
	bl	printf
	mov	x1, #79164837199872             // =0x480000000000
	mov	x0, x19
	movk	x1, #16531, lsl #48
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.25
	add	x0, x0, :lo12:.L.str.25
	bl	printf
	mov	x23, xzr
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_273:                              // =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, x23]
	bl	ceil
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_276
// %bb.274:                             //   in Loop: Header=BB0_273 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_275:                              //   in Loop: Header=BB0_273 Depth=1
	add	x23, x23, #8
	cmp	x23, #144
	b.ne	.LBB0_273
	b	.LBB0_277
.LBB0_276:                              //   in Loop: Header=BB0_273 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_275
.LBB0_277:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	mov	x1, xzr
	mov	x0, x19
	bl	printf
	mov	x0, x19
	mov	x1, #-9223372036854775808       // =0x8000000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #4607182418800017408        // =0x3ff0000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #-9223372036854775808       // =0x8000000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #4607182418800017408        // =0x3ff0000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #4611686018427387904        // =0x4000000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #-4611686018427387904       // =0xc000000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #4621819117588971520        // =0x4024000000000000
	bl	printf
	mov	x1, #83562883710976             // =0x4c0000000000
	mov	x0, x19
	movk	x1, #16531, lsl #48
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.26
	add	x0, x0, :lo12:.L.str.26
	bl	printf
	mov	x23, xzr
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_278:                              // =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, x23]
	bl	trunc
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_281
// %bb.279:                             //   in Loop: Header=BB0_278 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_280:                              //   in Loop: Header=BB0_278 Depth=1
	add	x23, x23, #8
	cmp	x23, #144
	b.ne	.LBB0_278
	b	.LBB0_282
.LBB0_281:                              //   in Loop: Header=BB0_278 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_280
.LBB0_282:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	mov	x1, xzr
	mov	x0, x19
	bl	printf
	mov	x0, x19
	mov	x1, #-9223372036854775808       // =0x8000000000000000
	bl	printf
	mov	x0, x19
	mov	x1, xzr
	bl	printf
	mov	x0, x19
	mov	x1, #-9223372036854775808       // =0x8000000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #4607182418800017408        // =0x3ff0000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #4607182418800017408        // =0x3ff0000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #-4611686018427387904       // =0xc000000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #4621819117588971520        // =0x4024000000000000
	bl	printf
	mov	x1, #79164837199872             // =0x480000000000
	mov	x0, x19
	movk	x1, #16531, lsl #48
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.27
	add	x0, x0, :lo12:.L.str.27
	bl	printf
	mov	x23, xzr
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_283:                              // =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, x23]
	bl	round
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_286
// %bb.284:                             //   in Loop: Header=BB0_283 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_285:                              //   in Loop: Header=BB0_283 Depth=1
	add	x23, x23, #8
	cmp	x23, #144
	b.ne	.LBB0_283
	b	.LBB0_287
.LBB0_286:                              //   in Loop: Header=BB0_283 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_285
.LBB0_287:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	mov	x1, xzr
	mov	x0, x19
	bl	printf
	mov	x0, x19
	mov	x1, #-9223372036854775808       // =0x8000000000000000
	bl	printf
	mov	x0, x19
	mov	x1, xzr
	bl	printf
	mov	x0, x19
	mov	x1, #-4616189618054758400       // =0xbff0000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #4607182418800017408        // =0x3ff0000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #4611686018427387904        // =0x4000000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #-4609434218613702656       // =0xc008000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #4621819117588971520        // =0x4024000000000000
	bl	printf
	mov	x1, #83562883710976             // =0x4c0000000000
	mov	x0, x19
	movk	x1, #16531, lsl #48
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.28
	add	x0, x0, :lo12:.L.str.28
	bl	printf
	mov	x23, xzr
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_288:                              // =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, x23]
	bl	rint
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_291
// %bb.289:                             //   in Loop: Header=BB0_288 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_290:                              //   in Loop: Header=BB0_288 Depth=1
	add	x23, x23, #8
	cmp	x23, #144
	b.ne	.LBB0_288
	b	.LBB0_292
.LBB0_291:                              //   in Loop: Header=BB0_288 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_290
.LBB0_292:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	mov	x1, xzr
	mov	x0, x19
	bl	printf
	mov	x0, x19
	mov	x1, #-9223372036854775808       // =0x8000000000000000
	bl	printf
	mov	x0, x19
	mov	x1, xzr
	bl	printf
	mov	x0, x19
	mov	x1, #-4616189618054758400       // =0xbff0000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #4607182418800017408        // =0x3ff0000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #4611686018427387904        // =0x4000000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #-4611686018427387904       // =0xc000000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #4621819117588971520        // =0x4024000000000000
	bl	printf
	mov	x1, #83562883710976             // =0x4c0000000000
	mov	x0, x19
	movk	x1, #16531, lsl #48
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.29
	add	x0, x0, :lo12:.L.str.29
	bl	printf
	mov	x23, xzr
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_293:                              // =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, x23]
	bl	nearbyint
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_296
// %bb.294:                             //   in Loop: Header=BB0_293 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_295:                              //   in Loop: Header=BB0_293 Depth=1
	add	x23, x23, #8
	cmp	x23, #144
	b.ne	.LBB0_293
	b	.LBB0_297
.LBB0_296:                              //   in Loop: Header=BB0_293 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_295
.LBB0_297:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	mov	x1, xzr
	mov	x0, x19
	bl	printf
	mov	x0, x19
	mov	x1, #-9223372036854775808       // =0x8000000000000000
	bl	printf
	mov	x0, x19
	mov	x1, xzr
	bl	printf
	mov	x0, x19
	mov	x1, #-4616189618054758400       // =0xbff0000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #4607182418800017408        // =0x3ff0000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #4611686018427387904        // =0x4000000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #-4611686018427387904       // =0xc000000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #4621819117588971520        // =0x4024000000000000
	bl	printf
	mov	x1, #83562883710976             // =0x4c0000000000
	mov	x0, x19
	movk	x1, #16531, lsl #48
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.30
	add	x0, x0, :lo12:.L.str.30
	bl	printf
	mov	x23, xzr
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_298:                              // =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, x23]
	bl	logb
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_301
// %bb.299:                             //   in Loop: Header=BB0_298 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_300:                              //   in Loop: Header=BB0_298 Depth=1
	add	x23, x23, #8
	cmp	x23, #144
	b.ne	.LBB0_298
	b	.LBB0_302
.LBB0_301:                              //   in Loop: Header=BB0_298 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_300
.LBB0_302:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	mov	w0, wzr
	bl	logbf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_492
// %bb.303:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_304:
	mov	w0, #-2147483648                // =0x80000000
	bl	logbf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_493
// %bb.305:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_306:
	mov	w0, #39322                      // =0x999a
	movk	w0, #16025, lsl #16
	bl	logbf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_494
// %bb.307:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_308:
	mov	w0, #13107                      // =0x3333
	movk	w0, #48947, lsl #16
	bl	logbf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_495
// %bb.309:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_310:
	mov	w0, #1065353216                 // =0x3f800000
	bl	logbf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_496
// %bb.311:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_312:
	mov	w0, #1069547520                 // =0x3fc00000
	bl	logbf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_497
// %bb.313:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_314:
	mov	w0, #-1071644672                // =0xc0200000
	bl	logbf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_498
// %bb.315:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_316:
	mov	w0, #1092616192                 // =0x41200000
	bl	logbf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_499
// %bb.317:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_318:
	mov	w0, #21035                      // =0x522b
	movk	w0, #17562, lsl #16
	bl	logbf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_500
// %bb.319:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_320:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.31
	add	x0, x0, :lo12:.L.str.31
	bl	printf
	mov	x23, xzr
	mov	w24, #57                        // =0x39
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	mov	w25, #18                        // =0x12
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_321:                              // =>This Inner Loop Header: Depth=1
	lsl	w8, w23, #3
	ldr	x0, [x22, x23, lsl #3]
	sub	w8, w8, w23
	add	w8, w8, #3
	and	w9, w8, #0xff
	mul	w9, w9, w24
	lsr	w9, w9, #10
	msub	w8, w9, w25, w8
	and	x8, x8, #0xff
	ldr	x1, [x22, x8, lsl #3]
	bl	pow
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_324
// %bb.322:                             //   in Loop: Header=BB0_321 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_323:                              //   in Loop: Header=BB0_321 Depth=1
	add	x23, x23, #1
	cmp	x23, #18
	b.ne	.LBB0_321
	b	.LBB0_325
.LBB0_324:                              //   in Loop: Header=BB0_321 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_323
.LBB0_325:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	mov	x1, #1073741824                 // =0x40000000
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	movk	x1, #50263, lsl #32
	movk	x1, #16088, lsl #48
	bl	printf
	mov	w0, #13107                      // =0x3333
	mov	w1, #-1071644672                // =0xc0200000
	movk	w0, #48947, lsl #16
	bl	powf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_501
// %bb.326:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_327:
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	mov	x1, #4607182418800017408        // =0x3ff0000000000000
	mov	x0, x19
	bl	printf
	mov	x0, x19
	mov	x1, #4609434218613702656        // =0x3ff8000000000000
	bl	printf
	mov	w1, #13107                      // =0x3333
	mov	w0, #-1071644672                // =0xc0200000
	movk	w1, #48947, lsl #16
	bl	powf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_502
// %bb.328:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_329:
	mov	x1, #1073741824                 // =0x40000000
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	movk	x1, #60568, lsl #32
	movk	x1, #16383, lsl #48
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.32
	add	x0, x0, :lo12:.L.str.32
	bl	printf
	mov	x23, xzr
	mov	w24, #57                        // =0x39
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	mov	w25, #18                        // =0x12
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_330:                              // =>This Inner Loop Header: Depth=1
	lsl	w8, w23, #3
	ldr	x0, [x22, x23, lsl #3]
	sub	w8, w8, w23
	add	w8, w8, #3
	and	w9, w8, #0xff
	mul	w9, w9, w24
	lsr	w9, w9, #10
	msub	w8, w9, w25, w8
	and	x8, x8, #0xff
	ldr	x1, [x22, x8, lsl #3]
	bl	atan2
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_333
// %bb.331:                             //   in Loop: Header=BB0_330 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_332:                              //   in Loop: Header=BB0_330 Depth=1
	add	x23, x23, #1
	cmp	x23, #18
	b.ne	.LBB0_330
	b	.LBB0_334
.LBB0_333:                              //   in Loop: Header=BB0_330 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_332
.LBB0_334:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	mov	x1, #1610612736                 // =0x60000000
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	movk	x1, #46582, lsl #32
	mov	x0, x19
	movk	x1, #16286, lsl #48
	bl	printf
	mov	x1, #536870912                  // =0x20000000
	mov	x0, x19
	movk	x1, #62172, lsl #32
	movk	x1, #49158, lsl #48
	bl	printf
	mov	x1, #3758096384                 // =0xe0000000
	mov	x0, x19
	movk	x1, #53482, lsl #32
	movk	x1, #16354, lsl #48
	bl	printf
	mov	x1, #3758096384                 // =0xe0000000
	mov	x0, x19
	movk	x1, #29451, lsl #32
	movk	x1, #16367, lsl #48
	bl	printf
	mov	x1, #3221225472                 // =0xc0000000
	mov	x0, x19
	movk	x1, #32825, lsl #32
	movk	x1, #49149, lsl #48
	bl	printf
	mov	x1, #2147483648                 // =0x80000000
	mov	x0, x19
	movk	x1, #42787, lsl #32
	movk	x1, #16376, lsl #48
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.33
	add	x0, x0, :lo12:.L.str.33
	bl	printf
	mov	x23, xzr
	mov	w24, #57                        // =0x39
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	mov	w25, #18                        // =0x12
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_335:                              // =>This Inner Loop Header: Depth=1
	lsl	w8, w23, #3
	ldr	x0, [x22, x23, lsl #3]
	sub	w8, w8, w23
	add	w8, w8, #3
	and	w9, w8, #0xff
	mul	w9, w9, w24
	lsr	w9, w9, #10
	msub	w8, w9, w25, w8
	and	x8, x8, #0xff
	ldr	x1, [x22, x8, lsl #3]
	bl	hypot
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_338
// %bb.336:                             //   in Loop: Header=BB0_335 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_337:                              //   in Loop: Header=BB0_335 Depth=1
	add	x23, x23, #1
	cmp	x23, #18
	b.ne	.LBB0_335
	b	.LBB0_339
.LBB0_338:                              //   in Loop: Header=BB0_335 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_337
.LBB0_339:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	mov	w0, #39322                      // =0x999a
	mov	w1, #1092616192                 // =0x41200000
	movk	w0, #16025, lsl #16
	bl	hypotf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_503
// %bb.340:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_341:
	mov	w0, #13107                      // =0x3333
	mov	w1, #-1071644672                // =0xc0200000
	movk	w0, #48947, lsl #16
	bl	hypotf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_504
// %bb.342:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_343:
	mov	w0, #1065353216                 // =0x3f800000
	mov	w1, #1069547520                 // =0x3fc00000
	bl	hypotf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_505
// %bb.344:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_345:
	mov	w0, #1069547520                 // =0x3fc00000
	mov	w1, #1065353216                 // =0x3f800000
	bl	hypotf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_506
// %bb.346:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_347:
	mov	w1, #13107                      // =0x3333
	mov	w0, #-1071644672                // =0xc0200000
	movk	w1, #48947, lsl #16
	bl	hypotf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_507
// %bb.348:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_349:
	mov	w1, #39322                      // =0x999a
	mov	w0, #1092616192                 // =0x41200000
	movk	w1, #16025, lsl #16
	bl	hypotf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_508
// %bb.350:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_351:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.34
	add	x0, x0, :lo12:.L.str.34
	bl	printf
	mov	x23, xzr
	mov	w24, #57                        // =0x39
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	mov	w25, #18                        // =0x12
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_352:                              // =>This Inner Loop Header: Depth=1
	lsl	w8, w23, #3
	ldr	x0, [x22, x23, lsl #3]
	sub	w8, w8, w23
	add	w8, w8, #3
	and	w9, w8, #0xff
	mul	w9, w9, w24
	lsr	w9, w9, #10
	msub	w8, w9, w25, w8
	and	x8, x8, #0xff
	ldr	x1, [x22, x8, lsl #3]
	bl	fmod
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_355
// %bb.353:                             //   in Loop: Header=BB0_352 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_354:                              //   in Loop: Header=BB0_352 Depth=1
	add	x23, x23, #1
	cmp	x23, #18
	b.ne	.LBB0_352
	b	.LBB0_356
.LBB0_355:                              //   in Loop: Header=BB0_352 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_354
.LBB0_356:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	mov	x1, #1073741824                 // =0x40000000
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	movk	x1, #13107, lsl #32
	mov	x0, x19
	movk	x1, #16339, lsl #48
	bl	printf
	mov	x1, #1610612736                 // =0x60000000
	mov	x0, x19
	movk	x1, #26214, lsl #32
	movk	x1, #49126, lsl #48
	bl	printf
	mov	x0, x19
	mov	x1, #4607182418800017408        // =0x3ff0000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #4602678819172646912        // =0x3fe0000000000000
	bl	printf
	mov	x1, #3221225472                 // =0xc0000000
	mov	x0, x19
	movk	x1, #39321, lsl #32
	movk	x1, #49113, lsl #48
	bl	printf
	mov	x1, #168856639242240            // =0x999300000000
	mov	x0, x19
	movk	x1, #16313, lsl #48
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.35
	add	x0, x0, :lo12:.L.str.35
	bl	printf
	mov	x23, xzr
	mov	w24, #57                        // =0x39
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	mov	w25, #18                        // =0x12
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_357:                              // =>This Inner Loop Header: Depth=1
	lsl	w8, w23, #3
	ldr	x0, [x22, x23, lsl #3]
	sub	w8, w8, w23
	add	w8, w8, #3
	and	w9, w8, #0xff
	mul	w9, w9, w24
	lsr	w9, w9, #10
	msub	w8, w9, w25, w8
	and	x8, x8, #0xff
	ldr	x1, [x22, x8, lsl #3]
	bl	remainder
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_360
// %bb.358:                             //   in Loop: Header=BB0_357 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_359:                              //   in Loop: Header=BB0_357 Depth=1
	add	x23, x23, #1
	cmp	x23, #18
	b.ne	.LBB0_357
	b	.LBB0_361
.LBB0_360:                              //   in Loop: Header=BB0_357 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_359
.LBB0_361:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	mov	w0, #39322                      // =0x999a
	mov	w1, #1092616192                 // =0x41200000
	movk	w0, #16025, lsl #16
	bl	remainderf
	mov	x1, #1073741824                 // =0x40000000
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	movk	x1, #13107, lsl #32
	mov	x0, x19
	movk	x1, #16339, lsl #48
	bl	printf
	mov	w0, #13107                      // =0x3333
	mov	w1, #-1071644672                // =0xc0200000
	movk	w0, #48947, lsl #16
	bl	remainderf
	mov	x1, #1610612736                 // =0x60000000
	mov	x0, x19
	movk	x1, #26214, lsl #32
	movk	x1, #49126, lsl #48
	bl	printf
	mov	w0, #1065353216                 // =0x3f800000
	mov	w1, #1069547520                 // =0x3fc00000
	bl	remainderf
	mov	x0, x19
	mov	x1, #-4620693217682128896       // =0xbfe0000000000000
	bl	printf
	mov	w0, #1069547520                 // =0x3fc00000
	mov	w1, #1065353216                 // =0x3f800000
	bl	remainderf
	mov	x0, x19
	mov	x1, #-4620693217682128896       // =0xbfe0000000000000
	bl	printf
	mov	w1, #13107                      // =0x3333
	mov	w0, #-1071644672                // =0xc0200000
	movk	w1, #48947, lsl #16
	bl	remainderf
	mov	x1, #56294136348672             // =0x333300000000
	mov	x0, x19
	movk	x1, #16339, lsl #48
	bl	printf
	mov	w1, #39322                      // =0x999a
	mov	w0, #1092616192                 // =0x41200000
	movk	w1, #16025, lsl #16
	bl	remainderf
	mov	x1, #168856639242240            // =0x999300000000
	mov	x0, x19
	movk	x1, #16313, lsl #48
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.36
	add	x0, x0, :lo12:.L.str.36
	bl	printf
	mov	x23, xzr
	mov	w24, #57                        // =0x39
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	mov	w25, #18                        // =0x12
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_362:                              // =>This Inner Loop Header: Depth=1
	lsl	w8, w23, #3
	sub	w8, w8, w23
	add	w8, w8, #3
	and	w9, w8, #0xff
	mul	w9, w9, w24
	lsr	w9, w9, #10
	msub	w8, w9, w25, w8
	ldr	x9, [x22, x23, lsl #3]
	and	x8, x8, #0xff
	ldr	x21, [x22, x8, lsl #3]
	bfxil	x21, x9, #0, #63
	mov	x0, x21
	mov	x1, x21
	bl	__unorddf2
	cbnz	w0, .LBB0_365
// %bb.363:                             //   in Loop: Header=BB0_362 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_364:                              //   in Loop: Header=BB0_362 Depth=1
	add	x23, x23, #1
	cmp	x23, #18
	b.ne	.LBB0_362
	b	.LBB0_366
.LBB0_365:                              //   in Loop: Header=BB0_362 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_364
.LBB0_366:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	mov	x1, #1073741824                 // =0x40000000
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	movk	x1, #13107, lsl #32
	mov	x0, x19
	movk	x1, #16339, lsl #48
	bl	printf
	mov	x1, #1610612736                 // =0x60000000
	mov	x0, x19
	movk	x1, #26214, lsl #32
	movk	x1, #49126, lsl #48
	bl	printf
	mov	x0, x19
	mov	x1, #4607182418800017408        // =0x3ff0000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #4609434218613702656        // =0x3ff8000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #-4610560118520545280       // =0xc004000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #4621819117588971520        // =0x4024000000000000
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.37
	add	x0, x0, :lo12:.L.str.37
	bl	printf
	mov	x23, xzr
	mov	w24, #57                        // =0x39
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	mov	w25, #18                        // =0x12
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_367:                              // =>This Inner Loop Header: Depth=1
	lsl	w8, w23, #3
	ldr	x0, [x22, x23, lsl #3]
	sub	w8, w8, w23
	add	w8, w8, #3
	and	w9, w8, #0xff
	mul	w9, w9, w24
	lsr	w9, w9, #10
	msub	w8, w9, w25, w8
	and	x8, x8, #0xff
	ldr	x1, [x22, x8, lsl #3]
	bl	fmin
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_370
// %bb.368:                             //   in Loop: Header=BB0_367 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_369:                              //   in Loop: Header=BB0_367 Depth=1
	add	x23, x23, #1
	cmp	x23, #18
	b.ne	.LBB0_367
	b	.LBB0_371
.LBB0_370:                              //   in Loop: Header=BB0_367 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_369
.LBB0_371:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	mov	x20, #1073741824                // =0x40000000
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	movk	x20, #13107, lsl #32
	mov	x0, x19
	movk	x20, #16339, lsl #48
	mov	x1, x20
	bl	printf
	mov	x0, x19
	mov	x1, #-4610560118520545280       // =0xc004000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #4607182418800017408        // =0x3ff0000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #4607182418800017408        // =0x3ff0000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #-4610560118520545280       // =0xc004000000000000
	bl	printf
	mov	x0, x19
	mov	x1, x20
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.38
	add	x0, x0, :lo12:.L.str.38
	bl	printf
	mov	x23, xzr
	mov	w24, #57                        // =0x39
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	mov	w25, #18                        // =0x12
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_372:                              // =>This Inner Loop Header: Depth=1
	lsl	w8, w23, #3
	ldr	x0, [x22, x23, lsl #3]
	sub	w8, w8, w23
	add	w8, w8, #3
	and	w9, w8, #0xff
	mul	w9, w9, w24
	lsr	w9, w9, #10
	msub	w8, w9, w25, w8
	and	x8, x8, #0xff
	ldr	x1, [x22, x8, lsl #3]
	bl	fmax
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_375
// %bb.373:                             //   in Loop: Header=BB0_372 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_374:                              //   in Loop: Header=BB0_372 Depth=1
	add	x23, x23, #1
	cmp	x23, #18
	b.ne	.LBB0_372
	b	.LBB0_376
.LBB0_375:                              //   in Loop: Header=BB0_372 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_374
.LBB0_376:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	mov	x1, #4621819117588971520        // =0x4024000000000000
	mov	x0, x19
	bl	printf
	mov	x20, #1610612736                // =0x60000000
	mov	x0, x19
	movk	x20, #26214, lsl #32
	movk	x20, #49126, lsl #48
	mov	x1, x20
	bl	printf
	mov	x0, x19
	mov	x1, #4609434218613702656        // =0x3ff8000000000000
	bl	printf
	mov	x0, x19
	mov	x1, #4609434218613702656        // =0x3ff8000000000000
	bl	printf
	mov	x0, x19
	mov	x1, x20
	bl	printf
	mov	x0, x19
	mov	x1, #4621819117588971520        // =0x4024000000000000
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.39
	add	x0, x0, :lo12:.L.str.39
	bl	printf
	mov	x23, xzr
	mov	w24, #57                        // =0x39
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	mov	w25, #18                        // =0x12
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_377:                              // =>This Inner Loop Header: Depth=1
	lsl	w8, w23, #3
	ldr	x0, [x22, x23, lsl #3]
	sub	w8, w8, w23
	add	w8, w8, #3
	and	w9, w8, #0xff
	mul	w9, w9, w24
	lsr	w9, w9, #10
	msub	w8, w9, w25, w8
	and	x8, x8, #0xff
	ldr	x1, [x22, x8, lsl #3]
	bl	fdim
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_380
// %bb.378:                             //   in Loop: Header=BB0_377 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_379:                              //   in Loop: Header=BB0_377 Depth=1
	add	x23, x23, #1
	cmp	x23, #18
	b.ne	.LBB0_377
	b	.LBB0_381
.LBB0_380:                              //   in Loop: Header=BB0_377 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_379
.LBB0_381:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	mov	w0, #39322                      // =0x999a
	mov	w1, #1092616192                 // =0x41200000
	movk	w0, #16025, lsl #16
	bl	fdimf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_509
// %bb.382:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_383:
	mov	w0, #13107                      // =0x3333
	mov	w1, #-1071644672                // =0xc0200000
	movk	w0, #48947, lsl #16
	bl	fdimf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_510
// %bb.384:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_385:
	mov	w0, #1065353216                 // =0x3f800000
	mov	w1, #1069547520                 // =0x3fc00000
	bl	fdimf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_511
// %bb.386:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_387:
	mov	w0, #1069547520                 // =0x3fc00000
	mov	w1, #1065353216                 // =0x3f800000
	bl	fdimf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_512
// %bb.388:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_389:
	mov	w1, #13107                      // =0x3333
	mov	w0, #-1071644672                // =0xc0200000
	movk	w1, #48947, lsl #16
	bl	fdimf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_513
// %bb.390:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_391:
	mov	w1, #39322                      // =0x999a
	mov	w0, #1092616192                 // =0x41200000
	movk	w1, #16025, lsl #16
	bl	fdimf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_514
// %bb.392:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_393:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x0, .L.str.40
	add	x0, x0, :lo12:.L.str.40
	bl	printf
	mov	x23, xzr
	mov	w24, #57                        // =0x39
	adrp	x19, .L.str.45
	add	x19, x19, :lo12:.L.str.45
	mov	w25, #18                        // =0x12
	adrp	x20, .L.str.46
	add	x20, x20, :lo12:.L.str.46
.LBB0_394:                              // =>This Inner Loop Header: Depth=1
	lsl	w8, w23, #3
	ldr	x0, [x22, x23, lsl #3]
	sub	w8, w8, w23
	add	w8, w8, #3
	and	w9, w8, #0xff
	mul	w9, w9, w24
	lsr	w9, w9, #10
	msub	w8, w9, w25, w8
	and	x8, x8, #0xff
	ldr	x1, [x22, x8, lsl #3]
	bl	nextafter
	mov	x1, x0
	mov	x21, x0
	bl	__unorddf2
	cbnz	w0, .LBB0_397
// %bb.395:                             //   in Loop: Header=BB0_394 Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	printf
.LBB0_396:                              //   in Loop: Header=BB0_394 Depth=1
	add	x23, x23, #1
	cmp	x23, #18
	b.ne	.LBB0_394
	b	.LBB0_398
.LBB0_397:                              //   in Loop: Header=BB0_394 Depth=1
	mov	x0, x19
	bl	printf
	b	.LBB0_396
.LBB0_398:
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	mov	w0, #39322                      // =0x999a
	mov	w1, #1092616192                 // =0x41200000
	movk	w0, #16025, lsl #16
	bl	nextafterf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_515
// %bb.399:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_400:
	mov	w0, #13107                      // =0x3333
	mov	w1, #-1071644672                // =0xc0200000
	movk	w0, #48947, lsl #16
	bl	nextafterf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_516
// %bb.401:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_402:
	mov	w0, #1065353216                 // =0x3f800000
	mov	w1, #1069547520                 // =0x3fc00000
	bl	nextafterf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_517
// %bb.403:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_404:
	mov	w0, #1069547520                 // =0x3fc00000
	mov	w1, #1065353216                 // =0x3f800000
	bl	nextafterf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_518
// %bb.405:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_406:
	mov	w1, #13107                      // =0x3333
	mov	w0, #-1071644672                // =0xc0200000
	movk	w1, #48947, lsl #16
	bl	nextafterf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_519
// %bb.407:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_408:
	mov	w1, #39322                      // =0x999a
	mov	w0, #1092616192                 // =0x41200000
	movk	w1, #16025, lsl #16
	bl	nextafterf
	mov	w1, w0
	mov	w19, w0
	bl	__unordsf2
	cbnz	w0, .LBB0_520
// %bb.409:
	mov	w0, w19
	bl	__extendsfdf2
	mov	x1, x0
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	printf
.LBB0_410:
	mov	w0, #10                         // =0xa
	bl	putchar
	mov	x0, #81363860455424             // =0x4a0000000000
	add	x1, x29, #28
	movk	x0, #49299, lsl #48
	bl	frexp
	ldr	w19, [x29, #28]
	mov	x20, x0
	mov	x0, #4604930618986332160        // =0x3fe8000000000000
	mov	w1, #-1070                      // =0xfffffbd2
	bl	ldexp
	mov	x21, x0
	mov	x0, #58923                      // =0xe62b
	movk	x0, #35696, lsl #16
	movk	x0, #4712, lsl #32
	bl	ilogb
	mov	w4, w0
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	mov	x1, x20
	mov	w2, w19
	mov	x3, x21
	bl	printf
	sub	x1, x29, #8
	mov	x0, #-4607745368753438720       // =0xc00e000000000000
	bl	modf
	mov	x19, x0
	sub	x1, x29, #16
	sub	x2, x29, #24
	mov	x0, #4612248968380809216        // =0x4002000000000000
	bl	sincos
	ldp	x4, x3, [x29, #-24]
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	ldur	x2, [x29, #-8]
	mov	x1, x19
	bl	printf
	mov	x0, #-4610560118520545280       // =0xc004000000000000
	bl	lround
	mov	x19, x0
	mov	x0, #4                          // =0x4
	movk	x0, #9780, lsl #16
	movk	x0, #27637, lsl #32
	movk	x0, #17164, lsl #48
	bl	llround
	mov	x20, x0
	mov	x0, #4612811918334230528        // =0x4004000000000000
	bl	lrint
	mov	x3, x0
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	mov	x1, x19
	mov	x2, x20
	mov	x4, #4363988038922010624        // =0x3c90000000000000
	bl	printf
	mov	x1, #70368744177664             // =0x400000000000
	mov	x0, xzr
	movk	x1, #49152, lsl #48
	bl	roundl
	mov	x20, x1
	mov	x1, #158329674399744            // =0x900000000000
	mov	x19, x0
	mov	x0, xzr
	movk	x1, #16385, lsl #48
	bl	sqrtl
	orr	x8, x1, #0x8000000000000000
	mov	x3, #140737488355328            // =0x800000000000
	mov	x2, xzr
	stp	x0, x8, [sp, #32]
	mov	x8, #70368744177664             // =0x400000000000
	mov	x4, xzr
	mov	x6, xzr
	movk	x8, #16384, lsl #48
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	movk	x3, #49152, lsl #48
	mov	x5, #-4611686018427387904       // =0xc000000000000000
	mov	x7, #-4611686018427387904       // =0xc000000000000000
	stp	xzr, x8, [sp, #16]
	stp	x19, x20, [sp]
	bl	printf
	mov	w0, wzr
	.cfi_def_cfa wsp, 160
	ldp	x20, x19, [sp, #144]            // 16-byte Folded Reload
	ldr	x25, [sp, #96]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #128]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #112]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #80]             // 16-byte Folded Reload
	add	sp, sp, #160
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
.LBB0_411:
	.cfi_restore_state
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_22
.LBB0_412:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_24
.LBB0_413:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_26
.LBB0_414:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_28
.LBB0_415:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_35
.LBB0_416:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_37
.LBB0_417:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_39
.LBB0_418:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_41
.LBB0_419:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_53
.LBB0_420:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_60
.LBB0_421:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_72
.LBB0_422:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_74
.LBB0_423:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_76
.LBB0_424:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_78
.LBB0_425:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_80
.LBB0_426:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_82
.LBB0_427:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_84
.LBB0_428:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_86
.LBB0_429:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_88
.LBB0_430:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_95
.LBB0_431:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_97
.LBB0_432:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_99
.LBB0_433:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_101
.LBB0_434:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_103
.LBB0_435:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_105
.LBB0_436:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_107
.LBB0_437:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_109
.LBB0_438:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_111
.LBB0_439:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_118
.LBB0_440:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_120
.LBB0_441:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_122
.LBB0_442:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_124
.LBB0_443:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_126
.LBB0_444:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_128
.LBB0_445:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_130
.LBB0_446:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_132
.LBB0_447:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_134
.LBB0_448:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_141
.LBB0_449:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_148
.LBB0_450:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_155
.LBB0_451:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_157
.LBB0_452:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_159
.LBB0_453:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_161
.LBB0_454:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_163
.LBB0_455:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_165
.LBB0_456:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_167
.LBB0_457:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_169
.LBB0_458:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_171
.LBB0_459:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_178
.LBB0_460:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_180
.LBB0_461:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_182
.LBB0_462:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_184
.LBB0_463:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_191
.LBB0_464:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_193
.LBB0_465:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_195
.LBB0_466:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_197
.LBB0_467:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_204
.LBB0_468:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_206
.LBB0_469:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_208
.LBB0_470:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_210
.LBB0_471:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_217
.LBB0_472:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_219
.LBB0_473:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_221
.LBB0_474:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_223
.LBB0_475:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_225
.LBB0_476:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_227
.LBB0_477:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_229
.LBB0_478:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_231
.LBB0_479:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_233
.LBB0_480:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_240
.LBB0_481:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_242
.LBB0_482:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_244
.LBB0_483:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_246
.LBB0_484:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_248
.LBB0_485:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_250
.LBB0_486:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_252
.LBB0_487:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_254
.LBB0_488:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_256
.LBB0_489:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_263
.LBB0_490:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_265
.LBB0_491:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_267
.LBB0_492:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_304
.LBB0_493:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_306
.LBB0_494:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_308
.LBB0_495:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_310
.LBB0_496:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_312
.LBB0_497:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_314
.LBB0_498:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_316
.LBB0_499:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_318
.LBB0_500:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_320
.LBB0_501:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_327
.LBB0_502:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_329
.LBB0_503:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_341
.LBB0_504:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_343
.LBB0_505:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_345
.LBB0_506:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_347
.LBB0_507:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_349
.LBB0_508:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_351
.LBB0_509:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_383
.LBB0_510:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_385
.LBB0_511:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_387
.LBB0_512:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_389
.LBB0_513:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_391
.LBB0_514:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_393
.LBB0_515:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_400
.LBB0_516:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_402
.LBB0_517:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_404
.LBB0_518:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_406
.LBB0_519:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_408
.LBB0_520:
	adrp	x0, .L.str.45
	add	x0, x0, :lo12:.L.str.45
	bl	printf
	b	.LBB0_410
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"sin"
	.size	.L.str, 4

	.type	values,@object                  // @values
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
values:
	.xword	0x0000000000000000              // double 0
	.xword	0x8000000000000000              // double -0
	.xword	0x3fd3333333333333              // double 0.29999999999999999
	.xword	0xbfe6666666666666              // double -0.69999999999999996
	.xword	0x3ff0000000000000              // double 1
	.xword	0x3ff8000000000000              // double 1.5
	.xword	0xc004000000000000              // double -2.5
	.xword	0x4024000000000000              // double 10
	.xword	0x40934a456d5cfaad              // double 1234.5678
	.xword	0xc12e848000000000              // double -1.0E+6
	.xword	0x4480f0cf064dd592              // double 1.0E+22
	.xword	0x3e112e0be826d695              // double 1.0000000000000001E-9
	.xword	0x4086340000000000              // double 710.5
	.xword	0xc087480000000000              // double -745
	.xword	0x7e37e43c8800759c              // double 1.0000000000000001E+300
	.xword	0x000012688b70e62b              // double 9.9999999999999694E-311
	.xword	0x7ff0000000000000              // double +Inf
	.xword	0x7ff8000000000000              // double NaN
	.size	values, 144

	.type	.L.str.1,@object                // @.str.1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.asciz	" |"
	.size	.L.str.1, 3

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"cos"
	.size	.L.str.3, 4

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"tan"
	.size	.L.str.4, 4

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"asin"
	.size	.L.str.5, 5

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"acos"
	.size	.L.str.6, 5

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"atan"
	.size	.L.str.7, 5

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"sinh"
	.size	.L.str.8, 5

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"cosh"
	.size	.L.str.9, 5

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"tanh"
	.size	.L.str.10, 5

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"asinh"
	.size	.L.str.11, 6

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"acosh"
	.size	.L.str.12, 6

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"atanh"
	.size	.L.str.13, 6

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"exp"
	.size	.L.str.14, 4

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"exp2"
	.size	.L.str.15, 5

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"expm1"
	.size	.L.str.16, 6

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"log"
	.size	.L.str.17, 4

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"log2"
	.size	.L.str.18, 5

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"log10"
	.size	.L.str.19, 6

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"log1p"
	.size	.L.str.20, 6

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"cbrt"
	.size	.L.str.21, 5

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"sqrt"
	.size	.L.str.22, 5

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"fabs"
	.size	.L.str.23, 5

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"floor"
	.size	.L.str.24, 6

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"ceil"
	.size	.L.str.25, 5

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	"trunc"
	.size	.L.str.26, 6

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"round"
	.size	.L.str.27, 6

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"rint"
	.size	.L.str.28, 5

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"nearbyint"
	.size	.L.str.29, 10

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"logb"
	.size	.L.str.30, 5

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	"pow"
	.size	.L.str.31, 4

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	"atan2"
	.size	.L.str.32, 6

	.type	.L.str.33,@object               // @.str.33
.L.str.33:
	.asciz	"hypot"
	.size	.L.str.33, 6

	.type	.L.str.34,@object               // @.str.34
.L.str.34:
	.asciz	"fmod"
	.size	.L.str.34, 5

	.type	.L.str.35,@object               // @.str.35
.L.str.35:
	.asciz	"remainder"
	.size	.L.str.35, 10

	.type	.L.str.36,@object               // @.str.36
.L.str.36:
	.asciz	"copysign"
	.size	.L.str.36, 9

	.type	.L.str.37,@object               // @.str.37
.L.str.37:
	.asciz	"fmin"
	.size	.L.str.37, 5

	.type	.L.str.38,@object               // @.str.38
.L.str.38:
	.asciz	"fmax"
	.size	.L.str.38, 5

	.type	.L.str.39,@object               // @.str.39
.L.str.39:
	.asciz	"fdim"
	.size	.L.str.39, 5

	.type	.L.str.40,@object               // @.str.40
.L.str.40:
	.asciz	"nextafter"
	.size	.L.str.40, 10

	.type	.L.str.41,@object               // @.str.41
.L.str.41:
	.asciz	"%g %d %g %d\n"
	.size	.L.str.41, 13

	.type	.L.str.42,@object               // @.str.42
.L.str.42:
	.asciz	"%g %g %.14g %.14g\n"
	.size	.L.str.42, 19

	.type	.L.str.43,@object               // @.str.43
.L.str.43:
	.asciz	"%ld %lld %ld %.17g\n"
	.size	.L.str.43, 20

	.type	.L.str.44,@object               // @.str.44
.L.str.44:
	.asciz	"%Lg %Lg %Lg %Lg %Lg %Lg\n"
	.size	.L.str.44, 25

	.type	.L.str.45,@object               // @.str.45
.L.str.45:
	.asciz	" nan"
	.size	.L.str.45, 5

	.type	.L.str.46,@object               // @.str.46
.L.str.46:
	.asciz	" %.14g"
	.size	.L.str.46, 7

	.type	.L.str.47,@object               // @.str.47
.L.str.47:
	.asciz	" %.5g"
	.size	.L.str.47, 6

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig

	.text
	.file	"long.c"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          // -- Begin function main
.LCPI0_0:
	.xword	0x0000000000000000              // fp128 0
	.xword	0x0000000000000000
.LCPI0_1:
	.xword	0x0000000000000000              // fp128 -0
	.xword	0x8000000000000000
.LCPI0_2:
	.xword	0x0000000000000000              // fp128 0.375
	.xword	0x3ffd800000000000
.LCPI0_3:
	.xword	0x0000000000000000              // fp128 -0.75
	.xword	0xbffe800000000000
.LCPI0_4:
	.xword	0x0000000000000000              // fp128 1
	.xword	0x3fff000000000000
.LCPI0_5:
	.xword	0x0000000000000000              // fp128 1.0625
	.xword	0x3fff100000000000
.LCPI0_6:
	.xword	0x0000000000000000              // fp128 -2.5
	.xword	0xc000400000000000
.LCPI0_7:
	.xword	0x0000000000000000              // fp128 7.25
	.xword	0x4001d00000000000
.LCPI0_8:
	.xword	0x0000000000000000              // fp128 20.5
	.xword	0x4003480000000000
.LCPI0_9:
	.xword	0x0000000000000000              // fp128 8.47032947254300339068322500679641962E-22
	.xword	0x3fb9000000000000
.LCPI0_10:
	.xword	0x0000000000000000              // fp128 +Inf
	.xword	0x7fff000000000000
.LCPI0_11:
	.xword	0x0000000000000000              // fp128 41.5
	.xword	0x40044c0000000000
.LCPI0_12:
	.xword	0x0000000000000000              // fp128 3
	.xword	0x4000800000000000
.LCPI0_13:
	.xword	0x0000000000000000              // fp128 -0.5
	.xword	0xbffe000000000000
.LCPI0_14:
	.xword	0x0000000000000000              // fp128 0.125
	.xword	0x3ffc000000000000
.LCPI0_15:
	.xword	0x0000000000000000              // fp128 0.5
	.xword	0x3ffe000000000000
.LCPI0_16:
	.xword	0x0000000000000000              // fp128 1.0E+5
	.xword	0x400f86a000000000
.LCPI0_17:
	.xword	0x0000000000000000              // fp128 60.5
	.xword	0x4004e40000000000
.LCPI0_18:
	.xword	0x0000000000000000              // fp128 2
	.xword	0x4000000000000000
.LCPI0_19:
	.xword	0x0000000000000000              // fp128 9.094947017729282379150390625E-13
	.xword	0x3fd7000000000000
.LCPI0_20:
	.xword	0x0000000000000000              // fp128 -9.094947017729282379150390625E-13
	.xword	0xbfd7000000000000
.LCPI0_21:
	.xword	0x0000000000000000              // fp128 -1
	.xword	0xbfff000000000000
.LCPI0_22:
	.xword	0x0000000000000000              // fp128 -8.27180612553027674871408692069962854E-25
	.xword	0xbfaf000000000000
	.text
	.globl	main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #464
	.cfi_def_cfa_offset 464
	str	d8, [sp, #352]                  // 8-byte Folded Spill
	stp	x29, x30, [sp, #368]            // 16-byte Folded Spill
	stp	x28, x27, [sp, #384]            // 16-byte Folded Spill
	stp	x26, x25, [sp, #400]            // 16-byte Folded Spill
	stp	x24, x23, [sp, #416]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #432]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #448]            // 16-byte Folded Spill
	add	x29, sp, #368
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
	.cfi_remember_state
	adrp	x8, .LCPI0_0
	adrp	x9, .LCPI0_3
	mov	x22, xzr
	ldr	q0, [x8, :lo12:.LCPI0_0]
	adrp	x8, .LCPI0_1
	adrp	x23, one
	add	x23, x23, :lo12:one
	adrp	x19, .L.str
	add	x19, x19, :lo12:.L.str
	str	q0, [sp, #144]                  // 16-byte Folded Spill
	ldr	q0, [x8, :lo12:.LCPI0_1]
	adrp	x8, .LCPI0_2
	adrp	x20, .L.str.42
	add	x20, x20, :lo12:.L.str.42
	adrp	x21, .L.str.43
	add	x21, x21, :lo12:.L.str.43
	str	q0, [sp, #112]                  // 16-byte Folded Spill
	ldr	q0, [x8, :lo12:.LCPI0_2]
	adrp	x8, .LCPI0_4
	str	q0, [sp, #96]                   // 16-byte Folded Spill
	ldr	q0, [x9, :lo12:.LCPI0_3]
	adrp	x9, .LCPI0_6
	str	q0, [sp, #80]                   // 16-byte Folded Spill
	ldr	q0, [x8, :lo12:.LCPI0_4]
	adrp	x8, .LCPI0_5
	str	q0, [sp, #160]                  // 16-byte Folded Spill
	ldr	q0, [x8, :lo12:.LCPI0_5]
	adrp	x8, .LCPI0_7
	str	q0, [sp, #64]                   // 16-byte Folded Spill
	ldr	q0, [x9, :lo12:.LCPI0_6]
	adrp	x9, .LCPI0_9
	str	q0, [sp, #48]                   // 16-byte Folded Spill
	ldr	q0, [x8, :lo12:.LCPI0_7]
	adrp	x8, .LCPI0_8
	str	q0, [sp, #128]                  // 16-byte Folded Spill
	ldr	q0, [x8, :lo12:.LCPI0_8]
	adrp	x8, .LCPI0_10
	str	q0, [sp, #32]                   // 16-byte Folded Spill
	ldr	q0, [x9, :lo12:.LCPI0_9]
	str	q0, [sp, #16]                   // 16-byte Folded Spill
	ldr	q0, [x8, :lo12:.LCPI0_10]
	str	q0, [sp]                        // 16-byte Folded Spill
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	add	x24, x23, x22
	mov	x0, x19
	ldr	x1, [x24]
	bl	printf
	ldr	x24, [x24, #8]
	ldr	q0, [sp, #144]                  // 16-byte Folded Reload
	blr	x24
	mov	v1.16b, v0.16b
	str	q0, [sp, #176]                  // 16-byte Folded Spill
	bl	__unordtf2
	cbnz	w0, .LBB0_24
// %bb.2:                               //   in Loop: Header=BB0_1 Depth=1
	ldr	q0, [sp, #176]                  // 16-byte Folded Reload
	mov	x0, x21
	bl	printf
.LBB0_3:                                //   in Loop: Header=BB0_1 Depth=1
	ldr	q0, [sp, #112]                  // 16-byte Folded Reload
	blr	x24
	mov	v1.16b, v0.16b
	str	q0, [sp, #176]                  // 16-byte Folded Spill
	bl	__unordtf2
	cbnz	w0, .LBB0_25
// %bb.4:                               //   in Loop: Header=BB0_1 Depth=1
	ldr	q0, [sp, #176]                  // 16-byte Folded Reload
	mov	x0, x21
	bl	printf
.LBB0_5:                                //   in Loop: Header=BB0_1 Depth=1
	ldr	q0, [sp, #96]                   // 16-byte Folded Reload
	blr	x24
	mov	v1.16b, v0.16b
	str	q0, [sp, #176]                  // 16-byte Folded Spill
	bl	__unordtf2
	cbnz	w0, .LBB0_26
// %bb.6:                               //   in Loop: Header=BB0_1 Depth=1
	ldr	q0, [sp, #176]                  // 16-byte Folded Reload
	mov	x0, x21
	bl	printf
.LBB0_7:                                //   in Loop: Header=BB0_1 Depth=1
	ldr	q0, [sp, #80]                   // 16-byte Folded Reload
	blr	x24
	mov	v1.16b, v0.16b
	str	q0, [sp, #176]                  // 16-byte Folded Spill
	bl	__unordtf2
	cbnz	w0, .LBB0_27
// %bb.8:                               //   in Loop: Header=BB0_1 Depth=1
	ldr	q0, [sp, #176]                  // 16-byte Folded Reload
	mov	x0, x21
	bl	printf
.LBB0_9:                                //   in Loop: Header=BB0_1 Depth=1
	ldr	q0, [sp, #160]                  // 16-byte Folded Reload
	blr	x24
	mov	v1.16b, v0.16b
	str	q0, [sp, #176]                  // 16-byte Folded Spill
	bl	__unordtf2
	cbnz	w0, .LBB0_28
// %bb.10:                              //   in Loop: Header=BB0_1 Depth=1
	ldr	q0, [sp, #176]                  // 16-byte Folded Reload
	mov	x0, x21
	bl	printf
.LBB0_11:                               //   in Loop: Header=BB0_1 Depth=1
	ldr	q0, [sp, #64]                   // 16-byte Folded Reload
	blr	x24
	mov	v1.16b, v0.16b
	str	q0, [sp, #176]                  // 16-byte Folded Spill
	bl	__unordtf2
	cbnz	w0, .LBB0_29
// %bb.12:                              //   in Loop: Header=BB0_1 Depth=1
	ldr	q0, [sp, #176]                  // 16-byte Folded Reload
	mov	x0, x21
	bl	printf
.LBB0_13:                               //   in Loop: Header=BB0_1 Depth=1
	ldr	q0, [sp, #48]                   // 16-byte Folded Reload
	blr	x24
	mov	v1.16b, v0.16b
	str	q0, [sp, #176]                  // 16-byte Folded Spill
	bl	__unordtf2
	cbnz	w0, .LBB0_30
// %bb.14:                              //   in Loop: Header=BB0_1 Depth=1
	ldr	q0, [sp, #176]                  // 16-byte Folded Reload
	mov	x0, x21
	bl	printf
.LBB0_15:                               //   in Loop: Header=BB0_1 Depth=1
	ldr	q0, [sp, #128]                  // 16-byte Folded Reload
	blr	x24
	mov	v1.16b, v0.16b
	str	q0, [sp, #176]                  // 16-byte Folded Spill
	bl	__unordtf2
	cbnz	w0, .LBB0_31
// %bb.16:                              //   in Loop: Header=BB0_1 Depth=1
	ldr	q0, [sp, #176]                  // 16-byte Folded Reload
	mov	x0, x21
	bl	printf
.LBB0_17:                               //   in Loop: Header=BB0_1 Depth=1
	ldr	q0, [sp, #32]                   // 16-byte Folded Reload
	blr	x24
	mov	v1.16b, v0.16b
	str	q0, [sp, #176]                  // 16-byte Folded Spill
	bl	__unordtf2
	cbnz	w0, .LBB0_32
// %bb.18:                              //   in Loop: Header=BB0_1 Depth=1
	ldr	q0, [sp, #176]                  // 16-byte Folded Reload
	mov	x0, x21
	bl	printf
.LBB0_19:                               //   in Loop: Header=BB0_1 Depth=1
	ldr	q0, [sp, #16]                   // 16-byte Folded Reload
	blr	x24
	mov	v1.16b, v0.16b
	str	q0, [sp, #176]                  // 16-byte Folded Spill
	bl	__unordtf2
	cbnz	w0, .LBB0_33
// %bb.20:                              //   in Loop: Header=BB0_1 Depth=1
	ldr	q0, [sp, #176]                  // 16-byte Folded Reload
	mov	x0, x21
	bl	printf
.LBB0_21:                               //   in Loop: Header=BB0_1 Depth=1
	ldr	q0, [sp]                        // 16-byte Folded Reload
	blr	x24
	mov	v1.16b, v0.16b
	str	q0, [sp, #176]                  // 16-byte Folded Spill
	bl	__unordtf2
	cbnz	w0, .LBB0_34
// %bb.22:                              //   in Loop: Header=BB0_1 Depth=1
	ldr	q0, [sp, #176]                  // 16-byte Folded Reload
	mov	x0, x21
	bl	printf
.LBB0_23:                               //   in Loop: Header=BB0_1 Depth=1
	mov	w0, #10                         // =0xa
	bl	putchar
	add	x22, x22, #16
	cmp	x22, #544
	b.ne	.LBB0_1
	b	.LBB0_35
.LBB0_24:                               //   in Loop: Header=BB0_1 Depth=1
	mov	x0, x20
	bl	printf
	b	.LBB0_3
.LBB0_25:                               //   in Loop: Header=BB0_1 Depth=1
	mov	x0, x20
	bl	printf
	b	.LBB0_5
.LBB0_26:                               //   in Loop: Header=BB0_1 Depth=1
	mov	x0, x20
	bl	printf
	b	.LBB0_7
.LBB0_27:                               //   in Loop: Header=BB0_1 Depth=1
	mov	x0, x20
	bl	printf
	b	.LBB0_9
.LBB0_28:                               //   in Loop: Header=BB0_1 Depth=1
	mov	x0, x20
	bl	printf
	b	.LBB0_11
.LBB0_29:                               //   in Loop: Header=BB0_1 Depth=1
	mov	x0, x20
	bl	printf
	b	.LBB0_13
.LBB0_30:                               //   in Loop: Header=BB0_1 Depth=1
	mov	x0, x20
	bl	printf
	b	.LBB0_15
.LBB0_31:                               //   in Loop: Header=BB0_1 Depth=1
	mov	x0, x20
	bl	printf
	b	.LBB0_17
.LBB0_32:                               //   in Loop: Header=BB0_1 Depth=1
	mov	x0, x20
	bl	printf
	b	.LBB0_19
.LBB0_33:                               //   in Loop: Header=BB0_1 Depth=1
	mov	x0, x20
	bl	printf
	b	.LBB0_21
.LBB0_34:                               //   in Loop: Header=BB0_1 Depth=1
	mov	x0, x20
	bl	printf
	b	.LBB0_23
.LBB0_35:
	mov	x22, xzr
	adrp	x23, two
	add	x23, x23, :lo12:two
	adrp	x19, .L.str
	add	x19, x19, :lo12:.L.str
	adrp	x24, main.in
	add	x24, x24, :lo12:main.in
	mov	w25, #117                       // =0x75
	adrp	x20, .L.str.42
	add	x20, x20, :lo12:.L.str.42
	mov	w26, #11                        // =0xb
	adrp	x21, .L.str.43
	add	x21, x21, :lo12:.L.str.43
	b	.LBB0_37
.LBB0_36:                               //   in Loop: Header=BB0_37 Depth=1
	mov	w0, #10                         // =0xa
	bl	putchar
	add	x22, x22, #1
	cmp	x22, #9
	b.eq	.LBB0_42
.LBB0_37:                               // =>This Loop Header: Depth=1
                                        //     Child Loop BB0_38 Depth 2
	add	x27, x23, x22, lsl #4
	mov	x0, x19
	ldr	x1, [x27]
	bl	printf
	ldr	x27, [x27, #8]
	mov	x28, xzr
.LBB0_38:                               //   Parent Loop BB0_37 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	add	w8, w28, w28, lsl #1
	ldr	q0, [x24, x28, lsl #4]
	add	w8, w8, #5
	and	w9, w8, #0xff
	mul	w9, w9, w25
	lsr	w9, w9, #8
	sub	w10, w8, w9
	and	w10, w10, #0xfe
	add	w9, w9, w10, lsr #1
	lsr	w9, w9, #3
	msub	w8, w9, w26, w8
	and	x8, x8, #0xff
	ldr	q1, [x24, x8, lsl #4]
	blr	x27
	mov	v1.16b, v0.16b
	str	q0, [sp, #176]                  // 16-byte Folded Spill
	bl	__unordtf2
	cbnz	w0, .LBB0_41
// %bb.39:                              //   in Loop: Header=BB0_38 Depth=2
	ldr	q0, [sp, #176]                  // 16-byte Folded Reload
	mov	x0, x21
	bl	printf
.LBB0_40:                               //   in Loop: Header=BB0_38 Depth=2
	add	x28, x28, #1
	cmp	x28, #11
	b.ne	.LBB0_38
	b	.LBB0_36
.LBB0_41:                               //   in Loop: Header=BB0_38 Depth=2
	mov	x0, x20
	bl	printf
	b	.LBB0_40
.LBB0_42:
	adrp	x8, .LCPI0_11
	adrp	x9, .LCPI0_12
	ldr	q0, [x8, :lo12:.LCPI0_11]
	ldr	q1, [x9, :lo12:.LCPI0_12]
	adrp	x8, .LCPI0_13
	stur	q0, [x29, #-48]
	stur	q1, [x29, #-64]
	ldr	q1, [x8, :lo12:.LCPI0_13]
	ldr	q0, [sp, #128]                  // 16-byte Folded Reload
	stur	q0, [x29, #-80]
	ldr	q0, [sp, #160]                  // 16-byte Folded Reload
	stur	q0, [x29, #-96]
	ldur	q0, [x29, #-96]
	str	q1, [sp, #112]                  // 16-byte Folded Spill
	bl	__multf3
	bl	lgammal
	adrp	x8, signgam
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	ldr	w1, [x8, :lo12:signgam]
	bl	printf
	ldur	q0, [x29, #-48]
	sub	x0, x29, #4
	stur	q0, [x29, #-160]
	ldurb	w8, [x29, #-145]
	eor	w8, w8, #0x80
	sturb	w8, [x29, #-145]
	ldur	q0, [x29, #-160]
	bl	frexpl
	mov	v1.16b, v0.16b
	str	q0, [sp, #176]                  // 16-byte Folded Spill
	bl	__unordtf2
	cbnz	w0, .LBB0_69
// %bb.43:
	ldr	q0, [sp, #176]                  // 16-byte Folded Reload
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
.LBB0_44:
	ldur	q0, [x29, #-48]
	sub	x0, x29, #112
	stur	q0, [x29, #-176]
	ldurb	w8, [x29, #-161]
	eor	w8, w8, #0x80
	sturb	w8, [x29, #-161]
	ldur	q0, [x29, #-176]
	bl	modfl
	mov	v1.16b, v0.16b
	str	q0, [sp, #176]                  // 16-byte Folded Spill
	bl	__unordtf2
	cbnz	w0, .LBB0_70
// %bb.45:
	ldr	q0, [sp, #176]                  // 16-byte Folded Reload
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
.LBB0_46:
	ldur	q0, [x29, #-112]
	mov	v1.16b, v0.16b
	str	q0, [sp, #176]                  // 16-byte Folded Spill
	bl	__unordtf2
	cbnz	w0, .LBB0_71
// %bb.47:
	ldr	q0, [sp, #176]                  // 16-byte Folded Reload
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
.LBB0_48:
	adrp	x8, .LCPI0_14
	ldur	w19, [x29, #-4]
	ldur	q0, [x29, #-64]
	ldr	q1, [x8, :lo12:.LCPI0_14]
	bl	__multf3
	bl	ilogbl
	mov	w2, w0
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	mov	w1, w19
	bl	printf
	adrp	x8, .LCPI0_15
	ldur	q0, [x29, #-64]
	ldr	q1, [x8, :lo12:.LCPI0_15]
	str	q1, [sp, #176]                  // 16-byte Folded Spill
	bl	__multf3
	mov	w0, #-900                       // =0xfffffc7c
	bl	ldexpl
	mov	v1.16b, v0.16b
	str	q0, [sp, #128]                  // 16-byte Folded Spill
	bl	__unordtf2
	cbnz	w0, .LBB0_72
// %bb.49:
	ldr	q0, [sp, #128]                  // 16-byte Folded Reload
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
.LBB0_50:
	ldur	q0, [x29, #-64]
	ldr	q1, [sp, #176]                  // 16-byte Folded Reload
	bl	__multf3
	mov	w0, #100                        // =0x64
	bl	scalblnl
	mov	v1.16b, v0.16b
	str	q0, [sp, #128]                  // 16-byte Folded Spill
	bl	__unordtf2
	cbnz	w0, .LBB0_73
// %bb.51:
	ldr	q0, [sp, #128]                  // 16-byte Folded Reload
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
.LBB0_52:
	ldur	q0, [x29, #-48]
	ldur	q1, [x29, #-64]
	sub	x0, x29, #8
	bl	remquol
	mov	v1.16b, v0.16b
	str	q0, [sp, #128]                  // 16-byte Folded Spill
	bl	__unordtf2
	cbnz	w0, .LBB0_74
// %bb.53:
	ldr	q0, [sp, #128]                  // 16-byte Folded Reload
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
.LBB0_54:
	ldur	w1, [x29, #-8]
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	bl	printf
	adrp	x8, .LCPI0_16
	ldur	q0, [x29, #-96]
	ldr	q1, [x8, :lo12:.LCPI0_16]
	bl	__multf3
	sub	x0, x29, #128
	sub	x1, x29, #144
	bl	sincosl
	ldur	q0, [x29, #-128]
	mov	v1.16b, v0.16b
	str	q0, [sp, #128]                  // 16-byte Folded Spill
	bl	__unordtf2
	cbnz	w0, .LBB0_75
// %bb.55:
	ldr	q0, [sp, #128]                  // 16-byte Folded Reload
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
.LBB0_56:
	ldur	q0, [x29, #-144]
	mov	v1.16b, v0.16b
	str	q0, [sp, #128]                  // 16-byte Folded Spill
	bl	__unordtf2
	cbnz	w0, .LBB0_76
// %bb.57:
	ldr	q0, [sp, #128]                  // 16-byte Folded Reload
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
.LBB0_58:
	ldur	q0, [x29, #-96]
	mov	w0, #1000                       // =0x3e8
	bl	ldexpl
	bl	sinl
	mov	v1.16b, v0.16b
	str	q0, [sp, #128]                  // 16-byte Folded Spill
	bl	__unordtf2
	cbnz	w0, .LBB0_77
// %bb.59:
	ldr	q0, [sp, #128]                  // 16-byte Folded Reload
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
.LBB0_60:
	ldur	q0, [x29, #-80]
	mov	w0, #3                          // =0x3
	bl	jnl
	mov	v1.16b, v0.16b
	str	q0, [sp, #128]                  // 16-byte Folded Spill
	bl	__unordtf2
	cbnz	w0, .LBB0_78
// %bb.61:
	ldr	q0, [sp, #128]                  // 16-byte Folded Reload
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
.LBB0_62:
	ldur	q0, [x29, #-80]
	mov	w0, #20                         // =0x14
	bl	jnl
	mov	v1.16b, v0.16b
	str	q0, [sp, #128]                  // 16-byte Folded Spill
	bl	__unordtf2
	cbnz	w0, .LBB0_79
// %bb.63:
	ldr	q0, [sp, #128]                  // 16-byte Folded Reload
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
.LBB0_64:
	ldur	q0, [x29, #-80]
	mov	w0, #4                          // =0x4
	bl	ynl
	mov	v1.16b, v0.16b
	str	q0, [sp, #128]                  // 16-byte Folded Spill
	bl	__unordtf2
	cbnz	w0, .LBB0_80
// %bb.65:
	ldr	q0, [sp, #128]                  // 16-byte Folded Reload
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
.LBB0_66:
	adrp	x8, .LCPI0_17
	mov	w0, #-3                         // =0xfffffffd
	ldr	q0, [x8, :lo12:.LCPI0_17]
	bl	ynl
	mov	v1.16b, v0.16b
	str	q0, [sp, #128]                  // 16-byte Folded Spill
	bl	__unordtf2
	cbnz	w0, .LBB0_81
// %bb.67:
	ldr	q0, [sp, #128]                  // 16-byte Folded Reload
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
.LBB0_68:
	adrp	x8, .LCPI0_18
	ldur	q0, [x29, #-96]
	ldr	q1, [x8, :lo12:.LCPI0_18]
	str	q1, [sp, #128]                  // 16-byte Folded Spill
	bl	nextafterl
	ldr	q1, [sp, #160]                  // 16-byte Folded Reload
	bl	__gttf2
	ldur	q0, [x29, #-96]
	ldr	q1, [sp, #128]                  // 16-byte Folded Reload
	cmp	w0, #0
	cset	w19, gt
	bl	nextafterl
	ldr	q1, [sp, #144]                  // 16-byte Folded Reload
	bl	nextafterl
	ldr	q1, [sp, #160]                  // 16-byte Folded Reload
	bl	__eqtf2
	cmp	w0, #0
	adrp	x0, .L.str.5
	add	x0, x0, :lo12:.L.str.5
	cset	w2, eq
	mov	w1, w19
	bl	printf
	ldur	q0, [x29, #-96]
	bl	__trunctfdf2
	ldr	q1, [sp, #128]                  // 16-byte Folded Reload
	bl	nexttoward
	ldur	q1, [x29, #-96]
	fmov	d8, d0
	mov	v0.16b, v1.16b
	bl	__trunctfsf2
	ldr	q1, [sp, #176]                  // 16-byte Folded Reload
	bl	nexttowardf
	fcvt	d1, s0
	fmov	d0, d8
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	bl	printf
	adrp	x8, .LCPI0_19
	ldur	q0, [x29, #-96]
	ldr	q1, [x8, :lo12:.LCPI0_19]
	bl	__addtf3
	ldur	q2, [x29, #-96]
	str	q0, [sp, #160]                  // 16-byte Folded Spill
	adrp	x8, .LCPI0_20
	ldr	q1, [x8, :lo12:.LCPI0_20]
	mov	v0.16b, v2.16b
	bl	__addtf3
	mov	v1.16b, v0.16b
	adrp	x8, .LCPI0_21
	ldr	q0, [sp, #160]                  // 16-byte Folded Reload
	ldr	q2, [x8, :lo12:.LCPI0_21]
	bl	fmal
	adrp	x8, .LCPI0_22
	ldr	q1, [x8, :lo12:.LCPI0_22]
	bl	__eqtf2
	ldur	q0, [x29, #-64]
	ldr	q1, [sp, #112]                  // 16-byte Folded Reload
	cmp	w0, #0
	cset	w19, eq
	bl	__multf3
	bl	lroundl
	ldur	q0, [x29, #-64]
	ldr	q1, [sp, #176]                  // 16-byte Folded Reload
	mov	x20, x0
	bl	__multf3
	bl	lrintl
	mov	x3, x0
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	mov	w1, w19
	mov	x2, x20
	bl	printf
	mov	w0, wzr
	.cfi_def_cfa wsp, 464
	ldp	x20, x19, [sp, #448]            // 16-byte Folded Reload
	ldr	d8, [sp, #352]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #432]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #416]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #400]            // 16-byte Folded Reload
	ldp	x28, x27, [sp, #384]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #368]            // 16-byte Folded Reload
	add	sp, sp, #464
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
	.cfi_restore b8
	ret
.LBB0_69:
	.cfi_restore_state
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB0_44
.LBB0_70:
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB0_46
.LBB0_71:
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB0_48
.LBB0_72:
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB0_50
.LBB0_73:
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB0_52
.LBB0_74:
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB0_54
.LBB0_75:
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB0_56
.LBB0_76:
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB0_58
.LBB0_77:
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB0_60
.LBB0_78:
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB0_62
.LBB0_79:
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB0_64
.LBB0_80:
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB0_66
.LBB0_81:
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB0_68
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.type	main.in,@object                 // @main.in
	.section	.rodata,"a",@progbits
	.p2align	4, 0x0
main.in:
	.xword	0x0000000000000000              // fp128 0
	.xword	0x0000000000000000
	.xword	0x0000000000000000              // fp128 -0
	.xword	0x8000000000000000
	.xword	0x0000000000000000              // fp128 0.375
	.xword	0x3ffd800000000000
	.xword	0x0000000000000000              // fp128 -0.75
	.xword	0xbffe800000000000
	.xword	0x0000000000000000              // fp128 1
	.xword	0x3fff000000000000
	.xword	0x0000000000000000              // fp128 1.0625
	.xword	0x3fff100000000000
	.xword	0x0000000000000000              // fp128 -2.5
	.xword	0xc000400000000000
	.xword	0x0000000000000000              // fp128 7.25
	.xword	0x4001d00000000000
	.xword	0x0000000000000000              // fp128 20.5
	.xword	0x4003480000000000
	.xword	0x0000000000000000              // fp128 8.47032947254300339068322500679641962E-22
	.xword	0x3fb9000000000000
	.xword	0x0000000000000000              // fp128 +Inf
	.xword	0x7fff000000000000
	.size	main.in, 176

	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%s"
	.size	.L.str, 3

	.type	one,@object                     // @one
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
one:
	.xword	.L.str.8
	.xword	expl
	.xword	.L.str.9
	.xword	expm1l
	.xword	.L.str.10
	.xword	exp2l
	.xword	.L.str.11
	.xword	logl
	.xword	.L.str.12
	.xword	log2l
	.xword	.L.str.13
	.xword	log10l
	.xword	.L.str.14
	.xword	log1pl
	.xword	.L.str.15
	.xword	sinl
	.xword	.L.str.16
	.xword	cosl
	.xword	.L.str.17
	.xword	tanl
	.xword	.L.str.18
	.xword	asinl
	.xword	.L.str.19
	.xword	acosl
	.xword	.L.str.20
	.xword	atanl
	.xword	.L.str.21
	.xword	sinhl
	.xword	.L.str.22
	.xword	coshl
	.xword	.L.str.23
	.xword	tanhl
	.xword	.L.str.24
	.xword	asinhl
	.xword	.L.str.25
	.xword	acoshl
	.xword	.L.str.26
	.xword	atanhl
	.xword	.L.str.27
	.xword	cbrtl
	.xword	.L.str.28
	.xword	erfl
	.xword	.L.str.29
	.xword	erfcl
	.xword	.L.str.30
	.xword	tgammal
	.xword	.L.str.31
	.xword	lgammal
	.xword	.L.str.32
	.xword	sqrtl
	.xword	.L.str.33
	.xword	j0l
	.xword	.L.str.34
	.xword	j1l
	.xword	.L.str.35
	.xword	y0l
	.xword	.L.str.36
	.xword	y1l
	.xword	.L.str.37
	.xword	rintl
	.xword	.L.str.38
	.xword	nearbyintl
	.xword	.L.str.39
	.xword	roundl
	.xword	.L.str.40
	.xword	roundevenl
	.xword	.L.str.41
	.xword	logbl
	.size	one, 544

	.type	two,@object                     // @two
	.p2align	3, 0x0
two:
	.xword	.L.str.44
	.xword	atan2l
	.xword	.L.str.45
	.xword	powl
	.xword	.L.str.46
	.xword	hypotl
	.xword	.L.str.47
	.xword	fmodl
	.xword	.L.str.48
	.xword	remainderl
	.xword	.L.str.49
	.xword	fdiml
	.xword	.L.str.50
	.xword	fminl
	.xword	.L.str.51
	.xword	fmaxl
	.xword	.L.str.52
	.xword	copysignl
	.size	two, 144

	.type	.L.str.2,@object                // @.str.2
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.2:
	.asciz	"signgam %d\n"
	.size	.L.str.2, 12

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	" %d %d"
	.size	.L.str.3, 7

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	" %d\n"
	.size	.L.str.4, 5

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	" %d %d\n"
	.size	.L.str.5, 8

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"%a %a\n"
	.size	.L.str.6, 7

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"%d %ld %ld\n"
	.size	.L.str.7, 12

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"expl"
	.size	.L.str.8, 5

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"expm1l"
	.size	.L.str.9, 7

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"exp2l"
	.size	.L.str.10, 6

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"logl"
	.size	.L.str.11, 5

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"log2l"
	.size	.L.str.12, 6

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"log10l"
	.size	.L.str.13, 7

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"log1pl"
	.size	.L.str.14, 7

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"sinl"
	.size	.L.str.15, 5

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"cosl"
	.size	.L.str.16, 5

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"tanl"
	.size	.L.str.17, 5

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"asinl"
	.size	.L.str.18, 6

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"acosl"
	.size	.L.str.19, 6

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"atanl"
	.size	.L.str.20, 6

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"sinhl"
	.size	.L.str.21, 6

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"coshl"
	.size	.L.str.22, 6

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"tanhl"
	.size	.L.str.23, 6

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"asinhl"
	.size	.L.str.24, 7

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"acoshl"
	.size	.L.str.25, 7

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	"atanhl"
	.size	.L.str.26, 7

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"cbrtl"
	.size	.L.str.27, 6

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"erfl"
	.size	.L.str.28, 5

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"erfcl"
	.size	.L.str.29, 6

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"tgammal"
	.size	.L.str.30, 8

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	"lgammal"
	.size	.L.str.31, 8

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	"sqrtl"
	.size	.L.str.32, 6

	.type	.L.str.33,@object               // @.str.33
.L.str.33:
	.asciz	"j0l"
	.size	.L.str.33, 4

	.type	.L.str.34,@object               // @.str.34
.L.str.34:
	.asciz	"j1l"
	.size	.L.str.34, 4

	.type	.L.str.35,@object               // @.str.35
.L.str.35:
	.asciz	"y0l"
	.size	.L.str.35, 4

	.type	.L.str.36,@object               // @.str.36
.L.str.36:
	.asciz	"y1l"
	.size	.L.str.36, 4

	.type	.L.str.37,@object               // @.str.37
.L.str.37:
	.asciz	"rintl"
	.size	.L.str.37, 6

	.type	.L.str.38,@object               // @.str.38
.L.str.38:
	.asciz	"nearbyintl"
	.size	.L.str.38, 11

	.type	.L.str.39,@object               // @.str.39
.L.str.39:
	.asciz	"roundl"
	.size	.L.str.39, 7

	.type	.L.str.40,@object               // @.str.40
.L.str.40:
	.asciz	"roundevenl"
	.size	.L.str.40, 11

	.type	.L.str.41,@object               // @.str.41
.L.str.41:
	.asciz	"logbl"
	.size	.L.str.41, 6

	.type	.L.str.42,@object               // @.str.42
.L.str.42:
	.asciz	" nan"
	.size	.L.str.42, 5

	.type	.L.str.43,@object               // @.str.43
.L.str.43:
	.asciz	" %.13Lg"
	.size	.L.str.43, 8

	.type	.L.str.44,@object               // @.str.44
.L.str.44:
	.asciz	"atan2l"
	.size	.L.str.44, 7

	.type	.L.str.45,@object               // @.str.45
.L.str.45:
	.asciz	"powl"
	.size	.L.str.45, 5

	.type	.L.str.46,@object               // @.str.46
.L.str.46:
	.asciz	"hypotl"
	.size	.L.str.46, 7

	.type	.L.str.47,@object               // @.str.47
.L.str.47:
	.asciz	"fmodl"
	.size	.L.str.47, 6

	.type	.L.str.48,@object               // @.str.48
.L.str.48:
	.asciz	"remainderl"
	.size	.L.str.48, 11

	.type	.L.str.49,@object               // @.str.49
.L.str.49:
	.asciz	"fdiml"
	.size	.L.str.49, 6

	.type	.L.str.50,@object               // @.str.50
.L.str.50:
	.asciz	"fminl"
	.size	.L.str.50, 6

	.type	.L.str.51,@object               // @.str.51
.L.str.51:
	.asciz	"fmaxl"
	.size	.L.str.51, 6

	.type	.L.str.52,@object               // @.str.52
.L.str.52:
	.asciz	"copysignl"
	.size	.L.str.52, 10

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym lgammal
	.addrsig_sym sinl
	.addrsig_sym expl
	.addrsig_sym expm1l
	.addrsig_sym exp2l
	.addrsig_sym logl
	.addrsig_sym log2l
	.addrsig_sym log10l
	.addrsig_sym log1pl
	.addrsig_sym cosl
	.addrsig_sym tanl
	.addrsig_sym asinl
	.addrsig_sym acosl
	.addrsig_sym atanl
	.addrsig_sym sinhl
	.addrsig_sym coshl
	.addrsig_sym tanhl
	.addrsig_sym asinhl
	.addrsig_sym acoshl
	.addrsig_sym atanhl
	.addrsig_sym cbrtl
	.addrsig_sym erfl
	.addrsig_sym erfcl
	.addrsig_sym tgammal
	.addrsig_sym sqrtl
	.addrsig_sym j0l
	.addrsig_sym j1l
	.addrsig_sym y0l
	.addrsig_sym y1l
	.addrsig_sym rintl
	.addrsig_sym nearbyintl
	.addrsig_sym roundl
	.addrsig_sym roundevenl
	.addrsig_sym logbl
	.addrsig_sym atan2l
	.addrsig_sym powl
	.addrsig_sym hypotl
	.addrsig_sym fmodl
	.addrsig_sym remainderl
	.addrsig_sym fdiml
	.addrsig_sym fminl
	.addrsig_sym fmaxl
	.addrsig_sym copysignl

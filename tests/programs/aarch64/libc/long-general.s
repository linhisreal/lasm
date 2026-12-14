	.text
	.file	"long.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #224
	.cfi_def_cfa_offset 224
	stp	x29, x30, [sp, #128]            // 16-byte Folded Spill
	stp	x28, x27, [sp, #144]            // 16-byte Folded Spill
	stp	x26, x25, [sp, #160]            // 16-byte Folded Spill
	stp	x24, x23, [sp, #176]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #192]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #208]            // 16-byte Folded Spill
	add	x29, sp, #128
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
	mov	x25, xzr
	adrp	x26, one
	add	x26, x26, :lo12:one
	adrp	x19, .L.str
	add	x19, x19, :lo12:.L.str
	adrp	x24, main.in
	add	x24, x24, :lo12:main.in
	adrp	x20, .L.str.42
	add	x20, x20, :lo12:.L.str.42
	adrp	x21, .L.str.43
	add	x21, x21, :lo12:.L.str.43
	b	.LBB0_2
.LBB0_1:                                //   in Loop: Header=BB0_2 Depth=1
	mov	w0, #10                         // =0xa
	bl	putchar
	add	x25, x25, #1
	cmp	x25, #34
	b.eq	.LBB0_7
.LBB0_2:                                // =>This Loop Header: Depth=1
                                        //     Child Loop BB0_3 Depth 2
	add	x22, x26, x25, lsl #4
	mov	x0, x19
	ldr	x1, [x22]
	bl	printf
	ldr	x27, [x22, #8]
	mov	x28, xzr
.LBB0_3:                                //   Parent Loop BB0_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	add	x8, x24, x28
	ldp	x0, x1, [x8]
	blr	x27
	mov	x2, x0
	mov	x3, x1
	mov	x22, x0
	mov	x23, x1
	bl	__unordtf2
	cbnz	w0, .LBB0_6
// %bb.4:                               //   in Loop: Header=BB0_3 Depth=2
	mov	x0, x21
	mov	x2, x22
	mov	x3, x23
	bl	printf
.LBB0_5:                                //   in Loop: Header=BB0_3 Depth=2
	add	x28, x28, #16
	cmp	x28, #176
	b.ne	.LBB0_3
	b	.LBB0_1
.LBB0_6:                                //   in Loop: Header=BB0_3 Depth=2
	mov	x0, x20
	bl	printf
	b	.LBB0_5
.LBB0_7:
	mov	x25, xzr
	adrp	x19, .L.str
	add	x19, x19, :lo12:.L.str
	mov	w27, #117                       // =0x75
	mov	w28, #11                        // =0xb
	adrp	x21, .L.str.43
	add	x21, x21, :lo12:.L.str.43
	b	.LBB0_9
.LBB0_8:                                //   in Loop: Header=BB0_9 Depth=1
	mov	w0, #10                         // =0xa
	bl	putchar
	add	x25, x25, #1
	cmp	x25, #9
	b.eq	.LBB0_14
.LBB0_9:                                // =>This Loop Header: Depth=1
                                        //     Child Loop BB0_10 Depth 2
	adrp	x8, two
	add	x8, x8, :lo12:two
	mov	x0, x19
	add	x20, x8, x25, lsl #4
	ldr	x1, [x20]
	bl	printf
	ldr	x20, [x20, #8]
	mov	x26, xzr
.LBB0_10:                               //   Parent Loop BB0_9 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	add	w8, w26, w26, lsl #1
	add	w8, w8, #5
	and	w9, w8, #0xff
	mul	w9, w9, w27
	lsr	w9, w9, #8
	sub	w10, w8, w9
	and	w10, w10, #0xfe
	add	w9, w9, w10, lsr #1
	lsr	w9, w9, #3
	msub	w8, w9, w28, w8
	add	x9, x24, x26, lsl #4
	ldp	x0, x1, [x9]
	add	x8, x24, w8, uxtb #4
	ldp	x2, x3, [x8]
	blr	x20
	mov	x2, x0
	mov	x3, x1
	mov	x22, x0
	mov	x23, x1
	bl	__unordtf2
	cbnz	w0, .LBB0_13
// %bb.11:                              //   in Loop: Header=BB0_10 Depth=2
	mov	x0, x21
	mov	x2, x22
	mov	x3, x23
	bl	printf
.LBB0_12:                               //   in Loop: Header=BB0_10 Depth=2
	add	x26, x26, #1
	cmp	x26, #11
	b.ne	.LBB0_10
	b	.LBB0_8
.LBB0_13:                               //   in Loop: Header=BB0_10 Depth=2
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB0_12
.LBB0_14:
	mov	x8, #83562883710976             // =0x4c0000000000
	mov	x9, #140737488355328            // =0x800000000000
	mov	x2, xzr
	movk	x8, #16388, lsl #48
	movk	x9, #16384, lsl #48
	mov	x3, #-4612248968380809216       // =0xbffe000000000000
	stp	xzr, x8, [x29, #-16]
	mov	x8, #228698418577408            // =0xd00000000000
	movk	x8, #16385, lsl #48
	stp	xzr, x9, [x29, #-32]
	mov	x9, #4611404543450677248        // =0x3fff000000000000
	stp	xzr, x8, [x29, #-48]
	stp	xzr, x9, [sp, #64]
	ldp	x0, x1, [sp, #64]
	bl	__multf3
	bl	lgammal
	adrp	x8, signgam
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	ldr	w1, [x8, :lo12:signgam]
	bl	printf
	ldp	x0, x8, [x29, #-16]
	add	x2, sp, #60
	eor	x1, x8, #0x8000000000000000
	bl	frexpl
	mov	x2, x0
	mov	x3, x1
	mov	x19, x0
	mov	x20, x1
	bl	__unordtf2
	cbnz	w0, .LBB0_41
// %bb.15:
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	mov	x2, x19
	mov	x3, x20
	bl	printf
.LBB0_16:
	ldp	x0, x8, [x29, #-16]
	add	x2, sp, #32
	eor	x1, x8, #0x8000000000000000
	bl	modfl
	mov	x2, x0
	mov	x3, x1
	mov	x19, x0
	mov	x20, x1
	bl	__unordtf2
	cbnz	w0, .LBB0_42
// %bb.17:
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	mov	x2, x19
	mov	x3, x20
	bl	printf
.LBB0_18:
	ldp	x20, x19, [sp, #32]
	mov	x0, x20
	mov	x1, x19
	mov	x2, x20
	mov	x3, x19
	bl	__unordtf2
	cbnz	w0, .LBB0_43
// %bb.19:
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	mov	x2, x20
	mov	x3, x19
	bl	printf
.LBB0_20:
	ldr	w19, [sp, #60]
	ldp	x0, x1, [x29, #-32]
	mov	x2, xzr
	mov	x3, #4610560118520545280        // =0x3ffc000000000000
	bl	__multf3
	bl	ilogbl
	mov	w2, w0
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	mov	w1, w19
	bl	printf
	ldp	x0, x1, [x29, #-32]
	mov	x2, xzr
	mov	x3, #4611123068473966592        // =0x3ffe000000000000
	bl	__multf3
	mov	w2, #-900                       // =0xfffffc7c
	bl	ldexpl
	mov	x2, x0
	mov	x3, x1
	mov	x19, x0
	mov	x20, x1
	bl	__unordtf2
	cbnz	w0, .LBB0_44
// %bb.21:
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	mov	x2, x19
	mov	x3, x20
	bl	printf
.LBB0_22:
	ldp	x0, x1, [x29, #-32]
	mov	x2, xzr
	mov	x3, #4611123068473966592        // =0x3ffe000000000000
	bl	__multf3
	mov	w2, #100                        // =0x64
	bl	scalblnl
	mov	x2, x0
	mov	x3, x1
	mov	x19, x0
	mov	x20, x1
	bl	__unordtf2
	cbnz	w0, .LBB0_45
// %bb.23:
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	mov	x2, x19
	mov	x3, x20
	bl	printf
.LBB0_24:
	ldp	x0, x1, [x29, #-16]
	add	x4, sp, #56
	ldp	x2, x3, [x29, #-32]
	bl	remquol
	mov	x2, x0
	mov	x3, x1
	mov	x19, x0
	mov	x20, x1
	bl	__unordtf2
	cbnz	w0, .LBB0_46
// %bb.25:
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	mov	x2, x19
	mov	x3, x20
	bl	printf
.LBB0_26:
	ldr	w1, [sp, #56]
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	bl	printf
	ldp	x0, x1, [sp, #64]
	mov	x3, #148021752889344            // =0x86a000000000
	mov	x2, xzr
	movk	x3, #16399, lsl #48
	bl	__multf3
	add	x2, sp, #16
	mov	x3, sp
	bl	sincosl
	ldp	x20, x19, [sp, #16]
	mov	x0, x20
	mov	x1, x19
	mov	x2, x20
	mov	x3, x19
	bl	__unordtf2
	cbnz	w0, .LBB0_47
// %bb.27:
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	mov	x2, x20
	mov	x3, x19
	bl	printf
.LBB0_28:
	ldp	x20, x19, [sp]
	mov	x0, x20
	mov	x1, x19
	mov	x2, x20
	mov	x3, x19
	bl	__unordtf2
	cbnz	w0, .LBB0_48
// %bb.29:
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	mov	x2, x20
	mov	x3, x19
	bl	printf
.LBB0_30:
	ldp	x0, x1, [sp, #64]
	mov	w2, #1000                       // =0x3e8
	bl	ldexpl
	bl	sinl
	mov	x2, x0
	mov	x3, x1
	mov	x19, x0
	mov	x20, x1
	bl	__unordtf2
	cbnz	w0, .LBB0_49
// %bb.31:
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	mov	x2, x19
	mov	x3, x20
	bl	printf
.LBB0_32:
	ldp	x2, x3, [x29, #-48]
	mov	w0, #3                          // =0x3
	bl	jnl
	mov	x2, x0
	mov	x3, x1
	mov	x19, x0
	mov	x20, x1
	bl	__unordtf2
	cbnz	w0, .LBB0_50
// %bb.33:
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	mov	x2, x19
	mov	x3, x20
	bl	printf
.LBB0_34:
	ldp	x2, x3, [x29, #-48]
	mov	w0, #20                         // =0x14
	bl	jnl
	mov	x2, x0
	mov	x3, x1
	mov	x19, x0
	mov	x20, x1
	bl	__unordtf2
	cbnz	w0, .LBB0_51
// %bb.35:
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	mov	x2, x19
	mov	x3, x20
	bl	printf
.LBB0_36:
	ldp	x2, x3, [x29, #-48]
	mov	w0, #4                          // =0x4
	bl	ynl
	mov	x2, x0
	mov	x3, x1
	mov	x19, x0
	mov	x20, x1
	bl	__unordtf2
	cbnz	w0, .LBB0_52
// %bb.37:
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	mov	x2, x19
	mov	x3, x20
	bl	printf
.LBB0_38:
	mov	x3, #250688651132928            // =0xe40000000000
	mov	w0, #-3                         // =0xfffffffd
	mov	x2, xzr
	movk	x3, #16388, lsl #48
	bl	ynl
	mov	x2, x0
	mov	x3, x1
	mov	x19, x0
	mov	x20, x1
	bl	__unordtf2
	cbnz	w0, .LBB0_53
// %bb.39:
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	mov	x2, x19
	mov	x3, x20
	bl	printf
.LBB0_40:
	ldp	x0, x1, [sp, #64]
	mov	x2, xzr
	mov	x3, #4611686018427387904        // =0x4000000000000000
	bl	nextafterl
	mov	x2, xzr
	mov	x3, #4611404543450677248        // =0x3fff000000000000
	bl	__gttf2
	ldp	x8, x1, [sp, #64]
	cmp	w0, #0
	mov	x2, xzr
	mov	x3, #4611686018427387904        // =0x4000000000000000
	cset	w19, gt
	mov	x0, x8
	bl	nextafterl
	mov	x2, xzr
	mov	x3, xzr
	bl	nextafterl
	mov	x2, xzr
	mov	x3, #4611404543450677248        // =0x3fff000000000000
	bl	__eqtf2
	cmp	w0, #0
	adrp	x0, .L.str.5
	add	x0, x0, :lo12:.L.str.5
	cset	w2, eq
	mov	w1, w19
	bl	printf
	ldp	x0, x1, [sp, #64]
	bl	__trunctfdf2
	mov	x2, xzr
	mov	x3, #4611686018427387904        // =0x4000000000000000
	bl	nexttoward
	ldp	x8, x1, [sp, #64]
	mov	x19, x0
	mov	x0, x8
	bl	__trunctfsf2
	mov	x2, xzr
	mov	x3, #4611123068473966592        // =0x3ffe000000000000
	bl	nexttowardf
	bl	__extendsfdf2
	mov	x2, x0
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	mov	x1, x19
	bl	printf
	ldp	x0, x1, [sp, #64]
	mov	x2, xzr
	mov	x3, #4600145544382251008        // =0x3fd7000000000000
	bl	__addtf3
	mov	x19, x0
	ldp	x0, x8, [sp, #64]
	mov	x20, x1
	mov	x2, xzr
	mov	x3, #-4623226492472524800       // =0xbfd7000000000000
	mov	x1, x8
	bl	__addtf3
	mov	x2, x0
	mov	x3, x1
	mov	x0, x19
	mov	x1, x20
	mov	x4, xzr
	mov	x5, #-4611967493404098560       // =0xbfff000000000000
	bl	fmal
	mov	x2, xzr
	mov	x3, #-4634485491540951040       // =0xbfaf000000000000
	bl	__eqtf2
	ldp	x8, x1, [x29, #-32]
	cmp	w0, #0
	mov	x2, xzr
	mov	x3, #-4612248968380809216       // =0xbffe000000000000
	cset	w19, eq
	mov	x0, x8
	bl	__multf3
	bl	lroundl
	ldp	x8, x1, [x29, #-32]
	mov	x20, x0
	mov	x2, xzr
	mov	x3, #4611123068473966592        // =0x3ffe000000000000
	mov	x0, x8
	bl	__multf3
	bl	lrintl
	mov	x3, x0
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	mov	w1, w19
	mov	x2, x20
	bl	printf
	mov	w0, wzr
	.cfi_def_cfa wsp, 224
	ldp	x20, x19, [sp, #208]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #192]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #176]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #160]            // 16-byte Folded Reload
	ldp	x28, x27, [sp, #144]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #128]            // 16-byte Folded Reload
	add	sp, sp, #224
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
.LBB0_41:
	.cfi_restore_state
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB0_16
.LBB0_42:
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB0_18
.LBB0_43:
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB0_20
.LBB0_44:
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB0_22
.LBB0_45:
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB0_24
.LBB0_46:
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB0_26
.LBB0_47:
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB0_28
.LBB0_48:
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB0_30
.LBB0_49:
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB0_32
.LBB0_50:
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB0_34
.LBB0_51:
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB0_36
.LBB0_52:
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB0_38
.LBB0_53:
	adrp	x0, .L.str.42
	add	x0, x0, :lo12:.L.str.42
	bl	printf
	b	.LBB0_40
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

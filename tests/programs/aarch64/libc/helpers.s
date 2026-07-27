	.text
	.file	"helpers.c"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          // -- Begin function main
.LCPI0_0:
	.xword	0x3ff8000000000000              // double 1.5
	.xword	0x4000000000000000              // double 2
.LCPI0_1:
	.xword	0x3fd0000000000000              // double 0.25
	.xword	0xc008000000000000              // double -3
.LCPI0_4:
	.xword	0x0000000000000000              // fp128 1
	.xword	0x3fff000000000000
.LCPI0_5:
	.xword	0x0000000000000000              // fp128 3
	.xword	0x4000800000000000
.LCPI0_6:
	.xword	0x0000000000000000              // fp128 -123456789
	.xword	0xc019d6f345400000
.LCPI0_7:
	.xword	0x0000000000000000              // fp128 9.3326361850321887899008954472381717E-302
	.xword	0x3c17000000000000
.LCPI0_8:
	.xword	0x0000000000000000              // fp128 2
	.xword	0x4000000000000000
.LCPI0_9:
	.xword	0x0000000000000000              // fp128 100
	.xword	0x4005900000000000
.LCPI0_10:
	.xword	0x0000000000000000              // fp128 -100
	.xword	0xc005900000000000
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_2:
	.word	0x3fc00000                      // float 1.5
	.word	0x40000000                      // float 2
.LCPI0_3:
	.word	0x3e800000                      // float 0.25
	.word	0xc0400000                      // float -3
	.text
	.globl	main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	stp	d15, d14, [sp, #-160]!          // 16-byte Folded Spill
	.cfi_def_cfa_offset 160
	stp	d13, d12, [sp, #16]             // 16-byte Folded Spill
	stp	d11, d10, [sp, #32]             // 16-byte Folded Spill
	stp	d9, d8, [sp, #48]               // 16-byte Folded Spill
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
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	.cfi_offset b12, -136
	.cfi_offset b13, -144
	.cfi_offset b14, -152
	.cfi_offset b15, -160
	.cfi_remember_state
	sub	sp, sp, #416
	mov	w24, #16967                     // =0x4247
	mov	x22, xzr
	sub	x25, x29, #160
	movk	w24, #15, lsl #16
	adrp	x20, .L.str.1
	add	x20, x20, :lo12:.L.str.1
	mov	w26, #21                        // =0x15
	mov	w27, #42                        // =0x2a
	mov	w28, #63                        // =0x3f
	mov	x23, #-77                       // =0xffffffffffffffb3
	adrp	x21, .L.str.2
	add	x21, x21, :lo12:.L.str.2
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	adrp	x8, bits.values
	add	x8, x8, :lo12:bits.values
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	ldr	x8, [x8, x22]
	stur	x8, [x29, #-160]
	//APP
	//NO_APP
	ldur	x19, [x29, #-160]
	fmov	d0, x19
	rbit	x8, x19
	cmp	x19, #0
	clz	x1, x19
	rev	x6, x19
	clz	x2, x8
                                        // kill: def $w1 killed $w1 killed $x1
	cnt	v0.8b, v0.8b
	csinc	w3, wzr, w2, eq
                                        // kill: def $w2 killed $w2 killed $x2
	uaddlv	h0, v0.8b
	fmov	w4, s0
	and	w5, w4, #0x1
	bl	printf
	stur	wzr, [x29, #-160]
	mov	x0, x20
	//APP
	//NO_APP
	ldur	w8, [x29, #-160]
	stur	wzr, [x29, #-160]
	//APP
	//NO_APP
	ldur	w9, [x29, #-160]
	stur	wzr, [x29, #-160]
	lsl	x1, x19, x8
	//APP
	//NO_APP
	ldur	w10, [x29, #-160]
	lsr	x2, x19, x9
	asr	x3, x19, x10
	bl	printf
	stur	w26, [x29, #-160]
	mov	x0, x20
	//APP
	//NO_APP
	ldur	w8, [x29, #-160]
	stur	w26, [x29, #-160]
	//APP
	//NO_APP
	ldur	w9, [x29, #-160]
	stur	w26, [x29, #-160]
	lsl	x1, x19, x8
	//APP
	//NO_APP
	ldur	w10, [x29, #-160]
	lsr	x2, x19, x9
	asr	x3, x19, x10
	bl	printf
	stur	w27, [x29, #-160]
	mov	x0, x20
	//APP
	//NO_APP
	ldur	w8, [x29, #-160]
	stur	w27, [x29, #-160]
	//APP
	//NO_APP
	ldur	w9, [x29, #-160]
	stur	w27, [x29, #-160]
	lsl	x1, x19, x8
	//APP
	//NO_APP
	ldur	w10, [x29, #-160]
	lsr	x2, x19, x9
	asr	x3, x19, x10
	bl	printf
	stur	w28, [x29, #-160]
	mov	x0, x20
	//APP
	//NO_APP
	ldur	w8, [x29, #-160]
	stur	w28, [x29, #-160]
	//APP
	//NO_APP
	ldur	w9, [x29, #-160]
	stur	w28, [x29, #-160]
	lsl	x1, x19, x8
	//APP
	//NO_APP
	ldur	w10, [x29, #-160]
	lsr	x2, x19, x9
	asr	x3, x19, x10
	bl	printf
	stur	x24, [x29, #-160]
	mov	x0, x21
	//APP
	//NO_APP
	ldur	x8, [x29, #-160]
	stur	x24, [x29, #-160]
	//APP
	//NO_APP
	udiv	x1, x19, x8
	ldur	x8, [x29, #-160]
	stur	x23, [x29, #-160]
	//APP
	//NO_APP
	ldur	x10, [x29, #-160]
	stur	x23, [x29, #-160]
	//APP
	//NO_APP
	ldur	x11, [x29, #-160]
	udiv	x9, x19, x8
	sdiv	x12, x19, x11
	msub	x2, x9, x8, x19
	sdiv	x3, x19, x10
	msub	x4, x12, x11, x19
	bl	printf
	add	x22, x22, #8
	cmp	x22, #40
	b.ne	.LBB0_1
// %bb.2:
	mov	x8, #-7378697629483820647       // =0x9999999999999999
	movk	x8, #39322
	movk	x8, #16369, lsl #48
	stur	x8, [x29, #-160]
	sub	x8, x29, #160
	//APP
	//NO_APP
	mov	w8, #-7                         // =0xfffffff9
	ldur	d0, [x29, #-160]
	stur	w8, [x29, #-160]
	sub	x8, x29, #160
	//APP
	//NO_APP
	ldur	w0, [x29, #-160]
	bl	__powidf2
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	bl	printf
	mov	x8, #12816                      // =0x3210
	sub	x9, x29, #160
	mov	x12, xzr
	movk	x8, #30292, lsl #16
	mov	w10, #5                         // =0x5
	mov	x11, #-1152921504606846976      // =0xf000000000000000
	movk	x8, #47768, lsl #32
	adrp	x23, .L.str.13
	add	x23, x23, :lo12:.L.str.13
	movk	x8, #65244, lsl #48
	stur	x8, [x29, #-160]
	mov	w8, #7                          // =0x7
	//APP
	//NO_APP
	stp	xzr, x11, [x29, #-96]
	ldur	x9, [x29, #-160]
	stp	x8, xzr, [x29, #-160]
	mov	x8, #-1                         // =0xffffffffffffffff
	stp	x8, xzr, [x29, #-144]
	mov	x8, #26505                      // =0x6789
	str	x9, [sp, #80]                   // 8-byte Folded Spill
	movk	x8, #9029, lsl #16
	mov	w9, #1                          // =0x1
	ldr	x19, [sp, #80]                  // 8-byte Folded Reload
	movk	x8, #1, lsl #32
	stp	xzr, x9, [x29, #-128]
	stp	x10, x8, [x29, #-112]
.LBB0_3:                                // =>This Inner Loop Header: Depth=1
	sub	x8, x29, #160
	str	x12, [sp, #64]                  // 8-byte Folded Spill
	mov	x0, #27000                      // =0x6978
	add	x8, x8, x12
	movk	x0, #19290, lsl #16
	ldp	x8, x9, [x8]
	movk	x0, #11580, lsl #32
	movk	x0, #3870, lsl #48
	stp	x8, x9, [x29, #-176]
	sub	x8, x29, #176
	//APP
	//NO_APP
	ldp	x27, x28, [x29, #-176]
	ldr	x1, [sp, #80]                   // 8-byte Folded Reload
	mov	x2, x27
	mov	x3, x28
	bl	__udivti3
	mov	x22, x0
	mov	x24, x1
	ubfx	x25, x0, #24, #8
	lsr	x26, x0, #56
	lsr	x20, x1, #56
	ubfx	x21, x1, #24, #8
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	bl	printf
	mov	x0, x23
	mov	w1, w20
	bl	printf
	ubfx	x1, x24, #48, #8
	mov	x0, x23
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x24, #40, #8
	mov	x0, x23
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x24, #32, #8
	mov	x0, x23
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	mov	x0, x23
	mov	w1, w21
	bl	printf
	ubfx	w1, w24, #16, #8
	mov	x0, x23
	bl	printf
	ubfx	w1, w24, #8, #8
	mov	x0, x23
	bl	printf
	and	w1, w24, #0xff
	mov	x0, x23
	bl	printf
	mov	x0, x23
	mov	w1, w26
	bl	printf
	ubfx	x1, x22, #48, #8
	mov	x0, x23
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #40, #8
	mov	x0, x23
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #32, #8
	mov	x0, x23
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	mov	x0, x23
	mov	w1, w25
	bl	printf
	ubfx	w1, w22, #16, #8
	mov	x0, x23
	bl	printf
	ubfx	w1, w22, #8, #8
	mov	x0, x23
	bl	printf
	and	w1, w22, #0xff
	mov	x0, x23
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	umulh	x8, x22, x27
	mov	x10, #27000                     // =0x6978
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	movk	x10, #19290, lsl #16
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	mul	x9, x22, x27
	movk	x10, #11580, lsl #32
	movk	x10, #3870, lsl #48
	madd	x8, x22, x28, x8
	madd	x8, x24, x27, x8
	subs	x25, x10, x9
	ubfx	x22, x25, #24, #8
	lsr	x24, x25, #56
	sbc	x26, x19, x8
	lsr	x20, x26, #56
	ubfx	x21, x26, #24, #8
	bl	printf
	mov	x0, x23
	mov	w1, w20
	bl	printf
	ubfx	x1, x26, #48, #8
	mov	x0, x23
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x26, #40, #8
	mov	x0, x23
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x26, #32, #8
	mov	x0, x23
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	mov	x0, x23
	mov	w1, w21
	bl	printf
	ubfx	w1, w26, #16, #8
	mov	x0, x23
	bl	printf
	ubfx	w1, w26, #8, #8
	mov	x0, x23
	bl	printf
	and	w1, w26, #0xff
	mov	x0, x23
	bl	printf
	mov	x0, x23
	mov	w1, w24
	bl	printf
	ubfx	x1, x25, #48, #8
	mov	x0, x23
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x25, #40, #8
	mov	x0, x23
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x25, #32, #8
	mov	x0, x23
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	mov	x0, x23
	mov	w1, w22
	bl	printf
	ubfx	w1, w25, #16, #8
	mov	x0, x23
	bl	printf
	ubfx	w1, w25, #8, #8
	mov	x0, x23
	bl	printf
	and	w1, w25, #0xff
	mov	x0, x23
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	mov	x0, #27000                      // =0x6978
	negs	x2, x27
	mov	x1, x19
	movk	x0, #19290, lsl #16
	ngc	x3, x28
	movk	x0, #11580, lsl #32
	movk	x0, #3870, lsl #48
	bl	__divti3
	mov	x22, x0
	mov	x24, x1
	ubfx	x25, x0, #24, #8
	lsr	x26, x0, #56
	lsr	x20, x1, #56
	ubfx	x21, x1, #24, #8
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.6
	add	x1, x1, :lo12:.L.str.6
	bl	printf
	mov	x0, x23
	mov	w1, w20
	bl	printf
	ubfx	x1, x24, #48, #8
	mov	x0, x23
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x24, #40, #8
	mov	x0, x23
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x24, #32, #8
	mov	x0, x23
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	mov	x0, x23
	mov	w1, w21
	bl	printf
	ubfx	w1, w24, #16, #8
	mov	x0, x23
	bl	printf
	ubfx	w1, w24, #8, #8
	mov	x0, x23
	bl	printf
	and	w1, w24, #0xff
	mov	x0, x23
	bl	printf
	mov	x0, x23
	mov	w1, w26
	bl	printf
	ubfx	x1, x22, #48, #8
	mov	x0, x23
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #40, #8
	mov	x0, x23
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #32, #8
	mov	x0, x23
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	mov	x0, x23
	mov	w1, w25
	bl	printf
	ubfx	w1, w22, #16, #8
	mov	x0, x23
	bl	printf
	ubfx	w1, w22, #8, #8
	mov	x0, x23
	bl	printf
	and	w1, w22, #0xff
	mov	x0, x23
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	umulh	x8, x22, x27
	mov	x10, #27000                     // =0x6978
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	movk	x10, #19290, lsl #16
	adrp	x1, .L.str.7
	add	x1, x1, :lo12:.L.str.7
	mul	x9, x22, x27
	movk	x10, #11580, lsl #32
	movk	x10, #3870, lsl #48
	madd	x8, x22, x28, x8
	madd	x8, x24, x27, x8
	adds	x25, x10, x9
	ubfx	x22, x25, #24, #8
	lsr	x24, x25, #56
	adc	x26, x19, x8
	ubfx	x20, x26, #24, #8
	lsr	x21, x26, #56
	bl	printf
	mov	x0, x23
	mov	w1, w21
	bl	printf
	ubfx	x1, x26, #48, #8
	mov	x0, x23
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x26, #40, #8
	mov	x0, x23
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x26, #32, #8
	mov	x0, x23
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	mov	x0, x23
	mov	w1, w20
	bl	printf
	ubfx	w1, w26, #16, #8
	mov	x0, x23
	bl	printf
	ubfx	w1, w26, #8, #8
	mov	x0, x23
	bl	printf
	and	w1, w26, #0xff
	mov	x0, x23
	bl	printf
	mov	x0, x23
	mov	w1, w24
	bl	printf
	ubfx	x1, x25, #48, #8
	mov	x0, x23
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x25, #40, #8
	mov	x0, x23
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x25, #32, #8
	mov	x0, x23
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	mov	x0, x23
	mov	w1, w22
	bl	printf
	ubfx	w1, w25, #16, #8
	mov	x0, x23
	bl	printf
	ubfx	w1, w25, #8, #8
	mov	x0, x23
	bl	printf
	and	w1, w25, #0xff
	mov	x0, x23
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	ldr	x12, [sp, #64]                  // 8-byte Folded Reload
	add	x12, x12, #16
	cmp	x12, #80
	b.ne	.LBB0_3
// %bb.4:
	mov	x23, #27000                     // =0x6978
	ldr	x20, [sp, #80]                  // 8-byte Folded Reload
	movk	x23, #19290, lsl #16
	movk	x23, #11580, lsl #32
	mov	x1, x20
	movk	x23, #3870, lsl #48
	mov	x0, x23
	bl	__floatuntidf
	adrp	x22, .L.str.12
	add	x22, x22, :lo12:.L.str.12
	adrp	x1, .L.str.8
	add	x1, x1, :lo12:.L.str.8
	mov	x0, x22
	fmov	d8, d0
	bl	printf
	fmov	x19, d8
	adrp	x21, .L.str.13
	add	x21, x21, :lo12:.L.str.13
	mov	x0, x21
	lsr	x1, x19, #56
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x19, #48, #8
	mov	x0, x21
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x19, #40, #8
	mov	x0, x21
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x19, #32, #8
	mov	x0, x21
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x19, #24, #8
	mov	x0, x21
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	w1, w19, #16, #8
	mov	x0, x21
	bl	printf
	ubfx	w1, w19, #8, #8
	mov	x0, x21
	bl	printf
	and	w1, w19, #0xff
	mov	x0, x21
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	mov	x0, x23
	mov	x1, x20
	bl	__floattisf
	adrp	x1, .L.str.9
	add	x1, x1, :lo12:.L.str.9
	mov	x0, x22
	fmov	s8, s0
	bl	printf
	fmov	w19, s8
	mov	x0, x21
	lsr	w1, w19, #24
	bl	printf
	ubfx	w1, w19, #16, #8
	mov	x0, x21
	bl	printf
	ubfx	w1, w19, #8, #8
	mov	x0, x21
	bl	printf
	and	w1, w19, #0xff
	mov	x0, x21
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	mov	x8, #27055                      // =0x69af
	movk	x8, #60216, lsl #16
	movk	x8, #61122, lsl #32
	movk	x8, #50738, lsl #48
	stur	x8, [x29, #-176]
	sub	x8, x29, #176
	//APP
	//NO_APP
	ldur	d0, [x29, #-176]
	bl	__fixdfti
	mov	x19, x0
	mov	x24, x1
	ubfx	x20, x0, #24, #8
	lsr	x23, x0, #56
	lsr	x25, x1, #56
	ubfx	x26, x1, #24, #8
	adrp	x1, .L.str.10
	add	x1, x1, :lo12:.L.str.10
	mov	x0, x22
	bl	printf
	mov	x0, x21
	mov	w1, w25
	bl	printf
	ubfx	x1, x24, #48, #8
	mov	x0, x21
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x24, #40, #8
	mov	x0, x21
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x24, #32, #8
	mov	x0, x21
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	mov	x0, x21
	mov	w1, w26
	bl	printf
	ubfx	w1, w24, #16, #8
	mov	x0, x21
	bl	printf
	ubfx	w1, w24, #8, #8
	mov	x0, x21
	bl	printf
	and	w1, w24, #0xff
	mov	x0, x21
	bl	printf
	mov	x0, x21
	mov	w1, w23
	bl	printf
	ubfx	x1, x19, #48, #8
	mov	x0, x21
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x19, #40, #8
	mov	x0, x21
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x19, #32, #8
	mov	x0, x21
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	mov	x0, x21
	mov	w1, w20
	bl	printf
	ubfx	w1, w19, #16, #8
	mov	x0, x21
	bl	printf
	ubfx	w1, w19, #8, #8
	mov	x0, x21
	bl	printf
	and	w1, w19, #0xff
	mov	x0, x21
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	mov	w8, #45542                      // =0xb1e6
	movk	w8, #32609, lsl #16
	stur	w8, [x29, #-176]
	sub	x8, x29, #176
	//APP
	//NO_APP
	ldur	s0, [x29, #-176]
	bl	__fixunssfti
	mov	x19, x0
	mov	x24, x1
	ubfx	x20, x0, #24, #8
	lsr	x23, x0, #56
	lsr	x25, x1, #56
	ubfx	x26, x1, #24, #8
	adrp	x1, .L.str.11
	add	x1, x1, :lo12:.L.str.11
	mov	x0, x22
	bl	printf
	mov	x0, x21
	mov	w1, w25
	bl	printf
	ubfx	x1, x24, #48, #8
	mov	x0, x21
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x24, #40, #8
	mov	x0, x21
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x24, #32, #8
	mov	x0, x21
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	mov	x0, x21
	mov	w1, w26
	bl	printf
	ubfx	w1, w24, #16, #8
	mov	x0, x21
	bl	printf
	ubfx	w1, w24, #8, #8
	mov	x0, x21
	bl	printf
	and	w1, w24, #0xff
	mov	x0, x21
	bl	printf
	mov	x0, x21
	mov	w1, w23
	bl	printf
	ubfx	x1, x19, #48, #8
	mov	x0, x21
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x19, #40, #8
	mov	x0, x21
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x19, #32, #8
	mov	x0, x21
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	mov	x0, x21
	mov	w1, w20
	bl	printf
	ubfx	w1, w19, #16, #8
	mov	x0, x21
	bl	printf
	ubfx	w1, w19, #8, #8
	mov	x0, x21
	bl	printf
	and	w1, w19, #0xff
	mov	x0, x21
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x8, .LCPI0_0
	adrp	x9, .LCPI0_1
	ldr	q0, [x8, :lo12:.LCPI0_0]
	ldr	q16, [x9, :lo12:.LCPI0_1]
	sub	x8, x29, #160
	stur	q0, [x29, #-160]
	//APP
	//NO_APP
	ldp	d0, d1, [x29, #-160]
	stur	q16, [x29, #-160]
	//APP
	//NO_APP
	ldp	d2, d3, [x29, #-160]
	fmul	d4, d0, d2
	fmul	d5, d1, d3
	fmul	d6, d0, d3
	fmul	d7, d1, d2
	fsub	d8, d4, d5
	fadd	d9, d7, d6
	fcmp	d8, d8
	b.vs	.LBB0_7
.LBB0_5:
	stp	d8, d9, [x29, #-160]
	sub	x8, x29, #160
	//APP
	//NO_APP
	ldp	d0, d1, [x29, #-160]
	stur	q16, [x29, #-160]
	//APP
	//NO_APP
	ldp	d2, d3, [x29, #-160]
	bl	__divdc3
	adrp	x8, .LCPI0_2
	fmov	d10, d0
	adrp	x9, .LCPI0_3
	ldr	d0, [x8, :lo12:.LCPI0_2]
	ldr	d14, [x9, :lo12:.LCPI0_3]
	sub	x8, x29, #160
	fmov	d11, d1
	stur	d0, [x29, #-160]
	//APP
	//NO_APP
	ldp	s0, s4, [x29, #-160]
	stur	d14, [x29, #-160]
	//APP
	//NO_APP
	ldp	s2, s3, [x29, #-160]
	fmul	s5, s0, s2
	fmul	s6, s4, s3
	fmul	s7, s0, s3
	fmul	s16, s4, s2
	fsub	s12, s5, s6
	fadd	s13, s16, s7
	fcmp	s12, s12
	b.vs	.LBB0_9
.LBB0_6:
	stp	s12, s13, [x29, #-160]
	sub	x8, x29, #160
	//APP
	//NO_APP
	ldp	s0, s1, [x29, #-160]
	stur	d14, [x29, #-160]
	//APP
	//NO_APP
	ldp	s2, s3, [x29, #-160]
	bl	__divsc3
	fmov	s14, s0
	fmov	s15, s1
	adrp	x0, .L.str.15
	add	x0, x0, :lo12:.L.str.15
	fmov	d0, d8
	fmov	d1, d9
	fmov	d2, d10
	fmov	d3, d11
	bl	printf
	fcvt	d0, s12
	fcvt	d1, s13
	adrp	x0, .L.str.16
	add	x0, x0, :lo12:.L.str.16
	fcvt	d2, s14
	fcvt	d3, s15
	bl	printf
	mov	x8, #30108                      // =0x759c
	movk	x8, #34816, lsl #16
	movk	x8, #58428, lsl #32
	movk	x8, #32311, lsl #48
	dup	v2.2d, x8
	sub	x8, x29, #160
	stur	q2, [x29, #-160]
	//APP
	//NO_APP
	ldp	d0, d1, [x29, #-160]
	stur	q2, [x29, #-160]
	//APP
	//NO_APP
	ldp	d2, d3, [x29, #-160]
	bl	__divdc3
	adrp	x0, .L.str.17
	add	x0, x0, :lo12:.L.str.17
	bl	printf
	adrp	x8, .LCPI0_4
	sub	x9, x29, #160
	ldr	q0, [x8, :lo12:.LCPI0_4]
	adrp	x8, .LCPI0_5
	ldr	q1, [x8, :lo12:.LCPI0_5]
	sub	x8, x29, #160
	stur	q0, [x29, #-160]
	//APP
	//NO_APP
	ldur	q0, [x29, #-160]
	stur	q1, [x29, #-160]
	str	q0, [sp, #48]                   // 16-byte Folded Spill
	//APP
	//NO_APP
	ldur	q1, [x29, #-160]
	str	q1, [sp, #16]                   // 16-byte Folded Spill
	bl	__divtf3
	adrp	x8, .LCPI0_6
	adrp	x20, .L.str.12
	add	x20, x20, :lo12:.L.str.12
	ldr	q1, [x8, :lo12:.LCPI0_6]
	sub	x8, x29, #160
	adrp	x1, .L.str.18
	add	x1, x1, :lo12:.L.str.18
	mov	x0, x20
	stur	q1, [x29, #-160]
	//APP
	//NO_APP
	ldur	q1, [x29, #-160]
	stp	q1, q0, [sp, #64]               // 32-byte Folded Spill
	bl	printf
	ldr	q0, [sp, #80]                   // 16-byte Folded Reload
	adrp	x19, .L.str.13
	add	x19, x19, :lo12:.L.str.13
	mov	x0, x19
	stur	q0, [x29, #-192]
	ldp	x21, x22, [x29, #-192]
	lsr	x1, x22, #56
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #48, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #40, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #32, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #24, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	w1, w22, #16, #8
	mov	x0, x19
	bl	printf
	ubfx	w1, w22, #8, #8
	mov	x0, x19
	bl	printf
	and	w1, w22, #0xff
	mov	x0, x19
	bl	printf
	lsr	x1, x21, #56
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #48, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #40, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #32, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #24, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	w1, w21, #16, #8
	mov	x0, x19
	bl	printf
	ubfx	w1, w21, #8, #8
	mov	x0, x19
	bl	printf
	and	w1, w21, #0xff
	mov	x0, x19
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	ldp	q1, q0, [sp, #64]               // 32-byte Folded Reload
	bl	__addtf3
	adrp	x1, .L.str.19
	add	x1, x1, :lo12:.L.str.19
	mov	x0, x20
	str	q0, [sp, #32]                   // 16-byte Folded Spill
	bl	printf
	ldr	q0, [sp, #32]                   // 16-byte Folded Reload
	mov	x0, x19
	stur	q0, [x29, #-208]
	ldp	x21, x22, [x29, #-208]
	lsr	x1, x22, #56
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #48, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #40, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #32, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #24, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	w1, w22, #16, #8
	mov	x0, x19
	bl	printf
	ubfx	w1, w22, #8, #8
	mov	x0, x19
	bl	printf
	and	w1, w22, #0xff
	mov	x0, x19
	bl	printf
	lsr	x1, x21, #56
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #48, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #40, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #32, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #24, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	w1, w21, #16, #8
	mov	x0, x19
	bl	printf
	ubfx	w1, w21, #8, #8
	mov	x0, x19
	bl	printf
	and	w1, w21, #0xff
	mov	x0, x19
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	ldp	q1, q0, [sp, #64]               // 32-byte Folded Reload
	bl	__multf3
	adrp	x1, .L.str.20
	add	x1, x1, :lo12:.L.str.20
	mov	x0, x20
	str	q0, [sp, #32]                   // 16-byte Folded Spill
	bl	printf
	ldr	q0, [sp, #32]                   // 16-byte Folded Reload
	mov	x0, x19
	stur	q0, [x29, #-224]
	ldp	x21, x22, [x29, #-224]
	lsr	x1, x22, #56
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #48, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #40, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #32, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #24, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	w1, w22, #16, #8
	mov	x0, x19
	bl	printf
	ubfx	w1, w22, #8, #8
	mov	x0, x19
	bl	printf
	and	w1, w22, #0xff
	mov	x0, x19
	bl	printf
	lsr	x1, x21, #56
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #48, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #40, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #32, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #24, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	w1, w21, #16, #8
	mov	x0, x19
	bl	printf
	ubfx	w1, w21, #8, #8
	mov	x0, x19
	bl	printf
	and	w1, w21, #0xff
	mov	x0, x19
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	ldp	q0, q1, [sp, #64]               // 32-byte Folded Reload
	bl	__subtf3
	adrp	x1, .L.str.21
	add	x1, x1, :lo12:.L.str.21
	mov	x0, x20
	str	q0, [sp]                        // 16-byte Folded Spill
	bl	printf
	ldr	q0, [sp]                        // 16-byte Folded Reload
	mov	x0, x19
	str	q0, [sp, #240]
	ldp	x21, x22, [sp, #240]
	lsr	x1, x22, #56
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #48, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #40, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #32, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #24, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	w1, w22, #16, #8
	mov	x0, x19
	bl	printf
	ubfx	w1, w22, #8, #8
	mov	x0, x19
	bl	printf
	and	w1, w22, #0xff
	mov	x0, x19
	bl	printf
	lsr	x1, x21, #56
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #48, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #40, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #32, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #24, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	w1, w21, #16, #8
	mov	x0, x19
	bl	printf
	ubfx	w1, w21, #8, #8
	mov	x0, x19
	bl	printf
	and	w1, w21, #0xff
	mov	x0, x19
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	ldp	q0, q1, [sp, #64]               // 32-byte Folded Reload
	bl	__divtf3
	adrp	x1, .L.str.22
	add	x1, x1, :lo12:.L.str.22
	mov	x0, x20
	str	q0, [sp]                        // 16-byte Folded Spill
	bl	printf
	ldr	q0, [sp]                        // 16-byte Folded Reload
	mov	x0, x19
	str	q0, [sp, #224]
	ldp	x21, x22, [sp, #224]
	lsr	x1, x22, #56
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #48, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #40, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #32, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #24, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	w1, w22, #16, #8
	mov	x0, x19
	bl	printf
	ubfx	w1, w22, #8, #8
	mov	x0, x19
	bl	printf
	and	w1, w22, #0xff
	mov	x0, x19
	bl	printf
	lsr	x1, x21, #56
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #48, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #40, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #32, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #24, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	w1, w21, #16, #8
	mov	x0, x19
	bl	printf
	ubfx	w1, w21, #8, #8
	mov	x0, x19
	bl	printf
	and	w1, w21, #0xff
	mov	x0, x19
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	ldr	q0, [sp, #80]                   // 16-byte Folded Reload
	bl	__trunctfdf2
	adrp	x1, .L.str.23
	add	x1, x1, :lo12:.L.str.23
	mov	x0, x20
	fmov	d8, d0
	bl	printf
	fmov	x21, d8
	mov	x0, x19
	lsr	x1, x21, #56
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #48, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #40, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #32, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #24, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	w1, w21, #16, #8
	mov	x0, x19
	bl	printf
	ubfx	w1, w21, #8, #8
	mov	x0, x19
	bl	printf
	and	w1, w21, #0xff
	mov	x0, x19
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	ldr	q0, [sp, #32]                   // 16-byte Folded Reload
	bl	__trunctfsf2
	adrp	x1, .L.str.24
	add	x1, x1, :lo12:.L.str.24
	mov	x0, x20
	fmov	s8, s0
	bl	printf
	fmov	w21, s8
	mov	x0, x19
	lsr	w1, w21, #24
	bl	printf
	ubfx	w1, w21, #16, #8
	mov	x0, x19
	bl	printf
	ubfx	w1, w21, #8, #8
	mov	x0, x19
	bl	printf
	and	w1, w21, #0xff
	mov	x0, x19
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	ldr	q0, [sp, #64]                   // 16-byte Folded Reload
	bl	__fixtfsi
	mov	w21, w0
	lsr	w22, w0, #24
	adrp	x1, .L.str.25
	add	x1, x1, :lo12:.L.str.25
	mov	x0, x20
	bl	printf
	mov	x0, x19
	mov	w1, w22
	bl	printf
	ubfx	w1, w21, #16, #8
	mov	x0, x19
	bl	printf
	ubfx	w1, w21, #8, #8
	mov	x0, x19
	bl	printf
	and	w1, w21, #0xff
	mov	x0, x19
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	ldr	q0, [sp, #64]                   // 16-byte Folded Reload
	str	q0, [sp, #96]
	ldrb	w8, [sp, #111]
	eor	w8, w8, #0x80
	strb	w8, [sp, #111]
	sub	x8, x29, #160
	ldr	q0, [sp, #96]
	stur	q0, [x29, #-160]
	//APP
	//NO_APP
	ldur	q0, [x29, #-160]
	bl	__fixunstfsi
	mov	w21, w0
	lsr	w22, w0, #24
	adrp	x1, .L.str.26
	add	x1, x1, :lo12:.L.str.26
	mov	x0, x20
	bl	printf
	mov	x0, x19
	mov	w1, w22
	bl	printf
	ubfx	w1, w21, #16, #8
	mov	x0, x19
	bl	printf
	ubfx	w1, w21, #8, #8
	mov	x0, x19
	bl	printf
	and	w1, w21, #0xff
	mov	x0, x19
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	ldr	q0, [sp, #64]                   // 16-byte Folded Reload
	mov	v1.16b, v0.16b
	bl	__multf3
	str	q0, [sp, #32]                   // 16-byte Folded Spill
	bl	__fixtfdi
	mov	x21, x0
	ubfx	x22, x0, #24, #8
	lsr	x23, x0, #56
	adrp	x1, .L.str.27
	add	x1, x1, :lo12:.L.str.27
	mov	x0, x20
	bl	printf
	mov	x0, x19
	mov	w1, w23
	bl	printf
	ubfx	x1, x21, #48, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #40, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #32, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	mov	x0, x19
	mov	w1, w22
	bl	printf
	ubfx	w1, w21, #16, #8
	mov	x0, x19
	bl	printf
	ubfx	w1, w21, #8, #8
	mov	x0, x19
	bl	printf
	and	w1, w21, #0xff
	mov	x0, x19
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	ldr	q0, [sp, #32]                   // 16-byte Folded Reload
	bl	__fixunstfdi
	mov	x21, x0
	ubfx	x22, x0, #24, #8
	lsr	x23, x0, #56
	adrp	x1, .L.str.28
	add	x1, x1, :lo12:.L.str.28
	mov	x0, x20
	bl	printf
	mov	x0, x19
	mov	w1, w23
	bl	printf
	ubfx	x1, x21, #48, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #40, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #32, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	mov	x0, x19
	mov	w1, w22
	bl	printf
	ubfx	w1, w21, #16, #8
	mov	x0, x19
	bl	printf
	ubfx	w1, w21, #8, #8
	mov	x0, x19
	bl	printf
	and	w1, w21, #0xff
	mov	x0, x19
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	mov	x8, #-7378697629483820647       // =0x9999999999999999
	movk	x8, #39322
	movk	x8, #16313, lsl #48
	stur	x8, [x29, #-160]
	sub	x8, x29, #160
	//APP
	//NO_APP
	ldur	d0, [x29, #-160]
	bl	__extenddftf2
	adrp	x1, .L.str.29
	add	x1, x1, :lo12:.L.str.29
	mov	x0, x20
	str	q0, [sp, #32]                   // 16-byte Folded Spill
	bl	printf
	ldr	q0, [sp, #32]                   // 16-byte Folded Reload
	mov	x0, x19
	str	q0, [sp, #208]
	ldp	x21, x22, [sp, #208]
	lsr	x1, x22, #56
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #48, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #40, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #32, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #24, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	w1, w22, #16, #8
	mov	x0, x19
	bl	printf
	ubfx	w1, w22, #8, #8
	mov	x0, x19
	bl	printf
	and	w1, w22, #0xff
	mov	x0, x19
	bl	printf
	lsr	x1, x21, #56
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #48, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #40, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #32, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #24, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	w1, w21, #16, #8
	mov	x0, x19
	bl	printf
	ubfx	w1, w21, #8, #8
	mov	x0, x19
	bl	printf
	and	w1, w21, #0xff
	mov	x0, x19
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	mov	w8, #52429                      // =0xcccd
	movk	w8, #48588, lsl #16
	stur	w8, [x29, #-160]
	sub	x8, x29, #160
	//APP
	//NO_APP
	ldur	s0, [x29, #-160]
	bl	__extendsftf2
	adrp	x1, .L.str.30
	add	x1, x1, :lo12:.L.str.30
	mov	x0, x20
	str	q0, [sp, #32]                   // 16-byte Folded Spill
	bl	printf
	ldr	q0, [sp, #32]                   // 16-byte Folded Reload
	mov	x0, x19
	str	q0, [sp, #192]
	ldp	x21, x22, [sp, #192]
	lsr	x1, x22, #56
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #48, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #40, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #32, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #24, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	w1, w22, #16, #8
	mov	x0, x19
	bl	printf
	ubfx	w1, w22, #8, #8
	mov	x0, x19
	bl	printf
	and	w1, w22, #0xff
	mov	x0, x19
	bl	printf
	lsr	x1, x21, #56
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #48, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #40, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #32, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #24, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	w1, w21, #16, #8
	mov	x0, x19
	bl	printf
	ubfx	w1, w21, #8, #8
	mov	x0, x19
	bl	printf
	and	w1, w21, #0xff
	mov	x0, x19
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	mov	w8, #-5                         // =0xfffffffb
	stur	w8, [x29, #-160]
	sub	x8, x29, #160
	//APP
	//NO_APP
	ldur	w0, [x29, #-160]
	bl	__floatsitf
	adrp	x1, .L.str.31
	add	x1, x1, :lo12:.L.str.31
	mov	x0, x20
	str	q0, [sp, #32]                   // 16-byte Folded Spill
	bl	printf
	ldr	q0, [sp, #32]                   // 16-byte Folded Reload
	mov	x0, x19
	str	q0, [sp, #176]
	ldp	x21, x22, [sp, #176]
	lsr	x1, x22, #56
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #48, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #40, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #32, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #24, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	w1, w22, #16, #8
	mov	x0, x19
	bl	printf
	ubfx	w1, w22, #8, #8
	mov	x0, x19
	bl	printf
	and	w1, w22, #0xff
	mov	x0, x19
	bl	printf
	lsr	x1, x21, #56
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #48, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #40, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #32, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #24, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	w1, w21, #16, #8
	mov	x0, x19
	bl	printf
	ubfx	w1, w21, #8, #8
	mov	x0, x19
	bl	printf
	and	w1, w21, #0xff
	mov	x0, x19
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	mov	w8, #10240                      // =0x2800
	movk	w8, #61035, lsl #16
	stur	w8, [x29, #-160]
	sub	x8, x29, #160
	//APP
	//NO_APP
	ldur	w0, [x29, #-160]
	bl	__floatunsitf
	adrp	x1, .L.str.32
	add	x1, x1, :lo12:.L.str.32
	mov	x0, x20
	str	q0, [sp, #32]                   // 16-byte Folded Spill
	bl	printf
	ldr	q0, [sp, #32]                   // 16-byte Folded Reload
	mov	x0, x19
	str	q0, [sp, #160]
	ldp	x21, x22, [sp, #160]
	lsr	x1, x22, #56
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #48, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #40, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #32, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #24, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	w1, w22, #16, #8
	mov	x0, x19
	bl	printf
	ubfx	w1, w22, #8, #8
	mov	x0, x19
	bl	printf
	and	w1, w22, #0xff
	mov	x0, x19
	bl	printf
	lsr	x1, x21, #56
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #48, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #40, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #32, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #24, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	w1, w21, #16, #8
	mov	x0, x19
	bl	printf
	ubfx	w1, w21, #8, #8
	mov	x0, x19
	bl	printf
	and	w1, w21, #0xff
	mov	x0, x19
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	mov	x8, #-61952                     // =0xffffffffffff0e00
	movk	x8, #54778, lsl #16
	movk	x8, #65534, lsl #32
	stur	x8, [x29, #-160]
	sub	x8, x29, #160
	//APP
	//NO_APP
	ldur	x0, [x29, #-160]
	bl	__floatditf
	adrp	x1, .L.str.33
	add	x1, x1, :lo12:.L.str.33
	mov	x0, x20
	str	q0, [sp, #32]                   // 16-byte Folded Spill
	bl	printf
	ldr	q0, [sp, #32]                   // 16-byte Folded Reload
	mov	x0, x19
	str	q0, [sp, #144]
	ldp	x21, x22, [sp, #144]
	lsr	x1, x22, #56
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #48, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #40, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #32, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #24, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	w1, w22, #16, #8
	mov	x0, x19
	bl	printf
	ubfx	w1, w22, #8, #8
	mov	x0, x19
	bl	printf
	and	w1, w22, #0xff
	mov	x0, x19
	bl	printf
	lsr	x1, x21, #56
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #48, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #40, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #32, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #24, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	w1, w21, #16, #8
	mov	x0, x19
	bl	printf
	ubfx	w1, w21, #8, #8
	mov	x0, x19
	bl	printf
	and	w1, w21, #0xff
	mov	x0, x19
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	mov	x8, #-1                         // =0xffffffffffffffff
	stur	x8, [x29, #-160]
	sub	x8, x29, #160
	//APP
	//NO_APP
	ldur	x0, [x29, #-160]
	bl	__floatunditf
	adrp	x1, .L.str.34
	add	x1, x1, :lo12:.L.str.34
	mov	x0, x20
	str	q0, [sp, #32]                   // 16-byte Folded Spill
	bl	printf
	ldr	q0, [sp, #32]                   // 16-byte Folded Reload
	mov	x0, x19
	str	q0, [sp, #128]
	ldp	x21, x22, [sp, #128]
	lsr	x1, x22, #56
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #48, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #40, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #32, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x22, #24, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	w1, w22, #16, #8
	mov	x0, x19
	bl	printf
	ubfx	w1, w22, #8, #8
	mov	x0, x19
	bl	printf
	and	w1, w22, #0xff
	mov	x0, x19
	bl	printf
	lsr	x1, x21, #56
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #48, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #40, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #32, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #24, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	w1, w21, #16, #8
	mov	x0, x19
	bl	printf
	ubfx	w1, w21, #8, #8
	mov	x0, x19
	bl	printf
	and	w1, w21, #0xff
	mov	x0, x19
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	ldr	q0, [sp, #80]                   // 16-byte Folded Reload
	ldr	q1, [sp, #48]                   // 16-byte Folded Reload
	bl	__lttf2
	ldr	q0, [sp, #80]                   // 16-byte Folded Reload
	ldr	q1, [sp, #48]                   // 16-byte Folded Reload
	cmp	w0, #0
	cset	w21, lt
	bl	__gttf2
	ldr	q0, [sp, #80]                   // 16-byte Folded Reload
	ldr	q1, [sp, #16]                   // 16-byte Folded Reload
	cmp	w0, #0
	cset	w22, gt
	bl	__letf2
	ldp	q1, q0, [sp, #48]               // 32-byte Folded Reload
	cmp	w0, #0
	cset	w23, le
	bl	__getf2
	ldr	q0, [sp, #80]                   // 16-byte Folded Reload
	ldr	q1, [sp, #48]                   // 16-byte Folded Reload
	cmp	w0, #0
	cset	w24, ge
	bl	__eqtf2
	ldr	q0, [sp, #64]                   // 16-byte Folded Reload
	cmp	w0, #0
	cset	w25, eq
	mov	v1.16b, v0.16b
	bl	__unordtf2
	cmp	w0, #0
	adrp	x0, .L.str.35
	add	x0, x0, :lo12:.L.str.35
	cset	w6, ne
	mov	w1, w21
	mov	w2, w22
	mov	w3, w23
	mov	w4, w24
	mov	w5, w25
	bl	printf
	adrp	x8, .LCPI0_7
	ldr	q1, [x8, :lo12:.LCPI0_7]
	sub	x8, x29, #160
	str	q1, [sp, #80]                   // 16-byte Folded Spill
	stur	q1, [x29, #-160]
	//APP
	//NO_APP
	ldur	q0, [x29, #-160]
	stur	q1, [x29, #-160]
	//APP
	//NO_APP
	ldur	q1, [x29, #-160]
	bl	__multf3
	ldr	q1, [sp, #80]                   // 16-byte Folded Reload
	sub	x21, x29, #160
	stur	q1, [x29, #-160]
	//APP
	//NO_APP
	ldur	q1, [x29, #-160]
	bl	__multf3
	ldr	q1, [sp, #80]                   // 16-byte Folded Reload
	stur	q1, [x29, #-160]
	//APP
	//NO_APP
	ldur	q1, [x29, #-160]
	bl	__multf3
	ldr	q1, [sp, #80]                   // 16-byte Folded Reload
	stur	q1, [x29, #-160]
	//APP
	//NO_APP
	ldur	q1, [x29, #-160]
	bl	__multf3
	ldr	q1, [sp, #80]                   // 16-byte Folded Reload
	stur	q1, [x29, #-160]
	//APP
	//NO_APP
	ldur	q1, [x29, #-160]
	bl	__multf3
	ldr	q1, [sp, #80]                   // 16-byte Folded Reload
	stur	q1, [x29, #-160]
	//APP
	//NO_APP
	ldur	q1, [x29, #-160]
	bl	__multf3
	ldr	q1, [sp, #80]                   // 16-byte Folded Reload
	stur	q1, [x29, #-160]
	//APP
	//NO_APP
	ldur	q1, [x29, #-160]
	bl	__multf3
	ldr	q1, [sp, #80]                   // 16-byte Folded Reload
	stur	q1, [x29, #-160]
	//APP
	//NO_APP
	ldur	q1, [x29, #-160]
	bl	__multf3
	ldr	q1, [sp, #80]                   // 16-byte Folded Reload
	stur	q1, [x29, #-160]
	//APP
	//NO_APP
	ldur	q1, [x29, #-160]
	bl	__multf3
	ldr	q1, [sp, #80]                   // 16-byte Folded Reload
	stur	q1, [x29, #-160]
	//APP
	//NO_APP
	ldur	q1, [x29, #-160]
	bl	__multf3
	ldr	q1, [sp, #80]                   // 16-byte Folded Reload
	stur	q1, [x29, #-160]
	//APP
	//NO_APP
	ldur	q1, [x29, #-160]
	bl	__multf3
	ldr	q1, [sp, #80]                   // 16-byte Folded Reload
	stur	q1, [x29, #-160]
	//APP
	//NO_APP
	ldur	q1, [x29, #-160]
	bl	__multf3
	ldr	q1, [sp, #80]                   // 16-byte Folded Reload
	stur	q1, [x29, #-160]
	//APP
	//NO_APP
	ldur	q1, [x29, #-160]
	bl	__multf3
	ldr	q1, [sp, #80]                   // 16-byte Folded Reload
	stur	q1, [x29, #-160]
	//APP
	//NO_APP
	ldur	q1, [x29, #-160]
	bl	__multf3
	ldr	q1, [sp, #80]                   // 16-byte Folded Reload
	stur	q1, [x29, #-160]
	//APP
	//NO_APP
	ldur	q1, [x29, #-160]
	bl	__multf3
	ldr	q1, [sp, #80]                   // 16-byte Folded Reload
	stur	q1, [x29, #-160]
	//APP
	//NO_APP
	ldur	q1, [x29, #-160]
	bl	__multf3
	adrp	x1, .L.str.36
	add	x1, x1, :lo12:.L.str.36
	mov	x0, x20
	str	q0, [sp, #80]                   // 16-byte Folded Spill
	bl	printf
	ldr	q0, [sp, #80]                   // 16-byte Folded Reload
	mov	x0, x19
	str	q0, [sp, #112]
	ldp	x20, x21, [sp, #112]
	lsr	x1, x21, #56
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #48, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #40, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #32, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x21, #24, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	w1, w21, #16, #8
	mov	x0, x19
	bl	printf
	ubfx	w1, w21, #8, #8
	mov	x0, x19
	bl	printf
	and	w1, w21, #0xff
	mov	x0, x19
	bl	printf
	lsr	x1, x20, #56
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x20, #48, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x20, #40, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x20, #32, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	x1, x20, #24, #8
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ubfx	w1, w20, #16, #8
	mov	x0, x19
	bl	printf
	ubfx	w1, w20, #8, #8
	mov	x0, x19
	bl	printf
	and	w1, w20, #0xff
	mov	x0, x19
	bl	printf
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x8, .LCPI0_8
	ldr	q0, [x8, :lo12:.LCPI0_8]
	sub	x8, x29, #160
	stur	q0, [x29, #-160]
	//APP
	//NO_APP
	ldur	q0, [x29, #-160]
	bl	sqrtl
	adrp	x8, .LCPI0_9
	str	q0, [sp, #80]                   // 16-byte Folded Spill
	ldr	q1, [x8, :lo12:.LCPI0_9]
	bl	__multf3
	bl	floorl
	adrp	x8, .LCPI0_10
	str	q0, [sp, #64]                   // 16-byte Folded Spill
	ldr	q0, [sp, #80]                   // 16-byte Folded Reload
	ldr	q1, [x8, :lo12:.LCPI0_10]
	bl	__multf3
	bl	roundl
	mov	v2.16b, v0.16b
	ldp	q1, q0, [sp, #64]               // 32-byte Folded Reload
	adrp	x0, .L.str.37
	add	x0, x0, :lo12:.L.str.37
	bl	printf
	adrp	x19, shared
	add	x19, x19, :lo12:shared
	mov	x0, #8589934592                 // =0x200000000
	mov	x1, x19
	bl	__aarch64_ldadd8_acq_rel
	adrp	x20, .L.str.38
	add	x20, x20, :lo12:.L.str.38
	mov	x1, x0
	mov	x0, x20
	bl	printf
	mov	w0, #6                          // =0x6
	mov	x1, x19
	bl	__aarch64_swp8_acq
	mov	x1, x0
	mov	x0, x20
	bl	printf
	mov	w0, #6                          // =0x6
	mov	w1, #9                          // =0x9
	mov	x2, x19
	bl	__aarch64_cas8_acq_rel
	cmp	x0, #6
	adrp	x21, .L.str.39
	add	x21, x21, :lo12:.L.str.39
	mov	x20, x0
	cset	w1, eq
	mov	x0, x21
	bl	printf
	mov	x0, x20
	mov	w1, #10                         // =0xa
	mov	x2, x19
	bl	__aarch64_cas8_rel
	cmp	x0, x20
	mov	x22, x0
	mov	x0, x21
	cset	w1, eq
	bl	printf
	ldr	x2, [x19]
	adrp	x0, .L.str.40
	add	x0, x0, :lo12:.L.str.40
	mov	x1, x22
	bl	printf
	adrp	x19, small
	add	x19, x19, :lo12:small
	mov	w0, #24                         // =0x18
	mov	x1, x19
	bl	__aarch64_ldset4_relax
	mov	w20, w0
	mov	w0, #-29                        // =0xffffffe3
	mov	x1, x19
	bl	__aarch64_ldclr4_acq_rel
	ldr	w3, [x19]
	mov	w2, w0
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	mov	w1, w20
	bl	printf
	mov	w0, wzr
	add	sp, sp, #416
	.cfi_def_cfa wsp, 160
	ldp	x20, x19, [sp, #144]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #128]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #112]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #96]             // 16-byte Folded Reload
	ldp	x28, x27, [sp, #80]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #64]             // 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               // 16-byte Folded Reload
	ldp	d11, d10, [sp, #32]             // 16-byte Folded Reload
	ldp	d13, d12, [sp, #16]             // 16-byte Folded Reload
	ldp	d15, d14, [sp], #160            // 16-byte Folded Reload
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
	.cfi_restore b9
	.cfi_restore b10
	.cfi_restore b11
	.cfi_restore b12
	.cfi_restore b13
	.cfi_restore b14
	.cfi_restore b15
	ret
.LBB0_7:
	.cfi_restore_state
	fcmp	d9, d9
	b.vc	.LBB0_5
// %bb.8:
	str	q16, [sp, #80]                  // 16-byte Folded Spill
	bl	__muldc3
	fmov	d8, d0
	fmov	d9, d1
	ldr	q16, [sp, #80]                  // 16-byte Folded Reload
	b	.LBB0_5
.LBB0_9:
	fcmp	s13, s13
	b.vc	.LBB0_6
// %bb.10:
	fmov	s1, s4
	bl	__mulsc3
	fmov	s12, s0
	fmov	s13, s1
	b	.LBB0_6
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.type	bits.values,@object             // @bits.values
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
bits.values:
	.xword	1                               // 0x1
	.xword	128                             // 0x80
	.xword	-1085102596613472256            // 0xf0f0f0f000000000
	.xword	-9223372036854775807            // 0x8000000000000001
	.xword	81985529216486895               // 0x123456789abcdef
	.size	bits.values, 40

	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d %d %d %d %d %llx\n"
	.size	.L.str, 21

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"%llx %llx %llx "
	.size	.L.str.1, 16

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"%llu %llu %lld %lld\n"
	.size	.L.str.2, 21

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"%.15g\n"
	.size	.L.str.3, 7

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"a / d"
	.size	.L.str.4, 6

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"a % d"
	.size	.L.str.5, 6

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"(__int128)a / -(__int128)d"
	.size	.L.str.6, 27

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"(__int128)a % -(__int128)d"
	.size	.L.str.7, 27

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"(double)a"
	.size	.L.str.8, 10

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"(float)(__int128)a"
	.size	.L.str.9, 19

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"(__int128)HIDE(-1.5e30)"
	.size	.L.str.10, 24

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"(unsigned __int128)HIDE(3e38f)"
	.size	.L.str.11, 31

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"%s "
	.size	.L.str.12, 4

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"%02x"
	.size	.L.str.13, 5

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"%.14g %.14g %.14g %.14g\n"
	.size	.L.str.15, 25

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"%.6g %.6g %.6g %.6g\n"
	.size	.L.str.16, 21

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"%.14g %.14g\n"
	.size	.L.str.17, 13

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"third"
	.size	.L.str.18, 6

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"third + n"
	.size	.L.str.19, 10

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"third * n"
	.size	.L.str.20, 10

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"n - third"
	.size	.L.str.21, 10

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"n / third"
	.size	.L.str.22, 10

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"(double)third"
	.size	.L.str.23, 14

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"(float)(third * n)"
	.size	.L.str.24, 19

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"(int)n"
	.size	.L.str.25, 7

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	"(unsigned)HIDE(-n)"
	.size	.L.str.26, 19

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"(i64)(n * n)"
	.size	.L.str.27, 13

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"(u64)(n * n)"
	.size	.L.str.28, 13

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"(quad)HIDE(0.1)"
	.size	.L.str.29, 16

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"(quad)HIDE(-0.1f)"
	.size	.L.str.30, 18

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	"(quad)HIDE(-5)"
	.size	.L.str.31, 15

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	"(quad)HIDE(4000000000U)"
	.size	.L.str.32, 24

	.type	.L.str.33,@object               // @.str.33
.L.str.33:
	.asciz	"(quad)HIDE(-5000000000LL)"
	.size	.L.str.33, 26

	.type	.L.str.34,@object               // @.str.34
.L.str.34:
	.asciz	"(quad)HIDE(18446744073709551615ULL)"
	.size	.L.str.34, 36

	.type	.L.str.35,@object               // @.str.35
.L.str.35:
	.asciz	"%d%d%d%d%d%d\n"
	.size	.L.str.35, 14

	.type	.L.str.36,@object               // @.str.36
.L.str.36:
	.asciz	"tiny"
	.size	.L.str.36, 5

	.type	.L.str.37,@object               // @.str.37
.L.str.37:
	.asciz	"%.33Lg %.20Lg %.20Lg\n"
	.size	.L.str.37, 22

	.type	.L.str.38,@object               // @.str.38
.L.str.38:
	.asciz	"%llu "
	.size	.L.str.38, 6

	.type	shared,@object                  // @shared
	.data
	.p2align	3, 0x0
shared:
	.xword	5                               // 0x5
	.size	shared, 8

	.type	.L.str.39,@object               // @.str.39
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.39:
	.asciz	"%d "
	.size	.L.str.39, 4

	.type	.L.str.40,@object               // @.str.40
.L.str.40:
	.asciz	"%llu %llu "
	.size	.L.str.40, 11

	.type	small,@object                   // @small
	.data
	.p2align	2, 0x0
small:
	.word	7                               // 0x7
	.size	small, 4

	.type	.L.str.41,@object               // @.str.41
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.41:
	.asciz	"%u %u %u\n"
	.size	.L.str.41, 10

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym shared
	.addrsig_sym small

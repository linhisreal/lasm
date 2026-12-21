	.text
	.file	"formats.c"
	.globl	shown                           // -- Begin function shown
	.p2align	2
	.type	shown,@function
shown:                                  // @shown
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #320
	.cfi_def_cfa_offset 320
	stp	x29, x30, [sp, #288]            // 16-byte Folded Spill
	stp	x28, x19, [sp, #304]            // 16-byte Folded Spill
	add	x29, sp, #288
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -8
	.cfi_offset w28, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	add	x9, sp, #136
	add	x8, x29, #32
	mov	x10, sp
	add	x9, x9, #56
	stp	q0, q1, [sp]
	mov	x19, x0
	stp	x8, x9, [x29, #-32]
	mov	x9, #-56                        // =0xffffffffffffffc8
	add	x8, x10, #128
	movk	x9, #65408, lsl #32
	ldur	q0, [x29, #-32]
	stp	x1, x2, [sp, #136]
	stp	x8, x9, [x29, #-16]
	sub	x1, x29, #96
	ldur	q1, [x29, #-16]
	stp	x3, x4, [sp, #152]
	stp	x5, x6, [sp, #168]
	str	x7, [sp, #184]
	stp	q2, q3, [sp, #32]
	stp	q4, q5, [sp, #64]
	stp	q6, q7, [sp, #96]
	stp	q0, q1, [x29, #-96]
	stp	q0, q1, [x29, #-64]
	bl	vprintf
	ldp	q0, q1, [x29, #-64]
	sub	x1, x29, #96
	mov	x0, x19
	stp	q0, q1, [x29, #-96]
	bl	vprintf
	.cfi_def_cfa wsp, 320
	ldp	x28, x19, [sp, #304]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #288]            // 16-byte Folded Reload
	add	sp, sp, #320
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w28
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end0:
	.size	shown, .Lfunc_end0-shown
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0                          // -- Begin function main
.LCPI1_0:
	.xword	0x400921fb54442d11              // double 3.14159265358979
.LCPI1_2:
	.xword	0x3e7ad7f29abcaf48              // double 9.9999999999999995E-8
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI1_1:
	.xword	0x0000000000000000              // fp128 2.5
	.xword	0x4000400000000000
.LCPI1_3:
	.hword	8                               // 0x8
	.hword	9                               // 0x9
	.hword	10                              // 0xa
	.hword	11                              // 0xb
	.hword	12                              // 0xc
	.hword	13                              // 0xd
	.hword	14                              // 0xe
	.hword	15                              // 0xf
.LCPI1_4:
	.hword	0                               // 0x0
	.hword	1                               // 0x1
	.hword	2                               // 0x2
	.hword	3                               // 0x3
	.hword	4                               // 0x4
	.hword	5                               // 0x5
	.hword	6                               // 0x6
	.hword	7                               // 0x7
	.text
	.globl	main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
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
	sub	sp, sp, #448
	sub	x24, x29, #208
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	adrp	x1, .L.str.1
	add	x1, x1, :lo12:.L.str.1
	adrp	x2, .L.str.2
	add	x2, x2, :lo12:.L.str.2
	str	xzr, [x24]
	bl	printf
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	mov	w1, #1                          // =0x1
	mov	w2, #2                          // =0x2
	mov	w3, #3                          // =0x3
	mov	w22, #1                         // =0x1
	mov	w23, #2                         // =0x2
	bl	printf
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	mov	w1, #42                         // =0x2a
	mov	w2, #8                          // =0x8
	mov	w19, #8                         // =0x8
	bl	printf
	adrp	x8, .LCPI1_0
	adrp	x9, .LCPI1_1
	adrp	x0, .L.str.5
	add	x0, x0, :lo12:.L.str.5
	ldr	d0, [x8, :lo12:.LCPI1_0]
	ldr	q1, [x9, :lo12:.LCPI1_1]
	mov	w1, #6                          // =0x6
	mov	w2, #3                          // =0x3
	bl	printf
	fmov	d0, #1.50000000
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	adrp	x2, .L.str.7
	add	x2, x2, :lo12:.L.str.7
	mov	w1, #99                         // =0x63
	mov	x3, #1099511627776              // =0x10000000000
	mov	w4, #16                         // =0x10
	bl	printf
	mov	w1, wzr
	mov	w8, #9                          // =0x9
	mov	w9, #7                          // =0x7
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	mov	w2, #1                          // =0x1
	mov	w3, #2                          // =0x2
	mov	w4, #3                          // =0x3
	mov	w5, #4                          // =0x4
	mov	w6, #5                          // =0x5
	mov	w7, #6                          // =0x6
	str	w19, [sp, #8]
	str	w8, [sp, #16]
	str	w9, [sp]
	bl	printf
	mov	x9, #211106232532992            // =0xc00000000000
	adrp	x8, .LCPI1_2
	adrp	x0, .L.str.9
	add	x0, x0, :lo12:.L.str.9
	movk	x9, #16419, lsl #48
	ldr	d1, [x8, :lo12:.LCPI1_2]
	fmov	d0, x9
	mov	w1, #255                        // =0xff
	bl	printf
	fmov	d0, #0.50000000
	adrp	x0, .L.str.10
	add	x0, x0, :lo12:.L.str.10
	adrp	x2, .L.str.11
	add	x2, x2, :lo12:.L.str.11
	mov	w1, #7                          // =0x7
	bl	shown
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	sub	x1, x29, #212
	mov	w2, #5                          // =0x5
	stur	wzr, [x29, #-212]
	bl	printf
	adrp	x2, .L.str.14
	add	x2, x2, :lo12:.L.str.14
	adrp	x3, .L.str.15
	add	x3, x3, :lo12:.L.str.15
	adrp	x4, .L.str.16
	add	x4, x4, :lo12:.L.str.16
	sub	x0, x29, #200
	mov	w1, #8                          // =0x8
	bl	snprintf
	ldur	w2, [x29, #-212]
	adrp	x19, .L.str.13
	add	x19, x19, :lo12:.L.str.13
	mov	w1, w0
	mov	x0, x19
	bl	printf
	sub	x0, x29, #200
	bl	puts
	adrp	x20, .L.str.18
	add	x20, x20, :lo12:.L.str.18
	adrp	x21, .L.str.19
	add	x21, x21, :lo12:.L.str.19
	adrp	x1, .L.str.17
	add	x1, x1, :lo12:.L.str.17
	sub	x0, x29, #208
	mov	x2, x20
	mov	x3, x21
	bl	asprintf
	ldr	x0, [x24]
	bl	puts
	adrp	x2, .L.str.21
	add	x2, x2, :lo12:.L.str.21
	adrp	x4, .L.str.22
	add	x4, x4, :lo12:.L.str.22
	add	x0, sp, #116
	mov	w1, #30                         // =0x1e
	mov	w3, #12                         // =0xc
	bl	swprintf
	mov	w1, w0
	adrp	x0, .L.str.20
	add	x0, x0, :lo12:.L.str.20
	bl	printf
	adrp	x0, .L.str.23
	add	x0, x0, :lo12:.L.str.23
	add	x1, sp, #116
	bl	printf
	bl	__errno_location
	str	w23, [x0]
	adrp	x0, .L.str.24
	add	x0, x0, :lo12:.L.str.24
	bl	printf
	bl	__errno_location
	mov	w8, #13                         // =0xd
	mov	w1, #9                          // =0x9
	str	w8, [x0]
	adrp	x0, .L.str.25
	add	x0, x0, :lo12:.L.str.25
	bl	printf
	adrp	x0, .L.str.26
	add	x0, x0, :lo12:.L.str.26
	mov	x1, x21
	mov	x2, x20
	bl	printf
	adrp	x0, .L.str.28
	add	x0, x0, :lo12:.L.str.28
	adrp	x1, .L.str.29
	add	x1, x1, :lo12:.L.str.29
	add	x2, sp, #104
	add	x3, sp, #96
	add	x4, sp, #88
	add	x5, sp, #76
	stp	x22, x22, [sp, #96]
	stp	xzr, x22, [sp, #80]
	str	wzr, [sp, #76]
	bl	sscanf
	adrp	x20, .L.str.27
	add	x20, x20, :lo12:.L.str.27
	mov	w1, w0
	mov	x0, x20
	bl	printf
	ldp	x2, x1, [sp, #96]
	adrp	x0, .L.str.30
	add	x0, x0, :lo12:.L.str.30
	ldr	x3, [sp, #88]
	ldr	w4, [sp, #76]
	bl	printf
	ldr	x0, [sp, #104]
	bl	free
	ldr	x0, [sp, #96]
	bl	free
	ldr	x0, [sp, #88]
	bl	free
	adrp	x0, .L.str.31
	add	x0, x0, :lo12:.L.str.31
	adrp	x1, .L.str.32
	add	x1, x1, :lo12:.L.str.32
	add	x2, sp, #104
	add	x3, sp, #96
	bl	sscanf
	mov	w1, w0
	mov	x0, x20
	bl	printf
	ldp	x4, x8, [sp, #96]
	adrp	x0, .L.str.33
	add	x0, x0, :lo12:.L.str.33
	ldrb	w1, [x8]
	ldrb	w2, [x8, #1]
	ldrb	w3, [x8, #2]
	bl	printf
	adrp	x0, .L.str.34
	add	x0, x0, :lo12:.L.str.34
	adrp	x1, .L.str.35
	add	x1, x1, :lo12:.L.str.35
	add	x2, sp, #80
	add	x3, sp, #88
	bl	sscanf
	mov	w1, w0
	mov	x0, x20
	bl	printf
	ldr	x0, [sp, #80]
	bl	wcslen
	ldr	x8, [sp, #88]
	mov	x1, x0
	mov	x0, x19
                                        // kill: def $w1 killed $w1 killed $x1
	cmp	x8, #0
	cset	w2, eq
	bl	printf
	adrp	x8, .LCPI1_3
	adrp	x9, .LCPI1_4
	mov	w0, #1001                       // =0x3e9
	ldr	q0, [x8, :lo12:.LCPI1_3]
	str	q0, [sp, #48]                   // 16-byte Folded Spill
	ldr	q0, [x9, :lo12:.LCPI1_4]
	str	q0, [sp, #32]                   // 16-byte Folded Spill
	bl	malloc
	movi	v0.16b, #97
	movi	v1.8h, #16
	mov	w9, #40330                      // =0x9d8a
	ldp	q5, q4, [sp, #32]               // 32-byte Folded Reload
	mov	x19, x0
	mov	x8, xzr
	movk	w9, #2520, lsl #16
	mov	w10, #26                        // =0x1a
.LBB1_1:                                // =>This Inner Loop Header: Depth=1
	umov	w12, v5.h[0]
	umov	w15, v4.h[0]
	umov	w13, v5.h[2]
	umov	w11, v5.h[1]
	umov	w14, v4.h[1]
	umov	w1, v4.h[2]
	umull	x17, w12, w9
	umull	x2, w15, w9
	umull	x18, w13, w9
	umull	x16, w11, w9
	lsr	x17, x17, #32
	umull	x0, w14, w9
	lsr	x2, x2, #32
	lsr	x18, x18, #32
	msub	w12, w17, w10, w12
	lsr	x16, x16, #32
	msub	w15, w2, w10, w15
	lsr	x17, x0, #32
	msub	w13, w18, w10, w13
	umov	w18, v4.h[3]
	msub	w11, w16, w10, w11
	umov	w16, v5.h[3]
	fmov	s2, w12
	umull	x0, w1, w9
	fmov	s3, w15
	msub	w14, w17, w10, w14
	umov	w17, v5.h[4]
	umull	x12, w18, w9
	mov	v2.h[1], w11
	umov	w11, v4.h[4]
	lsr	x0, x0, #32
	umull	x2, w16, w9
	mov	v3.h[1], w14
	umov	w14, v5.h[5]
	msub	w0, w0, w10, w1
	lsr	x12, x12, #32
	lsr	x15, x2, #32
	umull	x1, w17, w9
	mov	v2.h[2], w13
	msub	w12, w12, w10, w18
	umov	w18, v4.h[5]
	umull	x13, w11, w9
	mov	v3.h[2], w0
	msub	w15, w15, w10, w16
	lsr	x1, x1, #32
	umov	w16, v5.h[6]
	umull	x0, w14, w9
	lsr	x13, x13, #32
	msub	w17, w1, w10, w17
	umov	w1, v4.h[6]
	mov	v2.h[3], w15
	mov	v3.h[3], w12
	umull	x12, w18, w9
	msub	w11, w13, w10, w11
	lsr	x0, x0, #32
	umull	x15, w16, w9
	lsr	x12, x12, #32
	msub	w13, w0, w10, w14
	umov	w14, v5.h[7]
	mov	v2.h[4], w17
	mov	v3.h[4], w11
	umull	x11, w1, w9
	umov	w17, v4.h[7]
	msub	w12, w12, w10, w18
	lsr	x15, x15, #32
	add	v5.8h, v5.8h, v1.8h
	add	v4.8h, v4.8h, v1.8h
	lsr	x11, x11, #32
	msub	w15, w15, w10, w16
	umull	x16, w14, w9
	mov	v2.h[5], w13
	mov	v3.h[5], w12
	umull	x12, w17, w9
	msub	w11, w11, w10, w1
	lsr	x13, x16, #32
	lsr	x12, x12, #32
	mov	v2.h[6], w15
	mov	v3.h[6], w11
	msub	w13, w13, w10, w14
	msub	w11, w12, w10, w17
	mov	v2.h[7], w13
	mov	v3.h[7], w11
	uzp1	v2.16b, v2.16b, v3.16b
	add	v2.16b, v2.16b, v0.16b
	str	q2, [x19, x8]
	add	x8, x8, #16
	cmp	x8, #992
	b.ne	.LBB1_1
// %bb.2:
	mov	x8, #26213                      // =0x6665
	adrp	x1, .L.str.36
	add	x1, x1, :lo12:.L.str.36
	movk	x8, #26727, lsl #16
	add	x2, sp, #104
	mov	x0, x19
	movk	x8, #27241, lsl #32
	strb	wzr, [x19, #1000]
	movk	x8, #27755, lsl #48
	str	x8, [x19, #992]
	bl	sscanf
	mov	w1, w0
	adrp	x0, .L.str.27
	add	x0, x0, :lo12:.L.str.27
	bl	printf
	movi	v0.4s, #1
	movi	v7.4s, #1
	ldr	x8, [sp, #104]
	movi	v5.4s, #1
	movi	v6.4s, #1
	mov	x9, xzr
	movi	v4.4s, #1
	movi	v3.4s, #1
	movi	v1.4s, #1
	movi	v2.4s, #1
.LBB1_3:                                // =>This Inner Loop Header: Depth=1
	add	x10, x8, x9
	add	x11, x19, x9
	add	x9, x9, #32
	ldp	q16, q19, [x11]
	cmp	x9, #992
	ldp	q17, q18, [x10]
	cmeq	v16.16b, v17.16b, v16.16b
	cmeq	v17.16b, v18.16b, v19.16b
	sshll	v18.8h, v16.8b, #0
	sshll2	v16.8h, v16.16b, #0
	sshll2	v19.8h, v17.16b, #0
	sshll	v17.8h, v17.8b, #0
	sshll2	v20.4s, v18.8h, #0
	sshll	v21.4s, v16.4h, #0
	sshll2	v16.4s, v16.8h, #0
	sshll	v18.4s, v18.4h, #0
	sshll	v22.4s, v19.4h, #0
	sshll2	v19.4s, v19.8h, #0
	sshll	v23.4s, v17.4h, #0
	sshll2	v17.4s, v17.8h, #0
	and	v6.16b, v6.16b, v16.16b
	and	v5.16b, v5.16b, v21.16b
	and	v7.16b, v7.16b, v20.16b
	and	v0.16b, v0.16b, v18.16b
	and	v2.16b, v2.16b, v19.16b
	and	v1.16b, v1.16b, v22.16b
	and	v3.16b, v3.16b, v17.16b
	and	v4.16b, v4.16b, v23.16b
	b.ne	.LBB1_3
// %bb.4:
	movi	v16.4s, #1
	mov	w10, #1                         // =0x1
	adrp	x0, .L.str.20
	add	x0, x0, :lo12:.L.str.20
	cmeq	v0.4s, v0.4s, v16.4s
	cmeq	v7.4s, v7.4s, v16.4s
	cmeq	v5.4s, v5.4s, v16.4s
	cmeq	v6.4s, v6.4s, v16.4s
	cmeq	v4.4s, v4.4s, v16.4s
	cmeq	v3.4s, v3.4s, v16.4s
	cmeq	v1.4s, v1.4s, v16.4s
	cmeq	v2.4s, v2.4s, v16.4s
	uzp1	v0.8h, v0.8h, v7.8h
	uzp1	v5.8h, v5.8h, v6.8h
	uzp1	v3.8h, v4.8h, v3.8h
	uzp1	v1.8h, v1.8h, v2.8h
	ldr	d2, [x19, #992]
	uzp1	v0.16b, v0.16b, v5.16b
	uzp1	v1.16b, v3.16b, v1.16b
	mvn	v0.16b, v0.16b
	orn	v0.16b, v0.16b, v1.16b
	ldr	d1, [x8, #992]
	ldrb	w8, [x8, #1000]
	cmeq	v1.8b, v1.8b, v2.8b
	umaxv	b0, v0.16b
	fmov	w9, s0
	bic	w9, w10, w9
	fmov	s0, w9
	ldrb	w9, [x19, #1000]
	cmp	w8, w9
	cmeq	v0.4s, v0.4s, #0
	cset	w9, eq
	xtn	v0.4h, v0.4s
	xtn	v0.8b, v0.8h
	dup	v0.8b, v0.b[0]
	orn	v0.8b, v0.8b, v1.8b
	umaxv	b0, v0.8b
	fmov	w10, s0
	eor	w8, w10, #0x1
	and	w1, w9, w8
	bl	printf
	adrp	x0, .L.str.37
	add	x0, x0, :lo12:.L.str.37
	adrp	x1, .L.str.38
	add	x1, x1, :lo12:.L.str.38
	add	x2, sp, #72
	add	x3, sp, #68
	stp	wzr, wzr, [sp, #68]
	bl	sscanf
	mov	w1, w0
	adrp	x0, .L.str.27
	add	x0, x0, :lo12:.L.str.27
	bl	printf
	ldp	w2, w1, [sp, #68]
	adrp	x0, .L.str.13
	add	x0, x0, :lo12:.L.str.13
	bl	printf
	mov	w0, wzr
	add	sp, sp, #448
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
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%2$s, %1$s!\n"
	.size	.L.str, 13

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"world"
	.size	.L.str.1, 6

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"hello"
	.size	.L.str.2, 6

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"%3$d %1$d %2$d %1$d\n"
	.size	.L.str.3, 21

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"[%1$*2$d] [%1$-*2$d] [%1$0*2$d]\n"
	.size	.L.str.4, 33

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"[%2$.*1$f] [%3$*1$.*4$Lf]\n"
	.size	.L.str.5, 27

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"%4$lld %3$g %2$s %1$c %5$p\n"
	.size	.L.str.6, 28

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"text"
	.size	.L.str.7, 5

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"%10$d%9$d%8$d%7$d%6$d%5$d%4$d%3$d%2$d%1$d\n"
	.size	.L.str.8, 43

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"%1$5.2f|%2$e|%3$x|%3$#o|%3$'d\n"
	.size	.L.str.9, 31

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"%2$s=%1$ld;%3$.1f\n"
	.size	.L.str.10, 19

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"seven"
	.size	.L.str.11, 6

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"abc%1$n%2$d\n"
	.size	.L.str.12, 13

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"%d %d\n"
	.size	.L.str.13, 7

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"%2$s%1$s"
	.size	.L.str.14, 9

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"tail"
	.size	.L.str.15, 5

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"front"
	.size	.L.str.16, 6

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"%2$s-%1$s"
	.size	.L.str.17, 10

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"b"
	.size	.L.str.18, 2

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"a"
	.size	.L.str.19, 2

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"%d\n"
	.size	.L.str.20, 4

	.type	.L.str.21,@object               // @.str.21
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2, 0x0
.L.str.21:
	.word	37                              // 0x25
	.word	50                              // 0x32
	.word	36                              // 0x24
	.word	108                             // 0x6c
	.word	115                             // 0x73
	.word	124                             // 0x7c
	.word	37                              // 0x25
	.word	49                              // 0x31
	.word	36                              // 0x24
	.word	100                             // 0x64
	.word	0                               // 0x0
	.size	.L.str.21, 44

	.type	.L.str.22,@object               // @.str.22
	.p2align	2, 0x0
.L.str.22:
	.word	119                             // 0x77
	.word	105                             // 0x69
	.word	100                             // 0x64
	.word	101                             // 0x65
	.word	0                               // 0x0
	.size	.L.str.22, 20

	.type	.L.str.23,@object               // @.str.23
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.23:
	.asciz	"%ls\n"
	.size	.L.str.23, 5

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"%m\n"
	.size	.L.str.24, 4

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"[%25m] [%-20m] [%.4m] %d\n"
	.size	.L.str.25, 26

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	"%s: %m: %s\n"
	.size	.L.str.26, 12

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"%d "
	.size	.L.str.27, 4

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"  first second:third 42"
	.size	.L.str.28, 24

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"%ms %m[^:]:%ms %d"
	.size	.L.str.29, 18

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"%s|%s|%s|%d\n"
	.size	.L.str.30, 13

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	"abcdef"
	.size	.L.str.31, 7

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	"%3mc%ms"
	.size	.L.str.32, 8

	.type	.L.str.33,@object               // @.str.33
.L.str.33:
	.asciz	"%c%c%c|%s\n"
	.size	.L.str.33, 11

	.type	.L.str.34,@object               // @.str.34
.L.str.34:
	.asciz	"wide text"
	.size	.L.str.34, 10

	.type	.L.str.35,@object               // @.str.35
.L.str.35:
	.asciz	"%mls%*[ ]%m[a-s]"
	.size	.L.str.35, 17

	.type	.L.str.36,@object               // @.str.36
.L.str.36:
	.asciz	"%ms"
	.size	.L.str.36, 4

	.type	.L.str.37,@object               // @.str.37
.L.str.37:
	.asciz	"10 20"
	.size	.L.str.37, 6

	.type	.L.str.38,@object               // @.str.38
.L.str.38:
	.asciz	"%2$d %1$d"
	.size	.L.str.38, 10

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig

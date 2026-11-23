	.text
	.file	"system.c"
	.globl	through                         // -- Begin function through
	.p2align	2
	.type	through,@function
through:                                // @through
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #256
	.cfi_def_cfa_offset 256
	stp	x29, x30, [sp, #240]            // 16-byte Folded Spill
	add	x29, sp, #240
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	x9, #-40                        // =0xffffffffffffffd8
	mov	x10, sp
	sub	x11, x29, #104
	movk	x9, #65408, lsl #32
	add	x10, x10, #128
	mov	x8, x2
	stp	x10, x9, [x29, #-16]
	add	x9, x11, #40
	add	x10, x29, #16
	stp	x3, x4, [x29, #-104]
	stp	x5, x6, [x29, #-88]
	stur	x7, [x29, #-72]
	stp	q0, q1, [sp]
	stp	q2, q3, [sp, #32]
	stp	q4, q5, [sp, #64]
	stp	q6, q7, [sp, #96]
	stp	x10, x9, [x29, #-32]
	cbz	x1, .LBB0_2
// %bb.1:
	ldp	q0, q1, [x29, #-32]
	sub	x2, x29, #64
	mov	x0, x1
	mov	x1, x8
	stp	q0, q1, [x29, #-64]
	bl	vasprintf
	b	.LBB0_3
.LBB0_2:
	ldp	q0, q1, [x29, #-32]
	sub	x2, x29, #64
	mov	x1, x8
	stp	q0, q1, [x29, #-64]
	bl	vdprintf
.LBB0_3:
	.cfi_def_cfa wsp, 256
	ldp	x29, x30, [sp, #240]            // 16-byte Folded Reload
	add	sp, sp, #256
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end0:
	.size	through, .Lfunc_end0-through
	.cfi_endproc
                                        // -- End function
	.globl	since                           // -- Begin function since
	.p2align	2
	.type	since,@function
since:                                  // @since
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	mov	x19, x1
	mov	x20, x0
	mov	x1, sp
	mov	w0, #1                          // =0x1
	bl	clock_gettime
	ldr	x8, [sp, #8]
	sub	x8, x8, x19
	scvtf	d0, x8
	mov	x8, #225833675390976            // =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	ldr	x8, [sp]
	sub	x8, x8, x20
	fdiv	d0, d0, d1
	scvtf	d1, x8
	fadd	d0, d0, d1
	.cfi_def_cfa wsp, 48
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end1:
	.size	since, .Lfunc_end1-since
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0                          // -- Begin function main
.LCPI2_0:
	.xword	0x400921f9f01b866e              // double 3.1415899999999999
.LCPI2_1:
	.xword	0x3f947ae147ae147b              // double 0.02
.LCPI2_2:
	.xword	0x3f9eb851eb851eb8              // double 0.029999999999999999
.LCPI2_3:
	.xword	0x3fa999999999999a              // double 0.050000000000000003
	.text
	.globl	main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #160
	.cfi_def_cfa_offset 160
	str	d8, [sp, #96]                   // 8-byte Folded Spill
	stp	x29, x30, [sp, #104]            // 16-byte Folded Spill
	str	x23, [sp, #120]                 // 8-byte Folded Spill
	stp	x22, x21, [sp, #128]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #144]            // 16-byte Folded Spill
	add	x29, sp, #104
	.cfi_def_cfa w29, 56
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w30, -48
	.cfi_offset w29, -56
	.cfi_offset b8, -64
	mov	x0, xzr
	bl	fflush
	adrp	x8, .LCPI2_0
	adrp	x1, .L.str.1
	add	x1, x1, :lo12:.L.str.1
	ldr	d0, [x8, :lo12:.LCPI2_0]
	adrp	x2, .L.str.2
	add	x2, x2, :lo12:.L.str.2
	mov	w0, #1                          // =0x1
	bl	dprintf
	adrp	x19, .L.str
	add	x19, x19, :lo12:.L.str
	mov	w1, w0
	mov	x0, x19
	bl	printf
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	adrp	x3, .L.str.4
	add	x3, x3, :lo12:.L.str.4
	sub	x0, x29, #32
	mov	w2, #42                         // =0x2a
	mov	w4, #255                        // =0xff
	bl	asprintf
	ldur	x2, [x29, #-32]
	mov	w1, w0
	adrp	x0, .L.str.5
	add	x0, x0, :lo12:.L.str.5
	bl	printf
	ldur	x0, [x29, #-32]
	bl	free
	adrp	x1, .L.str.6
	add	x1, x1, :lo12:.L.str.6
	sub	x0, x29, #32
	mov	w2, #7                          // =0x7
	bl	asprintf
	mov	w1, w0
	mov	x0, x19
	bl	printf
	ldur	x20, [x29, #-32]
	mov	x0, x20
	bl	strlen
	ldrb	w2, [x20, #299]
	mov	x1, x0
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ldur	x0, [x29, #-32]
	bl	free
	mov	x0, xzr
	bl	fflush
	adrp	x2, .L.str.8
	add	x2, x2, :lo12:.L.str.8
	mov	w0, #1                          // =0x1
	mov	x1, xzr
	mov	w3, #5                          // =0x5
	bl	through
	mov	w1, w0
	mov	x0, x19
	bl	printf
	adrp	x2, .L.str.9
	add	x2, x2, :lo12:.L.str.9
	adrp	x3, .L.str.10
	add	x3, x3, :lo12:.L.str.10
	sub	x1, x29, #32
	mov	w0, wzr
	bl	through
	mov	w1, w0
	mov	x0, x19
	bl	printf
	ldur	x0, [x29, #-32]
	bl	puts
	bl	drand48
	adrp	x20, .L.str.11
	add	x20, x20, :lo12:.L.str.11
	mov	x0, x20
	bl	printf
	bl	lrand48
	adrp	x19, .L.str.12
	add	x19, x19, :lo12:.L.str.12
	mov	x1, x0
	mov	x0, x19
	bl	printf
	bl	mrand48
	adrp	x21, .L.str.13
	add	x21, x21, :lo12:.L.str.13
	mov	x1, x0
	mov	x0, x21
	bl	printf
	mov	x0, #-12345                     // =0xffffffffffffcfc7
	bl	srand48
	bl	drand48
	mov	x0, x20
	bl	printf
	bl	lrand48
	mov	x1, x0
	mov	x0, x19
	bl	printf
	bl	mrand48
	mov	x1, x0
	mov	x0, x21
	bl	printf
	mov	x0, #-12345                     // =0xffffffffffffcfc7
	bl	srand48
	mov	w8, #3                          // =0x3
	adrp	x9, .L__const.main.rule
	add	x9, x9, :lo12:.L__const.main.rule
	mov	w10, #1                         // =0x1
	ldr	x11, [x9]
	sturh	w8, [x29, #-36]
	ldur	x8, [x9, #6]
	movk	w10, #2, lsl #16
	sub	x0, x29, #40
	stur	w10, [x29, #-40]
	str	x11, [sp, #48]
	stur	x8, [sp, #54]
	bl	erand48
	mov	x0, x20
	bl	printf
	sub	x0, x29, #40
	bl	nrand48
	mov	x1, x0
	mov	x0, x19
	bl	printf
	sub	x0, x29, #40
	bl	jrand48
	mov	x1, x0
	mov	x0, x19
	bl	printf
	ldurh	w1, [x29, #-38]
	adrp	x19, .L.str.14
	add	x19, x19, :lo12:.L.str.14
	mov	x0, x19
	bl	printf
	sub	x0, x29, #40
	bl	seed48
	ldrh	w1, [x0]
	ldrh	w2, [x0, #2]
	ldrh	w3, [x0, #4]
	adrp	x0, .L.str.15
	add	x0, x0, :lo12:.L.str.15
	bl	printf
	add	x0, sp, #48
	bl	lcong48
	bl	drand48
	mov	x0, x20
	bl	printf
	bl	mrand48
	mov	x1, x0
	mov	x0, x21
	bl	printf
	mov	w8, #2024                       // =0x7e8
	add	x0, sp, #44
	str	w8, [sp, #44]
	bl	rand_r
	adrp	x20, .L.str.16
	add	x20, x20, :lo12:.L.str.16
	mov	w1, w0
	mov	x0, x20
	bl	printf
	add	x0, sp, #44
	bl	rand_r
	mov	w1, w0
	mov	x0, x20
	bl	printf
	add	x0, sp, #44
	bl	rand_r
	mov	w1, w0
	mov	x0, x20
	bl	printf
	add	x0, sp, #44
	bl	rand_r
	mov	w1, w0
	mov	x0, x20
	bl	printf
	ldr	w1, [sp, #44]
	adrp	x0, .L.str.17
	add	x0, x0, :lo12:.L.str.17
	bl	printf
	mov	w0, #30                         // =0x1e
	bl	sysconf
	mov	x20, x0
	bl	getpagesize
	mov	w21, w0
	mov	w0, #2                          // =0x2
	bl	sysconf
	mov	x22, x0
	mov	w0, #60                         // =0x3c
	bl	sysconf
	mov	x4, x0
	adrp	x0, .L.str.18
	add	x0, x0, :lo12:.L.str.18
	mov	w1, w20
	mov	w2, w21
	mov	w3, w22
                                        // kill: def $w4 killed $w4 killed $x4
	bl	printf
	mov	w0, #84                         // =0x54
	bl	sysconf
	cmp	x0, #0
	mov	w0, #85                         // =0x55
	cset	w21, gt
	bl	sysconf
	cmp	x0, #16
	adrp	x20, .L.str.19
	add	x20, x20, :lo12:.L.str.19
	cset	w2, gt
	mov	x0, x20
	mov	w1, w21
	bl	printf
	bl	__errno_location
	str	wzr, [x0]
	mov	w0, #-1                         // =0xffffffff
	bl	sysconf
	mov	x21, x0
	bl	__errno_location
	ldr	w2, [x0]
	mov	x0, x20
	mov	w1, w21
	bl	printf
	mov	x0, xzr
	mov	w1, #8192                       // =0x2000
	mov	w2, #3                          // =0x3
	mov	w3, #34                         // =0x22
	mov	w4, #-1                         // =0xffffffff
	mov	x5, xzr
	bl	mmap64
	mov	x21, x0
	ldr	w2, [x0, #8188]
	mov	x0, x20
	and	w1, w21, #0xfff
	bl	printf
	mov	w8, #77                         // =0x4d
	mov	x0, x21
	mov	w1, #8192                       // =0x2000
	mov	w2, #65536                      // =0x10000
	mov	w3, #1                          // =0x1
	str	w8, [x21]
	bl	mremap
	mov	w8, #65532                      // =0xfffc
	ldr	w1, [x0]
	mov	x22, x0
	ldr	w2, [x0, x8]
	mov	x0, x20
	bl	printf
	mov	x0, x22
	mov	w1, #4096                       // =0x1000
	mov	w2, #1                          // =0x1
	bl	mprotect
	adrp	x21, .L.str.20
	add	x21, x21, :lo12:.L.str.20
	mov	w1, w0
	mov	x0, x21
	bl	printf
	ldr	w1, [x22]
	adrp	x23, .L.str.21
	add	x23, x23, :lo12:.L.str.21
	mov	x0, x23
	bl	printf
	mov	x0, x22
	mov	w1, #4096                       // =0x1000
	mov	w2, #3                          // =0x3
	bl	mprotect
	mov	w1, w0
	mov	x0, x23
	bl	printf
	ldr	w8, [x22]
	mov	x0, x23
	add	w1, w8, #1
	str	w1, [x22]
	bl	printf
	mov	x0, x22
	mov	w1, #65536                      // =0x10000
	bl	munmap
	mov	w1, w0
	mov	x0, x19
	bl	printf
	mov	x0, xzr
	mov	w1, #4096                       // =0x1000
	mov	w2, #3                          // =0x3
	mov	w3, #34                         // =0x22
	mov	w4, #-1                         // =0xffffffff
	mov	w5, #5                          // =0x5
	bl	mmap64
	cmn	x0, #1
	cset	w22, eq
	bl	__errno_location
	ldr	w2, [x0]
	mov	x0, x20
	mov	w1, w22
	bl	printf
	adrp	x8, .L__const.main.wait
	add	x8, x8, :lo12:.L__const.main.wait
	add	x1, sp, #24
	ldr	q0, [x8]
	mov	w0, #1                          // =0x1
	str	q0, [sp]
	bl	clock_gettime
	mov	x0, sp
	mov	x1, xzr
	bl	nanosleep
	mov	w1, w0
	mov	x0, x21
	bl	printf
	ldp	x20, x21, [sp, #24]
	sub	x1, x29, #24
	mov	w0, #1                          // =0x1
	bl	clock_gettime
	ldur	x8, [x29, #-16]
	mov	x0, x19
	sub	x8, x8, x21
	scvtf	d0, x8
	mov	x8, #225833675390976            // =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d8, x8
	ldur	x8, [x29, #-24]
	sub	x8, x8, x20
	fdiv	d0, d0, d8
	scvtf	d1, x8
	adrp	x8, .LCPI2_1
	fadd	d0, d0, d1
	ldr	d1, [x8, :lo12:.LCPI2_1]
	fcmp	d0, d1
	cset	w1, ge
	bl	printf
	mov	w0, #10000                      // =0x2710
	bl	usleep
	mov	w20, w0
	mov	w0, wzr
	bl	sleep
	mov	w2, w0
	adrp	x0, .L.str.22
	add	x0, x0, :lo12:.L.str.22
	mov	w1, w20
	bl	printf
	ldp	x20, x21, [sp, #24]
	sub	x1, x29, #24
	mov	w0, #1                          // =0x1
	bl	clock_gettime
	ldur	x8, [x29, #-16]
	mov	x0, x19
	sub	x8, x8, x21
	scvtf	d0, x8
	ldur	x8, [x29, #-24]
	sub	x8, x8, x20
	scvtf	d1, x8
	adrp	x8, .LCPI2_2
	fdiv	d0, d0, d8
	fadd	d0, d0, d1
	ldr	d1, [x8, :lo12:.LCPI2_2]
	fcmp	d0, d1
	cset	w1, ge
	bl	printf
	ldur	q0, [sp, #24]
	mov	w9, #61568                      // =0xf080
	mov	w10, #55680                     // =0xd980
	movk	w9, #762, lsl #16
	movk	w10, #14495, lsl #16
	str	q0, [sp]
	ldr	x8, [sp, #8]
	add	x9, x8, x9
	cmp	x8, x10
	str	x9, [sp, #8]
	b.lt	.LBB2_2
// %bb.1:
	mov	x9, #-55680                     // =0xffffffffffff2680
	ldr	x10, [sp]
	movk	x9, #51040, lsl #16
	add	x8, x8, x9
	add	x9, x10, #1
	stp	x9, x8, [sp]
.LBB2_2:
	mov	x2, sp
	mov	w0, #1                          // =0x1
	mov	w1, #1                          // =0x1
	mov	x3, xzr
	bl	clock_nanosleep
	mov	w1, w0
	adrp	x0, .L.str.20
	add	x0, x0, :lo12:.L.str.20
	bl	printf
	ldp	x19, x20, [sp, #24]
	sub	x1, x29, #24
	mov	w0, #1                          // =0x1
	bl	clock_gettime
	ldur	x8, [x29, #-16]
	adrp	x0, .L.str.14
	add	x0, x0, :lo12:.L.str.14
	sub	x8, x8, x20
	scvtf	d0, x8
	mov	x8, #225833675390976            // =0xcd6500000000
	movk	x8, #16845, lsl #48
	fmov	d1, x8
	ldur	x8, [x29, #-24]
	sub	x8, x8, x19
	fdiv	d0, d0, d1
	scvtf	d1, x8
	adrp	x8, .LCPI2_3
	fadd	d0, d0, d1
	ldr	d1, [x8, :lo12:.LCPI2_3]
	fcmp	d0, d1
	cset	w1, ge
	bl	printf
	mov	x1, sp
	mov	w0, wzr
	bl	clock_gettime
	mov	x2, sp
	mov	w0, wzr
	mov	w1, #1                          // =0x1
	mov	x3, xzr
	bl	clock_nanosleep
	mov	w1, w0
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	bl	printf
	mov	w8, #51712                      // =0xca00
	mov	x0, sp
	mov	x1, xzr
	movk	w8, #15258, lsl #16
	str	x8, [sp, #8]
	bl	nanosleep
	mov	w19, w0
	bl	__errno_location
	ldr	w20, [x0]
	mov	x2, sp
	mov	w0, #3                          // =0x3
	mov	w1, wzr
	mov	x3, xzr
	bl	clock_nanosleep
	mov	w3, w0
	adrp	x0, .L.str.15
	add	x0, x0, :lo12:.L.str.15
	mov	w1, w19
	mov	w2, w20
	bl	printf
	mov	w0, wzr
	.cfi_def_cfa wsp, 160
	ldp	x20, x19, [sp, #144]            // 16-byte Folded Reload
	ldr	x23, [sp, #120]                 // 8-byte Folded Reload
	ldp	x22, x21, [sp, #128]            // 16-byte Folded Reload
	ldr	d8, [sp, #96]                   // 8-byte Folded Reload
	ldp	x29, x30, [sp, #104]            // 16-byte Folded Reload
	add	sp, sp, #160
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w30
	.cfi_restore w29
	.cfi_restore b8
	ret
.Lfunc_end2:
	.size	main, .Lfunc_end2-main
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d\n"
	.size	.L.str, 4

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"%s %5.2f\n"
	.size	.L.str.1, 10

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"direct"
	.size	.L.str.2, 7

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"%d-%s-%x"
	.size	.L.str.3, 9

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"answer"
	.size	.L.str.4, 7

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"%d %s\n"
	.size	.L.str.5, 7

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"%0300d"
	.size	.L.str.6, 7

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"%d %c\n"
	.size	.L.str.7, 7

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"[%d]\n"
	.size	.L.str.8, 6

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"<%s>"
	.size	.L.str.9, 5

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.zero	1
	.size	.L.str.10, 1

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"%.17g"
	.size	.L.str.11, 6

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	" %ld"
	.size	.L.str.12, 5

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	" %ld\n"
	.size	.L.str.13, 6

	.type	.L__const.main.own,@object      // @__const.main.own
	.section	.rodata,"a",@progbits
	.p2align	1, 0x0
.L__const.main.own:
	.hword	1                               // 0x1
	.hword	2                               // 0x2
	.hword	3                               // 0x3
	.size	.L__const.main.own, 6

	.type	.L__const.main.rule,@object     // @__const.main.rule
	.p2align	1, 0x0
.L__const.main.rule:
	.hword	9                               // 0x9
	.hword	8                               // 0x8
	.hword	7                               // 0x7
	.hword	5                               // 0x5
	.hword	0                               // 0x0
	.hword	1                               // 0x1
	.hword	11                              // 0xb
	.size	.L__const.main.rule, 14

	.type	.L.str.14,@object               // @.str.14
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.14:
	.asciz	" %d\n"
	.size	.L.str.14, 5

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"%d %d %d\n"
	.size	.L.str.15, 10

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"%d "
	.size	.L.str.16, 4

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"%u\n"
	.size	.L.str.17, 4

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"%d %d %d %d\n"
	.size	.L.str.18, 13

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"%d %d\n"
	.size	.L.str.19, 7

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"%d"
	.size	.L.str.20, 3

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	" %d"
	.size	.L.str.21, 4

	.type	.L__const.main.wait,@object     // @__const.main.wait
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	3, 0x0
.L__const.main.wait:
	.xword	0                               // 0x0
	.xword	20000000                        // 0x1312d00
	.size	.L__const.main.wait, 16

	.type	.L.str.22,@object               // @.str.22
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.22:
	.asciz	"%d %d"
	.size	.L.str.22, 6

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig

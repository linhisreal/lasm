# exit: 142
	.text
	.file	"waits.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-48]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	stp	x28, x21, [sp, #16]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w28, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	sub	sp, sp, #784
	sub	x0, x29, #8
	sturb	wzr, [x29, #-12]
	bl	pipe
	ldp	w8, w9, [x29, #-8]
	mov	w21, #1                         // =0x1
	sub	x0, x29, #36
	mov	w1, #3                          // =0x3
	mov	w2, wzr
	stp	w8, w21, [x29, #-36]
	mov	x8, #-65532                     // =0xffffffffffff0004
	movk	x8, #0, lsl #16
	stur	w9, [x29, #-28]
	stur	x8, [x29, #-24]
	mov	w8, #1                          // =0x1
	movk	w8, #9, lsl #16
	stur	w8, [x29, #-16]
	bl	poll
	adrp	x19, .L.str
	add	x19, x19, :lo12:.L.str
	mov	w1, w0
	mov	x0, x19
	bl	printf
	ldursh	w1, [x29, #-30]
	ldursh	w2, [x29, #-22]
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	ldursh	w3, [x29, #-14]
	bl	printf
	sub	x0, x29, #36
	mov	w1, #1                          // =0x1
	mov	w2, #20                         // =0x14
	bl	poll
	adrp	x20, .L.str.2
	add	x20, x20, :lo12:.L.str.2
	mov	w1, w0
	mov	x0, x20
	bl	printf
	ldur	w0, [x29, #-4]
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w2, #1                          // =0x1
	bl	write
	sub	x0, x29, #36
	mov	w1, #1                          // =0x1
	mov	w2, #-1                         // =0xffffffff
	bl	poll
	mov	w1, w0
	mov	x0, x19
	bl	printf
	ldursh	w1, [x29, #-30]
	mov	x0, x20
	bl	printf
	ldp	w8, w9, [x29, #-8]
	movi	v0.2d, #0000000000000000
	add	x13, sp, #480
	add	x15, sp, #224
	add	x1, sp, #480
	add	x2, sp, #224
	mov	x3, xzr
	add	w10, w8, #63
	cmp	w8, #0
	add	w12, w9, #63
	csel	w10, w10, w8, lt
	cmp	w9, #0
	add	w0, w9, #1
	asr	w11, w10, #6
	and	w10, w10, #0xffffffc0
	stp	q0, q0, [sp, #224]
	sub	w8, w8, w10
	csel	w10, w12, w9, lt
	stp	q0, q0, [sp, #256]
	asr	w12, w10, #6
	sbfiz	x11, x11, #3, #32
	and	w10, w10, #0xffffffc0
	stp	q0, q0, [sp, #288]
	lsl	x8, x21, x8
	sub	w10, w9, w10
	stp	q0, q0, [sp, #320]
	sbfiz	x12, x12, #3, #32
	lsl	x10, x21, x10
	stp	q0, q0, [sp, #352]
	mov	x4, xzr
	stp	q0, q0, [sp, #384]
	stp	q0, q0, [sp, #416]
	stp	q0, q0, [sp, #448]
	stp	q0, q0, [sp, #480]
	ldr	x16, [x15, x12]
	stp	q0, q0, [sp, #512]
	stp	q0, q0, [sp, #544]
	stp	q0, q0, [sp, #576]
	stp	q0, q0, [sp, #608]
	stp	q0, q0, [sp, #640]
	stp	q0, q0, [sp, #672]
	stp	q0, q0, [sp, #704]
	ldr	x14, [x13, x11]
	orr	x8, x8, x14
	str	x8, [x13, x11]
	orr	x8, x10, x16
	str	x8, [x15, x12]
	bl	select
	mov	w1, w0
	mov	x0, x19
	bl	printf
	ldp	w8, w9, [x29, #-8]
	ldr	x10, [sp, #480]
	ldr	x11, [sp, #224]
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	lsl	x8, x21, x8
	lsl	x9, x21, x9
	cmp	x10, x8
	cset	w1, eq
	cmp	x11, x9
	cset	w2, eq
	bl	printf
	ldur	w0, [x29, #-8]
	sub	x1, x29, #12
	mov	w2, #1                          // =0x1
	bl	read
	adrp	x8, .L__const.main.little
	add	x8, x8, :lo12:.L__const.main.little
	add	x1, sp, #480
	ldr	q0, [x8]
	ldur	w8, [x29, #-8]
	add	x4, sp, #208
	mov	x2, xzr
	mov	x3, xzr
	add	w0, w8, #1
	str	q0, [sp, #208]
	bl	select
	mov	w1, w0
	mov	x0, x19
	bl	printf
	ldr	x8, [sp, #480]
	mov	x0, x20
	cmp	x8, #0
	cset	w1, eq
	bl	printf
	mov	x0, xzr
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_5
// %bb.1:
	mov	w20, w0
	sub	x0, x29, #36
	mov	w1, #1                          // =0x1
	mov	w2, #-1                         // =0xffffffff
	sturh	w21, [x29, #-32]
	bl	poll
	mov	w1, w0
	mov	x0, x19
	bl	printf
	ldur	w0, [x29, #-8]
	sub	x1, x29, #12
	mov	w2, #1                          // =0x1
	bl	read
	ldurb	w1, [x29, #-12]
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	bl	printf
	mov	w0, w20
	mov	x1, xzr
	mov	w2, wzr
	bl	waitpid
	ldur	w0, [x29, #-4]
	bl	close
	sub	x0, x29, #36
	mov	w1, #1                          // =0x1
	mov	w2, #-1                         // =0xffffffff
	bl	poll
	mov	w1, w0
	mov	x0, x19
	bl	printf
	ldursh	w1, [x29, #-30]
	adrp	x20, .L.str.2
	add	x20, x20, :lo12:.L.str.2
	mov	x0, x20
	bl	printf
	ldur	w0, [x29, #-8]
	bl	close
	sub	x0, x29, #36
	mov	w1, #1                          // =0x1
	mov	w2, wzr
	bl	poll
	mov	w1, w0
	mov	x0, x19
	bl	printf
	ldursh	w1, [x29, #-30]
	mov	x0, x20
	bl	printf
	adrp	x1, ring
	add	x1, x1, :lo12:ring
	mov	w0, #14                         // =0xe
	bl	signal
	mov	w0, #100                        // =0x64
	bl	alarm
	mov	w1, w0
	mov	x0, x19
	bl	printf
	mov	w0, #50                         // =0x32
	bl	alarm
	mov	w1, w0
	mov	x0, x19
	bl	printf
	mov	w0, wzr
	bl	alarm
	mov	w1, w0
	mov	x0, x20
	bl	printf
	mov	w0, #20000                      // =0x4e20
	mov	w1, wzr
	bl	ualarm
	bl	pause
	mov	w1, w0
	mov	x0, x19
	bl	printf
	bl	__errno_location
	adrp	x19, rang
	ldr	w1, [x0]
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	ldr	w2, [x19, :lo12:rang]
	bl	printf
	adrp	x1, .L__const.main.often
	add	x1, x1, :lo12:.L__const.main.often
	mov	w0, wzr
	mov	x2, xzr
	bl	setitimer
.LBB0_2:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [x19, :lo12:rang]
	cmp	w8, #4
	b.lt	.LBB0_2
// %bb.3:
	add	x1, sp, #176
	mov	w0, wzr
	bl	getitimer
	ldp	x8, x9, [sp, #192]
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	ldr	w1, [sp, #184]
	cmp	x8, #0
	mov	w8, #5001                       // =0x1389
	ccmp	x9, x8, #0, eq
	cset	w2, lt
	bl	printf
	movi	v0.2d, #0000000000000000
	add	x1, sp, #144
	mov	w0, wzr
	mov	x2, xzr
	stp	q0, q0, [sp, #144]
	bl	setitimer
	ldr	w20, [x19, :lo12:rang]
	mov	w0, #15000                      // =0x3a98
	bl	usleep
	ldr	w8, [x19, :lo12:rang]
	adrp	x19, .L.str.2
	add	x19, x19, :lo12:.L.str.2
	mov	x0, x19
	cmp	w8, w20
	cset	w1, eq
	bl	printf
	mov	w0, #20000                      // =0x4e20
	mov	w1, wzr
	bl	ualarm
	mov	x0, xzr
	mov	x1, xzr
	mov	w2, #-1                         // =0xffffffff
	bl	poll
	adrp	x21, .L.str
	add	x21, x21, :lo12:.L.str
	mov	w1, w0
	mov	x0, x21
	bl	printf
	bl	__errno_location
	ldr	w1, [x0]
	mov	x0, x19
	bl	printf
	mov	w0, #20000                      // =0x4e20
	mov	w1, wzr
	bl	ualarm
	mov	x0, xzr
	mov	x1, xzr
	mov	w2, #5000                       // =0x1388
	bl	poll
	mov	w1, w0
	mov	x0, x19
	bl	printf
	movi	v0.2d, #0000000000000000
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	mov	w1, wzr
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #112]
	bl	open
	add	x1, sp, #80
	mov	w2, #64                         // =0x40
	mov	w20, w0
	bl	read
	mov	x1, x0
	mov	x0, x21
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	ldrb	w8, [sp, #80]
	ldur	d1, [sp, #81]
	mov	x0, x19
	ldur	d2, [sp, #89]
	ldur	d3, [sp, #97]
	ldrb	w9, [sp, #137]
	dup	v0.8b, w8
	ldrb	w10, [sp, #138]
	ldrb	w11, [sp, #139]
	cmp	w9, w8
	cset	w9, ne
	cmp	w10, w8
	ldrb	w10, [sp, #140]
	cset	w12, ne
	cmp	w11, w8
	ldrb	w11, [sp, #141]
	cmeq	v1.8b, v1.8b, v0.8b
	cmeq	v2.8b, v2.8b, v0.8b
	cmeq	v3.8b, v3.8b, v0.8b
	cset	w13, ne
	cmp	w10, w8
	ldrb	w10, [sp, #142]
	orr	w12, w12, w13
	cset	w13, ne
	cmp	w11, w8
	mvn	v1.8b, v1.8b
	ldrb	w11, [sp, #143]
	orr	w12, w12, w13
	cset	w13, ne
	cmp	w10, w8
	cset	w10, ne
	cmp	w11, w8
	orr	w8, w12, w13
	orn	v1.8b, v1.8b, v2.8b
	ldur	d2, [sp, #105]
	orr	w8, w8, w10
	cset	w10, ne
	cmeq	v2.8b, v2.8b, v0.8b
	orr	w8, w8, w10
	orn	v1.8b, v1.8b, v3.8b
	ldur	d3, [sp, #113]
	cmeq	v3.8b, v3.8b, v0.8b
	orn	v1.8b, v1.8b, v2.8b
	ldur	d2, [sp, #121]
	cmeq	v2.8b, v2.8b, v0.8b
	orn	v1.8b, v1.8b, v3.8b
	ldur	d3, [sp, #129]
	cmeq	v0.8b, v3.8b, v0.8b
	orn	v1.8b, v1.8b, v2.8b
	orn	v0.8b, v1.8b, v0.8b
	shl	v0.8b, v0.8b, #7
	cmlt	v0.8b, v0.8b, #0
	umaxv	b0, v0.8b
	fmov	w11, s0
	orr	w9, w11, w9
	orr	w8, w9, w8
	and	w1, w8, #0x1
	bl	printf
	bl	getuid
	mov	w21, w0
	mov	x0, sp
	mov	w1, #80                         // =0x50
	bl	gethostname
	mov	w2, w0
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	mov	w1, w21
	bl	printf
	mov	w0, w20
	bl	isatty
	mov	w1, w0
	mov	x0, x19
	bl	printf
	mov	w0, #14                         // =0xe
	mov	x1, xzr
	bl	signal
	mov	x0, xzr
	bl	fflush
	mov	w0, #10000                      // =0x2710
	mov	w1, wzr
	bl	ualarm
.LBB0_4:                                // =>This Inner Loop Header: Depth=1
	b	.LBB0_4
.LBB0_5:
	mov	w0, #20000                      // =0x4e20
	bl	usleep
	ldur	w0, [x29, #-4]
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	mov	w2, #1                          // =0x1
	bl	write
	mov	w0, wzr
	bl	_exit
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function ring
	.type	ring,@function
ring:                                   // @ring
	.cfi_startproc
// %bb.0:
	adrp	x8, rang
	cmp	w0, #14
	ldr	w9, [x8, :lo12:rang]
	cinc	w9, w9, eq
	str	w9, [x8, :lo12:rang]
	ret
.Lfunc_end1:
	.size	ring, .Lfunc_end1-ring
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d "
	.size	.L.str, 4

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"%d %d %d\n"
	.size	.L.str.1, 10

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"%d\n"
	.size	.L.str.2, 4

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"x"
	.size	.L.str.3, 2

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"%d %d\n"
	.size	.L.str.4, 7

	.type	.L__const.main.little,@object   // @__const.main.little
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	3, 0x0
.L__const.main.little:
	.xword	0                               // 0x0
	.xword	10000                           // 0x2710
	.size	.L__const.main.little, 16

	.type	.L.str.5,@object                // @.str.5
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.5:
	.asciz	"c"
	.size	.L.str.5, 2

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"%c\n"
	.size	.L.str.6, 4

	.type	rang,@object                    // @rang
	.local	rang
	.comm	rang,4,4
	.type	.L__const.main.often,@object    // @__const.main.often
	.section	.rodata.cst32,"aM",@progbits,32
	.p2align	3, 0x0
.L__const.main.often:
	.xword	0                               // 0x0
	.xword	5000                            // 0x1388
	.xword	0                               // 0x0
	.xword	5000                            // 0x1388
	.size	.L__const.main.often, 32

	.type	.L.str.7,@object                // @.str.7
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.7:
	.asciz	"/dev/urandom"
	.size	.L.str.7, 13

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"%u %d "
	.size	.L.str.8, 7

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym ring
	.addrsig_sym rang

# exit: 0
	.text
	.file	"events.cpp"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          // -- Begin function main
.LCPI0_0:
	.xword	1                               // 0x1
	.xword	1311768464867721217             // 0x1234567800000001
.LCPI0_1:
	.xword	1                               // 0x1
	.xword	2                               // 0x2
.LCPI0_2:
	.xword	2147483649                      // 0x80000001
	.xword	2                               // 0x2
.LCPI0_3:
	.xword	1073741825                      // 0x40000001
	.xword	3                               // 0x3
.LCPI0_4:
	.xword	1073741825                      // 0x40000001
	.xword	4                               // 0x4
.LCPI0_5:
	.xword	2147483652                      // 0x80000004
	.xword	5                               // 0x5
.LCPI0_6:
	.xword	8193                            // 0x2001
	.xword	6                               // 0x6
.LCPI0_7:
	.xword	1                               // 0x1
	.xword	7                               // 0x7
.LCPI0_8:
	.xword	1                               // 0x1
	.xword	8                               // 0x8
.LCPI0_9:
	.xword	2147491845                      // 0x80002005
	.xword	1                               // 0x1
.LCPI0_10:
	.xword	1                               // 0x1
	.xword	9                               // 0x9
.LCPI0_11:
	.xword	1                               // 0x1
	.xword	10                              // 0xa
	.text
	.globl	main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-80]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 80
	stp	x28, x25, [sp, #16]             // 16-byte Folded Spill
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
	.cfi_offset w25, -56
	.cfi_offset w28, -64
	.cfi_offset w30, -72
	.cfi_offset w29, -80
	.cfi_remember_state
	sub	sp, sp, #496
	mov	w1, #2048                       // =0x800
	mov	w0, #3                          // =0x3
	movk	w1, #8, lsl #16
	bl	eventfd
	mov	x1, sp
	mov	w19, w0
	str	xzr, [sp]
	bl	eventfd_read
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x20, w0
	tbnz	w0, #31, .LBB0_2
// %bb.1:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_3
.LBB0_2:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_3:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str
	add	x1, x1, :lo12:.L.str
	mov	x2, x20
	bl	printf
	ldr	x1, [sp]
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	printf
	mov	x1, sp
	mov	w0, w19
	bl	eventfd_read
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x20, w0
	tbnz	w0, #31, .LBB0_5
// %bb.4:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_6
.LBB0_5:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_6:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	mov	x2, x20
	bl	printf
	mov	w0, w19
	mov	w1, #-1                         // =0xffffffff
	bl	eventfd_write
	mov	w0, w19
	mov	x1, #4294967297                 // =0x100000001
	bl	eventfd_write
	mov	x1, sp
	mov	w0, w19
	bl	eventfd_read
	ldr	x1, [sp]
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	bl	printf
	mov	w0, w19
	mov	x1, #-2                         // =0xfffffffffffffffe
	bl	eventfd_write
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x20, w0
	tbnz	w0, #31, .LBB0_8
// %bb.7:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_9
.LBB0_8:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_9:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	mov	x2, x20
	bl	printf
	mov	w0, w19
	mov	w1, #1                          // =0x1
	bl	eventfd_write
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x20, w0
	tbnz	w0, #31, .LBB0_11
// %bb.10:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_12
.LBB0_11:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_12:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	mov	x2, x20
	bl	printf
	mov	w0, w19
	mov	x1, #-1                         // =0xffffffffffffffff
	bl	eventfd_write
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x20, w0
	tbnz	w0, #31, .LBB0_14
// %bb.13:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_15
.LBB0_14:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_15:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.6
	add	x1, x1, :lo12:.L.str.6
	mov	x2, x20
	bl	printf
	mov	x1, sp
	mov	w0, w19
	mov	w2, #4                          // =0x4
	bl	read
	mov	x20, x0
	tbnz	x0, #63, .LBB0_17
// %bb.16:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_18
.LBB0_17:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_18:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.7
	add	x1, x1, :lo12:.L.str.7
	mov	x2, x20
	bl	printf
	mov	w0, w19
	mov	w1, #1                          // =0x1
	bl	fcntl
	mov	w1, w0
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	bl	printf
	mov	w0, w19
	bl	close
	mov	w0, #2                          // =0x2
	mov	w1, #2049                       // =0x801
	bl	eventfd
	mov	x1, sp
	mov	w19, w0
	str	xzr, [sp]
	bl	eventfd_read
	ldr	x2, [sp]
	adrp	x20, .L.str.9
	add	x20, x20, :lo12:.L.str.9
	mov	w1, w0
	mov	x0, x20
	bl	printf
	mov	x1, sp
	mov	w0, w19
	str	xzr, [sp]
	bl	eventfd_read
	ldr	x2, [sp]
	mov	w1, w0
	mov	x0, x20
	bl	printf
	mov	x1, sp
	mov	w0, w19
	str	xzr, [sp]
	bl	eventfd_read
	ldr	x2, [sp]
	mov	w1, w0
	mov	x0, x20
	bl	printf
	mov	w0, w19
	bl	close
	mov	w0, wzr
	mov	w1, #16                         // =0x10
	bl	eventfd
	mov	w19, w0
	tbnz	w0, #31, .LBB0_20
// %bb.19:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_21
.LBB0_20:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_21:
	sxtw	x2, w19
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.10
	add	x1, x1, :lo12:.L.str.10
	bl	printf
	mov	w0, #524288                     // =0x80000
	bl	epoll_create1
	mov	w19, w0
	add	x0, sp, #160
	bl	pipe
	sub	x0, x29, #64
	bl	pipe
	adrp	x8, .LCPI0_0
	ldr	w2, [sp, #160]
	mov	x3, sp
	ldr	q0, [x8, :lo12:.LCPI0_0]
	mov	w0, w19
	mov	w1, #1                          // =0x1
	str	q0, [sp]
	bl	epoll_ctl
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x20, w0
	tbnz	w0, #31, .LBB0_23
// %bb.22:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_24
.LBB0_23:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_24:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.14
	add	x1, x1, :lo12:.L.str.14
	mov	x2, x20
	bl	printf
	mov	w8, #1                          // =0x1
	ldr	w2, [sp, #160]
	mov	x3, sp
	dup	v0.2d, x8
	mov	w0, w19
	mov	w1, #1                          // =0x1
	str	q0, [sp]
	bl	epoll_ctl
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x20, w0
	tbnz	w0, #31, .LBB0_26
// %bb.25:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_27
.LBB0_26:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_27:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.15
	add	x1, x1, :lo12:.L.str.15
	mov	x2, x20
	bl	printf
	adrp	x8, .LCPI0_1
	ldur	w2, [x29, #-64]
	mov	x3, sp
	ldr	q0, [x8, :lo12:.LCPI0_1]
	mov	w0, w19
	mov	w1, #1                          // =0x1
	str	q0, [sp]
	bl	epoll_ctl
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x20, w0
	tbnz	w0, #31, .LBB0_29
// %bb.28:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_30
.LBB0_29:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_30:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.16
	add	x1, x1, :lo12:.L.str.16
	mov	x2, x20
	bl	printf
	mov	w8, #1                          // =0x1
	ldr	w2, [sp, #164]
	mov	x3, sp
	dup	v0.2d, x8
	mov	w0, w19
	mov	w1, #3                          // =0x3
	str	q0, [sp]
	bl	epoll_ctl
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x20, w0
	tbnz	w0, #31, .LBB0_32
// %bb.31:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_33
.LBB0_32:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_33:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.17
	add	x1, x1, :lo12:.L.str.17
	mov	x2, x20
	bl	printf
	mov	w8, #1                          // =0x1
	mov	x3, sp
	mov	w0, w19
	dup	v0.2d, x8
	mov	w1, #1                          // =0x1
	mov	w2, w19
	str	q0, [sp]
	bl	epoll_ctl
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x20, w0
	tbnz	w0, #31, .LBB0_35
// %bb.34:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_36
.LBB0_35:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_36:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.18
	add	x1, x1, :lo12:.L.str.18
	mov	x2, x20
	bl	printf
	mov	w8, #1                          // =0x1
	mov	x3, sp
	mov	w0, w19
	dup	v0.2d, x8
	mov	w1, #1                          // =0x1
	mov	w2, #99                         // =0x63
	str	q0, [sp]
	bl	epoll_ctl
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x20, w0
	tbnz	w0, #31, .LBB0_38
// %bb.37:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_39
.LBB0_38:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_39:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.19
	add	x1, x1, :lo12:.L.str.19
	mov	x2, x20
	bl	printf
	adrp	x0, .L.str.20
	add	x0, x0, :lo12:.L.str.20
	mov	w1, wzr
	bl	memfd_create
	mov	w8, #1                          // =0x1
	mov	w20, w0
	mov	x3, sp
	dup	v0.2d, x8
	mov	w0, w19
	mov	w1, #1                          // =0x1
	mov	w2, w20
	str	q0, [sp]
	bl	epoll_ctl
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x21, w0
	tbnz	w0, #31, .LBB0_41
// %bb.40:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_42
.LBB0_41:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_42:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.21
	add	x1, x1, :lo12:.L.str.21
	mov	x2, x21
	bl	printf
	mov	w8, #1                          // =0x1
	ldr	w0, [sp, #160]
	ldur	w2, [x29, #-64]
	dup	v0.2d, x8
	mov	x3, sp
	mov	w1, #1                          // =0x1
	str	q0, [sp]
	bl	epoll_ctl
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x21, w0
	tbnz	w0, #31, .LBB0_44
// %bb.43:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_45
.LBB0_44:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_45:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.22
	add	x1, x1, :lo12:.L.str.22
	mov	x2, x21
	bl	printf
	mov	x1, sp
	mov	w0, w19
	mov	w2, #8                          // =0x8
	mov	w3, wzr
	mov	x23, sp
	bl	epoll_wait
	mov	w21, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.23
	add	x1, x1, :lo12:.L.str.23
	mov	w2, w21
	bl	printf
	cmp	w21, #1
	b.lt	.LBB0_48
// %bb.46:
	mov	w22, w21
	add	x23, x23, #8
	adrp	x21, .L.str.54
	add	x21, x21, :lo12:.L.str.54
.LBB0_47:                               // =>This Inner Loop Header: Depth=1
	ldr	x1, [x23]
	ldur	w2, [x23, #-8]
	mov	x0, x21
	bl	printf
	subs	x22, x22, #1
	add	x23, x23, #16
	b.ne	.LBB0_47
.LBB0_48:
	mov	w0, #10                         // =0xa
	bl	putchar
	ldur	w0, [x29, #-60]
	adrp	x1, .L.str.24
	add	x1, x1, :lo12:.L.str.24
	mov	w2, #1                          // =0x1
	bl	write
	ldr	w0, [sp, #164]
	adrp	x1, .L.str.25
	add	x1, x1, :lo12:.L.str.25
	mov	w2, #1                          // =0x1
	bl	write
	mov	x1, sp
	mov	w0, w19
	mov	w2, #8                          // =0x8
	mov	w3, wzr
	mov	x23, sp
	bl	epoll_wait
	mov	w21, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.26
	add	x1, x1, :lo12:.L.str.26
	mov	w2, w21
	bl	printf
	cmp	w21, #1
	b.lt	.LBB0_51
// %bb.49:
	mov	w22, w21
	add	x23, x23, #8
	adrp	x21, .L.str.54
	add	x21, x21, :lo12:.L.str.54
.LBB0_50:                               // =>This Inner Loop Header: Depth=1
	ldr	x1, [x23]
	ldur	w2, [x23, #-8]
	mov	x0, x21
	bl	printf
	subs	x22, x22, #1
	add	x23, x23, #16
	b.ne	.LBB0_50
.LBB0_51:
	mov	w0, #10                         // =0xa
	bl	putchar
	mov	x1, sp
	mov	w0, w19
	mov	w2, #1                          // =0x1
	mov	w3, wzr
	mov	x23, sp
	bl	epoll_wait
	mov	w21, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.27
	add	x1, x1, :lo12:.L.str.27
	mov	w2, w21
	bl	printf
	cmp	w21, #1
	b.lt	.LBB0_54
// %bb.52:
	mov	w22, w21
	add	x23, x23, #8
	adrp	x21, .L.str.54
	add	x21, x21, :lo12:.L.str.54
.LBB0_53:                               // =>This Inner Loop Header: Depth=1
	ldr	x1, [x23]
	ldur	w2, [x23, #-8]
	mov	x0, x21
	bl	printf
	subs	x22, x22, #1
	add	x23, x23, #16
	b.ne	.LBB0_53
.LBB0_54:
	mov	w0, #10                         // =0xa
	bl	putchar
	mov	x1, sp
	mov	w0, w19
	mov	w2, #1                          // =0x1
	mov	w3, wzr
	mov	x23, sp
	bl	epoll_wait
	mov	w21, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.28
	add	x1, x1, :lo12:.L.str.28
	mov	w2, w21
	bl	printf
	cmp	w21, #1
	b.lt	.LBB0_57
// %bb.55:
	mov	w22, w21
	add	x23, x23, #8
	adrp	x21, .L.str.54
	add	x21, x21, :lo12:.L.str.54
.LBB0_56:                               // =>This Inner Loop Header: Depth=1
	ldr	x1, [x23]
	ldur	w2, [x23, #-8]
	mov	x0, x21
	bl	printf
	subs	x22, x22, #1
	add	x23, x23, #16
	b.ne	.LBB0_56
.LBB0_57:
	mov	w0, #10                         // =0xa
	bl	putchar
	mov	x1, sp
	mov	w0, w19
	mov	w2, #1                          // =0x1
	mov	w3, wzr
	mov	x23, sp
	bl	epoll_wait
	mov	w21, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.29
	add	x1, x1, :lo12:.L.str.29
	mov	w2, w21
	bl	printf
	cmp	w21, #1
	b.lt	.LBB0_60
// %bb.58:
	mov	w22, w21
	add	x23, x23, #8
	adrp	x21, .L.str.54
	add	x21, x21, :lo12:.L.str.54
.LBB0_59:                               // =>This Inner Loop Header: Depth=1
	ldr	x1, [x23]
	ldur	w2, [x23, #-8]
	mov	x0, x21
	bl	printf
	subs	x22, x22, #1
	add	x23, x23, #16
	b.ne	.LBB0_59
.LBB0_60:
	mov	w0, #10                         // =0xa
	bl	putchar
	ldr	w0, [sp, #160]
	sub	x1, x29, #208
	mov	w2, #1                          // =0x1
	bl	read
	mov	x1, sp
	mov	w0, w19
	mov	w2, #8                          // =0x8
	mov	w3, wzr
	mov	x23, sp
	bl	epoll_wait
	mov	w21, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.30
	add	x1, x1, :lo12:.L.str.30
	mov	w2, w21
	bl	printf
	cmp	w21, #1
	b.lt	.LBB0_63
// %bb.61:
	mov	w22, w21
	add	x23, x23, #8
	adrp	x21, .L.str.54
	add	x21, x21, :lo12:.L.str.54
.LBB0_62:                               // =>This Inner Loop Header: Depth=1
	ldr	x1, [x23]
	ldur	w2, [x23, #-8]
	mov	x0, x21
	bl	printf
	subs	x22, x22, #1
	add	x23, x23, #16
	b.ne	.LBB0_62
.LBB0_63:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x8, .LCPI0_2
	ldur	w2, [x29, #-64]
	mov	x3, sp
	ldr	q0, [x8, :lo12:.LCPI0_2]
	mov	w0, w19
	mov	w1, #3                          // =0x3
	str	q0, [sp]
	bl	epoll_ctl
	mov	x1, sp
	mov	w0, w19
	mov	w2, #8                          // =0x8
	mov	w3, wzr
	mov	x23, sp
	bl	epoll_wait
	mov	w21, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.31
	add	x1, x1, :lo12:.L.str.31
	mov	w2, w21
	bl	printf
	cmp	w21, #1
	b.lt	.LBB0_66
// %bb.64:
	mov	w22, w21
	add	x23, x23, #8
	adrp	x21, .L.str.54
	add	x21, x21, :lo12:.L.str.54
.LBB0_65:                               // =>This Inner Loop Header: Depth=1
	ldr	x1, [x23]
	ldur	w2, [x23, #-8]
	mov	x0, x21
	bl	printf
	subs	x22, x22, #1
	add	x23, x23, #16
	b.ne	.LBB0_65
.LBB0_66:
	mov	w0, #10                         // =0xa
	bl	putchar
	mov	x1, sp
	mov	w0, w19
	mov	w2, #8                          // =0x8
	mov	w3, wzr
	mov	x23, sp
	bl	epoll_wait
	mov	w21, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.32
	add	x1, x1, :lo12:.L.str.32
	mov	w2, w21
	bl	printf
	cmp	w21, #1
	b.lt	.LBB0_69
// %bb.67:
	mov	w22, w21
	add	x23, x23, #8
	adrp	x21, .L.str.54
	add	x21, x21, :lo12:.L.str.54
.LBB0_68:                               // =>This Inner Loop Header: Depth=1
	ldr	x1, [x23]
	ldur	w2, [x23, #-8]
	mov	x0, x21
	bl	printf
	subs	x22, x22, #1
	add	x23, x23, #16
	b.ne	.LBB0_68
.LBB0_69:
	mov	w0, #10                         // =0xa
	bl	putchar
	ldur	w0, [x29, #-60]
	adrp	x1, .L.str.33
	add	x1, x1, :lo12:.L.str.33
	mov	w2, #1                          // =0x1
	bl	write
	mov	x1, sp
	mov	w0, w19
	mov	w2, #8                          // =0x8
	mov	w3, wzr
	mov	x23, sp
	bl	epoll_wait
	mov	w21, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.34
	add	x1, x1, :lo12:.L.str.34
	mov	w2, w21
	bl	printf
	cmp	w21, #1
	b.lt	.LBB0_72
// %bb.70:
	mov	w22, w21
	add	x23, x23, #8
	adrp	x21, .L.str.54
	add	x21, x21, :lo12:.L.str.54
.LBB0_71:                               // =>This Inner Loop Header: Depth=1
	ldr	x1, [x23]
	ldur	w2, [x23, #-8]
	mov	x0, x21
	bl	printf
	subs	x22, x22, #1
	add	x23, x23, #16
	b.ne	.LBB0_71
.LBB0_72:
	mov	w0, #10                         // =0xa
	bl	putchar
	mov	x1, sp
	mov	w0, w19
	mov	w2, #8                          // =0x8
	mov	w3, wzr
	mov	x23, sp
	bl	epoll_wait
	mov	w21, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.35
	add	x1, x1, :lo12:.L.str.35
	mov	w2, w21
	bl	printf
	cmp	w21, #1
	b.lt	.LBB0_75
// %bb.73:
	mov	w22, w21
	add	x23, x23, #8
	adrp	x21, .L.str.54
	add	x21, x21, :lo12:.L.str.54
.LBB0_74:                               // =>This Inner Loop Header: Depth=1
	ldr	x1, [x23]
	ldur	w2, [x23, #-8]
	mov	x0, x21
	bl	printf
	subs	x22, x22, #1
	add	x23, x23, #16
	b.ne	.LBB0_74
.LBB0_75:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x8, .LCPI0_3
	ldur	w2, [x29, #-64]
	mov	x3, sp
	ldr	q0, [x8, :lo12:.LCPI0_3]
	mov	w0, w19
	mov	w1, #3                          // =0x3
	str	q0, [sp]
	bl	epoll_ctl
	mov	x1, sp
	mov	w0, w19
	mov	w2, #8                          // =0x8
	mov	w3, wzr
	mov	x23, sp
	bl	epoll_wait
	mov	w21, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.36
	add	x1, x1, :lo12:.L.str.36
	mov	w2, w21
	bl	printf
	cmp	w21, #1
	b.lt	.LBB0_78
// %bb.76:
	mov	w22, w21
	add	x23, x23, #8
	adrp	x21, .L.str.54
	add	x21, x21, :lo12:.L.str.54
.LBB0_77:                               // =>This Inner Loop Header: Depth=1
	ldr	x1, [x23]
	ldur	w2, [x23, #-8]
	mov	x0, x21
	bl	printf
	subs	x22, x22, #1
	add	x23, x23, #16
	b.ne	.LBB0_77
.LBB0_78:
	mov	w0, #10                         // =0xa
	bl	putchar
	mov	x1, sp
	mov	w0, w19
	mov	w2, #8                          // =0x8
	mov	w3, wzr
	mov	x23, sp
	bl	epoll_wait
	mov	w21, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.37
	add	x1, x1, :lo12:.L.str.37
	mov	w2, w21
	bl	printf
	cmp	w21, #1
	b.lt	.LBB0_81
// %bb.79:
	mov	w22, w21
	add	x23, x23, #8
	adrp	x21, .L.str.54
	add	x21, x21, :lo12:.L.str.54
.LBB0_80:                               // =>This Inner Loop Header: Depth=1
	ldr	x1, [x23]
	ldur	w2, [x23, #-8]
	mov	x0, x21
	bl	printf
	subs	x22, x22, #1
	add	x23, x23, #16
	b.ne	.LBB0_80
.LBB0_81:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x8, .LCPI0_4
	ldur	w2, [x29, #-64]
	mov	x3, sp
	ldr	q0, [x8, :lo12:.LCPI0_4]
	mov	w0, w19
	mov	w1, #3                          // =0x3
	str	q0, [sp]
	bl	epoll_ctl
	mov	x1, sp
	mov	w0, w19
	mov	w2, #8                          // =0x8
	mov	w3, wzr
	mov	x23, sp
	bl	epoll_wait
	mov	w21, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.38
	add	x1, x1, :lo12:.L.str.38
	mov	w2, w21
	bl	printf
	cmp	w21, #1
	b.lt	.LBB0_84
// %bb.82:
	mov	w22, w21
	add	x23, x23, #8
	adrp	x21, .L.str.54
	add	x21, x21, :lo12:.L.str.54
.LBB0_83:                               // =>This Inner Loop Header: Depth=1
	ldr	x1, [x23]
	ldur	w2, [x23, #-8]
	mov	x0, x21
	bl	printf
	subs	x22, x22, #1
	add	x23, x23, #16
	b.ne	.LBB0_83
.LBB0_84:
	mov	w0, #10                         // =0xa
	bl	putchar
	ldur	w2, [x29, #-64]
	mov	w0, w19
	mov	w1, #2                          // =0x2
	mov	x3, xzr
	bl	epoll_ctl
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x21, w0
	tbnz	w0, #31, .LBB0_86
// %bb.85:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_87
.LBB0_86:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_87:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.39
	add	x1, x1, :lo12:.L.str.39
	mov	x2, x21
	bl	printf
	adrp	x8, .LCPI0_5
	ldr	w2, [sp, #164]
	mov	x3, sp
	ldr	q0, [x8, :lo12:.LCPI0_5]
	mov	w0, w19
	mov	w1, #1                          // =0x1
	str	q0, [sp]
	bl	epoll_ctl
	mov	x1, sp
	mov	w0, w19
	mov	w2, #8                          // =0x8
	mov	w3, wzr
	mov	x23, sp
	bl	epoll_wait
	mov	w21, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.40
	add	x1, x1, :lo12:.L.str.40
	mov	w2, w21
	bl	printf
	cmp	w21, #1
	b.lt	.LBB0_90
// %bb.88:
	mov	w22, w21
	add	x23, x23, #8
	adrp	x21, .L.str.54
	add	x21, x21, :lo12:.L.str.54
.LBB0_89:                               // =>This Inner Loop Header: Depth=1
	ldr	x1, [x23]
	ldur	w2, [x23, #-8]
	mov	x0, x21
	bl	printf
	subs	x22, x22, #1
	add	x23, x23, #16
	b.ne	.LBB0_89
.LBB0_90:
	mov	w0, #10                         // =0xa
	bl	putchar
	ldr	w0, [sp, #164]
	mov	w1, #4                          // =0x4
	mov	w2, #2048                       // =0x800
	bl	fcntl
	mov	w22, #1                         // =0x1
	adrp	x21, _ZZL5pollsvE5block
	add	x21, x21, :lo12:_ZZL5pollsvE5block
.LBB0_91:                               // =>This Inner Loop Header: Depth=1
	ldr	w0, [sp, #164]
	mov	x1, x21
	mov	w2, #4096                       // =0x1000
	bl	write
	cmp	x0, #0
	sub	w22, w22, #1
	b.gt	.LBB0_91
// %bb.92:
	neg	w1, w22
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	bl	printf
	ldr	w2, [sp, #160]
	mov	x3, sp
	mov	w0, w19
	mov	w1, #2                          // =0x2
	stp	xzr, xzr, [sp]
	bl	epoll_ctl
	mov	x1, sp
	mov	w0, w19
	mov	w2, #8                          // =0x8
	mov	w3, wzr
	mov	x24, sp
	bl	epoll_wait
	mov	w21, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.42
	add	x1, x1, :lo12:.L.str.42
	mov	w2, w21
	bl	printf
	cmp	w21, #1
	b.lt	.LBB0_95
// %bb.93:
	mov	w23, w21
	add	x24, x24, #8
	adrp	x21, .L.str.54
	add	x21, x21, :lo12:.L.str.54
.LBB0_94:                               // =>This Inner Loop Header: Depth=1
	ldr	x1, [x24]
	ldur	w2, [x24, #-8]
	mov	x0, x21
	bl	printf
	subs	x23, x23, #1
	add	x24, x24, #16
	b.ne	.LBB0_94
.LBB0_95:
	mov	w0, #10                         // =0xa
	bl	putchar
	cbz	w22, .LBB0_98
// %bb.96:
	adrp	x21, _ZZL5pollsvE5block
	add	x21, x21, :lo12:_ZZL5pollsvE5block
.LBB0_97:                               // =>This Inner Loop Header: Depth=1
	ldr	w0, [sp, #160]
	mov	x1, x21
	mov	w2, #4096                       // =0x1000
	bl	read
	adds	w22, w22, #1
	b.lo	.LBB0_97
.LBB0_98:
	mov	x1, sp
	mov	w0, w19
	mov	w2, #8                          // =0x8
	mov	w3, wzr
	mov	x23, sp
	bl	epoll_wait
	mov	w21, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.43
	add	x1, x1, :lo12:.L.str.43
	mov	w2, w21
	bl	printf
	cmp	w21, #1
	b.lt	.LBB0_101
// %bb.99:
	mov	w22, w21
	add	x23, x23, #8
	adrp	x21, .L.str.54
	add	x21, x21, :lo12:.L.str.54
.LBB0_100:                              // =>This Inner Loop Header: Depth=1
	ldr	x1, [x23]
	ldur	w2, [x23, #-8]
	mov	x0, x21
	bl	printf
	subs	x22, x22, #1
	add	x23, x23, #16
	b.ne	.LBB0_100
.LBB0_101:
	mov	w0, #10                         // =0xa
	bl	putchar
	ldr	w0, [sp, #160]
	bl	close
	mov	x1, sp
	mov	w0, w19
	mov	w2, #8                          // =0x8
	mov	w3, wzr
	mov	x23, sp
	bl	epoll_wait
	mov	w21, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.44
	add	x1, x1, :lo12:.L.str.44
	mov	w2, w21
	bl	printf
	cmp	w21, #1
	b.lt	.LBB0_104
// %bb.102:
	mov	w22, w21
	add	x23, x23, #8
	adrp	x21, .L.str.54
	add	x21, x21, :lo12:.L.str.54
.LBB0_103:                              // =>This Inner Loop Header: Depth=1
	ldr	x1, [x23]
	ldur	w2, [x23, #-8]
	mov	x0, x21
	bl	printf
	subs	x22, x22, #1
	add	x23, x23, #16
	b.ne	.LBB0_103
.LBB0_104:
	mov	w0, #10                         // =0xa
	bl	putchar
	ldr	w0, [sp, #164]
	bl	close
	mov	x1, sp
	mov	w0, w19
	mov	w2, #8                          // =0x8
	mov	w3, wzr
	mov	x23, sp
	bl	epoll_wait
	mov	w21, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.45
	add	x1, x1, :lo12:.L.str.45
	mov	w2, w21
	bl	printf
	cmp	w21, #1
	b.lt	.LBB0_107
// %bb.105:
	mov	w22, w21
	add	x23, x23, #8
	adrp	x21, .L.str.54
	add	x21, x21, :lo12:.L.str.54
.LBB0_106:                              // =>This Inner Loop Header: Depth=1
	ldr	x1, [x23]
	ldur	w2, [x23, #-8]
	mov	x0, x21
	bl	printf
	subs	x22, x22, #1
	add	x23, x23, #16
	b.ne	.LBB0_106
.LBB0_107:
	mov	w0, #10                         // =0xa
	bl	putchar
	mov	w0, #1                          // =0x1
	bl	epoll_create
	adrp	x8, .LCPI0_6
	ldur	w2, [x29, #-64]
	mov	w21, w0
	ldr	q0, [x8, :lo12:.LCPI0_6]
	mov	x3, sp
	mov	w0, w19
	mov	w1, #1                          // =0x1
	str	q0, [sp]
	bl	epoll_ctl
	adrp	x8, .LCPI0_7
	mov	x3, sp
	mov	w0, w21
	ldr	q0, [x8, :lo12:.LCPI0_7]
	mov	w1, #1                          // =0x1
	mov	w2, w19
	str	q0, [sp]
	bl	epoll_ctl
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x22, w0
	tbnz	w0, #31, .LBB0_109
// %bb.108:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_110
.LBB0_109:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_110:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.46
	add	x1, x1, :lo12:.L.str.46
	mov	x2, x22
	bl	printf
	adrp	x8, .LCPI0_8
	mov	x3, sp
	mov	w0, w19
	ldr	q0, [x8, :lo12:.LCPI0_8]
	mov	w1, #1                          // =0x1
	mov	w2, w21
	str	q0, [sp]
	bl	epoll_ctl
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x22, w0
	tbnz	w0, #31, .LBB0_112
// %bb.111:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_113
.LBB0_112:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_113:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.47
	add	x1, x1, :lo12:.L.str.47
	mov	x2, x22
	bl	printf
	mov	x1, sp
	mov	w0, w21
	mov	w2, #8                          // =0x8
	mov	w3, wzr
	mov	x24, sp
	bl	epoll_wait
	mov	w22, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.48
	add	x1, x1, :lo12:.L.str.48
	mov	w2, w22
	bl	printf
	cmp	w22, #1
	b.lt	.LBB0_116
// %bb.114:
	mov	w23, w22
	add	x24, x24, #8
	adrp	x22, .L.str.54
	add	x22, x22, :lo12:.L.str.54
.LBB0_115:                              // =>This Inner Loop Header: Depth=1
	ldr	x1, [x24]
	ldur	w2, [x24, #-8]
	mov	x0, x22
	bl	printf
	subs	x23, x23, #1
	add	x24, x24, #16
	b.ne	.LBB0_115
.LBB0_116:
	mov	w0, #10                         // =0xa
	bl	putchar
	ldur	w0, [x29, #-64]
	bl	dup
	ldur	w8, [x29, #-64]
	mov	w22, w0
	mov	w0, w8
	bl	close
	mov	x1, sp
	mov	w0, w19
	mov	w2, #8                          // =0x8
	mov	w3, wzr
	mov	x25, sp
	bl	epoll_wait
	mov	w23, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.49
	add	x1, x1, :lo12:.L.str.49
	mov	w2, w23
	bl	printf
	cmp	w23, #1
	b.lt	.LBB0_119
// %bb.117:
	mov	w24, w23
	add	x25, x25, #8
	adrp	x23, .L.str.54
	add	x23, x23, :lo12:.L.str.54
.LBB0_118:                              // =>This Inner Loop Header: Depth=1
	ldr	x1, [x25]
	ldur	w2, [x25, #-8]
	mov	x0, x23
	bl	printf
	subs	x24, x24, #1
	add	x25, x25, #16
	b.ne	.LBB0_118
.LBB0_119:
	mov	w0, #10                         // =0xa
	bl	putchar
	mov	w0, w22
	bl	close
	mov	x1, sp
	mov	w0, w19
	mov	w2, #8                          // =0x8
	mov	w3, wzr
	mov	x24, sp
	bl	epoll_wait
	mov	w22, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.50
	add	x1, x1, :lo12:.L.str.50
	mov	w2, w22
	bl	printf
	cmp	w22, #1
	b.lt	.LBB0_122
// %bb.120:
	mov	w23, w22
	add	x24, x24, #8
	adrp	x22, .L.str.54
	add	x22, x22, :lo12:.L.str.54
.LBB0_121:                              // =>This Inner Loop Header: Depth=1
	ldr	x1, [x24]
	ldur	w2, [x24, #-8]
	mov	x0, x22
	bl	printf
	subs	x23, x23, #1
	add	x24, x24, #16
	b.ne	.LBB0_121
.LBB0_122:
	mov	w0, #10                         // =0xa
	bl	putchar
	mov	w0, w19
	mov	x1, xzr
	mov	w2, wzr
	mov	w3, wzr
	bl	epoll_wait
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x22, w0
	tbnz	w0, #31, .LBB0_124
// %bb.123:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_125
.LBB0_124:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_125:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.51
	add	x1, x1, :lo12:.L.str.51
	mov	x2, x22
	bl	printf
	mov	w0, #-1                         // =0xffffffff
	bl	epoll_create
	mov	w22, w0
	tbnz	w0, #31, .LBB0_127
// %bb.126:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_128
.LBB0_127:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_128:
	sxtw	x2, w22
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.52
	add	x1, x1, :lo12:.L.str.52
	bl	printf
	mov	w0, w21
	bl	close
	mov	w0, w19
	bl	close
	ldur	w0, [x29, #-60]
	bl	close
	mov	w0, w20
	bl	close
	mov	w0, wzr
	bl	epoll_create1
	mov	w19, w0
	add	x3, sp, #160
	mov	w0, #1                          // =0x1
	mov	w1, #2049                       // =0x801
	mov	w2, wzr
	bl	socketpair
	adrp	x8, .LCPI0_9
	ldr	w2, [sp, #160]
	mov	x3, sp
	ldr	q0, [x8, :lo12:.LCPI0_9]
	mov	w0, w19
	mov	w1, #1                          // =0x1
	str	q0, [sp]
	bl	epoll_ctl
	mov	x1, sp
	mov	w0, w19
	mov	w2, #8                          // =0x8
	mov	w3, wzr
	mov	x22, sp
	bl	epoll_wait
	mov	w20, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.55
	add	x1, x1, :lo12:.L.str.55
	mov	w2, w20
	bl	printf
	cmp	w20, #1
	b.lt	.LBB0_131
// %bb.129:
	mov	w21, w20
	add	x22, x22, #8
	adrp	x20, .L.str.54
	add	x20, x20, :lo12:.L.str.54
.LBB0_130:                              // =>This Inner Loop Header: Depth=1
	ldr	x1, [x22]
	ldur	w2, [x22, #-8]
	mov	x0, x20
	bl	printf
	subs	x21, x21, #1
	add	x22, x22, #16
	b.ne	.LBB0_130
.LBB0_131:
	mov	w0, #10                         // =0xa
	bl	putchar
	ldr	w0, [sp, #164]
	adrp	x1, .L.str.56
	add	x1, x1, :lo12:.L.str.56
	mov	w2, #5                          // =0x5
	bl	write
	mov	x1, sp
	mov	w0, w19
	mov	w2, #8                          // =0x8
	mov	w3, wzr
	mov	x22, sp
	bl	epoll_wait
	mov	w20, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.57
	add	x1, x1, :lo12:.L.str.57
	mov	w2, w20
	bl	printf
	cmp	w20, #1
	b.lt	.LBB0_134
// %bb.132:
	mov	w21, w20
	add	x22, x22, #8
	adrp	x20, .L.str.54
	add	x20, x20, :lo12:.L.str.54
.LBB0_133:                              // =>This Inner Loop Header: Depth=1
	ldr	x1, [x22]
	ldur	w2, [x22, #-8]
	mov	x0, x20
	bl	printf
	subs	x21, x21, #1
	add	x22, x22, #16
	b.ne	.LBB0_133
.LBB0_134:
	mov	w0, #10                         // =0xa
	bl	putchar
	ldr	w0, [sp, #164]
	mov	w1, #1                          // =0x1
	bl	shutdown
	mov	x1, sp
	mov	w0, w19
	mov	w2, #8                          // =0x8
	mov	w3, wzr
	mov	x22, sp
	bl	epoll_wait
	mov	w20, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.58
	add	x1, x1, :lo12:.L.str.58
	mov	w2, w20
	bl	printf
	cmp	w20, #1
	b.lt	.LBB0_137
// %bb.135:
	mov	w21, w20
	add	x22, x22, #8
	adrp	x20, .L.str.54
	add	x20, x20, :lo12:.L.str.54
.LBB0_136:                              // =>This Inner Loop Header: Depth=1
	ldr	x1, [x22]
	ldur	w2, [x22, #-8]
	mov	x0, x20
	bl	printf
	subs	x21, x21, #1
	add	x22, x22, #16
	b.ne	.LBB0_136
.LBB0_137:
	mov	w0, #10                         // =0xa
	bl	putchar
	ldr	w0, [sp, #164]
	bl	close
	mov	x1, sp
	mov	w0, w19
	mov	w2, #8                          // =0x8
	mov	w3, wzr
	mov	x22, sp
	bl	epoll_wait
	mov	w20, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.19
	add	x1, x1, :lo12:.L.str.19
	mov	w2, w20
	bl	printf
	cmp	w20, #1
	b.lt	.LBB0_140
// %bb.138:
	mov	w21, w20
	add	x22, x22, #8
	adrp	x20, .L.str.54
	add	x20, x20, :lo12:.L.str.54
.LBB0_139:                              // =>This Inner Loop Header: Depth=1
	ldr	x1, [x22]
	ldur	w2, [x22, #-8]
	mov	x0, x20
	bl	printf
	subs	x21, x21, #1
	add	x22, x22, #16
	b.ne	.LBB0_139
.LBB0_140:
	mov	w0, #10                         // =0xa
	bl	putchar
	ldr	w0, [sp, #160]
	bl	close
	mov	w0, w19
	bl	close
	mov	w0, #1                          // =0x1
	mov	w1, #2048                       // =0x800
	bl	timerfd_create
	mov	w19, w0
	mov	w0, wzr
	bl	epoll_create1
	mov	w20, w0
	sub	x1, x29, #72
	mov	w0, w19
	mov	w2, #8                          // =0x8
	stp	xzr, xzr, [sp, #160]
	str	xzr, [sp, #176]
	stur	xzr, [x29, #-72]
	bl	read
	mov	x21, x0
	tbnz	x0, #63, .LBB0_142
// %bb.141:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_143
.LBB0_142:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_143:
	mov	w23, #11520                     // =0x2d00
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.59
	add	x1, x1, :lo12:.L.str.59
	mov	x2, x21
	movk	w23, #305, lsl #16
	bl	printf
	mov	w8, #50048                      // =0xc380
	add	x2, sp, #160
	mov	w0, w19
	movk	w8, #457, lsl #16
	mov	w1, wzr
	mov	x3, xzr
	str	x8, [sp, #184]
	add	x22, sp, #160
	str	x23, [sp, #168]
	bl	timerfd_settime
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x21, w0
	tbnz	w0, #31, .LBB0_145
// %bb.144:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_146
.LBB0_145:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_146:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.60
	add	x1, x1, :lo12:.L.str.60
	mov	x2, x21
	bl	printf
	sub	x1, x29, #64
	mov	w0, w19
	bl	timerfd_gettime
	ldur	x8, [x29, #-40]
	ldur	x2, [x29, #-56]
	adrp	x0, .L.str.61
	add	x0, x0, :lo12:.L.str.61
	cmp	x8, #0
	cset	w1, gt
	bl	printf
	adrp	x8, .LCPI0_10
	mov	x3, sp
	mov	w0, w20
	ldr	q0, [x8, :lo12:.LCPI0_10]
	mov	w1, #1                          // =0x1
	mov	w2, w19
	str	q0, [sp]
	bl	epoll_ctl
	mov	x1, sp
	mov	w0, w20
	mov	w2, #8                          // =0x8
	mov	w3, wzr
	mov	x25, sp
	bl	epoll_wait
	mov	w21, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.62
	add	x1, x1, :lo12:.L.str.62
	mov	w2, w21
	bl	printf
	cmp	w21, #1
	b.lt	.LBB0_149
// %bb.147:
	mov	w24, w21
	add	x25, x25, #8
	adrp	x21, .L.str.54
	add	x21, x21, :lo12:.L.str.54
.LBB0_148:                              // =>This Inner Loop Header: Depth=1
	ldr	x1, [x25]
	ldur	w2, [x25, #-8]
	mov	x0, x21
	bl	printf
	subs	x24, x24, #1
	add	x25, x25, #16
	b.ne	.LBB0_148
.LBB0_149:
	mov	w0, #10                         // =0xa
	bl	putchar
	mov	x1, sp
	mov	w0, w20
	mov	w2, #8                          // =0x8
	mov	w3, #-1                         // =0xffffffff
	mov	x25, sp
	bl	epoll_wait
	mov	w21, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.63
	add	x1, x1, :lo12:.L.str.63
	mov	w2, w21
	bl	printf
	cmp	w21, #1
	b.lt	.LBB0_152
// %bb.150:
	mov	w24, w21
	add	x25, x25, #8
	adrp	x21, .L.str.54
	add	x21, x21, :lo12:.L.str.54
.LBB0_151:                              // =>This Inner Loop Header: Depth=1
	ldr	x1, [x25]
	ldur	w2, [x25, #-8]
	mov	x0, x21
	bl	printf
	subs	x24, x24, #1
	add	x25, x25, #16
	b.ne	.LBB0_151
.LBB0_152:
	mov	w0, #10                         // =0xa
	bl	putchar
	sub	x1, x29, #72
	mov	w0, w19
	mov	w2, #8                          // =0x8
	bl	read
	mov	x1, x0
	adrp	x0, .L.str.64
	add	x0, x0, :lo12:.L.str.64
	bl	printf
	ldur	x8, [x29, #-72]
	adrp	x0, .L.str.65
	add	x0, x0, :lo12:.L.str.65
	cmp	x8, #0
	cset	w1, ne
	bl	printf
	mov	w0, #4464                       // =0x1170
	movk	w0, #1, lsl #16
	bl	usleep
	sub	x1, x29, #72
	mov	w0, w19
	mov	w2, #8                          // =0x8
	bl	read
	ldur	x8, [x29, #-72]
	adrp	x0, .L.str.66
	add	x0, x0, :lo12:.L.str.66
	cmp	x8, #2
	cset	w1, hi
	bl	printf
	movi	v0.2d, #0000000000000000
	add	x2, sp, #160
	sub	x3, x29, #64
	mov	w0, w19
	mov	w1, wzr
	stp	q0, q0, [sp, #160]
	bl	timerfd_settime
	ldur	x1, [x29, #-56]
	adrp	x0, .L.str.67
	add	x0, x0, :lo12:.L.str.67
	bl	printf
	mov	x1, sp
	mov	w0, w20
	mov	w2, #8                          // =0x8
	mov	w3, #30                         // =0x1e
	mov	x25, sp
	bl	epoll_wait
	mov	w21, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.68
	add	x1, x1, :lo12:.L.str.68
	mov	w2, w21
	bl	printf
	cmp	w21, #1
	b.lt	.LBB0_155
// %bb.153:
	mov	w24, w21
	add	x25, x25, #8
	adrp	x21, .L.str.54
	add	x21, x21, :lo12:.L.str.54
.LBB0_154:                              // =>This Inner Loop Header: Depth=1
	ldr	x1, [x25]
	ldur	w2, [x25, #-8]
	mov	x0, x21
	bl	printf
	subs	x24, x24, #1
	add	x25, x25, #16
	b.ne	.LBB0_154
.LBB0_155:
	mov	w0, #10                         // =0xa
	bl	putchar
	mov	w0, w19
	mov	w1, #4                          // =0x4
	mov	w2, wzr
	bl	fcntl
	mov	x1, sp
	mov	w0, #1                          // =0x1
	bl	clock_gettime
	ldr	q0, [sp]
	mov	w9, #40192                      // =0x9d00
	movk	w9, #14953, lsl #16
	stur	q0, [x22, #16]
	ldr	x8, [sp, #184]
	add	x10, x8, x23
	cmp	x8, x9
	str	x10, [sp, #184]
	b.lt	.LBB0_157
// %bb.156:
	ldr	x9, [sp, #176]
	mov	x10, #-40192                    // =0xffffffffffff6300
	movk	x10, #50582, lsl #16
	add	x9, x9, #1
	add	x8, x8, x10
	stp	x9, x8, [sp, #176]
.LBB0_157:
	add	x2, sp, #160
	mov	w0, w19
	mov	w1, #1                          // =0x1
	mov	x3, xzr
	bl	timerfd_settime
	sub	x1, x29, #72
	mov	w0, w19
	mov	w2, #8                          // =0x8
	stur	xzr, [x29, #-72]
	bl	read
	mov	x1, x0
	adrp	x0, .L.str.69
	add	x0, x0, :lo12:.L.str.69
	bl	printf
	ldur	x1, [x29, #-72]
	adrp	x0, .L.str.70
	add	x0, x0, :lo12:.L.str.70
	bl	printf
	mov	w0, wzr
	mov	w1, wzr
	bl	timerfd_create
	mov	w21, w0
	mov	x1, sp
	mov	w0, wzr
	bl	clock_gettime
	ldr	q0, [sp]
	add	x2, sp, #160
	mov	w0, w21
	mov	w1, #1                          // =0x1
	mov	x3, xzr
	stur	q0, [x22, #16]
	bl	timerfd_settime
	sub	x1, x29, #72
	mov	w0, w21
	mov	w2, #8                          // =0x8
	bl	read
	mov	x1, x0
	adrp	x0, .L.str.71
	add	x0, x0, :lo12:.L.str.71
	bl	printf
	mov	w0, #3                          // =0x3
	mov	w1, wzr
	bl	timerfd_create
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x22, w0
	tbnz	w0, #31, .LBB0_159
// %bb.158:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_160
.LBB0_159:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_160:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.72
	add	x1, x1, :lo12:.L.str.72
	mov	x2, x22
	bl	printf
	mov	w8, #51712                      // =0xca00
	add	x2, sp, #160
	mov	w0, w21
	movk	w8, #15258, lsl #16
	mov	w1, wzr
	mov	x3, xzr
	str	x8, [sp, #184]
	bl	timerfd_settime
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x22, w0
	tbnz	w0, #31, .LBB0_162
// %bb.161:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_163
.LBB0_162:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_163:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.73
	add	x1, x1, :lo12:.L.str.73
	mov	x2, x22
	bl	printf
	sub	x1, x29, #64
	mov	w0, w20
	bl	timerfd_gettime
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x22, w0
	tbnz	w0, #31, .LBB0_165
// %bb.164:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_166
.LBB0_165:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_166:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.74
	add	x1, x1, :lo12:.L.str.74
	mov	x2, x22
	bl	printf
	sub	x1, x29, #72
	mov	w0, w21
	mov	w2, #8                          // =0x8
	bl	write
	mov	x22, x0
	tbnz	x0, #63, .LBB0_168
// %bb.167:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_169
.LBB0_168:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_169:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.75
	add	x1, x1, :lo12:.L.str.75
	mov	x2, x22
	bl	printf
	adrp	x8, .L__const._ZL5timesv.most
	add	x8, x8, :lo12:.L__const._ZL5timesv.most
	sub	x1, x29, #144
	ldr	q0, [x8]
	sub	x3, x29, #208
	mov	w0, w20
	mov	w2, #1                          // =0x1
	mov	x4, xzr
	stur	q0, [x29, #-208]
	bl	epoll_pwait2
	mov	w22, w0
	tbnz	w0, #31, .LBB0_171
// %bb.170:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_172
.LBB0_171:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_172:
	sxtw	x2, w22
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.76
	add	x1, x1, :lo12:.L.str.76
	bl	printf
	mov	w0, w21
	bl	close
	mov	w0, w19
	bl	close
	mov	w0, w20
	bl	close
	mov	w0, wzr
	mov	w1, wzr
	bl	eventfd
	adrp	x22, _ZL4wake
	str	w0, [x22, :lo12:_ZL4wake]
	mov	w0, wzr
	bl	epoll_create1
	adrp	x8, .LCPI0_11
	ldr	w2, [x22, :lo12:_ZL4wake]
	mov	x3, sp
	ldr	q0, [x8, :lo12:.LCPI0_11]
	mov	w1, #1                          // =0x1
	mov	w20, w0
	str	q0, [sp]
	bl	epoll_ctl
	adrp	x2, _ZL5otherPv
	add	x2, x2, :lo12:_ZL5otherPv
	sub	x0, x29, #64
	mov	x1, xzr
	mov	x3, xzr
	bl	pthread_create
	mov	x1, sp
	mov	w0, w20
	mov	w2, #8                          // =0x8
	mov	w3, #-1                         // =0xffffffff
	mov	x23, sp
	bl	epoll_wait
	mov	w19, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.77
	add	x1, x1, :lo12:.L.str.77
	mov	w2, w19
	bl	printf
	cmp	w19, #1
	b.lt	.LBB0_175
// %bb.173:
	mov	w21, w19
	add	x23, x23, #8
	adrp	x19, .L.str.54
	add	x19, x19, :lo12:.L.str.54
.LBB0_174:                              // =>This Inner Loop Header: Depth=1
	ldr	x1, [x23]
	ldur	w2, [x23, #-8]
	mov	x0, x19
	bl	printf
	subs	x21, x21, #1
	add	x23, x23, #16
	b.ne	.LBB0_174
.LBB0_175:
	mov	w0, #10                         // =0xa
	bl	putchar
	ldur	x0, [x29, #-64]
	mov	x1, xzr
	bl	pthread_join
	ldr	w0, [x22, :lo12:_ZL4wake]
	sub	x1, x29, #208
	bl	eventfd_read
	adrp	x8, stdout
	ldr	x0, [x8, :lo12:stdout]
	bl	fflush
	bl	fork
	cbz	w0, .LBB0_234
// %bb.176:
	mov	x1, sp
	mov	w0, w20
	mov	w2, #8                          // =0x8
	mov	w3, #-1                         // =0xffffffff
	mov	x23, sp
	bl	epoll_wait
	mov	w19, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.78
	add	x1, x1, :lo12:.L.str.78
	mov	w2, w19
	bl	printf
	cmp	w19, #1
	b.lt	.LBB0_179
// %bb.177:
	mov	w21, w19
	add	x23, x23, #8
	adrp	x19, .L.str.54
	add	x19, x19, :lo12:.L.str.54
.LBB0_178:                              // =>This Inner Loop Header: Depth=1
	ldr	x1, [x23]
	ldur	w2, [x23, #-8]
	mov	x0, x19
	bl	printf
	subs	x21, x21, #1
	add	x23, x23, #16
	b.ne	.LBB0_178
.LBB0_179:
	mov	w0, #10                         // =0xa
	bl	putchar
	mov	x0, xzr
	bl	wait
	ldr	w0, [x22, :lo12:_ZL4wake]
	sub	x1, x29, #208
	bl	eventfd_read
	ldur	x1, [x29, #-208]
	adrp	x0, .L.str.79
	add	x0, x0, :lo12:.L.str.79
	bl	printf
	movi	v0.2d, #0000000000000000
	adrp	x8, _ZL7handleri
	add	x8, x8, :lo12:_ZL7handleri
	mov	x1, sp
	mov	w0, #14                         // =0xe
	mov	x2, xzr
	str	x8, [sp]
	stur	q0, [sp, #136]
	stur	q0, [sp, #120]
	stur	q0, [sp, #104]
	stur	q0, [sp, #88]
	stur	q0, [sp, #72]
	stur	q0, [sp, #56]
	stur	q0, [sp, #40]
	stur	q0, [sp, #24]
	stur	q0, [sp, #8]
	bl	sigaction
	mov	w0, #10000                      // =0x2710
	mov	w1, wzr
	bl	ualarm
	add	x1, sp, #160
	mov	w0, w20
	mov	w2, #8                          // =0x8
	mov	w3, #-1                         // =0xffffffff
	add	x23, sp, #160
	bl	epoll_wait
	mov	w19, w0
	adrp	x0, .L.str.53
	add	x0, x0, :lo12:.L.str.53
	adrp	x1, .L.str.80
	add	x1, x1, :lo12:.L.str.80
	mov	w2, w19
	bl	printf
	cmp	w19, #1
	b.lt	.LBB0_182
// %bb.180:
	mov	w21, w19
	add	x23, x23, #8
	adrp	x19, .L.str.54
	add	x19, x19, :lo12:.L.str.54
.LBB0_181:                              // =>This Inner Loop Header: Depth=1
	ldr	x1, [x23]
	ldur	w2, [x23, #-8]
	mov	x0, x19
	bl	printf
	subs	x21, x21, #1
	add	x23, x23, #16
	b.ne	.LBB0_181
.LBB0_182:
	mov	w0, #10                         // =0xa
	bl	putchar
	adrp	x8, _ZL6caught
	ldr	w21, [x8, :lo12:_ZL6caught]
	bl	__errno_location
	mov	x19, x0
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.81
	add	x0, x0, :lo12:.L.str.81
	mov	w1, w21
	bl	printf
	ldr	w0, [x22, :lo12:_ZL4wake]
	bl	close
	mov	w0, w20
	bl	close
	movi	v0.2d, #0000000000000000
	adrp	x0, .L.str.82
	add	x0, x0, :lo12:.L.str.82
	mov	w1, #3                          // =0x3
	stp	q0, q0, [x29, #-64]
	stp	q0, q0, [x29, #-32]
	bl	memfd_create
	mov	w21, w0
	adrp	x0, .L.str.83
	add	x0, x0, :lo12:.L.str.83
	mov	w1, wzr
	bl	memfd_create
	mov	w20, w0
	sub	x0, x29, #72
	bl	pipe
	adrp	x1, .L.str.84
	add	x1, x1, :lo12:.L.str.84
	mov	w0, w21
	mov	w2, #16                         // =0x10
	bl	write
	mov	w8, #4                          // =0x4
	sub	x2, x29, #80
	mov	w0, w20
	mov	w1, w21
	mov	w3, #6                          // =0x6
	stur	x8, [x29, #-80]
	bl	sendfile
	mov	x22, x0
	tbnz	x0, #63, .LBB0_184
// %bb.183:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_185
.LBB0_184:
	ldr	w0, [x19]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_185:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.85
	add	x1, x1, :lo12:.L.str.85
	mov	x2, x22
	bl	printf
	ldur	x22, [x29, #-80]
	mov	w0, w21
	mov	x1, xzr
	mov	w2, #1                          // =0x1
	bl	lseek
	mov	x2, x0
	adrp	x0, .L.str.86
	add	x0, x0, :lo12:.L.str.86
	mov	x1, x22
	bl	printf
	mov	w0, w21
	mov	w1, #12                         // =0xc
	mov	w2, wzr
	bl	lseek
	ldur	w0, [x29, #-68]
	mov	w1, w21
	mov	x2, xzr
	mov	w3, #100                        // =0x64
	bl	sendfile
	mov	x22, x0
	tbnz	x0, #63, .LBB0_187
// %bb.186:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_188
.LBB0_187:
	ldr	w0, [x19]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_188:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.87
	add	x1, x1, :lo12:.L.str.87
	mov	x2, x22
	bl	printf
	mov	w0, w21
	mov	x1, xzr
	mov	w2, #1                          // =0x1
	bl	lseek
	mov	x1, x0
	adrp	x0, .L.str.88
	add	x0, x0, :lo12:.L.str.88
	bl	printf
	ldur	w1, [x29, #-72]
	mov	w0, w20
	mov	x2, xzr
	mov	w3, #4                          // =0x4
	bl	sendfile
	mov	x22, x0
	tbnz	x0, #63, .LBB0_190
// %bb.189:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_191
.LBB0_190:
	ldr	w0, [x19]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_191:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.89
	add	x1, x1, :lo12:.L.str.89
	mov	x2, x22
	bl	printf
	sub	x0, x29, #88
	bl	pipe
	ldur	w0, [x29, #-72]
	ldur	w1, [x29, #-84]
	mov	w2, #100                        // =0x64
	mov	w3, wzr
	bl	tee
	mov	x22, x0
	tbnz	x0, #63, .LBB0_193
// %bb.192:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_194
.LBB0_193:
	ldr	w0, [x19]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_194:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.90
	add	x1, x1, :lo12:.L.str.90
	mov	x2, x22
	bl	printf
	ldur	w0, [x29, #-72]
	mov	w8, #1                          // =0x1
	sub	x3, x29, #96
	mov	x1, xzr
	mov	w2, w20
	mov	w4, #100                        // =0x64
	mov	w5, wzr
	stur	x8, [x29, #-96]
	bl	splice
	mov	x22, x0
	tbnz	x0, #63, .LBB0_196
// %bb.195:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_197
.LBB0_196:
	ldr	w0, [x19]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_197:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.91
	add	x1, x1, :lo12:.L.str.91
	mov	x2, x22
	bl	printf
	mov	w0, w21
	mov	x1, xzr
	mov	w2, w20
	mov	x3, xzr
	mov	w4, #10                         // =0xa
	mov	w5, wzr
	bl	splice
	mov	x22, x0
	tbnz	x0, #63, .LBB0_199
// %bb.198:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_200
.LBB0_199:
	ldr	w0, [x19]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_200:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.92
	add	x1, x1, :lo12:.L.str.92
	mov	x2, x22
	bl	printf
	ldur	w0, [x29, #-88]
	sub	x1, x29, #96
	mov	w2, w20
	mov	x3, xzr
	mov	w4, #10                         // =0xa
	mov	w5, wzr
	bl	splice
	mov	x22, x0
	tbnz	x0, #63, .LBB0_202
// %bb.201:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_203
.LBB0_202:
	ldr	w0, [x19]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_203:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.93
	add	x1, x1, :lo12:.L.str.93
	mov	x2, x22
	bl	printf
	ldur	w0, [x29, #-72]
	mov	x1, xzr
	mov	w2, w20
	mov	x3, xzr
	mov	w4, #10                         // =0xa
	mov	w5, #2                          // =0x2
	bl	splice
	mov	x22, x0
	tbnz	x0, #63, .LBB0_205
// %bb.204:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_206
.LBB0_205:
	ldr	w0, [x19]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_206:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.94
	add	x1, x1, :lo12:.L.str.94
	mov	x2, x22
	bl	printf
	sub	x1, x29, #64
	mov	w0, w20
	mov	w2, #63                         // =0x3f
	mov	x3, xzr
	sub	x23, x29, #64
	bl	pread
	mov	x1, x0
	adrp	x0, .L.str.64
	add	x0, x0, :lo12:.L.str.64
	bl	printf
	adrp	x0, .L.str.95
	add	x0, x0, :lo12:.L.str.95
	sub	x1, x29, #64
	bl	printf
	mov	w8, #6                          // =0x6
	sub	x1, x29, #104
	sub	x3, x29, #112
	mov	w0, w21
	mov	w2, w20
	mov	w4, #3                          // =0x3
	mov	w5, wzr
	stp	x8, xzr, [x29, #-112]
	bl	copy_file_range
	mov	x22, x0
	tbnz	x0, #63, .LBB0_208
// %bb.207:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_209
.LBB0_208:
	ldr	w0, [x19]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_209:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.96
	add	x1, x1, :lo12:.L.str.96
	mov	x2, x22
	bl	printf
	ldp	x2, x1, [x29, #-112]
	adrp	x0, .L.str.97
	add	x0, x0, :lo12:.L.str.97
	bl	printf
	movi	v0.2d, #0000000000000000
	sub	x1, x29, #64
	mov	w0, w20
	mov	w2, #63                         // =0x3f
	mov	x3, xzr
	stp	q0, q0, [x29, #-64]
	stp	q0, q0, [x29, #-32]
	bl	pread
	sub	x0, x29, #64
	bl	puts
	mov	w8, #2                          // =0x2
	ldur	w0, [x29, #-68]
	orr	x9, x23, #0x4
	stp	x23, x8, [x29, #-144]
	mov	w8, #3                          // =0x3
	sub	x1, x29, #144
	mov	w2, #2                          // =0x2
	mov	w3, wzr
	stp	x9, x8, [x29, #-128]
	bl	vmsplice
	mov	x22, x0
	tbnz	x0, #63, .LBB0_211
// %bb.210:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_212
.LBB0_211:
	ldr	w0, [x19]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_212:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.98
	add	x1, x1, :lo12:.L.str.98
	mov	x2, x22
	bl	printf
	movi	v0.2d, #0000000000000000
	ldur	w0, [x29, #-72]
	sub	x1, x29, #208
	mov	w2, #63                         // =0x3f
	stp	q0, q0, [x29, #-208]
	stp	q0, q0, [x29, #-176]
	bl	read
	sub	x0, x29, #208
	bl	puts
	mov	w0, w21
	mov	w1, #1034                       // =0x40a
	bl	fcntl
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x22, w0
	tbnz	w0, #31, .LBB0_214
// %bb.213:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_215
.LBB0_214:
	ldr	w0, [x19]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_215:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.99
	add	x1, x1, :lo12:.L.str.99
	mov	x2, x22
	bl	printf
	mov	w0, w21
	mov	w1, #1033                       // =0x409
	mov	w2, #6                          // =0x6
	bl	fcntl
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x22, w0
	tbnz	w0, #31, .LBB0_217
// %bb.216:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_218
.LBB0_217:
	ldr	w0, [x19]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_218:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.100
	add	x1, x1, :lo12:.L.str.100
	mov	x2, x22
	bl	printf
	mov	w0, w21
	mov	w1, #100                        // =0x64
	bl	ftruncate
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x22, w0
	tbnz	w0, #31, .LBB0_220
// %bb.219:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_221
.LBB0_220:
	ldr	w0, [x19]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_221:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.101
	add	x1, x1, :lo12:.L.str.101
	mov	x2, x22
	bl	printf
	mov	w0, w21
	mov	w1, #1                          // =0x1
	bl	ftruncate
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x22, w0
	tbnz	w0, #31, .LBB0_223
// %bb.222:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_224
.LBB0_223:
	ldr	w0, [x19]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_224:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.102
	add	x1, x1, :lo12:.L.str.102
	mov	x2, x22
	bl	printf
	adrp	x1, .L.str.104
	add	x1, x1, :lo12:.L.str.104
	mov	w0, w21
	mov	w2, #1                          // =0x1
	mov	x3, xzr
	bl	pwrite
	mov	x21, x0
	tbnz	x0, #63, .LBB0_226
// %bb.225:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_227
.LBB0_226:
	ldr	w0, [x19]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_227:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.103
	add	x1, x1, :lo12:.L.str.103
	mov	x2, x21
	bl	printf
	mov	w0, w20
	mov	w1, #1033                       // =0x409
	mov	w2, #8                          // =0x8
	bl	fcntl
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x20, w0
	tbnz	w0, #31, .LBB0_229
// %bb.228:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_230
.LBB0_229:
	ldr	w0, [x19]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_230:
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.105
	add	x1, x1, :lo12:.L.str.105
	mov	x2, x20
	bl	printf
	ldur	w9, [x29, #-88]
	movi	v0.2d, #0000000000000000
	mov	x21, sp
	ldp	w12, w13, [x29, #-72]
	add	w8, w9, #63
	cmp	w9, #0
	add	x22, sp, #160
	csel	w10, w8, w9, lt
	mov	w8, #1                          // =0x1
	mov	x1, sp
	asr	w11, w10, #6
	and	w10, w10, #0xffffffc0
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	sub	w9, w9, w10
	add	w14, w12, #63
	sbfiz	x11, x11, #3, #32
	stp	q0, q0, [sp, #64]
	lsl	x9, x8, x9
	stp	q0, q0, [sp, #96]
	cmp	w12, #0
	add	x2, sp, #160
	ldr	x10, [x21, x11]
	csel	w14, w14, w12, lt
	cmp	w13, #0
	stp	q0, q0, [sp, #160]
	mov	w0, #64                         // =0x40
	mov	x3, xzr
	orr	x9, x9, x10
	add	w10, w13, #63
	str	x9, [x21, x11]
	and	w11, w14, #0xffffffc0
	csel	w10, w10, w13, lt
	asr	w9, w14, #6
	sub	w11, w12, w11
	asr	w12, w10, #6
	and	w10, w10, #0xffffffc0
	sbfiz	x9, x9, #3, #32
	stp	q0, q0, [sp, #192]
	sub	w10, w13, w10
	sbfiz	x12, x12, #3, #32
	stp	q0, q0, [sp, #224]
	lsl	x11, x8, x11
	stp	q0, q0, [sp, #256]
	ldr	x14, [x21, x9]
	lsl	x8, x8, x10
	ldr	x10, [x22, x12]
	mov	x4, xzr
	orr	x11, x11, x14
	str	x11, [x21, x9]
	orr	x8, x8, x10
	str	x8, [x22, x12]
	bl	select
	mov	w20, w0
	tbnz	w0, #31, .LBB0_232
// %bb.231:
	adrp	x3, .L.str.13
	add	x3, x3, :lo12:.L.str.13
	mov	x4, x3
	b	.LBB0_233
.LBB0_232:
	ldr	w0, [x19]
	bl	strerror
	mov	x4, x0
	adrp	x3, .L.str.12
	add	x3, x3, :lo12:.L.str.12
.LBB0_233:
	sxtw	x2, w20
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.106
	add	x1, x1, :lo12:.L.str.106
	bl	printf
	ldur	w8, [x29, #-88]
	adrp	x0, .L.str.107
	add	x0, x0, :lo12:.L.str.107
	ldp	w9, w10, [x29, #-72]
	add	w11, w8, #63
	cmp	w8, #0
	csel	w11, w11, w8, lt
	add	w12, w9, #63
	cmp	w9, #0
	add	w13, w10, #63
	csel	w12, w12, w9, lt
	cmp	w10, #0
	asr	w14, w11, #6
	csel	w13, w13, w10, lt
	asr	w15, w12, #6
	and	w11, w11, #0xffffffc0
	asr	w16, w13, #6
	ldr	x14, [x21, w14, sxtw #3]
	and	w12, w12, #0xffffffc0
	ldr	x15, [x21, w15, sxtw #3]
	and	w13, w13, #0xffffffc0
	sub	w8, w8, w11
	ldr	x16, [x22, w16, sxtw #3]
	sub	w9, w9, w12
	sub	w10, w10, w13
	lsr	x8, x14, x8
	lsr	x9, x15, x9
	lsr	x10, x16, x10
	and	w1, w8, #0x1
	and	w2, w9, #0x1
	and	w3, w10, #0x1
	bl	printf
	mov	w0, wzr
	add	sp, sp, #496
	.cfi_def_cfa wsp, 80
	ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
	ldp	x28, x25, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #80             // 16-byte Folded Reload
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
.LBB0_234:
	.cfi_restore_state
	ldr	w0, [x22, :lo12:_ZL4wake]
	mov	w1, #11                         // =0xb
	bl	eventfd_write
	mov	w0, wzr
	bl	_exit
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL5otherPv
	.type	_ZL5otherPv,@function
_ZL5otherPv:                            // @_ZL5otherPv
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	w0, #10000                      // =0x2710
	bl	usleep
	adrp	x8, _ZL4wake
	mov	w1, #7                          // =0x7
	ldr	w0, [x8, :lo12:_ZL4wake]
	bl	eventfd_write
	mov	x0, xzr
	.cfi_def_cfa wsp, 16
	ldp	x29, x30, [sp], #16             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end1:
	.size	_ZL5otherPv, .Lfunc_end1-_ZL5otherPv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL7handleri
	.type	_ZL7handleri,@function
_ZL7handleri:                           // @_ZL7handleri
	.cfi_startproc
// %bb.0:
	adrp	x8, _ZL6caught
	ldr	w9, [x8, :lo12:_ZL6caught]
	add	w9, w9, #1
	str	w9, [x8, :lo12:_ZL6caught]
	ret
.Lfunc_end2:
	.size	_ZL7handleri, .Lfunc_end2-_ZL7handleri
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"read"
	.size	.L.str, 5

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"value %llu\n"
	.size	.L.str.1, 12

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"empty"
	.size	.L.str.2, 6

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"sum %llx\n"
	.size	.L.str.3, 10

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"most"
	.size	.L.str.4, 5

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"one more"
	.size	.L.str.5, 9

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"invalid"
	.size	.L.str.6, 8

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"short"
	.size	.L.str.7, 6

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"cloexec %d\n"
	.size	.L.str.8, 12

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"semaphore %d %llu\n"
	.size	.L.str.9, 19

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"bad flags"
	.size	.L.str.10, 10

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"%s: %ld%s%s\n"
	.size	.L.str.11, 13

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	" "
	.size	.L.str.12, 2

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.zero	1
	.size	.L.str.13, 1

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"add"
	.size	.L.str.14, 4

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"again"
	.size	.L.str.15, 6

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"second"
	.size	.L.str.16, 7

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"not there"
	.size	.L.str.17, 10

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"itself"
	.size	.L.str.18, 7

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"closed"
	.size	.L.str.19, 7

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"file"
	.size	.L.str.20, 5

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"a file"
	.size	.L.str.21, 7

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"not a poll"
	.size	.L.str.22, 11

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"nothing"
	.size	.L.str.23, 8

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"b"
	.size	.L.str.24, 2

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"a"
	.size	.L.str.25, 2

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	"both in order"
	.size	.L.str.26, 14

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"one at a time"
	.size	.L.str.27, 14

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"the other"
	.size	.L.str.28, 10

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"the first again"
	.size	.L.str.29, 16

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"one left"
	.size	.L.str.30, 9

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	"edge"
	.size	.L.str.31, 5

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	"no new edge"
	.size	.L.str.32, 12

	.type	.L.str.33,@object               // @.str.33
.L.str.33:
	.asciz	"c"
	.size	.L.str.33, 2

	.type	.L.str.34,@object               // @.str.34
.L.str.34:
	.asciz	"new edge"
	.size	.L.str.34, 9

	.type	.L.str.35,@object               // @.str.35
.L.str.35:
	.asciz	"told"
	.size	.L.str.35, 5

	.type	.L.str.36,@object               // @.str.36
.L.str.36:
	.asciz	"once"
	.size	.L.str.36, 5

	.type	.L.str.37,@object               // @.str.37
.L.str.37:
	.asciz	"not twice"
	.size	.L.str.37, 10

	.type	.L.str.38,@object               // @.str.38
.L.str.38:
	.asciz	"set again"
	.size	.L.str.38, 10

	.type	.L.str.39,@object               // @.str.39
.L.str.39:
	.asciz	"remove"
	.size	.L.str.39, 7

	.type	.L.str.40,@object               // @.str.40
.L.str.40:
	.asciz	"writable"
	.size	.L.str.40, 9

	.type	_ZZL5pollsvE5block,@object      // @_ZZL5pollsvE5block
	.local	_ZZL5pollsvE5block
	.comm	_ZZL5pollsvE5block,4096,1
	.type	.L.str.41,@object               // @.str.41
.L.str.41:
	.asciz	"blocks %d\n"
	.size	.L.str.41, 11

	.type	.L.str.42,@object               // @.str.42
.L.str.42:
	.asciz	"full"
	.size	.L.str.42, 5

	.type	.L.str.43,@object               // @.str.43
.L.str.43:
	.asciz	"room again"
	.size	.L.str.43, 11

	.type	.L.str.44,@object               // @.str.44
.L.str.44:
	.asciz	"nobody reads"
	.size	.L.str.44, 13

	.type	.L.str.45,@object               // @.str.45
.L.str.45:
	.asciz	"closed ones go"
	.size	.L.str.45, 15

	.type	.L.str.46,@object               // @.str.46
.L.str.46:
	.asciz	"nested"
	.size	.L.str.46, 7

	.type	.L.str.47,@object               // @.str.47
.L.str.47:
	.asciz	"a loop"
	.size	.L.str.47, 7

	.type	.L.str.48,@object               // @.str.48
.L.str.48:
	.asciz	"through two"
	.size	.L.str.48, 12

	.type	.L.str.49,@object               // @.str.49
.L.str.49:
	.asciz	"still open"
	.size	.L.str.49, 11

	.type	.L.str.50,@object               // @.str.50
.L.str.50:
	.asciz	"gone"
	.size	.L.str.50, 5

	.type	.L.str.51,@object               // @.str.51
.L.str.51:
	.asciz	"no room"
	.size	.L.str.51, 8

	.type	.L.str.52,@object               // @.str.52
.L.str.52:
	.asciz	"negative"
	.size	.L.str.52, 9

	.type	.L.str.53,@object               // @.str.53
.L.str.53:
	.asciz	"%s: %d"
	.size	.L.str.53, 7

	.type	.L.str.54,@object               // @.str.54
.L.str.54:
	.asciz	" %llx=%x"
	.size	.L.str.54, 9

	.type	.L.str.55,@object               // @.str.55
.L.str.55:
	.asciz	"fresh"
	.size	.L.str.55, 6

	.type	.L.str.56,@object               // @.str.56
.L.str.56:
	.asciz	"hello"
	.size	.L.str.56, 6

	.type	.L.str.57,@object               // @.str.57
.L.str.57:
	.asciz	"arrived"
	.size	.L.str.57, 8

	.type	.L.str.58,@object               // @.str.58
.L.str.58:
	.asciz	"half closed"
	.size	.L.str.58, 12

	.type	.L.str.59,@object               // @.str.59
.L.str.59:
	.asciz	"not set"
	.size	.L.str.59, 8

	.type	.L.str.60,@object               // @.str.60
.L.str.60:
	.asciz	"set"
	.size	.L.str.60, 4

	.type	.L.str.61,@object               // @.str.61
.L.str.61:
	.asciz	"left %d every %ld\n"
	.size	.L.str.61, 19

	.type	.L.str.62,@object               // @.str.62
.L.str.62:
	.asciz	"not yet"
	.size	.L.str.62, 8

	.type	.L.str.63,@object               // @.str.63
.L.str.63:
	.asciz	"timer"
	.size	.L.str.63, 6

	.type	.L.str.64,@object               // @.str.64
.L.str.64:
	.asciz	"read %ld"
	.size	.L.str.64, 9

	.type	.L.str.65,@object               // @.str.65
.L.str.65:
	.asciz	" %d\n"
	.size	.L.str.65, 5

	.type	.L.str.66,@object               // @.str.66
.L.str.66:
	.asciz	"missed %d\n"
	.size	.L.str.66, 11

	.type	.L.str.67,@object               // @.str.67
.L.str.67:
	.asciz	"was every %ld\n"
	.size	.L.str.67, 15

	.type	.L.str.68,@object               // @.str.68
.L.str.68:
	.asciz	"off"
	.size	.L.str.68, 4

	.type	.L.str.69,@object               // @.str.69
.L.str.69:
	.asciz	"waited %ld"
	.size	.L.str.69, 11

	.type	.L.str.70,@object               // @.str.70
.L.str.70:
	.asciz	" %llu\n"
	.size	.L.str.70, 7

	.type	.L.str.71,@object               // @.str.71
.L.str.71:
	.asciz	"past %ld\n"
	.size	.L.str.71, 10

	.type	.L.str.72,@object               // @.str.72
.L.str.72:
	.asciz	"bad clock"
	.size	.L.str.72, 10

	.type	.L.str.73,@object               // @.str.73
.L.str.73:
	.asciz	"bad time"
	.size	.L.str.73, 9

	.type	.L.str.74,@object               // @.str.74
.L.str.74:
	.asciz	"no timer"
	.size	.L.str.74, 9

	.type	.L.str.75,@object               // @.str.75
.L.str.75:
	.asciz	"write"
	.size	.L.str.75, 6

	.type	.L__const._ZL5timesv.most,@object // @__const._ZL5timesv.most
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	3, 0x0
.L__const._ZL5timesv.most:
	.xword	0                               // 0x0
	.xword	1000000                         // 0xf4240
	.size	.L__const._ZL5timesv.most, 16

	.type	.L.str.76,@object               // @.str.76
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.76:
	.asciz	"pwait2"
	.size	.L.str.76, 7

	.type	_ZL4wake,@object                // @_ZL4wake
	.local	_ZL4wake
	.comm	_ZL4wake,4,4
	.type	.L.str.77,@object               // @.str.77
.L.str.77:
	.asciz	"a thread"
	.size	.L.str.77, 9

	.type	.L.str.78,@object               // @.str.78
.L.str.78:
	.asciz	"a process"
	.size	.L.str.78, 10

	.type	.L.str.79,@object               // @.str.79
.L.str.79:
	.asciz	"from it %llu\n"
	.size	.L.str.79, 14

	.type	.L.str.80,@object               // @.str.80
.L.str.80:
	.asciz	"a signal"
	.size	.L.str.80, 9

	.type	.L.str.81,@object               // @.str.81
.L.str.81:
	.asciz	"caught %d %s\n"
	.size	.L.str.81, 14

	.type	_ZL6caught,@object              // @_ZL6caught
	.local	_ZL6caught
	.comm	_ZL6caught,4,4
	.type	.L.str.82,@object               // @.str.82
.L.str.82:
	.asciz	"from"
	.size	.L.str.82, 5

	.type	.L.str.83,@object               // @.str.83
.L.str.83:
	.asciz	"to"
	.size	.L.str.83, 3

	.type	.L.str.84,@object               // @.str.84
.L.str.84:
	.asciz	"0123456789abcdef"
	.size	.L.str.84, 17

	.type	.L.str.85,@object               // @.str.85
.L.str.85:
	.asciz	"sendfile"
	.size	.L.str.85, 9

	.type	.L.str.86,@object               // @.str.86
.L.str.86:
	.asciz	"offset %ld, own %ld\n"
	.size	.L.str.86, 21

	.type	.L.str.87,@object               // @.str.87
.L.str.87:
	.asciz	"its own"
	.size	.L.str.87, 8

	.type	.L.str.88,@object               // @.str.88
.L.str.88:
	.asciz	"own %ld\n"
	.size	.L.str.88, 9

	.type	.L.str.89,@object               // @.str.89
.L.str.89:
	.asciz	"from a pipe"
	.size	.L.str.89, 12

	.type	.L.str.90,@object               // @.str.90
.L.str.90:
	.asciz	"tee"
	.size	.L.str.90, 4

	.type	.L.str.91,@object               // @.str.91
.L.str.91:
	.asciz	"splice"
	.size	.L.str.91, 7

	.type	.L.str.92,@object               // @.str.92
.L.str.92:
	.asciz	"no pipe"
	.size	.L.str.92, 8

	.type	.L.str.93,@object               // @.str.93
.L.str.93:
	.asciz	"pipe offset"
	.size	.L.str.93, 12

	.type	.L.str.94,@object               // @.str.94
.L.str.94:
	.asciz	"splice none"
	.size	.L.str.94, 12

	.type	.L.str.95,@object               // @.str.95
.L.str.95:
	.asciz	" %s\n"
	.size	.L.str.95, 5

	.type	.L.str.96,@object               // @.str.96
.L.str.96:
	.asciz	"range"
	.size	.L.str.96, 6

	.type	.L.str.97,@object               // @.str.97
.L.str.97:
	.asciz	"offsets %ld %ld\n"
	.size	.L.str.97, 17

	.type	.L.str.98,@object               // @.str.98
.L.str.98:
	.asciz	"vmsplice"
	.size	.L.str.98, 9

	.type	.L.str.99,@object               // @.str.99
.L.str.99:
	.asciz	"seals"
	.size	.L.str.99, 6

	.type	.L.str.100,@object              // @.str.100
.L.str.100:
	.asciz	"seal"
	.size	.L.str.100, 5

	.type	.L.str.101,@object              // @.str.101
.L.str.101:
	.asciz	"grow"
	.size	.L.str.101, 5

	.type	.L.str.102,@object              // @.str.102
.L.str.102:
	.asciz	"shrink"
	.size	.L.str.102, 7

	.type	.L.str.103,@object              // @.str.103
.L.str.103:
	.asciz	"same"
	.size	.L.str.103, 5

	.type	.L.str.104,@object              // @.str.104
.L.str.104:
	.asciz	"Z"
	.size	.L.str.104, 2

	.type	.L.str.105,@object              // @.str.105
.L.str.105:
	.asciz	"sealed"
	.size	.L.str.105, 7

	.type	.L.str.106,@object              // @.str.106
.L.str.106:
	.asciz	"select"
	.size	.L.str.106, 7

	.type	.L.str.107,@object              // @.str.107
.L.str.107:
	.asciz	"%d %d %d\n"
	.size	.L.str.107, 10

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _ZL5otherPv
	.addrsig_sym _ZL7handleri
	.addrsig_sym _ZZL5pollsvE5block

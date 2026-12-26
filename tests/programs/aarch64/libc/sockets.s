	.text
	.file	"sockets.cpp"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          // -- Begin function main
.LCPI0_0:
	.xword	72058139498774530               // 0x100007f00000002
	.xword	0                               // 0x0
.LCPI0_1:
	.xword	14                              // 0xe
	.xword	15                              // 0xf
.LCPI0_2:
	.xword	12                              // 0xc
	.xword	13                              // 0xd
.LCPI0_3:
	.xword	10                              // 0xa
	.xword	11                              // 0xb
.LCPI0_4:
	.xword	8                               // 0x8
	.xword	9                               // 0x9
.LCPI0_5:
	.xword	6                               // 0x6
	.xword	7                               // 0x7
.LCPI0_6:
	.xword	4                               // 0x4
	.xword	5                               // 0x5
.LCPI0_7:
	.xword	2                               // 0x2
	.xword	3                               // 0x3
.LCPI0_8:
	.xword	0                               // 0x0
	.xword	1                               // 0x1
.LCPI0_9:
	.byte	0                               // 0x0
	.byte	8                               // 0x8
	.byte	16                              // 0x10
	.byte	24                              // 0x18
	.byte	32                              // 0x20
	.byte	40                              // 0x28
	.byte	48                              // 0x30
	.byte	56                              // 0x38
	.byte	64                              // 0x40
	.byte	72                              // 0x48
	.byte	80                              // 0x50
	.byte	88                              // 0x58
	.byte	96                              // 0x60
	.byte	104                             // 0x68
	.byte	112                             // 0x70
	.byte	120                             // 0x78
.LCPI0_10:
	.byte	0                               // 0x0
	.byte	8                               // 0x8
	.byte	16                              // 0x10
	.byte	24                              // 0x18
	.byte	32                              // 0x20
	.byte	40                              // 0x28
	.byte	48                              // 0x30
	.byte	56                              // 0x38
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	255                             // 0xff
	.byte	255                             // 0xff
.LCPI0_13:
	.byte	0                               // 0x0
	.byte	1                               // 0x1
	.byte	2                               // 0x2
	.byte	3                               // 0x3
	.byte	4                               // 0x4
	.byte	5                               // 0x5
	.byte	6                               // 0x6
	.byte	7                               // 0x7
	.byte	8                               // 0x8
	.byte	9                               // 0x9
	.byte	10                              // 0xa
	.byte	11                              // 0xb
	.byte	12                              // 0xc
	.byte	13                              // 0xd
	.byte	14                              // 0xe
	.byte	15                              // 0xf
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_11:
	.word	2                               // 0x2
	.word	1                               // 0x1
.LCPI0_12:
	.word	4                               // 0x4
	.word	0                               // 0x0
.LCPI0_14:
	.byte	128                             // 0x80
	.byte	135                             // 0x87
	.byte	142                             // 0x8e
	.byte	149                             // 0x95
	.byte	156                             // 0x9c
	.byte	163                             // 0xa3
	.byte	170                             // 0xaa
	.byte	177                             // 0xb1
	.text
	.globl	main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	str	d14, [sp, #-160]!               // 8-byte Folded Spill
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
	.cfi_offset b14, -160
	.cfi_remember_state
	sub	sp, sp, #1, lsl #12             // =4096
	sub	sp, sp, #1520
	adrp	x22, stdout
	mov	x1, xzr
	mov	w2, #1                          // =0x1
	ldr	x0, [x22, :lo12:stdout]
	mov	x3, xzr
	mov	w20, #1                         // =0x1
	bl	setvbuf
	mov	w0, #2                          // =0x2
	mov	w1, #1                          // =0x1
	mov	w2, wzr
	bl	socket
	add	x3, sp, #432
	mov	w1, #1                          // =0x1
	mov	w2, #2                          // =0x2
	mov	w4, #4                          // =0x4
	mov	w19, w0
	str	w20, [sp, #432]
	bl	setsockopt
	adrp	x8, .LCPI0_0
	add	x1, sp, #176
	mov	w0, w19
	ldr	q0, [x8, :lo12:.LCPI0_0]
	mov	w2, #16                         // =0x10
	stp	q0, q0, [sp, #160]              // 16-byte Folded Spill
	bl	bind
	tbnz	w0, #31, .LBB0_2
// %bb.1:
	mov	w2, w0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_3
.LBB0_2:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_3:
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	bl	printf
	mov	w0, w19
	mov	w1, #4                          // =0x4
	bl	listen
	tbnz	w0, #31, .LBB0_5
// %bb.4:
	mov	w2, w0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_6
.LBB0_5:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_6:
	adrp	x1, .L.str.6
	add	x1, x1, :lo12:.L.str.6
	bl	printf
	mov	w23, #16                        // =0x10
	add	x1, sp, #176
	add	x2, sp, #528
	mov	w0, w19
	str	w23, [sp, #528]
	bl	getsockname
	ldrh	w8, [sp, #178]
	ldr	w0, [sp, #180]
	cmp	w8, #0
	cset	w20, ne
	bl	inet_ntoa
	ldr	w3, [sp, #528]
	mov	x2, x0
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	mov	w1, w20
	bl	printf
	bl	fork
	cbz	w0, .LBB0_182
// %bb.7:
	mov	w21, w0
	add	x1, sp, #304
	add	x2, sp, #528
	mov	w0, w19
	str	w23, [sp, #528]
	bl	accept
	ldr	w8, [sp, #308]
	mov	w20, w0
	mov	x0, x8
	bl	inet_ntoa
	ldrh	w8, [sp, #306]
	mov	x1, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	cmp	w8, #0
	cset	w2, ne
	bl	printf
	movi	v0.2d, #0000000000000000
	add	x1, sp, #592
	mov	w0, w20
	mov	w2, #63                         // =0x3f
	stp	q0, q0, [sp, #592]
	stp	q0, q0, [sp, #624]
	bl	read
	mov	x1, x0
	adrp	x0, .L.str.13
	add	x0, x0, :lo12:.L.str.13
	add	x2, sp, #592
	bl	printf
	adrp	x1, .L.str.14
	add	x1, x1, :lo12:.L.str.14
	mov	w0, w20
	mov	w2, #8                          // =0x8
	bl	write
	mov	w0, w20
	mov	w1, #1                          // =0x1
	bl	shutdown
	mov	w22, w0
	add	x1, sp, #488
	mov	w0, w21
	mov	w2, wzr
	bl	waitpid
	ldrb	w2, [sp, #489]
	adrp	x0, .L.str.15
	add	x0, x0, :lo12:.L.str.15
	mov	w1, w22
	bl	printf
	add	x1, sp, #592
	mov	w0, w20
	mov	w2, #64                         // =0x40
	bl	read
	tbnz	x0, #63, .LBB0_9
// %bb.8:
	mov	x2, x0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_10
.LBB0_9:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_10:
	adrp	x1, .L.str.16
	add	x1, x1, :lo12:.L.str.16
	bl	printf
	mov	w0, w20
	bl	close
	mov	w0, w19
	bl	close
	mov	w0, #2                          // =0x2
	mov	w1, #1                          // =0x1
	mov	w2, wzr
	bl	socket
	add	x1, sp, #176
	mov	w2, #16                         // =0x10
	mov	w19, w0
	bl	connect
	tbnz	w0, #31, .LBB0_12
// %bb.11:
	mov	w2, w0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_13
.LBB0_12:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_13:
	adrp	x1, .L.str.17
	add	x1, x1, :lo12:.L.str.17
	bl	printf
	mov	w0, w19
	bl	close
	mov	w0, #2                          // =0x2
	mov	w1, #2049                       // =0x801
	mov	w2, wzr
	bl	socket
	ldr	q0, [sp, #160]                  // 16-byte Folded Reload
	add	x1, sp, #592
	mov	w2, #16                         // =0x10
	mov	w19, w0
	mov	w20, #16                        // =0x10
	str	q0, [sp, #592]
	bl	bind
	mov	w0, w19
	mov	w1, #1                          // =0x1
	bl	listen
	add	x1, sp, #592
	add	x2, sp, #528
	mov	w0, w19
	str	w20, [sp, #528]
	bl	getsockname
	mov	w0, w19
	mov	x1, xzr
	mov	x2, xzr
	bl	accept
	tbnz	w0, #31, .LBB0_15
// %bb.14:
	mov	w2, w0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_16
.LBB0_15:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_16:
	adrp	x1, .L.str.18
	add	x1, x1, :lo12:.L.str.18
	bl	printf
	mov	w0, #2                          // =0x2
	mov	w1, #1                          // =0x1
	mov	w2, wzr
	bl	socket
	add	x1, sp, #592
	mov	w2, #16                         // =0x10
	mov	w20, w0
	bl	bind
	tbnz	w0, #31, .LBB0_18
// %bb.17:
	mov	w2, w0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_19
.LBB0_18:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_19:
	adrp	x1, .L.str.19
	add	x1, x1, :lo12:.L.str.19
	bl	printf
	mov	w0, w20
	bl	close
	mov	w0, #2                          // =0x2
	mov	w1, #2049                       // =0x801
	mov	w2, wzr
	bl	socket
	add	x1, sp, #592
	mov	w2, #16                         // =0x10
	mov	w21, w0
	bl	connect
	tbnz	w0, #31, .LBB0_21
// %bb.20:
	mov	w2, w0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_22
.LBB0_21:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_22:
	adrp	x1, .L.str.20
	add	x1, x1, :lo12:.L.str.20
	bl	printf
	mov	w8, #1                          // =0x1
	add	x0, sp, #176
	mov	w1, #2                          // =0x2
	stp	w19, w8, [sp, #176]
	mov	w8, #5                          // =0x5
	mov	w2, #1000                       // =0x3e8
	stp	w21, w8, [sp, #184]
	bl	poll
	ldrsh	w2, [sp, #182]
	ldrsh	w3, [sp, #190]
	mov	w1, w0
	adrp	x0, .L.str.21
	add	x0, x0, :lo12:.L.str.21
	bl	printf
	mov	w8, #-1                         // =0xffffffff
	mov	w9, #4                          // =0x4
	add	x3, sp, #488
	add	x4, sp, #528
	mov	w0, w21
	mov	w1, #1                          // =0x1
	mov	w2, #4                          // =0x4
	str	w8, [sp, #488]
	str	w9, [sp, #528]
	bl	getsockopt
	ldr	w1, [sp, #488]
	adrp	x0, .L.str.22
	add	x0, x0, :lo12:.L.str.22
	bl	printf
	mov	w0, w19
	mov	x1, xzr
	mov	x2, xzr
	mov	w3, #524288                     // =0x80000
	bl	accept4
	mov	w20, w0
	add	x1, sp, #488
	mov	w0, w21
	mov	w2, #4                          // =0x4
	mov	w3, wzr
	bl	recv
	tbnz	x0, #63, .LBB0_24
// %bb.23:
	mov	x2, x0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_25
.LBB0_24:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_25:
	adrp	x1, .L.str.23
	add	x1, x1, :lo12:.L.str.23
	bl	printf
	mov	w0, w20
	mov	w1, #1                          // =0x1
	bl	fcntl
	mov	w1, w0
	adrp	x0, .L.str.24
	add	x0, x0, :lo12:.L.str.24
	bl	printf
	adrp	x8, .L__const._ZL7waitingv.limit
	add	x8, x8, :lo12:.L__const._ZL7waitingv.limit
	add	x3, sp, #304
	ldr	q0, [x8]
	mov	w0, w20
	mov	w1, #1                          // =0x1
	mov	w2, #20                         // =0x14
	mov	w4, #16                         // =0x10
	str	q0, [sp, #304]
	bl	setsockopt
	add	x1, sp, #488
	mov	w0, w20
	mov	w2, #4                          // =0x4
	mov	w3, wzr
	bl	recv
	tbnz	x0, #63, .LBB0_27
// %bb.26:
	mov	x2, x0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_28
.LBB0_27:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_28:
	adrp	x1, .L.str.25
	add	x1, x1, :lo12:.L.str.25
	bl	printf
	adrp	x1, .L.str.26
	add	x1, x1, :lo12:.L.str.26
	mov	w0, w21
	mov	w2, #6                          // =0x6
	mov	w3, wzr
	bl	send
	add	x1, sp, #432
	mov	w0, w20
	mov	w2, #3                          // =0x3
	mov	w3, #2                          // =0x2
	bl	recv
	tbnz	x0, #63, .LBB0_30
// %bb.29:
	mov	x2, x0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_31
.LBB0_30:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_31:
	adrp	x1, .L.str.27
	add	x1, x1, :lo12:.L.str.27
	bl	printf
	add	x1, sp, #432
	mov	w0, w20
	mov	w2, #6                          // =0x6
	mov	w3, #256                        // =0x100
	bl	recv
	tbnz	x0, #63, .LBB0_33
// %bb.32:
	mov	x2, x0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_34
.LBB0_33:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_34:
	adrp	x1, .L.str.28
	add	x1, x1, :lo12:.L.str.28
	bl	printf
	adrp	x0, .L.str.29
	add	x0, x0, :lo12:.L.str.29
	add	x1, sp, #432
	bl	printf
	mov	w0, w21
	bl	close
	mov	w8, #8193                       // =0x2001
	add	x0, sp, #176
	mov	w1, #1                          // =0x1
	mov	w2, wzr
	stp	w20, w8, [sp, #176]
	bl	poll
	mov	w1, w0
	adrp	x0, .L.str.30
	add	x0, x0, :lo12:.L.str.30
	bl	printf
	ldrsh	w1, [sp, #182]
	adrp	x0, .L.str.31
	add	x0, x0, :lo12:.L.str.31
	bl	printf
	mov	w0, #13                         // =0xd
	mov	w1, #1                          // =0x1
	bl	signal
	adrp	x21, .L.str.32
	add	x21, x21, :lo12:.L.str.32
	mov	w0, w20
	mov	x1, x21
	mov	w2, #1                          // =0x1
	mov	w3, wzr
	bl	send
	mov	w0, #10000                      // =0x2710
	bl	usleep
	mov	w0, w20
	mov	x1, x21
	mov	w2, #1                          // =0x1
	mov	w3, #16384                      // =0x4000
	bl	send
	tbnz	x0, #63, .LBB0_36
// %bb.35:
	mov	x2, x0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_37
.LBB0_36:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_37:
	adrp	x1, .L.str.33
	add	x1, x1, :lo12:.L.str.33
	bl	printf
	mov	w8, #4                          // =0x4
	add	x3, sp, #512
	add	x4, sp, #528
	mov	w0, w19
	mov	w1, #1                          // =0x1
	mov	w2, #3                          // =0x3
	str	w8, [sp, #528]
	bl	getsockopt
	add	x3, sp, #420
	add	x4, sp, #528
	mov	w0, w19
	mov	w1, #1                          // =0x1
	mov	w2, #30                         // =0x1e
	bl	getsockopt
	ldr	w1, [sp, #512]
	ldr	w2, [sp, #420]
	adrp	x0, .L.str.34
	add	x0, x0, :lo12:.L.str.34
	bl	printf
	add	x3, sp, #512
	mov	w0, w19
	mov	w1, #6                          // =0x6
	mov	w2, #1                          // =0x1
	mov	w4, #4                          // =0x4
	bl	setsockopt
	add	x3, sp, #512
	add	x4, sp, #528
	mov	w0, w19
	mov	w1, #6                          // =0x6
	mov	w2, #1                          // =0x1
	bl	getsockopt
	ldr	w8, [sp, #512]
	adrp	x0, .L.str.35
	add	x0, x0, :lo12:.L.str.35
	cmp	w8, #0
	cset	w1, ne
	bl	printf
	mov	w0, w20
	bl	close
	mov	w0, w19
	bl	close
	mov	w0, #2                          // =0x2
	mov	w1, #2                          // =0x2
	mov	w2, wzr
	bl	socket
	mov	w20, w0
	mov	w0, #2                          // =0x2
	mov	w1, #2                          // =0x2
	mov	w2, wzr
	bl	socket
	ldr	q0, [sp, #160]                  // 16-byte Folded Reload
	mov	w19, w0
	add	x1, sp, #592
	mov	w0, w20
	mov	w2, #16                         // =0x10
	mov	w21, #16                        // =0x10
	str	q0, [sp, #592]
	bl	bind
	add	x1, sp, #592
	add	x2, sp, #432
	mov	w0, w20
	str	w21, [sp, #432]
	bl	getsockname
	adrp	x1, .L.str.37
	add	x1, x1, :lo12:.L.str.37
	add	x4, sp, #592
	mov	w0, w19
	mov	w2, #5                          // =0x5
	mov	w3, wzr
	mov	w5, #16                         // =0x10
	bl	sendto
	tbnz	x0, #63, .LBB0_39
// %bb.38:
	mov	x2, x0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_40
.LBB0_39:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_40:
	adrp	x1, .L.str.36
	add	x1, x1, :lo12:.L.str.36
	bl	printf
	adrp	x1, .L.str.39
	add	x1, x1, :lo12:.L.str.39
	add	x4, sp, #592
	mov	w0, w19
	mov	x2, xzr
	mov	w3, wzr
	mov	w5, #16                         // =0x10
	bl	sendto
	tbnz	x0, #63, .LBB0_42
// %bb.41:
	mov	x2, x0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_43
.LBB0_42:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_43:
	adrp	x1, .L.str.38
	add	x1, x1, :lo12:.L.str.38
	bl	printf
	mov	w8, #16                         // =0x10
	add	x1, sp, #304
	add	x4, sp, #176
	add	x5, sp, #432
	mov	w0, w20
	mov	w2, #3                          // =0x3
	mov	w3, #32                         // =0x20
	stp	xzr, xzr, [sp, #304]
	str	w8, [sp, #432]
	bl	recvfrom
	tbnz	x0, #63, .LBB0_45
// %bb.44:
	mov	x2, x0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_46
.LBB0_45:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_46:
	adrp	x1, .L.str.40
	add	x1, x1, :lo12:.L.str.40
	bl	printf
	ldr	w0, [sp, #180]
	bl	inet_ntoa
	mov	x2, x0
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	add	x1, sp, #304
	bl	printf
	add	x1, sp, #304
	mov	w0, w20
	mov	w2, #16                         // =0x10
	mov	w3, wzr
	bl	recv
	tbnz	x0, #63, .LBB0_48
// %bb.47:
	mov	x2, x0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_49
.LBB0_48:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_49:
	adrp	x1, .L.str.38
	add	x1, x1, :lo12:.L.str.38
	bl	printf
	add	x1, sp, #304
	mov	w0, w20
	mov	w2, #16                         // =0x10
	mov	w3, #64                         // =0x40
	bl	recv
	tbnz	x0, #63, .LBB0_51
// %bb.50:
	mov	x2, x0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_52
.LBB0_51:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_52:
	adrp	x1, .L.str.42
	add	x1, x1, :lo12:.L.str.42
	bl	printf
	ldr	w5, [sp, #432]
	adrp	x1, .L.str.44
	add	x1, x1, :lo12:.L.str.44
	add	x4, sp, #176
	mov	w0, w20
	mov	w2, #4                          // =0x4
	mov	w3, wzr
	bl	sendto
	tbnz	x0, #63, .LBB0_54
// %bb.53:
	mov	x2, x0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_55
.LBB0_54:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_55:
	adrp	x1, .L.str.43
	add	x1, x1, :lo12:.L.str.43
	bl	printf
	add	x1, sp, #304
	mov	w0, w19
	mov	w2, #16                         // =0x10
	bl	read
	tbnz	x0, #63, .LBB0_57
// %bb.56:
	mov	x2, x0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_58
.LBB0_57:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_58:
	adrp	x1, .L.str.45
	add	x1, x1, :lo12:.L.str.45
	bl	printf
	adrp	x1, .L.str.32
	add	x1, x1, :lo12:.L.str.32
	mov	w0, w19
	mov	w2, #1                          // =0x1
	mov	w3, wzr
	bl	send
	tbnz	x0, #63, .LBB0_60
// %bb.59:
	mov	x2, x0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_61
.LBB0_60:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_61:
	adrp	x1, .L.str.46
	add	x1, x1, :lo12:.L.str.46
	bl	printf
	add	x1, sp, #592
	mov	w0, w19
	mov	w2, #16                         // =0x10
	bl	connect
	tbnz	w0, #31, .LBB0_63
// %bb.62:
	mov	w2, w0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_64
.LBB0_63:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_64:
	adrp	x1, .L.str.47
	add	x1, x1, :lo12:.L.str.47
	bl	printf
	adrp	x1, .L.str.49
	add	x1, x1, :lo12:.L.str.49
	mov	w0, w19
	mov	w2, #3                          // =0x3
	mov	w3, wzr
	bl	send
	tbnz	x0, #63, .LBB0_66
// %bb.65:
	mov	x2, x0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_67
.LBB0_66:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_67:
	adrp	x1, .L.str.48
	add	x1, x1, :lo12:.L.str.48
	bl	printf
	add	x1, sp, #304
	mov	w0, w20
	mov	w2, #16                         // =0x10
	mov	w3, wzr
	bl	recv
	tbnz	x0, #63, .LBB0_69
// %bb.68:
	mov	x2, x0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_70
.LBB0_69:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_70:
	adrp	x1, .L.str.45
	add	x1, x1, :lo12:.L.str.45
	bl	printf
	mov	w0, w20
	bl	close
	adrp	x20, .L.str.32
	add	x20, x20, :lo12:.L.str.32
	mov	w0, w19
	mov	x1, x20
	mov	w2, #1                          // =0x1
	mov	w3, wzr
	bl	send
	mov	w0, w19
	mov	x1, x20
	mov	w2, #1                          // =0x1
	mov	w3, wzr
	bl	send
	tbnz	x0, #63, .LBB0_72
// %bb.71:
	mov	x2, x0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_73
.LBB0_72:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_73:
	adrp	x1, .L.str.50
	add	x1, x1, :lo12:.L.str.50
	bl	printf
	mov	w0, w19
	bl	close
	add	x3, sp, #584
	mov	w0, #1                          // =0x1
	mov	w1, #1                          // =0x1
	mov	w2, wzr
	bl	socketpair
	tbnz	w0, #31, .LBB0_75
// %bb.74:
	mov	w2, w0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_76
.LBB0_75:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_76:
	adrp	x1, .L.str.51
	add	x1, x1, :lo12:.L.str.51
	bl	printf
	add	x0, sp, #576
	bl	pipe
	movi	v0.2d, #0000000000000000
	mov	w8, #70                         // =0x46
	add	x9, sp, #572
	strb	w8, [sp, #572]
	mov	w8, #1                          // =0x1
	ldr	w0, [sp, #584]
	stp	xzr, x9, [sp, #504]
	add	x9, sp, #512
	add	x1, sp, #432
	str	x8, [sp, #520]
	mov	w2, wzr
	stp	q0, q0, [sp, #448]
	stp	q0, q0, [sp, #528]
	str	q0, [sp, #432]
	movi	v0.2s, #1
	stp	x9, x8, [sp, #448]
	mov	w9, #24                         // =0x18
	add	x8, sp, #488
	stp	x9, xzr, [sp, #472]
	ldr	w9, [sp, #580]
	str	x8, [sp, #464]
	mov	w8, #20                         // =0x14
	str	d0, [sp, #496]
	str	x8, [sp, #488]
	str	w9, [sp, #504]
	bl	sendmsg
	tbnz	x0, #63, .LBB0_78
// %bb.77:
	mov	x2, x0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_79
.LBB0_78:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_79:
	adrp	x1, .L.str.52
	add	x1, x1, :lo12:.L.str.52
	bl	printf
	ldr	w0, [sp, #580]
	bl	close
	ldr	w0, [sp, #588]
	mov	w8, #24                         // =0x18
	add	x1, sp, #432
	mov	w2, wzr
	stp	xzr, xzr, [sp, #496]
	str	xzr, [sp, #488]
	str	x8, [sp, #472]
	bl	recvmsg
	tbnz	x0, #63, .LBB0_81
// %bb.80:
	mov	x2, x0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_82
.LBB0_81:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_82:
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
	bl	printf
	ldr	x8, [sp, #472]
	mov	w1, wzr
	mov	w19, #-1                        // =0xffffffff
	cmp	x8, #16
	b.lo	.LBB0_85
// %bb.83:
	ldr	x8, [sp, #464]
	cbz	x8, .LBB0_85
// %bb.84:
	ldp	w9, w19, [x8, #12]
	cmp	w9, #1
	cset	w1, eq
.LBB0_85:
	ldrb	w2, [sp, #572]
	adrp	x0, .L.str.54
	add	x0, x0, :lo12:.L.str.54
	bl	printf
	adrp	x1, .L.str.55
	add	x1, x1, :lo12:.L.str.55
	mov	w0, w19
	mov	w2, #7                          // =0x7
	bl	write
	mov	w0, w19
	bl	close
	ldr	w0, [sp, #576]
	add	x1, sp, #528
	mov	w2, #32                         // =0x20
	bl	read
	tbnz	x0, #63, .LBB0_87
// %bb.86:
	mov	x2, x0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_88
.LBB0_87:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_88:
	adrp	x1, .L.str.56
	add	x1, x1, :lo12:.L.str.56
	bl	printf
	ldr	w0, [sp, #576]
	add	x1, sp, #528
	mov	w2, #32                         // =0x20
	bl	read
	tbnz	x0, #63, .LBB0_90
// %bb.89:
	mov	x2, x0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_91
.LBB0_90:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_91:
	adrp	x1, .L.str.57
	add	x1, x1, :lo12:.L.str.57
	bl	printf
	ldr	w0, [sp, #584]
	mov	w8, #12                         // =0xc
	add	x3, sp, #420
	add	x4, sp, #416
	mov	w1, #1                          // =0x1
	mov	w2, #17                         // =0x11
	str	w8, [sp, #416]
	bl	getsockopt
	ldr	w19, [sp, #420]
	bl	getpid
	cmp	w19, w0
	adrp	x0, .L.str.58
	add	x0, x0, :lo12:.L.str.58
	cset	w1, eq
	bl	printf
	ldr	w0, [sp, #584]
	add	x1, sp, #592
	bl	fstat
	ldr	w8, [sp, #608]
	adrp	x0, .L.str.59
	add	x0, x0, :lo12:.L.str.59
	and	w8, w8, #0xf000
	cmp	w8, #12, lsl #12                // =49152
	cset	w1, eq
	bl	printf
	ldr	w0, [sp, #584]
	mov	x1, xzr
	mov	w2, wzr
	bl	lseek
	tbnz	x0, #63, .LBB0_93
// %bb.92:
	mov	x2, x0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_94
.LBB0_93:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_94:
	adrp	x1, .L.str.60
	add	x1, x1, :lo12:.L.str.60
	bl	printf
	ldr	w0, [sp, #584]
	add	x19, sp, #304
	bl	close
	ldr	w0, [sp, #588]
	add	x1, sp, #528
	mov	w2, #1                          // =0x1
	bl	read
	tbnz	x0, #63, .LBB0_96
// %bb.95:
	mov	x2, x0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_97
.LBB0_96:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_97:
	adrp	x1, .L.str.16
	add	x1, x1, :lo12:.L.str.16
	bl	printf
	ldr	w0, [sp, #588]
	bl	close
	movi	v0.2d, #0000000000000000
	mov	w8, #1                          // =0x1
	add	x21, sp, #304
	strh	w8, [sp, #304]
	stur	q0, [x19, #94]
	stur	q0, [x19, #82]
	stur	q0, [x19, #66]
	stur	q0, [x19, #50]
	stur	q0, [x19, #34]
	stur	q0, [x19, #18]
	stur	q0, [x19, #2]
	bl	getpid
	mov	w3, w0
	adrp	x2, .L.str.61
	add	x2, x2, :lo12:.L.str.61
	orr	x0, x21, #0x2
	mov	w1, #108                        // =0x6c
	bl	snprintf
	mov	w0, #1                          // =0x1
	mov	w1, #1                          // =0x1
	mov	w2, wzr
	bl	socket
	add	x1, sp, #304
	mov	w2, #110                        // =0x6e
	mov	w19, w0
	bl	bind
	tbnz	w0, #31, .LBB0_99
// %bb.98:
	mov	w2, w0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_100
.LBB0_99:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_100:
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	bl	printf
	orr	x0, x21, #0x2
	add	x1, sp, #592
	bl	stat
	ldr	w8, [sp, #608]
	adrp	x0, .L.str.62
	add	x0, x0, :lo12:.L.str.62
	and	w8, w8, #0xf000
	cmp	w8, #12, lsl #12                // =49152
	cset	w1, eq
	bl	printf
	mov	w0, #1                          // =0x1
	mov	w1, #1                          // =0x1
	mov	w2, wzr
	bl	socket
	add	x1, sp, #304
	mov	w2, #110                        // =0x6e
	mov	w20, w0
	bl	connect
	tbnz	w0, #31, .LBB0_102
// %bb.101:
	mov	w2, w0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_103
.LBB0_102:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_103:
	adrp	x1, .L.str.63
	add	x1, x1, :lo12:.L.str.63
	bl	printf
	mov	w0, w19
	mov	w1, #5                          // =0x5
	bl	listen
	add	x1, sp, #304
	mov	w0, w20
	mov	w2, #110                        // =0x6e
	bl	connect
	tbnz	w0, #31, .LBB0_105
// %bb.104:
	mov	w2, w0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_106
.LBB0_105:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_106:
	adrp	x1, .L.str.47
	add	x1, x1, :lo12:.L.str.47
	bl	printf
	mov	w0, w19
	mov	x1, xzr
	mov	x2, xzr
	bl	accept
	mov	w19, w0
	adrp	x1, .L.str.64
	add	x1, x1, :lo12:.L.str.64
	mov	w0, w20
	mov	w2, #11                         // =0xb
	bl	write
	add	w8, w19, #63
	cmp	w19, #0
	movi	v0.2d, #0000000000000000
	csel	w8, w8, w19, lt
	mov	w10, #1                         // =0x1
	add	x11, sp, #176
	asr	w9, w8, #6
	and	w8, w8, #0xffffffc0
	add	w0, w19, #1
	sub	w8, w19, w8
	add	x1, sp, #176
	mov	x2, xzr
	sbfiz	x9, x9, #3, #32
	stp	q0, q0, [sp, #176]
	lsl	x8, x10, x8
	stp	q0, q0, [sp, #208]
	mov	x3, xzr
	mov	x4, xzr
	stp	q0, q0, [sp, #240]
	stp	q0, q0, [sp, #272]
	ldr	x10, [x11, x9]
	orr	x8, x10, x8
	str	x8, [x11, x9]
	bl	select
	tbnz	w0, #31, .LBB0_108
// %bb.107:
	mov	w2, w0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_109
.LBB0_108:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_109:
	adrp	x1, .L.str.65
	add	x1, x1, :lo12:.L.str.65
	bl	printf
	add	x1, sp, #528
	mov	w0, w19
	mov	w2, #32                         // =0x20
	bl	read
	tbnz	x0, #63, .LBB0_111
// %bb.110:
	mov	x2, x0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_112
.LBB0_111:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_112:
	adrp	x1, .L.str.66
	add	x1, x1, :lo12:.L.str.66
	bl	printf
	mov	w0, #1                          // =0x1
	mov	w1, #1                          // =0x1
	mov	w2, wzr
	bl	socket
	add	x1, sp, #304
	mov	w2, #110                        // =0x6e
	mov	w19, w0
	bl	bind
	tbnz	w0, #31, .LBB0_114
// %bb.113:
	mov	w2, w0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_115
.LBB0_114:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_115:
	adrp	x1, .L.str.67
	add	x1, x1, :lo12:.L.str.67
	bl	printf
	orr	x0, x21, #0x2
	bl	unlink
	add	x1, sp, #304
	mov	w0, w19
	mov	w2, #110                        // =0x6e
	bl	connect
	tbnz	w0, #31, .LBB0_117
// %bb.116:
	mov	w2, w0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_118
.LBB0_117:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_118:
	adrp	x1, .L.str.68
	add	x1, x1, :lo12:.L.str.68
	bl	printf
	add	x3, sp, #584
	mov	w0, #1                          // =0x1
	mov	w1, #5                          // =0x5
	mov	w2, wzr
	bl	socketpair
	tbnz	w0, #31, .LBB0_120
// %bb.119:
	mov	w2, w0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_121
.LBB0_120:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_121:
	adrp	x1, .L.str.69
	add	x1, x1, :lo12:.L.str.69
	bl	printf
	ldr	w0, [sp, #584]
	adrp	x1, .L.str.70
	add	x1, x1, :lo12:.L.str.70
	mov	w2, #5                          // =0x5
	mov	w3, wzr
	bl	send
	ldr	w0, [sp, #584]
	adrp	x1, .L.str.71
	add	x1, x1, :lo12:.L.str.71
	mov	w2, #6                          // =0x6
	mov	w3, wzr
	bl	send
	ldr	w0, [sp, #588]
	add	x1, sp, #528
	mov	w2, #32                         // =0x20
	mov	w3, wzr
	bl	recv
	tbnz	x0, #63, .LBB0_123
// %bb.122:
	mov	x2, x0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_124
.LBB0_123:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_124:
	adrp	x1, .L.str.72
	add	x1, x1, :lo12:.L.str.72
	bl	printf
	ldr	w0, [sp, #588]
	add	x1, sp, #528
	mov	w2, #32                         // =0x20
	mov	w3, wzr
	bl	recv
	tbnz	x0, #63, .LBB0_126
// %bb.125:
	mov	x2, x0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_127
.LBB0_126:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_127:
	adrp	x1, .L.str.73
	add	x1, x1, :lo12:.L.str.73
	bl	printf
	add	x3, sp, #176
	mov	w0, #1                          // =0x1
	mov	w1, #1                          // =0x1
	mov	w2, wzr
	bl	socketpair
	bl	fork
	cbz	w0, .LBB0_187
// %bb.128:
	str	w0, [sp, #12]                   // 4-byte Folded Spill
	ldr	w0, [sp, #180]
	bl	close
	ldr	w0, [sp, #176]
	add	x1, sp, #592
	mov	w2, #4096                       // =0x1000
	add	x19, sp, #592
	bl	read
	cmp	x0, #1
	b.lt	.LBB0_146
// %bb.129:
	adrp	x8, .LCPI0_5
	adrp	x9, .LCPI0_6
	adrp	x10, .LCPI0_10
	ldr	q0, [x8, :lo12:.LCPI0_5]
	adrp	x8, .LCPI0_7
	mov	x23, #22859                     // =0x594b
	ldr	q10, [x10, :lo12:.LCPI0_10]
	adrp	x10, .LCPI0_9
	movk	x23, #14470, lsl #16
	str	q0, [sp, #96]                   // 16-byte Folded Spill
	ldr	q0, [x9, :lo12:.LCPI0_6]
	adrp	x9, .LCPI0_8
	ldr	q14, [x10, :lo12:.LCPI0_9]
	movk	x23, #50646, lsl #32
	mov	x21, xzr
	str	q0, [sp, #80]                   // 16-byte Folded Spill
	ldr	q0, [x8, :lo12:.LCPI0_7]
	mov	w8, #8                          // =0x8
	dup	v12.2d, x8
	adrp	x8, .LCPI0_1
	mov	x20, xzr
	str	q0, [sp, #64]                   // 16-byte Folded Spill
	ldr	q0, [x9, :lo12:.LCPI0_8]
	mov	w9, #1                          // =0x1
	dup	v11.2d, x9
	adrp	x9, .LCPI0_2
	movk	x23, #13421, lsl #48
	str	q0, [sp, #48]                   // 16-byte Folded Spill
	ldr	q0, [x8, :lo12:.LCPI0_1]
	mov	w24, #5000                      // =0x1388
	movi	v8.8b, #7
	movi	v13.16b, #7
	mov	w28, #16                        // =0x10
	str	q0, [sp, #32]                   // 16-byte Folded Spill
	ldr	q0, [x9, :lo12:.LCPI0_2]
	stp	q14, q12, [sp, #112]            // 32-byte Folded Spill
	str	q0, [sp, #16]                   // 16-byte Folded Spill
	stp	q11, q10, [sp, #144]            // 32-byte Folded Spill
	b	.LBB0_131
.LBB0_130:                              //   in Loop: Header=BB0_131 Depth=1
	ldr	w8, [sp, #176]
	add	x20, x20, x0
	add	x1, sp, #592
	mov	w2, #4096                       // =0x1000
	mov	w0, w8
	bl	read
	movi	v13.16b, #7
	ldp	q11, q10, [sp, #144]            // 32-byte Folded Reload
	ldp	q14, q12, [sp, #112]            // 32-byte Folded Reload
	cmp	x0, #1
	b.lt	.LBB0_147
.LBB0_131:                              // =>This Loop Header: Depth=1
                                        //     Child Loop BB0_139 Depth 2
                                        //     Child Loop BB0_136 Depth 2
                                        //     Child Loop BB0_144 Depth 2
	cmp	x0, #8
	b.hs	.LBB0_133
// %bb.132:                             //   in Loop: Header=BB0_131 Depth=1
	mov	x8, xzr
	mov	x9, x20
	b	.LBB0_143
.LBB0_133:                              //   in Loop: Header=BB0_131 Depth=1
	cmp	x0, #16
	b.hs	.LBB0_138
// %bb.134:                             //   in Loop: Header=BB0_131 Depth=1
	mov	x8, xzr
	mov	x9, x20
.LBB0_135:                              //   in Loop: Header=BB0_131 Depth=1
	movi	v0.2d, #0000000000000000
	dup	v5.2d, x9
	mov	x11, x8
	ldp	q3, q2, [sp, #80]               // 32-byte Folded Reload
	movi	v1.2d, #0000000000000000
	ldp	q6, q4, [sp, #48]               // 32-byte Folded Reload
	movi	v7.2d, #0000000000000000
	and	x8, x0, #0x7ffffffffffffff8
	add	x10, x19, x11
	add	v2.2d, v5.2d, v2.2d
	add	v3.2d, v5.2d, v3.2d
	mov	v0.d[0], x21
	add	v4.2d, v5.2d, v4.2d
	add	v5.2d, v5.2d, v6.2d
	movi	v6.2d, #0000000000000000
	add	x9, x20, x8
	sub	x11, x11, x8
.LBB0_136:                              //   Parent Loop BB0_131 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	fmov	x13, d5
	mov	x14, v4.d[1]
	adds	x11, x11, #8
	mov	x12, v5.d[1]
	fmov	x1, d4
	fmov	x4, d2
	add	v4.2d, v4.2d, v12.2d
	add	v5.2d, v5.2d, v12.2d
	smulh	x15, x13, x23
	smulh	x17, x14, x23
	smulh	x16, x12, x23
	asr	x18, x15, #10
	smulh	x2, x1, x23
	asr	x3, x17, #10
	add	x15, x18, x15, lsr #63
	smulh	x6, x4, x23
	asr	x18, x16, #10
	add	x17, x3, x17, lsr #63
	msub	x13, x15, x24, x13
	add	x15, x18, x16, lsr #63
	mov	x16, v3.d[1]
	asr	x5, x2, #10
	msub	x14, x17, x24, x14
	fmov	x17, d3
	mov	x18, v2.d[1]
	add	x2, x5, x2, lsr #63
	add	v3.2d, v3.2d, v12.2d
	add	v2.2d, v2.2d, v12.2d
	msub	x12, x15, x24, x12
	fmov	d16, x13
	smulh	x15, x16, x23
	smulh	x3, x17, x23
	mov	v16.d[1], x12
	msub	x1, x2, x24, x1
	asr	x5, x15, #10
	smulh	x7, x18, x23
	asr	x2, x3, #10
	add	x15, x5, x15, lsr #63
	add	x2, x2, x3, lsr #63
	msub	x15, x15, x24, x16
	asr	x16, x6, #10
	fmov	d17, x1
	msub	x17, x2, x24, x17
	add	x16, x16, x6, lsr #63
	asr	x2, x7, #10
	msub	x16, x16, x24, x4
	mov	v17.d[1], x14
	add	x13, x2, x7, lsr #63
	msub	x12, x13, x24, x18
	fmov	d18, x17
	mov	v18.d[1], x15
	fmov	d19, x16
	mov	v19.d[1], x12
	tbl	v16.16b, { v16.16b, v17.16b, v18.16b, v19.16b }, v10.16b
	ldr	d17, [x10], #8
	mul	v16.8b, v16.8b, v8.8b
	cmeq	v16.8b, v17.8b, v16.8b
	mvn	v16.8b, v16.8b
	ushll	v16.8h, v16.8b, #0
	ushll2	v17.4s, v16.8h, #0
	ushll	v16.4s, v16.4h, #0
	ushll2	v18.2d, v17.4s, #0
	ushll	v19.2d, v16.2s, #0
	ushll2	v16.2d, v16.4s, #0
	ushll	v17.2d, v17.2s, #0
	and	v18.16b, v18.16b, v11.16b
	and	v19.16b, v19.16b, v11.16b
	and	v16.16b, v16.16b, v11.16b
	and	v17.16b, v17.16b, v11.16b
	add	v7.2d, v7.2d, v18.2d
	add	v1.2d, v1.2d, v16.2d
	add	v0.2d, v0.2d, v19.2d
	add	v6.2d, v6.2d, v17.2d
	b.ne	.LBB0_136
// %bb.137:                             //   in Loop: Header=BB0_131 Depth=1
	add	v0.2d, v0.2d, v6.2d
	add	v1.2d, v1.2d, v7.2d
	cmp	x0, x8
	add	v0.2d, v0.2d, v1.2d
	addp	d0, v0.2d
	fmov	x21, d0
	b.eq	.LBB0_130
	b	.LBB0_143
.LBB0_138:                              //   in Loop: Header=BB0_131 Depth=1
	movi	v0.2d, #0000000000000000
	adrp	x8, .LCPI0_3
	dup	v17.2d, x20
	ldr	q4, [x8, :lo12:.LCPI0_3]
	adrp	x8, .LCPI0_4
	movi	v1.2d, #0000000000000000
	ldp	q3, q2, [sp, #16]               // 32-byte Folded Reload
	ldr	q5, [x8, :lo12:.LCPI0_4]
	ldp	q7, q6, [sp, #80]               // 32-byte Folded Reload
	add	v4.2d, v17.2d, v4.2d
	ldp	q18, q16, [sp, #48]             // 32-byte Folded Reload
	add	v5.2d, v17.2d, v5.2d
	add	v2.2d, v17.2d, v2.2d
	add	v3.2d, v17.2d, v3.2d
	mov	v0.d[0], x21
	add	v6.2d, v17.2d, v6.2d
	add	v7.2d, v17.2d, v7.2d
	movi	v19.2d, #0000000000000000
	add	v16.2d, v17.2d, v16.2d
	add	v17.2d, v17.2d, v18.2d
	movi	v18.2d, #0000000000000000
	movi	v22.2d, #0000000000000000
	movi	v20.2d, #0000000000000000
	movi	v23.2d, #0000000000000000
	movi	v21.2d, #0000000000000000
	and	x8, x0, #0x7ffffffffffffff0
	add	x10, sp, #592
	add	x9, x20, x8
	mov	x11, x8
	stur	x9, [x29, #-56]                 // 8-byte Folded Spill
.LBB0_139:                              //   Parent Loop BB0_131 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	x12, v5.d[1]
	fmov	x14, d5
	subs	x11, x11, #16
	mov	x16, v4.d[1]
	fmov	x17, d4
	mov	x1, v3.d[1]
	fmov	x3, d3
	fmov	x27, d6
	smulh	x13, x14, x23
	smulh	x15, x12, x23
	smulh	x18, x17, x23
	asr	x7, x13, #10
	smulh	x2, x16, x23
	asr	x5, x15, #10
	smulh	x6, x1, x23
	add	x15, x5, x15, lsr #63
	add	x5, x7, x13, lsr #63
	smulh	x4, x3, x23
	asr	x7, x2, #10
	msub	x13, x15, x24, x12
	add	x12, x7, x2, lsr #63
	mov	x2, v17.d[1]
	fmov	x7, d17
	msub	x15, x5, x24, x14
	asr	x14, x18, #10
	mov	x5, v16.d[1]
	add	x14, x14, x18, lsr #63
	asr	x18, x6, #10
	msub	x12, x12, x24, x16
	msub	x16, x14, x24, x17
	asr	x17, x4, #10
	add	x14, x18, x6, lsr #63
	mov	x18, v2.d[1]
	fmov	d24, x15
	add	x17, x17, x4, lsr #63
	msub	x14, x14, x24, x1
	msub	x17, x17, x24, x3
	fmov	x3, d2
	mov	v24.d[1], x13
	fmov	d25, x16
	smulh	x1, x18, x23
	smulh	x4, x3, x23
	mov	v25.d[1], x12
	fmov	d26, x17
	smulh	x19, x5, x23
	asr	x21, x1, #10
	smulh	x6, x2, x23
	mov	v26.d[1], x14
	add	x1, x21, x1, lsr #63
	asr	x21, x4, #10
	smulh	x30, x7, x23
	add	x4, x21, x4, lsr #63
	msub	x18, x1, x24, x18
	asr	x21, x6, #10
	msub	x1, x4, x24, x3
	asr	x4, x19, #10
	add	x6, x21, x6, lsr #63
	asr	x21, x30, #10
	add	x4, x4, x19, lsr #63
	smulh	x9, x27, x23
	add	x3, x21, x30, lsr #63
	fmov	x21, d7
	mov	x30, v6.d[1]
	msub	x4, x4, x24, x5
	fmov	x5, d16
	fmov	d27, x1
	msub	x2, x6, x24, x2
	mov	x6, v7.d[1]
	msub	x3, x3, x24, x7
	mov	v27.d[1], x18
	smulh	x7, x5, x23
	smulh	x19, x6, x23
	tbl	v24.16b, { v24.16b, v25.16b, v26.16b, v27.16b }, v14.16b
	fmov	d28, x3
	ldr	q25, [x10], #16
	smulh	x26, x21, x23
	asr	x22, x7, #10
	smulh	x25, x30, x23
	mov	v28.d[1], x2
	add	x7, x22, x7, lsr #63
	asr	x22, x19, #10
	msub	x5, x7, x24, x5
	asr	x7, x26, #10
	add	x19, x22, x19, lsr #63
	mov	w22, #1                         // =0x1
	add	x7, x7, x26, lsr #63
	msub	x6, x19, x24, x6
	asr	x19, x9, #10
	msub	x7, x7, x24, x21
	add	x9, x19, x9, lsr #63
	asr	x19, x25, #10
	fmov	d29, x5
	msub	x9, x9, x24, x27
	add	x15, x19, x25, lsr #63
	mov	v29.d[1], x4
	msub	x13, x15, x24, x30
	fmov	d30, x7
	mov	v30.d[1], x6
	fmov	d31, x9
	mov	v31.d[1], x13
	tbl	v28.16b, { v28.16b, v29.16b, v30.16b, v31.16b }, v14.16b
	mov	v28.d[1], v24.d[0]
	mul	v24.16b, v28.16b, v13.16b
	dup	v28.2d, x22
	cmeq	v24.16b, v25.16b, v24.16b
	mvn	v24.16b, v24.16b
	ushll2	v25.8h, v24.16b, #0
	ushll	v24.8h, v24.8b, #0
	ushll2	v26.4s, v25.8h, #0
	ushll2	v27.4s, v24.8h, #0
	ushll	v25.4s, v25.4h, #0
	ushll	v24.4s, v24.4h, #0
	ushll2	v29.2d, v26.4s, #0
	ushll2	v30.2d, v27.4s, #0
	ushll2	v31.2d, v25.4s, #0
	ushll	v26.2d, v26.2s, #0
	ushll2	v9.2d, v24.4s, #0
	ushll	v27.2d, v27.2s, #0
	ushll	v25.2d, v25.2s, #0
	ushll	v24.2d, v24.2s, #0
	and	v29.16b, v29.16b, v28.16b
	and	v30.16b, v30.16b, v28.16b
	and	v31.16b, v31.16b, v28.16b
	and	v26.16b, v26.16b, v28.16b
	and	v9.16b, v9.16b, v28.16b
	and	v27.16b, v27.16b, v28.16b
	and	v25.16b, v25.16b, v28.16b
	and	v24.16b, v24.16b, v28.16b
	dup	v28.2d, x28
	add	v21.2d, v21.2d, v29.2d
	add	v20.2d, v20.2d, v31.2d
	add	v18.2d, v18.2d, v30.2d
	add	v23.2d, v23.2d, v26.2d
	add	v19.2d, v19.2d, v27.2d
	add	v1.2d, v1.2d, v9.2d
	add	v22.2d, v22.2d, v25.2d
	add	v0.2d, v0.2d, v24.2d
	add	v7.2d, v7.2d, v28.2d
	add	v16.2d, v16.2d, v28.2d
	add	v17.2d, v17.2d, v28.2d
	add	v6.2d, v6.2d, v28.2d
	add	v5.2d, v5.2d, v28.2d
	add	v4.2d, v4.2d, v28.2d
	add	v3.2d, v3.2d, v28.2d
	add	v2.2d, v2.2d, v28.2d
	b.ne	.LBB0_139
// %bb.140:                             //   in Loop: Header=BB0_131 Depth=1
	add	v0.2d, v0.2d, v22.2d
	add	v2.2d, v19.2d, v23.2d
	cmp	x0, x8
	add	v1.2d, v1.2d, v20.2d
	add	v3.2d, v18.2d, v21.2d
	add	x19, sp, #592
	add	v0.2d, v0.2d, v2.2d
	add	v1.2d, v1.2d, v3.2d
	add	v0.2d, v0.2d, v1.2d
	addp	d0, v0.2d
	fmov	x21, d0
	b.eq	.LBB0_130
// %bb.141:                             //   in Loop: Header=BB0_131 Depth=1
	tbnz	w0, #3, .LBB0_145
// %bb.142:                             //   in Loop: Header=BB0_131 Depth=1
	add	x9, x20, x8
.LBB0_143:                              //   in Loop: Header=BB0_131 Depth=1
	sub	x10, x0, x8
	add	x8, x19, x8
.LBB0_144:                              //   Parent Loop BB0_131 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	smulh	x11, x9, x23
	ldrb	w13, [x8], #1
	lsr	x12, x11, #63
	add	w11, w12, w11, lsr #10
	msub	w11, w11, w24, w9
	add	x9, x9, #1
	lsl	w12, w11, #3
	sub	w11, w12, w11
	cmp	w13, w11, uxtb
	cinc	x21, x21, ne
	subs	x10, x10, #1
	b.ne	.LBB0_144
	b	.LBB0_130
.LBB0_145:                              //   in Loop: Header=BB0_131 Depth=1
	ldur	x9, [x29, #-56]                 // 8-byte Folded Reload
	b	.LBB0_135
.LBB0_146:
	mov	x20, xzr
	mov	x21, xzr
.LBB0_147:
	adrp	x0, .L.str.74
	add	x0, x0, :lo12:.L.str.74
	mov	x1, x20
	mov	x2, x21
	bl	printf
	ldr	w0, [sp, #12]                   // 4-byte Folded Reload
	mov	x1, xzr
	mov	w2, wzr
	bl	waitpid
	adrp	x20, .L.str.75
	add	x20, x20, :lo12:.L.str.75
	add	x2, sp, #592
	mov	w0, #2                          // =0x2
	mov	x1, x20
	str	wzr, [sp, #592]
	str	wzr, [sp, #176]
	add	x22, sp, #592
	bl	inet_pton
	mov	w21, w0
	add	x1, sp, #176
	mov	x0, x20
	bl	inet_aton
	ldr	w8, [sp, #592]
	ldr	w9, [sp, #176]
	adrp	x19, .L.str.81
	add	x19, x19, :lo12:.L.str.81
	mov	w4, w0
	mov	x1, x20
	rev	w3, w8
	rev	w5, w9
	mov	x0, x19
	mov	w2, w21
	bl	printf
	adrp	x20, .L.str.76
	add	x20, x20, :lo12:.L.str.76
	add	x2, sp, #592
	mov	w0, #2                          // =0x2
	mov	x1, x20
	str	wzr, [sp, #592]
	str	wzr, [sp, #176]
	bl	inet_pton
	mov	w21, w0
	add	x1, sp, #176
	mov	x0, x20
	bl	inet_aton
	ldr	w8, [sp, #592]
	ldr	w9, [sp, #176]
	mov	w4, w0
	mov	x0, x19
	mov	x1, x20
	mov	w2, w21
	rev	w3, w8
	rev	w5, w9
	bl	printf
	adrp	x20, .L.str.77
	add	x20, x20, :lo12:.L.str.77
	add	x2, sp, #592
	mov	w0, #2                          // =0x2
	mov	x1, x20
	str	wzr, [sp, #592]
	str	wzr, [sp, #176]
	bl	inet_pton
	mov	w21, w0
	add	x1, sp, #176
	mov	x0, x20
	bl	inet_aton
	ldr	w8, [sp, #592]
	ldr	w9, [sp, #176]
	mov	w4, w0
	mov	x0, x19
	mov	x1, x20
	mov	w2, w21
	rev	w3, w8
	rev	w5, w9
	bl	printf
	adrp	x20, .L.str.78
	add	x20, x20, :lo12:.L.str.78
	add	x2, sp, #592
	mov	w0, #2                          // =0x2
	mov	x1, x20
	str	wzr, [sp, #592]
	str	wzr, [sp, #176]
	bl	inet_pton
	mov	w21, w0
	add	x1, sp, #176
	mov	x0, x20
	bl	inet_aton
	ldr	w8, [sp, #592]
	ldr	w9, [sp, #176]
	mov	w4, w0
	mov	x0, x19
	mov	x1, x20
	mov	w2, w21
	rev	w3, w8
	rev	w5, w9
	bl	printf
	adrp	x20, .L.str.79
	add	x20, x20, :lo12:.L.str.79
	add	x2, sp, #592
	mov	w0, #2                          // =0x2
	mov	x1, x20
	str	wzr, [sp, #592]
	str	wzr, [sp, #176]
	bl	inet_pton
	mov	w21, w0
	add	x1, sp, #176
	mov	x0, x20
	bl	inet_aton
	ldr	w8, [sp, #592]
	ldr	w9, [sp, #176]
	mov	w4, w0
	mov	x0, x19
	mov	x1, x20
	mov	w2, w21
	rev	w3, w8
	rev	w5, w9
	bl	printf
	adrp	x20, .L.str.80
	add	x20, x20, :lo12:.L.str.80
	add	x2, sp, #592
	mov	w0, #2                          // =0x2
	mov	x1, x20
	str	wzr, [sp, #592]
	str	wzr, [sp, #176]
	bl	inet_pton
	mov	w21, w0
	add	x1, sp, #176
	mov	x0, x20
	bl	inet_aton
	ldr	w8, [sp, #592]
	ldr	w9, [sp, #176]
	mov	w4, w0
	mov	x0, x19
	mov	x1, x20
	mov	w2, w21
	rev	w3, w8
	rev	w5, w9
	bl	printf
	mov	x23, xzr
	orr	x22, x22, #0x1
	adrp	x24, .L__const._ZL5namesv.v6
	add	x24, x24, :lo12:.L__const._ZL5namesv.v6
	mov	w25, #45                        // =0x2d
	adrp	x19, .L.str.97
	add	x19, x19, :lo12:.L.str.97
	b	.LBB0_149
.LBB0_148:                              //   in Loop: Header=BB0_149 Depth=1
	add	x3, sp, #592
	mov	x0, x19
	mov	x1, x20
	mov	w2, w21
	bl	printf
	add	x23, x23, #8
	cmp	x23, #120
	b.eq	.LBB0_151
.LBB0_149:                              // =>This Inner Loop Header: Depth=1
	movi	v0.2d, #0000000000000000
	ldr	x20, [x24, x23]
	add	x2, sp, #176
	mov	w0, #10                         // =0xa
	strb	w25, [sp, #592]
	mov	x1, x20
	stur	q0, [x22, #29]
	stp	q0, q0, [x22]
	bl	inet_pton
	mov	w21, w0
	cmp	w0, #1
	b.ne	.LBB0_148
// %bb.150:                             //   in Loop: Header=BB0_149 Depth=1
	add	x1, sp, #176
	add	x2, sp, #592
	mov	w0, #10                         // =0xa
	mov	w3, #46                         // =0x2e
	bl	inet_ntop
	b	.LBB0_148
.LBB0_151:
	mov	w8, #127                        // =0x7f
	add	x1, sp, #488
	add	x2, sp, #528
	movk	w8, #256, lsl #16
	mov	w0, #2                          // =0x2
	mov	w3, #4                          // =0x4
	str	w8, [sp, #488]
	bl	inet_ntop
	cbz	x0, .LBB0_153
// %bb.152:
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	adrp	x1, .L.str.98
	add	x1, x1, :lo12:.L.str.98
	mov	x2, xzr
	b	.LBB0_154
.LBB0_153:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
	adrp	x1, .L.str.98
	add	x1, x1, :lo12:.L.str.98
.LBB0_154:
	bl	printf
	movi	v0.2d, #0000000000000000
	adrp	x8, .LCPI0_11
	adrp	x0, .L.str.99
	add	x0, x0, :lo12:.L.str.99
	ldr	d1, [x8, :lo12:.LCPI0_11]
	adrp	x1, .L.str.100
	add	x1, x1, :lo12:.L.str.100
	add	x2, sp, #176
	add	x3, sp, #432
	str	xzr, [sp, #432]
	stp	q0, q0, [sp, #192]
	str	q0, [sp, #176]
	stur	d1, [sp, #180]
	bl	getaddrinfo
	mov	w1, w0
	adrp	x0, .L.str.101
	add	x0, x0, :lo12:.L.str.101
	bl	printf
	ldr	x20, [sp, #432]
	cbz	x20, .LBB0_158
// %bb.155:
	adrp	x19, .L.str.102
	add	x19, x19, :lo12:.L.str.102
.LBB0_156:                              // =>This Inner Loop Header: Depth=1
	ldr	x0, [x20, #24]
	ldr	w1, [x20, #16]
	add	x2, sp, #592
	add	x4, sp, #304
	mov	w3, #64                         // =0x40
	mov	w5, #32                         // =0x20
	mov	w6, #3                          // =0x3
	bl	getnameinfo
	ldp	w1, w2, [x20, #4]
	ldr	w3, [x20, #12]
	mov	w6, w0
	add	x4, sp, #592
	add	x5, sp, #304
	mov	x0, x19
	bl	printf
	ldr	x20, [x20, #40]
	cbnz	x20, .LBB0_156
// %bb.157:
	ldr	x0, [sp, #432]
	b	.LBB0_159
.LBB0_158:
	mov	x0, xzr
.LBB0_159:
	bl	freeaddrinfo
	adrp	x8, .LCPI0_12
	adrp	x0, .L.str.104
	add	x0, x0, :lo12:.L.str.104
	ldr	d0, [x8, :lo12:.LCPI0_12]
	adrp	x1, .L.str.100
	add	x1, x1, :lo12:.L.str.100
	add	x2, sp, #176
	add	x3, sp, #432
	str	wzr, [sp, #184]
	str	d0, [sp, #176]
	bl	getaddrinfo
	bl	gai_strerror
	bl	puts
	adrp	x0, .L.str.106
	add	x0, x0, :lo12:.L.str.106
	adrp	x1, .L.str.107
	add	x1, x1, :lo12:.L.str.107
	add	x2, sp, #176
	add	x3, sp, #432
	bl	getaddrinfo
	mov	w1, w0
	adrp	x0, .L.str.105
	add	x0, x0, :lo12:.L.str.105
	bl	printf
	ldr	x20, [sp, #432]
	cbz	x20, .LBB0_163
// %bb.160:
	adrp	x19, .L.str.108
	add	x19, x19, :lo12:.L.str.108
.LBB0_161:                              // =>This Inner Loop Header: Depth=1
	ldp	w1, w2, [x20, #4]
	ldp	w3, w4, [x20, #12]
	mov	x0, x19
	bl	printf
	ldr	x20, [x20, #40]
	cbnz	x20, .LBB0_161
// %bb.162:
	ldr	x0, [sp, #432]
	b	.LBB0_164
.LBB0_163:
	mov	x0, xzr
.LBB0_164:
	bl	freeaddrinfo
	mov	w8, #1                          // =0x1
	adrp	x1, .L.str.109
	add	x1, x1, :lo12:.L.str.109
	add	x2, sp, #176
	add	x3, sp, #432
	mov	x0, xzr
	str	w8, [sp, #176]
	str	w8, [sp, #184]
	bl	getaddrinfo
	ldr	x20, [sp, #432]
	cbz	x20, .LBB0_168
// %bb.165:
	adrp	x19, .L.str.110
	add	x19, x19, :lo12:.L.str.110
.LBB0_166:                              // =>This Inner Loop Header: Depth=1
	ldr	x8, [x20, #24]
	ldr	w1, [x20, #4]
	mov	x0, x19
	ldrh	w8, [x8, #2]
	rev	w8, w8
	lsr	w2, w8, #16
	bl	printf
	ldr	x20, [x20, #40]
	cbnz	x20, .LBB0_166
// %bb.167:
	ldr	x0, [sp, #432]
	b	.LBB0_169
.LBB0_168:
	mov	x0, xzr
.LBB0_169:
	bl	freeaddrinfo
	add	x2, sp, #176
	add	x3, sp, #432
	mov	x0, xzr
	mov	x1, xzr
	bl	getaddrinfo
	bl	gai_strerror
	bl	puts
	adrp	x0, .L.str.111
	add	x0, x0, :lo12:.L.str.111
	bl	gethostbyname
	ldp	w2, w3, [x0, #16]
	ldr	x1, [x0]
	adrp	x0, .L.str.112
	add	x0, x0, :lo12:.L.str.112
	bl	printf
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	mov	w1, #2                          // =0x2
	bl	open
	mov	w1, #1                          // =0x1
	bl	listen
	tbnz	w0, #31, .LBB0_171
// %bb.170:
	mov	w2, w0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_172
.LBB0_171:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_172:
	adrp	x1, .L.str.1
	add	x1, x1, :lo12:.L.str.1
	bl	printf
	mov	w0, #77                         // =0x4d
	mov	w1, #1                          // =0x1
	mov	w2, wzr
	bl	socket
	tbnz	w0, #31, .LBB0_174
// %bb.173:
	mov	w2, w0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_175
.LBB0_174:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_175:
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	bl	printf
	mov	w0, #2                          // =0x2
	mov	w1, #1                          // =0x1
	mov	w2, #17                         // =0x11
	bl	socket
	tbnz	w0, #31, .LBB0_177
// %bb.176:
	mov	w2, w0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_178
.LBB0_177:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_178:
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	bl	printf
	mov	w0, #2                          // =0x2
	mov	w1, #1                          // =0x1
	mov	w2, wzr
	bl	socket
	mov	w19, w0
	mov	w0, #99                         // =0x63
	mov	x1, xzr
	mov	w2, wzr
	bl	connect
	tbnz	w0, #31, .LBB0_180
// %bb.179:
	mov	w2, w0
	adrp	x0, .L.str.114
	add	x0, x0, :lo12:.L.str.114
	b	.LBB0_181
.LBB0_180:
	bl	__errno_location
	ldr	w0, [x0]
	bl	strerror
	mov	x2, x0
	adrp	x0, .L.str.113
	add	x0, x0, :lo12:.L.str.113
.LBB0_181:
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	bl	printf
	mov	w0, w19
	bl	close
	mov	w0, wzr
	add	sp, sp, #1, lsl #12             // =4096
	add	sp, sp, #1520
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
	ldr	d14, [sp], #160                 // 8-byte Folded Reload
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
	ret
.LBB0_182:
	.cfi_restore_state
	mov	w0, #2                          // =0x2
	mov	w1, #1                          // =0x1
	mov	w2, wzr
	bl	socket
	add	x1, sp, #176
	mov	w2, #16                         // =0x10
	mov	w19, w0
	bl	connect
	cbnz	w0, .LBB0_193
// %bb.183:
	adrp	x1, .L.str.8
	add	x1, x1, :lo12:.L.str.8
	mov	w0, w19
	bl	fdopen
	adrp	x1, .L.str.9
	add	x1, x1, :lo12:.L.str.9
	adrp	x2, .L.str.10
	add	x2, x2, :lo12:.L.str.10
	mov	x19, x0
	bl	fprintf
	mov	x0, x19
	bl	fflush
	add	x0, sp, #592
	mov	w1, #64                         // =0x40
	mov	x2, x19
	bl	fgets
	cbz	x0, .LBB0_186
// %bb.184:
	adrp	x20, .L.str.11
	add	x20, x20, :lo12:.L.str.11
.LBB0_185:                              // =>This Inner Loop Header: Depth=1
	add	x1, sp, #592
	mov	x0, x20
	bl	printf
	add	x0, sp, #592
	mov	w1, #64                         // =0x40
	mov	x2, x19
	bl	fgets
	cbnz	x0, .LBB0_185
.LBB0_186:
	ldr	x0, [x22, :lo12:stdout]
	bl	fflush
	mov	w0, #7                          // =0x7
	bl	_exit
.LBB0_187:
	ldr	w0, [sp, #176]
	bl	close
	movi	v0.16b, #7
	movi	v1.16b, #112
	adrp	x8, .LCPI0_13
	movi	v2.16b, #32
	ldr	q3, [x8, :lo12:.LCPI0_13]
	mov	x8, #-4992                      // =0xffffffffffffec80
	add	x9, sp, #592
.LBB0_188:                              // =>This Inner Loop Header: Depth=1
	mul	v4.16b, v3.16b, v0.16b
	add	v3.16b, v3.16b, v2.16b
	add	x10, x9, x8
	adds	x8, x8, #32
	add	v5.16b, v4.16b, v1.16b
	str	q4, [x10, #4992]
	str	q5, [x10, #5008]
	b.ne	.LBB0_188
// %bb.189:
	adrp	x8, .LCPI0_14
	mov	w19, #100                       // =0x64
	mov	w20, #5000                      // =0x1388
	ldr	d0, [x8, :lo12:.LCPI0_14]
	str	d0, [sp, #5584]
.LBB0_190:                              // =>This Inner Loop Header: Depth=1
	ldr	w0, [sp, #180]
	add	x1, sp, #592
	mov	w2, #5000                       // =0x1388
	bl	write
	cmp	x0, x20
	b.ne	.LBB0_193
// %bb.191:                             //   in Loop: Header=BB0_190 Depth=1
	subs	w19, w19, #1
	b.ne	.LBB0_190
// %bb.192:
	mov	w0, wzr
	bl	_exit
.LBB0_193:
	mov	w0, #1                          // =0x1
	bl	_exit
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"/dev/null"
	.size	.L.str, 10

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"no socket"
	.size	.L.str.1, 10

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"family"
	.size	.L.str.2, 7

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"protocol"
	.size	.L.str.3, 9

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"bad number"
	.size	.L.str.4, 11

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"bind"
	.size	.L.str.5, 5

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"listen"
	.size	.L.str.6, 7

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"named %d %s %d\n"
	.size	.L.str.7, 16

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"r+"
	.size	.L.str.8, 3

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"GET /%s\n"
	.size	.L.str.9, 9

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"hello"
	.size	.L.str.10, 6

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"child: %s"
	.size	.L.str.11, 10

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"from %s %d\n"
	.size	.L.str.12, 12

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"server: %ld %s"
	.size	.L.str.13, 15

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"one\ntwo\n"
	.size	.L.str.14, 9

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"shutdown %d left %d\n"
	.size	.L.str.15, 21

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"end"
	.size	.L.str.16, 4

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"refused"
	.size	.L.str.17, 8

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"nobody"
	.size	.L.str.18, 7

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"taken"
	.size	.L.str.19, 6

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"under way"
	.size	.L.str.20, 10

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"poll %d %x %x\n"
	.size	.L.str.21, 15

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"error %d\n"
	.size	.L.str.22, 10

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"nothing yet"
	.size	.L.str.23, 12

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"cloexec %d\n"
	.size	.L.str.24, 12

	.type	.L__const._ZL7waitingv.limit,@object // @__const._ZL7waitingv.limit
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	3, 0x0
.L__const._ZL7waitingv.limit:
	.xword	0                               // 0x0
	.xword	20000                           // 0x4e20
	.size	.L__const._ZL7waitingv.limit, 16

	.type	.L.str.25,@object               // @.str.25
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.25:
	.asciz	"too late"
	.size	.L.str.25, 9

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	"abcdef"
	.size	.L.str.26, 7

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"peek"
	.size	.L.str.27, 5

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"whole"
	.size	.L.str.28, 6

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"%.6s\n"
	.size	.L.str.29, 6

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"poll %d"
	.size	.L.str.30, 8

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	" %x\n"
	.size	.L.str.31, 5

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	"x"
	.size	.L.str.32, 2

	.type	.L.str.33,@object               // @.str.33
.L.str.33:
	.asciz	"broken"
	.size	.L.str.33, 7

	.type	.L.str.34,@object               // @.str.34
.L.str.34:
	.asciz	"kind %d listens %d\n"
	.size	.L.str.34, 20

	.type	.L.str.35,@object               // @.str.35
.L.str.35:
	.asciz	"no delay %d\n"
	.size	.L.str.35, 13

	.type	.L.str.36,@object               // @.str.36
.L.str.36:
	.asciz	"sendto"
	.size	.L.str.36, 7

	.type	.L.str.37,@object               // @.str.37
.L.str.37:
	.asciz	"ping!"
	.size	.L.str.37, 6

	.type	.L.str.38,@object               // @.str.38
.L.str.38:
	.asciz	"empty"
	.size	.L.str.38, 6

	.type	.L.str.39,@object               // @.str.39
.L.str.39:
	.zero	1
	.size	.L.str.39, 1

	.type	.L.str.40,@object               // @.str.40
.L.str.40:
	.asciz	"cut"
	.size	.L.str.40, 4

	.type	.L.str.41,@object               // @.str.41
.L.str.41:
	.asciz	"%s from %s\n"
	.size	.L.str.41, 12

	.type	.L.str.42,@object               // @.str.42
.L.str.42:
	.asciz	"none"
	.size	.L.str.42, 5

	.type	.L.str.43,@object               // @.str.43
.L.str.43:
	.asciz	"reply"
	.size	.L.str.43, 6

	.type	.L.str.44,@object               // @.str.44
.L.str.44:
	.asciz	"pong"
	.size	.L.str.44, 5

	.type	.L.str.45,@object               // @.str.45
.L.str.45:
	.asciz	"got"
	.size	.L.str.45, 4

	.type	.L.str.46,@object               // @.str.46
.L.str.46:
	.asciz	"unconnected"
	.size	.L.str.46, 12

	.type	.L.str.47,@object               // @.str.47
.L.str.47:
	.asciz	"connect"
	.size	.L.str.47, 8

	.type	.L.str.48,@object               // @.str.48
.L.str.48:
	.asciz	"send"
	.size	.L.str.48, 5

	.type	.L.str.49,@object               // @.str.49
.L.str.49:
	.asciz	"xyz"
	.size	.L.str.49, 4

	.type	.L.str.50,@object               // @.str.50
.L.str.50:
	.asciz	"gone"
	.size	.L.str.50, 5

	.type	.L.str.51,@object               // @.str.51
.L.str.51:
	.asciz	"pair"
	.size	.L.str.51, 5

	.type	.L.str.52,@object               // @.str.52
.L.str.52:
	.asciz	"sendmsg"
	.size	.L.str.52, 8

	.type	.L.str.53,@object               // @.str.53
.L.str.53:
	.asciz	"recvmsg"
	.size	.L.str.53, 8

	.type	.L.str.54,@object               // @.str.54
.L.str.54:
	.asciz	"rights %d %c\n"
	.size	.L.str.54, 14

	.type	.L.str.55,@object               // @.str.55
.L.str.55:
	.asciz	"through"
	.size	.L.str.55, 8

	.type	.L.str.56,@object               // @.str.56
.L.str.56:
	.asciz	"pipe"
	.size	.L.str.56, 5

	.type	.L.str.57,@object               // @.str.57
.L.str.57:
	.asciz	"closed"
	.size	.L.str.57, 7

	.type	.L.str.58,@object               // @.str.58
.L.str.58:
	.asciz	"peer %d\n"
	.size	.L.str.58, 9

	.type	.L.str.59,@object               // @.str.59
.L.str.59:
	.asciz	"socket %d\n"
	.size	.L.str.59, 11

	.type	.L.str.60,@object               // @.str.60
.L.str.60:
	.asciz	"seek"
	.size	.L.str.60, 5

	.type	.L.str.61,@object               // @.str.61
.L.str.61:
	.asciz	"/tmp/lasm-socket-%d"
	.size	.L.str.61, 20

	.type	.L.str.62,@object               // @.str.62
.L.str.62:
	.asciz	"file %d\n"
	.size	.L.str.62, 9

	.type	.L.str.63,@object               // @.str.63
.L.str.63:
	.asciz	"too early"
	.size	.L.str.63, 10

	.type	.L.str.64,@object               // @.str.64
.L.str.64:
	.asciz	"over a file"
	.size	.L.str.64, 12

	.type	.L.str.65,@object               // @.str.65
.L.str.65:
	.asciz	"select"
	.size	.L.str.65, 7

	.type	.L.str.66,@object               // @.str.66
.L.str.66:
	.asciz	"read"
	.size	.L.str.66, 5

	.type	.L.str.67,@object               // @.str.67
.L.str.67:
	.asciz	"in use"
	.size	.L.str.67, 7

	.type	.L.str.68,@object               // @.str.68
.L.str.68:
	.asciz	"unlinked"
	.size	.L.str.68, 9

	.type	.L.str.69,@object               // @.str.69
.L.str.69:
	.asciz	"packets"
	.size	.L.str.69, 8

	.type	.L.str.70,@object               // @.str.70
.L.str.70:
	.asciz	"first"
	.size	.L.str.70, 6

	.type	.L.str.71,@object               // @.str.71
.L.str.71:
	.asciz	"second"
	.size	.L.str.71, 7

	.type	.L.str.72,@object               // @.str.72
.L.str.72:
	.asciz	"one"
	.size	.L.str.72, 4

	.type	.L.str.73,@object               // @.str.73
.L.str.73:
	.asciz	"two"
	.size	.L.str.73, 4

	.type	.L.str.74,@object               // @.str.74
.L.str.74:
	.asciz	"much %ld wrong %ld\n"
	.size	.L.str.74, 20

	.type	.L.str.75,@object               // @.str.75
.L.str.75:
	.asciz	"1.2.3.4"
	.size	.L.str.75, 8

	.type	.L.str.76,@object               // @.str.76
.L.str.76:
	.asciz	"1.2.3"
	.size	.L.str.76, 6

	.type	.L.str.77,@object               // @.str.77
.L.str.77:
	.asciz	"01.2.3.4"
	.size	.L.str.77, 9

	.type	.L.str.78,@object               // @.str.78
.L.str.78:
	.asciz	"256.1.1.1"
	.size	.L.str.78, 10

	.type	.L.str.79,@object               // @.str.79
.L.str.79:
	.asciz	"1.2.3.4x"
	.size	.L.str.79, 9

	.type	.L.str.80,@object               // @.str.80
.L.str.80:
	.asciz	"0.0.0.0"
	.size	.L.str.80, 8

	.type	.L.str.81,@object               // @.str.81
.L.str.81:
	.asciz	"%s %d %08x %d %08x\n"
	.size	.L.str.81, 20

	.type	.L.str.82,@object               // @.str.82
.L.str.82:
	.asciz	"::"
	.size	.L.str.82, 3

	.type	.L.str.83,@object               // @.str.83
.L.str.83:
	.asciz	"::1"
	.size	.L.str.83, 4

	.type	.L.str.84,@object               // @.str.84
.L.str.84:
	.asciz	"1::"
	.size	.L.str.84, 4

	.type	.L.str.85,@object               // @.str.85
.L.str.85:
	.asciz	"2001:db8::ff00:42:8329"
	.size	.L.str.85, 23

	.type	.L.str.86,@object               // @.str.86
.L.str.86:
	.asciz	"::ffff:1.2.3.4"
	.size	.L.str.86, 15

	.type	.L.str.87,@object               // @.str.87
.L.str.87:
	.asciz	"1:2:3:4:5:6:7:8"
	.size	.L.str.87, 16

	.type	.L.str.88,@object               // @.str.88
.L.str.88:
	.asciz	"1:0:0:2:0:0:0:3"
	.size	.L.str.88, 16

	.type	.L.str.89,@object               // @.str.89
.L.str.89:
	.asciz	"1:2:3:4:5:6:7"
	.size	.L.str.89, 14

	.type	.L.str.90,@object               // @.str.90
.L.str.90:
	.asciz	"1::2::3"
	.size	.L.str.90, 8

	.type	.L.str.91,@object               // @.str.91
.L.str.91:
	.asciz	":1"
	.size	.L.str.91, 3

	.type	.L.str.92,@object               // @.str.92
.L.str.92:
	.asciz	"1:"
	.size	.L.str.92, 3

	.type	.L.str.93,@object               // @.str.93
.L.str.93:
	.asciz	"12345::"
	.size	.L.str.93, 8

	.type	.L.str.94,@object               // @.str.94
.L.str.94:
	.asciz	"::1.2.3.4"
	.size	.L.str.94, 10

	.type	.L.str.95,@object               // @.str.95
.L.str.95:
	.asciz	"1:2:3:4:5:6:7::"
	.size	.L.str.95, 16

	.type	.L.str.96,@object               // @.str.96
.L.str.96:
	.asciz	"fe80::1%lo"
	.size	.L.str.96, 11

	.type	.L__const._ZL5namesv.v6,@object // @__const._ZL5namesv.v6
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.L__const._ZL5namesv.v6:
	.xword	.L.str.82
	.xword	.L.str.83
	.xword	.L.str.84
	.xword	.L.str.85
	.xword	.L.str.86
	.xword	.L.str.87
	.xword	.L.str.88
	.xword	.L.str.89
	.xword	.L.str.90
	.xword	.L.str.91
	.xword	.L.str.92
	.xword	.L.str.93
	.xword	.L.str.94
	.xword	.L.str.95
	.xword	.L.str.96
	.size	.L__const._ZL5namesv.v6, 120

	.type	.L.str.97,@object               // @.str.97
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.97:
	.asciz	"%s %d %s\n"
	.size	.L.str.97, 10

	.type	.L.str.98,@object               // @.str.98
.L.str.98:
	.asciz	"room"
	.size	.L.str.98, 5

	.type	.L.str.99,@object               // @.str.99
.L.str.99:
	.asciz	"localhost"
	.size	.L.str.99, 10

	.type	.L.str.100,@object              // @.str.100
.L.str.100:
	.asciz	"80"
	.size	.L.str.100, 3

	.type	.L.str.101,@object              // @.str.101
.L.str.101:
	.asciz	"info %d\n"
	.size	.L.str.101, 9

	.type	.L.str.102,@object              // @.str.102
.L.str.102:
	.asciz	"%d %d %d %s %s %d\n"
	.size	.L.str.102, 19

	.type	.L.str.104,@object              // @.str.104
.L.str.104:
	.asciz	"example"
	.size	.L.str.104, 8

	.type	.L.str.105,@object              // @.str.105
.L.str.105:
	.asciz	"%d\n"
	.size	.L.str.105, 4

	.type	.L.str.106,@object              // @.str.106
.L.str.106:
	.asciz	"10.1.2.3"
	.size	.L.str.106, 9

	.type	.L.str.107,@object              // @.str.107
.L.str.107:
	.asciz	"1234"
	.size	.L.str.107, 5

	.type	.L.str.108,@object              // @.str.108
.L.str.108:
	.asciz	"%d %d %d %d\n"
	.size	.L.str.108, 13

	.type	.L.str.109,@object              // @.str.109
.L.str.109:
	.asciz	"8080"
	.size	.L.str.109, 5

	.type	.L.str.110,@object              // @.str.110
.L.str.110:
	.asciz	"%d %d\n"
	.size	.L.str.110, 7

	.type	.L.str.111,@object              // @.str.111
.L.str.111:
	.asciz	"127.0.0.1"
	.size	.L.str.111, 10

	.type	.L.str.112,@object              // @.str.112
.L.str.112:
	.asciz	"%s %d %d\n"
	.size	.L.str.112, 10

	.type	.L.str.113,@object              // @.str.113
.L.str.113:
	.asciz	"%s: %s\n"
	.size	.L.str.113, 8

	.type	.L.str.114,@object              // @.str.114
.L.str.114:
	.asciz	"%s: %ld\n"
	.size	.L.str.114, 9

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig

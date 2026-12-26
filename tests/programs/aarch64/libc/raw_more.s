# exit: 0
	.text
	.file	"raw_more.cpp"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          // -- Begin function main
.LCPI0_0:
	.xword	0                               // 0x0
	.xword	65536                           // 0x10000
	.text
	.globl	main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-96]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 96
	str	x28, [sp, #16]                  // 8-byte Folded Spill
	stp	x26, x25, [sp, #32]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #48]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 96
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w24, -48
	.cfi_offset w25, -56
	.cfi_offset w26, -64
	.cfi_offset w28, -80
	.cfi_offset w30, -88
	.cfi_offset w29, -96
	.cfi_remember_state
	sub	sp, sp, #544
	mov	w8, #1                          // =0x1
	mov	w9, #2                          // =0x2
	sub	x1, x29, #104
	stur	w8, [x29, #-104]
	mov	w8, #3                          // =0x3
	sub	x2, x29, #152
	sub	x3, x29, #32
	mov	w0, #148                        // =0x94
	stur	w9, [x29, #-152]
	stur	w8, [x29, #-32]
	bl	syscall
	tbnz	x0, #63, .LBB0_2
// %bb.1:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str
	add	x1, x1, :lo12:.L.str
	bl	printf
	b	.LBB0_3
.LBB0_2:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str
	add	x1, x1, :lo12:.L.str
	bl	printf
.LBB0_3:
	ldur	w19, [x29, #-104]
	bl	getuid
	ldur	w8, [x29, #-152]
	ldur	w9, [x29, #-104]
	cmp	w19, w0
	ldur	w10, [x29, #-32]
	cset	w1, eq
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	cmp	w8, w9
	cset	w2, eq
	cmp	w10, w9
	cset	w3, eq
	bl	printf
	bl	getuid
	mov	w2, w0
	mov	w0, #145                        // =0x91
	mov	w1, #-1                         // =0xffffffff
	bl	syscall
	tbnz	x0, #63, .LBB0_5
// %bb.4:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	bl	printf
	b	.LBB0_6
.LBB0_5:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	bl	printf
.LBB0_6:
	bl	getgid
	mov	w3, w0
	mov	w0, #149                        // =0x95
	mov	w1, #-1                         // =0xffffffff
	mov	w2, #-1                         // =0xffffffff
	bl	syscall
	tbnz	x0, #63, .LBB0_8
// %bb.7:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	bl	printf
	b	.LBB0_9
.LBB0_8:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	bl	printf
.LBB0_9:
	mov	w0, #147                        // =0x93
	mov	w1, wzr
	mov	w2, wzr
	mov	w3, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_11
// %bb.10:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	bl	printf
	b	.LBB0_12
.LBB0_11:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	bl	printf
.LBB0_12:
	mov	w0, #151                        // =0x97
	mov	w1, #-1                         // =0xffffffff
	bl	syscall
	tbnz	x0, #63, .LBB0_14
// %bb.13:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	bl	printf
	b	.LBB0_15
.LBB0_14:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	bl	printf
.LBB0_15:
	mov	w0, #158                        // =0x9e
	mov	w1, wzr
	mov	w2, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_17
// %bb.16:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.6
	add	x1, x1, :lo12:.L.str.6
	bl	printf
	b	.LBB0_18
.LBB0_17:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.6
	add	x1, x1, :lo12:.L.str.6
	bl	printf
.LBB0_18:
	mov	w0, #159                        // =0x9f
	mov	w1, wzr
	mov	w2, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_20
// %bb.19:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.7
	add	x1, x1, :lo12:.L.str.7
	bl	printf
	b	.LBB0_21
.LBB0_20:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.7
	add	x1, x1, :lo12:.L.str.7
	bl	printf
.LBB0_21:
	mov	w8, #1314                       // =0x522
	adrp	x9, .L__const._ZL6peoplev.sets
	add	x9, x9, :lo12:.L__const._ZL6peoplev.sets
	movk	w8, #8200, lsl #16
	ldr	q0, [x9]
	mov	x1, sp
	str	x8, [sp]
	mov	x8, #9                          // =0x9
	add	x2, sp, #192
	movk	x8, #9, lsl #32
	mov	w0, #90                         // =0x5a
	str	q0, [sp, #192]
	str	x8, [sp, #208]
	bl	syscall
	tbnz	x0, #63, .LBB0_23
// %bb.22:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.8
	add	x1, x1, :lo12:.L.str.8
	bl	printf
	b	.LBB0_24
.LBB0_23:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.8
	add	x1, x1, :lo12:.L.str.8
	bl	printf
.LBB0_24:
	ldp	w1, w2, [sp, #192]
	adrp	x0, .L.str.9
	add	x0, x0, :lo12:.L.str.9
	bl	printf
	mov	w8, #5                          // =0x5
	mov	x1, sp
	add	x2, sp, #192
	mov	w0, #90                         // =0x5a
	str	w8, [sp]
	bl	syscall
	tbnz	x0, #63, .LBB0_26
// %bb.25:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.8
	add	x1, x1, :lo12:.L.str.8
	bl	printf
	b	.LBB0_27
.LBB0_26:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.8
	add	x1, x1, :lo12:.L.str.8
	bl	printf
.LBB0_27:
	ldr	w1, [sp]
	adrp	x0, .L.str.10
	add	x0, x0, :lo12:.L.str.10
	bl	printf
	mov	w0, #141                        // =0x8d
	mov	w1, wzr
	mov	w2, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_29
// %bb.28:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.13
	add	x1, x1, :lo12:.L.str.13
	bl	printf
	b	.LBB0_30
.LBB0_29:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.13
	add	x1, x1, :lo12:.L.str.13
	bl	printf
.LBB0_30:
	mov	w0, #140                        // =0x8c
	mov	w1, wzr
	mov	w2, wzr
	mov	w3, #3                          // =0x3
	bl	syscall
	tbnz	x0, #63, .LBB0_32
// %bb.31:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.14
	add	x1, x1, :lo12:.L.str.14
	bl	printf
	b	.LBB0_33
.LBB0_32:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.14
	add	x1, x1, :lo12:.L.str.14
	bl	printf
.LBB0_33:
	mov	w0, #141                        // =0x8d
	mov	w1, wzr
	mov	w2, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_35
// %bb.34:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.13
	add	x1, x1, :lo12:.L.str.13
	bl	printf
	b	.LBB0_36
.LBB0_35:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.13
	add	x1, x1, :lo12:.L.str.13
	bl	printf
.LBB0_36:
	mov	w0, #140                        // =0x8c
	mov	w1, wzr
	mov	w2, wzr
	mov	w3, #-5                         // =0xfffffffb
	bl	syscall
	tbnz	x0, #63, .LBB0_38
// %bb.37:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.14
	add	x1, x1, :lo12:.L.str.14
	bl	printf
	b	.LBB0_39
.LBB0_38:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.14
	add	x1, x1, :lo12:.L.str.14
	bl	printf
.LBB0_39:
	mov	w0, #140                        // =0x8c
	mov	w1, #7                          // =0x7
	mov	w2, wzr
	mov	w3, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_41
// %bb.40:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.14
	add	x1, x1, :lo12:.L.str.14
	bl	printf
	b	.LBB0_42
.LBB0_41:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.14
	add	x1, x1, :lo12:.L.str.14
	bl	printf
.LBB0_42:
	mov	w8, #9                          // =0x9
	mov	w0, #120                        // =0x78
	mov	w1, wzr
	str	w8, [sp]
	bl	syscall
	tbnz	x0, #63, .LBB0_44
// %bb.43:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.15
	add	x1, x1, :lo12:.L.str.15
	bl	printf
	b	.LBB0_45
.LBB0_44:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.15
	add	x1, x1, :lo12:.L.str.15
	bl	printf
.LBB0_45:
	mov	x2, sp
	mov	w0, #121                        // =0x79
	mov	w1, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_47
// %bb.46:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.16
	add	x1, x1, :lo12:.L.str.16
	bl	printf
	b	.LBB0_48
.LBB0_47:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.16
	add	x1, x1, :lo12:.L.str.16
	bl	printf
.LBB0_48:
	ldr	w1, [sp]
	adrp	x0, .L.str.17
	add	x0, x0, :lo12:.L.str.17
	bl	printf
	mov	w0, #125                        // =0x7d
	mov	w1, #1                          // =0x1
	bl	syscall
	tbnz	x0, #63, .LBB0_50
// %bb.49:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.18
	add	x1, x1, :lo12:.L.str.18
	bl	printf
	b	.LBB0_51
.LBB0_50:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.18
	add	x1, x1, :lo12:.L.str.18
	bl	printf
.LBB0_51:
	mov	w0, #126                        // =0x7e
	mov	w1, #2                          // =0x2
	bl	syscall
	tbnz	x0, #63, .LBB0_53
// %bb.52:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.19
	add	x1, x1, :lo12:.L.str.19
	bl	printf
	b	.LBB0_54
.LBB0_53:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.19
	add	x1, x1, :lo12:.L.str.19
	bl	printf
.LBB0_54:
	mov	w0, #125                        // =0x7d
	mov	w1, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_56
// %bb.55:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.18
	add	x1, x1, :lo12:.L.str.18
	bl	printf
	b	.LBB0_57
.LBB0_56:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.18
	add	x1, x1, :lo12:.L.str.18
	bl	printf
.LBB0_57:
	mov	w0, #125                        // =0x7d
	mov	w1, #77                         // =0x4d
	bl	syscall
	tbnz	x0, #63, .LBB0_59
// %bb.58:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.18
	add	x1, x1, :lo12:.L.str.18
	bl	printf
	b	.LBB0_60
.LBB0_59:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.18
	add	x1, x1, :lo12:.L.str.18
	bl	printf
.LBB0_60:
	mov	w8, #5                          // =0x5
	mov	x3, sp
	mov	w0, #119                        // =0x77
	mov	w1, wzr
	mov	w2, wzr
	str	w8, [sp]
	bl	syscall
	tbnz	x0, #63, .LBB0_62
// %bb.61:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.20
	add	x1, x1, :lo12:.L.str.20
	bl	printf
	b	.LBB0_63
.LBB0_62:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.20
	add	x1, x1, :lo12:.L.str.20
	bl	printf
.LBB0_63:
	mov	x3, sp
	mov	w0, #119                        // =0x77
	mov	w1, wzr
	mov	w2, #1                          // =0x1
	bl	syscall
	tbnz	x0, #63, .LBB0_65
// %bb.64:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.20
	add	x1, x1, :lo12:.L.str.20
	bl	printf
	b	.LBB0_66
.LBB0_65:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.20
	add	x1, x1, :lo12:.L.str.20
	bl	printf
.LBB0_66:
	mov	x3, sp
	mov	w0, #119                        // =0x77
	mov	w1, wzr
	mov	w2, #3                          // =0x3
	str	wzr, [sp]
	bl	syscall
	tbnz	x0, #63, .LBB0_68
// %bb.67:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.20
	add	x1, x1, :lo12:.L.str.20
	bl	printf
	b	.LBB0_69
.LBB0_68:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.20
	add	x1, x1, :lo12:.L.str.20
	bl	printf
.LBB0_69:
	mov	w0, #120                        // =0x78
	mov	w1, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_71
// %bb.70:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.15
	add	x1, x1, :lo12:.L.str.15
	bl	printf
	b	.LBB0_72
.LBB0_71:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.15
	add	x1, x1, :lo12:.L.str.15
	bl	printf
.LBB0_72:
	movi	v0.2d, #0000000000000000
	add	x3, sp, #192
	mov	w0, #123                        // =0x7b
	mov	w1, wzr
	mov	w2, #128                        // =0x80
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #224]
	stp	q0, q0, [sp, #256]
	stp	q0, q0, [sp, #288]
	bl	syscall
	ldr	x8, [sp, #192]
	cmp	x0, #0
	adrp	x0, .L.str.21
	add	x0, x0, :lo12:.L.str.21
	cset	w1, gt
	cmp	x8, #0
	cset	w2, ne
	bl	printf
	add	x3, sp, #192
	mov	w0, #122                        // =0x7a
	mov	w1, wzr
	mov	w2, #128                        // =0x80
	bl	syscall
	tbnz	x0, #63, .LBB0_74
// %bb.73:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.22
	add	x1, x1, :lo12:.L.str.22
	bl	printf
	b	.LBB0_75
.LBB0_74:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.22
	add	x1, x1, :lo12:.L.str.22
	bl	printf
.LBB0_75:
	movi	v0.2d, #0000000000000000
	add	x3, sp, #192
	mov	w0, #122                        // =0x7a
	mov	w1, wzr
	mov	w2, #128                        // =0x80
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #224]
	stp	q0, q0, [sp, #256]
	stp	q0, q0, [sp, #288]
	bl	syscall
	tbnz	x0, #63, .LBB0_77
// %bb.76:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.22
	add	x1, x1, :lo12:.L.str.22
	bl	printf
	b	.LBB0_78
.LBB0_77:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.22
	add	x1, x1, :lo12:.L.str.22
	bl	printf
.LBB0_78:
	add	x3, sp, #192
	mov	w0, #123                        // =0x7b
	mov	w1, wzr
	mov	w2, #3                          // =0x3
	bl	syscall
	tbnz	x0, #63, .LBB0_80
// %bb.79:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.23
	add	x1, x1, :lo12:.L.str.23
	bl	printf
	b	.LBB0_81
.LBB0_80:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.23
	add	x1, x1, :lo12:.L.str.23
	bl	printf
.LBB0_81:
	mov	w8, #65535                      // =0xffff
	sub	x1, x29, #104
	mov	w0, #168                        // =0xa8
	mov	w2, wzr
	mov	w3, wzr
	stur	w8, [x29, #-104]
	bl	syscall
	tbnz	x0, #63, .LBB0_83
// %bb.82:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.24
	add	x1, x1, :lo12:.L.str.24
	bl	printf
	b	.LBB0_84
.LBB0_83:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.24
	add	x1, x1, :lo12:.L.str.24
	bl	printf
.LBB0_84:
	ldur	w8, [x29, #-104]
	mov	w9, #65535                      // =0xffff
	adrp	x0, .L.str.25
	add	x0, x0, :lo12:.L.str.25
	cmp	w8, w9
	cset	w1, lo
	bl	printf
	adrp	x2, .L.str.27
	add	x2, x2, :lo12:.L.str.27
	mov	w0, #167                        // =0xa7
	mov	w1, #15                         // =0xf
	mov	w3, wzr
	mov	w4, wzr
	mov	w5, wzr
	stp	xzr, xzr, [sp, #192]
	strb	wzr, [sp, #208]
	bl	syscall
	tbnz	x0, #63, .LBB0_86
// %bb.85:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.26
	add	x1, x1, :lo12:.L.str.26
	bl	printf
	b	.LBB0_87
.LBB0_86:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.26
	add	x1, x1, :lo12:.L.str.26
	bl	printf
.LBB0_87:
	add	x2, sp, #192
	mov	w0, #167                        // =0xa7
	mov	w1, #16                         // =0x10
	mov	w3, wzr
	mov	w4, wzr
	mov	w5, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_89
// %bb.88:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.26
	add	x1, x1, :lo12:.L.str.26
	bl	printf
	b	.LBB0_90
.LBB0_89:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.26
	add	x1, x1, :lo12:.L.str.26
	bl	printf
.LBB0_90:
	adrp	x0, .L.str.28
	add	x0, x0, :lo12:.L.str.28
	add	x1, sp, #192
	bl	printf
	mov	w8, #5                          // =0x5
	mov	w0, #167                        // =0xa7
	mov	w1, #1                          // =0x1
	mov	w2, #10                         // =0xa
	mov	w3, wzr
	mov	w4, wzr
	mov	w5, wzr
	str	w8, [sp]
	bl	syscall
	tbnz	x0, #63, .LBB0_92
// %bb.91:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.26
	add	x1, x1, :lo12:.L.str.26
	bl	printf
	b	.LBB0_93
.LBB0_92:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.26
	add	x1, x1, :lo12:.L.str.26
	bl	printf
.LBB0_93:
	mov	x2, sp
	mov	w0, #167                        // =0xa7
	mov	w1, #2                          // =0x2
	mov	w3, wzr
	mov	w4, wzr
	mov	w5, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_95
// %bb.94:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.26
	add	x1, x1, :lo12:.L.str.26
	bl	printf
	b	.LBB0_96
.LBB0_95:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.26
	add	x1, x1, :lo12:.L.str.26
	bl	printf
.LBB0_96:
	ldr	w1, [sp]
	adrp	x0, .L.str.29
	add	x0, x0, :lo12:.L.str.29
	bl	printf
	mov	w0, #167                        // =0xa7
	mov	w1, #38                         // =0x26
	mov	w2, #1                          // =0x1
	mov	w3, wzr
	mov	w4, wzr
	mov	w5, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_98
// %bb.97:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.26
	add	x1, x1, :lo12:.L.str.26
	bl	printf
	b	.LBB0_99
.LBB0_98:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.26
	add	x1, x1, :lo12:.L.str.26
	bl	printf
.LBB0_99:
	mov	w0, #167                        // =0xa7
	mov	w1, #39                         // =0x27
	mov	w2, wzr
	mov	w3, wzr
	mov	w4, wzr
	mov	w5, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_101
// %bb.100:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.26
	add	x1, x1, :lo12:.L.str.26
	bl	printf
	b	.LBB0_102
.LBB0_101:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.26
	add	x1, x1, :lo12:.L.str.26
	bl	printf
.LBB0_102:
	mov	w0, #167                        // =0xa7
	mov	w1, #30                         // =0x1e
	mov	w2, wzr
	mov	w3, wzr
	mov	w4, wzr
	mov	w5, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_104
// %bb.103:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.26
	add	x1, x1, :lo12:.L.str.26
	bl	printf
	b	.LBB0_105
.LBB0_104:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.26
	add	x1, x1, :lo12:.L.str.26
	bl	printf
.LBB0_105:
	mov	w0, #167                        // =0xa7
	mov	w1, #9999                       // =0x270f
	mov	w2, wzr
	mov	w3, wzr
	mov	w4, wzr
	mov	w5, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_107
// %bb.106:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.26
	add	x1, x1, :lo12:.L.str.26
	bl	printf
	b	.LBB0_108
.LBB0_107:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.26
	add	x1, x1, :lo12:.L.str.26
	bl	printf
.LBB0_108:
	mov	w0, #92                         // =0x5c
	mov	w1, #-1                         // =0xffffffff
	bl	syscall
	tbnz	x0, #63, .LBB0_110
// %bb.109:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.30
	add	x1, x1, :lo12:.L.str.30
	bl	printf
	b	.LBB0_111
.LBB0_110:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.30
	add	x1, x1, :lo12:.L.str.30
	bl	printf
.LBB0_111:
	mov	x0, xzr
	mov	w1, #8192                       // =0x2000
	mov	w2, #3                          // =0x3
	mov	w3, #34                         // =0x22
	mov	w4, #-1                         // =0xffffffff
	mov	x5, xzr
	bl	mmap
	mov	x19, x0
	mov	w8, #4096                       // =0x1000
	mov	w9, #1                          // =0x1
	strb	w9, [x0, x8]
	sub	x3, x29, #104
	mov	x1, x19
	strb	w9, [x0]
	mov	w0, #232                        // =0xe8
	mov	w2, #8192                       // =0x2000
	sturh	wzr, [x29, #-104]
	bl	syscall
	tbnz	x0, #63, .LBB0_113
// %bb.112:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.31
	add	x1, x1, :lo12:.L.str.31
	bl	printf
	b	.LBB0_114
.LBB0_113:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.31
	add	x1, x1, :lo12:.L.str.31
	bl	printf
.LBB0_114:
	ldurb	w8, [x29, #-104]
	ldurb	w9, [x29, #-103]
	adrp	x0, .L.str.32
	add	x0, x0, :lo12:.L.str.32
	and	w1, w8, #0x1
	and	w2, w9, #0x1
	bl	printf
	add	x1, x19, #1
	sub	x3, x29, #104
	mov	w0, #232                        // =0xe8
	mov	w2, #4096                       // =0x1000
	bl	syscall
	tbnz	x0, #63, .LBB0_116
// %bb.115:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.31
	add	x1, x1, :lo12:.L.str.31
	bl	printf
	b	.LBB0_117
.LBB0_116:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.31
	add	x1, x1, :lo12:.L.str.31
	bl	printf
.LBB0_117:
	mov	w0, #284                        // =0x11c
	mov	x1, x19
	mov	w2, #4096                       // =0x1000
	mov	w3, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_119
// %bb.118:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.33
	add	x1, x1, :lo12:.L.str.33
	bl	printf
	b	.LBB0_120
.LBB0_119:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.33
	add	x1, x1, :lo12:.L.str.33
	bl	printf
.LBB0_120:
	mov	w0, #231                        // =0xe7
	bl	syscall
	tbnz	x0, #63, .LBB0_122
// %bb.121:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.34
	add	x1, x1, :lo12:.L.str.34
	bl	printf
	b	.LBB0_123
.LBB0_122:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.34
	add	x1, x1, :lo12:.L.str.34
	bl	printf
.LBB0_123:
	mov	x0, x19
	mov	w1, #8192                       // =0x2000
	bl	munmap
	adrp	x1, _ZL4notei
	add	x1, x1, :lo12:_ZL4notei
	mov	w0, #10                         // =0xa
	bl	signal
	mov	w8, #512                        // =0x200
	mov	w9, #9                          // =0x9
	sub	x2, x29, #32
	mov	w0, #135                        // =0x87
	mov	w1, wzr
	mov	w3, wzr
	mov	w4, #8                          // =0x8
	stur	xzr, [x29, #-56]
	stur	x8, [x29, #-32]
	str	x9, [x29, #24]
	bl	syscall
	add	x1, x29, #24
	mov	w0, #136                        // =0x88
	mov	w2, #8                          // =0x8
	bl	syscall
	tbnz	x0, #63, .LBB0_125
// %bb.124:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.35
	add	x1, x1, :lo12:.L.str.35
	bl	printf
	b	.LBB0_126
.LBB0_125:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.35
	add	x1, x1, :lo12:.L.str.35
	bl	printf
.LBB0_126:
	ldr	x1, [x29, #24]
	adrp	x0, .L.str.36
	add	x0, x0, :lo12:.L.str.36
	bl	printf
	bl	getpid
	mov	w1, w0
	mov	w0, #129                        // =0x81
	mov	w2, #10                         // =0xa
	bl	syscall
	add	x1, x29, #24
	mov	w0, #136                        // =0x88
	mov	w2, #8                          // =0x8
	bl	syscall
	adrp	x20, _ZL4came
	ldr	x1, [x29, #24]
	adrp	x0, .L.str.37
	add	x0, x0, :lo12:.L.str.37
	ldr	w2, [x20, :lo12:_ZL4came]
	bl	printf
	sub	x1, x29, #56
	mov	w0, #133                        // =0x85
	mov	w2, #8                          // =0x8
	bl	syscall
	tbnz	x0, #63, .LBB0_128
// %bb.127:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.38
	add	x1, x1, :lo12:.L.str.38
	bl	printf
	b	.LBB0_129
.LBB0_128:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.38
	add	x1, x1, :lo12:.L.str.38
	bl	printf
.LBB0_129:
	ldr	w1, [x20, :lo12:_ZL4came]
	adrp	x0, .L.str.39
	add	x0, x0, :lo12:.L.str.39
	bl	printf
	str	wzr, [x20, :lo12:_ZL4came]
	bl	getpid
	mov	w1, w0
	mov	w0, #129                        // =0x81
	mov	w2, #10                         // =0xa
	bl	syscall
	movi	v0.2d, #0000000000000000
	sub	x1, x29, #32
	add	x2, sp, #192
	sub	x3, x29, #152
	mov	w0, #137                        // =0x89
	mov	w4, #8                          // =0x8
	stp	xzr, xzr, [x29, #-152]
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #224]
	stp	q0, q0, [sp, #256]
	stp	q0, q0, [sp, #288]
	bl	syscall
	tbnz	x0, #63, .LBB0_131
// %bb.130:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.40
	add	x1, x1, :lo12:.L.str.40
	bl	printf
	b	.LBB0_132
.LBB0_131:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.40
	add	x1, x1, :lo12:.L.str.40
	bl	printf
.LBB0_132:
	ldr	w19, [sp, #192]
	ldr	w21, [sp, #208]
	bl	getpid
	ldr	w3, [x20, :lo12:_ZL4came]
	cmp	w21, w0
	adrp	x0, .L.str.41
	add	x0, x0, :lo12:.L.str.41
	cset	w2, eq
	mov	w1, w19
	bl	printf
	sub	x1, x29, #32
	add	x2, sp, #192
	sub	x3, x29, #152
	mov	w0, #137                        // =0x89
	mov	w4, #8                          // =0x8
	bl	syscall
	tbnz	x0, #63, .LBB0_134
// %bb.133:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.40
	add	x1, x1, :lo12:.L.str.40
	bl	printf
	b	.LBB0_135
.LBB0_134:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.40
	add	x1, x1, :lo12:.L.str.40
	bl	printf
.LBB0_135:
	adrp	x8, .LCPI0_0
	adrp	x19, _ZZL8arrivalsvE4room
	add	x19, x19, :lo12:_ZZL8arrivalsvE4room
	ldr	q0, [x8, :lo12:.LCPI0_0]
	mov	x1, sp
	sub	x2, x29, #104
	mov	w0, #132                        // =0x84
	stp	xzr, xzr, [x29, #-104]
	stur	xzr, [x29, #-88]
	str	x19, [sp]
	stur	q0, [sp, #8]
	bl	syscall
	tbnz	x0, #63, .LBB0_137
// %bb.136:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.42
	add	x1, x1, :lo12:.L.str.42
	bl	printf
	b	.LBB0_138
.LBB0_137:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.42
	add	x1, x1, :lo12:.L.str.42
	bl	printf
.LBB0_138:
	ldur	w1, [x29, #-96]
	adrp	x0, .L.str.43
	add	x0, x0, :lo12:.L.str.43
	bl	printf
	sub	x2, x29, #104
	mov	w0, #132                        // =0x84
	mov	w1, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_140
// %bb.139:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.42
	add	x1, x1, :lo12:.L.str.42
	bl	printf
	b	.LBB0_141
.LBB0_140:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.42
	add	x1, x1, :lo12:.L.str.42
	bl	printf
.LBB0_141:
	ldur	x8, [x29, #-104]
	ldur	x2, [x29, #-88]
	adrp	x0, .L.str.44
	add	x0, x0, :lo12:.L.str.44
	cmp	x8, x19
	cset	w1, eq
	bl	printf
	bl	fork
	cbz	w0, .LBB0_245
// %bb.142:
	mov	w19, w0
	add	x3, sp, #192
	mov	w0, #95                         // =0x5f
	mov	w1, #1                          // =0x1
	mov	w2, w19
	mov	w4, #4                          // =0x4
	mov	w5, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_144
// %bb.143:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.45
	add	x1, x1, :lo12:.L.str.45
	bl	printf
	b	.LBB0_145
.LBB0_144:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.45
	add	x1, x1, :lo12:.L.str.45
	bl	printf
.LBB0_145:
	ldr	w8, [sp, #208]
	ldr	w1, [sp, #192]
	adrp	x0, .L.str.46
	add	x0, x0, :lo12:.L.str.46
	ldr	w2, [sp, #200]
	ldr	w4, [sp, #216]
	cmp	w8, w19
	cset	w3, eq
	bl	printf
	add	x3, sp, #192
	mov	w0, #95                         // =0x5f
	mov	w1, wzr
	mov	w2, wzr
	mov	w4, #4                          // =0x4
	mov	w5, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_147
// %bb.146:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.45
	add	x1, x1, :lo12:.L.str.45
	bl	printf
	b	.LBB0_148
.LBB0_147:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.45
	add	x1, x1, :lo12:.L.str.45
	bl	printf
.LBB0_148:
	adrp	x19, .L.str.47
	add	x19, x19, :lo12:.L.str.47
	mov	w1, #448                        // =0x1c0
	mov	x0, x19
	bl	mkdir
	mov	x0, x19
	bl	chdir
	adrp	x2, .L.str.49
	add	x2, x2, :lo12:.L.str.49
	mov	w0, #33                         // =0x21
	mov	w1, #-100                       // =0xffffff9c
	mov	w3, #33152                      // =0x8180
	mov	w4, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_150
// %bb.149:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.48
	add	x1, x1, :lo12:.L.str.48
	bl	printf
	b	.LBB0_151
.LBB0_150:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.48
	add	x1, x1, :lo12:.L.str.48
	bl	printf
.LBB0_151:
	adrp	x2, .L.str.49
	add	x2, x2, :lo12:.L.str.49
	mov	w0, #33                         // =0x21
	mov	w1, #-100                       // =0xffffff9c
	mov	w3, #33152                      // =0x8180
	mov	w4, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_153
// %bb.152:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.48
	add	x1, x1, :lo12:.L.str.48
	bl	printf
	b	.LBB0_154
.LBB0_153:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.48
	add	x1, x1, :lo12:.L.str.48
	bl	printf
.LBB0_154:
	adrp	x2, .L.str.50
	add	x2, x2, :lo12:.L.str.50
	mov	w0, #33                         // =0x21
	mov	w1, #-100                       // =0xffffff9c
	mov	w3, #8576                       // =0x2180
	mov	w4, #259                        // =0x103
	bl	syscall
	tbnz	x0, #63, .LBB0_156
// %bb.155:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.48
	add	x1, x1, :lo12:.L.str.48
	bl	printf
	b	.LBB0_157
.LBB0_156:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.48
	add	x1, x1, :lo12:.L.str.48
	bl	printf
.LBB0_157:
	bl	getuid
	mov	w3, w0
	adrp	x2, .L.str.49
	add	x2, x2, :lo12:.L.str.49
	mov	w0, #54                         // =0x36
	mov	w1, #-100                       // =0xffffff9c
	mov	w4, #-1                         // =0xffffffff
	mov	w5, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_159
// %bb.158:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.51
	add	x1, x1, :lo12:.L.str.51
	bl	printf
	b	.LBB0_160
.LBB0_159:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.51
	add	x1, x1, :lo12:.L.str.51
	bl	printf
.LBB0_160:
	adrp	x2, .L.str.49
	add	x2, x2, :lo12:.L.str.49
	mov	w0, #54                         // =0x36
	mov	w1, #-100                       // =0xffffff9c
	mov	w3, wzr
	mov	w4, wzr
	mov	w5, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_162
// %bb.161:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.51
	add	x1, x1, :lo12:.L.str.51
	bl	printf
	b	.LBB0_163
.LBB0_162:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.51
	add	x1, x1, :lo12:.L.str.51
	bl	printf
.LBB0_163:
	adrp	x2, .L.str.52
	add	x2, x2, :lo12:.L.str.52
	mov	w0, #54                         // =0x36
	mov	w1, #-100                       // =0xffffff9c
	mov	w3, #-1                         // =0xffffffff
	mov	w4, #-1                         // =0xffffffff
	mov	w5, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_165
// %bb.164:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.51
	add	x1, x1, :lo12:.L.str.51
	bl	printf
	b	.LBB0_166
.LBB0_165:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.51
	add	x1, x1, :lo12:.L.str.51
	bl	printf
.LBB0_166:
	adrp	x0, .L.str.49
	add	x0, x0, :lo12:.L.str.49
	mov	w1, #2                          // =0x2
	bl	open
	adrp	x1, .L.str.53
	add	x1, x1, :lo12:.L.str.53
	mov	w2, #10                         // =0xa
	mov	w19, w0
	bl	write
	mov	w0, #213                        // =0xd5
	mov	w1, w19
	mov	x2, xzr
	mov	w3, #4                          // =0x4
	bl	syscall
	tbnz	x0, #63, .LBB0_168
// %bb.167:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	bl	printf
	b	.LBB0_169
.LBB0_168:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	bl	printf
.LBB0_169:
	mov	w0, #213                        // =0xd5
	mov	w1, #99                         // =0x63
	mov	x2, xzr
	mov	w3, #4                          // =0x4
	bl	syscall
	tbnz	x0, #63, .LBB0_171
// %bb.170:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	bl	printf
	b	.LBB0_172
.LBB0_171:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.54
	add	x1, x1, :lo12:.L.str.54
	bl	printf
.LBB0_172:
	mov	w0, #47                         // =0x2f
	mov	w1, w19
	mov	w2, wzr
	mov	x3, xzr
	mov	w4, #20                         // =0x14
	bl	syscall
	tbnz	x0, #63, .LBB0_174
// %bb.173:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.55
	add	x1, x1, :lo12:.L.str.55
	bl	printf
	b	.LBB0_175
.LBB0_174:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.55
	add	x1, x1, :lo12:.L.str.55
	bl	printf
.LBB0_175:
	add	x1, sp, #192
	mov	w0, w19
	bl	fstat
	ldr	x1, [sp, #240]
	adrp	x0, .L.str.56
	add	x0, x0, :lo12:.L.str.56
	bl	printf
	mov	w0, #47                         // =0x2f
	mov	w1, w19
	mov	w2, #3                          // =0x3
	mov	w3, #2                          // =0x2
	mov	w4, #3                          // =0x3
	bl	syscall
	tbnz	x0, #63, .LBB0_177
// %bb.176:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.55
	add	x1, x1, :lo12:.L.str.55
	bl	printf
	b	.LBB0_178
.LBB0_177:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.55
	add	x1, x1, :lo12:.L.str.55
	bl	printf
.LBB0_178:
	mov	w0, #47                         // =0x2f
	mov	w1, w19
	mov	w2, #1                          // =0x1
	mov	x3, xzr
	mov	w4, #50                         // =0x32
	bl	syscall
	tbnz	x0, #63, .LBB0_180
// %bb.179:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.55
	add	x1, x1, :lo12:.L.str.55
	bl	printf
	b	.LBB0_181
.LBB0_180:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.55
	add	x1, x1, :lo12:.L.str.55
	bl	printf
.LBB0_181:
	mov	w0, #47                         // =0x2f
	mov	w1, w19
	mov	w2, #2                          // =0x2
	mov	x3, xzr
	mov	w4, #5                          // =0x5
	bl	syscall
	tbnz	x0, #63, .LBB0_183
// %bb.182:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.55
	add	x1, x1, :lo12:.L.str.55
	bl	printf
	b	.LBB0_184
.LBB0_183:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.55
	add	x1, x1, :lo12:.L.str.55
	bl	printf
.LBB0_184:
	mov	w0, #47                         // =0x2f
	mov	w1, w19
	mov	w2, wzr
	mov	x3, xzr
	mov	x4, xzr
	bl	syscall
	tbnz	x0, #63, .LBB0_186
// %bb.185:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.55
	add	x1, x1, :lo12:.L.str.55
	bl	printf
	b	.LBB0_187
.LBB0_186:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.55
	add	x1, x1, :lo12:.L.str.55
	bl	printf
.LBB0_187:
	sub	x8, x29, #56
	mov	w9, #3                          // =0x3
	mov	x2, sp
	stp	x8, x9, [sp]
	sub	x8, x29, #152
	mov	w9, #5                          // =0x5
	mov	w0, #69                         // =0x45
	mov	w1, w19
	mov	w3, #2                          // =0x2
	mov	w4, #1                          // =0x1
	mov	x5, xzr
	stur	wzr, [x29, #-56]
	stur	xzr, [x29, #-152]
	stp	x8, x9, [sp, #16]
	bl	syscall
	tbnz	x0, #63, .LBB0_189
// %bb.188:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.57
	add	x1, x1, :lo12:.L.str.57
	bl	printf
	b	.LBB0_190
.LBB0_189:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.57
	add	x1, x1, :lo12:.L.str.57
	bl	printf
.LBB0_190:
	ldurb	w1, [x29, #-56]
	ldurb	w2, [x29, #-55]
	sub	x8, x29, #56
	sub	x9, x29, #152
	adrp	x0, .L.str.58
	add	x0, x0, :lo12:.L.str.58
	orr	x3, x8, #0x2
	orr	x4, x9, #0x1
	bl	printf
	mov	x2, sp
	mov	w0, #69                         // =0x45
	mov	w1, w19
	mov	w3, #2                          // =0x2
	mov	x4, #-1                         // =0xffffffffffffffff
	mov	x5, #-1                         // =0xffffffffffffffff
	bl	syscall
	tbnz	x0, #63, .LBB0_192
// %bb.191:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.57
	add	x1, x1, :lo12:.L.str.57
	bl	printf
	b	.LBB0_193
.LBB0_192:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.57
	add	x1, x1, :lo12:.L.str.57
	bl	printf
.LBB0_193:
	mov	w0, w19
	mov	w1, #6                          // =0x6
	mov	w2, wzr
	bl	lseek
	mov	x2, sp
	mov	w0, #286                        // =0x11e
	mov	w1, w19
	mov	w3, #1                          // =0x1
	mov	x4, #-1                         // =0xffffffffffffffff
	mov	x5, #-1                         // =0xffffffffffffffff
	mov	w6, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_195
// %bb.194:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.59
	add	x1, x1, :lo12:.L.str.59
	bl	printf
	b	.LBB0_196
.LBB0_195:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.59
	add	x1, x1, :lo12:.L.str.59
	bl	printf
.LBB0_196:
	mov	w0, w19
	mov	x1, xzr
	mov	w2, #1                          // =0x1
	bl	lseek
	mov	x2, x0
	adrp	x0, .L.str.60
	add	x0, x0, :lo12:.L.str.60
	sub	x1, x29, #56
	bl	printf
	mov	w8, #120                        // =0x78
	mov	x2, sp
	mov	w0, #287                        // =0x11f
	mov	w1, w19
	mov	w3, #1                          // =0x1
	mov	x4, xzr
	mov	x5, xzr
	mov	w6, wzr
	sturb	w8, [x29, #-56]
	bl	syscall
	tbnz	x0, #63, .LBB0_198
// %bb.197:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.61
	add	x1, x1, :lo12:.L.str.61
	bl	printf
	b	.LBB0_199
.LBB0_198:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.61
	add	x1, x1, :lo12:.L.str.61
	bl	printf
.LBB0_199:
	mov	w0, w19
	mov	x1, xzr
	mov	w2, #1                          // =0x1
	bl	lseek
	mov	x1, x0
	adrp	x0, .L.str.62
	add	x0, x0, :lo12:.L.str.62
	bl	printf
	adrp	x1, .L.str.52
	add	x1, x1, :lo12:.L.str.52
	adrp	x2, .L.str.64
	add	x2, x2, :lo12:.L.str.64
	sub	x3, x29, #32
	mov	w0, #8                          // =0x8
	mov	w4, #8                          // =0x8
	bl	syscall
	tbnz	x0, #63, .LBB0_201
// %bb.200:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.63
	add	x1, x1, :lo12:.L.str.63
	bl	printf
	b	.LBB0_202
.LBB0_201:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.63
	add	x1, x1, :lo12:.L.str.63
	bl	printf
.LBB0_202:
	sub	x2, x29, #32
	mov	w0, #13                         // =0xd
	mov	w1, w19
	mov	w3, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_204
// %bb.203:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.65
	add	x1, x1, :lo12:.L.str.65
	bl	printf
	b	.LBB0_205
.LBB0_204:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.65
	add	x1, x1, :lo12:.L.str.65
	bl	printf
.LBB0_205:
	adrp	x20, .L.str.49
	add	x20, x20, :lo12:.L.str.49
	sub	x3, x29, #104
	mov	w0, #437                        // =0x1b5
	mov	w1, #-100                       // =0xffffff9c
	mov	x2, x20
	mov	w4, #24                         // =0x18
	stp	xzr, xzr, [x29, #-104]
	stur	xzr, [x29, #-88]
	bl	syscall
	cmp	x0, w19, sxtw
	adrp	x0, .L.str.66
	add	x0, x0, :lo12:.L.str.66
	cset	w1, gt
	bl	printf
	sub	x3, x29, #104
	mov	w0, #437                        // =0x1b5
	mov	w1, #-100                       // =0xffffff9c
	mov	x2, x20
	mov	w4, #8                          // =0x8
	bl	syscall
	tbnz	x0, #63, .LBB0_207
// %bb.206:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.67
	add	x1, x1, :lo12:.L.str.67
	bl	printf
	b	.LBB0_208
.LBB0_207:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.67
	add	x1, x1, :lo12:.L.str.67
	bl	printf
.LBB0_208:
	mov	w0, w19
	bl	dup
	mov	w20, w0
	mov	w0, w19
	bl	dup
	mov	w2, w0
	mov	w0, #436                        // =0x1b4
	mov	w1, w20
	mov	w3, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_210
// %bb.209:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.68
	add	x1, x1, :lo12:.L.str.68
	bl	printf
	b	.LBB0_211
.LBB0_210:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.68
	add	x1, x1, :lo12:.L.str.68
	bl	printf
.LBB0_211:
	mov	w0, w20
	mov	w1, #1                          // =0x1
	bl	fcntl
	tbnz	w0, #31, .LBB0_213
// %bb.212:
	mov	w2, w0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.69
	add	x1, x1, :lo12:.L.str.69
	bl	printf
	b	.LBB0_214
.LBB0_213:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.69
	add	x1, x1, :lo12:.L.str.69
	bl	printf
.LBB0_214:
	mov	w0, #436                        // =0x1b4
	mov	w1, #9                          // =0x9
	mov	w2, #8                          // =0x8
	mov	w3, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_216
// %bb.215:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.68
	add	x1, x1, :lo12:.L.str.68
	bl	printf
	b	.LBB0_217
.LBB0_216:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.68
	add	x1, x1, :lo12:.L.str.68
	bl	printf
.LBB0_217:
	adrp	x2, .L.str.49
	add	x2, x2, :lo12:.L.str.49
	mov	w0, #452                        // =0x1c4
	mov	w1, #-100                       // =0xffffff9c
	mov	w3, #416                        // =0x1a0
	mov	w4, #256                        // =0x100
	bl	syscall
	tbnz	x0, #63, .LBB0_219
// %bb.218:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.70
	add	x1, x1, :lo12:.L.str.70
	bl	printf
	b	.LBB0_220
.LBB0_219:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.70
	add	x1, x1, :lo12:.L.str.70
	bl	printf
.LBB0_220:
	adrp	x19, .L.str.49
	add	x19, x19, :lo12:.L.str.49
	add	x1, sp, #192
	mov	x0, x19
	bl	stat
	ldr	w1, [sp, #208]
	adrp	x0, .L.str.71
	add	x0, x0, :lo12:.L.str.71
	bl	printf
	mov	x0, x19
	bl	unlink
	adrp	x0, .L.str.47
	add	x0, x0, :lo12:.L.str.47
	bl	rmdir
	add	x3, x29, #24
	mov	w0, #1                          // =0x1
	mov	w1, #2                          // =0x2
	mov	w2, wzr
	mov	w22, #1                         // =0x1
	bl	socketpair
	adrp	x8, .L__const._ZL7lettersv.texts
	add	x8, x8, :lo12:.L__const._ZL7lettersv.texts
	sub	x21, x29, #32
	ldr	q0, [x8]
	sub	x23, x29, #56
	sub	x0, x29, #32
	stur	xzr, [x29, #-16]
	add	x20, x21, #16
	add	x24, x23, #16
	stur	q0, [x29, #-32]
	movi	v0.2d, #0000000000000000
	add	x19, x23, #8
	stp	xzr, xzr, [x29, #-56]
	stur	xzr, [x29, #-40]
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #224]
	stp	q0, q0, [sp, #256]
	stp	q0, q0, [sp, #288]
	stp	q0, q0, [sp, #320]
	stp	q0, q0, [sp, #352]
	bl	strlen
	stp	x21, x0, [x29, #-104]
	mov	w25, #7                         // =0x7
	orr	x21, x21, #0x8
	stp	x23, x25, [x29, #-152]
	sub	x23, x29, #152
	sub	x26, x29, #104
	mov	x0, x21
	stp	x23, x22, [sp, #16]
	stp	x26, x22, [sp, #208]
	bl	strlen
	add	x8, x23, #16
	stp	x21, x0, [x29, #-88]
	mov	x0, x20
	stp	x8, x22, [sp, #80]
	add	x8, x26, #16
	stp	x19, x25, [x29, #-136]
	stp	x8, x22, [sp, #272]
	bl	strlen
	add	x8, x23, #32
	ldr	w1, [x29, #24]
	stp	x20, x0, [x29, #-72]
	stp	x8, x22, [sp, #144]
	add	x8, x26, #32
	add	x2, sp, #192
	mov	w0, #269                        // =0x10d
	mov	w3, #2                          // =0x2
	mov	w4, wzr
	stp	x24, x25, [x29, #-120]
	stp	x8, x22, [sp, #336]
	bl	syscall
	tbnz	x0, #63, .LBB0_222
// %bb.221:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.72
	add	x1, x1, :lo12:.L.str.72
	bl	printf
	b	.LBB0_223
.LBB0_222:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.72
	add	x1, x1, :lo12:.L.str.72
	bl	printf
.LBB0_223:
	ldr	w1, [sp, #248]
	ldr	w2, [sp, #312]
	adrp	x0, .L.str.73
	add	x0, x0, :lo12:.L.str.73
	bl	printf
	ldr	w1, [x29, #28]
	mov	x2, sp
	mov	w0, #243                        // =0xf3
	mov	w3, #3                          // =0x3
	mov	w4, #65536                      // =0x10000
	mov	w5, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_225
// %bb.224:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.74
	add	x1, x1, :lo12:.L.str.74
	bl	printf
	b	.LBB0_226
.LBB0_225:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.74
	add	x1, x1, :lo12:.L.str.74
	bl	printf
.LBB0_226:
	ldr	w1, [sp, #56]
	ldr	w3, [sp, #120]
	adrp	x0, .L.str.75
	add	x0, x0, :lo12:.L.str.75
	sub	x2, x29, #56
	mov	x4, x19
	bl	printf
	adrp	x1, .L.str.77
	add	x1, x1, :lo12:.L.str.77
	mov	w0, #161                        // =0xa1
	mov	w2, #1                          // =0x1
	bl	syscall
	tbnz	x0, #63, .LBB0_228
// %bb.227:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.76
	add	x1, x1, :lo12:.L.str.76
	bl	printf
	b	.LBB0_229
.LBB0_228:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.76
	add	x1, x1, :lo12:.L.str.76
	bl	printf
.LBB0_229:
	adrp	x1, .L.str.79
	add	x1, x1, :lo12:.L.str.79
	mov	w0, #51                         // =0x33
	bl	syscall
	tbnz	x0, #63, .LBB0_231
// %bb.230:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.78
	add	x1, x1, :lo12:.L.str.78
	bl	printf
	b	.LBB0_232
.LBB0_231:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.78
	add	x1, x1, :lo12:.L.str.78
	bl	printf
.LBB0_232:
	adrp	x2, .L.str.79
	add	x2, x2, :lo12:.L.str.79
	mov	w0, #40                         // =0x28
	mov	w1, wzr
	mov	w3, wzr
	mov	w4, wzr
	mov	w5, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_234
// %bb.233:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.80
	add	x1, x1, :lo12:.L.str.80
	bl	printf
	b	.LBB0_235
.LBB0_234:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.80
	add	x1, x1, :lo12:.L.str.80
	bl	printf
.LBB0_235:
	mov	w0, #142                        // =0x8e
	mov	w1, wzr
	mov	w2, wzr
	mov	w3, wzr
	mov	w4, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_237
// %bb.236:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.81
	add	x1, x1, :lo12:.L.str.81
	bl	printf
	b	.LBB0_238
.LBB0_237:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.81
	add	x1, x1, :lo12:.L.str.81
	bl	printf
.LBB0_238:
	mov	w0, #89                         // =0x59
	mov	w1, wzr
	bl	syscall
	tbnz	x0, #63, .LBB0_240
// %bb.239:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.82
	add	x1, x1, :lo12:.L.str.82
	bl	printf
	b	.LBB0_241
.LBB0_240:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.82
	add	x1, x1, :lo12:.L.str.82
	bl	printf
.LBB0_241:
	adrp	x1, .L.str.84
	add	x1, x1, :lo12:.L.str.84
	mov	w0, #225                        // =0xe1
	bl	syscall
	tbnz	x0, #63, .LBB0_243
// %bb.242:
	mov	x2, x0
	adrp	x0, .L.str.12
	add	x0, x0, :lo12:.L.str.12
	adrp	x1, .L.str.83
	add	x1, x1, :lo12:.L.str.83
	bl	printf
	b	.LBB0_244
.LBB0_243:
	bl	__errno_location
	ldr	w2, [x0]
	adrp	x0, .L.str.11
	add	x0, x0, :lo12:.L.str.11
	adrp	x1, .L.str.83
	add	x1, x1, :lo12:.L.str.83
	bl	printf
.LBB0_244:
	mov	w0, wzr
	add	sp, sp, #544
	.cfi_def_cfa wsp, 96
	ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
	ldr	x28, [sp, #16]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #96             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w24
	.cfi_restore w25
	.cfi_restore w26
	.cfi_restore w28
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB0_245:
	.cfi_restore_state
	mov	w0, #7                          // =0x7
	bl	_exit
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL4notei
	.type	_ZL4notei,@function
_ZL4notei:                              // @_ZL4notei
	.cfi_startproc
// %bb.0:
	adrp	x8, _ZL4came
	str	w0, [x8, :lo12:_ZL4came]
	ret
.Lfunc_end1:
	.size	_ZL4notei, .Lfunc_end1-_ZL4notei
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"getresuid"
	.size	.L.str, 10

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"ids %d %d %d\n"
	.size	.L.str.1, 14

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"setreuid"
	.size	.L.str.2, 9

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"setresgid"
	.size	.L.str.3, 10

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"setresuid"
	.size	.L.str.4, 10

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"setfsuid"
	.size	.L.str.5, 9

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"getgroups"
	.size	.L.str.6, 10

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"setgroups"
	.size	.L.str.7, 10

	.type	.L__const._ZL6peoplev.sets,@object // @__const._ZL6peoplev.sets
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
.L__const._ZL6peoplev.sets:
	.word	9                               // 0x9
	.word	9                               // 0x9
	.word	9                               // 0x9
	.word	9                               // 0x9
	.word	9                               // 0x9
	.word	9                               // 0x9
	.size	.L__const._ZL6peoplev.sets, 24

	.type	.L.str.8,@object                // @.str.8
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.8:
	.asciz	"capget"
	.size	.L.str.8, 7

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"caps %x %x\n"
	.size	.L.str.9, 12

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"version %x\n"
	.size	.L.str.10, 12

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"%s: error %d\n"
	.size	.L.str.11, 14

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"%s: %ld\n"
	.size	.L.str.12, 9

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"getpriority"
	.size	.L.str.13, 12

	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"setpriority"
	.size	.L.str.14, 12

	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"sched_getscheduler"
	.size	.L.str.15, 19

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"sched_getparam"
	.size	.L.str.16, 15

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"priority %d\n"
	.size	.L.str.17, 13

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"sched_get_priority_max"
	.size	.L.str.18, 23

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"sched_get_priority_min"
	.size	.L.str.19, 23

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"sched_setscheduler"
	.size	.L.str.20, 19

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"affinity %d %d\n"
	.size	.L.str.21, 16

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"sched_setaffinity"
	.size	.L.str.22, 18

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"sched_getaffinity"
	.size	.L.str.23, 18

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"getcpu"
	.size	.L.str.24, 7

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"cpu %d\n"
	.size	.L.str.25, 8

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	"prctl"
	.size	.L.str.26, 6

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"a name that is far too long"
	.size	.L.str.27, 28

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"name %s\n"
	.size	.L.str.28, 9

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"parent's signal %d\n"
	.size	.L.str.29, 20

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"personality"
	.size	.L.str.30, 12

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	"mincore"
	.size	.L.str.31, 8

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	"pages %d %d\n"
	.size	.L.str.32, 13

	.type	.L.str.33,@object               // @.str.33
.L.str.33:
	.asciz	"mlock2"
	.size	.L.str.33, 7

	.type	.L.str.34,@object               // @.str.34
.L.str.34:
	.asciz	"munlockall"
	.size	.L.str.34, 11

	.type	.L.str.35,@object               // @.str.35
.L.str.35:
	.asciz	"rt_sigpending"
	.size	.L.str.35, 14

	.type	.L.str.36,@object               // @.str.36
.L.str.36:
	.asciz	"waiting %llx\n"
	.size	.L.str.36, 14

	.type	.L.str.37,@object               // @.str.37
.L.str.37:
	.asciz	"waiting %llx, came %d\n"
	.size	.L.str.37, 23

	.type	_ZL4came,@object                // @_ZL4came
	.local	_ZL4came
	.comm	_ZL4came,4,4
	.type	.L.str.38,@object               // @.str.38
.L.str.38:
	.asciz	"rt_sigsuspend"
	.size	.L.str.38, 14

	.type	.L.str.39,@object               // @.str.39
.L.str.39:
	.asciz	"came %d\n"
	.size	.L.str.39, 9

	.type	.L.str.40,@object               // @.str.40
.L.str.40:
	.asciz	"rt_sigtimedwait"
	.size	.L.str.40, 16

	.type	.L.str.41,@object               // @.str.41
.L.str.41:
	.asciz	"signal %d from us %d, came %d\n"
	.size	.L.str.41, 31

	.type	_ZZL8arrivalsvE4room,@object    // @_ZZL8arrivalsvE4room
	.local	_ZZL8arrivalsvE4room
	.comm	_ZZL8arrivalsvE4room,65536,1
	.type	.L.str.42,@object               // @.str.42
.L.str.42:
	.asciz	"sigaltstack"
	.size	.L.str.42, 12

	.type	.L.str.43,@object               // @.str.43
.L.str.43:
	.asciz	"flags %d\n"
	.size	.L.str.43, 10

	.type	.L.str.44,@object               // @.str.44
.L.str.44:
	.asciz	"same %d %zu\n"
	.size	.L.str.44, 13

	.type	.L.str.45,@object               // @.str.45
.L.str.45:
	.asciz	"waitid"
	.size	.L.str.45, 7

	.type	.L.str.46,@object               // @.str.46
.L.str.46:
	.asciz	"child %d %d %d %d\n"
	.size	.L.str.46, 19

	.type	.L.str.47,@object               // @.str.47
.L.str.47:
	.asciz	"/tmp/lasm_more"
	.size	.L.str.47, 15

	.type	.L.str.48,@object               // @.str.48
.L.str.48:
	.asciz	"mknodat"
	.size	.L.str.48, 8

	.type	.L.str.49,@object               // @.str.49
.L.str.49:
	.asciz	"plain"
	.size	.L.str.49, 6

	.type	.L.str.50,@object               // @.str.50
.L.str.50:
	.asciz	"device"
	.size	.L.str.50, 7

	.type	.L.str.51,@object               // @.str.51
.L.str.51:
	.asciz	"fchownat"
	.size	.L.str.51, 9

	.type	.L.str.52,@object               // @.str.52
.L.str.52:
	.asciz	"gone"
	.size	.L.str.52, 5

	.type	.L.str.53,@object               // @.str.53
.L.str.53:
	.asciz	"0123456789"
	.size	.L.str.53, 11

	.type	.L.str.54,@object               // @.str.54
.L.str.54:
	.asciz	"readahead"
	.size	.L.str.54, 10

	.type	.L.str.55,@object               // @.str.55
.L.str.55:
	.asciz	"fallocate"
	.size	.L.str.55, 10

	.type	.L.str.56,@object               // @.str.56
.L.str.56:
	.asciz	"size %ld\n"
	.size	.L.str.56, 10

	.type	.L.str.57,@object               // @.str.57
.L.str.57:
	.asciz	"preadv"
	.size	.L.str.57, 7

	.type	.L.str.58,@object               // @.str.58
.L.str.58:
	.asciz	"%d %d %.3s %.5s\n"
	.size	.L.str.58, 17

	.type	.L.str.59,@object               // @.str.59
.L.str.59:
	.asciz	"preadv2"
	.size	.L.str.59, 8

	.type	.L.str.60,@object               // @.str.60
.L.str.60:
	.asciz	"%.3s at %ld\n"
	.size	.L.str.60, 13

	.type	.L.str.61,@object               // @.str.61
.L.str.61:
	.asciz	"pwritev2"
	.size	.L.str.61, 9

	.type	.L.str.62,@object               // @.str.62
.L.str.62:
	.asciz	"at %ld\n"
	.size	.L.str.62, 8

	.type	.L.str.63,@object               // @.str.63
.L.str.63:
	.asciz	"getxattr"
	.size	.L.str.63, 9

	.type	.L.str.64,@object               // @.str.64
.L.str.64:
	.asciz	"user.a"
	.size	.L.str.64, 7

	.type	.L.str.65,@object               // @.str.65
.L.str.65:
	.asciz	"flistxattr"
	.size	.L.str.65, 11

	.type	.L.str.66,@object               // @.str.66
.L.str.66:
	.asciz	"openat2 %d\n"
	.size	.L.str.66, 12

	.type	.L.str.67,@object               // @.str.67
.L.str.67:
	.asciz	"openat2"
	.size	.L.str.67, 8

	.type	.L.str.68,@object               // @.str.68
.L.str.68:
	.asciz	"close_range"
	.size	.L.str.68, 12

	.type	.L.str.69,@object               // @.str.69
.L.str.69:
	.asciz	"fcntl"
	.size	.L.str.69, 6

	.type	.L.str.70,@object               // @.str.70
.L.str.70:
	.asciz	"fchmodat2"
	.size	.L.str.70, 10

	.type	.L.str.71,@object               // @.str.71
.L.str.71:
	.asciz	"mode %o\n"
	.size	.L.str.71, 9

	.type	.L__const._ZL7lettersv.texts,@object // @__const._ZL7lettersv.texts
	.section	.rodata,"a",@progbits
.L__const._ZL7lettersv.texts:
	.asciz	"one\000\000\000\000"
	.asciz	"three\000\000"
	.zero	8
	.size	.L__const._ZL7lettersv.texts, 24

	.type	.L.str.72,@object               // @.str.72
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.72:
	.asciz	"sendmmsg"
	.size	.L.str.72, 9

	.type	.L.str.73,@object               // @.str.73
.L.str.73:
	.asciz	"sent %u %u\n"
	.size	.L.str.73, 12

	.type	.L.str.74,@object               // @.str.74
.L.str.74:
	.asciz	"recvmmsg"
	.size	.L.str.74, 9

	.type	.L.str.75,@object               // @.str.75
.L.str.75:
	.asciz	"got %u %s %u %s\n"
	.size	.L.str.75, 17

	.type	.L.str.76,@object               // @.str.76
.L.str.76:
	.asciz	"sethostname"
	.size	.L.str.76, 12

	.type	.L.str.77,@object               // @.str.77
.L.str.77:
	.asciz	"x"
	.size	.L.str.77, 2

	.type	.L.str.78,@object               // @.str.78
.L.str.78:
	.asciz	"chroot"
	.size	.L.str.78, 7

	.type	.L.str.79,@object               // @.str.79
.L.str.79:
	.asciz	"/"
	.size	.L.str.79, 2

	.type	.L.str.80,@object               // @.str.80
.L.str.80:
	.asciz	"mount"
	.size	.L.str.80, 6

	.type	.L.str.81,@object               // @.str.81
.L.str.81:
	.asciz	"reboot"
	.size	.L.str.81, 7

	.type	.L.str.82,@object               // @.str.82
.L.str.82:
	.asciz	"acct"
	.size	.L.str.82, 5

	.type	.L.str.83,@object               // @.str.83
.L.str.83:
	.asciz	"swapoff"
	.size	.L.str.83, 8

	.type	.L.str.84,@object               // @.str.84
.L.str.84:
	.asciz	"/x"
	.size	.L.str.84, 3

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _ZL4notei
	.addrsig_sym _ZL4came
	.addrsig_sym _ZZL8arrivalsvE4room

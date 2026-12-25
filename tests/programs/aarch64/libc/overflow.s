# exit: 134
	.text
	.file	"overflow.c"
	.globl	si                              // -- Begin function si
	.p2align	2
	.type	si,@function
si:                                     // @si
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #80
	.cfi_def_cfa_offset 80
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             // 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w24, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	cmp	w1, #0
	mov	w8, #5                          // =0x5
	mov	w19, w1
	cinc	w9, w1, lt
	cmp	w0, #0
	stur	w8, [x29, #-4]
	cinc	w10, w0, lt
	asr	w22, w9, #1
	mov	w8, #65535                      // =0xffff
	asr	w21, w10, #1
	mov	w20, w0
	add	w8, w0, w8
	mov	w1, w22
	csel	w24, w8, w20, lt
	mov	w0, w21
	bl	__addvsi3
	mov	w23, w0
	mov	w0, w21
	mov	w1, w22
	bl	__subvsi3
	mov	w8, #19923                      // =0x4dd3
	mov	w21, w0
	movk	w8, #4194, lsl #16
	smull	x8, w19, w8
	lsr	x9, x8, #32
	lsr	x8, x8, #63
	add	w8, w8, w9, asr #6
	mov	w9, #1000                       // =0x3e8
	msub	w1, w8, w9, w19
	asr	w8, w24, #16
	mov	w0, w8
	bl	__mulvsi3
	mov	w3, w0
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	mov	w1, w23
	mov	w2, w21
	bl	printf
	mov	w21, #21846                     // =0x5556
	movk	w21, #21845, lsl #16
	smull	x8, w20, w21
	lsr	x9, x8, #63
	lsr	x8, x8, #32
	add	w0, w8, w9
	bl	__negvsi2
	smull	x8, w19, w21
	mov	w21, w0
	lsr	x9, x8, #63
	lsr	x8, x8, #32
	add	w0, w8, w9
	bl	__absvsi2
	mov	w2, w0
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	mov	w1, w21
	bl	printf
	sub	x2, x29, #4
	mov	w0, w20
	mov	w1, w19
	bl	__mulosi4
	ldur	w2, [x29, #-4]
	mov	w1, w0
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	bl	printf
	.cfi_def_cfa wsp, 80
	ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #80
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w24
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end0:
	.size	si, .Lfunc_end0-si
	.cfi_endproc
                                        // -- End function
	.globl	di                              // -- Begin function di
	.p2align	2
	.type	di,@function
di:                                     // @di
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #80
	.cfi_def_cfa_offset 80
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             // 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w24, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	cmp	x1, #0
	mov	w8, #5                          // =0x5
	mov	x19, x1
	cinc	x9, x1, lt
	cmp	x0, #0
	stur	w8, [x29, #-4]
	cinc	x10, x0, lt
	asr	x22, x9, #1
	mov	w8, #-1                         // =0xffffffff
	asr	x21, x10, #1
	mov	x20, x0
	add	x8, x0, x8
	mov	x1, x22
	csel	x24, x8, x20, lt
	mov	x0, x21
	bl	__addvdi3
	mov	x23, x0
	mov	x0, x21
	mov	x1, x22
	bl	__subvdi3
	mov	x8, #63439                      // =0xf7cf
	mov	x21, x0
	movk	x8, #58195, lsl #16
	movk	x8, #39845, lsl #32
	movk	x8, #8388, lsl #48
	smulh	x8, x19, x8
	asr	x9, x8, #7
	add	x8, x9, x8, lsr #63
	mov	w9, #1000                       // =0x3e8
	msub	x1, x8, x9, x19
	asr	x8, x24, #32
	mov	x0, x8
	bl	__mulvdi3
	mov	x3, x0
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	mov	x1, x23
	mov	x2, x21
	bl	printf
	mov	x21, #6148914691236517205       // =0x5555555555555555
	movk	x21, #21846
	smulh	x8, x20, x21
	add	x0, x8, x8, lsr #63
	bl	__negvdi2
	smulh	x8, x19, x21
	mov	x21, x0
	add	x8, x8, x8, lsr #63
	mov	x0, x8
	bl	__absvdi2
	mov	x2, x0
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	mov	x1, x21
	bl	printf
	sub	x2, x29, #4
	mov	x0, x20
	mov	x1, x19
	bl	__mulodi4
	ldur	w2, [x29, #-4]
	mov	x1, x0
	adrp	x0, .L.str.5
	add	x0, x0, :lo12:.L.str.5
	bl	printf
	.cfi_def_cfa wsp, 80
	ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #80
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w24
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end1:
	.size	di, .Lfunc_end1-di
	.cfi_endproc
                                        // -- End function
	.globl	ti                              // -- Begin function ti
	.p2align	2
	.type	ti,@function
ti:                                     // @ti
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-96]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 96
	str	x27, [sp, #16]                  // 8-byte Folded Spill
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
	.cfi_offset w27, -80
	.cfi_offset w30, -88
	.cfi_offset w29, -96
	mov	x22, x2
	mov	w8, #5                          // =0x5
	mov	w2, w4
	mov	w24, w4
	mov	x21, x3
	mov	x19, x1
	mov	x20, x0
	str	w8, [x29, #28]
	bl	__ashlti3
	adrp	x23, .L.str.10
	add	x23, x23, :lo12:.L.str.10
	mov	x2, x0
	mov	x0, x23
	bl	printf
	mov	x0, x20
	mov	x1, x19
	mov	w2, w24
	bl	__ashrti3
	mov	x2, x0
	mov	x0, x23
	bl	printf
	mov	x0, x20
	mov	x1, x19
	mov	w2, w24
	bl	__lshrti3
	mov	x2, x0
	mov	x0, x23
	bl	printf
	mov	x0, x20
	mov	x1, x19
	bl	__negti2
	mov	x2, x0
	mov	x0, x23
	bl	printf
	adds	x8, x20, x19, lsr #63
	cinc	x9, x19, hs
	adds	x10, x22, x21, lsr #63
	extr	x24, x9, x8, #1
	cinc	x8, x21, hs
	asr	x25, x9, #1
	extr	x26, x8, x10, #1
	asr	x27, x8, #1
	mov	x0, x24
	mov	x1, x25
	mov	x2, x26
	mov	x3, x27
	bl	__addvti3
	mov	x2, x0
	mov	x0, x23
	bl	printf
	mov	x0, x24
	mov	x1, x25
	mov	x2, x26
	mov	x3, x27
	bl	__subvti3
	mov	x2, x0
	mov	x0, x23
	bl	printf
	asr	x1, x19, #63
	asr	x2, x21, #36
	asr	x3, x21, #63
	mov	x0, x19
	bl	__mulvti3
	mov	x2, x0
	mov	x0, x23
	bl	printf
	mov	x0, x20
	mov	x1, x19
	mov	w2, #3                          // =0x3
	mov	x3, xzr
	bl	__divti3
	bl	__negvti2
	mov	x2, x0
	mov	x0, x23
	bl	printf
	mov	x0, x22
	mov	x1, x21
	mov	w2, #3                          // =0x3
	mov	x3, xzr
	bl	__divti3
	bl	__absvti2
	mov	x2, x0
	mov	x0, x23
	bl	printf
	add	x4, x29, #28
	mov	x0, x20
	mov	x1, x19
	mov	x2, x22
	mov	x3, x21
	bl	__muloti4
	mov	x2, x0
	mov	x0, x23
	bl	printf
	ldr	w23, [x29, #28]
	mov	x0, x20
	mov	x1, x19
	mov	x2, x22
	mov	x3, x21
	bl	__cmpti2
	mov	w24, w0
	mov	x0, x20
	mov	x1, x19
	mov	x2, x22
	mov	x3, x21
	bl	__ucmpti2
	mov	w21, w0
	mov	x0, x20
	mov	x1, x19
	bl	__popcountti2
	mov	w22, w0
	mov	x0, x20
	mov	x1, x19
	bl	__parityti2
	mov	w25, w0
	mov	x0, x20
	mov	x1, x19
	bl	__clrsbti2
	mov	w6, w0
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	mov	w1, w23
	mov	w2, w24
	mov	w3, w21
	mov	w4, w22
	mov	w5, w25
	bl	printf
	orr	x8, x20, x19
	cbz	x8, .LBB2_2
// %bb.1:
	mov	x0, x20
	mov	x1, x19
	bl	__clzti2
	mov	w21, w0
	mov	x0, x20
	mov	x1, x19
	bl	__ctzti2
	mov	w22, w0
	mov	x0, x20
	mov	x1, x19
	bl	__ffsti2
	mov	w3, w0
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	mov	w1, w21
	mov	w2, w22
	bl	printf
.LBB2_2:
	mov	w0, #10                         // =0xa
	bl	putchar
	.cfi_def_cfa wsp, 96
	ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
	ldr	x27, [sp, #16]                  // 8-byte Folded Reload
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
	.cfi_restore w27
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end2:
	.size	ti, .Lfunc_end2-ti
	.cfi_endproc
                                        // -- End function
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #160
	.cfi_def_cfa_offset 160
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
	mov	x8, #52719                      // =0xcdef
	mov	x26, xzr
	mov	x27, #-143                      // =0xffffffffffffff71
	movk	x8, #35243, lsl #16
	adrp	x25, main.v
	add	x25, x25, :lo12:main.v
	movk	x8, #17767, lsl #32
	movk	x8, #291, lsl #48
	lsr	x8, x8, #1
	str	x8, [sp, #8]                    // 8-byte Folded Spill
.LBB3_1:                                // =>This Inner Loop Header: Depth=1
	ldr	x20, [x25], #8
	mov	w1, wzr
	asr	x21, x20, #63
	mov	w0, w20
	lsl	x23, x20, #60
	extr	x22, x21, x20, #4
	bl	si
	mov	x0, x20
	mov	x1, xzr
	bl	di
	add	w8, w27, #143
	mov	x0, x23
	mov	x1, x22
	and	w4, w8, #0x7f
	mov	x2, x20
	mov	x3, x21
	bl	ti
	mov	w0, w20
	mov	w1, #-1                         // =0xffffffff
	bl	si
	mov	x0, x20
	mov	x1, #-1                         // =0xffffffffffffffff
	bl	di
	mov	x15, #52719                     // =0xcdef
	ldr	x16, [sp, #8]                   // 8-byte Folded Reload
	mvn	w8, w26
	movk	x15, #35243, lsl #16
	mov	x9, #-1                         // =0xffffffffffffffff
	mov	x10, #9223372036854775807       // =0x7fffffffffffffff
	movk	x15, #17767, lsl #32
	mov	w13, #2147483647                // =0x7fffffff
	mov	w14, #1073741823                // =0x3fffffff
	movk	x15, #291, lsl #48
	lsl	x9, x9, x26
	lsr	x10, x10, x8
	lsl	x13, x13, x26
	lsr	x14, x14, x8
	lsl	x15, x15, x26
	lsr	x16, x16, x8
	mov	x17, #4611686018427387904       // =0x4000000000000000
	mov	x0, #9223372036854743040        // =0x7fffffffffff8000
	tst	x26, #0x40
	lsr	x17, x17, x8
	lsr	x8, x0, x8
	orr	x10, x9, x10
	mov	x18, #-9223372036854775808      // =0x8000000000000000
	csel	x28, x13, x14, ne
	csel	x19, xzr, x13, ne
	csel	x13, x15, x16, ne
	csel	x10, x9, x10, ne
	csel	x11, xzr, x9, ne
	lsl	x18, x18, x26
	str	x13, [sp, #24]                  // 8-byte Folded Spill
	orr	x13, x9, x17
	orr	x8, x9, x8
	mov	x9, #-65536                     // =0xffffffffffff0000
	lsl	x9, x9, x26
	add	w12, w27, #205
	csel	x14, xzr, x15, ne
	csel	x13, x18, x13, ne
	eor	x3, x10, x21
	csel	x10, xzr, x18, ne
	str	x14, [sp, #16]                  // 8-byte Folded Spill
	mvn	x0, x23
	mvn	x1, x22
	stur	x13, [x29, #-24]                // 8-byte Folded Spill
	eor	x2, x11, x20
	and	w4, w12, #0x7f
	str	x10, [sp, #32]                  // 8-byte Folded Spill
	csel	x10, x9, x8, ne
	csel	x8, xzr, x9, ne
	stp	x8, x10, [x29, #-16]            // 16-byte Folded Spill
	bl	ti
	mov	w0, w20
	mov	w1, #2147483647                 // =0x7fffffff
	bl	si
	mov	w24, #2147483647                // =0x7fffffff
	mov	x0, x20
	mov	w1, #2147483647                 // =0x7fffffff
	bfi	x24, x20, #60, #4
	bl	di
	add	w8, w27, #267
	eor	x2, x19, x20
	eor	x3, x28, x21
	and	w4, w8, #0x7f
	mov	x0, x24
	mov	x1, x22
	bl	ti
	mov	w1, #52719                      // =0xcdef
	mov	w0, w20
	movk	w1, #35243, lsl #16
	bl	si
	mov	x1, #52719                      // =0xcdef
	mov	x0, x20
	movk	x1, #35243, lsl #16
	movk	x1, #17767, lsl #32
	movk	x1, #291, lsl #48
	mov	x24, x1
	bfi	x24, x20, #60, #4
	bl	di
	ldp	x10, x9, [sp, #16]              // 16-byte Folded Reload
	add	w8, w27, #201
	and	w4, w8, #0x7f
	mov	x0, x24
	mov	x1, x22
	eor	x2, x10, x20
	eor	x3, x9, x21
	bl	ti
	mov	w0, w20
	mov	w1, wzr
	bl	si
	mov	x0, x20
	mov	x1, #-9223372036854775808       // =0x8000000000000000
	bl	di
	ldr	x9, [sp, #32]                   // 8-byte Folded Reload
	add	w8, w27, #263
	eor	x0, x23, #0x8000000000000000
	mvn	x1, x22
	and	w4, w8, #0x7f
	eor	x2, x9, x20
	ldur	x9, [x29, #-24]                 // 8-byte Folded Reload
	eor	x3, x9, x21
	bl	ti
	mov	w0, w20
	mov	w1, #-65536                     // =0xffff0000
	bl	si
	mov	x0, x20
	mov	x1, #-65536                     // =0xffffffffffff0000
	bl	di
	ldp	x10, x9, [x29, #-16]            // 16-byte Folded Reload
	add	w8, w27, #197
	eor	x0, x23, #0xffffffffffff0000
	mvn	x1, x22
	and	w4, w8, #0x7f
	eor	x2, x10, x20
	eor	x3, x9, x21
	bl	ti
	adds	x27, x27, #13
	add	x26, x26, #6
	b.ne	.LBB3_1
// %bb.2:
	mov	x22, xzr
	adrp	x19, .L.str.9
	add	x19, x19, :lo12:.L.str.9
	adrp	x23, main.v
	add	x23, x23, :lo12:main.v
.LBB3_3:                                // =>This Inner Loop Header: Depth=1
	ldr	x20, [x23, x22]
	mov	w0, w20
	bl	__clrsbsi2
	mov	w21, w0
	mov	x0, x20
	bl	__clrsbdi2
	cmp	x20, #0
	cinc	x8, x20, lt
	mov	w20, w0
	asr	x8, x8, #1
	mov	x0, x8
	bl	__negdi2
	mov	x3, x0
	mov	x0, x19
	mov	w1, w21
	mov	w2, w20
	bl	printf
	add	x22, x22, #8
	cmp	x22, #88
	b.ne	.LBB3_3
// %bb.4:
	mov	x0, xzr
	bl	fflush
	mov	w0, #1073741824                 // =0x40000000
	mov	w1, #2                          // =0x2
	.cfi_def_cfa wsp, 160
	ldp	x20, x19, [sp, #144]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #128]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #112]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #96]             // 16-byte Folded Reload
	ldp	x28, x27, [sp, #80]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #64]             // 16-byte Folded Reload
	add	sp, sp, #160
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
	b	__mulvsi3
.Lfunc_end3:
	.size	main, .Lfunc_end3-main
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d %d %d "
	.size	.L.str, 10

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"%d %d "
	.size	.L.str.1, 7

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"%d %d\n"
	.size	.L.str.2, 7

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"%lld %lld %lld "
	.size	.L.str.3, 16

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"%lld %lld "
	.size	.L.str.4, 11

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"%lld %d\n"
	.size	.L.str.5, 9

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"%d %d %d %d %d %d"
	.size	.L.str.6, 18

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	" %d %d %d"
	.size	.L.str.7, 10

	.type	main.v,@object                  // @main.v
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
main.v:
	.xword	0                               // 0x0
	.xword	1                               // 0x1
	.xword	-1                              // 0xffffffffffffffff
	.xword	7                               // 0x7
	.xword	2147483647                      // 0x7fffffff
	.xword	-2147483648                     // 0xffffffff80000000
	.xword	81985529216486895               // 0x123456789abcdef
	.xword	9223372036854775807             // 0x7fffffffffffffff
	.xword	-9223372036854775808            // 0x8000000000000000
	.xword	46341                           // 0xb505
	.xword	-65536                          // 0xffffffffffff0000
	.size	main.v, 88

	.type	.L.str.9,@object                // @.str.9
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.9:
	.asciz	"%d %d %lld\n"
	.size	.L.str.9, 12

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"%llx:%llx "
	.size	.L.str.10, 11

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig

# exit: 0
	.text
	.file	"matrix.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #128
	.cfi_def_cfa_offset 128
	stp	d15, d14, [sp, #32]             // 16-byte Folded Spill
	stp	d13, d12, [sp, #48]             // 16-byte Folded Spill
	stp	d11, d10, [sp, #64]             // 16-byte Folded Spill
	stp	d9, d8, [sp, #80]               // 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #112]            // 16-byte Folded Spill
	add	x29, sp, #96
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	.cfi_offset b8, -40
	.cfi_offset b9, -48
	.cfi_offset b10, -56
	.cfi_offset b11, -64
	.cfi_offset b12, -72
	.cfi_offset b13, -80
	.cfi_offset b14, -88
	.cfi_offset b15, -96
	mov	w8, #5                          // =0x5
	//APP
	smstart	za
	zero	{za}
	//NO_APP
	//APP
	smstart	sm
	ptrue	p0.s
	mov	w12, #0                         // =0x0
	mov	z0.s, w8
	mov	za0h.s[w12, 0], p0/m, z0.s
	smstop	sm
	//NO_APP
	mov	w8, #26215                      // =0x6667
	//APP
	smstart	sm
	ptrue	p0.s
	mov	w12, #0                         // =0x0
	mov	z0.s, p0/m, za0h.s[w12, 0]
	uaddv	d0, p0, z0.s
	fmov	w20, s0
	smstop	sm
	//NO_APP
	adrp	x2, work
	add	x2, x2, :lo12:work
	movk	w8, #26214, lsl #16
	add	x0, sp, #8
	smull	x8, w20, w8
	mov	x1, xzr
	mov	w3, #3                          // =0x3
	add	x19, sp, #8
	lsr	x9, x8, #63
	asr	x8, x8, #33
	add	w8, w8, w9
	adrp	x9, lanes
	str	w8, [x9, :lo12:lanes]
	bl	pthread_create
	cbz	w0, .LBB0_2
// %bb.1:
	adrp	x0, .Lstr
	add	x0, x0, :lo12:.Lstr
	bl	puts
.LBB0_2:
	adrp	x2, work
	add	x2, x2, :lo12:work
	add	x0, x19, #8
	mov	x1, xzr
	mov	w3, #5                          // =0x5
	bl	pthread_create
	cbz	w0, .LBB0_4
// %bb.3:
	adrp	x0, .Lstr
	add	x0, x0, :lo12:.Lstr
	bl	puts
.LBB0_4:
	add	x8, sp, #8
	adrp	x2, work
	add	x2, x2, :lo12:work
	add	x0, x8, #16
	mov	x1, xzr
	mov	w3, #7                          // =0x7
	bl	pthread_create
	cbz	w0, .LBB0_6
// %bb.5:
	adrp	x0, .Lstr
	add	x0, x0, :lo12:.Lstr
	bl	puts
.LBB0_6:
	ldr	x0, [sp, #8]
	mov	x1, sp
	bl	pthread_join
	ldr	x1, [sp]
	adrp	x19, .L.str.1
	add	x19, x19, :lo12:.L.str.1
	mov	x0, x19
	bl	printf
	ldr	x0, [sp, #16]
	mov	x1, sp
	bl	pthread_join
	ldr	x1, [sp]
	mov	x0, x19
	bl	printf
	ldr	x0, [sp, #24]
	mov	x1, sp
	bl	pthread_join
	ldr	x1, [sp]
	mov	x0, x19
	bl	printf
	//APP
	smstart	sm
	ptrue	p0.s
	mov	w12, #0                         // =0x0
	mov	z0.s, p0/m, za0h.s[w12, 0]
	uaddv	d0, p0, z0.s
	fmov	w8, s0
	smstop	sm
	//NO_APP
	cmp	w8, w20
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	cset	w2, eq
	//APP
	mrs	x1, SVCR
	//NO_APP
	//APP
	smstop	za
	//NO_APP
	bl	printf
	mov	w0, wzr
	.cfi_def_cfa wsp, 128
	ldp	x20, x19, [sp, #112]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #96]             // 16-byte Folded Reload
	ldp	d9, d8, [sp, #80]               // 16-byte Folded Reload
	ldp	d11, d10, [sp, #64]             // 16-byte Folded Reload
	ldp	d13, d12, [sp, #48]             // 16-byte Folded Reload
	ldp	d15, d14, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #128
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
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
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function work
	.type	work,@function
work:                                   // @work
	.cfi_startproc
// %bb.0:
	stp	d15, d14, [sp, #-144]!          // 16-byte Folded Spill
	.cfi_def_cfa_offset 144
	stp	d13, d12, [sp, #16]             // 16-byte Folded Spill
	stp	d11, d10, [sp, #32]             // 16-byte Folded Spill
	stp	d9, d8, [sp, #48]               // 16-byte Folded Spill
	stp	x29, x30, [sp, #64]             // 16-byte Folded Spill
	stp	x26, x25, [sp, #80]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #96]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #112]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #128]            // 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 80
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w24, -48
	.cfi_offset w25, -56
	.cfi_offset w26, -64
	.cfi_offset w30, -72
	.cfi_offset w29, -80
	.cfi_offset b8, -88
	.cfi_offset b9, -96
	.cfi_offset b10, -104
	.cfi_offset b11, -112
	.cfi_offset b12, -120
	.cfi_offset b13, -128
	.cfi_offset b14, -136
	.cfi_offset b15, -144
	mov	x19, x0
	//APP
	smstart	za
	zero	{za}
	//NO_APP
	//APP
	smstart	sm
	ptrue	p0.s
	mov	w12, #0                         // =0x0
	mov	z0.s, p0/m, za0h.s[w12, 0]
	uaddv	d0, p0, z0.s
	fmov	w21, s0
	smstop	sm
	//NO_APP
	mov	x20, xzr
	mov	w23, #20                        // =0x14
	adrp	x24, lanes
	mov	w25, w19
	//APP
	mrs	x22, SVCR
	//NO_APP
	b	.LBB1_3
.LBB1_1:                                //   in Loop: Header=BB1_3 Depth=1
	//APP
	smstart	sm
	ptrue	p0.s
	mov	w12, #0                         // =0x0
	mov	z0.s, p0/m, za0h.s[w12, 0]
	uaddv	d0, p0, z0.s
	fmov	w8, s0
	smstop	sm
	//NO_APP
	cmp	w8, w26
	cset	w8, ne
.LBB1_2:                                //   in Loop: Header=BB1_3 Depth=1
	add	x20, x20, w8, uxtw
	subs	w23, w23, #1
	add	w25, w25, w19
	b.eq	.LBB1_5
.LBB1_3:                                // =>This Inner Loop Header: Depth=1
	//APP
	smstart	sm
	ptrue	p0.s
	mov	w12, #0                         // =0x0
	mov	z0.s, w25
	mov	za0h.s[w12, 0], p0/m, z0.s
	smstop	sm
	//NO_APP
	bl	sched_yield
	//APP
	smstart	sm
	ptrue	p0.s
	mov	w12, #0                         // =0x0
	mov	z0.s, p0/m, za0h.s[w12, 0]
	uaddv	d0, p0, z0.s
	fmov	w26, s0
	smstop	sm
	//NO_APP
	bl	sched_yield
	ldr	w8, [x24, :lo12:lanes]
	mul	w8, w8, w25
	cmp	w26, w8
	b.eq	.LBB1_1
// %bb.4:                               //   in Loop: Header=BB1_3 Depth=1
	mov	w8, #1                          // =0x1
	b	.LBB1_2
.LBB1_5:
	mov	w8, #1000                       // =0x3e8
	mov	w9, #100                        // =0x64
	mul	x8, x22, x8
	mul	w9, w21, w9
	add	x8, x8, w9, sxtw
	add	x0, x8, x20
	//APP
	smstop	za
	//NO_APP
	.cfi_def_cfa wsp, 144
	ldp	x20, x19, [sp, #128]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             // 16-byte Folded Reload
	ldp	x26, x25, [sp, #80]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #64]             // 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               // 16-byte Folded Reload
	ldp	d11, d10, [sp, #32]             // 16-byte Folded Reload
	ldp	d13, d12, [sp, #16]             // 16-byte Folded Reload
	ldp	d15, d14, [sp], #144            // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w24
	.cfi_restore w25
	.cfi_restore w26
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
.Lfunc_end1:
	.size	work, .Lfunc_end1-work
	.cfi_endproc
                                        // -- End function
	.type	lanes,@object                   // @lanes
	.local	lanes
	.comm	lanes,4,4
	.type	.L.str.1,@object                // @.str.1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.asciz	"%ld\n"
	.size	.L.str.1, 5

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"first %ld %d\n"
	.size	.L.str.2, 14

	.type	.Lstr,@object                   // @str
.Lstr:
	.asciz	"no thread"
	.size	.Lstr, 10

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits

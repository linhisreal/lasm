# exit: 0
	.text
	.file	"matrix.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #96
	.cfi_def_cfa_offset 96
	stp	d15, d14, [sp, #16]             // 16-byte Folded Spill
	stp	d13, d12, [sp, #32]             // 16-byte Folded Spill
	stp	d11, d10, [sp, #48]             // 16-byte Folded Spill
	stp	d9, d8, [sp, #64]               // 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             // 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset b8, -24
	.cfi_offset b9, -32
	.cfi_offset b10, -40
	.cfi_offset b11, -48
	.cfi_offset b12, -56
	.cfi_offset b13, -64
	.cfi_offset b14, -72
	.cfi_offset b15, -80
	.cfi_remember_state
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
	bl	fork
	cbz	w0, .LBB0_2
// %bb.1:
	add	x1, sp, #12
	mov	w2, wzr
	bl	waitpid
	//APP
	smstart	sm
	ptrue	p0.s
	mov	w12, #0                         // =0x0
	mov	z0.s, p0/m, za0h.s[w12, 0]
	uaddv	d0, p0, z0.s
	fmov	w2, s0
	smstop	sm
	//NO_APP
	//APP
	smstop	za
	//NO_APP
	ldr	w8, [sp, #12]
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	asr	w1, w8, #8
	bl	printf
	mov	x0, xzr
	bl	fflush
	mov	w0, wzr
	.cfi_def_cfa wsp, 96
	ldp	x29, x30, [sp, #80]             // 16-byte Folded Reload
	ldp	d9, d8, [sp, #64]               // 16-byte Folded Reload
	ldp	d11, d10, [sp, #48]             // 16-byte Folded Reload
	ldp	d13, d12, [sp, #32]             // 16-byte Folded Reload
	ldp	d15, d14, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #96
	.cfi_def_cfa_offset 0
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
.LBB0_2:
	.cfi_restore_state
	//APP
	smstart	sm
	ptrue	p0.s
	mov	w12, #0                         // =0x0
	mov	z0.s, p0/m, za0h.s[w12, 0]
	uaddv	d0, p0, z0.s
	fmov	w2, s0
	smstop	sm
	//NO_APP
	mov	w8, #7                          // =0x7
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	//APP
	smstart	sm
	ptrue	p0.s
	mov	w12, #0                         // =0x0
	mov	z0.s, w8
	mov	za0h.s[w12, 0], p0/m, z0.s
	smstop	sm
	//NO_APP
	//APP
	mrs	x1, SVCR
	//NO_APP
	//APP
	smstart	sm
	ptrue	p0.s
	mov	w12, #0                         // =0x0
	mov	z0.s, p0/m, za0h.s[w12, 0]
	uaddv	d0, p0, z0.s
	fmov	w3, s0
	smstop	sm
	//NO_APP
	//APP
	smstop	za
	//NO_APP
	bl	printf
	mov	x0, xzr
	bl	fflush
	mov	w0, #2                          // =0x2
	bl	_exit
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"child %ld %d %d\n"
	.size	.L.str, 17

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"parent %d %d\n"
	.size	.L.str.1, 14


	.text
	.file	"threads_shared.c"
	.globl	address                         // -- Begin function address
	.p2align	2
	.type	address,@function
address:                                // @address
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x0, :tlsdesc:counter
	ldr	x1, [x0, :tlsdesc_lo12:counter]
	add	x0, x0, :tlsdesc_lo12:counter
	.tlsdesccall counter
	blr	x1
	mrs	x8, TPIDR_EL0
	add	x0, x8, x0
	.cfi_def_cfa wsp, 16
	ldp	x29, x30, [sp], #16             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end0:
	.size	address, .Lfunc_end0-address
	.cfi_endproc
                                        // -- End function
	.globl	bump                            // -- Begin function bump
	.p2align	2
	.type	bump,@function
bump:                                   // @bump
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x0, :tlsdesc:bump.calls
	ldr	x1, [x0, :tlsdesc_lo12:bump.calls]
	add	x0, x0, :tlsdesc_lo12:bump.calls
	.tlsdesccall bump.calls
	blr	x1
	mrs	x9, TPIDR_EL0
	mov	w11, #100                       // =0x64
	ldr	w8, [x9, x0]
	add	w10, w8, #1
	str	w10, [x9, x0]
	adrp	x0, :tlsdesc:later
	ldr	x1, [x0, :tlsdesc_lo12:later]
	add	x0, x0, :tlsdesc_lo12:later
	.tlsdesccall later
	blr	x1
	ldr	w12, [x9, x0]
	mov	x8, x0
	add	w12, w12, #1
	madd	w0, w10, w11, w12
	str	w12, [x9, x8]
	.cfi_def_cfa wsp, 16
	ldp	x29, x30, [sp], #16             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end1:
	.size	bump, .Lfunc_end1-bump
	.cfi_endproc
                                        // -- End function
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-64]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 64
	str	x23, [sp, #16]                  // 8-byte Folded Spill
	stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	adrp	x0, :tlsdesc:counter
	ldr	x1, [x0, :tlsdesc_lo12:counter]
	add	x0, x0, :tlsdesc_lo12:counter
	.tlsdesccall counter
	blr	x1
	mrs	x22, TPIDR_EL0
	mov	x19, x0
	ldrsw	x8, [x22, x0]
	add	x8, x8, #2
	str	w8, [x22, x0]
	adrp	x0, :tlsdesc:table
	ldr	x1, [x0, :tlsdesc_lo12:table]
	add	x0, x0, :tlsdesc_lo12:table
	.tlsdesccall table
	blr	x1
	add	x9, x22, x0
	ldr	x10, [x9, #8]
	mul	x20, x10, x8
	str	x20, [x9, #8]
	adrp	x0, :tlsdesc:blank
	ldr	x1, [x0, :tlsdesc_lo12:blank]
	add	x0, x0, :tlsdesc_lo12:blank
	.tlsdesccall blank
	blr	x1
	add	x23, x22, x0
	mov	w8, #9                          // =0x9
	ldrb	w9, [x23]
	strb	w8, [x23, #39]
	add	w9, w20, w9
	add	w8, w9, #9
	adrp	x0, :tlsdesc:total
	ldr	x1, [x0, :tlsdesc_lo12:total]
	add	x0, x0, :tlsdesc_lo12:total
	.tlsdesccall total
	blr	x1
	mov	x21, x0
	str	w8, [x22, x0]
	bl	address
	ldr	w8, [x0]
	mov	w2, w20
	add	w8, w8, #1
	str	w8, [x0]
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	ldr	w1, [x22, x19]
	ldrb	w3, [x23, #39]
	ldr	w4, [x22, x21]
	bl	printf
	bl	bump
	mov	w19, w0
	bl	bump
	mov	w2, w0
	adrp	x0, :tlsdesc:later
	ldr	x1, [x0, :tlsdesc_lo12:later]
	add	x0, x0, :tlsdesc_lo12:later
	.tlsdesccall later
	blr	x1
	ldr	w3, [x22, x0]
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	mov	w1, w19
	bl	printf
	adrp	x0, :tlsdesc:wide
	ldr	x1, [x0, :tlsdesc_lo12:wide]
	add	x0, x0, :tlsdesc_lo12:wide
	.tlsdesccall wide
	blr	x1
	ldr	d0, [x22, x0]
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	mov	w1, wzr
	fadd	d0, d0, d0
	bl	printf
	adrp	x8, :got:lr
	adrp	x9, :got:fp
	adrp	x11, :got:pairs
	ldr	x8, [x8, :got_lo12:lr]
	ldr	x9, [x9, :got_lo12:fp]
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	ldr	w8, [x8]
	ldr	w10, [x9]
	ldr	x11, [x11, :got_lo12:pairs]
	add	w8, w10, w8
	ldr	x12, [x11]
	ldr	x10, [x11, #16]
	str	w8, [x9]
	ldr	w9, [x11, #24]
	ldr	w8, [x12]
	ldr	w1, [x10]
	add	w2, w9, w8
	bl	printf
	mov	w0, wzr
	.cfi_def_cfa wsp, 64
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	ldr	x23, [sp, #16]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #64             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end2:
	.size	main, .Lfunc_end2-main
	.cfi_endproc
                                        // -- End function
	.type	table,@object                   // @table
	.section	.tdata,"awT",@progbits
	.globl	table
	.p2align	3, 0x0
table:
	.xword	1                               // 0x1
	.xword	2                               // 0x2
	.xword	3                               // 0x3
	.size	table, 24

	.type	wide,@object                    // @wide
	.globl	wide
	.p2align	6, 0x0
wide:
	.xword	0x3ff8000000000000              // double 1.5
	.size	wide, 8

	.type	fp,@object                      // @fp
	.data
	.globl	fp
	.p2align	2, 0x0
fp:
	.word	40                              // 0x28
	.size	fp, 4

	.type	lr,@object                      // @lr
	.globl	lr
	.p2align	2, 0x0
lr:
	.word	2                               // 0x2
	.size	lr, 4

	.type	shared,@object                  // @shared
	.p2align	2, 0x0
shared:
	.word	7                               // 0x7
	.size	shared, 4

	.type	pairs,@object                   // @pairs
	.globl	pairs
	.p2align	3, 0x0
pairs:
	.xword	shared
	.word	1                               // 0x1
	.zero	4
	.xword	fp
	.word	2                               // 0x2
	.zero	4
	.size	pairs, 32

	.type	counter,@object                 // @counter
	.section	.tdata,"awT",@progbits
	.p2align	2, 0x0
counter:
	.word	5                               // 0x5
	.size	counter, 4

	.type	bump.calls,@object              // @bump.calls
	.section	.tbss,"awT",@nobits
	.p2align	2, 0x0
bump.calls:
	.word	0                               // 0x0
	.size	bump.calls, 4

	.type	later,@object                   // @later
	.section	.tdata,"awT",@progbits
	.globl	later
	.p2align	2, 0x0
later:
	.word	30                              // 0x1e
	.size	later, 4

	.type	blank,@object                   // @blank
	.section	.tbss,"awT",@nobits
blank:
	.zero	40
	.size	blank, 40

	.type	total,@object                   // @total
	.globl	total
	.p2align	2, 0x0
total:
	.word	0                               // 0x0
	.size	total, 4

	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d %d %d %d\n"
	.size	.L.str, 13

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"%d %d %d\n"
	.size	.L.str.1, 10

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"%g %d\n"
	.size	.L.str.2, 7

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"%d %d\n"
	.size	.L.str.3, 7

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym fp
	.addrsig_sym shared

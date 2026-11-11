	.text
	.file	"threads.c"
	.globl	address                         // -- Begin function address
	.p2align	2
	.type	address,@function
address:                                // @address
	.cfi_startproc
// %bb.0:
	mrs	x8, TPIDR_EL0
	add	x8, x8, :tprel_hi12:counter
	add	x0, x8, :tprel_lo12_nc:counter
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
	mrs	x8, TPIDR_EL0
	mov	w11, #100                       // =0x64
	add	x9, x8, :tprel_hi12:bump.calls
	add	x8, x8, :tprel_hi12:later
	add	x9, x9, :tprel_lo12_nc:bump.calls
	add	x8, x8, :tprel_lo12_nc:later
	ldr	w10, [x9]
	add	w10, w10, #1
	str	w10, [x9]
	ldr	w9, [x8]
	add	w9, w9, #1
	madd	w0, w10, w11, w9
	str	w9, [x8]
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
	mrs	x20, TPIDR_EL0
	add	x8, x20, :tprel_hi12:counter
	add	x21, x8, :tprel_lo12_nc:counter
	add	x8, x20, :tprel_hi12:table
	ldrsw	x9, [x21]
	add	x8, x8, :tprel_lo12_nc:table
	ldr	x10, [x8, #8]
	add	x9, x9, #2
	mul	x19, x10, x9
	str	w9, [x21]
	add	x9, x20, :tprel_hi12:blank
	add	x22, x9, :tprel_lo12_nc:blank
	add	x10, x20, :tprel_hi12:total
	mov	w9, #9                          // =0x9
	add	x23, x10, :tprel_lo12_nc:total
	str	x19, [x8, #8]
	ldrb	w8, [x22]
	strb	w9, [x22, #39]
	add	w8, w19, w8
	add	w8, w8, #9
	str	w8, [x23]
	bl	address
	ldr	w8, [x0]
	mov	w2, w19
	add	w8, w8, #1
	str	w8, [x0]
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	ldr	w1, [x21]
	ldrb	w3, [x22, #39]
	ldr	w4, [x23]
	bl	printf
	bl	bump
	mov	w19, w0
	bl	bump
	add	x8, x20, :tprel_hi12:later
	mov	w2, w0
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	add	x8, x8, :tprel_lo12_nc:later
	mov	w1, w19
	ldr	w3, [x8]
	bl	printf
	add	x8, x20, :tprel_hi12:wide
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	add	x8, x8, :tprel_lo12_nc:wide
	mov	w1, wzr
	ldr	d0, [x8]
	fadd	d0, d0, d0
	bl	printf
	adrp	x8, lr
	adrp	x9, fp
	adrp	x11, pairs
	add	x11, x11, :lo12:pairs
	ldr	w8, [x8, :lo12:lr]
	ldr	w10, [x9, :lo12:fp]
	ldr	x12, [x11]
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	add	w8, w10, w8
	ldr	x10, [x11, #16]
	str	w8, [x9, :lo12:fp]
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

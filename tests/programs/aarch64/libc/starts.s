# exit: 3
	.text
	.file	"starts.c"
	.p2align	2                               // -- Begin function plain
	.type	plain,@function
plain:                                  // @plain
	.cfi_startproc
// %bb.0:
	ldr	x9, [x1]
	mov	w8, w0
	cbz	x9, .LBB0_2
// %bb.1:
	ldr	x9, [x1, #8]
	cmp	x9, #0
	cset	w2, eq
	b	.LBB0_3
.LBB0_2:
	mov	w2, wzr
.LBB0_3:
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	mov	w1, w8
	b	printf
.Lfunc_end0:
	.size	plain, .Lfunc_end0-plain
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function second
	.type	second,@function
second:                                 // @second
	.cfi_startproc
// %bb.0:
	adrp	x8, ready
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	ldr	w1, [x8, :lo12:ready]
	b	printf
.Lfunc_end1:
	.size	second, .Lfunc_end1-second
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function first
	.type	first,@function
first:                                  // @first
	.cfi_startproc
// %bb.0:
	adrp	x8, ready
	mov	w9, #1                          // =0x1
	adrp	x0, .Lstr
	add	x0, x0, :lo12:.Lstr
	str	w9, [x8, :lo12:ready]
	b	puts
.Lfunc_end2:
	.size	first, .Lfunc_end2-first
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function bye
	.type	bye,@function
bye:                                    // @bye
	.cfi_startproc
// %bb.0:
	adrp	x8, many
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	ldr	w1, [x8, :lo12:many]
	b	printf
.Lfunc_end3:
	.size	bye, .Lfunc_end3-bye
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function last
	.type	last,@function
last:                                   // @last
	.cfi_startproc
// %bb.0:
	adrp	x0, .Lstr.8
	add	x0, x0, :lo12:.Lstr.8
	b	puts
.Lfunc_end4:
	.size	last, .Lfunc_end4-last
	.cfi_endproc
                                        // -- End function
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	adrp	x0, hook
	add	x0, x0, :lo12:hook
	bl	atexit
	mov	w20, #100                       // =0x64
	adrp	x19, count
	add	x19, x19, :lo12:count
.LBB5_1:                                // =>This Inner Loop Header: Depth=1
	mov	x0, x19
	bl	atexit
	cbnz	w0, .LBB5_4
// %bb.2:                               //   in Loop: Header=BB5_1 Depth=1
	subs	w20, w20, #1
	b.ne	.LBB5_1
// %bb.3:
	adrp	x8, ready
	adrp	x0, .L.str.5
	add	x0, x0, :lo12:.L.str.5
	ldr	w1, [x8, :lo12:ready]
	bl	printf
	mov	w0, #3                          // =0x3
	b	.LBB5_5
.LBB5_4:
	mov	w0, #1                          // =0x1
.LBB5_5:
	.cfi_def_cfa wsp, 32
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end5:
	.size	main, .Lfunc_end5-main
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function hook
	.type	hook,@function
hook:                                   // @hook
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x0, .Lstr.9
	add	x0, x0, :lo12:.Lstr.9
	bl	puts
	adrp	x0, late
	add	x0, x0, :lo12:late
	.cfi_def_cfa wsp, 16
	ldp	x29, x30, [sp], #16             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	b	atexit
.Lfunc_end6:
	.size	hook, .Lfunc_end6-hook
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function count
	.type	count,@function
count:                                  // @count
	.cfi_startproc
// %bb.0:
	adrp	x8, many
	ldr	w9, [x8, :lo12:many]
	add	w9, w9, #1
	str	w9, [x8, :lo12:many]
	ret
.Lfunc_end7:
	.size	count, .Lfunc_end7-count
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function late
	.type	late,@function
late:                                   // @late
	.cfi_startproc
// %bb.0:
	adrp	x0, .Lstr.10
	add	x0, x0, :lo12:.Lstr.10
	b	puts
.Lfunc_end8:
	.size	late, .Lfunc_end8-late
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"plain %d %d\n"
	.size	.L.str, 13

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"second %d\n"
	.size	.L.str.1, 11

	.type	ready,@object                   // @ready
	.bss
	.globl	ready
	.p2align	2, 0x0
ready:
	.word	0                               // 0x0
	.size	ready, 4

	.type	.L.str.3,@object                // @.str.3
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.3:
	.asciz	"bye %d\n"
	.size	.L.str.3, 8

	.type	many,@object                    // @many
	.bss
	.globl	many
	.p2align	2, 0x0
many:
	.word	0                               // 0x0
	.size	many, 4

	.type	.L.str.5,@object                // @.str.5
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.5:
	.asciz	"main %d\n"
	.size	.L.str.5, 9

	.section	.init_array.101,"aw",@init_array
	.p2align	3, 0x0
	.xword	first
	.section	.init_array.200,"aw",@init_array
	.p2align	3, 0x0
	.xword	second
	.section	.init_array,"aw",@init_array
	.p2align	3, 0x0
	.xword	plain
	.section	.fini_array.101,"aw",@fini_array
	.p2align	3, 0x0
	.xword	last
	.section	.fini_array,"aw",@fini_array
	.p2align	3, 0x0
	.xword	bye
	.type	.Lstr,@object                   // @str
	.section	.rodata.str1.1,"aMS",@progbits,1
.Lstr:
	.asciz	"first"
	.size	.Lstr, 6

	.type	.Lstr.8,@object                 // @str.8
.Lstr.8:
	.asciz	"last"
	.size	.Lstr.8, 5

	.type	.Lstr.9,@object                 // @str.9
.Lstr.9:
	.asciz	"hook"
	.size	.Lstr.9, 5

	.type	.Lstr.10,@object                // @str.10
.Lstr.10:
	.asciz	"late"
	.size	.Lstr.10, 5

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym plain
	.addrsig_sym second
	.addrsig_sym first
	.addrsig_sym bye
	.addrsig_sym last
	.addrsig_sym hook
	.addrsig_sym count
	.addrsig_sym late

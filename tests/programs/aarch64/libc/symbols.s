	.text
	.file	"symbols.c"
	.p2align	2                               // -- Begin function add
	.type	add,@function
add:                                    // @add
	.cfi_startproc
// %bb.0:
	add	w0, w0, #1
	ret
.Lfunc_end0:
	.size	add, .Lfunc_end0-add
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function twice
	.type	twice,@function
twice:                                  // @twice
	.cfi_startproc
// %bb.0:
	lsl	w0, w0, #1
	ret
.Lfunc_end1:
	.size	twice, .Lfunc_end1-twice
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function square
	.type	square,@function
square:                                 // @square
	.cfi_startproc
// %bb.0:
	mul	w0, w0, w0
	ret
.Lfunc_end2:
	.size	square, .Lfunc_end2-square
	.cfi_endproc
                                        // -- End function
	.weak	given                           // -- Begin function given
	.p2align	2
	.type	given,@function
given:                                  // @given
	.cfi_startproc
// %bb.0:
	mov	w0, #7                          // =0x7
	ret
.Lfunc_end3:
	.size	given, .Lfunc_end3-given
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function choose
	.type	choose,@function
choose:                                 // @choose
	.cfi_startproc
// %bb.0:
	adrp	x0, second
	add	x0, x0, :lo12:second
	ret
.Lfunc_end4:
	.size	choose, .Lfunc_end4-choose
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function early
	.type	early,@function
early:                                  // @early
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	fmov	d0, #2.00000000
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	mov	w0, #1                          // =0x1
	bl	chosen
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	.cfi_def_cfa wsp, 16
	ldp	x29, x30, [sp], #16             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	b	printf
.Lfunc_end5:
	.size	early, .Lfunc_end5-early
	.cfi_endproc
                                        // -- End function
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	str	d8, [sp, #-64]!                 // 8-byte Folded Spill
	.cfi_def_cfa_offset 64
	stp	x29, x30, [sp, #8]              // 16-byte Folded Spill
	str	x23, [sp, #24]                  // 8-byte Folded Spill
	stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
	add	x29, sp, #8
	.cfi_def_cfa w29, 56
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w30, -48
	.cfi_offset w29, -56
	.cfi_offset b8, -64
	adrp	x20, __stop_commands
	add	x20, x20, :lo12:__stop_commands
	adrp	x8, __start_commands
	add	x8, x8, :lo12:__start_commands
	cmp	x8, x20
	b.hs	.LBB6_3
// %bb.1:
	adrp	x21, __start_commands
	add	x21, x21, :lo12:__start_commands
	mov	w19, wzr
	adrp	x22, between
	mov	x23, x21
.LBB6_2:                                // =>This Inner Loop Header: Depth=1
	ldr	x8, [x23, #8]
	mov	w0, #3                          // =0x3
	add	w19, w19, #1
	blr	x8
	and	w8, w21, #0x1f
	ldr	w9, [x22, :lo12:between]
	add	x23, x23, #32
	add	w8, w0, w8
	cmp	x23, x20
	add	w21, w21, #32
	add	w2, w8, w9
	str	w2, [x22, :lo12:between]
	b.lo	.LBB6_2
	b	.LBB6_4
.LBB6_3:
	adrp	x8, between
	mov	w19, wzr
	ldr	w2, [x8, :lo12:between]
.LBB6_4:
	adrp	x8, :got:__start_nothing
	adrp	x9, :got:__stop_nothing
	adrp	x0, .L.str.5
	add	x0, x0, :lo12:.L.str.5
	ldr	x8, [x8, :got_lo12:__start_nothing]
	ldr	x9, [x9, :got_lo12:__stop_nothing]
	mov	w1, w19
	sub	x8, x9, x8
	lsr	x3, x8, #5
                                        // kill: def $w3 killed $w3 killed $x3
	bl	printf
	adrp	x22, :got:missing
	adrp	x8, :got:absent
	adrp	x9, kept
	ldr	x22, [x22, :got_lo12:missing]
	ldr	x8, [x8, :got_lo12:absent]
	ldr	x9, [x9, :lo12:kept]
	cmp	x22, #0
	cset	w19, eq
	cmp	x8, #0
	cset	w20, eq
	cmp	x9, #0
	cset	w21, eq
	bl	given
	mov	w4, w0
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	mov	w1, w19
	mov	w2, w20
	mov	w3, w21
	bl	printf
	cbz	x22, .LBB6_6
// %bb.5:
	mov	w0, #1                          // =0x1
	bl	missing
	mov	w1, w0
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	bl	printf
.LBB6_6:
	fmov	d0, #2.50000000
	adrp	x1, .L.str.9
	add	x1, x1, :lo12:.L.str.9
	mov	w0, #3                          // =0x3
	bl	chosen
	adrp	x8, pointer
	fmov	d8, d0
	fmov	d0, #0.50000000
	ldr	x8, [x8, :lo12:pointer]
	adrp	x1, .L.str.10
	add	x1, x1, :lo12:.L.str.10
	mov	w0, #4                          // =0x4
	blr	x8
	fmov	d1, d0
	fmov	d0, d8
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	bl	printf
	mov	w0, wzr
	.cfi_def_cfa wsp, 64
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	ldr	x23, [sp, #24]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #8]              // 16-byte Folded Reload
	ldr	d8, [sp], #64                   // 8-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w30
	.cfi_restore w29
	.cfi_restore b8
	ret
.Lfunc_end6:
	.size	main, .Lfunc_end6-main
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function second
	.type	second,@function
second:                                 // @second
	.cfi_startproc
// %bb.0:
	str	d8, [sp, #-32]!                 // 8-byte Folded Spill
	.cfi_def_cfa_offset 32
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset b8, -32
	scvtf	d1, w0
	mov	x0, x1
	fmul	d8, d1, d0
	bl	strlen
	ucvtf	d0, x0
	fadd	d0, d8, d0
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	ldr	d8, [sp], #32                   // 8-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	.cfi_restore b8
	ret
.Lfunc_end7:
	.size	second, .Lfunc_end7-second
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"add"
	.size	.L.str, 4

	.type	add_entry,@object               // @add_entry
	.section	commands,"aw",@progbits
	.p2align	5, 0x0
add_entry:
	.xword	.L.str
	.xword	add
	.zero	16
	.size	add_entry, 32

	.type	between,@object                 // @between
	.data
	.globl	between
	.p2align	2, 0x0
between:
	.word	5                               // 0x5
	.size	between, 4

	.type	.L.str.1,@object                // @.str.1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.asciz	"twice"
	.size	.L.str.1, 6

	.type	twice_entry,@object             // @twice_entry
	.section	commands,"aw",@progbits
	.p2align	5, 0x0
twice_entry:
	.xword	.L.str.1
	.xword	twice
	.zero	16
	.size	twice_entry, 32

	.type	.L.str.2,@object                // @.str.2
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.2:
	.asciz	"square"
	.size	.L.str.2, 7

	.type	square_entry,@object            // @square_entry
	.section	commands,"aw",@progbits
	.p2align	5, 0x0
square_entry:
	.xword	.L.str.2
	.xword	square
	.zero	16
	.size	square_entry, 32

	.type	kept,@object                    // @kept
	.data
	.globl	kept
	.p2align	3, 0x0
kept:
	.xword	missing
	.size	kept, 8

	.type	pointer,@object                 // @pointer
	.globl	pointer
	.p2align	3, 0x0
pointer:
	.xword	chosen
	.size	pointer, 8

	.type	.L.str.3,@object                // @.str.3
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.3:
	.asciz	"early %g\n"
	.size	.L.str.3, 10

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"a"
	.size	.L.str.4, 2

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"%d %d %d\n"
	.size	.L.str.5, 10

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"%d %d %d %d\n"
	.size	.L.str.6, 13

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"%d\n"
	.size	.L.str.7, 4

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"%g %g\n"
	.size	.L.str.8, 7

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"ab"
	.size	.L.str.9, 3

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"abc"
	.size	.L.str.10, 4

	.section	.init_array,"aw",@init_array
	.p2align	3, 0x0
	.xword	early
	.globl	chosen
	.type	chosen,@gnu_indirect_function
.set chosen, choose
	.weak	missing
	.weak	__stop_nothing
	.weak	__start_nothing
	.weak	absent
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym add
	.addrsig_sym twice
	.addrsig_sym square
	.addrsig_sym missing
	.addrsig_sym choose
	.addrsig_sym early
	.addrsig_sym second
	.addrsig_sym add_entry
	.addrsig_sym twice_entry
	.addrsig_sym square_entry
	.addrsig_sym kept
	.addrsig_sym pointer
	.addrsig_sym __start_commands
	.addrsig_sym __stop_commands
	.addrsig_sym __stop_nothing
	.addrsig_sym __start_nothing
	.addrsig_sym absent
	.addrsig_sym chosen

	.file	"variadic.c"
	.text
	.globl	sum                             // -- Begin function sum
	.p2align	2
	.type	sum,@function
sum:                                    // @sum
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #144
	.cfi_def_cfa_offset 144
	stp	x29, x30, [sp, #96]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #112]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #128]            // 16-byte Folded Spill
	add	x29, sp, #96
	.cfi_def_cfa w29, 48
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w30, -40
	.cfi_offset w29, -48
	mov	w8, #-56                        // =0xffffffc8
	add	x9, sp, #8
	cmp	w0, #1
	stur	x8, [x29, #-8]
	add	x8, x9, #56
	add	x9, x29, #48
	stp	x1, x2, [sp, #8]
	stp	x3, x4, [sp, #24]
	stp	x5, x6, [sp, #40]
	str	x7, [sp, #56]
	stp	x9, x8, [x29, #-32]
	b.lt	.LBB0_8
// %bb.1:
	ldp	x8, x20, [x29, #-32]
	mov	w19, w0
	ldur	w9, [x29, #-8]
	mov	x0, xzr
	b	.LBB0_4
.LBB0_2:                                //   in Loop: Header=BB0_4 Depth=1
	add	x9, x20, w9, sxtw
	mov	x22, x8
	mov	x8, x9
.LBB0_3:                                //   in Loop: Header=BB0_4 Depth=1
	ldr	x1, [x8]
	bl	__adddf3
	subs	w19, w19, #1
	mov	w9, w21
	mov	x8, x22
	b.eq	.LBB0_9
.LBB0_4:                                // =>This Inner Loop Header: Depth=1
	tbnz	w9, #31, .LBB0_6
// %bb.5:                               //   in Loop: Header=BB0_4 Depth=1
	mov	w21, w9
	b	.LBB0_7
.LBB0_6:                                //   in Loop: Header=BB0_4 Depth=1
	add	w21, w9, #8
	cmn	w9, #8
	stur	w21, [x29, #-8]
	b.ls	.LBB0_2
.LBB0_7:                                //   in Loop: Header=BB0_4 Depth=1
	add	x22, x8, #8
	stur	x22, [x29, #-32]
	b	.LBB0_3
.LBB0_8:
	mov	x0, xzr
.LBB0_9:
	.cfi_def_cfa wsp, 144
	ldp	x20, x19, [sp, #128]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #96]             // 16-byte Folded Reload
	add	sp, sp, #144
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end0:
	.size	sum, .Lfunc_end0-sum
	.cfi_endproc
                                        // -- End function
	.globl	mixed                           // -- Begin function mixed
	.p2align	2
	.type	mixed,@function
mixed:                                  // @mixed
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-80]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 80
	str	x25, [sp, #16]                  // 8-byte Folded Spill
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
	.cfi_offset w25, -64
	.cfi_offset w30, -72
	.cfi_offset w29, -80
	ldrb	w24, [x0]
	cbz	w24, .LBB1_24
// %bb.1:
	ldr	w23, [x1, #24]
	mov	x19, x1
	mov	x20, xzr
	add	x22, x0, #1
	mov	w21, #1                         // =0x1
	b	.LBB1_8
.LBB1_2:                                //   in Loop: Header=BB1_8 Depth=1
	tbnz	w23, #31, .LBB1_18
// %bb.3:                               //   in Loop: Header=BB1_8 Depth=1
	mov	w24, w23
.LBB1_4:                                //   in Loop: Header=BB1_8 Depth=1
	ldr	x8, [x19]
	mov	x25, x0
	add	x9, x8, #8
	str	x9, [x19]
.LBB1_5:                                //   in Loop: Header=BB1_8 Depth=1
	ldr	x0, [x8]
.LBB1_6:                                //   in Loop: Header=BB1_8 Depth=1
	bl	__floatdidf
	mov	x1, x0
	mov	w23, w24
	mov	x0, x25
.LBB1_7:                                //   in Loop: Header=BB1_8 Depth=1
	mov	x2, x20
	bl	fma
	ldrb	w24, [x22], #1
	add	w21, w21, w21, lsl #1
	mov	x20, x0
	cbz	w24, .LBB1_25
.LBB1_8:                                // =>This Inner Loop Header: Depth=1
	mov	w0, w21
	bl	__floatunsidf
	cmp	w24, #108
	b.eq	.LBB1_2
// %bb.9:                               //   in Loop: Header=BB1_8 Depth=1
	cmp	w24, #100
	b.ne	.LBB1_12
// %bb.10:                              //   in Loop: Header=BB1_8 Depth=1
	tbnz	w23, #31, .LBB1_14
// %bb.11:                              //   in Loop: Header=BB1_8 Depth=1
	mov	w8, w23
	b	.LBB1_16
.LBB1_12:                               //   in Loop: Header=BB1_8 Depth=1
	tbnz	w23, #31, .LBB1_20
// %bb.13:                              //   in Loop: Header=BB1_8 Depth=1
	mov	w24, w23
	b	.LBB1_22
.LBB1_14:                               //   in Loop: Header=BB1_8 Depth=1
	add	w8, w23, #8
	cmn	w23, #8
	str	w8, [x19, #24]
	b.hi	.LBB1_16
// %bb.15:                              //   in Loop: Header=BB1_8 Depth=1
	ldr	x9, [x19, #8]
	add	x9, x9, w23, sxtw
	b	.LBB1_17
.LBB1_16:                               //   in Loop: Header=BB1_8 Depth=1
	ldr	x9, [x19]
	add	x10, x9, #8
	str	x10, [x19]
.LBB1_17:                               //   in Loop: Header=BB1_8 Depth=1
	ldr	x1, [x9]
	mov	w23, w8
	b	.LBB1_7
.LBB1_18:                               //   in Loop: Header=BB1_8 Depth=1
	add	w24, w23, #8
	cmn	w23, #8
	str	w24, [x19, #24]
	b.hi	.LBB1_4
// %bb.19:                              //   in Loop: Header=BB1_8 Depth=1
	ldr	x8, [x19, #8]
	mov	x25, x0
	add	x8, x8, w23, sxtw
	b	.LBB1_5
.LBB1_20:                               //   in Loop: Header=BB1_8 Depth=1
	add	w24, w23, #8
	cmn	w23, #8
	str	w24, [x19, #24]
	b.hi	.LBB1_22
// %bb.21:                              //   in Loop: Header=BB1_8 Depth=1
	ldr	x8, [x19, #8]
	mov	x25, x0
	add	x8, x8, w23, sxtw
	b	.LBB1_23
.LBB1_22:                               //   in Loop: Header=BB1_8 Depth=1
	ldr	x8, [x19]
	mov	x25, x0
	add	x9, x8, #8
	str	x9, [x19]
.LBB1_23:                               //   in Loop: Header=BB1_8 Depth=1
	ldrsw	x0, [x8]
	b	.LBB1_6
.LBB1_24:
	mov	x20, xzr
.LBB1_25:
	mov	x0, x20
	.cfi_def_cfa wsp, 80
	ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
	ldr	x25, [sp, #16]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #80             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w24
	.cfi_restore w25
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end1:
	.size	mixed, .Lfunc_end1-mixed
	.cfi_endproc
                                        // -- End function
	.globl	told                            // -- Begin function told
	.p2align	2
	.type	told,@function
told:                                   // @told
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #192
	.cfi_def_cfa_offset 192
	stp	x29, x30, [sp, #160]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #176]            // 16-byte Folded Spill
	add	x29, sp, #160
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	add	x8, sp, #8
	ldur	x11, [x29, #-16]
	stp	x1, x2, [sp, #8]
	mov	w9, #-56                        // =0xffffffc8
	add	x8, x8, #56
	add	x10, x29, #32
	add	x1, sp, #64
	mov	x19, x0
	stp	x3, x4, [sp, #24]
	stp	x5, x6, [sp, #40]
	str	x7, [sp, #56]
	stur	x9, [x29, #-8]
	stp	x10, x8, [x29, #-32]
	stp	x11, x9, [x29, #-48]
	stp	x10, x8, [x29, #-64]
	stp	x10, x8, [sp, #64]
	stp	x11, x9, [sp, #80]
	bl	mixed
	ldp	x8, x9, [x29, #-64]
	mov	x20, x0
	add	x1, sp, #64
	mov	x0, x19
	stp	x8, x9, [sp, #64]
	ldp	x8, x10, [x29, #-48]
	stp	x8, x10, [sp, #80]
	bl	mixed
	mov	x1, #-4611686018427387904       // =0xc000000000000000
	mov	x2, x20
	bl	fma
	.cfi_def_cfa wsp, 192
	ldp	x20, x19, [sp, #176]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #160]            // 16-byte Folded Reload
	add	sp, sp, #192
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end2:
	.size	told, .Lfunc_end2-told
	.cfi_endproc
                                        // -- End function
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #80
	.cfi_def_cfa_offset 80
	stp	x29, x30, [sp, #48]             // 16-byte Folded Spill
	str	x19, [sp, #64]                  // 8-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	mov	x3, #140737488355328            // =0x800000000000
	mov	w0, #3                          // =0x3
	mov	x1, #4609434218613702656        // =0x3ff8000000000000
	mov	x2, #4612248968380809216        // =0x4002000000000000
	movk	x3, #49168, lsl #48
	bl	sum
	adrp	x19, .L.str
	add	x19, x19, :lo12:.L.str
	mov	x1, x0
	mov	x0, x19
	bl	printf
	mov	x8, #4623226492472524800        // =0x4029000000000000
	mov	x9, #4622382067542392832        // =0x4026000000000000
	mov	x10, #4620693217682128896       // =0x4020000000000000
	stp	x9, x8, [sp, #24]
	mov	x8, #4621819117588971520        // =0x4024000000000000
	mov	x9, #4621256167635550208        // =0x4022000000000000
	mov	w0, #12                         // =0xc
	mov	x1, #4607182418800017408        // =0x3ff0000000000000
	mov	x2, #4611686018427387904        // =0x4000000000000000
	mov	x3, #4613937818241073152        // =0x4008000000000000
	mov	x4, #4616189618054758400        // =0x4010000000000000
	mov	x5, #4617315517961601024        // =0x4014000000000000
	mov	x6, #4618441417868443648        // =0x4018000000000000
	mov	x7, #4619567317775286272        // =0x401c000000000000
	stp	x9, x8, [sp, #8]
	str	x10, [sp]
	bl	sum
	mov	x1, x0
	mov	x0, x19
	bl	printf
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	mov	w1, #1                          // =0x1
	mov	x2, #4612811918334230528        // =0x4004000000000000
	mov	w3, #3                          // =0x3
	mov	x4, #4616752568008179712        // =0x4012000000000000
	bl	told
	mov	x1, x0
	mov	x0, x19
	bl	printf
	mov	x8, #140737488355328            // =0x800000000000
	mov	x9, #4622663542519103488        // =0x4027000000000000
	mov	w10, #10                        // =0xa
	movk	x8, #16424, lsl #48
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	stp	x9, x8, [sp, #24]
	mov	x8, #4621537642612260864        // =0x4023000000000000
	mov	w9, #8                          // =0x8
	mov	x1, #4609434218613702656        // =0x3ff8000000000000
	mov	x2, #4612811918334230528        // =0x4004000000000000
	mov	w3, #3                          // =0x3
	mov	x4, #4616752568008179712        // =0x4012000000000000
	mov	w5, #5                          // =0x5
	mov	x6, #4619004367821864960        // =0x401a000000000000
	mov	w7, #7                          // =0x7
	str	w10, [sp, #16]
	stp	x9, x8, [sp]
	bl	told
	mov	x1, x0
	mov	x0, x19
	bl	printf
	mov	w0, wzr
	.cfi_def_cfa wsp, 80
	ldp	x29, x30, [sp, #48]             // 16-byte Folded Reload
	ldr	x19, [sp, #64]                  // 8-byte Folded Reload
	add	sp, sp, #80
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end3:
	.size	main, .Lfunc_end3-main
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%.3f\n"
	.size	.L.str, 6

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"idld"
	.size	.L.str.1, 5

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"ddididlldidd"
	.size	.L.str.2, 13

	.ident	"Ubuntu clang version 20.1.2 (0ubuntu1~24.04.3)"
	.section	".note.GNU-stack","",@progbits
	.addrsig

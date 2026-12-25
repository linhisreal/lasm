# exit: 0
# vector-bits: 512
	.text
	.globl	plain                           // -- Begin function plain
	.p2align	2
	.type	plain,@function
plain:                                  // @plain
// %bb.0:
	mov	w1, w0
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	b	printf
.Lfunc_end0:
	.size	plain, .Lfunc_end0-plain
                                        // -- End function
	.globl	deeper                          // -- Begin function deeper
	.p2align	2
	.type	deeper,@function
deeper:                                 // @deeper
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	str	x19, [sp, #16]                  // 8-byte Folded Spill
	mov	x29, sp
	mov	w19, w0
	bl	plain
	cmp	w19, #2
	b.gt	.LBB1_2
// %bb.1:
	add	w0, w19, #1
	bl	own
.LBB1_2:
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	b	__arm_za_disable
.Lfunc_end1:
	.size	deeper, .Lfunc_end1-deeper
                                        // -- End function
	.globl	own                             // -- Begin function own
	.p2align	2
	.type	own,@function
own:                                    // @own
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	str	x19, [sp, #16]                  // 8-byte Folded Spill
	mov	x29, sp
	mov	w19, w0
	bl	row
	mov	w1, w19
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	mov	w2, w0
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	b	printf
.Lfunc_end2:
	.size	own, .Lfunc_end2-own
                                        // -- End function
	.globl	lazy                            // -- Begin function lazy
	.p2align	2
	.type	lazy,@function
lazy:                                   // @lazy
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	str	x19, [sp, #16]                  // 8-byte Folded Spill
	mov	x29, sp
	sub	sp, sp, #16
	rdsvl	x8, #1
	mov	x9, sp
	msub	x9, x8, x8, x9
	mov	sp, x9
	sub	x10, x29, #16
	stur	wzr, [x29, #-4]
	sturh	wzr, [x29, #-6]
	stur	x9, [x29, #-16]
	sturh	w8, [x29, #-8]
	msr	TPIDR2_EL0, x10
	bl	deeper
	smstart	za
	mrs	x8, TPIDR2_EL0
	sub	x0, x29, #16
	cbnz	x8, .LBB3_2
// %bb.1:
	bl	__arm_tpidr2_restore
.LBB3_2:
	msr	TPIDR2_EL0, xzr
	mov	sp, x29
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	ret
.Lfunc_end3:
	.size	lazy, .Lfunc_end3-lazy
                                        // -- End function
	.globl	row                             // -- Begin function row
	.p2align	2
	.type	row,@function
row:                                    // @row
// %bb.0:
	stp	d15, d14, [sp, #-112]!          // 16-byte Folded Spill
	stp	d13, d12, [sp, #16]             // 16-byte Folded Spill
	stp	d11, d10, [sp, #32]             // 16-byte Folded Spill
	stp	d9, d8, [sp, #48]               // 16-byte Folded Spill
	stp	x29, x30, [sp, #64]             // 16-byte Folded Spill
	add	x29, sp, #64
	stp	x28, x21, [sp, #80]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             // 16-byte Folded Spill
	sub	sp, sp, #16
	addsvl	sp, sp, #-1
	mov	x19, sp
	smstart	sm
	rdsvl	x8, #1
	mov	x9, sp
	msub	x8, x8, x8, x9
	mov	sp, x8
	str	wzr, [x19, #12]
	strh	wzr, [x19, #10]
	str	x8, [x19]
	mrs	x8, TPIDR2_EL0
	cbz	x8, .LBB4_2
// %bb.1:
	bl	__arm_tpidr2_save
	msr	TPIDR2_EL0, xzr
.LBB4_2:
	smstart	za
	sub	x20, sp, #256
	zero	{za}
	mov	sp, x20
	ptrue	p0.s
	mov	z0.s, w0
	mov	x12, xzr
	cntw	x21
.LBB4_3:                                // =>This Inner Loop Header: Depth=1
	index	z1.s, w12, #1
	add	z1.s, z0.s, z1.s
	mov	za0h.s[w12, 0], p0/m, z1.s
	add	x12, x12, #1
	cmp	x21, x12
	b.ne	.LBB4_3
// %bb.4:
	sub	x8, x29, #64
	str	p0, [x8, #-1, mul vl]           // 2-byte Folded Spill
	smstop	sm
	bl	lazy
	smstart	sm
	sub	x8, x29, #64
	mov	z0.s, #0                        // =0x0
	mov	x12, xzr
	ldr	p0, [x8, #-1, mul vl]           // 2-byte Folded Reload
	mov	w0, wzr
.LBB4_5:                                // =>This Inner Loop Header: Depth=1
	mov	z1.d, z0.d
	and	x8, x12, #0x3
	add	w9, w0, w0, lsl #1
	mov	z1.s, p0/m, za0h.s[w12, 0]
	add	x12, x12, #1
	cmp	x21, x12
	st1w	{ z1.s }, p0, [x20]
	ldr	w8, [x20, x8, lsl #2]
	add	w0, w8, w9
	b.ne	.LBB4_5
// %bb.6:
	smstop	za
	smstop	sm
	sub	sp, x29, #64
	ldp	x20, x19, [sp, #96]             // 16-byte Folded Reload
	ldp	x28, x21, [sp, #80]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #64]             // 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               // 16-byte Folded Reload
	ldp	d11, d10, [sp, #32]             // 16-byte Folded Reload
	ldp	d13, d12, [sp, #16]             // 16-byte Folded Reload
	ldp	d15, d14, [sp], #112            // 16-byte Folded Reload
	ret
.Lfunc_end4:
	.size	row, .Lfunc_end4-row
                                        // -- End function
	.globl	len                             // -- Begin function len
	.p2align	2
	.type	len,@function
len:                                    // @len
// %bb.0:
	stp	d15, d14, [sp, #-64]!           // 16-byte Folded Spill
	stp	d13, d12, [sp, #16]             // 16-byte Folded Spill
	stp	d11, d10, [sp, #32]             // 16-byte Folded Spill
	stp	d9, d8, [sp, #48]               // 16-byte Folded Spill
	smstart	sm
	rdvl	x0, #1
	smstop	sm
	ldp	d9, d8, [sp, #48]               // 16-byte Folded Reload
                                        // kill: def $w0 killed $w0 killed $x0
	ldp	d11, d10, [sp, #32]             // 16-byte Folded Reload
	ldp	d13, d12, [sp, #16]             // 16-byte Folded Reload
	ldp	d15, d14, [sp], #64             // 16-byte Folded Reload
	ret
.Lfunc_end5:
	.size	len, .Lfunc_end5-len
                                        // -- End function
	.globl	compat                          // -- Begin function compat
	.p2align	2
	.type	compat,@function
compat:                                 // @compat
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	mov	x29, sp
	bl	__arm_sme_state
	and	w0, w0, #0x1
	ldp	x29, x30, [sp], #16             // 16-byte Folded Reload
	ret
.Lfunc_end6:
	.size	compat, .Lfunc_end6-compat
                                        // -- End function
	.globl	copies                          // -- Begin function copies
	.p2align	2
	.type	copies,@function
copies:                                 // @copies
// %bb.0:
	stp	d15, d14, [sp, #-80]!           // 16-byte Folded Spill
	stp	d13, d12, [sp, #16]             // 16-byte Folded Spill
	stp	d11, d10, [sp, #32]             // 16-byte Folded Spill
	stp	d9, d8, [sp, #48]               // 16-byte Folded Spill
	stp	x29, x30, [sp, #64]             // 16-byte Folded Spill
	add	x29, sp, #64
	smstart	sm
	smstop	sm
	bl	memcpy
	smstart	sm
	bl	compat
	smstop	sm
	ldp	x29, x30, [sp, #64]             // 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               // 16-byte Folded Reload
	ldp	d11, d10, [sp, #32]             // 16-byte Folded Reload
	ldp	d13, d12, [sp, #16]             // 16-byte Folded Reload
	ldp	d15, d14, [sp], #80             // 16-byte Folded Reload
	ret
.Lfunc_end7:
	.size	copies, .Lfunc_end7-copies
                                        // -- End function
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	sub	sp, sp, #80
	movi	v0.2d, #0000000000000000
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	mov	x0, sp
	mov	w2, #23                         // =0x17
	stp	x29, x30, [sp, #48]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             // 16-byte Folded Spill
	add	x29, sp, #48
	str	xzr, [sp, #32]
	stp	q0, q0, [sp]
	bl	copies
	mov	w19, w0
	mov	w0, #1                          // =0x1
	bl	own
	bl	compat
	mov	w20, w0
	bl	len
	mov	w4, w0
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	mov	x1, sp
	mov	w2, w19
	mov	w3, w20
	bl	printf
	ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
	mov	w0, wzr
	ldp	x29, x30, [sp, #48]             // 16-byte Folded Reload
	add	sp, sp, #80
	ret
.Lfunc_end8:
	.size	main, .Lfunc_end8-main
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"plain %d\n"
	.size	.L.str, 10

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"%d: %d\n"
	.size	.L.str.1, 8

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"hello there, streaming"
	.size	.L.str.2, 23

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"%s %d %d %d\n"
	.size	.L.str.3, 13

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym __arm_tpidr2_save

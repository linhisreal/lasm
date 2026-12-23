	.text
	.file	"date.c"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          // -- Begin function main
.LCPI0_0:
	.word	75                              // 0x4b
	.word	4294967293                      // 0xfffffffd
	.word	50                              // 0x32
	.word	31                              // 0x1f
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_1:
	.word	13                              // 0xd
	.word	123                             // 0x7b
	.text
	.globl	main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #384
	.cfi_def_cfa_offset 384
	stp	x29, x30, [sp, #288]            // 16-byte Folded Spill
	stp	x28, x27, [sp, #304]            // 16-byte Folded Spill
	stp	x26, x25, [sp, #320]            // 16-byte Folded Spill
	stp	x24, x23, [sp, #336]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #352]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #368]            // 16-byte Folded Spill
	add	x29, sp, #288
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
	mov	x19, xzr
	adrp	x20, main.times
	add	x20, x20, :lo12:main.times
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	add	x0, x20, x19
	bl	gmtime
	ldp	q1, q0, [x0]
	ldr	q2, [x0, #32]
	ldr	x8, [x0, #48]
	add	x0, sp, #16
	str	q2, [sp, #48]
	stp	q1, q0, [sp, #16]
	ldp	w23, w22, [sp, #32]
	ldp	w25, w24, [sp, #24]
	ldp	w27, w26, [sp, #16]
	ldp	w28, w21, [sp, #40]
	str	x8, [sp, #64]
	bl	timegm
	ldr	x8, [x20, x19]
	mov	w1, w22
	mov	w2, w23
	mov	w3, w24
	mov	w4, w25
	mov	w5, w26
	cmp	x0, x8
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	cset	w8, eq
	mov	w6, w27
	mov	w7, w28
	str	w8, [sp, #8]
	str	w21, [sp]
	bl	printf
	add	x0, sp, #80
	add	x3, sp, #16
	mov	w1, #200                        // =0xc8
	adrp	x2, .L.str.1
	add	x2, x2, :lo12:.L.str.1
	bl	strftime
	add	x0, sp, #80
	bl	puts
	add	x0, sp, #80
	add	x3, sp, #16
	mov	w1, #200                        // =0xc8
	adrp	x2, .L.str.2
	add	x2, x2, :lo12:.L.str.2
	bl	strftime
	add	x0, sp, #80
	bl	puts
	add	x19, x19, #8
	cmp	x19, #64
	b.ne	.LBB0_1
// %bb.2:
	adrp	x8, .LCPI0_0
	movi	v0.2d, #0000000000000000
	add	x0, sp, #16
	ldr	q1, [x8, :lo12:.LCPI0_0]
	adrp	x8, .LCPI0_1
	str	q1, [sp, #16]
	ldr	d1, [x8, :lo12:.LCPI0_1]
	stur	q0, [sp, #56]
	stur	q0, [sp, #40]
	str	d1, [sp, #32]
	bl	mktime
	mov	x19, x0
	add	x0, sp, #16
	bl	asctime
	mov	x2, x0
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	mov	x1, x19
	bl	printf
	adrp	x19, main.times+24
	add	x19, x19, :lo12:main.times+24
	mov	x0, x19
	bl	ctime
	mov	x1, x0
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	bl	printf
	add	x1, sp, #16
	mov	x0, x19
	bl	localtime_r
	adrp	x2, .L.str.6
	add	x2, x2, :lo12:.L.str.6
	add	x0, sp, #80
	add	x3, sp, #16
	mov	w1, #200                        // =0xc8
	bl	strftime
	mov	x1, x0
	adrp	x0, .L.str.5
	add	x0, x0, :lo12:.L.str.5
                                        // kill: def $w1 killed $w1 killed $x1
	bl	printf
	adrp	x2, .L.str.8
	add	x2, x2, :lo12:.L.str.8
	add	x0, sp, #76
	add	x3, sp, #16
	mov	w1, #4                          // =0x4
	bl	strftime
	mov	x2, x0
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	add	x1, sp, #80
                                        // kill: def $w2 killed $w2 killed $x2
	bl	printf
	mov	w0, wzr
	.cfi_def_cfa wsp, 384
	ldp	x20, x19, [sp, #368]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #352]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #336]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #320]            // 16-byte Folded Reload
	ldp	x28, x27, [sp, #304]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #288]            // 16-byte Folded Reload
	add	sp, sp, #384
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
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.type	main.times,@object              // @main.times
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
main.times:
	.xword	0                               // 0x0
	.xword	-1                              // 0xffffffffffffffff
	.xword	951782400                       // 0x38bb0c00
	.xword	1709210096                      // 0x65e079f0
	.xword	1735603200                      // 0x67733400
	.xword	2147483647                      // 0x7fffffff
	.xword	-2147483648                     // 0xffffffff80000000
	.xword	-1234567890                     // 0xffffffffb669fd2e
	.size	main.times, 64

	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d-%d-%d %d:%d:%d %d %d %d\n"
	.size	.L.str, 28

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"%a %A %b %B %C %d %D %e %F %g %G %H %I %j %k %l %m %M %p %P %r"
	.size	.L.str.1, 63

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"%R %s %S %T %u %U %V %w %W %x %X %y %Y %z %% %c"
	.size	.L.str.2, 48

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"%ld %s"
	.size	.L.str.3, 7

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"%s"
	.size	.L.str.4, 3

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"%d"
	.size	.L.str.5, 3

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"[%-d|%_m|%5Y|%^a|%#p|%010j|%Ey]"
	.size	.L.str.6, 32

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	" %s %d\n"
	.size	.L.str.7, 8

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"%Y"
	.size	.L.str.8, 3

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym main.times

# exit: 3
	.arch armv7-a
	.fpu vfpv3-d16
	.eabi_attribute 28, 1
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 2
	.eabi_attribute 30, 2
	.eabi_attribute 34, 1
	.eabi_attribute 18, 4
	.file	"starts.c"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	count, %function
count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L3
.LPIC0:
	add	r2, pc
	ldr	r3, [r2]
	adds	r3, r3, #1
	str	r3, [r2]
	bx	lr
.L4:
	.align	2
.L3:
	.word	.LANCHOR0-(.LPIC0+4)
	.size	count, .-count
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"late\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	late, %function
late:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L6
.LPIC2:
	add	r0, pc
	b	printf(PLT)
.L7:
	.align	2
.L6:
	.word	.LC0-(.LPIC2+4)
	.size	late, .-late
	.section	.rodata.str1.4
	.align	2
.LC1:
	.ascii	"hook\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	hook, %function
hook:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r0, .L10
	push	{r3, lr}
.LPIC3:
	add	r0, pc
	bl	printf(PLT)
	ldr	r0, .L10+4
	pop	{r3, lr}
.LPIC4:
	add	r0, pc
	b	atexit(PLT)
.L11:
	.align	2
.L10:
	.word	.LC1-(.LPIC3+4)
	.word	late-(.LPIC4+4)
	.size	hook, .-hook
	.section	.rodata.str1.4
	.align	2
.LC2:
	.ascii	"plain %d %d\012\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	plain, %function
plain:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r1
	mov	r1, r0
	ldr	r2, [r3]
	cbz	r2, .L13
	ldr	r2, [r3, #4]
	clz	r2, r2
	lsrs	r2, r2, #5
.L13:
	ldr	r0, .L15
.LPIC5:
	add	r0, pc
	b	printf(PLT)
.L16:
	.align	2
.L15:
	.word	.LC2-(.LPIC5+4)
	.size	plain, .-plain
	.section	.init_array,"aw"
	.align	2
	.word	plain
	.section	.rodata.str1.4
	.align	2
.LC3:
	.ascii	"second %d\012\000"
	.section	.text.startup
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	second, %function
second:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L18
	ldr	r0, .L18+4
.LPIC6:
	add	r3, pc
.LPIC7:
	add	r0, pc
	ldr	r1, [r3, #4]
	b	printf(PLT)
.L19:
	.align	2
.L18:
	.word	.LANCHOR0-(.LPIC6+4)
	.word	.LC3-(.LPIC7+4)
	.size	second, .-second
	.section	.init_array.00200,"aw"
	.align	2
	.word	second
	.section	.rodata.str1.4
	.align	2
.LC4:
	.ascii	"first\012\000"
	.section	.text.startup
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	first, %function
first:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L21
	movs	r2, #1
	ldr	r0, .L21+4
.LPIC8:
	add	r3, pc
.LPIC9:
	add	r0, pc
	str	r2, [r3, #4]
	b	printf(PLT)
.L22:
	.align	2
.L21:
	.word	.LANCHOR0-(.LPIC8+4)
	.word	.LC4-(.LPIC9+4)
	.size	first, .-first
	.section	.init_array.00101,"aw"
	.align	2
	.word	first
	.section	.rodata.str1.4
	.align	2
.LC5:
	.ascii	"bye %d\012\000"
	.section	.text.exit,"ax",%progbits
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	bye, %function
bye:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L24
	ldr	r0, .L24+4
.LPIC10:
	add	r3, pc
.LPIC11:
	add	r0, pc
	ldr	r1, [r3]
	b	printf(PLT)
.L25:
	.align	2
.L24:
	.word	.LANCHOR0-(.LPIC10+4)
	.word	.LC5-(.LPIC11+4)
	.size	bye, .-bye
	.section	.fini_array,"aw"
	.align	2
	.word	bye
	.section	.rodata.str1.4
	.align	2
.LC6:
	.ascii	"last\012\000"
	.section	.text.exit
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	last, %function
last:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L27
.LPIC12:
	add	r0, pc
	b	printf(PLT)
.L28:
	.align	2
.L27:
	.word	.LC6-(.LPIC12+4)
	.size	last, .-last
	.section	.fini_array.00101,"aw"
	.align	2
	.word	last
	.section	.rodata.str1.4
	.align	2
.LC7:
	.ascii	"main %d\012\000"
	.section	.text.startup
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r0, .L37
	push	{r3, r4, r5, lr}
	movs	r4, #100
	ldr	r5, .L37+4
.LPIC13:
	add	r0, pc
.LPIC14:
	add	r5, pc
	bl	atexit(PLT)
	b	.L31
.L36:
	subs	r4, r4, #1
	beq	.L35
.L31:
	mov	r0, r5
	bl	atexit(PLT)
	cmp	r0, #0
	beq	.L36
	movs	r0, #1
	pop	{r3, r4, r5, pc}
.L35:
	ldr	r3, .L37+8
	ldr	r0, .L37+12
.LPIC15:
	add	r3, pc
.LPIC16:
	add	r0, pc
	ldr	r1, [r3, #4]
	bl	printf(PLT)
	movs	r0, #3
	pop	{r3, r4, r5, pc}
.L38:
	.align	2
.L37:
	.word	hook-(.LPIC13+4)
	.word	count-(.LPIC14+4)
	.word	.LANCHOR0-(.LPIC15+4)
	.word	.LC7-(.LPIC16+4)
	.size	main, .-main
	.global	many
	.global	ready
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	many, %object
	.size	many, 4
many:
	.space	4
	.type	ready, %object
	.size	ready, 4
ready:
	.space	4
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

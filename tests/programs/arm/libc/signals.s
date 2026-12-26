# exit: 134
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
	.file	"signals.c"
	.text
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"told %d %d %d\012\000"
	.text
	.align	1
	.p2align 2,,3
	.global	told
	.syntax unified
	.thumb
	.thumb_func
	.type	told, %function
told:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r1
	mov	r1, r0
	ldr	r0, .L3
	ldr	r3, [r2, #8]
.LPIC0:
	add	r0, pc
	ldr	r2, [r2]
	cmn	r3, #6
	ite	ne
	movne	r3, #0
	moveq	r3, #1
	b	printf(PLT)
.L4:
	.align	2
.L3:
	.word	.LC0-(.LPIC0+4)
	.size	told, .-told
	.section	.rodata.str1.4
	.align	2
.LC1:
	.ascii	"\000"
	.align	2
.LC2:
	.ascii	"%*s> %d\012\000"
	.align	2
.LC3:
	.ascii	"%*s< %d\012\000"
	.text
	.align	1
	.p2align 2,,3
	.global	nested
	.syntax unified
	.thumb
	.thumb_func
	.type	nested, %function
nested:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r5, .L11
	ldr	r2, .L11+4
	mov	r3, r4
.LPIC1:
	add	r5, pc
	ldr	r0, .L11+8
.LPIC3:
	add	r2, pc
.LPIC4:
	add	r0, pc
	ldr	r1, [r5]
	adds	r6, r1, #1
	str	r6, [r5]
	lsls	r1, r1, #1
	bl	printf(PLT)
	cmp	r4, #10
	beq	.L10
.L7:
	ldr	r5, .L11+12
	mov	r3, r4
	ldr	r2, .L11+16
.LPIC7:
	add	r5, pc
	ldr	r0, .L11+20
.LPIC9:
	add	r2, pc
.LPIC10:
	add	r0, pc
	ldr	r1, [r5]
	subs	r1, r1, #1
	str	r1, [r5]
	pop	{r4, r5, r6, lr}
	lsls	r1, r1, #1
	b	printf(PLT)
.L10:
	ldr	r3, [r5, #4]
	adds	r2, r3, #1
	cmp	r3, #1
	str	r2, [r5, #4]
	bgt	.L7
	mov	r0, r4
	bl	raise(PLT)
	movs	r0, #12
	bl	raise(PLT)
	b	.L7
.L12:
	.align	2
.L11:
	.word	.LANCHOR0-(.LPIC1+4)
	.word	.LC1-(.LPIC3+4)
	.word	.LC2-(.LPIC4+4)
	.word	.LANCHOR0-(.LPIC7+4)
	.word	.LC1-(.LPIC9+4)
	.word	.LC3-(.LPIC10+4)
	.size	nested, .-nested
	.section	.rodata.str1.4
	.align	2
.LC4:
	.ascii	"last %d\012\000"
	.text
	.align	1
	.p2align 2,,3
	.global	last
	.syntax unified
	.thumb
	.thumb_func
	.type	last, %function
last:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r1, r0
	ldr	r0, .L15
	push	{r3, lr}
.LPIC11:
	add	r0, pc
	bl	printf(PLT)
	movs	r0, #0
	pop	{r3, lr}
	b	fflush(PLT)
.L16:
	.align	2
.L15:
	.word	.LC4-(.LPIC11+4)
	.size	last, .-last
	.section	.rodata.str1.4
	.align	2
.LC5:
	.ascii	"%d %d\012\000"
	.align	2
.LC6:
	.ascii	"%d\012\000"
	.align	2
.LC7:
	.ascii	"%d\000"
	.align	2
.LC8:
	.ascii	" %d\012\000"
	.align	2
.LC9:
	.ascii	"%d %d %d\012\000"
	.align	2
.LC10:
	.ascii	"waiting %d %d %d\012\000"
	.align	2
.LC11:
	.ascii	"waiting %d\012\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 664
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r0, #10
	ldr	r5, .L19
	sub	sp, sp, #668
	ldr	r7, .L19+4
.LPIC12:
	add	r5, pc
	ldr	r6, .L19+8
	mov	r1, r5
.LPIC14:
	add	r7, pc
	bl	signal(PLT)
	mov	r1, r5
	mov	r4, r0
	movs	r0, #12
	bl	signal(PLT)
	clz	r1, r4
	clz	r2, r0
	mov	r0, r7
	lsrs	r1, r1, #5
.LPIC17:
	add	r6, pc
	lsrs	r2, r2, #5
	add	r4, sp, #384
	bl	printf(PLT)
	mov	r1, r5
	movs	r0, #10
	add	r8, sp, #524
	bl	signal(PLT)
	subs	r1, r5, r0
	clz	r1, r1
	mov	r0, r6
	lsrs	r1, r1, #5
	bl	printf(PLT)
	movs	r0, #10
	bl	raise(PLT)
	movs	r2, #136
	movs	r1, #0
	add	r0, sp, #388
	bl	memset(PLT)
	ldr	r3, .L19+12
	mov	r2, r8
	mov	r1, r4
	movs	r0, #12
.LPIC18:
	add	r3, pc
	str	r3, [sp, #384]
	movs	r3, #4
	str	r3, [sp, #516]
	bl	sigaction(PLT)
	mov	r1, r0
	ldr	r0, .L19+16
.LPIC19:
	add	r0, pc
	bl	printf(PLT)
	ldr	r1, [sp, #524]
	ldr	r0, .L19+20
	subs	r1, r1, r5
	clz	r1, r1
.LPIC21:
	add	r0, pc
	lsrs	r1, r1, #5
	bl	printf(PLT)
	movs	r0, #12
	bl	raise(PLT)
	movs	r2, #0
	mov	r1, r4
	movs	r0, #12
	movs	r3, #4
	movt	r3, 32768
	str	r3, [sp, #516]
	bl	sigaction(PLT)
	bl	getpid(PLT)
	movs	r1, #12
	bl	kill(PLT)
	mov	r2, r8
	movs	r1, #0
	movs	r0, #12
	bl	sigaction(PLT)
	ldr	r1, [sp, #524]
	mov	r4, sp
	mov	r0, r6
	clz	r1, r1
	lsrs	r1, r1, #5
	bl	printf(PLT)
	mov	r0, r4
	bl	sigemptyset(PLT)
	movs	r1, #10
	mov	r0, r4
	bl	sigaddset(PLT)
	movs	r1, #40
	mov	r0, r4
	bl	sigaddset(PLT)
	movs	r1, #10
	mov	r0, r4
	bl	sigismember(PLT)
	movs	r1, #11
	mov	r8, r0
	mov	r0, r4
	bl	sigismember(PLT)
	movs	r1, #40
	mov	r9, r0
	mov	r0, r4
	bl	sigismember(PLT)
	mov	r2, r9
	ldr	r9, .L19+24
	mov	r3, r0
	mov	r1, r8
.LPIC23:
	add	r9, pc
	mov	r0, r9
	bl	printf(PLT)
	movs	r1, #0
	mov	r0, r4
	bl	sigaddset(PLT)
	mov	r8, r0
	bl	__errno_location(PLT)
	mov	r1, r8
	ldr	r2, [r0]
	mov	r0, r7
	bl	printf(PLT)
	mov	r1, r5
	movs	r0, #40
	add	r8, sp, #256
	bl	signal(PLT)
	movs	r2, #0
	mov	r0, r2
	mov	r1, r4
	bl	sigprocmask(PLT)
	mov	r1, r0
	mov	r0, r6
	bl	printf(PLT)
	movs	r0, #10
	bl	raise(PLT)
	movs	r0, #40
	bl	raise(PLT)
	movs	r0, #10
	bl	raise(PLT)
	mov	r0, r8
	bl	sigpending(PLT)
	movs	r1, #10
	mov	r0, r8
	bl	sigismember(PLT)
	movs	r1, #11
	mov	r10, r0
	mov	r0, r8
	bl	sigismember(PLT)
	movs	r1, #40
	mov	fp, r0
	mov	r0, r8
	bl	sigismember(PLT)
	mov	r3, r0
	ldr	r0, .L19+28
	mov	r2, fp
	mov	r1, r10
.LPIC27:
	add	r0, pc
	bl	printf(PLT)
	movs	r1, #40
	mov	r0, r4
	bl	sigdelset(PLT)
	mov	r1, r4
	add	r4, sp, #128
	movs	r0, #1
	mov	r2, r4
	bl	sigprocmask(PLT)
	movs	r1, #10
	mov	r0, r4
	bl	sigismember(PLT)
	mov	r3, r0
	movs	r1, #40
	mov	r0, r4
	mov	r4, r3
	bl	sigismember(PLT)
	mov	r1, r4
	mov	r2, r0
	mov	r0, r7
	bl	printf(PLT)
	movs	r1, #1
	movs	r0, #40
	bl	signal(PLT)
	mov	r0, r8
	bl	sigpending(PLT)
	movs	r1, #40
	mov	r0, r8
	bl	sigismember(PLT)
	mov	r1, r0
	ldr	r0, .L19+32
.LPIC29:
	add	r0, pc
	bl	printf(PLT)
	mov	r1, r5
	movs	r0, #9
	bl	signal(PLT)
	mov	r4, r0
	bl	__errno_location(PLT)
	sub	r1, r4, #-1
	mov	r3, r0
	clz	r1, r1
	mov	r0, r7
	lsrs	r1, r1, #5
	ldr	r2, [r3]
	bl	printf(PLT)
	movs	r0, #17
	bl	raise(PLT)
	mov	r4, r0
	movs	r0, #0
	bl	raise(PLT)
	mov	r5, r0
	movs	r0, #99
	bl	raise(PLT)
	mov	r2, r5
	mov	r3, r0
	mov	r1, r4
	mov	r0, r9
	bl	printf(PLT)
	movs	r1, #1
	movs	r0, #15
	bl	signal(PLT)
	movs	r0, #15
	bl	raise(PLT)
	mov	r1, r0
	mov	r0, r6
	bl	printf(PLT)
	ldr	r1, .L19+36
	movs	r0, #6
.LPIC34:
	add	r1, pc
	bl	signal(PLT)
	bl	abort(PLT)
.L20:
	.align	2
.L19:
	.word	nested-(.LPIC12+4)
	.word	.LC5-(.LPIC14+4)
	.word	.LC6-(.LPIC17+4)
	.word	told-(.LPIC18+4)
	.word	.LC7-(.LPIC19+4)
	.word	.LC8-(.LPIC21+4)
	.word	.LC9-(.LPIC23+4)
	.word	.LC10-(.LPIC27+4)
	.word	.LC11-(.LPIC29+4)
	.word	last-(.LPIC34+4)
	.size	main, .-main
	.global	raised
	.global	level
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	level, %object
	.size	level, 4
level:
	.space	4
	.type	raised, %object
	.size	raised, 4
raised:
	.space	4
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

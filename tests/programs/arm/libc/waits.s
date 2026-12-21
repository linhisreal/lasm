# exit: 142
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
	.file	"waits.c"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	ring, %function
ring:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L3
.LPIC0:
	add	r3, pc
	ldr	r2, [r3]
	cmp	r0, #14
	it	eq
	addeq	r2, r2, #1
	str	r2, [r3]
	bx	lr
.L4:
	.align	2
.L3:
	.word	.LANCHOR0-(.LPIC0+4)
	.size	ring, .-ring
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC1:
	.ascii	"%d \000"
	.align	2
.LC2:
	.ascii	"%d %d %d\012\000"
	.align	2
.LC3:
	.ascii	"%d\012\000"
	.align	2
.LC4:
	.ascii	"x\000"
	.align	2
.LC5:
	.ascii	"%d %d\012\000"
	.align	2
.LC6:
	.ascii	"c\000"
	.align	2
.LC7:
	.ascii	"%c\012\000"
	.align	2
.LC8:
	.ascii	"/dev/urandom\000"
	.align	2
.LC9:
	.ascii	"%u %d \000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 504
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r5, #0
	ldr	r8, .L16
	sub	sp, sp, #516
	movs	r7, #1
	add	r6, sp, #24
	add	r4, sp, #88
	mov	r0, r6
.LPIC2:
	add	r8, pc
	strb	r5, [sp, #23]
	bl	pipe(PLT)
	ldr	r3, [r6]
	mov	ip, #4
	str	r3, [r4]
	mov	r2, r5
	ldr	r3, [r6, #4]
	movs	r1, #3
	str	r3, [r4, #8]
	mov	r0, r4
	mov	r3, #-1
	strd	ip, r3, [r4, #12]
	mov	r3, r7
	str	r7, [r4, #4]
	movt	r3, 9
	str	r3, [r4, #20]
	bl	poll(PLT)
	mov	r1, r0
	mov	r0, r8
	ldr	r10, .L16+4
	bl	printf(PLT)
	ldr	r0, .L16+8
	ldrsh	r3, [r4, #22]
.LPIC4:
	add	r10, pc
	ldrsh	r2, [r4, #14]
.LPIC3:
	add	r0, pc
	ldrsh	r1, [r4, #6]
	add	r9, sp, #256
	bl	printf(PLT)
	movs	r2, #20
	mov	r1, r7
	mov	r0, r4
	bl	poll(PLT)
	mov	r1, r0
	mov	r0, r10
	add	fp, sp, #23
	bl	printf(PLT)
	ldr	r1, .L16+12
	mov	r2, r7
	ldr	r0, [r6, #4]
.LPIC5:
	add	r1, pc
	bl	write(PLT)
	mov	r2, #-1
	mov	r1, r7
	mov	r0, r4
	bl	poll(PLT)
	mov	r1, r0
	mov	r0, r8
	bl	printf(PLT)
	ldrsh	r1, [r4, #6]
	mov	r0, r10
	bl	printf(PLT)
	movs	r2, #128
	mov	r1, r5
	mov	r0, r9
	bl	memset(PLT)
	add	r3, sp, #384
	movs	r2, #128
	mov	r1, r5
	mov	r0, r3
	bl	memset(PLT)
	str	r5, [sp]
	mov	r2, r0
	add	lr, sp, #512
	ldrd	r1, r0, [r6]
	mov	r3, r5
	add	ip, r0, #31
	cmp	r0, r5
	it	ge
	movge	ip, r0
	asr	ip, ip, #5
	add	ip, lr, ip, lsl #2
	add	lr, r1, #31
	cmp	r1, r5
	it	ge
	movge	lr, r1
	and	r1, r1, #31
	asr	lr, lr, #5
	lsl	r1, r7, r1
	str	r1, [r9, lr, lsl #2]
	and	r1, r0, #31
	add	r0, r0, r7
	lsl	r1, r7, r1
	str	r1, [ip, #-128]
	mov	r1, r9
	bl	select(PLT)
	mov	r1, r0
	mov	r0, r8
	bl	printf(PLT)
	ldr	r2, [r6, #4]
	ldr	r3, [sp, #384]
	ldr	r1, [r6]
	lsl	r2, r7, r2
	subs	r2, r2, r3
	ldr	r3, [sp, #256]
	lsl	r1, r7, r1
	clz	r2, r2
	subs	r1, r1, r3
	ldr	r3, .L16+16
	clz	r1, r1
	lsrs	r2, r2, #5
.LPIC9:
	add	r3, pc
	str	r3, [sp, #12]
	mov	r0, r3
	lsrs	r1, r1, #5
	bl	printf(PLT)
	mov	r2, r7
	mov	r1, fp
	ldr	r0, [r6]
	bl	read(PLT)
	add	ip, sp, #32
	str	ip, [sp]
	mov	r3, r5
	mov	r2, r5
	mov	r1, r9
	ldr	r0, [r6]
	movw	lr, #10000
	str	r5, [sp, #32]
	add	r0, r0, r7
	str	lr, [sp, #36]
	bl	select(PLT)
	mov	r1, r0
	mov	r0, r8
	bl	printf(PLT)
	ldr	r1, [sp, #256]
	mov	r0, r10
	clz	r1, r1
	lsrs	r1, r1, #5
	bl	printf(PLT)
	mov	r0, r5
	bl	fflush(PLT)
	bl	fork(PLT)
	mov	r9, r0
	cbnz	r0, .L6
	movw	r0, #20000
	bl	usleep(PLT)
	ldr	r1, .L16+20
	ldr	r0, [r6, #4]
	mov	r2, r7
.LPIC12:
	add	r1, pc
	bl	write(PLT)
	mov	r0, r9
	bl	_exit(PLT)
.L6:
	mov	r2, #-1
	mov	r1, r7
	mov	r0, r4
	strh	r7, [r4, #4]	@ movhi
	bl	poll(PLT)
	mov	r1, r0
	mov	r0, r8
	bl	printf(PLT)
	mov	r2, r7
	ldr	r0, [r6]
	mov	r1, fp
	bl	read(PLT)
	ldr	r0, .L16+24
	ldrb	r1, [fp]	@ zero_extendqisi2
.LPIC14:
	add	r0, pc
	bl	printf(PLT)
	mov	r2, r5
	mov	r1, r5
	mov	r0, r9
	bl	waitpid(PLT)
	ldr	r0, [r6, #4]
	bl	close(PLT)
	mov	r2, #-1
	mov	r1, r7
	mov	r0, r4
	bl	poll(PLT)
	mov	r1, r0
	mov	r0, r8
	bl	printf(PLT)
	ldrsh	r1, [r4, #6]
	mov	r0, r10
	bl	printf(PLT)
	ldr	r0, [r6]
	bl	close(PLT)
	mov	r2, r5
	mov	r1, r7
	mov	r0, r4
	bl	poll(PLT)
	mov	r1, r0
	mov	r0, r8
	add	r6, sp, #40
	bl	printf(PLT)
	ldrsh	r1, [r4, #6]
	mov	r0, r10
	ldr	r4, .L16+28
	bl	printf(PLT)
	ldr	r1, .L16+32
	movs	r0, #14
.LPIC24:
	add	r4, pc
.LPIC19:
	add	r1, pc
	bl	signal(PLT)
	movs	r0, #100
	bl	alarm(PLT)
	mov	r1, r0
	mov	r0, r8
	bl	printf(PLT)
	movs	r0, #50
	bl	alarm(PLT)
	mov	r1, r0
	mov	r0, r8
	bl	printf(PLT)
	mov	r0, r5
	bl	alarm(PLT)
	mov	r1, r0
	mov	r0, r10
	bl	printf(PLT)
	mov	r1, r5
	movw	r0, #20000
	bl	ualarm(PLT)
	bl	pause(PLT)
	mov	r1, r0
	mov	r0, r8
	bl	printf(PLT)
	bl	__errno_location(PLT)
	mov	r3, r0
	ldr	r2, [r4]
	ldr	r0, [sp, #12]
	ldr	r1, [r3]
	bl	printf(PLT)
	ldr	r3, .L16+36
.LPIC26:
	add	r3, pc
	ldm	r3, {r0, r1, r2, r3}
	stm	r6, {r0, r1, r2, r3}
	mov	r2, r5
	mov	r1, r6
	mov	r0, r5
	bl	setitimer(PLT)
.L7:
	ldr	r3, [r4]
	cmp	r3, #3
	ble	.L7
	add	r4, sp, #56
	movs	r0, #0
	mov	r1, r4
	bl	getitimer(PLT)
	ldrd	r1, r3, [sp, #60]
	cmp	r3, #0
	beq	.L15
	movs	r2, #0
.L8:
	ldr	r0, .L16+40
	movs	r5, #0
	ldr	r4, .L16+44
.LPIC28:
	add	r0, pc
	bl	printf(PLT)
	add	r1, sp, #72
.LPIC29:
	add	r4, pc
	mov	r2, r5
	mov	r0, r5
	strd	r5, r5, [r1]
	strd	r5, r5, [r1, #8]
	bl	setitimer(PLT)
	movw	r0, #15000
	ldr	r6, [r4]
	bl	usleep(PLT)
	ldr	r3, .L16+48
	ldr	r1, [r4]
.LPIC31:
	add	r3, pc
	mov	r4, r3
	mov	r0, r3
	subs	r3, r1, r6
	ldr	r6, .L16+52
	rsbs	r1, r3, #0
	adcs	r1, r1, r3
.LPIC32:
	add	r6, pc
	bl	printf(PLT)
	mov	r1, r5
	movw	r0, #20000
	bl	ualarm(PLT)
	mov	r2, #-1
	mov	r1, r5
	mov	r0, r5
	bl	poll(PLT)
	mov	r1, r0
	mov	r0, r6
	bl	printf(PLT)
	bl	__errno_location(PLT)
	mov	r3, r0
	mov	r0, r4
	ldr	r1, [r3]
	bl	printf(PLT)
	mov	r1, r5
	movw	r0, #20000
	bl	ualarm(PLT)
	movw	r2, #5000
	mov	r1, r5
	mov	r0, r5
	bl	poll(PLT)
	mov	r1, r0
	mov	r0, r4
	add	r4, sp, #112
	bl	printf(PLT)
	movs	r2, #64
	mov	r1, r5
	mov	r0, r4
	bl	memset(PLT)
	ldr	r0, .L16+56
	mov	r1, r5
.LPIC35:
	add	r0, pc
	bl	open(PLT)
	mov	r1, r4
	movs	r2, #64
	mov	r7, r0
	bl	read(PLT)
	mov	r1, r0
	mov	r0, r6
	bl	printf(PLT)
	ldrb	r6, [sp, #112]	@ zero_extendqisi2
	mov	r3, r4
	mov	r1, r5
	add	r4, sp, #175
.L9:
	ldrb	r2, [r3, #1]!	@ zero_extendqisi2
	cmp	r2, r6
	it	ne
	orrne	r1, r1, #1
	cmp	r4, r3
	bne	.L9
	ldr	r4, .L16+60
.LPIC37:
	add	r4, pc
	mov	r0, r4
	bl	printf(PLT)
	bl	getuid(PLT)
	movs	r1, #80
	mov	r5, r0
	add	r0, sp, #176
	bl	gethostname(PLT)
	mov	r2, r0
	ldr	r0, .L16+64
	mov	r1, r5
.LPIC38:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r7
	bl	isatty(PLT)
	mov	r1, r0
	mov	r0, r4
	bl	printf(PLT)
	movs	r1, #0
	movs	r0, #14
	bl	signal(PLT)
	movs	r0, #0
	bl	fflush(PLT)
	movs	r1, #0
	movw	r0, #10000
	bl	ualarm(PLT)
.L10:
	b	.L10
.L15:
	ldr	r2, [sp, #68]
	movw	r3, #5000
	cmp	r2, r3
	ite	gt
	movgt	r2, #0
	movle	r2, #1
	b	.L8
.L17:
	.align	2
.L16:
	.word	.LC1-(.LPIC2+4)
	.word	.LC3-(.LPIC4+4)
	.word	.LC2-(.LPIC3+4)
	.word	.LC4-(.LPIC5+4)
	.word	.LC5-(.LPIC9+4)
	.word	.LC6-(.LPIC12+4)
	.word	.LC7-(.LPIC14+4)
	.word	.LANCHOR0-(.LPIC24+4)
	.word	ring-(.LPIC19+4)
	.word	.LANCHOR1-(.LPIC26+4)
	.word	.LC5-(.LPIC28+4)
	.word	.LANCHOR0-(.LPIC29+4)
	.word	.LC3-(.LPIC31+4)
	.word	.LC1-(.LPIC32+4)
	.word	.LC8-(.LPIC35+4)
	.word	.LC3-(.LPIC37+4)
	.word	.LC9-(.LPIC38+4)
	.size	main, .-main
	.section	.rodata
	.align	2
	.set	.LANCHOR1,. + 0
.LC0:
	.word	0
	.word	5000
	.word	0
	.word	5000
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	rang, %object
	.size	rang, 4
rang:
	.space	4
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

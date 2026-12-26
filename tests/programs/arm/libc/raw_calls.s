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
	.file	"raw_calls.c"
	.text
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC4:
	.ascii	" \000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	say, %function
say:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	eor	r2, r1, r1, asr #31
	movw	r6, #52429
	movt	r6, 52428
	sub	sp, sp, #52
	sub	r2, r2, r1, asr #31
	add	r4, sp, #23
	mov	lr, #23
	mov	r8, #10
	strb	r8, [sp, #23]
.L2:
	umull	r5, r3, r6, r2
	mov	r5, r2
	mov	r9, lr
	cmp	r5, #9
	add	lr, lr, #-1
	lsr	r3, r3, #3
	mls	ip, r8, r3, r2
	mov	r2, r3
	add	r3, ip, #48
	strb	r3, [r4, #-1]!
	bhi	.L2
	cmp	r1, #0
	bge	.L3
	sub	lr, r9, #2
	movs	r2, #45
	add	r3, lr, #48
	add	r3, sp, r3
	strb	r2, [r3, #-48]
.L3:
	ldrb	r1, [r0]	@ zero_extendqisi2
	str	r0, [sp, #24]
	cbz	r1, .L4
	mov	r3, r0
.L5:
	mov	r1, r3
	ldrb	r2, [r3, #1]!	@ zero_extendqisi2
	cmp	r2, #0
	bne	.L5
	rsb	r0, r0, #1
	add	r1, r1, r0
.L4:
	ldr	r3, .L11
	mov	r2, sp
	rsb	r4, lr, #24
	add	r2, r2, lr
.LPIC0:
	add	r3, pc
	strd	r1, r3, [sp, #28]
	movs	r3, #0
	movs	r0, #1
	str	r4, [sp, #44]
	movs	r7, #146
	strd	r0, r2, [sp, #36]
	add	r1, sp, #24
	movs	r2, #3
	mov	r4, r3
	mov	r5, r3
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L12:
	.align	2
.L11:
	.word	.LC4-(.LPIC0+4)
	.size	say, .-say
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	dofork, %function
dofork:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	push	{r4, r5, r7}
	mov	r1, r0
	movs	r7, #2
	mov	r2, r0
	mov	r3, r0
	mov	r4, r0
	mov	r5, r0
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	pop	{r4, r5, r7}
	bx	lr
	.size	dofork, .-dofork
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	on, %function
on:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L17
	ldr	r1, [r1]
.LPIC1:
	add	r3, pc
	cmp	r1, r0
	ldr	r2, [r3]
	add	r2, r2, #1
	str	r2, [r3]
	it	ne
	movne	r2, #-1
	str	r0, [r3, #4]
	it	ne
	strne	r2, [r3, #4]
	bx	lr
.L18:
	.align	2
.L17:
	.word	.LANCHOR0-(.LPIC1+4)
	.size	on, .-on
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	act, %function
act:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4, r5, r7}
	movs	r3, #0
	movs	r7, #174
	sub	sp, sp, #28
	str	r2, [sp, #8]
	mov	r2, r3
	str	r3, [sp, #12]
	mov	r4, r2
	str	r1, [sp, #4]
	mov	r5, r2
	strd	r3, r3, [sp, #16]
	add	r1, sp, #4
	movs	r3, #8
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r7}
	bx	lr
	.size	act, .-act
	.section	.rodata.str1.4
	.align	2
.LC5:
	.ascii	"wrong at line\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	must.part.0, %function
must.part.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r1, r0
	ldr	r0, .L22
.LPIC5:
	add	r0, pc
	b	say(PLT)
.L23:
	.align	2
.L22:
	.word	.LC5-(.LPIC5+4)
	.size	must.part.0, .-must.part.0
	.section	.rodata.str1.4
	.align	2
.LC6:
	.ascii	"uid is number\000"
	.align	2
.LC7:
	.ascii	"uname\000"
	.align	2
.LC8:
	.ascii	"pipe\000"
	.align	2
.LC10:
	.ascii	"child writes\000"
	.align	2
.LC11:
	.ascii	"wait\000"
	.align	2
.LC12:
	.ascii	"status\000"
	.align	2
.LC13:
	.ascii	"readv\000"
	.align	2
.LC14:
	.ascii	"end\000"
	.align	2
.LC15:
	.ascii	"not here\000"
	.align	2
.LC16:
	.ascii	"killed by\000"
	.align	2
.LC17:
	.ascii	"sigaction\000"
	.align	2
.LC18:
	.ascii	"hits\000"
	.align	2
.LC19:
	.ascii	"last\000"
	.align	2
.LC20:
	.ascii	"mask\000"
	.align	2
.LC21:
	.ascii	"old\000"
	.align	2
.LC22:
	.ascii	"kept\000"
	.align	2
.LC23:
	.ascii	"then\000"
	.align	2
.LC24:
	.ascii	"ignore\000"
	.align	2
.LC25:
	.ascii	"bad\000"
	.align	2
.LC26:
	.ascii	"badsig\000"
	.align	2
.LC27:
	.ascii	"none\000"
	.align	2
.LC28:
	.ascii	"held\000"
	.align	2
.LC29:
	.ascii	"raw.tmp\000"
	.align	2
.LC30:
	.ascii	"open\000"
	.align	2
.LC31:
	.ascii	"abcdefgh\000"
	.align	2
.LC32:
	.ascii	"pwrite\000"
	.align	2
.LC33:
	.ascii	"pread\000"
	.align	2
.LC34:
	.ascii	"nope\000"
	.align	2
.LC35:
	.ascii	"ioctl\000"
	.align	2
.LC36:
	.ascii	"lock\000"
	.align	2
.LC37:
	.ascii	"robust\000"
	.align	2
.LC38:
	.ascii	"sysinfo\000"
	.align	2
.LC39:
	.ascii	"usage\000"
	.align	2
.LC40:
	.ascii	"res\000"
	.align	2
.LC41:
	.ascii	"limit\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 136
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r0, #0
	movs	r7, #199
	sub	sp, sp, #140
	mov	r1, r0
	mov	r2, r0
	mov	r3, r0
	mov	r4, r0
	mov	r5, r0
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	mov	r1, r0
	ldr	r6, .L84+8
	ldr	r0, .L84+12
	mvns	r1, r1
.LPIC7:
	add	r6, pc
	movs	r7, #122
.LPIC6:
	add	r0, pc
	lsrs	r1, r1, #31
	bl	say(PLT)
	add	r3, r6, #8
	mov	r6, r3
	mov	r0, r3
	str	r3, [sp, #4]
	mov	r1, r4
	mov	r2, r4
	mov	r3, r4
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	mov	r1, r0
	ldr	r0, .L84+16
	movw	r7, #359
.LPIC8:
	add	r0, pc
	bl	say(PLT)
	mov	r1, r4
	mov	r0, r6
	bl	say(PLT)
	add	r0, sp, #44
	mov	r1, r4
	mov	r2, r4
	mov	r3, r4
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	mov	r1, r0
	ldr	r0, .L84+20
.LPIC10:
	add	r0, pc
	bl	say(PLT)
	bl	dofork(PLT)
	mov	r8, r0
	cmp	r0, #0
	beq	.L72
	add	r3, sp, #120
	str	r3, [sp, #8]
.L25:
	movs	r4, #0
	add	fp, sp, #24
	movs	r7, #114
	mov	r0, r8
	mov	r1, fp
	mov	r2, r4
	mov	r3, r4
	mov	r5, r4
	str	r4, [sp, #24]
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	sub	r1, r8, r0
	ldr	r0, .L84+24
	clz	r1, r1
	add	r9, sp, #60
.LPIC13:
	add	r0, pc
	add	r10, sp, #28
	lsrs	r1, r1, #5
	movs	r7, #6
	bl	say(PLT)
	ldr	r0, .L84+28
	ldr	r1, [sp, #24]
.LPIC14:
	add	r0, pc
	bl	say(PLT)
	movs	r3, #3
	ldr	r0, [sp, #48]
	mov	r1, r4
	str	r3, [sp, #76]
	mov	r2, r4
	movs	r3, #9
	str	r4, [sp, #28]
	str	r3, [sp, #84]
	mov	r3, r4
	strd	r4, r4, [sp, #60]
	strh	r4, [sp, #68]	@ movhi
	str	r9, [sp, #80]
	str	r10, [sp, #72]
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	add	r8, sp, #72
	ldr	r0, [sp, #44]
	movs	r7, #145
	mov	r1, r8
	movs	r2, #2
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	mov	r1, r0
	ldr	r0, .L84+32
.LPIC15:
	add	r0, pc
	bl	say(PLT)
	mov	r0, r10
	movs	r1, #1
	bl	say(PLT)
	mov	r0, r9
	movs	r1, #2
	bl	say(PLT)
	ldr	r0, [sp, #44]
	mov	r1, r8
	mov	r3, r4
	movs	r2, #2
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	mov	r1, r0
	ldr	r0, .L84+36
.LPIC16:
	add	r0, pc
	bl	say(PLT)
	bl	dofork(PLT)
	mov	r8, r0
	cmp	r0, #0
	beq	.L74
.L26:
	movs	r2, #0
	movs	r7, #114
	mov	r0, r8
	mov	r1, fp
	mov	r3, r2
	mov	r4, r2
	mov	r5, r2
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	ldr	r0, .L84+40
	movs	r7, #20
	ldr	r1, [sp, #24]
.LPIC18:
	add	r0, pc
	bl	say(PLT)
	ldr	r3, .L84+44
	movs	r2, #4
	movs	r0, #10
.LPIC19:
	add	r3, pc
	str	r3, [sp, #16]
	mov	r1, r3
	bl	act(PLT)
	mov	r1, r0
	ldr	r0, .L84+48
.LPIC20:
	add	r0, pc
	bl	say(PLT)
	mov	r0, r4
	mov	r1, r4
	mov	r2, r4
	mov	r3, r4
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	movs	r7, #37
	movs	r1, #10
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	ldr	r8, .L84+52
	add	r6, sp, #52
	ldr	r0, .L84+56
	movs	r7, #175
.LPIC21:
	add	r8, pc
	vldr.64	d7, .L84	@ int
.LPIC22:
	add	r0, pc
	ldr	r1, [r8]
	bl	say(PLT)
	ldr	r0, .L84+60
	ldr	r1, [r8, #4]
.LPIC24:
	add	r0, pc
	bl	say(PLT)
	ldr	r1, .L84+64
	add	r3, sp, #32
	str	r3, [sp, #12]
.LPIC25:
	add	r1, pc
	mov	r2, r6
	str	r6, [sp, #20]
	movs	r3, #8
	vstr.64	d7, [sp, #32]	@ int
	ldm	r1, {r0, r1}
	stm	r6, {r0, r1}
	ldr	r6, [sp, #12]
	mov	r0, r4
	mov	r1, r6
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	ldr	r10, .L84+68
	mov	r1, r0
	ldr	r0, .L84+72
	movs	r7, #20
.LPIC27:
	add	r10, pc
.LPIC26:
	add	r0, pc
	bl	say(PLT)
	ldr	r1, [sp, #52]
	mov	r0, r10
	bl	say(PLT)
	mov	r0, r4
	mov	r1, r4
	mov	r2, r4
	mov	r3, r4
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	movs	r7, #37
	movs	r1, #10
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	ldr	r0, .L84+76
	movs	r7, #175
	ldr	r1, [r8]
.LPIC29:
	add	r0, pc
	bl	say(PLT)
	ldr	r2, [sp, #20]
	movs	r0, #1
	mov	r1, r6
	movs	r3, #8
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	ldr	r1, [sp, #52]
	mov	r0, r10
	bl	say(PLT)
	ldr	r0, .L84+80
	ldr	r1, [r8]
	movs	r7, #20
.LPIC32:
	add	r0, pc
	bl	say(PLT)
	mov	r2, r4
	movs	r1, #1
	movs	r0, #12
	bl	act(PLT)
	mov	r1, r0
	ldr	r0, .L84+84
.LPIC33:
	add	r0, pc
	bl	say(PLT)
	mov	r0, r4
	mov	r1, r4
	mov	r2, r4
	mov	r3, r4
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	movs	r7, #37
	movs	r1, #12
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	movs	r0, #9
	ldr	r1, [sp, #16]
	bl	act(PLT)
	mov	r1, r0
	ldr	r0, .L84+88
	movs	r7, #20
.LPIC35:
	add	r0, pc
	bl	say(PLT)
	mov	r0, r4
	mov	r1, r4
	mov	r2, r4
	mov	r3, r4
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	movs	r7, #37
	movs	r1, #99
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	mov	r1, r0
	ldr	r0, .L84+92
.LPIC36:
	add	r0, pc
	bl	say(PLT)
	mov	r1, r4
	mov	r2, r4
	mov	r3, r4
	movw	r0, #57599
	movt	r0, 1525
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	mov	r1, r0
	ldr	r0, .L84+96
.LPIC37:
	add	r0, pc
	bl	say(PLT)
	bl	dofork(PLT)
	mov	r8, r0
	cmp	r0, #0
	beq	.L75
.L27:
	movs	r2, #0
	movs	r7, #114
	mov	r0, r8
	mov	r1, fp
	mov	r3, r2
	mov	r4, r2
	mov	r5, r2
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	ldr	r0, .L84+100
	mov	r7, #322
	ldr	r10, .L84+104
	ldr	r1, [sp, #24]
.LPIC40:
	add	r0, pc
.LPIC41:
	add	r10, pc
	bl	say(PLT)
	mvn	r0, #99
	mov	r1, r10
	mov	r3, #384
	movw	r2, #578
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	mov	r8, r0
	ldr	r0, .L84+108
	cmp	r8, #2
	mov	r7, #181
	ite	le
	movle	r1, #0
	movgt	r1, #1
.LPIC42:
	add	r0, pc
	bl	say(PLT)
	ldr	r1, .L84+112
	mov	r3, r4
	mov	r0, r8
.LPIC43:
	add	r1, pc
	movs	r2, #8
	movs	r4, #4
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	mov	r1, r0
	ldr	r0, .L84+116
	movs	r7, #180
.LPIC44:
	add	r0, pc
	bl	say(PLT)
	mov	r2, r4
	mov	r0, r8
	mov	r1, r9
	mov	r3, r5
	movs	r4, #6
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	mov	r1, r0
	ldr	r0, .L84+120
	mov	r4, r5
	movs	r7, #197
.LPIC45:
	add	r0, pc
	bl	say(PLT)
	mov	r0, r9
	mov	r1, r5
	strb	r5, [sp, #64]
	strb	r5, [sp, #62]
	bl	say(PLT)
	ldr	r1, [sp, #4]
	mov	r0, r8
	mov	r2, r5
	mov	r3, r5
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	cbnz	r0, .L28
	ldr	r3, .L84+124
.LPIC46:
	add	r3, pc
	ldr	r3, [r3, #56]
	cmp	r3, #12
	beq	.L29
.L28:
	movw	r0, #337
	bl	must.part.0(PLT)
.L29:
	ldr	r3, .L84+128
.LPIC47:
	add	r3, pc
	ldr	r2, [r3, #24]
	movw	r3, #33152
	cmp	r2, r3
	bne	.L76
.L30:
	movs	r3, #0
	ldr	r2, [sp, #4]
	mvn	r0, #99
	mov	r1, r10
	mov	r4, r3
	mov	r5, r3
	movw	r7, #327
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	cbnz	r0, .L31
	ldr	r3, .L84+132
.LPIC48:
	add	r3, pc
	ldr	r3, [r3, #56]
	cmp	r3, #12
	beq	.L32
.L31:
	movw	r0, #343
	bl	must.part.0(PLT)
.L32:
	ldr	r1, .L84+136
	movs	r3, #0
	ldr	r2, [sp, #4]
	mvn	r0, #99
.LPIC49:
	add	r1, pc
	mov	r4, r3
	mov	r5, r3
	movw	r7, #327
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	adds	r0, r0, #2
	bne	.L77
.L33:
	movs	r1, #0
	ldr	r0, [sp, #4]
	movs	r7, #78
	mov	r2, r1
	mov	r3, r1
	mov	r4, r1
	mov	r5, r1
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	cmp	r0, #0
	bne	.L34
	ldr	r3, .L84+140
.LPIC50:
	add	r3, pc
	ldr	r2, [r3, #8]
	mov	r3, #4096
	movt	r3, 24414
	cmp	r2, r3
	bls	.L34
.L35:
	ldr	r6, [sp, #4]
	movs	r3, #0
	movs	r7, #54
	mov	r0, r8
	mov	r2, r6
	mov	r4, r3
	mov	r5, r3
	movw	r1, #21505
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	ldr	r9, .L84+144
	mov	r1, r0
.LPIC51:
	add	r9, pc
	mov	r0, r9
	bl	say(PLT)
	movs	r0, #77
	mov	r2, r6
	mov	r3, r4
	movw	r1, #21505
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	mov	r1, r0
	mov	r0, r9
	bl	say(PLT)
	movs	r7, #143
	mov	r0, r8
	movs	r1, #2
	mov	r2, r4
	mov	r3, r4
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	mov	r1, r0
	ldr	r0, .L84+148
	mov	r7, #338
.LPIC53:
	add	r0, pc
	bl	say(PLT)
	mov	r0, r6
	movs	r1, #12
	mov	r2, r4
	mov	r3, r4
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	mov	r1, r0
	ldr	r0, .L84+152
	mov	r7, #328
.LPIC54:
	add	r0, pc
	bl	say(PLT)
	mov	r1, r10
	mvn	r0, #99
	mov	r2, r4
	mov	r3, r4
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	movs	r7, #116
	mov	r0, r6
	mov	r1, r4
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	mov	r1, r0
	ldr	r0, .L84+156
	movs	r7, #77
.LPIC55:
	add	r0, pc
	bl	say(PLT)
	mov	r0, r4
	mov	r1, r6
	mov	r2, r4
	mov	r3, r4
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	mov	r1, r0
	ldr	r0, .L84+160
	mov	r7, #264
.LPIC56:
	add	r0, pc
	bl	say(PLT)
	movs	r0, #1
	mov	r1, r6
	mov	r2, r4
	mov	r3, r4
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	mov	r1, r0
	ldr	r0, .L84+164
	movw	r7, #369
.LPIC57:
	add	r0, pc
	bl	say(PLT)
	mov	r3, r6
	mov	r0, r4
	movs	r1, #7
	mov	r2, r4
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	mov	r1, r0
	ldr	r0, .L84+168
	add	r6, sp, #88
	movs	r7, #104
.LPIC58:
	add	r0, pc
	bl	say(PLT)
	ldr	r1, .L84+172
	movs	r2, #4
	movs	r0, #14
.LPIC59:
	add	r1, pc
	movs	r3, #5
	strd	r4, r4, [sp, #88]
	str	r3, [sp, #112]
	movw	r3, #20000
	str	r4, [sp, #96]
	str	r3, [sp, #100]
	strd	r4, r4, [sp, #104]
	str	r4, [sp, #116]
	bl	act(PLT)
	ldr	r3, .L84+176
	mov	r0, r4
	mov	r1, r6
	mov	r2, r4
.LPIC60:
	add	r3, pc
	b	.L85
.L86:
	.align	3
.L84:
	.word	512
	.word	0
	.word	.LANCHOR0-(.LPIC7+4)
	.word	.LC6-(.LPIC6+4)
	.word	.LC7-(.LPIC8+4)
	.word	.LC8-(.LPIC10+4)
	.word	.LC11-(.LPIC13+4)
	.word	.LC12-(.LPIC14+4)
	.word	.LC13-(.LPIC15+4)
	.word	.LC14-(.LPIC16+4)
	.word	.LC16-(.LPIC18+4)
	.word	on-(.LPIC19+4)
	.word	.LC17-(.LPIC20+4)
	.word	.LANCHOR0-(.LPIC21+4)
	.word	.LC18-(.LPIC22+4)
	.word	.LC19-(.LPIC24+4)
	.word	.LANCHOR2-(.LPIC25+4)
	.word	.LC21-(.LPIC27+4)
	.word	.LC20-(.LPIC26+4)
	.word	.LC22-(.LPIC29+4)
	.word	.LC23-(.LPIC32+4)
	.word	.LC24-(.LPIC33+4)
	.word	.LC25-(.LPIC35+4)
	.word	.LC26-(.LPIC36+4)
	.word	.LC27-(.LPIC37+4)
	.word	.LC16-(.LPIC40+4)
	.word	.LC29-(.LPIC41+4)
	.word	.LC30-(.LPIC42+4)
	.word	.LC31-(.LPIC43+4)
	.word	.LC32-(.LPIC44+4)
	.word	.LC33-(.LPIC45+4)
	.word	.LANCHOR0-(.LPIC46+4)
	.word	.LANCHOR0-(.LPIC47+4)
	.word	.LANCHOR0-(.LPIC48+4)
	.word	.LC34-(.LPIC49+4)
	.word	.LANCHOR0-(.LPIC50+4)
	.word	.LC35-(.LPIC51+4)
	.word	.LC36-(.LPIC53+4)
	.word	.LC37-(.LPIC54+4)
	.word	.LC38-(.LPIC55+4)
	.word	.LC39-(.LPIC56+4)
	.word	.LC40-(.LPIC57+4)
	.word	.LC41-(.LPIC58+4)
	.word	on-(.LPIC59+4)
	.word	.LANCHOR0-(.LPIC60+4)
.L85:
	str	r4, [r3]
	mov	r3, r4
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	cmp	r0, #0
	bne	.L78
.L36:
	ldr	r2, .L87
.LPIC61:
	add	r2, pc
.L37:
	ldr	r3, [r2]
	cmp	r3, #0
	beq	.L37
	ldr	r3, [r2, #4]
	cmp	r3, #14
	bne	.L79
.L38:
	movs	r0, #0
	add	r8, sp, #104
	movs	r7, #104
	mov	r1, r8
	mov	r2, r0
	mov	r3, r0
	mov	r4, r0
	mov	r5, r0
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	movs	r7, #105
	ldr	r1, [sp, #8]
	mov	r0, r2
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	ldr	r3, [sp, #128]
	subs	r3, r3, #4
	cmp	r3, #1
	bhi	.L80
.L39:
	movs	r3, #0
	ldr	r2, [sp, #8]
	movs	r7, #104
	mov	r1, r8
	mov	r0, r3
	mov	r4, r3
	mov	r5, r3
	str	r3, [sp, #112]
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	movs	r7, #105
	mov	r1, r2
	mov	r0, r3
	mov	r2, r3
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	ldrd	r3, r2, [sp, #128]
	orrs	r3, r3, r2
	beq	.L40
	mov	r0, #370
	bl	must.part.0(PLT)
.L40:
	movs	r0, #0
	movs	r7, #104
	mov	r1, r6
	mov	r2, r0
	mov	r3, r0
	mov	r4, r0
	mov	r5, r0
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	movs	r7, #29
	mov	r0, r2
	mov	r1, r2
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	adds	r0, r0, #4
	bne	.L81
.L41:
	bl	dofork(PLT)
	mov	r4, r0
	cbz	r0, .L82
	movs	r2, #0
	movs	r7, #114
	mov	r1, fp
	mov	r3, r2
	mov	r4, r2
	mov	r5, r2
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	ldr	r3, [sp, #24]
	cmp	r3, #14
	bne	.L83
.L44:
	movs	r0, #3
	add	sp, sp, #140
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L34:
	movw	r0, #345
	bl	must.part.0(PLT)
	b	.L35
.L83:
	movw	r0, #383
	bl	must.part.0(PLT)
	b	.L44
.L82:
	mov	r2, r0
	mov	r1, r0
	movs	r0, #14
	movs	r7, #104
	bl	act(PLT)
	mov	r5, r4
	mov	r0, r4
	mov	r1, r6
	mov	r2, r4
	mov	r3, r4
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
.L43:
	b	.L43
.L81:
	movw	r0, #373
	bl	must.part.0(PLT)
	b	.L41
.L80:
	mov	r0, #366
	bl	must.part.0(PLT)
	b	.L39
.L79:
	movw	r0, #363
	bl	must.part.0(PLT)
	b	.L38
.L78:
	mov	r0, #360
	bl	must.part.0(PLT)
	b	.L36
.L77:
	mov	r0, #344
	bl	must.part.0(PLT)
	b	.L33
.L76:
	movw	r0, #341
	bl	must.part.0(PLT)
	b	.L30
.L75:
	ldr	r6, [sp, #12]
	mov	r3, #16384
	movs	r7, #175
	str	r3, [sp, #32]
	mov	r1, r6
	mov	r2, r0
	movs	r3, #8
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	movs	r7, #20
	mov	r0, r8
	mov	r1, r8
	mov	r3, r8
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	movs	r7, #37
	movs	r1, #15
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	ldr	r0, .L87+4
	movs	r1, #1
	movs	r7, #175
.LPIC38:
	add	r0, pc
	bl	say(PLT)
	mov	r1, r6
	movs	r0, #1
	mov	r2, r8
	movs	r3, #8
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	ldr	r0, .L87+8
	mov	r1, r8
.LPIC39:
	add	r0, pc
	bl	say(PLT)
	b	.L27
.L74:
	movs	r7, #20
	mov	r1, r0
	mov	r2, r0
	mov	r3, r0
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	movs	r7, #37
	movs	r1, #15
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	ldr	r0, .L87+12
	mov	r1, r8
.LPIC17:
	add	r0, pc
	bl	say(PLT)
	b	.L26
.L72:
	ldr	r3, .L87+16
	add	r6, sp, #120
	movs	r7, #146
	str	r6, [sp, #8]
.LPIC11:
	add	r3, pc
	ldm	r3, {r0, r1, r2, r3}
	stm	r6, {r0, r1, r2, r3}
	ldr	r0, [sp, #48]
	mov	r1, r6
	movs	r2, #2
	mov	r3, r8
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	mov	r1, r0
	ldr	r0, .L87+20
	movs	r7, #248
.LPIC12:
	add	r0, pc
	bl	say(PLT)
	movs	r0, #7
	mov	r1, r8
	mov	r2, r8
	mov	r3, r8
	.syntax unified
@ 103 "raw_calls.c" 1
	svc 0
@ 0 "" 2
	.thumb
	.syntax unified
	b	.L25
.L88:
	.align	2
.L87:
	.word	.LANCHOR0-(.LPIC61+4)
	.word	.LC28-(.LPIC38+4)
	.word	.LC15-(.LPIC39+4)
	.word	.LC15-(.LPIC17+4)
	.word	.LANCHOR1-(.LPIC11+4)
	.word	.LC10-(.LPIC12+4)
	.size	main, .-main
	.section	.rodata.str1.4
	.align	2
.LC0:
	.ascii	"from \000"
	.align	2
.LC1:
	.ascii	"child\000"
	.section	.rodata
	.align	2
	.set	.LANCHOR2,. + 0
.LC3:
	.word	9
	.word	9
	.data
	.align	2
	.set	.LANCHOR1,. + 0
.LC9:
	.word	.LC0
	.word	5
	.word	.LC1
	.word	5
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	hits, %object
	.size	hits, 4
hits:
	.space	4
	.type	last, %object
	.size	last, 4
last:
	.space	4
	.type	big, %object
	.size	big, 512
big:
	.space	512
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

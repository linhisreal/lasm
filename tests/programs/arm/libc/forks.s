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
	.file	"forks.cpp"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL6parentv, %function
_ZL6parentv:
	.fnstart
.LFB79:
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
	.cantunwind
	.fnend
	.size	_ZL6parentv, .-_ZL6parentv
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL10grandchildPv, %function
_ZL10grandchildPv:
	.fnstart
.LFB83:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L6
	mrc	p15, 0, r3, c13, c0, 3	@ load_tp_hard
	ldr	r0, [r2, r3]
	adds	r0, r0, #5
	str	r0, [r2, r3]
	bx	lr
.L7:
	.align	2
.L6:
	.word	.LANCHOR1(tpoff)
	.cantunwind
	.fnend
	.size	_ZL10grandchildPv, .-_ZL10grandchildPv
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"outer\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL5outerv, %function
_ZL5outerv:
	.fnstart
.LFB81:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r0, .L10
	push	{r4, lr}
	.save {r4, lr}
.LPIC2:
	add	r0, pc
	ldr	r4, .L10+4
	bl	puts(PLT)
	ldr	r3, .L10+8
.LPIC3:
	add	r4, pc
	ldr	r3, [r4, r3]
	pop	{r4, lr}
	ldr	r0, [r3]
	b	fflush(PLT)
.L11:
	.align	2
.L10:
	.word	.LC0-(.LPIC2+4)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC3+4)
	.word	stdout(GOT)
	.fnend
	.size	_ZL5outerv, .-_ZL5outerv
	.section	.rodata.str1.4
	.align	2
.LC1:
	.ascii	"inside\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL6insidev, %function
_ZL6insidev:
	.fnstart
.LFB80:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r0, .L14
	push	{r4, lr}
	.save {r4, lr}
.LPIC4:
	add	r0, pc
	ldr	r4, .L14+4
	bl	puts(PLT)
	ldr	r3, .L14+8
.LPIC5:
	add	r4, pc
	ldr	r3, [r4, r3]
	pop	{r4, lr}
	ldr	r0, [r3]
	b	fflush(PLT)
.L15:
	.align	2
.L14:
	.word	.LC1-(.LPIC4+4)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC5+4)
	.word	stdout(GOT)
	.fnend
	.size	_ZL6insidev, .-_ZL6insidev
	.section	.rodata.str1.4
	.align	2
.LC2:
	.ascii	"before\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL6beforev, %function
_ZL6beforev:
	.fnstart
.LFB78:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r0, .L18
	push	{r4, lr}
	.save {r4, lr}
.LPIC6:
	add	r0, pc
	ldr	r4, .L18+4
	bl	puts(PLT)
	ldr	r3, .L18+8
.LPIC7:
	add	r4, pc
	ldr	r3, [r4, r3]
	pop	{r4, lr}
	ldr	r0, [r3]
	b	fflush(PLT)
.L19:
	.align	2
.L18:
	.word	.LC2-(.LPIC6+4)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC7+4)
	.word	stdout(GOT)
	.fnend
	.size	_ZL6beforev, .-_ZL6beforev
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL4tickPv, %function
_ZL4tickPv:
	.fnstart
.LFB85:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r4, .L26
.LPIC8:
	add	r4, pc
	ldr	r3, [r4, #4]
	cmp	r3, #0
	blt	.L21
	movw	r5, #16959
	movt	r5, 15
.L23:
	ldr	r3, [r4, #4]
	cmp	r3, r5
	ittt	le
	ldrle	r3, [r4, #4]
	addle	r3, r3, #1
	strle	r3, [r4, #4]
	bl	sched_yield(PLT)
	ldr	r3, [r4, #4]
	cmp	r3, #0
	bge	.L23
.L21:
	movs	r0, #0
	pop	{r3, r4, r5, pc}
.L27:
	.align	2
.L26:
	.word	.LANCHOR0-(.LPIC8+4)
	.cantunwind
	.fnend
	.size	_ZL4tickPv, .-_ZL4tickPv
	.section	.rodata.str1.4
	.align	2
.LC3:
	.ascii	"status %d %d\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL6finishi, %function
_ZL6finishi:
	.fnstart
.LFB82:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	.save {r4, lr}
	movs	r2, #0
	ldr	r4, .L30
	.pad #8
	sub	sp, sp, #8
	add	r1, sp, #4
.LPIC14:
	add	r4, pc
	str	r2, [sp, #4]
	bl	waitpid(PLT)
	ldr	r3, [sp, #4]
	movs	r0, #2
	ldr	r1, .L30+4
	tst	r3, #127
.LPIC13:
	add	r1, pc
	ite	eq
	moveq	r2, #1
	movne	r2, #0
	ubfx	r3, r3, #8, #8
	bl	__printf_chk(PLT)
	ldr	r3, .L30+8
	ldr	r3, [r4, r3]
	ldr	r0, [r3]
	bl	fflush(PLT)
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L31:
	.align	2
.L30:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC14+4)
	.word	.LC3-(.LPIC13+4)
	.word	stdout(GOT)
	.fnend
	.size	_ZL6finishi, .-_ZL6finishi
	.section	.rodata.str1.4
	.align	2
.LC4:
	.ascii	"own %d round %d %d self %d busy %d\012\000"
	.align	2
.LC5:
	.ascii	"still %d\012\000"
	.align	2
.LC6:
	.ascii	"grandchild %ld own %d\012\000"
	.align	2
.LC7:
	.ascii	"heap %d\012\000"
	.align	2
.LC8:
	.ascii	"inner own %d\012\000"
	.align	2
.LC9:
	.ascii	"parent own %d\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL6workerPv, %function
_ZL6workerPv:
	.fnstart
.LFB84:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	.save {r4, r5, r6, r7, r8, r9, lr}
	mrc	p15, 0, r5, c13, c0, 3	@ load_tp_hard
	ldr	r6, .L40
	vpush.64	{d8, d9, d10, d11}
	.vsave {d8, d9, d10, d11}
	mov	r4, r0
	.pad #44
	sub	sp, sp, #44
	mov	r0, #4194304
	movs	r3, #40
	str	r3, [r6, r5]
	bl	fesetround(PLT)
	bl	fork(PLT)
	cmp	r0, #0
	bne	.L33
	vmov.f64	d8, #1.0e+0
	ldr	r9, .L40+4
	movs	r2, #0
	movs	r3, #0
	movt	r3, 16392
	vstr.64	d8, [sp, #24]
	strd	r2, [sp, #32]
	bl	fegetround(PLT)
	vldr.64	d11, [sp, #24]
	mov	r7, r0
	vldr.64	d10, [sp, #32]
	bl	pthread_self(PLT)
	ldr	r4, [r4]
.LPIC15:
	add	r9, pc
	ldr	r8, [r6, r5]
	subs	r4, r4, r0
	add	r0, r9, #8
	vldr.64	d9, [sp, #32]
	bl	pthread_mutex_trylock(PLT)
	vdiv.f64	d7, d11, d10
	sub	r0, #16
	ldr	r1, .L40+8
	clz	r4, r4
	clz	r0, r0
	mov	r2, r8
	lsrs	r4, r4, #5
.LPIC16:
	add	r1, pc
	lsrs	r0, r0, #5
	str	r4, [sp, #4]
	str	r0, [sp, #8]
	movs	r0, #2
	mov	r4, #1000
	vmul.f64	d7, d7, d9
	vcmpe.f64	d7, d8
	vmrs	APSR_nzcv, FPSCR
	ite	gt
	movgt	r3, #1
	movle	r3, #0
	str	r3, [sp]
	sub	r3, r7, #4194304
	clz	r3, r3
	lsrs	r3, r3, #5
	bl	__printf_chk(PLT)
	ldr	r7, [r9, #4]
.L34:
	bl	sched_yield(PLT)
	subs	r4, r4, #1
	bne	.L34
	ldr	r3, .L40+12
	movs	r0, #2
	ldr	r1, .L40+16
.LPIC18:
	add	r3, pc
.LPIC19:
	add	r1, pc
	ldr	r2, [r3, #4]
	subs	r2, r7, r2
	clz	r2, r2
	lsrs	r2, r2, #5
	bl	__printf_chk(PLT)
	ldr	r2, .L40+20
	mov	r3, r4
	mov	r1, r4
.LPIC20:
	add	r2, pc
	add	r0, sp, #20
	bl	pthread_create(PLT)
	add	r1, sp, #16
	ldr	r0, [sp, #20]
	bl	pthread_join(PLT)
	ldr	r1, .L40+24
	ldr	r3, [r6, r5]
	movs	r0, #2
	ldr	r2, [sp, #16]
.LPIC21:
	add	r1, pc
	bl	__printf_chk(PLT)
	mov	r0, #3392
	movt	r0, 3
	bl	malloc(PLT)
	ldr	r1, .L40+28
	subs	r2, r0, #0
	mov	r0, #2
	it	ne
	movne	r2, #1
.LPIC22:
	add	r1, pc
	bl	__printf_chk(PLT)
	bl	fork(PLT)
	cbz	r0, .L39
	bl	_ZL6finishi(PLT)
	movs	r0, #0
	add	sp, sp, #44
	@ sp needed
	vldm	sp!, {d8-d11}
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L33:
	bl	_ZL6finishi(PLT)
	ldr	r1, .L40+32
	ldr	r2, [r6, r5]
	movs	r0, #2
.LPIC24:
	add	r1, pc
	bl	__printf_chk(PLT)
	movs	r0, #0
	add	sp, sp, #44
	@ sp needed
	vldm	sp!, {d8-d11}
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L39:
	ldr	r1, .L40+36
	movs	r0, #2
	ldr	r2, [r6, r5]
.LPIC23:
	add	r1, pc
	bl	__printf_chk(PLT)
	movs	r0, #9
	bl	exit(PLT)
.L41:
	.align	2
.L40:
	.word	.LANCHOR1(tpoff)
	.word	.LANCHOR0-(.LPIC15+4)
	.word	.LC4-(.LPIC16+4)
	.word	.LANCHOR0-(.LPIC18+4)
	.word	.LC5-(.LPIC19+4)
	.word	_ZL10grandchildPv-(.LPIC20+4)
	.word	.LC6-(.LPIC21+4)
	.word	.LC7-(.LPIC22+4)
	.word	.LC9-(.LPIC24+4)
	.word	.LC8-(.LPIC23+4)
	.fnend
	.size	_ZL6workerPv, .-_ZL6workerPv
	.section	.rodata.str1.4
	.align	2
.LC10:
	.ascii	"round %d\012\000"
	.align	2
.LC11:
	.ascii	"from the first\000"
	.align	2
.LC12:
	.ascii	"%d parents\012\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	.fnstart
.LFB86:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	mov	r0, #8388608
	ldr	r4, .L48
	.pad #8
	sub	sp, sp, #8
	bl	fesetround(PLT)
	ldr	r3, .L48+4
.LPIC25:
	add	r4, pc
	ldr	r6, [r4, r3]
	ldr	r0, [r6]
	bl	fflush(PLT)
	bl	fork(PLT)
	cmp	r0, #0
	beq	.L46
	bl	_ZL6finishi(PLT)
	ldr	r2, .L48+8
	ldr	r1, .L48+12
	ldr	r0, .L48+16
.LPIC27:
	add	r2, pc
.LPIC28:
	add	r1, pc
	ldr	r5, .L48+20
.LPIC29:
	add	r0, pc
	bl	pthread_atfork(PLT)
	ldr	r2, .L48+24
	movs	r1, #0
.LPIC32:
	add	r5, pc
.LPIC30:
	add	r2, pc
	mov	r0, r1
	bl	pthread_atfork(PLT)
	ldr	r2, .L48+28
	movs	r3, #0
	add	r4, r5, #8
	mov	r1, r3
.LPIC31:
	add	r2, pc
	mov	r0, sp
	bl	pthread_create(PLT)
	mov	r0, r4
	bl	pthread_mutex_lock(PLT)
	ldr	r2, .L48+32
	add	r3, sp, #4
	movs	r1, #0
	mov	r0, r3
.LPIC33:
	add	r2, pc
	bl	pthread_create(PLT)
	movs	r1, #0
	ldr	r0, [sp, #4]
	bl	pthread_join(PLT)
	mov	r0, r4
	bl	pthread_mutex_unlock(PLT)
	bl	fork(PLT)
	mov	r4, r0
	cbz	r0, .L47
	bl	_ZL6finishi(PLT)
	ldr	r0, [sp]
	movs	r1, #0
	mov	r3, #-1
	str	r3, [r5, #4]
	bl	pthread_join(PLT)
	ldr	r1, .L48+36
	movs	r0, #2
	ldr	r2, [r5]
.LPIC38:
	add	r1, pc
	bl	__printf_chk(PLT)
	movs	r0, #0
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L46:
	bl	fegetround(PLT)
	ldr	r1, .L48+40
	sub	r3, r0, #8388608
	movs	r0, #2
	rsbs	r2, r3, #0
.LPIC26:
	add	r1, pc
	adcs	r2, r2, r3
	bl	__printf_chk(PLT)
	movs	r0, #4
	bl	exit(PLT)
.L47:
	ldr	r0, .L48+44
.LPIC35:
	add	r0, pc
	bl	puts(PLT)
	ldr	r0, [r6]
	bl	fflush(PLT)
	mov	r0, r4
	bl	pthread_exit(PLT)
.L49:
	.align	2
.L48:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC25+4)
	.word	stdout(GOT)
	.word	_ZL6insidev-(.LPIC27+4)
	.word	_ZL6parentv-(.LPIC28+4)
	.word	_ZL6beforev-(.LPIC29+4)
	.word	.LANCHOR0-(.LPIC32+4)
	.word	_ZL5outerv-(.LPIC30+4)
	.word	_ZL4tickPv-(.LPIC31+4)
	.word	_ZL6workerPv-(.LPIC33+4)
	.word	.LC12-(.LPIC38+4)
	.word	.LC10-(.LPIC26+4)
	.word	.LC11-(.LPIC35+4)
	.fnend
	.size	main, .-main
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	_ZL7parents, %object
	.size	_ZL7parents, 4
_ZL7parents:
	.space	4
	.type	_ZL5beats, %object
	.size	_ZL5beats, 4
_ZL5beats:
	.space	4
	.type	_ZL4lock, %object
	.size	_ZL4lock, 24
_ZL4lock:
	.space	24
	.section	.tdata,"awT",%progbits
	.align	2
	.set	.LANCHOR1,. + 0
	.type	_ZL3own, %object
	.size	_ZL3own, 4
_ZL3own:
	.word	1
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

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
	.file	"system.c"
	.text
	.align	1
	.p2align 2,,3
	.global	through
	.syntax unified
	.thumb
	.thumb_func
	.type	through, %function
through:
	@ args = 4, pretend = 8, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r2, r3}
	mov	r3, r1
	push	{lr}
	sub	sp, sp, #12
	add	r2, sp, #16
	ldr	r1, [r2], #4
	str	r2, [sp, #4]
	cbz	r3, .L2
	mov	r0, r3
	bl	vasprintf(PLT)
	add	sp, sp, #12
	@ sp needed
	ldr	lr, [sp], #4
	add	sp, sp, #8
	bx	lr
.L2:
	bl	vdprintf(PLT)
	add	sp, sp, #12
	@ sp needed
	ldr	lr, [sp], #4
	add	sp, sp, #8
	bx	lr
	.size	through, .-through
	.align	1
	.p2align 2,,3
	.global	since
	.syntax unified
	.thumb
	.thumb_func
	.type	since, %function
since:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{lr}
	sub	sp, sp, #20
	mov	r3, sp
	stm	r3, {r0, r1}
	add	r1, sp, #8
	movs	r0, #1
	bl	clock_gettime(PLT)
	ldr	r2, [sp, #12]
	ldr	r0, [sp, #4]
	vldr.64	d5, .L8
	subs	r2, r2, r0
	vmov	s15, r2	@ int
	ldr	r3, [sp, #8]
	vcvt.f64.s32	d7, s15
	ldr	r1, [sp]
	subs	r3, r3, r1
	vmov	s0, r3	@ int
	vdiv.f64	d6, d7, d5
	vcvt.f64.s32	d0, s0
	vadd.f64	d0, d6, d0
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L9:
	.align	3
.L8:
	.word	0
	.word	1104006501
	.size	since, .-since
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC2:
	.ascii	"direct\000"
	.align	2
.LC3:
	.ascii	"%s %5.2f\012\000"
	.align	2
.LC4:
	.ascii	"%d\012\000"
	.align	2
.LC5:
	.ascii	"answer\000"
	.align	2
.LC6:
	.ascii	"%d-%s-%x\000"
	.align	2
.LC7:
	.ascii	"%d %s\012\000"
	.align	2
.LC8:
	.ascii	"%0300d\000"
	.align	2
.LC9:
	.ascii	"%d %c\012\000"
	.align	2
.LC10:
	.ascii	"[%d]\012\000"
	.align	2
.LC11:
	.ascii	"\000"
	.align	2
.LC12:
	.ascii	"<%s>\000"
	.align	2
.LC13:
	.ascii	"%.17g\000"
	.align	2
.LC14:
	.ascii	" %ld\000"
	.align	2
.LC15:
	.ascii	" %ld\012\000"
	.align	2
.LC16:
	.ascii	" %d\012\000"
	.align	2
.LC17:
	.ascii	"%d %d %d\012\000"
	.align	2
.LC18:
	.ascii	"%d \000"
	.align	2
.LC19:
	.ascii	"%u\012\000"
	.align	2
.LC20:
	.ascii	"%d %d %d %d\012\000"
	.align	2
.LC21:
	.ascii	"%d %d\012\000"
	.align	2
.LC22:
	.ascii	"%d\000"
	.align	2
.LC23:
	.ascii	" %d\000"
	.align	2
.LC24:
	.ascii	"%d %d\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	movs	r0, #0
	ldr	r7, .L18+48
	sub	sp, sp, #68
	ldr	r6, .L18+52
	adr	r5, .L18+32
	ldrd	r4, [r5]
	bl	fflush(PLT)
	strd	r4, [sp]
	movs	r0, #1
	ldr	r2, .L18+56
	add	r5, sp, #16
	ldr	r1, .L18+60
.LPIC15:
	add	r7, pc
	ldr	r4, .L18+64
.LPIC0:
	add	r2, pc
.LPIC1:
	add	r1, pc
.LPIC16:
	add	r6, pc
.LPIC2:
	add	r4, pc
	bl	dprintf(PLT)
	mov	r1, r0
	mov	r0, r4
	bl	printf(PLT)
	movs	r1, #255
	ldr	r3, .L18+68
	movs	r2, #42
	str	r1, [sp]
	mov	r0, r5
	ldr	r1, .L18+72
.LPIC3:
	add	r3, pc
.LPIC4:
	add	r1, pc
	bl	asprintf(PLT)
	mov	r1, r0
	ldr	r0, .L18+76
	ldr	r2, [sp, #16]
.LPIC5:
	add	r0, pc
	bl	printf(PLT)
	ldr	r0, [sp, #16]
	bl	free(PLT)
	ldr	r1, .L18+80
	movs	r2, #7
	mov	r0, r5
.LPIC6:
	add	r1, pc
	bl	asprintf(PLT)
	mov	r1, r0
	mov	r0, r4
	bl	printf(PLT)
	ldr	r0, [sp, #16]
	bl	strlen(PLT)
	ldr	r3, [sp, #16]
	mov	r1, r0
	ldr	r0, .L18+84
	ldrb	r2, [r3, #299]	@ zero_extendqisi2
.LPIC8:
	add	r0, pc
	bl	printf(PLT)
	ldr	r0, [sp, #16]
	bl	free(PLT)
	movs	r0, #0
	bl	fflush(PLT)
	ldr	r2, .L18+88
	movs	r3, #5
	movs	r1, #0
.LPIC9:
	add	r2, pc
	movs	r0, #1
	bl	through(PLT)
	mov	r1, r0
	mov	r0, r4
	bl	printf(PLT)
	ldr	r3, .L18+92
	ldr	r2, .L18+96
	mov	r1, r5
	ldr	r5, .L18+100
.LPIC11:
	add	r3, pc
.LPIC12:
	add	r2, pc
	movs	r0, #0
	bl	through(PLT)
.LPIC14:
	add	r5, pc
	mov	r1, r0
	mov	r0, r4
	movs	r4, #2
	bl	printf(PLT)
	ldr	r0, [sp, #16]
	bl	puts(PLT)
.L11:
	bl	drand48(PLT)
	mov	r0, r5
	vmov	r2, r3, d0
	bl	printf(PLT)
	bl	lrand48(PLT)
	mov	r1, r0
	mov	r0, r7
	bl	printf(PLT)
	bl	mrand48(PLT)
	mov	r1, r0
	mov	r0, r6
	bl	printf(PLT)
	movw	r0, #53191
	movt	r0, 65535
	bl	srand48(PLT)
	cmp	r4, #1
	mov	r4, #1
	bne	.L11
	ldr	r3, .L18+104
	add	r4, sp, #48
.LPIC17:
	add	r3, pc
	add	r2, r3, #8
	ldm	r3, {r0, r1}
	str	r0, [sp, #24]
	strh	r1, [sp, #28]	@ movhi
	ldm	r2, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2}
	strh	r3, [r4]	@ movhi
	add	r4, sp, #24
	mov	r0, r4
	bl	erand48(PLT)
	mov	r0, r5
	vmov	r2, r3, d0
	bl	printf(PLT)
	mov	r0, r4
	bl	nrand48(PLT)
	mov	r1, r0
	mov	r0, r7
	bl	printf(PLT)
	mov	r0, r4
	bl	jrand48(PLT)
	mov	r1, r0
	mov	r0, r7
	bl	printf(PLT)
	ldr	r0, .L18+108
	ldrh	r1, [sp, #26]
.LPIC22:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r4
	bl	seed48(PLT)
	ldrh	r1, [r0]
	ldrh	r3, [r0, #4]
	movs	r4, #4
	ldrh	r2, [r0, #2]
	ldr	r0, .L18+112
.LPIC23:
	add	r0, pc
	bl	printf(PLT)
	add	r0, sp, #48
	bl	lcong48(PLT)
	bl	drand48(PLT)
	mov	r0, r5
	vmov	r2, r3, d0
	add	r5, sp, #20
	bl	printf(PLT)
	bl	mrand48(PLT)
	mov	r1, r0
	mov	r0, r6
	ldr	r6, .L18+116
	bl	printf(PLT)
	mov	r3, #2024
.LPIC26:
	add	r6, pc
	str	r3, [sp, #20]
.L12:
	mov	r0, r5
	bl	rand_r(PLT)
	mov	r1, r0
	mov	r0, r6
	bl	printf(PLT)
	subs	r4, r4, #1
	bne	.L12
	ldr	r0, .L18+120
	mov	r9, #-1
	ldr	r1, [sp, #20]
.LPIC27:
	add	r0, pc
	ldr	r8, .L18+124
	bl	printf(PLT)
	movs	r0, #30
	bl	sysconf(PLT)
	mov	r5, r0
	bl	getpagesize(PLT)
	mov	r6, r0
	movs	r0, #2
.LPIC33:
	add	r8, pc
	bl	sysconf(PLT)
	mov	r7, r0
	movs	r0, #60
	bl	sysconf(PLT)
	str	r0, [sp]
	ldr	r0, .L18+128
	mov	r2, r6
	mov	r1, r5
	mov	r3, r7
.LPIC28:
	add	r0, pc
	ldr	r6, .L18+132
	bl	printf(PLT)
	movs	r0, #84
	bl	sysconf(PLT)
	mov	r5, r0
	movs	r0, #85
.LPIC29:
	add	r6, pc
	bl	sysconf(PLT)
	cmp	r0, #16
	ite	le
	movle	r2, #0
	movgt	r2, #1
	cmp	r5, #0
	mov	r0, r6
	ite	le
	movle	r1, #0
	movgt	r1, #1
	bl	printf(PLT)
	ldr	r7, .L18+136
	bl	__errno_location(PLT)
	mov	r3, r0
	mov	r0, #-1
.LPIC34:
	add	r7, pc
	str	r4, [r3]
	bl	sysconf(PLT)
	mov	r5, r0
	bl	__errno_location(PLT)
	mov	r3, r0
	mov	r1, r5
	mov	r0, r6
	ldr	r2, [r3]
	bl	printf(PLT)
	movs	r2, #0
	movs	r3, #0
	mov	r1, #8192
	strd	r2, [sp, #8]
	mov	r0, r4
	movs	r3, #34
	movs	r2, #3
	str	r9, [sp]
	bl	mmap64(PLT)
	add	r3, r0, #4096
	mov	r5, r0
	ubfx	r1, r0, #0, #12
	mov	r0, r6
	ldr	r2, [r3, #4092]
	bl	printf(PLT)
	movs	r3, #77
	mov	r0, r5
	str	r3, [r5]
	mov	r2, #65536
	movs	r3, #1
	mov	r1, #8192
	bl	mremap(PLT)
	add	r3, r0, #61440
	mov	r5, r0
	ldr	r1, [r0]
	mov	r0, r6
	ldr	r2, [r3, #4092]
	bl	printf(PLT)
	movs	r2, #1
	mov	r1, #4096
	mov	r0, r5
	bl	mprotect(PLT)
	mov	r1, r0
	mov	r0, r8
	bl	printf(PLT)
	ldr	r1, [r5]
	mov	r0, r7
	bl	printf(PLT)
	movs	r2, #3
	mov	r1, #4096
	mov	r0, r5
	bl	mprotect(PLT)
	mov	r1, r0
	mov	r0, r7
	bl	printf(PLT)
	ldr	r1, [r5]
	mov	r0, r7
	ldr	r7, .L18+140
	adds	r1, r1, #1
	str	r1, [r5]
	bl	printf(PLT)
.LPIC37:
	add	r7, pc
	mov	r0, r5
	mov	r1, #65536
	bl	munmap(PLT)
	mov	r1, r0
	mov	r0, r7
	bl	printf(PLT)
	vldr.64	d7, .L18	@ int
	movs	r3, #34
	movs	r2, #3
	mov	r1, #4096
	mov	r0, r4
	vstr.64	d7, [sp, #8]	@ int
	str	r9, [sp]
	bl	mmap64(PLT)
	mov	r5, r0
	bl	__errno_location(PLT)
	sub	r1, r5, r9
	mov	r3, r0
	clz	r1, r1
	add	r5, sp, #40
	mov	r0, r6
	lsrs	r1, r1, #5
	add	r6, sp, #32
	ldr	r2, [r3]
	bl	printf(PLT)
	mov	r1, r5
	adr	r3, .L18+40
	ldrd	r2, [r3]
	movs	r0, #1
	strd	r2, [sp, #32]
	bl	clock_gettime(PLT)
	mov	r1, r4
	mov	r0, r6
	bl	nanosleep(PLT)
	mov	r1, r0
	mov	r0, r8
	bl	printf(PLT)
	ldm	r5, {r0, r1}
	bl	since(PLT)
	vldr.64	d7, .L18+8
	mov	r0, r7
	vcmpe.f64	d0, d7
	vmrs	APSR_nzcv, FPSCR
	ite	ge
	movge	r1, #1
	movlt	r1, #0
	bl	printf(PLT)
	movw	r0, #10000
	bl	usleep(PLT)
	mov	r1, r0
	mov	r0, r4
	mov	r4, r1
	bl	sleep(PLT)
	mov	r2, r0
	ldr	r0, .L18+144
	mov	r1, r4
.LPIC41:
	add	r0, pc
	bl	printf(PLT)
	ldm	r5, {r0, r1}
	bl	since(PLT)
	vldr.64	d7, .L18+16
	mov	r0, r7
	vcmpe.f64	d0, d7
	vmrs	APSR_nzcv, FPSCR
	ite	ge
	movge	r1, #1
	movlt	r1, #0
	bl	printf(PLT)
	movw	r3, #61568
	movt	r3, 762
	movw	r2, #51711
	movt	r2, 15258
	ldm	r5, {r0, r1}
	stm	r6, {r0, r1}
	add	r3, r3, r1
	cmp	r3, r2
	iteee	le
	strle	r3, [sp, #36]
	movgt	r3, #9856
	movtgt	r3, 51040
	ldrgt	r2, [sp, #32]
	it	gt
	addgt	r3, r3, r1
	mov	r1, #1
	it	gt
	addgt	r2, r2, #1
	mov	r0, r1
	it	gt
	strdgt	r2, r3, [sp, #32]
	mov	r2, r6
	movs	r3, #0
	bl	clock_nanosleep(PLT)
	mov	r1, r0
	ldr	r0, .L18+148
.LPIC43:
	add	r0, pc
	bl	printf(PLT)
	ldm	r5, {r0, r1}
	bl	since(PLT)
	vldr.64	d7, .L18+24
	ldr	r0, .L18+152
	vcmpe.f64	d0, d7
.LPIC44:
	add	r0, pc
	vmrs	APSR_nzcv, FPSCR
	ite	ge
	movge	r1, #1
	movlt	r1, #0
	bl	printf(PLT)
	mov	r1, r6
	movs	r0, #0
	bl	clock_gettime(PLT)
	movs	r3, #0
	mov	r2, r6
	mov	r0, r3
	movs	r1, #1
	bl	clock_nanosleep(PLT)
	mov	r1, r0
	ldr	r0, .L18+156
.LPIC45:
	add	r0, pc
	bl	printf(PLT)
	movs	r1, #0
	mov	r0, r6
	mov	r3, #51712
	movt	r3, 15258
	str	r3, [sp, #36]
	bl	nanosleep(PLT)
	mov	r4, r0
	bl	__errno_location(PLT)
	movs	r3, #0
	ldr	r5, [r0]
	mov	r2, r6
	mov	r1, r3
	movs	r0, #3
	bl	clock_nanosleep(PLT)
	mov	r3, r0
	ldr	r0, .L18+160
	mov	r2, r5
	mov	r1, r4
.LPIC46:
	add	r0, pc
	bl	printf(PLT)
	movs	r0, #0
	add	sp, sp, #68
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L19:
	.align	3
.L18:
	.word	5
	.word	0
	.word	1202590843
	.word	1066695393
	.word	-343597384
	.word	1067366481
	.word	-1717986918
	.word	1068079513
	.word	-266631570
	.word	1074340345
	.word	0
	.word	20000000
	.word	.LC14-(.LPIC15+4)
	.word	.LC15-(.LPIC16+4)
	.word	.LC2-(.LPIC0+4)
	.word	.LC3-(.LPIC1+4)
	.word	.LC4-(.LPIC2+4)
	.word	.LC5-(.LPIC3+4)
	.word	.LC6-(.LPIC4+4)
	.word	.LC7-(.LPIC5+4)
	.word	.LC8-(.LPIC6+4)
	.word	.LC9-(.LPIC8+4)
	.word	.LC10-(.LPIC9+4)
	.word	.LC11-(.LPIC11+4)
	.word	.LC12-(.LPIC12+4)
	.word	.LC13-(.LPIC14+4)
	.word	.LANCHOR0-(.LPIC17+4)
	.word	.LC16-(.LPIC22+4)
	.word	.LC17-(.LPIC23+4)
	.word	.LC18-(.LPIC26+4)
	.word	.LC19-(.LPIC27+4)
	.word	.LC22-(.LPIC33+4)
	.word	.LC20-(.LPIC28+4)
	.word	.LC21-(.LPIC29+4)
	.word	.LC23-(.LPIC34+4)
	.word	.LC16-(.LPIC37+4)
	.word	.LC24-(.LPIC41+4)
	.word	.LC22-(.LPIC43+4)
	.word	.LC16-(.LPIC44+4)
	.word	.LC4-(.LPIC45+4)
	.word	.LC17-(.LPIC46+4)
	.size	main, .-main
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
.LC0:
	.short	1
	.short	2
	.short	3
	.space	2
.LC1:
	.short	9
	.short	8
	.short	7
	.short	5
	.short	0
	.short	1
	.short	11
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

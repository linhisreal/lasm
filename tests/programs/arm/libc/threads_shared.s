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
	.file	"threads_shared.c"
	.text
	.global	__tls_get_addr
	.align	1
	.p2align 2,,3
	.global	address
	.syntax unified
	.thumb
	.thumb_func
	.type	address, %function
address:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r0, .L4
	push	{r3, lr}
.LPIC0:
	add	r0, pc
	bl	__tls_get_addr(PLT)
	ldr	r3, .L4+4
	add	r0, r0, r3
	pop	{r3, pc}
.L5:
	.align	2
.L4:
	.word	.LANCHOR0(tlsldm) + (. - .LPIC0 - 4)
	.word	.LANCHOR0(tlsldo)
	.size	address, .-address
	.align	1
	.p2align 2,,3
	.global	bump
	.syntax unified
	.thumb
	.thumb_func
	.type	bump, %function
bump:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r0, .L8
	push	{r4, lr}
.LPIC1:
	add	r0, pc
	bl	__tls_get_addr(PLT)
	ldr	r2, .L8+4
	mov	r3, r0
	ldr	r0, .L8+8
.LPIC3:
	add	r0, pc
	ldr	r4, [r2, r3]
	adds	r4, r4, #1
	str	r4, [r2, r3]
	bl	__tls_get_addr(PLT)
	ldr	r3, [r0]
	movs	r2, #100
	adds	r3, r3, #1
	str	r3, [r0]
	mla	r0, r2, r4, r3
	pop	{r4, pc}
.L9:
	.align	2
.L8:
	.word	.LANCHOR1(tlsldm) + (. - .LPIC1 - 4)
	.word	.LANCHOR1(tlsldo)
	.word	later(tlsgd) + (. - .LPIC3 - 4)
	.size	bump, .-bump
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"%d %d %d %d\012\000"
	.align	2
.LC1:
	.ascii	"%d %d %d\012\000"
	.align	2
.LC2:
	.ascii	"%g %d\012\000"
	.align	2
.LC3:
	.ascii	"%d %d\012\000"
	.section	.text.startup,"ax",%progbits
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
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r0, .L12
	sub	sp, sp, #8
	ldr	r7, .L12+4
.LPIC5:
	add	r0, pc
	ldr	r6, .L12+28
	bl	__tls_get_addr(PLT)
	mov	r5, r0
	ldr	r0, .L12+8
.LPIC21:
	add	r6, pc
	ldr	r4, [r7, r5]
.LPIC7:
	add	r0, pc
	adds	r4, r4, #2
	str	r4, [r7, r5]
	bl	__tls_get_addr(PLT)
	ldr	r3, .L12+12
	ldr	r2, [r0, #8]
	asrs	r1, r4, #31
	add	r9, r5, r3
	ldr	r3, [r0, #12]
	mov	r8, r0
	mul	r3, r4, r3
	mla	r3, r1, r2, r3
	umull	r4, r2, r2, r4
	add	r3, r3, r2
	strd	r4, r3, [r0, #8]
	ldr	r0, .L12+16
	movs	r3, #9
	strb	r3, [r9, #43]
	adds	r4, r4, #9
.LPIC10:
	add	r0, pc
	bl	__tls_get_addr(PLT)
	ldrb	r3, [r9, #4]	@ zero_extendqisi2
	mov	r10, r0
	add	r4, r4, r3
	str	r4, [r0]
	bl	address(PLT)
	mov	r4, r0
	ldr	r2, [r8, #8]
	ldr	r0, .L12+32
	ldr	r1, [r4]
	ldrb	r3, [r9, #43]	@ zero_extendqisi2
.LPIC15:
	add	r0, pc
	adds	r1, r1, #1
	str	r1, [r4]
	ldr	r1, [r7, r5]
	ldr	r4, [r10]
	str	r4, [sp]
	bl	printf(PLT)
	bl	bump(PLT)
	mov	r4, r0
	bl	bump(PLT)
	ldr	r3, .L12+20
	mov	r5, r0
.LPIC17:
	add	r3, pc
	mov	r0, r3
	bl	__tls_get_addr(PLT)
	mov	r3, r0
	ldr	r0, .L12+36
	mov	r1, r4
	mov	r2, r5
	movs	r4, #0
	ldr	r3, [r3]
.LPIC18:
	add	r0, pc
	bl	printf(PLT)
	ldr	r0, .L12+24
.LPIC19:
	add	r0, pc
	bl	__tls_get_addr(PLT)
	vldr.64	d7, [r0]
	ldr	r0, .L12+40
	str	r4, [sp]
	vadd.f64	d7, d7, d7
.LPIC20:
	add	r0, pc
	vmov	r2, r3, d7
	bl	printf(PLT)
	ldr	r2, .L12+44
	ldr	r3, .L12+48
	ldr	r0, .L12+52
	ldr	r1, [r6, r2]
.LPIC22:
	add	r0, pc
	ldr	r2, [r6, r3]
	ldr	r3, [r1]
	ldr	r2, [r2]
	add	r2, r2, r3
	ldr	r3, .L12+56
	str	r2, [r1]
	ldr	r3, [r6, r3]
	ldr	r2, [r3]
	ldrd	r1, r3, [r3, #8]
	ldr	r2, [r2]
	ldr	r1, [r1]
	add	r2, r2, r3
	bl	printf(PLT)
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L13:
	.align	2
.L12:
	.word	.LANCHOR0(tlsldm) + (. - .LPIC5 - 4)
	.word	.LANCHOR0(tlsldo)
	.word	table(tlsgd) + (. - .LPIC7 - 4)
	.word	.LANCHOR1(tlsldo)
	.word	total(tlsgd) + (. - .LPIC10 - 4)
	.word	later(tlsgd) + (. - .LPIC17 - 4)
	.word	wide(tlsgd) + (. - .LPIC19 - 4)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC21+4)
	.word	.LC0-(.LPIC15+4)
	.word	.LC1-(.LPIC18+4)
	.word	.LC2-(.LPIC20+4)
	.word	fp(GOT)
	.word	lr(GOT)
	.word	.LC3-(.LPIC22+4)
	.word	pairs(GOT)
	.size	main, .-main
	.global	pairs
	.global	lr
	.global	fp
	.global	wide
	.global	later
	.global	total
	.global	table
	.data
	.align	2
	.type	shared, %object
	.size	shared, 4
shared:
	.word	7
	.type	lr, %object
	.size	lr, 4
lr:
	.word	2
	.type	fp, %object
	.size	fp, 4
fp:
	.word	40
	.section	.data.rel,"aw"
	.align	2
	.type	pairs, %object
	.size	pairs, 16
pairs:
	.word	shared
	.word	1
	.word	fp
	.word	2
	.section	.tbss,"awT",%nobits
	.align	2
	.set	.LANCHOR1,. + 0
	.type	calls.0, %object
	.size	calls.0, 4
calls.0:
	.space	4
	.type	blank, %object
	.size	blank, 40
blank:
	.space	40
	.type	total, %object
	.size	total, 4
total:
	.space	4
	.section	.tdata,"awT",%progbits
	.align	6
	.set	.LANCHOR0,. + 0
	.type	counter, %object
	.size	counter, 4
counter:
	.word	5
	.space	60
	.type	wide, %object
	.size	wide, 8
wide:
	.word	0
	.word	1073217536
	.type	later, %object
	.size	later, 4
later:
	.word	30
	.space	4
	.type	table, %object
	.size	table, 24
table:
	.word	1
	.word	0
	.word	2
	.word	0
	.word	3
	.word	0
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

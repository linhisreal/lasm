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
	.file	"threads.c"
	.text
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
	@ link register save eliminated.
	ldr	r0, .L3
	mrc	p15, 0, r3, c13, c0, 3	@ load_tp_hard
	add	r0, r0, r3
	bx	lr
.L4:
	.align	2
.L3:
	.word	.LANCHOR0(tpoff)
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
	@ link register save eliminated.
	ldr	r1, .L7
	mrc	p15, 0, r0, c13, c0, 3	@ load_tp_hard
	push	{r4}
	ldr	r4, .L7+4
	add	r1, r1, r0
	ldr	r2, [r4, r0]
	ldr	r3, [r1, #4]
	adds	r2, r2, #1
	str	r2, [r4, r0]
	adds	r3, r3, #1
	movs	r0, #100
	ldr	r4, [sp], #4
	str	r3, [r1, #4]
	mla	r0, r0, r2, r3
	bx	lr
.L8:
	.align	2
.L7:
	.word	.LANCHOR0(tpoff)
	.word	.LANCHOR1(tpoff)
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
	push	{r4, r5, r6, r7, lr}
	mrc	p15, 0, r1, c13, c0, 3	@ load_tp_hard
	ldr	r5, .L11
	sub	sp, sp, #12
	movs	r7, #9
	adds	r4, r1, r5
	ldr	r2, [r5, r1]
	ldrd	r0, r3, [r4, #16]
	adds	r2, r2, #2
	str	r2, [r5, r1]
	asrs	r6, r2, #31
	mul	r3, r2, r3
	mla	r3, r6, r0, r3
	ldr	r6, .L11+4
	umull	r2, r0, r0, r2
	add	r6, r6, r1
	add	r3, r3, r0
	strd	r2, r3, [r4, #16]
	add	r0, r2, #9
	ldrb	r3, [r6, #4]	@ zero_extendqisi2
	strb	r7, [r6, #43]
	add	r0, r0, r3
	str	r0, [r6, #44]
	bl	address(PLT)
	mov	ip, r0
	mov	r3, r7
	ldr	r0, .L11+8
	ldr	r7, [ip]
.LPIC0:
	add	r0, pc
	adds	r7, r7, #1
	str	r7, [ip]
	ldr	r1, [r5, r1]
	ldr	r5, [r6, #44]
	str	r5, [sp]
	bl	printf(PLT)
	bl	bump(PLT)
	mov	r5, r0
	bl	bump(PLT)
	mov	r2, r0
	ldr	r0, .L11+12
	mov	r1, r5
	ldr	r3, [r4, #4]
.LPIC1:
	add	r0, pc
	bl	printf(PLT)
	vldr.64	d7, [r4, #64]
	ldr	r0, .L11+16
	movs	r4, #0
	str	r4, [sp]
	vadd.f64	d7, d7, d7
.LPIC2:
	add	r0, pc
	vmov	r2, r3, d7
	bl	printf(PLT)
	ldr	r2, .L11+20
	ldr	r3, .L11+24
.LPIC3:
	add	r2, pc
.LPIC6:
	add	r3, pc
	ldrd	r1, r0, [r2]
	add	r1, r1, r0
	ldr	r0, [r3]
	str	r1, [r2]
	ldrd	r1, r3, [r3, #8]
	ldr	r2, [r0]
	ldr	r0, .L11+28
	ldr	r1, [r1]
	add	r2, r2, r3
.LPIC9:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L12:
	.align	2
.L11:
	.word	.LANCHOR0(tpoff)
	.word	.LANCHOR1(tpoff)
	.word	.LC0-(.LPIC0+4)
	.word	.LC1-(.LPIC1+4)
	.word	.LC2-(.LPIC2+4)
	.word	.LANCHOR2-(.LPIC3+4)
	.word	.LANCHOR3-(.LPIC6+4)
	.word	.LC3-(.LPIC9+4)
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
	.set	.LANCHOR2,. + 0
	.type	fp, %object
	.size	fp, 4
fp:
	.word	40
	.type	lr, %object
	.size	lr, 4
lr:
	.word	2
	.type	shared, %object
	.size	shared, 4
shared:
	.word	7
	.section	.data.rel.local,"aw"
	.align	2
	.set	.LANCHOR3,. + 0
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
	.type	later, %object
	.size	later, 4
later:
	.word	30
	.type	table, %object
	.size	table, 24
table:
	.word	1
	.word	0
	.word	2
	.word	0
	.word	3
	.word	0
	.space	32
	.type	wide, %object
	.size	wide, 8
wide:
	.word	0
	.word	1073217536
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

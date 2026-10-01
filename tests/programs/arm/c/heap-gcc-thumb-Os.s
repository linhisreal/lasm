	.arch armv7-a
	.fpu neon-vfpv4
	.eabi_attribute 28, 1
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 2
	.eabi_attribute 30, 4
	.eabi_attribute 34, 1
	.eabi_attribute 18, 4
	.file	"heap.c"
	.text
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	brk, %function
brk:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r1, #0
	push	{r7, lr}
	mov	r2, r1
	movs	r7, #45
	.syntax unified
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.thumb
	.syntax unified
	pop	{r7, pc}
	.size	brk, .-brk
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sum, %function
sum:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r0
	add	r1, r1, r0
	movs	r0, #0
.L3:
	rsb	r3, r0, r0, lsl #5
	ldrb	r0, [r2], #1	@ zero_extendqisi2
	add	r0, r0, r3
	cmp	r2, r1
	bne	.L3
	bx	lr
	.size	sum, .-sum
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	fill, %function
fill:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, #0
	push	{r4, lr}
.L6:
	rsb	r4, r3, r3, lsl #3
	add	r4, r4, r2
	strb	r4, [r0, r3]
	adds	r3, r3, #1
	cmp	r1, r3
	bne	.L6
	pop	{r4, pc}
	.size	fill, .-fill
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	sys6.constprop.0, %function
sys6.constprop.0:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r7, lr}
	mov	r7, r0
	movs	r5, #0
	mov	r0, r1
	mov	r1, r2
	mov	r2, r3
	ldrd	r3, r4, [sp, #16]
	.syntax unified
@ 40 "heap.c" 1
	svc #0
@ 0 "" 2
	.thumb
	.syntax unified
	pop	{r4, r5, r7, pc}
	.size	sys6.constprop.0, .-sys6.constprop.0
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	map, %function
map:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	mov	r3, #-1
	strd	r2, r3, [sp]
	mov	r2, r1
	movs	r3, #3
	mov	r1, r0
	movs	r0, #192
	bl	sys6.constprop.0(PLT)
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	map, .-map
	.global	__aeabi_uldivmod
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	print_num, %function
print_num:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	mov	r5, r1
	sub	sp, sp, #24
	movs	r4, #23
	mov	r8, sp
	movs	r3, #10
	strb	r3, [sp, #23]
.L11:
	subs	r4, r4, #1
	mov	r0, r6
	mov	r1, r5
	movs	r2, #10
	movs	r3, #0
	bl	__aeabi_uldivmod(PLT)
	adds	r2, r2, #48
	strb	r2, [r4, r8]
	mov	r2, r6
	mov	r3, r5
	cmp	r2, #10
	mov	r6, r0
	mov	r5, r1
	sbcs	r3, r3, #0
	bcs	.L11
	movs	r7, #4
	movs	r0, #1
	add	r1, r8, r4
	rsb	r2, r4, #24
	.syntax unified
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.thumb
	.syntax unified
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
	.size	print_num, .-print_num
	.global	__aeabi_uidivmod
	.global	__aeabi_idivmod
	.section	.text.startup,"ax",%progbits
	.align	1
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r2, #34
	mov	r1, #12288
	sub	sp, sp, #60
	movs	r0, #0
	bl	map(PLT)
	movs	r1, #0
	mov	r4, r0
	ubfx	r0, r0, #0, #12
	bl	print_num(PLT)
	mov	r1, #12288
	mov	r0, r4
	add	r5, r4, #4096
	bl	sum(PLT)
	movs	r1, #0
	bl	print_num(PLT)
	movs	r2, #1
	mov	r0, r4
	mov	r1, #12288
	bl	fill(PLT)
	movs	r7, #91
	mov	r1, r2
	mov	r0, r5
	movs	r2, #0
	.syntax unified
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.thumb
	.syntax unified
	asrs	r1, r0, #31
	bl	print_num(PLT)
	movs	r2, #50
	mov	r1, #4096
	mov	r0, r5
	bl	map(PLT)
	subs	r0, r0, r4
	asrs	r1, r0, #31
	bl	print_num(PLT)
	mov	r1, #12288
	mov	r0, r4
	bl	sum(PLT)
	movs	r1, #0
	bl	print_num(PLT)
	ldr	r2, .L26
	mov	r1, #4096
	mov	r0, r5
	bl	map(PLT)
	rsbs	r0, r0, #0
	adds	r5, r4, #1
	asrs	r1, r0, #31
	bl	print_num(PLT)
	movs	r2, #50
	mov	r1, #4096
	mov	r0, r5
	bl	map(PLT)
	rsbs	r0, r0, #0
	asrs	r1, r0, #31
	bl	print_num(PLT)
	movs	r1, #0
	movs	r2, #34
	mov	r0, r1
	bl	map(PLT)
	rsbs	r0, r0, #0
	asrs	r1, r0, #31
	bl	print_num(PLT)
	movs	r2, #32
	mov	r1, #4096
	movs	r0, #0
	bl	map(PLT)
	rsbs	r0, r0, #0
	asrs	r1, r0, #31
	bl	print_num(PLT)
	movs	r2, #2
	mov	r1, #4096
	movs	r0, #0
	bl	map(PLT)
	rsbs	r0, r0, #0
	asrs	r1, r0, #31
	bl	print_num(PLT)
	mov	r0, r5
	mov	r1, #4096
	movs	r2, #0
	.syntax unified
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.thumb
	.syntax unified
	rsbs	r0, r0, #0
	asrs	r1, r0, #31
	bl	print_num(PLT)
	movs	r1, #0
	mov	r0, r4
	mov	r2, r1
	.syntax unified
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.thumb
	.syntax unified
	rsbs	r0, r0, #0
	movs	r7, #125
	asrs	r1, r0, #31
	bl	print_num(PLT)
	mov	r0, r4
	mov	r1, #4096
	movs	r2, #1
	.syntax unified
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.thumb
	.syntax unified
	asrs	r1, r0, #31
	bl	print_num(PLT)
	mov	r0, r4
	mov	r1, #4096
	movs	r2, #3
	.syntax unified
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.thumb
	.syntax unified
	asrs	r1, r0, #31
	movw	r6, #10000
	bl	print_num(PLT)
	movs	r0, #0
	bl	brk(PLT)
	movs	r1, #0
	mov	r5, r0
	ubfx	r0, r0, #0, #12
	bl	print_num(PLT)
	adds	r0, r5, r6
	bl	brk(PLT)
	subs	r0, r0, r5
	ldr	r10, .L26+4
	mov	r8, #0
	asrs	r1, r0, #31
	ldr	r9, .L26+8
	bl	print_num(PLT)
	mov	r1, r6
	mov	r0, r5
.LPIC1:
	add	r10, pc
	bl	sum(PLT)
	movs	r1, #0
	bl	print_num(PLT)
	movs	r2, #3
	mov	r1, r6
	mov	r0, r5
	bl	fill(PLT)
	movw	r6, #5000
	bl	sum(PLT)
	movs	r1, #0
	bl	print_num(PLT)
	adds	r0, r5, r6
	bl	brk(PLT)
	subs	r0, r0, r5
.LPIC3:
	add	r9, pc
	asrs	r1, r0, #31
	bl	print_num(PLT)
	add	r0, r5, #19968
	adds	r0, r0, #32
	bl	brk(PLT)
	subs	r0, r0, r5
	asrs	r1, r0, #31
	bl	print_num(PLT)
	mov	r1, r6
	mov	r0, r5
	mov	r6, r8
	bl	sum(PLT)
	movs	r1, #0
	bl	print_num(PLT)
	movw	r1, #11808
	add	r0, r5, #8192
	bl	sum(PLT)
	movs	r1, #0
	bl	print_num(PLT)
	mov	r0, #4096
	bl	brk(PLT)
	subs	r0, r0, r5
	asrs	r1, r0, #31
	bl	print_num(PLT)
	mov	r0, r5
	bl	brk(PLT)
	subs	r0, r0, r5
	asrs	r1, r0, #31
	bl	print_num(PLT)
	add	r3, sp, #24
	vmov.i32	q8, #0  @ v16qi
	vst1.8	{q8}, [r3:64]
	vstr	d16, [sp, #40]
	vstr	d16, [sp, #48]
.L19:
	movs	r0, #37
	add	fp, r6, r6, lsl #2
	and	fp, fp, #7
	mov	r1, #500
	muls	r0, r6, r0
	bl	__aeabi_idivmod(PLT)
	lsl	r3, fp, #2
	str	r3, [sp, #12]
	add	r3, sp, #56
	add	fp, r3, fp, lsl #2
	mov	r5, r1
	adds	r1, r1, #40
	ldr	r2, [fp, #-32]
	cbz	r2, .L14
	ldr	r3, [r10]
	str	r3, [r2, #-8]!
	str	r2, [r10]
.L14:
	adds	r5, r5, #55
	ldr	r3, [r9]
	bic	r5, r5, #15
	mov	r0, r9
.L15:
	cbnz	r3, .L18
	mov	r0, r3
	str	r1, [sp, #20]
	bl	brk(PLT)
	add	r2, r5, #8
	add	r2, r2, r0
	mov	fp, r0
	mov	r0, r2
	str	r2, [sp, #16]
	bl	brk(PLT)
	ldr	r2, [sp, #16]
	ldr	r1, [sp, #20]
	cmp	r2, r0
	itt	eq
	streq	r5, [fp, #4]
	addeq	r3, fp, #8
	b	.L17
.L18:
	ldr	r2, [r3, #4]
	cmp	r5, r2
	bgt	.L16
	ldr	r2, [r3], #8
	str	r2, [r0]
.L17:
	ldr	r2, [sp, #12]
	mov	r0, r3
	adds	r2, r2, #56
	add	r2, sp, r2
	str	r3, [r2, #-32]
	mov	r2, r6
	adds	r6, r6, #1
	bl	fill(PLT)
	bl	sum(PLT)
	cmp	r6, #400
	add	r8, r8, r0
	bne	.L19
	movs	r6, #0
	ldr	r9, .L26+12
	mov	r0, r8
	mov	r8, r6
	movs	r1, #0
	bl	print_num(PLT)
.L20:
	movs	r2, #33
	mov	r1, r9
	movs	r0, #0
	bl	map(PLT)
	mov	r5, r0
	add	r10, r5, #98816
	movs	r1, #100
	add	r10, r10, #184
	bl	sum(PLT)
	mov	r1, #1000
	mov	r7, r0
	mov	r0, r10
	bl	sum(PLT)
	mov	r2, r6
	add	r7, r7, r0
	movs	r1, #100
	mov	r0, r5
	bl	fill(PLT)
	mov	r0, r10
	mov	r1, #1000
	bl	fill(PLT)
	mov	r1, r9
	mov	r0, r5
	bl	sum(PLT)
	add	r0, r0, r7
	add	r8, r8, r0
	movs	r7, #91
	mov	r0, r5
	mov	r1, r9
	movs	r2, #0
	.syntax unified
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.thumb
	.syntax unified
	asrs	r1, r0, #31
	adds	r6, r6, #1
	bl	print_num(PLT)
	cmp	r6, #40
	bne	.L20
	movs	r5, #0
	mov	r0, r8
	mov	r1, r5
	bl	print_num(PLT)
	movs	r2, #34
	mov	r1, #8192
	mov	r0, r5
	bl	map(PLT)
	movs	r2, #9
	mov	r6, r0
	mov	r1, #8192
	bl	fill(PLT)
	bl	sum(PLT)
	mov	r2, #8192
	mov	r8, r0
	mov	r1, r6
	movs	r3, #1
	str	r5, [sp, #4]
	str	r3, [sp]
	movs	r0, #163
	mov	r3, #81920
	bl	sys6.constprop.0(PLT)
	mov	r1, #8192
	mov	r6, r0
	bl	sum(PLT)
	sub	r3, r0, r8
	mov	r1, r5
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	bl	print_num(PLT)
	mov	r1, #73728
	add	r0, r6, #8192
	bl	sum(PLT)
	mov	r1, r5
	bl	print_num(PLT)
	mov	r3, #4096
	mov	r2, #81920
	mov	r1, r6
	strd	r5, r5, [sp]
	movs	r0, #163
	bl	sys6.constprop.0(PLT)
	subs	r0, r0, r6
	asrs	r1, r0, #31
	bl	print_num(PLT)
	mov	r1, #4096
	mov	r0, r6
	bl	sum(PLT)
	mov	r1, r5
	bl	print_num(PLT)
	mov	r1, #12288
	mov	r0, r4
	bl	sum(PLT)
	mov	r1, r5
	bl	print_num(PLT)
	mov	r0, r5
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L16:
	mov	r0, r3
	ldr	r3, [r3]
	b	.L15
.L27:
	.align	2
.L26:
	.word	1048610
	.word	.LANCHOR0-(.LPIC1+4)
	.word	.LANCHOR0-(.LPIC3+4)
	.word	100000
	.size	main, .-main
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	unused, %object
	.size	unused, 4
unused:
	.space	4
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

# exit: 0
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
	.file	"jumps.c"
	.text
	.global	__aeabi_uidivmod
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	step, %function
step:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r3, r0
	mov	r0, r1
	cmp	r3, #15
	bhi	.L2
	tbb	[pc, r3]
.L4:
	.byte	(.L19-.L4)/2
	.byte	(.L18-.L4)/2
	.byte	(.L17-.L4)/2
	.byte	(.L16-.L4)/2
	.byte	(.L15-.L4)/2
	.byte	(.L14-.L4)/2
	.byte	(.L13-.L4)/2
	.byte	(.L12-.L4)/2
	.byte	(.L11-.L4)/2
	.byte	(.L10-.L4)/2
	.byte	(.L9-.L4)/2
	.byte	(.L8-.L4)/2
	.byte	(.L7-.L4)/2
	.byte	(.L6-.L4)/2
	.byte	(.L5-.L4)/2
	.byte	(.L3-.L4)/2
	.p2align 1
.L19:
	adds	r0, r0, #7
.L2:
	pop	{r3, pc}
.L18:
	add	r0, r1, r1, lsl #1
	b	.L2
.L17:
	eor	r0, r1, #85
	b	.L2
.L16:
	lsrs	r0, r1, #1
	b	.L2
.L15:
	sub	r0, r1, #11
	b	.L2
.L14:
	lsls	r0, r1, #2
	b	.L2
.L13:
	mvns	r0, r1
	uxth	r0, r0
	b	.L2
.L12:
	mov	r1, #1000
	bl	__aeabi_uidivmod(PLT)
	mov	r0, r1
	b	.L2
.L11:
	add	r0, r1, r1, lsr #3
	b	.L2
.L10:
	orr	r0, r1, #256
	b	.L2
.L9:
	add	r0, r1, r1, lsl #2
	adds	r0, r0, #1
	b	.L2
.L8:
	ubfx	r0, r1, #0, #12
	b	.L2
.L7:
	addw	r0, r1, #1234
	b	.L2
.L6:
	lsrs	r0, r1, #2
	adds	r0, r0, #99
	b	.L2
.L5:
	rsb	r0, r1, r1, lsl #3
	b	.L2
.L3:
	sub	r0, r1, r1, lsr #4
	b	.L2
	.size	step, .-step
	.global	__aeabi_idivmod
	.global	__aeabi_uldivmod
	.section	.text.startup,"ax",%progbits
	.align	1
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r4, #0
	movs	r5, #1
	sub	sp, sp, #36
	mov	fp, #10
	add	r10, sp, #8
	movs	r3, #80
	str	r3, [sp, #4]
.L22:
	ldr	r3, [sp, #4]
	cmp	r3, r4
	bgt	.L25
	movs	r0, #0
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L25:
	movs	r1, #17
	mov	r0, r4
	bl	__aeabi_idivmod(PLT)
	mov	r0, r1
	mov	r1, r5
	bl	step(PLT)
	and	r3, r4, #7
	mov	r5, r0
	cmp	r3, #7
	bne	.L23
	mov	r9, r0
	mov	r8, #0
	movs	r6, #23
	strb	fp, [sp, #31]
.L24:
	subs	r6, r6, #1
	mov	r0, r9
	mov	r1, r8
	movs	r2, #10
	movs	r3, #0
	bl	__aeabi_uldivmod(PLT)
	adds	r2, r2, #48
	strb	r2, [r6, r10]
	mov	r2, r9
	mov	r3, r8
	cmp	r2, #10
	mov	r9, r0
	mov	r8, r1
	sbcs	r3, r3, #0
	bcs	.L24
	movs	r7, #4
	movs	r0, #1
	add	r1, r10, r6
	rsb	r2, r6, #24
	.syntax unified
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.thumb
	.syntax unified
.L23:
	adds	r4, r4, #1
	b	.L22
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

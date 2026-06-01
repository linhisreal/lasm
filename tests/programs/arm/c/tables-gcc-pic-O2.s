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
	.eabi_attribute 30, 2
	.eabi_attribute 34, 1
	.eabi_attribute 18, 4
	.file	"tables.c"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	twice, %function
twice:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L3
	ldr	r2, .L3+4
.LPIC0:
	add	r3, pc
	ldr	r3, [r3, r2]
	ldr	r3, [r3]
	add	r0, r3, r0, lsl #1
	bx	lr
.L4:
	.align	2
.L3:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC0+4)
	.word	bias(GOT)
	.size	twice, .-twice
	.align	1
	.p2align 2,,3
	.global	small
	.syntax unified
	.thumb
	.thumb_func
	.type	small, %function
small:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L17
.LPIC1:
	add	r3, pc
	cmp	r0, #7
	bhi	.L16
	tbb	[pc, r0]
.L8:
	.byte	(.L15-.L8)/2
	.byte	(.L14-.L8)/2
	.byte	(.L13-.L8)/2
	.byte	(.L12-.L8)/2
	.byte	(.L11-.L8)/2
	.byte	(.L10-.L8)/2
	.byte	(.L9-.L8)/2
	.byte	(.L7-.L8)/2
	.p2align 1
.L7:
	ldr	r2, .L17+4
	add	r1, r1, r1, lsl #2
	add	r0, r1, #9
	ldr	r3, [r3, r2]
	ldr	r3, [r3]
	add	r0, r0, r3
	bx	lr
.L15:
	ldr	r2, .L17+4
	add	r1, r1, r1, lsl #1
	ldr	r3, [r3, r2]
	ldr	r0, [r3]
	add	r0, r0, r1
	bx	lr
.L14:
	ldr	r2, .L17+4
	add	r1, r1, r1, lsl #1
	adds	r0, r1, #7
	ldr	r3, [r3, r2]
	ldr	r3, [r3]
	add	r0, r0, r3
	bx	lr
.L13:
	ldr	r2, .L17+4
	add	r1, r1, r1, lsl #1
	adds	r0, r1, #1
	ldr	r3, [r3, r2]
	ldr	r3, [r3]
	add	r0, r0, r3
	bx	lr
.L12:
	ldr	r2, .L17+4
	add	r1, r1, r1, lsl #1
	add	r0, r1, #9
	ldr	r3, [r3, r2]
	ldr	r3, [r3]
	add	r0, r0, r3
	bx	lr
.L11:
	ldr	r2, .L17+4
	add	r1, r1, r1, lsl #2
	ldr	r3, [r3, r2]
	ldr	r0, [r3]
	add	r0, r0, r1
	bx	lr
.L10:
	ldr	r2, .L17+4
	add	r1, r1, r1, lsl #2
	adds	r0, r1, #7
	ldr	r3, [r3, r2]
	ldr	r3, [r3]
	add	r0, r0, r3
	bx	lr
.L9:
	ldr	r2, .L17+4
	add	r1, r1, r1, lsl #2
	adds	r0, r1, #1
	ldr	r3, [r3, r2]
	ldr	r3, [r3]
	add	r0, r0, r3
	bx	lr
.L16:
	mov	r0, #-1
	bx	lr
.L18:
	.align	2
.L17:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC1+4)
	.word	bias(GOT)
	.size	small, .-small
	.align	1
	.p2align 2,,3
	.global	medium
	.syntax unified
	.thumb
	.thumb_func
	.type	medium, %function
medium:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, .L41
	push	{lr}
.LPIC2:
	add	r2, pc
	cmp	r0, #15
	bhi	.L19
	tbh	[pc, r0, lsl #1]
.L22:
	.2byte	(.L37-.L22)/2
	.2byte	(.L36-.L22)/2
	.2byte	(.L35-.L22)/2
	.2byte	(.L34-.L22)/2
	.2byte	(.L33-.L22)/2
	.2byte	(.L32-.L22)/2
	.2byte	(.L31-.L22)/2
	.2byte	(.L30-.L22)/2
	.2byte	(.L29-.L22)/2
	.2byte	(.L28-.L22)/2
	.2byte	(.L27-.L22)/2
	.2byte	(.L26-.L22)/2
	.2byte	(.L25-.L22)/2
	.2byte	(.L24-.L22)/2
	.2byte	(.L23-.L22)/2
	.2byte	(.L21-.L22)/2
	.p2align 1
.L34:
	add	r1, r1, r1, lsl #1
	ldr	r0, .L41+4
	adds	r1, r1, #9
.L40:
	movw	r3, #17767
	movt	r3, 291
	ldr	r2, [r2, r0]
	eors	r3, r3, r1
	movw	ip, #31153
	movt	ip, 40503
	add	r3, r3, r3, lsl #5
	ldr	r0, [r2]
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #12
	mul	r0, ip, r0
	eor	r0, r0, r0, lsr #15
.L19:
	ldr	pc, [sp], #4
.L21:
	mov	ip, #21
	ldr	r0, .L41+4
	movw	r3, #17767
	movt	r3, 291
	mul	r1, ip, r1
	movw	ip, #31153
	movt	ip, 40503
	ldr	r2, [r2, r0]
	adds	r1, r1, #9
	eors	r3, r3, r1
	ldr	r0, [r2]
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #30
	mul	r0, ip, r0
	eor	r0, r0, r0, lsr #15
	b	.L19
.L37:
	ldr	r0, .L41+4
	add	r1, r1, r1, lsl #1
	movw	r3, #17767
	movt	r3, 291
	eors	r3, r3, r1
	movw	ip, #31153
	movt	ip, 40503
	ldr	r2, [r2, r0]
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r0, [r2]
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #3
	mul	r0, ip, r0
	eor	r0, r0, r0, lsr #15
	b	.L19
.L36:
	ldr	r0, .L41+4
	add	r1, r1, r1, lsl #1
	adds	r1, r1, #7
	movw	r3, #17767
	movt	r3, 291
	movw	ip, #31153
	movt	ip, 40503
	eors	r3, r3, r1
	ldr	r2, [r2, r0]
	add	r3, r3, r3, lsl #5
	ldr	r0, [r2]
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #10
	mul	r0, ip, r0
	eor	r0, r0, r0, lsr #15
	b	.L19
.L35:
	ldr	r0, .L41+4
	add	r1, r1, r1, lsl #1
	adds	r1, r1, #1
	movw	r3, #17767
	movt	r3, 291
	movw	ip, #31153
	movt	ip, 40503
	eors	r3, r3, r1
	ldr	r2, [r2, r0]
	add	r3, r3, r3, lsl #5
	ldr	r0, [r2]
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #4
	mul	r0, ip, r0
	eor	r0, r0, r0, lsr #15
	b	.L19
.L33:
	ldr	r0, .L41+4
	add	r1, r1, r1, lsl #2
	movw	r3, #17767
	movt	r3, 291
	eors	r3, r3, r1
	movw	ip, #31153
	movt	ip, 40503
	ldr	r2, [r2, r0]
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r0, [r2]
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #5
	mul	r0, ip, r0
	eor	r0, r0, r0, lsr #15
	b	.L19
.L32:
	add	r1, r1, r1, lsl #2
	ldr	r0, .L41+4
	adds	r1, r1, #7
	b	.L40
.L31:
	ldr	r0, .L41+4
	add	r1, r1, r1, lsl #2
	adds	r1, r1, #1
	movw	r3, #17767
	movt	r3, 291
	movw	ip, #31153
	movt	ip, 40503
	eors	r3, r3, r1
	ldr	r2, [r2, r0]
	add	r3, r3, r3, lsl #5
	ldr	r0, [r2]
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #6
	mul	r0, ip, r0
	eor	r0, r0, r0, lsr #15
	b	.L19
.L30:
	ldr	r0, .L41+4
	add	r1, r1, r1, lsl #2
	adds	r1, r1, #9
	movw	r3, #17767
	movt	r3, 291
	movw	ip, #31153
	movt	ip, 40503
	eors	r3, r3, r1
	ldr	r2, [r2, r0]
	add	r3, r3, r3, lsl #5
	ldr	r0, [r2]
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #14
	mul	r0, ip, r0
	eor	r0, r0, r0, lsr #15
	b	.L19
.L29:
	movs	r0, #11
	ldr	ip, .L41+4
	movw	r3, #17767
	movt	r3, 291
	movw	lr, #31153
	movt	lr, 40503
	mul	r1, r0, r1
	ldr	r2, [r2, ip]
	eors	r3, r3, r1
	add	r3, r3, r3, lsl #5
	ldr	r0, [r2]
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #11
	mul	r0, lr, r0
	eor	r0, r0, r0, lsr #15
	b	.L19
.L28:
	movs	r0, #11
	ldr	ip, .L41+4
	movw	r3, #17767
	movt	r3, 291
	movw	lr, #31153
	movt	lr, 40503
	mul	r1, r0, r1
	ldr	r0, [r2, ip]
	adds	r2, r1, #7
	eors	r3, r3, r2
	ldr	r0, [r0]
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #18
	mul	r0, lr, r0
	eor	r0, r0, r0, lsr #15
	b	.L19
.L27:
	movs	r0, #11
	ldr	ip, .L41+4
	movw	r3, #17767
	movt	r3, 291
	movw	lr, #31153
	movt	lr, 40503
	mul	r1, r0, r1
	ldr	r0, [r2, ip]
	adds	r2, r1, #1
	eors	r3, r3, r2
	ldr	r0, [r0]
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #12
	mul	r0, lr, r0
	eor	r0, r0, r0, lsr #15
	b	.L19
.L26:
	movs	r0, #11
	ldr	ip, .L41+4
	movw	r3, #17767
	movt	r3, 291
	movw	lr, #31153
	movt	lr, 40503
	mul	r1, r0, r1
	ldr	r0, [r2, ip]
	add	r2, r1, #9
	eors	r3, r3, r2
	ldr	r0, [r0]
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #20
	mul	r0, lr, r0
	eor	r0, r0, r0, lsr #15
	b	.L19
.L25:
	movs	r0, #21
	ldr	ip, .L41+4
	movw	r3, #17767
	movt	r3, 291
	movw	lr, #31153
	movt	lr, 40503
	mul	r1, r0, r1
	ldr	r2, [r2, ip]
	eors	r3, r3, r1
	add	r3, r3, r3, lsl #5
	ldr	r0, [r2]
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #21
	mul	r0, lr, r0
	eor	r0, r0, r0, lsr #15
	b	.L19
.L24:
	movs	r0, #21
	ldr	ip, .L41+4
	movw	r3, #17767
	movt	r3, 291
	movw	lr, #31153
	movt	lr, 40503
	mul	r1, r0, r1
	ldr	r0, [r2, ip]
	adds	r2, r1, #7
	eors	r3, r3, r2
	ldr	r0, [r0]
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #28
	mul	r0, lr, r0
	eor	r0, r0, r0, lsr #15
	b	.L19
.L23:
	movs	r0, #21
	ldr	ip, .L41+4
	movw	r3, #17767
	movt	r3, 291
	movw	lr, #31153
	movt	lr, 40503
	mul	r1, r0, r1
	ldr	r0, [r2, ip]
	adds	r2, r1, #1
	eors	r3, r3, r2
	ldr	r0, [r0]
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #22
	mul	r0, lr, r0
	eor	r0, r0, r0, lsr #15
	b	.L19
.L42:
	.align	2
.L41:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC2+4)
	.word	bias(GOT)
	.size	medium, .-medium
	.align	1
	.p2align 2,,3
	.global	gaps
	.syntax unified
	.thumb
	.thumb_func
	.type	gaps, %function
gaps:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L62
	adds	r3, r0, #7
.LPIC3:
	add	r2, pc
	cmp	r3, #10
	bhi	.L53
	tbb	[pc, r3]
.L46:
	.byte	(.L52-.L46)/2
	.byte	(.L53-.L46)/2
	.byte	(.L51-.L46)/2
	.byte	(.L50-.L46)/2
	.byte	(.L53-.L46)/2
	.byte	(.L59-.L46)/2
	.byte	(.L53-.L46)/2
	.byte	(.L48-.L46)/2
	.byte	(.L47-.L46)/2
	.byte	(.L53-.L46)/2
	.byte	(.L45-.L46)/2
	.p2align 1
.L53:
	mov	r0, r1
	bx	lr
.L52:
	adds	r1, r1, #3
.L51:
	add	r1, r1, r1, lsl #2
.L50:
	ldr	r3, .L62+4
	eors	r0, r0, r1
	push	{r4}
	movs	r4, #0
	ldr	r3, [r2, r3]
	str	r4, [r3]
	ldr	r4, [sp], #4
	bx	lr
.L59:
	eors	r0, r0, r1
	bx	lr
.L47:
	ldr	r3, .L62+8
	ldr	r3, [r2, r3]
	ldr	r3, [r3]
	subs	r1, r1, r3
.L45:
	mvns	r0, r1
	bx	lr
.L48:
	movs	r0, #3
	b	medium(PLT)
.L63:
	.align	2
.L62:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC3+4)
	.word	hook(GOT)
	.word	bias(GOT)
	.size	gaps, .-gaps
	.align	1
	.p2align 2,,3
	.global	large
	.syntax unified
	.thumb
	.thumb_func
	.type	large, %function
large:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, .L77
	subs	r0, r0, #100
.LPIC4:
	add	r2, pc
	cmp	r0, #143
	bhi	.L73
	tbb	[pc, r0]
.L67:
	.byte	(.L72-.L67)/2
	.byte	(.L71-.L67)/2
	.byte	(.L70-.L67)/2
	.byte	(.L69-.L67)/2
	.byte	(.L68-.L67)/2
	.byte	(.L66-.L67)/2
	.byte	(.L72-.L67)/2
	.byte	(.L71-.L67)/2
	.byte	(.L70-.L67)/2
	.byte	(.L69-.L67)/2
	.byte	(.L68-.L67)/2
	.byte	(.L66-.L67)/2
	.byte	(.L72-.L67)/2
	.byte	(.L71-.L67)/2
	.byte	(.L70-.L67)/2
	.byte	(.L69-.L67)/2
	.byte	(.L68-.L67)/2
	.byte	(.L66-.L67)/2
	.byte	(.L72-.L67)/2
	.byte	(.L71-.L67)/2
	.byte	(.L70-.L67)/2
	.byte	(.L69-.L67)/2
	.byte	(.L68-.L67)/2
	.byte	(.L66-.L67)/2
	.byte	(.L72-.L67)/2
	.byte	(.L71-.L67)/2
	.byte	(.L70-.L67)/2
	.byte	(.L69-.L67)/2
	.byte	(.L68-.L67)/2
	.byte	(.L66-.L67)/2
	.byte	(.L72-.L67)/2
	.byte	(.L71-.L67)/2
	.byte	(.L70-.L67)/2
	.byte	(.L69-.L67)/2
	.byte	(.L68-.L67)/2
	.byte	(.L66-.L67)/2
	.byte	(.L72-.L67)/2
	.byte	(.L71-.L67)/2
	.byte	(.L70-.L67)/2
	.byte	(.L69-.L67)/2
	.byte	(.L68-.L67)/2
	.byte	(.L66-.L67)/2
	.byte	(.L72-.L67)/2
	.byte	(.L71-.L67)/2
	.byte	(.L70-.L67)/2
	.byte	(.L69-.L67)/2
	.byte	(.L68-.L67)/2
	.byte	(.L66-.L67)/2
	.byte	(.L72-.L67)/2
	.byte	(.L71-.L67)/2
	.byte	(.L70-.L67)/2
	.byte	(.L69-.L67)/2
	.byte	(.L68-.L67)/2
	.byte	(.L66-.L67)/2
	.byte	(.L72-.L67)/2
	.byte	(.L71-.L67)/2
	.byte	(.L70-.L67)/2
	.byte	(.L69-.L67)/2
	.byte	(.L68-.L67)/2
	.byte	(.L66-.L67)/2
	.byte	(.L72-.L67)/2
	.byte	(.L71-.L67)/2
	.byte	(.L70-.L67)/2
	.byte	(.L69-.L67)/2
	.byte	(.L68-.L67)/2
	.byte	(.L66-.L67)/2
	.byte	(.L72-.L67)/2
	.byte	(.L71-.L67)/2
	.byte	(.L70-.L67)/2
	.byte	(.L69-.L67)/2
	.byte	(.L68-.L67)/2
	.byte	(.L66-.L67)/2
	.byte	(.L72-.L67)/2
	.byte	(.L71-.L67)/2
	.byte	(.L70-.L67)/2
	.byte	(.L69-.L67)/2
	.byte	(.L68-.L67)/2
	.byte	(.L66-.L67)/2
	.byte	(.L72-.L67)/2
	.byte	(.L71-.L67)/2
	.byte	(.L70-.L67)/2
	.byte	(.L69-.L67)/2
	.byte	(.L68-.L67)/2
	.byte	(.L66-.L67)/2
	.byte	(.L72-.L67)/2
	.byte	(.L71-.L67)/2
	.byte	(.L70-.L67)/2
	.byte	(.L69-.L67)/2
	.byte	(.L68-.L67)/2
	.byte	(.L66-.L67)/2
	.byte	(.L72-.L67)/2
	.byte	(.L71-.L67)/2
	.byte	(.L70-.L67)/2
	.byte	(.L69-.L67)/2
	.byte	(.L68-.L67)/2
	.byte	(.L66-.L67)/2
	.byte	(.L72-.L67)/2
	.byte	(.L71-.L67)/2
	.byte	(.L70-.L67)/2
	.byte	(.L69-.L67)/2
	.byte	(.L68-.L67)/2
	.byte	(.L66-.L67)/2
	.byte	(.L72-.L67)/2
	.byte	(.L71-.L67)/2
	.byte	(.L70-.L67)/2
	.byte	(.L69-.L67)/2
	.byte	(.L68-.L67)/2
	.byte	(.L66-.L67)/2
	.byte	(.L72-.L67)/2
	.byte	(.L71-.L67)/2
	.byte	(.L70-.L67)/2
	.byte	(.L69-.L67)/2
	.byte	(.L68-.L67)/2
	.byte	(.L66-.L67)/2
	.byte	(.L72-.L67)/2
	.byte	(.L71-.L67)/2
	.byte	(.L70-.L67)/2
	.byte	(.L69-.L67)/2
	.byte	(.L68-.L67)/2
	.byte	(.L66-.L67)/2
	.byte	(.L72-.L67)/2
	.byte	(.L71-.L67)/2
	.byte	(.L70-.L67)/2
	.byte	(.L69-.L67)/2
	.byte	(.L68-.L67)/2
	.byte	(.L66-.L67)/2
	.byte	(.L72-.L67)/2
	.byte	(.L71-.L67)/2
	.byte	(.L70-.L67)/2
	.byte	(.L69-.L67)/2
	.byte	(.L68-.L67)/2
	.byte	(.L66-.L67)/2
	.byte	(.L72-.L67)/2
	.byte	(.L71-.L67)/2
	.byte	(.L70-.L67)/2
	.byte	(.L69-.L67)/2
	.byte	(.L68-.L67)/2
	.byte	(.L66-.L67)/2
	.byte	(.L72-.L67)/2
	.byte	(.L71-.L67)/2
	.byte	(.L70-.L67)/2
	.byte	(.L69-.L67)/2
	.byte	(.L68-.L67)/2
	.byte	(.L66-.L67)/2
	.p2align 1
.L66:
	mov	ip, #13
	ldr	r0, .L77+4
	movw	r3, #17767
	movt	r3, 291
	mul	r1, ip, r1
	movw	ip, #31153
	movt	ip, 40503
	ldr	r2, [r2, r0]
	eors	r3, r3, r1
	add	r3, r3, r3, lsl #5
	ldr	r0, [r2]
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #13
	mul	r0, ip, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L72:
	ldr	r0, .L77+4
	add	r1, r1, r1, lsl #1
	movw	r3, #17767
	movt	r3, 291
	eors	r3, r3, r1
	movw	ip, #31153
	movt	ip, 40503
	ldr	r2, [r2, r0]
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r0, [r2]
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #3
	mul	r0, ip, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L71:
	ldr	r0, .L77+4
	add	r1, r1, r1, lsl #2
	movw	r3, #17767
	movt	r3, 291
	eors	r3, r3, r1
	movw	ip, #31153
	movt	ip, 40503
	ldr	r2, [r2, r0]
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r0, [r2]
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #5
	mul	r0, ip, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L70:
	ldr	r0, .L77+4
	rsb	r1, r1, r1, lsl #3
	movw	r3, #17767
	movt	r3, 291
	eors	r3, r3, r1
	movw	ip, #31153
	movt	ip, 40503
	ldr	r2, [r2, r0]
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r0, [r2]
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #7
	mul	r0, ip, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L69:
	ldr	r0, .L77+4
	add	r1, r1, r1, lsl #3
	movw	r3, #17767
	movt	r3, 291
	eors	r3, r3, r1
	movw	ip, #31153
	movt	ip, 40503
	ldr	r2, [r2, r0]
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	ldr	r0, [r2]
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #9
	mul	r0, ip, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L68:
	movs	r0, #11
	ldr	ip, .L77+4
	push	{lr}
	movw	r3, #17767
	movt	r3, 291
	mul	r1, r0, r1
	movw	lr, #31153
	movt	lr, 40503
	ldr	r2, [r2, ip]
	eors	r3, r3, r1
	add	r3, r3, r3, lsl #5
	ldr	r0, [r2]
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #11
	mul	r0, lr, r0
	eor	r0, r0, r0, lsr #15
	ldr	pc, [sp], #4
.L73:
	movs	r0, #1
	bx	lr
.L78:
	.align	2
.L77:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC4+4)
	.word	bias(GOT)
	.size	large, .-large
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L95
	ldr	r1, .L95+4
.LPIC5:
	add	r3, pc
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r2, .L95+8
	sub	sp, sp, #44
	movw	r5, #52429
	movt	r5, 52428
	ldr	r9, [r3, r1]
	add	lr, sp, #16
	add	fp, sp, #39
.LPIC6:
	add	r2, pc
	str	fp, [sp, #12]
	mvn	r6, #8
	mov	r8, #17
	mov	r4, lr
	mov	fp, r9
	str	r2, [r9]
	b	.L85
.L81:
	adds	r6, r6, #1
	cmp	r6, #260
	beq	.L94
.L85:
	mov	r1, r8
	mov	r0, r6
	bl	small(PLT)
	rsb	r8, r8, r8, lsl #5
	mov	r1, r0
	mov	r0, r6
	add	r1, r1, r8
	rsb	r8, r1, r1, lsl #5
	bl	medium(PLT)
	mov	r1, r0
	mov	r0, r6
	add	r1, r1, r8
	rsb	r8, r1, r1, lsl #5
	bl	large(PLT)
	ldr	r3, [fp]
	add	r8, r8, r0
	movs	r0, #5
	cbz	r3, .L80
	mov	r0, r6
	blx	r3
.L80:
	add	r1, r8, r0
	mov	r0, r6
	rsb	r8, r1, r1, lsl #5
	bl	gaps(PLT)
	ands	lr, r6, #15
	add	r8, r8, r0
	bne	.L81
	ldr	r1, [sp, #12]
	mov	r3, r8
	movs	r2, #23
	mov	r10, #-858993460
	movs	r0, #10
	strd	r6, r8, [sp, #4]
	strb	r0, [sp, #39]
.L84:
	adds	r0, r3, lr
	mov	r8, r3
	adc	r0, r0, #0
	mov	ip, lr
	subs	r2, r2, #1
	umull	r6, r9, r5, r0
	bic	r6, r9, #3
	add	r6, r6, r9, lsr #2
	subs	r6, r0, r6
	subs	r3, r3, r6
	sbc	r0, lr, #0
	mul	lr, r10, r3
	mla	lr, r5, r0, lr
	umull	r9, r3, r3, r5
	add	lr, lr, r3
	and	r0, r9, #1
	lsr	r9, r9, #1
	orr	r3, r9, lr, lsl #31
	mov	r9, #5
	lsr	lr, lr, #1
	umull	r0, r9, r0, r9
	adds	r0, r0, r6
	cmp	r8, #10
	add	r0, r0, #48
	sbcs	ip, ip, #0
	strb	r0, [r1, #-1]!
	bcs	.L84
	adds	r1, r4, r2
	movs	r7, #4
	ldrd	r6, r8, [sp, #4]
	movs	r0, #1
	rsb	r2, r2, #24
	.syntax unified
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.thumb
	.syntax unified
	adds	r6, r6, #1
	cmp	r6, #260
	bne	.L85
.L94:
	ldr	fp, [sp, #12]
	movs	r2, #10
	movw	r0, #52429
	movt	r0, 52428
	strb	r2, [sp, #39]
	mov	lr, r4
	movs	r3, #0
	mov	r6, fp
	movs	r2, #23
	mov	r9, #-858993460
	movs	r5, #5
.L88:
	adds	r10, r8, r3
	mov	ip, r8
	adc	r10, r10, #0
	subs	r2, r2, #1
	umull	r1, r4, r0, r10
	bic	r1, r4, #3
	add	r1, r1, r4, lsr #2
	mov	r4, r3
	sub	r10, r10, r1
	subs	r1, r8, r10
	sbc	fp, r3, #0
	mul	r3, r9, r1
	mla	r3, r0, fp, r3
	umull	r8, r1, r1, r0
	add	r3, r3, r1
	and	r1, r8, #1
	lsr	r8, r8, #1
	orr	r8, r8, r3, lsl #31
	lsrs	r3, r3, #1
	umull	r1, fp, r1, r5
	adds	r1, r1, r10
	cmp	ip, #10
	add	r1, r1, #48
	sbcs	r4, r4, #0
	strb	r1, [r6, #-1]!
	bcs	.L88
	add	r1, lr, r2
	movs	r7, #4
	movs	r0, #1
	rsb	r2, r2, #24
	.syntax unified
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.thumb
	.syntax unified
	movs	r0, #0
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L96:
	.align	2
.L95:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC5+4)
	.word	hook(GOT)
	.word	twice-(.LPIC6+4)
	.size	main, .-main
	.global	hook
	.global	bias
	.data
	.align	2
	.type	bias, %object
	.size	bias, 4
bias:
	.word	3
	.bss
	.align	2
	.type	hook, %object
	.size	hook, 4
hook:
	.space	4
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

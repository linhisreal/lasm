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
	.file	"tables.c"
	.text
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	twice, %function
twice:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L2
.LPIC0:
	add	r3, pc
	ldr	r3, [r3]
	add	r0, r3, r0, lsl #1
	bx	lr
.L3:
	.align	2
.L2:
	.word	.LANCHOR0-(.LPIC0+4)
	.size	twice, .-twice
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
.L5:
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
	bcs	.L5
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
	.align	1
	.global	small
	.syntax unified
	.thumb
	.thumb_func
	.type	small, %function
small:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #7
	bhi	.L18
	tbb	[pc, r0]
.L10:
	.byte	(.L17-.L10)/2
	.byte	(.L16-.L10)/2
	.byte	(.L15-.L10)/2
	.byte	(.L14-.L10)/2
	.byte	(.L13-.L10)/2
	.byte	(.L12-.L10)/2
	.byte	(.L11-.L10)/2
	.byte	(.L9-.L10)/2
	.p2align 1
.L17:
	ldr	r3, .L21
	add	r1, r1, r1, lsl #1
.LPIC1:
	add	r3, pc
.L19:
	ldr	r0, [r3]
	add	r0, r0, r1
	bx	lr
.L16:
	ldr	r3, .L21+4
	add	r0, r1, r1, lsl #1
	adds	r0, r0, #7
.LPIC2:
	add	r3, pc
.L20:
	ldr	r3, [r3]
	add	r0, r0, r3
	bx	lr
.L15:
	ldr	r3, .L21+8
	add	r0, r1, r1, lsl #1
	adds	r0, r0, #1
.LPIC3:
	add	r3, pc
	b	.L20
.L14:
	ldr	r3, .L21+12
	add	r0, r1, r1, lsl #1
	adds	r0, r0, #9
.LPIC4:
	add	r3, pc
	b	.L20
.L13:
	ldr	r3, .L21+16
	add	r1, r1, r1, lsl #2
.LPIC5:
	add	r3, pc
	b	.L19
.L12:
	ldr	r3, .L21+20
	add	r0, r1, r1, lsl #2
	adds	r0, r0, #7
.LPIC6:
	add	r3, pc
	b	.L20
.L11:
	ldr	r3, .L21+24
	add	r0, r1, r1, lsl #2
	adds	r0, r0, #1
.LPIC7:
	add	r3, pc
	b	.L20
.L9:
	ldr	r3, .L21+28
	add	r0, r1, r1, lsl #2
	adds	r0, r0, #9
.LPIC8:
	add	r3, pc
	b	.L20
.L18:
	mov	r0, #-1
	bx	lr
.L22:
	.align	2
.L21:
	.word	.LANCHOR0-(.LPIC1+4)
	.word	.LANCHOR0-(.LPIC2+4)
	.word	.LANCHOR0-(.LPIC3+4)
	.word	.LANCHOR0-(.LPIC4+4)
	.word	.LANCHOR0-(.LPIC5+4)
	.word	.LANCHOR0-(.LPIC6+4)
	.word	.LANCHOR0-(.LPIC7+4)
	.word	.LANCHOR0-(.LPIC8+4)
	.size	small, .-small
	.align	1
	.global	medium
	.syntax unified
	.thumb
	.thumb_func
	.type	medium, %function
medium:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #15
	bhi	.L23
	tbh	[pc, r0, lsl #1]
.L26:
	.2byte	(.L41-.L26)/2
	.2byte	(.L40-.L26)/2
	.2byte	(.L39-.L26)/2
	.2byte	(.L38-.L26)/2
	.2byte	(.L37-.L26)/2
	.2byte	(.L36-.L26)/2
	.2byte	(.L35-.L26)/2
	.2byte	(.L34-.L26)/2
	.2byte	(.L33-.L26)/2
	.2byte	(.L32-.L26)/2
	.2byte	(.L31-.L26)/2
	.2byte	(.L30-.L26)/2
	.2byte	(.L29-.L26)/2
	.2byte	(.L28-.L26)/2
	.2byte	(.L27-.L26)/2
	.2byte	(.L25-.L26)/2
	.p2align 1
.L41:
	ldr	r3, .L45
	add	r1, r1, r1, lsl #1
	ldr	r2, .L45+8
	eors	r3, r3, r1
.LPIC9:
	add	r2, pc
	add	r3, r3, r3, lsl #5
	ldr	r0, [r2]
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #3
.L43:
	ldr	r3, .L45+4
	muls	r0, r3, r0
	eor	r0, r0, r0, lsr #15
.L23:
	bx	lr
.L40:
	ldr	r3, .L45
	add	r1, r1, r1, lsl #1
	ldr	r2, .L45+12
	adds	r1, r1, #7
	eors	r3, r3, r1
.LPIC10:
	add	r2, pc
	add	r3, r3, r3, lsl #5
	ldr	r0, [r2]
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #10
	b	.L43
.L39:
	ldr	r3, .L45
	add	r1, r1, r1, lsl #1
	ldr	r2, .L45+16
	adds	r1, r1, #1
	eors	r3, r3, r1
.LPIC11:
	add	r2, pc
	add	r3, r3, r3, lsl #5
	ldr	r0, [r2]
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #4
	b	.L43
.L38:
	ldr	r3, .L45
	add	r1, r1, r1, lsl #1
	adds	r1, r1, #9
	ldr	r2, .L45+20
	eors	r3, r3, r1
.LPIC12:
	add	r2, pc
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
.L44:
	ldr	r0, [r2]
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #12
	b	.L43
.L37:
	ldr	r3, .L45
	add	r1, r1, r1, lsl #2
	ldr	r2, .L45+24
	eors	r3, r3, r1
.LPIC13:
	add	r2, pc
	add	r3, r3, r3, lsl #5
	ldr	r0, [r2]
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #5
	b	.L43
.L36:
	ldr	r3, .L45
	add	r1, r1, r1, lsl #2
	adds	r1, r1, #7
	ldr	r2, .L45+28
	eors	r3, r3, r1
.LPIC14:
	add	r2, pc
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	b	.L44
.L35:
	ldr	r3, .L45
	add	r1, r1, r1, lsl #2
	ldr	r2, .L45+32
	adds	r1, r1, #1
	eors	r3, r3, r1
.LPIC15:
	add	r2, pc
	add	r3, r3, r3, lsl #5
	ldr	r0, [r2]
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #6
	b	.L43
.L34:
	ldr	r3, .L45
	add	r1, r1, r1, lsl #2
	ldr	r2, .L45+36
	adds	r1, r1, #9
	eors	r3, r3, r1
.LPIC16:
	add	r2, pc
	add	r3, r3, r3, lsl #5
	ldr	r0, [r2]
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #14
	b	.L43
.L33:
	movs	r3, #11
	ldr	r2, .L45+40
.LPIC17:
	add	r2, pc
	muls	r1, r3, r1
	ldr	r3, .L45
	eors	r3, r3, r1
	ldr	r0, [r2]
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #11
	b	.L43
.L32:
	movs	r3, #11
	ldr	r2, .L45+44
.LPIC18:
	add	r2, pc
	muls	r1, r3, r1
	ldr	r3, .L45
	adds	r1, r1, #7
	ldr	r0, [r2]
	eors	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #18
	b	.L43
.L31:
	movs	r3, #11
	ldr	r2, .L45+48
.LPIC19:
	add	r2, pc
	muls	r1, r3, r1
	ldr	r3, .L45
	adds	r1, r1, #1
	eors	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	b	.L44
.L30:
	movs	r3, #11
	ldr	r2, .L45+52
.LPIC20:
	add	r2, pc
	muls	r1, r3, r1
	ldr	r3, .L45
	adds	r1, r1, #9
	ldr	r0, [r2]
	eors	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #20
	b	.L43
.L29:
	movs	r3, #21
	ldr	r2, .L45+56
.LPIC21:
	add	r2, pc
	muls	r1, r3, r1
	ldr	r3, .L45
	eors	r3, r3, r1
	ldr	r0, [r2]
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #21
	b	.L43
.L28:
	movs	r3, #21
	ldr	r2, .L45+60
.LPIC22:
	add	r2, pc
	muls	r1, r3, r1
	ldr	r3, .L45
	adds	r1, r1, #7
	ldr	r0, [r2]
	eors	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #28
	b	.L43
.L27:
	movs	r3, #21
	ldr	r2, .L45+64
.LPIC23:
	add	r2, pc
	muls	r1, r3, r1
	ldr	r3, .L45
	adds	r1, r1, #1
	ldr	r0, [r2]
	eors	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #22
	b	.L43
.L25:
	movs	r3, #21
	ldr	r2, .L45+68
.LPIC24:
	add	r2, pc
	muls	r1, r3, r1
	ldr	r3, .L45
	adds	r1, r1, #9
	ldr	r0, [r2]
	eors	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #30
	b	.L43
.L46:
	.align	2
.L45:
	.word	19088743
	.word	-1640531535
	.word	.LANCHOR0-(.LPIC9+4)
	.word	.LANCHOR0-(.LPIC10+4)
	.word	.LANCHOR0-(.LPIC11+4)
	.word	.LANCHOR0-(.LPIC12+4)
	.word	.LANCHOR0-(.LPIC13+4)
	.word	.LANCHOR0-(.LPIC14+4)
	.word	.LANCHOR0-(.LPIC15+4)
	.word	.LANCHOR0-(.LPIC16+4)
	.word	.LANCHOR0-(.LPIC17+4)
	.word	.LANCHOR0-(.LPIC18+4)
	.word	.LANCHOR0-(.LPIC19+4)
	.word	.LANCHOR0-(.LPIC20+4)
	.word	.LANCHOR0-(.LPIC21+4)
	.word	.LANCHOR0-(.LPIC22+4)
	.word	.LANCHOR0-(.LPIC23+4)
	.word	.LANCHOR0-(.LPIC24+4)
	.size	medium, .-medium
	.align	1
	.global	gaps
	.syntax unified
	.thumb
	.thumb_func
	.type	gaps, %function
gaps:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r3, r0, #7
	cmp	r3, #10
	bhi	.L48
	tbb	[pc, r3]
.L50:
	.byte	(.L56-.L50)/2
	.byte	(.L48-.L50)/2
	.byte	(.L55-.L50)/2
	.byte	(.L54-.L50)/2
	.byte	(.L48-.L50)/2
	.byte	(.L53-.L50)/2
	.byte	(.L48-.L50)/2
	.byte	(.L52-.L50)/2
	.byte	(.L51-.L50)/2
	.byte	(.L48-.L50)/2
	.byte	(.L49-.L50)/2
	.p2align 1
.L56:
	adds	r1, r1, #3
.L55:
	add	r1, r1, r1, lsl #2
.L54:
	ldr	r3, .L62
	movs	r2, #0
.LPIC25:
	add	r3, pc
	str	r2, [r3]
.L53:
	eors	r1, r1, r0
.L48:
	mov	r0, r1
	bx	lr
.L52:
	movs	r0, #3
	b	medium(PLT)
.L51:
	ldr	r3, .L62+4
.LPIC26:
	add	r3, pc
	ldr	r3, [r3]
	subs	r1, r1, r3
.L49:
	mvns	r1, r1
	b	.L48
.L63:
	.align	2
.L62:
	.word	.LANCHOR1-(.LPIC25+4)
	.word	.LANCHOR0-(.LPIC26+4)
	.size	gaps, .-gaps
	.align	1
	.global	large
	.syntax unified
	.thumb
	.thumb_func
	.type	large, %function
large:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	subs	r0, r0, #100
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
.L72:
	ldr	r3, .L75
	add	r1, r1, r1, lsl #1
	ldr	r2, .L75+8
	eors	r3, r3, r1
.LPIC27:
	add	r2, pc
	add	r3, r3, r3, lsl #5
	ldr	r0, [r2]
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #3
.L74:
	ldr	r3, .L75+4
	muls	r0, r3, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L71:
	ldr	r3, .L75
	add	r1, r1, r1, lsl #2
	ldr	r2, .L75+12
	eors	r3, r3, r1
.LPIC28:
	add	r2, pc
	add	r3, r3, r3, lsl #5
	ldr	r0, [r2]
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #5
	b	.L74
.L70:
	ldr	r3, .L75
	rsb	r1, r1, r1, lsl #3
	ldr	r2, .L75+16
	eors	r3, r3, r1
.LPIC29:
	add	r2, pc
	add	r3, r3, r3, lsl #5
	ldr	r0, [r2]
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #7
	b	.L74
.L69:
	ldr	r3, .L75
	add	r1, r1, r1, lsl #3
	ldr	r2, .L75+20
	eors	r3, r3, r1
.LPIC30:
	add	r2, pc
	add	r3, r3, r3, lsl #5
	ldr	r0, [r2]
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #9
	b	.L74
.L68:
	movs	r3, #11
	ldr	r2, .L75+24
.LPIC31:
	add	r2, pc
	muls	r1, r3, r1
	ldr	r3, .L75
	eors	r3, r3, r1
	ldr	r0, [r2]
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #11
	b	.L74
.L66:
	movs	r3, #13
	ldr	r2, .L75+28
.LPIC32:
	add	r2, pc
	muls	r1, r3, r1
	ldr	r3, .L75
	eors	r3, r3, r1
	ldr	r0, [r2]
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	add	r0, r0, r3
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #13
	b	.L74
.L73:
	movs	r0, #1
	bx	lr
.L76:
	.align	2
.L75:
	.word	19088743
	.word	-1640531535
	.word	.LANCHOR0-(.LPIC27+4)
	.word	.LANCHOR0-(.LPIC28+4)
	.word	.LANCHOR0-(.LPIC29+4)
	.word	.LANCHOR0-(.LPIC30+4)
	.word	.LANCHOR0-(.LPIC31+4)
	.word	.LANCHOR0-(.LPIC32+4)
	.size	large, .-large
	.section	.text.startup,"ax",%progbits
	.align	1
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mvn	r4, #8
	ldr	r6, .L83
	ldr	r3, .L83+4
	movs	r5, #17
.LPIC33:
	add	r6, pc
.LPIC34:
	add	r3, pc
	str	r3, [r6]
.L80:
	rsb	r2, r5, r5, lsl #5
	mov	r1, r5
	mov	r0, r4
	bl	small(PLT)
	adds	r1, r0, r2
	mov	r0, r4
	rsb	r5, r1, r1, lsl #5
	bl	medium(PLT)
	adds	r1, r5, r0
	mov	r0, r4
	rsb	r5, r1, r1, lsl #5
	bl	large(PLT)
	ldr	r3, [r6]
	add	r5, r5, r0
	cbz	r3, .L81
	mov	r0, r4
	blx	r3
.L78:
	adds	r1, r0, r5
	mov	r0, r4
	rsb	r5, r1, r1, lsl #5
	bl	gaps(PLT)
	ands	r1, r4, #15
	add	r5, r5, r0
	bne	.L79
	mov	r0, r5
	bl	print_num(PLT)
.L79:
	adds	r4, r4, #1
	cmp	r4, #260
	bne	.L80
	mov	r0, r5
	movs	r1, #0
	bl	print_num(PLT)
	movs	r0, #0
	pop	{r4, r5, r6, pc}
.L81:
	movs	r0, #5
	b	.L78
.L84:
	.align	2
.L83:
	.word	.LANCHOR1-(.LPIC33+4)
	.word	twice-(.LPIC34+4)
	.size	main, .-main
	.global	hook
	.global	bias
	.data
	.align	2
	.set	.LANCHOR0,. + 0
	.type	bias, %object
	.size	bias, 4
bias:
	.word	3
	.bss
	.align	2
	.set	.LANCHOR1,. + 0
	.type	hook, %object
	.size	hook, 4
hook:
	.space	4
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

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
	.align	2
	.syntax unified
	.arm
	.type	twice, %function
twice:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L3
.LPIC0:
	add	r3, pc, r3
	ldr	r3, [r3]
	add	r0, r3, r0, lsl #1
	bx	lr
.L4:
	.align	2
.L3:
	.word	.LANCHOR0-(.LPIC0+8)
	.size	twice, .-twice
	.align	2
	.global	small
	.syntax unified
	.arm
	.type	small, %function
small:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #7
	addls	pc, pc, r0, asl #2
	b	.L16
.L8:
	b	.L15
	b	.L14
	b	.L13
	b	.L12
	b	.L11
	b	.L10
	b	.L9
	b	.L7
	.p2align 1
.L7:
	ldr	r3, .L17
	add	r1, r1, r1, lsl #2
	add	r0, r1, #9
.LPIC8:
	add	r3, pc, r3
	ldr	r3, [r3]
	add	r0, r0, r3
	bx	lr
.L15:
	ldr	r3, .L17+4
	add	r1, r1, r1, lsl #1
.LPIC1:
	add	r3, pc, r3
	ldr	r3, [r3]
	add	r0, r1, r3
	bx	lr
.L14:
	ldr	r3, .L17+8
	add	r1, r1, r1, lsl #1
	add	r0, r1, #7
.LPIC2:
	add	r3, pc, r3
	ldr	r3, [r3]
	add	r0, r0, r3
	bx	lr
.L13:
	ldr	r3, .L17+12
	add	r1, r1, r1, lsl #1
	add	r0, r1, #1
.LPIC3:
	add	r3, pc, r3
	ldr	r3, [r3]
	add	r0, r0, r3
	bx	lr
.L12:
	ldr	r3, .L17+16
	add	r1, r1, r1, lsl #1
	add	r0, r1, #9
.LPIC4:
	add	r3, pc, r3
	ldr	r3, [r3]
	add	r0, r0, r3
	bx	lr
.L11:
	ldr	r3, .L17+20
	add	r1, r1, r1, lsl #2
.LPIC5:
	add	r3, pc, r3
	ldr	r3, [r3]
	add	r0, r1, r3
	bx	lr
.L10:
	ldr	r3, .L17+24
	add	r1, r1, r1, lsl #2
	add	r0, r1, #7
.LPIC6:
	add	r3, pc, r3
	ldr	r3, [r3]
	add	r0, r0, r3
	bx	lr
.L9:
	ldr	r3, .L17+28
	add	r1, r1, r1, lsl #2
	add	r0, r1, #1
.LPIC7:
	add	r3, pc, r3
	ldr	r3, [r3]
	add	r0, r0, r3
	bx	lr
.L16:
	mvn	r0, #0
	bx	lr
.L18:
	.align	2
.L17:
	.word	.LANCHOR0-(.LPIC8+8)
	.word	.LANCHOR0-(.LPIC1+8)
	.word	.LANCHOR0-(.LPIC2+8)
	.word	.LANCHOR0-(.LPIC3+8)
	.word	.LANCHOR0-(.LPIC4+8)
	.word	.LANCHOR0-(.LPIC5+8)
	.word	.LANCHOR0-(.LPIC6+8)
	.word	.LANCHOR0-(.LPIC7+8)
	.size	small, .-small
	.align	2
	.global	medium
	.syntax unified
	.arm
	.type	medium, %function
medium:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #15
	addls	pc, pc, r0, asl #2
	b	.L19
.L22:
	b	.L37
	b	.L36
	b	.L35
	b	.L34
	b	.L33
	b	.L32
	b	.L31
	b	.L30
	b	.L29
	b	.L28
	b	.L27
	b	.L26
	b	.L25
	b	.L24
	b	.L23
	b	.L21
	.p2align 1
.L21:
	mov	r0, #21
	ldr	r2, .L41
	movw	r3, #17767
	movt	r3, 291
.LPIC24:
	add	r2, pc, r2
	movw	ip, #31153
	movt	ip, 40503
	mul	r1, r0, r1
	add	r1, r1, #9
	ldr	r2, [r2]
	eor	r3, r3, r1
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	add	r0, r3, r2
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #30
	mul	r0, ip, r0
	eor	r0, r0, r0, lsr #15
.L19:
	bx	lr
.L37:
	ldr	r2, .L41+4
	add	r1, r1, r1, lsl #1
	movw	r3, #17767
	movt	r3, 291
	eor	r3, r3, r1
.LPIC9:
	add	r2, pc, r2
	movw	r1, #31153
	movt	r1, 40503
	add	r3, r3, r3, lsl #5
	ldr	r2, [r2]
	eor	r3, r3, r3, lsr #7
	add	r0, r3, r2
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #3
	mul	r0, r1, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L36:
	ldr	r2, .L41+8
	add	r1, r1, r1, lsl #1
	add	r1, r1, #7
	movw	r3, #17767
	movt	r3, 291
.LPIC10:
	add	r2, pc, r2
	eor	r3, r3, r1
	movw	ip, #31153
	movt	ip, 40503
	add	r3, r3, r3, lsl #5
	ldr	r2, [r2]
	eor	r3, r3, r3, lsr #7
	add	r0, r3, r2
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #10
	mul	r0, ip, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L35:
	ldr	r2, .L41+12
	add	r1, r1, r1, lsl #1
	add	r1, r1, #1
	movw	r3, #17767
	movt	r3, 291
.LPIC11:
	add	r2, pc, r2
	eor	r3, r3, r1
	movw	ip, #31153
	movt	ip, 40503
	add	r3, r3, r3, lsl #5
	ldr	r2, [r2]
	eor	r3, r3, r3, lsr #7
	add	r0, r3, r2
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #4
	mul	r0, ip, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L34:
	ldr	r2, .L41+16
	add	r1, r1, r1, lsl #1
	add	r1, r1, #9
.LPIC12:
	add	r2, pc, r2
.L39:
	movw	r3, #17767
	movt	r3, 291
	eor	r3, r3, r1
	ldr	r2, [r2]
	movw	ip, #31153
	movt	ip, 40503
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	add	r0, r3, r2
.L40:
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #12
	mul	r0, ip, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L33:
	ldr	r2, .L41+20
	add	r1, r1, r1, lsl #2
	movw	r3, #17767
	movt	r3, 291
	eor	r3, r3, r1
.LPIC13:
	add	r2, pc, r2
	movw	r1, #31153
	movt	r1, 40503
	add	r3, r3, r3, lsl #5
	ldr	r2, [r2]
	eor	r3, r3, r3, lsr #7
	add	r0, r3, r2
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #5
	mul	r0, r1, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L32:
	ldr	r2, .L41+24
	add	r1, r1, r1, lsl #2
	add	r1, r1, #7
.LPIC14:
	add	r2, pc, r2
	b	.L39
.L31:
	ldr	r2, .L41+28
	add	r1, r1, r1, lsl #2
	add	r1, r1, #1
	movw	r3, #17767
	movt	r3, 291
.LPIC15:
	add	r2, pc, r2
	eor	r3, r3, r1
	movw	ip, #31153
	movt	ip, 40503
	add	r3, r3, r3, lsl #5
	ldr	r2, [r2]
	eor	r3, r3, r3, lsr #7
	add	r0, r3, r2
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #6
	mul	r0, ip, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L30:
	ldr	r2, .L41+32
	add	r1, r1, r1, lsl #2
	add	r1, r1, #9
	movw	r3, #17767
	movt	r3, 291
.LPIC16:
	add	r2, pc, r2
	eor	r3, r3, r1
	movw	ip, #31153
	movt	ip, 40503
	add	r3, r3, r3, lsl #5
	ldr	r2, [r2]
	eor	r3, r3, r3, lsr #7
	add	r0, r3, r2
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #14
	mul	r0, ip, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L29:
	mov	r2, #11
	ldr	r0, .L41+36
	movw	r3, #17767
	movt	r3, 291
.LPIC17:
	add	r0, pc, r0
	movw	ip, #31153
	movt	ip, 40503
	mul	r2, r2, r1
	eor	r3, r3, r2
	ldr	r1, [r0]
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	add	r0, r3, r1
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #11
	mul	r0, ip, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L28:
	mov	r2, #11
	ldr	r0, .L41+40
	movw	r3, #17767
	movt	r3, 291
.LPIC18:
	add	r0, pc, r0
	movw	ip, #31153
	movt	ip, 40503
	mul	r2, r2, r1
	add	r2, r2, #7
	ldr	r1, [r0]
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	add	r0, r3, r1
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #18
	mul	r0, ip, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L27:
	mov	r2, #11
	ldr	r0, .L41+44
	movw	r3, #17767
	movt	r3, 291
.LPIC19:
	add	r0, pc, r0
	movw	ip, #31153
	movt	ip, 40503
	mul	r2, r2, r1
	add	r2, r2, #1
	ldr	r1, [r0]
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	add	r0, r3, r1
	b	.L40
.L26:
	mov	r2, #11
	ldr	r0, .L41+48
	movw	r3, #17767
	movt	r3, 291
.LPIC20:
	add	r0, pc, r0
	movw	ip, #31153
	movt	ip, 40503
	mul	r2, r2, r1
	add	r2, r2, #9
	ldr	r1, [r0]
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	add	r0, r3, r1
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #20
	mul	r0, ip, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L25:
	mov	r2, #21
	ldr	r0, .L41+52
	movw	r3, #17767
	movt	r3, 291
.LPIC21:
	add	r0, pc, r0
	movw	ip, #31153
	movt	ip, 40503
	mul	r2, r2, r1
	eor	r3, r3, r2
	ldr	r1, [r0]
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	add	r0, r3, r1
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #21
	mul	r0, ip, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L24:
	mov	r2, #21
	ldr	r0, .L41+56
	movw	r3, #17767
	movt	r3, 291
.LPIC22:
	add	r0, pc, r0
	movw	ip, #31153
	movt	ip, 40503
	mul	r2, r2, r1
	add	r2, r2, #7
	ldr	r1, [r0]
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	add	r0, r3, r1
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #28
	mul	r0, ip, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L23:
	mov	r2, #21
	ldr	r0, .L41+60
	movw	r3, #17767
	movt	r3, 291
.LPIC23:
	add	r0, pc, r0
	movw	ip, #31153
	movt	ip, 40503
	mul	r2, r2, r1
	add	r2, r2, #1
	ldr	r1, [r0]
	eor	r3, r3, r2
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	add	r0, r3, r1
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #22
	mul	r0, ip, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L42:
	.align	2
.L41:
	.word	.LANCHOR0-(.LPIC24+8)
	.word	.LANCHOR0-(.LPIC9+8)
	.word	.LANCHOR0-(.LPIC10+8)
	.word	.LANCHOR0-(.LPIC11+8)
	.word	.LANCHOR0-(.LPIC12+8)
	.word	.LANCHOR0-(.LPIC13+8)
	.word	.LANCHOR0-(.LPIC14+8)
	.word	.LANCHOR0-(.LPIC15+8)
	.word	.LANCHOR0-(.LPIC16+8)
	.word	.LANCHOR0-(.LPIC17+8)
	.word	.LANCHOR0-(.LPIC18+8)
	.word	.LANCHOR0-(.LPIC19+8)
	.word	.LANCHOR0-(.LPIC20+8)
	.word	.LANCHOR0-(.LPIC21+8)
	.word	.LANCHOR0-(.LPIC22+8)
	.word	.LANCHOR0-(.LPIC23+8)
	.size	medium, .-medium
	.align	2
	.global	gaps
	.syntax unified
	.arm
	.type	gaps, %function
gaps:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	add	r3, r0, #7
	cmp	r3, #10
	addls	pc, pc, r3, asl #2
	b	.L53
.L46:
	b	.L52
	b	.L53
	b	.L51
	b	.L50
	b	.L53
	b	.L49
	b	.L53
	b	.L48
	b	.L47
	b	.L53
	b	.L45
	.p2align 1
.L52:
	add	r1, r1, #3
.L51:
	add	r1, r1, r1, lsl #2
.L50:
	ldr	r3, .L54
	mov	r2, #0
.LPIC25:
	add	r3, pc, r3
	str	r2, [r3]
.L49:
	eor	r0, r0, r1
	bx	lr
.L53:
	mov	r0, r1
	bx	lr
.L47:
	ldr	r3, .L54+4
.LPIC26:
	add	r3, pc, r3
	ldr	r3, [r3]
	sub	r1, r1, r3
.L45:
	mvn	r0, r1
	bx	lr
.L48:
	mov	r0, #3
	b	medium(PLT)
.L55:
	.align	2
.L54:
	.word	.LANCHOR1-(.LPIC25+8)
	.word	.LANCHOR0-(.LPIC26+8)
	.size	gaps, .-gaps
	.align	2
	.global	large
	.syntax unified
	.arm
	.type	large, %function
large:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	r0, r0, #100
	cmp	r0, #143
	addls	pc, pc, r0, asl #2
	b	.L65
.L59:
	b	.L64
	b	.L63
	b	.L62
	b	.L61
	b	.L60
	b	.L58
	b	.L64
	b	.L63
	b	.L62
	b	.L61
	b	.L60
	b	.L58
	b	.L64
	b	.L63
	b	.L62
	b	.L61
	b	.L60
	b	.L58
	b	.L64
	b	.L63
	b	.L62
	b	.L61
	b	.L60
	b	.L58
	b	.L64
	b	.L63
	b	.L62
	b	.L61
	b	.L60
	b	.L58
	b	.L64
	b	.L63
	b	.L62
	b	.L61
	b	.L60
	b	.L58
	b	.L64
	b	.L63
	b	.L62
	b	.L61
	b	.L60
	b	.L58
	b	.L64
	b	.L63
	b	.L62
	b	.L61
	b	.L60
	b	.L58
	b	.L64
	b	.L63
	b	.L62
	b	.L61
	b	.L60
	b	.L58
	b	.L64
	b	.L63
	b	.L62
	b	.L61
	b	.L60
	b	.L58
	b	.L64
	b	.L63
	b	.L62
	b	.L61
	b	.L60
	b	.L58
	b	.L64
	b	.L63
	b	.L62
	b	.L61
	b	.L60
	b	.L58
	b	.L64
	b	.L63
	b	.L62
	b	.L61
	b	.L60
	b	.L58
	b	.L64
	b	.L63
	b	.L62
	b	.L61
	b	.L60
	b	.L58
	b	.L64
	b	.L63
	b	.L62
	b	.L61
	b	.L60
	b	.L58
	b	.L64
	b	.L63
	b	.L62
	b	.L61
	b	.L60
	b	.L58
	b	.L64
	b	.L63
	b	.L62
	b	.L61
	b	.L60
	b	.L58
	b	.L64
	b	.L63
	b	.L62
	b	.L61
	b	.L60
	b	.L58
	b	.L64
	b	.L63
	b	.L62
	b	.L61
	b	.L60
	b	.L58
	b	.L64
	b	.L63
	b	.L62
	b	.L61
	b	.L60
	b	.L58
	b	.L64
	b	.L63
	b	.L62
	b	.L61
	b	.L60
	b	.L58
	b	.L64
	b	.L63
	b	.L62
	b	.L61
	b	.L60
	b	.L58
	b	.L64
	b	.L63
	b	.L62
	b	.L61
	b	.L60
	b	.L58
	b	.L64
	b	.L63
	b	.L62
	b	.L61
	b	.L60
	b	.L58
	.p2align 1
.L58:
	mov	r0, #13
	ldr	r2, .L66
	movw	r3, #17767
	movt	r3, 291
.LPIC32:
	add	r2, pc, r2
	movw	ip, #31153
	movt	ip, 40503
	mul	r1, r0, r1
	eor	r3, r3, r1
	ldr	r2, [r2]
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	add	r0, r3, r2
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #13
	mul	r0, ip, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L64:
	ldr	r2, .L66+4
	add	r1, r1, r1, lsl #1
	movw	r3, #17767
	movt	r3, 291
	eor	r3, r3, r1
.LPIC27:
	add	r2, pc, r2
	movw	r1, #31153
	movt	r1, 40503
	add	r3, r3, r3, lsl #5
	ldr	r2, [r2]
	eor	r3, r3, r3, lsr #7
	add	r0, r3, r2
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #3
	mul	r0, r1, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L63:
	ldr	r2, .L66+8
	add	r1, r1, r1, lsl #2
	movw	r3, #17767
	movt	r3, 291
	eor	r3, r3, r1
.LPIC28:
	add	r2, pc, r2
	movw	r1, #31153
	movt	r1, 40503
	add	r3, r3, r3, lsl #5
	ldr	r2, [r2]
	eor	r3, r3, r3, lsr #7
	add	r0, r3, r2
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #5
	mul	r0, r1, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L62:
	ldr	r2, .L66+12
	rsb	r1, r1, r1, lsl #3
	movw	r3, #17767
	movt	r3, 291
	eor	r3, r3, r1
.LPIC29:
	add	r2, pc, r2
	movw	r1, #31153
	movt	r1, 40503
	add	r3, r3, r3, lsl #5
	ldr	r2, [r2]
	eor	r3, r3, r3, lsr #7
	add	r0, r3, r2
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #7
	mul	r0, r1, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L61:
	ldr	r2, .L66+16
	add	r1, r1, r1, lsl #3
	movw	r3, #17767
	movt	r3, 291
	eor	r3, r3, r1
.LPIC30:
	add	r2, pc, r2
	movw	r1, #31153
	movt	r1, 40503
	add	r3, r3, r3, lsl #5
	ldr	r2, [r2]
	eor	r3, r3, r3, lsr #7
	add	r0, r3, r2
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #9
	mul	r0, r1, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L60:
	mov	r0, #11
	ldr	r2, .L66+20
	movw	r3, #17767
	movt	r3, 291
.LPIC31:
	add	r2, pc, r2
	movw	ip, #31153
	movt	ip, 40503
	mul	r1, r0, r1
	eor	r3, r3, r1
	ldr	r2, [r2]
	add	r3, r3, r3, lsl #5
	eor	r3, r3, r3, lsr #7
	add	r0, r3, r2
	add	r0, r0, r0, lsl #16
	eor	r0, r0, r0, lsr #11
	add	r0, r0, r0, lsl #3
	eor	r0, r0, #11
	mul	r0, ip, r0
	eor	r0, r0, r0, lsr #15
	bx	lr
.L65:
	mov	r0, #1
	bx	lr
.L67:
	.align	2
.L66:
	.word	.LANCHOR0-(.LPIC32+8)
	.word	.LANCHOR0-(.LPIC27+8)
	.word	.LANCHOR0-(.LPIC28+8)
	.word	.LANCHOR0-(.LPIC29+8)
	.word	.LANCHOR0-(.LPIC30+8)
	.word	.LANCHOR0-(.LPIC31+8)
	.size	large, .-large
	.section	.text.startup,"ax",%progbits
	.align	2
	.global	main
	.syntax unified
	.arm
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movw	r5, #52429
	movt	r5, 52428
	ldr	r2, .L84
	sub	sp, sp, #44
	ldr	r3, .L84+4
	add	lr, sp, #16
.LPIC34:
	add	r2, pc, r2
	ldr	r9, .L84+8
.LPIC35:
	add	r3, pc, r3
	movw	r10, #52428
	movt	r10, 52428
	mov	r8, #17
	add	fp, sp, #39
	mov	r4, r3
.LPIC36:
	add	r9, pc, r9
	str	r3, [r2]
	mvn	r6, #8
	str	lr, [sp, #12]
	b	.L75
.L70:
	add	r6, r6, #1
	cmp	r6, #260
	beq	.L74
.L83:
	ldr	r4, [r9]
.L75:
	mov	r1, r8
	mov	r0, r6
	bl	small(PLT)
	rsb	r8, r8, r8, lsl #5
	mov	r1, r0
	mov	r0, r6
	add	r1, r1, r8
	rsb	r7, r1, r1, lsl #5
	bl	medium(PLT)
	mov	r1, r0
	mov	r0, r6
	add	r1, r7, r1
	rsb	r7, r1, r1, lsl #5
	bl	large(PLT)
	cmp	r4, #0
	add	r7, r7, r0
	moveq	r0, #5
	beq	.L69
	mov	r0, r6
	blx	r4
.L69:
	add	r1, r7, r0
	mov	r0, r6
	rsb	r8, r1, r1, lsl #5
	bl	gaps(PLT)
	ands	r4, r6, #15
	add	r8, r8, r0
	bne	.L70
	mov	r3, r8
	mov	r0, fp
	mov	r2, #23
	mov	r1, #5
	mov	ip, #10
	stmib	sp, {r6, r8}
	strb	ip, [sp, #39]
.L73:
	adds	ip, r3, r4
	mov	r7, r3
	adc	ip, ip, #0
	mov	r6, r4
	sub	r2, r2, #1
	umull	lr, r8, r5, ip
	bic	lr, r8, #3
	add	lr, lr, r8, lsr #2
	sub	lr, ip, lr
	subs	r3, r3, lr
	sbc	ip, r4, #0
	mul	r4, r10, r3
	umull	r8, r3, r3, r5
	mla	r4, r5, ip, r4
	and	ip, r8, #1
	add	r4, r4, r3
	lsr	r8, r8, #1
	orr	r3, r8, r4, lsl #31
	umull	ip, r8, ip, r1
	lsr	r4, r4, #1
	adds	ip, ip, lr
	cmp	r7, #10
	add	ip, ip, #48
	sbcs	r6, r6, #0
	strb	ip, [r0, #-1]!
	bcs	.L73
	ldr	r3, [sp, #12]
	mov	r7, #4
	ldmib	sp, {r6, r8}
	add	r1, r3, r2
	mov	r0, #1
	rsb	r2, r2, #24
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	add	r6, r6, #1
	cmp	r6, #260
	bne	.L83
.L74:
	ldr	lr, [sp, #12]
	mov	r2, #10
	movw	ip, #52429
	movt	ip, 52428
	strb	r2, [sp, #39]
	movw	r7, #52428
	movt	r7, 52428
	mov	r3, #0
	mov	r6, fp
	mov	r2, #23
	mov	r5, #5
.L78:
	adds	r0, r8, r3
	mov	r9, r8
	adc	r0, r0, #0
	sub	r2, r2, #1
	umull	r1, r4, ip, r0
	bic	r1, r4, #3
	add	r1, r1, r4, lsr #2
	mov	r4, r3
	sub	r0, r0, r1
	subs	r1, r8, r0
	sbc	r10, r3, #0
	mul	r3, r7, r1
	mla	r3, ip, r10, r3
	umull	r8, r1, r1, ip
	add	r3, r3, r1
	and	r1, r8, #1
	lsr	r8, r8, #1
	orr	r8, r8, r3, lsl #31
	lsr	r3, r3, #1
	umull	r1, r10, r1, r5
	adds	r1, r1, r0
	cmp	r9, #10
	add	r1, r1, #48
	sbcs	r4, r4, #0
	strb	r1, [r6, #-1]!
	bcs	.L78
	add	r1, lr, r2
	mov	r7, #4
	mov	r0, #1
	rsb	r2, r2, #24
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.arm
	.syntax unified
	mov	r0, #0
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L85:
	.align	2
.L84:
	.word	.LANCHOR1-(.LPIC34+8)
	.word	twice-(.LPIC35+8)
	.word	.LANCHOR1-(.LPIC36+8)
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

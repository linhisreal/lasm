# exit: 0
	.arch armv6s-m
	.fpu softvfp
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 2
	.eabi_attribute 30, 2
	.eabi_attribute 34, 0
	.eabi_attribute 18, 4
	.file	"tables.c"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.code	16
	.thumb_func
	.type	twice, %function
twice:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L3
	lsls	r0, r0, #1
.LPIC0:
	add	r3, pc
	ldr	r3, [r3]
	@ sp needed
	adds	r0, r0, r3
	bx	lr
.L4:
	.align	2
.L3:
	.word	.LANCHOR0-(.LPIC0+4)
	.size	twice, .-twice
	.align	1
	.p2align 2,,3
	.global	small
	.syntax unified
	.code	16
	.thumb_func
	.type	small, %function
small:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{lr}
	cmp	r0, #7
	bls	.L17
	movs	r0, #1
	rsbs	r0, r0, #0
.L5:
	@ sp needed
	pop	{pc}
.L17:
	bl	__gnu_thumb1_case_uqi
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
.L9:
	ldr	r3, .L18
	lsls	r0, r1, #2
.LPIC7:
	add	r3, pc
	ldr	r3, [r3]
	adds	r0, r0, r1
	adds	r0, r0, #1
	adds	r0, r0, r3
	b	.L5
.L7:
	ldr	r3, .L18+4
	lsls	r0, r1, #2
.LPIC8:
	add	r3, pc
	ldr	r3, [r3]
	adds	r0, r0, r1
	adds	r0, r0, #9
	adds	r0, r0, r3
	b	.L5
.L15:
	ldr	r3, .L18+8
	lsls	r0, r1, #1
.LPIC1:
	add	r3, pc
	adds	r1, r0, r1
	ldr	r0, [r3]
	adds	r0, r1, r0
	b	.L5
.L14:
	ldr	r3, .L18+12
	lsls	r0, r1, #1
.LPIC2:
	add	r3, pc
	ldr	r3, [r3]
	adds	r0, r0, r1
	adds	r0, r0, #7
	adds	r0, r0, r3
	b	.L5
.L13:
	ldr	r3, .L18+16
	lsls	r0, r1, #1
.LPIC3:
	add	r3, pc
	ldr	r3, [r3]
	adds	r0, r0, r1
	adds	r0, r0, #1
	adds	r0, r0, r3
	b	.L5
.L12:
	ldr	r3, .L18+20
	lsls	r0, r1, #1
.LPIC4:
	add	r3, pc
	ldr	r3, [r3]
	adds	r0, r0, r1
	adds	r0, r0, #9
	adds	r0, r0, r3
	b	.L5
.L11:
	ldr	r3, .L18+24
	lsls	r0, r1, #2
.LPIC5:
	add	r3, pc
	adds	r1, r0, r1
	ldr	r0, [r3]
	adds	r0, r1, r0
	b	.L5
.L10:
	ldr	r3, .L18+28
	lsls	r0, r1, #2
.LPIC6:
	add	r3, pc
	ldr	r3, [r3]
	adds	r0, r0, r1
	adds	r0, r0, #7
	adds	r0, r0, r3
	b	.L5
.L19:
	.align	2
.L18:
	.word	.LANCHOR0-(.LPIC7+4)
	.word	.LANCHOR0-(.LPIC8+4)
	.word	.LANCHOR0-(.LPIC1+4)
	.word	.LANCHOR0-(.LPIC2+4)
	.word	.LANCHOR0-(.LPIC3+4)
	.word	.LANCHOR0-(.LPIC4+4)
	.word	.LANCHOR0-(.LPIC5+4)
	.word	.LANCHOR0-(.LPIC6+4)
	.size	small, .-small
	.align	1
	.p2align 2,,3
	.global	medium
	.syntax unified
	.code	16
	.thumb_func
	.type	medium, %function
medium:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{lr}
	cmp	r0, #15
	bhi	.L20
	bl	__gnu_thumb1_case_uhi
.L23:
	.2byte	(.L38-.L23)/2
	.2byte	(.L37-.L23)/2
	.2byte	(.L36-.L23)/2
	.2byte	(.L35-.L23)/2
	.2byte	(.L34-.L23)/2
	.2byte	(.L33-.L23)/2
	.2byte	(.L32-.L23)/2
	.2byte	(.L31-.L23)/2
	.2byte	(.L30-.L23)/2
	.2byte	(.L29-.L23)/2
	.2byte	(.L28-.L23)/2
	.2byte	(.L27-.L23)/2
	.2byte	(.L26-.L23)/2
	.2byte	(.L25-.L23)/2
	.2byte	(.L24-.L23)/2
	.2byte	(.L22-.L23)/2
	.p2align 1
.L24:
	lsls	r2, r1, #1
	adds	r2, r2, r1
	lsls	r3, r2, #3
	subs	r3, r3, r2
	ldr	r2, .L42
	adds	r3, r3, #1
	eors	r3, r2
	lsls	r2, r3, #5
	adds	r2, r2, r3
	lsrs	r3, r2, #7
	eors	r3, r2
	ldr	r2, .L42+4
.LPIC23:
	add	r2, pc
	ldr	r2, [r2]
	adds	r3, r3, r2
	lsls	r2, r3, #16
	adds	r2, r2, r3
	lsrs	r3, r2, #11
	eors	r3, r2
	lsls	r2, r3, #3
	adds	r2, r2, r3
	movs	r3, #22
.L40:
	eors	r2, r3
	lsls	r3, r2, #2
	adds	r3, r3, r2
	lsls	r3, r3, #5
	subs	r3, r3, r2
	lsls	r1, r3, #5
	adds	r3, r3, r1
	lsls	r3, r3, #2
	subs	r3, r3, r2
	lsls	r1, r3, #5
	subs	r1, r1, r3
	lsls	r3, r1, #8
	subs	r3, r3, r1
	lsls	r3, r3, #4
	adds	r3, r3, r2
	lsrs	r0, r3, #15
	eors	r0, r3
.L20:
	@ sp needed
	pop	{pc}
.L22:
	lsls	r2, r1, #1
	adds	r2, r2, r1
	lsls	r3, r2, #3
	subs	r3, r3, r2
	ldr	r2, .L42
	adds	r3, r3, #9
	eors	r3, r2
	lsls	r2, r3, #5
	adds	r2, r2, r3
	lsrs	r3, r2, #7
	eors	r3, r2
	ldr	r2, .L42+8
.LPIC24:
	add	r2, pc
	ldr	r2, [r2]
	adds	r3, r3, r2
	lsls	r2, r3, #16
	adds	r2, r2, r3
	lsrs	r3, r2, #11
	eors	r3, r2
	lsls	r2, r3, #3
	adds	r2, r2, r3
	movs	r3, #30
	b	.L40
.L38:
	ldr	r3, .L42
	lsls	r2, r1, #1
	adds	r2, r2, r1
	eors	r3, r2
	lsls	r2, r3, #5
	adds	r2, r2, r3
	lsrs	r3, r2, #7
	eors	r3, r2
	ldr	r2, .L42+12
.LPIC9:
	add	r2, pc
	ldr	r2, [r2]
	adds	r3, r3, r2
	lsls	r2, r3, #16
	adds	r2, r2, r3
	lsrs	r3, r2, #11
	eors	r3, r2
	lsls	r2, r3, #3
	adds	r2, r2, r3
	movs	r3, #3
	b	.L40
.L37:
	lsls	r3, r1, #1
	ldr	r2, .L42
	adds	r3, r3, r1
	adds	r3, r3, #7
	eors	r3, r2
	lsls	r2, r3, #5
	adds	r2, r2, r3
	lsrs	r3, r2, #7
	eors	r3, r2
	ldr	r2, .L42+16
.LPIC10:
	add	r2, pc
	ldr	r2, [r2]
	adds	r3, r3, r2
	lsls	r2, r3, #16
	adds	r2, r2, r3
	lsrs	r3, r2, #11
	eors	r3, r2
	lsls	r2, r3, #3
	adds	r2, r2, r3
	movs	r3, #10
	b	.L40
.L36:
	lsls	r3, r1, #1
	ldr	r2, .L42
	adds	r3, r3, r1
	adds	r3, r3, #1
	eors	r3, r2
	lsls	r2, r3, #5
	adds	r2, r2, r3
	lsrs	r3, r2, #7
	eors	r3, r2
	ldr	r2, .L42+20
.LPIC11:
	add	r2, pc
	ldr	r2, [r2]
	adds	r3, r3, r2
	lsls	r2, r3, #16
	adds	r2, r2, r3
	lsrs	r3, r2, #11
	eors	r3, r2
	lsls	r2, r3, #3
	adds	r2, r2, r3
	movs	r3, #4
	b	.L40
.L35:
	lsls	r3, r1, #1
	ldr	r2, .L42
	adds	r3, r3, r1
	adds	r3, r3, #9
	eors	r3, r2
	lsls	r2, r3, #5
	adds	r2, r2, r3
	lsrs	r3, r2, #7
	eors	r3, r2
	ldr	r2, .L42+24
.LPIC12:
	add	r2, pc
.L41:
	ldr	r2, [r2]
	adds	r3, r3, r2
	lsls	r2, r3, #16
	adds	r2, r2, r3
	lsrs	r3, r2, #11
	eors	r3, r2
	lsls	r2, r3, #3
	adds	r2, r2, r3
	movs	r3, #12
	b	.L40
.L34:
	ldr	r3, .L42
	lsls	r2, r1, #2
	adds	r2, r2, r1
	eors	r3, r2
	lsls	r2, r3, #5
	adds	r2, r2, r3
	lsrs	r3, r2, #7
	eors	r3, r2
	ldr	r2, .L42+28
.LPIC13:
	add	r2, pc
	ldr	r2, [r2]
	adds	r3, r3, r2
	lsls	r2, r3, #16
	adds	r2, r2, r3
	lsrs	r3, r2, #11
	eors	r3, r2
	lsls	r2, r3, #3
	adds	r2, r2, r3
	movs	r3, #5
	b	.L40
.L33:
	lsls	r3, r1, #2
	ldr	r2, .L42
	adds	r3, r3, r1
	adds	r3, r3, #7
	eors	r3, r2
	lsls	r2, r3, #5
	adds	r2, r2, r3
	lsrs	r3, r2, #7
	eors	r3, r2
	ldr	r2, .L42+32
.LPIC14:
	add	r2, pc
	b	.L41
.L32:
	lsls	r3, r1, #2
	ldr	r2, .L42
	adds	r3, r3, r1
	adds	r3, r3, #1
	eors	r3, r2
	lsls	r2, r3, #5
	adds	r2, r2, r3
	lsrs	r3, r2, #7
	eors	r3, r2
	ldr	r2, .L42+36
.LPIC15:
	add	r2, pc
	ldr	r2, [r2]
	adds	r3, r3, r2
	lsls	r2, r3, #16
	adds	r2, r2, r3
	lsrs	r3, r2, #11
	eors	r3, r2
	lsls	r2, r3, #3
	adds	r2, r2, r3
	movs	r3, #6
	b	.L40
.L31:
	lsls	r3, r1, #2
	ldr	r2, .L42
	adds	r3, r3, r1
	adds	r3, r3, #9
	eors	r3, r2
	lsls	r2, r3, #5
	adds	r2, r2, r3
	lsrs	r3, r2, #7
	eors	r3, r2
	ldr	r2, .L42+40
.LPIC16:
	add	r2, pc
	ldr	r2, [r2]
	adds	r3, r3, r2
	lsls	r2, r3, #16
	adds	r2, r2, r3
	lsrs	r3, r2, #11
	eors	r3, r2
	lsls	r2, r3, #3
	adds	r2, r2, r3
	movs	r3, #14
	b	.L40
.L30:
	lsls	r3, r1, #2
	adds	r3, r3, r1
	ldr	r2, .L42
	lsls	r3, r3, #1
	adds	r3, r3, r1
	eors	r3, r2
	lsls	r2, r3, #5
	adds	r2, r2, r3
	lsrs	r3, r2, #7
	eors	r3, r2
	ldr	r2, .L42+44
.LPIC17:
	add	r2, pc
	ldr	r2, [r2]
	adds	r3, r3, r2
	lsls	r2, r3, #16
	adds	r2, r2, r3
	lsrs	r3, r2, #11
	eors	r3, r2
	lsls	r2, r3, #3
	adds	r2, r2, r3
	movs	r3, #11
	b	.L40
.L29:
	lsls	r3, r1, #2
	adds	r3, r3, r1
	lsls	r3, r3, #1
	ldr	r2, .L42
	adds	r3, r3, r1
	adds	r3, r3, #7
	eors	r3, r2
	lsls	r2, r3, #5
	adds	r2, r2, r3
	lsrs	r3, r2, #7
	eors	r3, r2
	ldr	r2, .L42+48
.LPIC18:
	add	r2, pc
	ldr	r2, [r2]
	adds	r3, r3, r2
	lsls	r2, r3, #16
	adds	r2, r2, r3
	lsrs	r3, r2, #11
	eors	r3, r2
	lsls	r2, r3, #3
	adds	r2, r2, r3
	movs	r3, #18
	b	.L40
.L28:
	lsls	r3, r1, #2
	adds	r3, r3, r1
	lsls	r3, r3, #1
	ldr	r2, .L42
	adds	r3, r3, r1
	adds	r3, r3, #1
	eors	r3, r2
	lsls	r2, r3, #5
	adds	r2, r2, r3
	lsrs	r3, r2, #7
	eors	r3, r2
	ldr	r2, .L42+52
.LPIC19:
	add	r2, pc
	b	.L41
.L27:
	lsls	r3, r1, #2
	adds	r3, r3, r1
	lsls	r3, r3, #1
	ldr	r2, .L42
	adds	r3, r3, r1
	adds	r3, r3, #9
	eors	r3, r2
	lsls	r2, r3, #5
	adds	r2, r2, r3
	lsrs	r3, r2, #7
	eors	r3, r2
	ldr	r2, .L42+56
.LPIC20:
	add	r2, pc
	ldr	r2, [r2]
	adds	r3, r3, r2
	lsls	r2, r3, #16
	adds	r2, r2, r3
	lsrs	r3, r2, #11
	eors	r3, r2
	lsls	r2, r3, #3
	adds	r2, r2, r3
	movs	r3, #20
	b	.L40
.L26:
	lsls	r3, r1, #1
	adds	r3, r3, r1
	lsls	r2, r3, #3
	subs	r2, r2, r3
	ldr	r3, .L42
	eors	r3, r2
	lsls	r2, r3, #5
	adds	r2, r2, r3
	lsrs	r3, r2, #7
	eors	r3, r2
	ldr	r2, .L42+60
.LPIC21:
	add	r2, pc
	ldr	r2, [r2]
	adds	r3, r3, r2
	lsls	r2, r3, #16
	adds	r2, r2, r3
	lsrs	r3, r2, #11
	eors	r3, r2
	lsls	r2, r3, #3
	adds	r2, r2, r3
	movs	r3, #21
	b	.L40
.L25:
	lsls	r2, r1, #1
	adds	r2, r2, r1
	lsls	r3, r2, #3
	subs	r3, r3, r2
	ldr	r2, .L42
	adds	r3, r3, #7
	eors	r3, r2
	lsls	r2, r3, #5
	adds	r2, r2, r3
	lsrs	r3, r2, #7
	eors	r3, r2
	ldr	r2, .L42+64
.LPIC22:
	add	r2, pc
	ldr	r2, [r2]
	adds	r3, r3, r2
	lsls	r2, r3, #16
	adds	r2, r2, r3
	lsrs	r3, r2, #11
	eors	r3, r2
	lsls	r2, r3, #3
	adds	r2, r2, r3
	movs	r3, #28
	b	.L40
.L43:
	.align	2
.L42:
	.word	19088743
	.word	.LANCHOR0-(.LPIC23+4)
	.word	.LANCHOR0-(.LPIC24+4)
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
	.size	medium, .-medium
	.align	1
	.p2align 2,,3
	.global	gaps
	.syntax unified
	.code	16
	.thumb_func
	.type	gaps, %function
gaps:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, r0
	adds	r0, r0, #7
	push	{r4, lr}
	cmp	r0, #10
	bls	.L55
.L54:
	movs	r0, r1
	b	.L44
.L55:
	bl	__gnu_thumb1_case_sqi
.L47:
	.byte	(.L53-.L47)/2
	.byte	(.L54-.L47)/2
	.byte	(.L52-.L47)/2
	.byte	(.L51-.L47)/2
	.byte	(.L54-.L47)/2
	.byte	(.L50-.L47)/2
	.byte	(.L54-.L47)/2
	.byte	(.L49-.L47)/2
	.byte	(.L48-.L47)/2
	.byte	(.L54-.L47)/2
	.byte	(.L46-.L47)/2
	.p2align 1
.L53:
	adds	r1, r1, #3
.L52:
	lsls	r2, r1, #2
	adds	r1, r2, r1
.L51:
	movs	r0, #0
	ldr	r2, .L56
.LPIC25:
	add	r2, pc
	str	r0, [r2]
.L50:
	eors	r3, r1
	movs	r0, r3
.L44:
	@ sp needed
	pop	{r4, pc}
.L48:
	ldr	r3, .L56+4
.LPIC26:
	add	r3, pc
	ldr	r3, [r3]
	subs	r1, r1, r3
.L46:
	mvns	r0, r1
	b	.L44
.L49:
	movs	r0, #3
	bl	medium
	b	.L44
.L57:
	.align	2
.L56:
	.word	.LANCHOR1-(.LPIC25+4)
	.word	.LANCHOR0-(.LPIC26+4)
	.size	gaps, .-gaps
	.align	1
	.p2align 2,,3
	.global	large
	.syntax unified
	.code	16
	.thumb_func
	.type	large, %function
large:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, r0
	subs	r3, r3, #100
	movs	r0, #1
	push	{lr}
	cmp	r3, #143
	bhi	.L58
	movs	r0, r3
	bl	__gnu_thumb1_case_uqi
.L61:
	.byte	(.L66-.L61)/2
	.byte	(.L65-.L61)/2
	.byte	(.L64-.L61)/2
	.byte	(.L63-.L61)/2
	.byte	(.L62-.L61)/2
	.byte	(.L60-.L61)/2
	.byte	(.L66-.L61)/2
	.byte	(.L65-.L61)/2
	.byte	(.L64-.L61)/2
	.byte	(.L63-.L61)/2
	.byte	(.L62-.L61)/2
	.byte	(.L60-.L61)/2
	.byte	(.L66-.L61)/2
	.byte	(.L65-.L61)/2
	.byte	(.L64-.L61)/2
	.byte	(.L63-.L61)/2
	.byte	(.L62-.L61)/2
	.byte	(.L60-.L61)/2
	.byte	(.L66-.L61)/2
	.byte	(.L65-.L61)/2
	.byte	(.L64-.L61)/2
	.byte	(.L63-.L61)/2
	.byte	(.L62-.L61)/2
	.byte	(.L60-.L61)/2
	.byte	(.L66-.L61)/2
	.byte	(.L65-.L61)/2
	.byte	(.L64-.L61)/2
	.byte	(.L63-.L61)/2
	.byte	(.L62-.L61)/2
	.byte	(.L60-.L61)/2
	.byte	(.L66-.L61)/2
	.byte	(.L65-.L61)/2
	.byte	(.L64-.L61)/2
	.byte	(.L63-.L61)/2
	.byte	(.L62-.L61)/2
	.byte	(.L60-.L61)/2
	.byte	(.L66-.L61)/2
	.byte	(.L65-.L61)/2
	.byte	(.L64-.L61)/2
	.byte	(.L63-.L61)/2
	.byte	(.L62-.L61)/2
	.byte	(.L60-.L61)/2
	.byte	(.L66-.L61)/2
	.byte	(.L65-.L61)/2
	.byte	(.L64-.L61)/2
	.byte	(.L63-.L61)/2
	.byte	(.L62-.L61)/2
	.byte	(.L60-.L61)/2
	.byte	(.L66-.L61)/2
	.byte	(.L65-.L61)/2
	.byte	(.L64-.L61)/2
	.byte	(.L63-.L61)/2
	.byte	(.L62-.L61)/2
	.byte	(.L60-.L61)/2
	.byte	(.L66-.L61)/2
	.byte	(.L65-.L61)/2
	.byte	(.L64-.L61)/2
	.byte	(.L63-.L61)/2
	.byte	(.L62-.L61)/2
	.byte	(.L60-.L61)/2
	.byte	(.L66-.L61)/2
	.byte	(.L65-.L61)/2
	.byte	(.L64-.L61)/2
	.byte	(.L63-.L61)/2
	.byte	(.L62-.L61)/2
	.byte	(.L60-.L61)/2
	.byte	(.L66-.L61)/2
	.byte	(.L65-.L61)/2
	.byte	(.L64-.L61)/2
	.byte	(.L63-.L61)/2
	.byte	(.L62-.L61)/2
	.byte	(.L60-.L61)/2
	.byte	(.L66-.L61)/2
	.byte	(.L65-.L61)/2
	.byte	(.L64-.L61)/2
	.byte	(.L63-.L61)/2
	.byte	(.L62-.L61)/2
	.byte	(.L60-.L61)/2
	.byte	(.L66-.L61)/2
	.byte	(.L65-.L61)/2
	.byte	(.L64-.L61)/2
	.byte	(.L63-.L61)/2
	.byte	(.L62-.L61)/2
	.byte	(.L60-.L61)/2
	.byte	(.L66-.L61)/2
	.byte	(.L65-.L61)/2
	.byte	(.L64-.L61)/2
	.byte	(.L63-.L61)/2
	.byte	(.L62-.L61)/2
	.byte	(.L60-.L61)/2
	.byte	(.L66-.L61)/2
	.byte	(.L65-.L61)/2
	.byte	(.L64-.L61)/2
	.byte	(.L63-.L61)/2
	.byte	(.L62-.L61)/2
	.byte	(.L60-.L61)/2
	.byte	(.L66-.L61)/2
	.byte	(.L65-.L61)/2
	.byte	(.L64-.L61)/2
	.byte	(.L63-.L61)/2
	.byte	(.L62-.L61)/2
	.byte	(.L60-.L61)/2
	.byte	(.L66-.L61)/2
	.byte	(.L65-.L61)/2
	.byte	(.L64-.L61)/2
	.byte	(.L63-.L61)/2
	.byte	(.L62-.L61)/2
	.byte	(.L60-.L61)/2
	.byte	(.L66-.L61)/2
	.byte	(.L65-.L61)/2
	.byte	(.L64-.L61)/2
	.byte	(.L63-.L61)/2
	.byte	(.L62-.L61)/2
	.byte	(.L60-.L61)/2
	.byte	(.L66-.L61)/2
	.byte	(.L65-.L61)/2
	.byte	(.L64-.L61)/2
	.byte	(.L63-.L61)/2
	.byte	(.L62-.L61)/2
	.byte	(.L60-.L61)/2
	.byte	(.L66-.L61)/2
	.byte	(.L65-.L61)/2
	.byte	(.L64-.L61)/2
	.byte	(.L63-.L61)/2
	.byte	(.L62-.L61)/2
	.byte	(.L60-.L61)/2
	.byte	(.L66-.L61)/2
	.byte	(.L65-.L61)/2
	.byte	(.L64-.L61)/2
	.byte	(.L63-.L61)/2
	.byte	(.L62-.L61)/2
	.byte	(.L60-.L61)/2
	.byte	(.L66-.L61)/2
	.byte	(.L65-.L61)/2
	.byte	(.L64-.L61)/2
	.byte	(.L63-.L61)/2
	.byte	(.L62-.L61)/2
	.byte	(.L60-.L61)/2
	.byte	(.L66-.L61)/2
	.byte	(.L65-.L61)/2
	.byte	(.L64-.L61)/2
	.byte	(.L63-.L61)/2
	.byte	(.L62-.L61)/2
	.byte	(.L60-.L61)/2
	.p2align 1
.L62:
	lsls	r3, r1, #2
	adds	r3, r3, r1
	ldr	r2, .L69
	lsls	r3, r3, #1
	adds	r3, r3, r1
	eors	r3, r2
	lsls	r2, r3, #5
	adds	r2, r2, r3
	lsrs	r3, r2, #7
	eors	r3, r2
	ldr	r2, .L69+4
.LPIC31:
	add	r2, pc
	ldr	r2, [r2]
	adds	r3, r3, r2
	lsls	r2, r3, #16
	adds	r2, r2, r3
	lsrs	r3, r2, #11
	eors	r3, r2
	lsls	r2, r3, #3
	adds	r2, r2, r3
	movs	r3, #11
.L68:
	eors	r2, r3
	lsls	r3, r2, #2
	adds	r3, r3, r2
	lsls	r3, r3, #5
	subs	r3, r3, r2
	lsls	r1, r3, #5
	adds	r3, r3, r1
	lsls	r3, r3, #2
	subs	r3, r3, r2
	lsls	r1, r3, #5
	subs	r1, r1, r3
	lsls	r3, r1, #8
	subs	r3, r3, r1
	lsls	r3, r3, #4
	adds	r3, r3, r2
	lsrs	r0, r3, #15
	eors	r0, r3
.L58:
	@ sp needed
	pop	{pc}
.L60:
	lsls	r3, r1, #1
	adds	r3, r3, r1
	ldr	r2, .L69
	lsls	r3, r3, #2
	adds	r3, r3, r1
	eors	r3, r2
	lsls	r2, r3, #5
	adds	r2, r2, r3
	lsrs	r3, r2, #7
	eors	r3, r2
	ldr	r2, .L69+8
.LPIC32:
	add	r2, pc
	ldr	r2, [r2]
	adds	r3, r3, r2
	lsls	r2, r3, #16
	adds	r2, r2, r3
	lsrs	r3, r2, #11
	eors	r3, r2
	lsls	r2, r3, #3
	adds	r2, r2, r3
	movs	r3, #13
	b	.L68
.L66:
	ldr	r3, .L69
	lsls	r2, r1, #1
	adds	r2, r2, r1
	eors	r3, r2
	lsls	r2, r3, #5
	adds	r2, r2, r3
	lsrs	r3, r2, #7
	eors	r3, r2
	ldr	r2, .L69+12
.LPIC27:
	add	r2, pc
	ldr	r2, [r2]
	adds	r3, r3, r2
	lsls	r2, r3, #16
	adds	r2, r2, r3
	lsrs	r3, r2, #11
	eors	r3, r2
	lsls	r2, r3, #3
	adds	r2, r2, r3
	movs	r3, #3
	b	.L68
.L65:
	ldr	r3, .L69
	lsls	r2, r1, #2
	adds	r2, r2, r1
	eors	r3, r2
	lsls	r2, r3, #5
	adds	r2, r2, r3
	lsrs	r3, r2, #7
	eors	r3, r2
	ldr	r2, .L69+16
.LPIC28:
	add	r2, pc
	ldr	r2, [r2]
	adds	r3, r3, r2
	lsls	r2, r3, #16
	adds	r2, r2, r3
	lsrs	r3, r2, #11
	eors	r3, r2
	lsls	r2, r3, #3
	adds	r2, r2, r3
	movs	r3, #5
	b	.L68
.L64:
	ldr	r3, .L69
	lsls	r2, r1, #3
	subs	r2, r2, r1
	eors	r3, r2
	lsls	r2, r3, #5
	adds	r2, r2, r3
	lsrs	r3, r2, #7
	eors	r3, r2
	ldr	r2, .L69+20
.LPIC29:
	add	r2, pc
	ldr	r2, [r2]
	adds	r3, r3, r2
	lsls	r2, r3, #16
	adds	r2, r2, r3
	lsrs	r3, r2, #11
	eors	r3, r2
	lsls	r2, r3, #3
	adds	r2, r2, r3
	movs	r3, #7
	b	.L68
.L63:
	ldr	r3, .L69
	lsls	r2, r1, #3
	adds	r2, r2, r1
	eors	r3, r2
	lsls	r2, r3, #5
	adds	r2, r2, r3
	lsrs	r3, r2, #7
	eors	r3, r2
	ldr	r2, .L69+24
.LPIC30:
	add	r2, pc
	ldr	r2, [r2]
	adds	r3, r3, r2
	lsls	r2, r3, #16
	adds	r2, r2, r3
	lsrs	r3, r2, #11
	eors	r3, r2
	lsls	r2, r3, #3
	adds	r2, r2, r3
	movs	r3, #9
	b	.L68
.L70:
	.align	2
.L69:
	.word	19088743
	.word	.LANCHOR0-(.LPIC31+4)
	.word	.LANCHOR0-(.LPIC32+4)
	.word	.LANCHOR0-(.LPIC27+4)
	.word	.LANCHOR0-(.LPIC28+4)
	.word	.LANCHOR0-(.LPIC29+4)
	.word	.LANCHOR0-(.LPIC30+4)
	.size	large, .-large
	.global	__aeabi_uldivmod
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.code	16
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	lr, fp
	mov	r7, r10
	mov	r5, r8
	mov	r6, r9
	push	{r5, r6, r7, lr}
	ldr	r4, .L86
	ldr	r3, .L86+4
.LPIC35:
	add	r4, pc
.LPIC34:
	add	r3, pc
	sub	sp, sp, #36
	str	r4, [r3]
	movs	r3, #9
	rsbs	r3, r3, #0
	mov	r8, r3
	adds	r3, r3, #26
	mov	fp, r3
	add	r2, sp, #8
	add	r3, sp, #8
	mov	ip, r2
	str	r3, [sp]
	movs	r3, #22
	add	r3, r3, ip
	str	r3, [sp, #4]
	movs	r3, #15
	mov	r10, r3
	b	.L77
.L73:
	movs	r3, #1
	mov	ip, r3
	adds	r3, r3, #4
	add	r8, r8, ip
	adds	r3, r3, #255
	cmp	r8, r3
	beq	.L76
.L85:
	ldr	r3, .L86+8
.LPIC36:
	add	r3, pc
	ldr	r4, [r3]
.L77:
	mov	r3, fp
	mov	r1, fp
	lsls	r5, r3, #5
	mov	r0, r8
	subs	r5, r5, r3
	bl	small
	adds	r1, r0, r5
	lsls	r5, r1, #5
	mov	r0, r8
	subs	r5, r5, r1
	bl	medium
	adds	r1, r5, r0
	lsls	r5, r1, #5
	mov	r0, r8
	subs	r5, r5, r1
	bl	large
	adds	r5, r5, r0
	cmp	r4, #0
	beq	.L80
	mov	r0, r8
	blx	r4
.L72:
	adds	r1, r5, r0
	lsls	r4, r1, #5
	subs	r4, r4, r1
	mov	r0, r8
	bl	gaps
	mov	fp, r4
	mov	r3, r10
	mov	r2, r8
	add	fp, fp, r0
	tst	r3, r2
	bne	.L73
	movs	r3, #10
	ldr	r2, [sp]
	mov	r6, fp
	strb	r3, [r2, #23]
	adds	r3, r3, #13
	movs	r5, #0
	mov	r9, r3
	ldr	r4, [sp, #4]
.L83:
	movs	r0, r6
	movs	r1, r5
	movs	r2, #10
	movs	r3, #0
	bl	__aeabi_uldivmod
	movs	r3, #1
	rsbs	r3, r3, #0
	mov	ip, r3
	adds	r2, r2, #48
	strb	r2, [r4]
	movs	r3, r5
	movs	r2, r6
	movs	r5, r1
	movs	r6, r0
	add	r9, r9, ip
	add	r4, r4, ip
	cmp	r3, #0
	bne	.L83
	cmp	r2, #9
	bhi	.L83
	mov	r3, r9
	movs	r2, #24
	ldr	r1, [sp]
	movs	r7, #4
	movs	r0, #1
	subs	r2, r2, r3
	add	r1, r1, r9
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.thumb
	.syntax unified
	movs	r3, #1
	mov	ip, r3
	adds	r3, r3, #4
	add	r8, r8, ip
	adds	r3, r3, #255
	cmp	r8, r3
	bne	.L85
.L76:
	movs	r3, #10
	ldr	r2, [sp]
	mov	r6, fp
	strb	r3, [r2, #23]
	adds	r3, r3, #13
	movs	r5, #0
	mov	r8, r3
	ldr	r4, [sp, #4]
.L84:
	movs	r0, r6
	movs	r1, r5
	movs	r2, #10
	movs	r3, #0
	bl	__aeabi_uldivmod
	movs	r3, #1
	rsbs	r3, r3, #0
	mov	ip, r3
	adds	r2, r2, #48
	strb	r2, [r4]
	movs	r3, r5
	movs	r2, r6
	movs	r5, r1
	movs	r6, r0
	add	r8, r8, ip
	add	r4, r4, ip
	cmp	r3, #0
	bne	.L84
	cmp	r2, #9
	bhi	.L84
	mov	r3, r8
	movs	r2, #24
	ldr	r1, [sp]
	subs	r2, r2, r3
	add	r1, r1, r8
	movs	r7, #4
	movs	r0, #1
	.syntax divided
@ 7 "sys.h" 1
	svc #0
@ 0 "" 2
	.thumb
	.syntax unified
	movs	r0, #0
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7}
	mov	fp, r7
	mov	r10, r6
	mov	r9, r5
	mov	r8, r4
	pop	{r4, r5, r6, r7, pc}
.L80:
	movs	r0, #5
	b	.L72
.L87:
	.align	2
.L86:
	.word	twice-(.LPIC35+4)
	.word	.LANCHOR1-(.LPIC34+4)
	.word	.LANCHOR1-(.LPIC36+4)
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

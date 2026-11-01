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
	.file	"locale.c"
	.text
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"%x %x %x %x %d\012\000"
	.align	2
.LC1:
	.ascii	"upper\000"
	.align	2
.LC2:
	.ascii	"punct\000"
	.align	2
.LC3:
	.ascii	"none\000"
	.align	2
.LC4:
	.ascii	"%d %llx\012\000"
	.section	.rodata.str4.4,"aMS",%progbits,4
	.align	2
.LC5:
	.ascii	"\351\000\000\000t\000\000\000\351\000\000\000\000\000"
	.ascii	"\000\000"
	.align	2
.LC6:
	.ascii	"\311\000\000\000T\000\000\000\311\000\000\000\000\000"
	.ascii	"\000\000"
	.section	.rodata.str1.4
	.align	2
.LC7:
	.ascii	"%d\000"
	.section	.rodata.str4.4
	.align	2
.LC8:
	.ascii	"a\000\000\000-N\000\000e\000\000\000\001\003\000\000"
	.ascii	"\000\000\000\000"
	.section	.rodata.str1.4
	.align	2
.LC9:
	.ascii	" %d\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	classes, %function
classes:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r7, .L12
	ldr	r8, .L12+4
	sub	sp, sp, #8
.LPIC0:
	add	r7, pc
	subs	r6, r7, #4
.LPIC2:
	add	r8, pc
	adds	r7, r7, #196
.L2:
	ldr	r5, [r6, #4]!
	mov	r0, r5
	bl	iswalpha(PLT)
	mov	r9, r0
	mov	r0, r5
	bl	iswupper(PLT)
	mov	r4, r0
	mov	r0, r5
	bl	iswlower(PLT)
	subs	r4, r4, #0
	it	ne
	movne	r4, #1
	subs	r3, r0, #0
	it	ne
	movne	r3, #1
	mov	r0, r5
	lsls	r4, r4, #1
	orr	r4, r4, r3, lsl #2
	bl	iswalnum(PLT)
	mov	r3, r0
	cmp	r9, #0
	it	ne
	orrne	r4, r4, #1
	subs	r3, r3, #0
	mov	r0, r5
	it	ne
	movne	r3, #1
	orr	r4, r4, r3, lsl #3
	bl	iswdigit(PLT)
	mov	r3, r0
	mov	r0, r5
	subs	r3, r3, #0
	it	ne
	movne	r3, #1
	orr	r4, r4, r3, lsl #4
	bl	iswspace(PLT)
	mov	r3, r0
	mov	r0, r5
	subs	r3, r3, #0
	it	ne
	movne	r3, #1
	orr	r4, r4, r3, lsl #5
	bl	iswblank(PLT)
	mov	r3, r0
	mov	r0, r5
	subs	r3, r3, #0
	it	ne
	movne	r3, #1
	orr	r4, r4, r3, lsl #6
	bl	iswcntrl(PLT)
	mov	r3, r0
	mov	r0, r5
	subs	r3, r3, #0
	it	ne
	movne	r3, #1
	orr	r4, r4, r3, lsl #7
	bl	iswgraph(PLT)
	mov	r3, r0
	mov	r0, r5
	subs	r3, r3, #0
	it	ne
	movne	r3, #1
	orr	r4, r4, r3, lsl #8
	bl	iswprint(PLT)
	mov	r3, r0
	mov	r0, r5
	subs	r3, r3, #0
	it	ne
	movne	r3, #1
	orr	r4, r4, r3, lsl #9
	bl	iswpunct(PLT)
	mov	r3, r0
	mov	r0, r5
	subs	r3, r3, #0
	it	ne
	movne	r3, #1
	orr	r4, r4, r3, lsl #10
	bl	iswxdigit(PLT)
	mov	r3, r0
	mov	r0, r5
	subs	r3, r3, #0
	it	ne
	movne	r3, #1
	orr	r4, r4, r3, lsl #11
	bl	towupper(PLT)
	mov	r10, r0
	mov	r0, r5
	bl	towlower(PLT)
	mov	r9, r0
	mov	r0, r5
	bl	wcwidth(PLT)
	mov	r3, r10
	mov	ip, r0
	mov	r2, r4
	mov	r1, r5
	mov	r0, r8
	strd	r9, ip, [sp]
	bl	printf(PLT)
	cmp	r7, r6
	bne	.L2
	ldr	r8, .L12+8
	movs	r6, #0
	ldr	r7, .L12+12
	mov	r4, r6
.LPIC3:
	add	r8, pc
	mov	r9, r6
.LPIC4:
	add	r7, pc
.L4:
	lsl	r3, r9, #5
	lsls	r5, r4, #5
	orr	r3, r3, r4, lsr #27
	subs	r5, r5, r4
	mov	r0, r8
	sbc	r9, r3, r9
	bl	wctype(PLT)
	mov	r1, r0
	mov	r0, r6
	bl	iswctype(PLT)
	mov	r3, r0
	mov	r0, r7
	cbz	r3, .L3
	adds	r5, r5, #3
	adc	r9, r9, #0
.L3:
	bl	wctype(PLT)
	mov	r1, r0
	mov	r0, r6
	bl	iswctype(PLT)
	mov	r4, r0
	mov	r0, r6
	adds	r6, r6, #1
	bl	towupper(PLT)
	subs	r4, r4, #0
	it	ne
	movne	r4, #1
	adds	r0, r0, r5
	adc	r9, r9, #0
	adds	r4, r4, r0
	adc	r9, r9, #0
	cmp	r6, #592
	bne	.L4
	ldr	r0, .L12+16
.LPIC5:
	add	r0, pc
	bl	wctype(PLT)
	mov	r1, r0
	movs	r0, #97
	bl	iswctype(PLT)
	mov	r1, r0
	ldr	r0, .L12+20
	mov	r2, r4
	mov	r3, r9
.LPIC6:
	add	r0, pc
	bl	printf(PLT)
	ldr	r1, .L12+24
	ldr	r0, .L12+28
.LPIC7:
	add	r1, pc
.LPIC8:
	add	r0, pc
	bl	wcscasecmp(PLT)
	clz	r1, r0
	ldr	r0, .L12+32
	lsrs	r1, r1, #5
.LPIC9:
	add	r0, pc
	bl	printf(PLT)
	ldr	r0, .L12+36
	movs	r1, #9
.LPIC10:
	add	r0, pc
	bl	wcswidth(PLT)
	mov	r1, r0
	ldr	r0, .L12+40
.LPIC11:
	add	r0, pc
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	printf(PLT)
.L13:
	.align	2
.L12:
	.word	.LANCHOR0-(.LPIC0+4)
	.word	.LC0-(.LPIC2+4)
	.word	.LC1-(.LPIC3+4)
	.word	.LC2-(.LPIC4+4)
	.word	.LC3-(.LPIC5+4)
	.word	.LC4-(.LPIC6+4)
	.word	.LC5-(.LPIC7+4)
	.word	.LC6-(.LPIC8+4)
	.word	.LC7-(.LPIC9+4)
	.word	.LC8-(.LPIC10+4)
	.word	.LC9-(.LPIC11+4)
	.size	classes, .-classes
	.section	.rodata.str1.4
	.align	2
.LC10:
	.ascii	"set\000"
	.align	2
.LC11:
	.ascii	"not\000"
	.align	2
.LC12:
	.ascii	"one\000"
	.align	2
.LC13:
	.ascii	"LASM_A\000"
	.align	2
.LC14:
	.ascii	" %s\000"
	.align	2
.LC15:
	.ascii	"two\000"
	.align	2
.LC16:
	.ascii	" %d\000"
	.align	2
.LC17:
	.ascii	"three\000"
	.align	2
.LC18:
	.ascii	" %s\012\000"
	.align	2
.LC19:
	.ascii	"\000"
	.align	2
.LC20:
	.ascii	"a=b\000"
	.align	2
.LC21:
	.ascii	"LASM\000"
	.align	2
.LC22:
	.ascii	"OWN\000"
	.align	2
.LC23:
	.ascii	"%s\000"
	.align	2
.LC24:
	.ascii	"xx_XX\000"
	.align	2
.LC25:
	.ascii	"C.UTF-8\000"
	.align	2
.LC26:
	.ascii	"C.utf8\000"
	.align	2
.LC27:
	.ascii	"C\000"
	.align	2
.LC28:
	.ascii	"LC_ALL\000"
	.align	2
.LC29:
	.ascii	"LANG\000"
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
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	movs	r2, #0
	ldr	r4, .L18
	ldr	r1, .L18+4
	ldr	r7, .L18+8
.LPIC15:
	add	r4, pc
.LPIC14:
	add	r1, pc
	mov	r0, r4
.LPIC16:
	add	r7, pc
	ldr	r6, .L18+12
	bl	setenv(PLT)
	mov	r1, r0
	mov	r0, r7
.LPIC18:
	add	r6, pc
	bl	printf(PLT)
	mov	r0, r4
	bl	getenv(PLT)
	mov	r1, r0
	mov	r0, r6
	ldr	r5, .L18+16
	bl	printf(PLT)
	ldr	r1, .L18+20
	movs	r2, #0
.LPIC21:
	add	r5, pc
.LPIC19:
	add	r1, pc
	mov	r0, r4
	bl	setenv(PLT)
	mov	r1, r0
	mov	r0, r5
	ldr	r8, .L18+24
	bl	printf(PLT)
	mov	r0, r4
	bl	getenv(PLT)
	mov	r1, r0
	mov	r0, r6
.LPIC28:
	add	r8, pc
	bl	printf(PLT)
	ldr	r1, .L18+28
	movs	r2, #1
	mov	r0, r4
.LPIC24:
	add	r1, pc
	ldr	r9, .L18+32
	bl	setenv(PLT)
	mov	r1, r0
	mov	r0, r5
.LPIC34:
	add	r9, pc
	bl	printf(PLT)
	mov	r0, r4
	bl	getenv(PLT)
	mov	r1, r0
	mov	r0, r8
	bl	printf(PLT)
	ldr	r1, .L18+36
	ldr	r0, .L18+40
	movs	r2, #1
.LPIC29:
	add	r1, pc
.LPIC30:
	add	r0, pc
	bl	setenv(PLT)
	mov	r1, r0
	mov	r0, r7
	ldr	r7, .L18+44
	bl	printf(PLT)
	ldr	r0, .L18+48
.LPIC36:
	add	r7, pc
.LPIC32:
	add	r0, pc
	bl	getenv(PLT)
	clz	r1, r0
	mov	r0, r5
	lsrs	r1, r1, #5
	bl	printf(PLT)
	mov	r0, r9
	bl	putenv(PLT)
	mov	r0, r7
	movs	r3, #70
	strb	r3, [r9, #4]
	bl	getenv(PLT)
	mov	r1, r0
	mov	r0, r6
	bl	printf(PLT)
	mov	r0, r4
	bl	unsetenv(PLT)
	mov	r1, r0
	mov	r0, r5
	bl	printf(PLT)
	mov	r0, r4
	bl	getenv(PLT)
	clz	r1, r0
	mov	r0, r5
	ldr	r4, .L18+52
	lsrs	r1, r1, #5
	bl	printf(PLT)
	mov	r0, r7
	bl	getenv(PLT)
	mov	r1, r0
	mov	r0, r8
.LPIC44:
	add	r4, pc
	bl	printf(PLT)
	movs	r1, #0
	movs	r0, #6
	bl	setlocale(PLT)
	mov	r1, r0
	mov	r0, r4
	bl	printf(PLT)
	ldr	r1, .L18+56
	movs	r0, #6
.LPIC45:
	add	r1, pc
	bl	setlocale(PLT)
	clz	r1, r0
	ldr	r0, .L18+60
	lsrs	r1, r1, #5
.LPIC46:
	add	r0, pc
	bl	printf(PLT)
	bl	classes(PLT)
	ldr	r1, .L18+64
	movs	r0, #0
.LPIC47:
	add	r1, pc
	bl	setlocale(PLT)
	mov	r1, r0
	mov	r0, r4
	bl	printf(PLT)
	movs	r1, #0
	movs	r0, #6
	bl	setlocale(PLT)
	mov	r1, r0
	mov	r0, r8
	bl	printf(PLT)
	bl	classes(PLT)
	ldr	r1, .L18+68
	movs	r0, #6
.LPIC50:
	add	r1, pc
	bl	setlocale(PLT)
	cmp	r0, #0
	beq	.L16
	ldr	r1, .L18+72
.LPIC12:
	add	r1, pc
.L15:
	ldr	r6, .L18+76
	ldr	r7, .L18+80
.LPIC51:
	add	r6, pc
	ldr	r4, .L18+84
.LPIC52:
	add	r7, pc
	mov	r0, r6
	bl	printf(PLT)
.LPIC53:
	add	r4, pc
	mov	r1, r7
	movs	r0, #1
	bl	setlocale(PLT)
	ldr	r5, .L18+88
	mov	r1, r0
	mov	r0, r4
	bl	printf(PLT)
	mov	r1, r7
	ldr	r7, .L18+92
.LPIC55:
	add	r5, pc
	movs	r2, #1
	mov	r0, r5
.LPIC56:
	add	r7, pc
	bl	setenv(PLT)
	mov	r1, r7
	movs	r0, #6
	bl	setlocale(PLT)
	mov	r1, r0
	mov	r0, r6
	bl	printf(PLT)
	mov	r0, r5
	bl	unsetenv(PLT)
	ldr	r1, .L18+96
	ldr	r0, .L18+100
	movs	r2, #1
.LPIC59:
	add	r1, pc
.LPIC60:
	add	r0, pc
	bl	setenv(PLT)
	mov	r1, r7
	movs	r0, #6
	bl	setlocale(PLT)
	mov	r1, r0
	mov	r0, r4
	bl	printf(PLT)
	movs	r0, #0
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L16:
	ldr	r1, .L18+104
.LPIC13:
	add	r1, pc
	b	.L15
.L19:
	.align	2
.L18:
	.word	.LC13-(.LPIC15+4)
	.word	.LC12-(.LPIC14+4)
	.word	.LC7-(.LPIC16+4)
	.word	.LC14-(.LPIC18+4)
	.word	.LC16-(.LPIC21+4)
	.word	.LC15-(.LPIC19+4)
	.word	.LC18-(.LPIC28+4)
	.word	.LC17-(.LPIC24+4)
	.word	.LANCHOR1-(.LPIC34+4)
	.word	.LC19-(.LPIC29+4)
	.word	.LC20-(.LPIC30+4)
	.word	.LC22-(.LPIC36+4)
	.word	.LC21-(.LPIC32+4)
	.word	.LC23-(.LPIC44+4)
	.word	.LC24-(.LPIC45+4)
	.word	.LC9-(.LPIC46+4)
	.word	.LC25-(.LPIC47+4)
	.word	.LC26-(.LPIC50+4)
	.word	.LC10-(.LPIC12+4)
	.word	.LC23-(.LPIC51+4)
	.word	.LC27-(.LPIC52+4)
	.word	.LC18-(.LPIC53+4)
	.word	.LC28-(.LPIC55+4)
	.word	.LC19-(.LPIC56+4)
	.word	.LC25-(.LPIC59+4)
	.word	.LC29-(.LPIC60+4)
	.word	.LC11-(.LPIC13+4)
	.size	main, .-main
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	picked, %object
	.size	picked, 200
picked:
	.word	0
	.word	9
	.word	32
	.word	48
	.word	65
	.word	122
	.word	126
	.word	127
	.word	133
	.word	160
	.word	170
	.word	201
	.word	223
	.word	233
	.word	255
	.word	304
	.word	305
	.word	376
	.word	452
	.word	453
	.word	454
	.word	768
	.word	913
	.word	962
	.word	969
	.word	1046
	.word	1078
	.word	1488
	.word	1632
	.word	4256
	.word	7838
	.word	8199
	.word	8201
	.word	8232
	.word	8364
	.word	8544
	.word	11264
	.word	12288
	.word	20013
	.word	42570
	.word	44032
	.word	57344
	.word	65534
	.word	66560
	.word	66600
	.word	119808
	.word	125251
	.word	128512
	.word	131072
	.word	1114112
	.data
	.align	2
	.set	.LANCHOR1,. + 0
	.type	own.0, %object
	.size	own.0, 10
own.0:
	.ascii	"OWN=first\000"
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

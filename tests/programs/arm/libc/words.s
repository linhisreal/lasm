# exit: 4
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
	.file	"words.c"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	by_number, %function
by_number:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	ldr	r3, [r1]
	subs	r0, r0, r3
	bx	lr
	.size	by_number, .-by_number
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	by_way, %function
by_way:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0]
	ldr	r1, [r1]
	ldr	r0, [r2]
	subs	r3, r3, r1
	mul	r0, r3, r0
	bx	lr
	.size	by_way, .-by_way
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"never\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	never, %function
never:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L5
.LPIC0:
	add	r0, pc
	b	printf(PLT)
.L6:
	.align	2
.L5:
	.word	.LC0-(.LPIC0+4)
	.size	never, .-never
	.section	.rodata.str1.4
	.align	2
.LC1:
	.ascii	"quick\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	bye, %function
bye:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r0, .L9
	push	{r3, lr}
.LPIC1:
	add	r0, pc
	bl	printf(PLT)
	movs	r0, #0
	pop	{r3, lr}
	b	fflush(PLT)
.L10:
	.align	2
.L9:
	.word	.LC1-(.LPIC1+4)
	.size	bye, .-bye
	.global	__aeabi_uidivmod
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	word, %function
word:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r4, r0
	ldr	r5, .L17
	movw	r9, #20077
	movt	r9, 16838
.LPIC2:
	add	r5, pc
	movw	r10, #12345
	mov	r7, r1
	adds	r1, r2, #1
	ldr	r0, [r5]
	mla	r0, r9, r0, r10
	str	r0, [r5]
	ubfx	r0, r0, #16, #15
	bl	__aeabi_uidivmod(PLT)
	mov	r0, r7
	mov	r6, r1
	bl	strlen(PLT)
	cbz	r6, .L14
	ldr	r5, [r5]
	mov	r8, r0
	add	r6, r6, r4
.L13:
	mla	r5, r9, r5, r10
	mov	r1, r8
	ubfx	r0, r5, #16, #15
	bl	__aeabi_uidivmod(PLT)
	ldrb	r3, [r7, r1]	@ zero_extendqisi2
	strb	r3, [r4], #1
	cmp	r4, r6
	bne	.L13
	ldr	r3, .L17+4
.LPIC5:
	add	r3, pc
	str	r5, [r3]
	movs	r3, #0
	strb	r3, [r6]
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L14:
	mov	r6, r4
	movs	r3, #0
	strb	r3, [r6]
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L18:
	.align	2
.L17:
	.word	.LANCHOR0-(.LPIC2+4)
	.word	.LANCHOR0-(.LPIC5+4)
	.size	word, .-word
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	visit, %function
visit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bic	r1, r1, #2
	cmp	r1, #1
	bne	.L22
	ldr	r3, .L25
	ldr	r2, [r0]
.LPIC6:
	add	r3, pc
	ldr	ip, .L25+4
	push	{r4}
.LPIC10:
	add	ip, pc
	ldr	r4, [r3, #8]
	ldr	r0, [r2]
	ldr	r2, [r3, #4]
	str	r0, [r3, #8]
	cmp	r0, r4
	ite	le
	movle	r1, #0
	andgt	r1, r2, #1
	ldr	r2, [ip]
	ldr	r4, [sp], #4
	adds	r2, r2, #1
	str	r1, [r3, #4]
	str	r2, [ip]
	bx	lr
.L22:
	bx	lr
.L26:
	.align	2
.L25:
	.word	.LANCHOR0-(.LPIC6+4)
	.word	.LANCHOR1-(.LPIC10+4)
	.size	visit, .-visit
	.section	.rodata.str1.4
	.align	2
.LC2:
	.ascii	"ab*?@(|)+!\000"
	.align	2
.LC3:
	.ascii	"ab/.*?[]!-\\\000"
	.align	2
.LC4:
	.ascii	"WORLD\000"
	.align	2
.LC5:
	.ascii	"Hello World\000"
	.align	2
.LC6:
	.ascii	"x\000"
	.align	2
.LC7:
	.ascii	"abc\000"
	.align	2
.LC8:
	.ascii	"\000"
	.align	2
.LC9:
	.ascii	"q\000"
	.align	2
.LC10:
	.ascii	"%s|%d|%s\012\000"
	.align	2
.LC11:
	.ascii	"aAbB1\000"
	.align	2
.LC12:
	.ascii	"%u\012\000"
	.align	2
.LC13:
	.ascii	"0012a.\000"
	.align	2
.LC14:
	.ascii	"ab/.Aab\000"
	.align	2
.LC15:
	.ascii	"file.c\000"
	.align	2
.LC16:
	.ascii	"*.[ch]\000"
	.align	2
.LC17:
	.ascii	"Abc\000"
	.align	2
.LC18:
	.ascii	"[[:upper:]]*\000"
	.align	2
.LC19:
	.ascii	"src/a/b\000"
	.align	2
.LC20:
	.ascii	"src/*\000"
	.align	2
.LC21:
	.ascii	"bcdd\000"
	.align	2
.LC22:
	.ascii	"@(a|bc)+(d)\000"
	.align	2
.LC23:
	.ascii	"%d %d %d %d\012\000"
	.align	2
.LC24:
	.ascii	"one:two\000"
	.align	2
.LC25:
	.ascii	"%d %s\012\000"
	.align	2
.LC26:
	.ascii	"a.b.c\000"
	.align	2
.LC27:
	.ascii	"%s %s\012\000"
	.align	2
.LC28:
	.ascii	"%s \000"
	.align	2
.LC29:
	.ascii	"%s\012\000"
	.align	2
.LC30:
	.ascii	"%s|%s|%s\012\000"
	.align	2
.LC31:
	.ascii	"%d %s|%d %s\012\000"
	.align	2
.LC32:
	.ascii	"%d %d\012\000"
	.align	2
.LC33:
	.ascii	"-9223372036854775808\000"
	.align	2
.LC34:
	.ascii	"ffffffffffffffff\000"
	.align	2
.LC35:
	.ascii	"%lld %llu\012\000"
	.align	2
.LC36:
	.ascii	"%d\012\000"
	.align	2
.LC37:
	.ascii	"%d \000"
	.align	2
.LC38:
	.ascii	"key%d\000"
	.align	2
.LC39:
	.ascii	"key37\000"
	.align	2
.LC40:
	.ascii	"none\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 144
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r7, #400
	ldr	r1, .L55
	ldr	r0, .L55+4
	sub	sp, sp, #156
.LPIC14:
	add	r1, pc
	ldr	r8, .L55+8
.LPIC15:
	add	r0, pc
	add	r6, sp, #112
	bl	strcasestr(PLT)
	ldr	r1, .L55+12
	mov	r4, r0
	ldr	r0, .L55+16
.LPIC16:
	add	r1, pc
.LPIC21:
	add	r8, pc
.LPIC17:
	add	r0, pc
	bl	strcasestr(PLT)
	ldr	r1, .L55+20
	mov	r5, r0
	ldr	r0, .L55+24
.LPIC18:
	add	r1, pc
.LPIC19:
	add	r0, pc
	bl	strcasestr(PLT)
	clz	r2, r5
	mov	r3, r0
	ldr	r0, .L55+28
	mov	r1, r4
	lsrs	r2, r2, #5
.LPIC20:
	add	r0, pc
	movs	r4, #0
	add	r5, sp, #72
	bl	printf(PLT)
	b	.L29
.L52:
	subs	r0, r0, r5
	subs	r7, r7, #1
	add	r4, r4, r0
	beq	.L51
.L29:
	movs	r2, #12
	mov	r1, r8
	mov	r0, r5
	rsb	r4, r4, r4, lsl #5
	bl	word(PLT)
	movs	r2, #3
	mov	r1, r8
	mov	r0, r6
	bl	word(PLT)
	mov	r1, r6
	mov	r0, r5
	bl	strcasestr(PLT)
	cmp	r0, #0
	bne	.L52
	movs	r0, #99
	subs	r7, r7, #1
	add	r4, r4, r0
	bne	.L29
.L51:
	ldr	r7, .L55+32
	movw	r8, #1500
	ldr	r0, .L55+36
	mov	r1, r4
.LPIC24:
	add	r7, pc
.LPIC23:
	add	r0, pc
	bl	printf(PLT)
.L30:
	movs	r2, #7
	mov	r1, r7
	mov	r0, r5
	rsb	r4, r4, r4, lsl #5
	bl	word(PLT)
	movs	r2, #7
	mov	r1, r7
	mov	r0, r6
	bl	word(PLT)
	mov	r1, r6
	mov	r0, r5
	bl	strverscmp(PLT)
	cmp	r0, #0
	ite	gt
	movgt	r3, #1
	movle	r3, #0
	sub	r3, r3, r0, lsr #31
	subs	r8, r8, #1
	add	r3, r3, #1
	add	r4, r4, r3
	bne	.L30
	ldr	r0, .L55+40
	mov	r1, r4
	ldr	r10, .L55+44
	movw	r8, #20077
	movt	r8, 16838
	ldr	r9, .L55+48
.LPIC26:
	add	r0, pc
.LPIC27:
	add	r10, pc
	mov	r7, #4000
.LPIC29:
	add	r9, pc
	bl	printf(PLT)
	b	.L32
.L39:
	ldr	r1, .L55+52
.LPIC13:
	add	r1, pc
.L31:
	movs	r2, #7
	mov	r0, r5
	bl	word(PLT)
	ldr	r1, .L55+56
	movs	r2, #7
	mov	r0, r6
.LPIC30:
	add	r1, pc
	rsb	r4, r4, r4, lsl #5
	bl	word(PLT)
	mov	r2, fp
	mov	r1, r6
	mov	r0, r5
	bl	fnmatch(PLT)
	subs	r7, r7, #1
	add	r4, r4, r0
	beq	.L53
.L32:
	ldr	r1, [r10]
	movw	r3, #12345
	movw	r2, #52429
	movt	r2, 52428
	movs	r0, #10
	mla	r3, r8, r1, r3
	str	r3, [r10]
	ubfx	r3, r3, #16, #15
	umull	r1, r2, r2, r3
	lsrs	r2, r2, #3
	mls	r3, r0, r2, r3
	ldr	fp, [r9, r3, lsl #2]
	cmp	fp, #32
	bne	.L39
	ldr	r1, .L55+60
.LPIC12:
	add	r1, pc
	b	.L31
.L53:
	ldr	r0, .L55+64
	mov	r1, r4
.LPIC31:
	add	r0, pc
	bl	printf(PLT)
	ldr	r1, .L55+68
	ldr	r0, .L55+72
	mov	r2, r7
.LPIC32:
	add	r1, pc
.LPIC33:
	add	r0, pc
	bl	fnmatch(PLT)
	ldr	r1, .L55+76
	mov	r4, r0
	ldr	r0, .L55+80
	mov	r2, r7
.LPIC34:
	add	r1, pc
.LPIC35:
	add	r0, pc
	bl	fnmatch(PLT)
	ldr	r1, .L55+84
	mov	r8, r0
	ldr	r0, .L55+88
.LPIC36:
	add	r1, pc
	movs	r2, #1
.LPIC37:
	add	r0, pc
	bl	fnmatch(PLT)
	ldr	r1, .L55+92
	mov	r9, r0
	ldr	r0, .L55+96
.LPIC38:
	add	r1, pc
	movs	r2, #32
.LPIC39:
	add	r0, pc
	bl	fnmatch(PLT)
	str	r0, [sp]
	ldr	r0, .L55+100
	mov	r3, r9
	mov	r2, r8
	mov	r1, r4
.LPIC40:
	add	r0, pc
	ldr	r4, .L55+104
	bl	printf(PLT)
	mov	r1, r7
	movs	r2, #40
	mov	r0, r5
	bl	memset(PLT)
	ldr	r1, .L55+108
	movs	r3, #7
	movs	r2, #58
.LPIC41:
	add	r1, pc
	mov	r0, r5
	bl	memccpy(PLT)
	mov	r1, r0
	ldr	r0, .L55+112
	mov	r2, r5
.LPIC43:
	add	r4, pc
	subs	r1, r1, r5
	ldr	r7, .L55+116
.LPIC42:
	add	r0, pc
	bl	printf(PLT)
	ldr	r8, .L55+120
	movs	r1, #46
	mov	r0, r4
	ldr	r9, .L55+124
	bl	index(PLT)
.LPIC46:
	add	r7, pc
	mov	r3, r0
	movs	r1, #46
	mov	r0, r4
.LPIC47:
	add	r8, pc
	mov	r4, r3
.LPIC49:
	add	r9, pc
	bl	rindex(PLT)
	add	r10, r7, #32
	mov	r2, r0
	ldr	r0, .L55+128
	mov	r1, r4
.LPIC45:
	add	r0, pc
	bl	printf(PLT)
.L33:
	ldr	r4, [r7], #4
	mov	r0, r4
	bl	basename(PLT)
	mov	r1, r0
	mov	r0, r8
	bl	printf(PLT)
	mov	r1, r4
	mov	r0, r5
	bl	strcpy(PLT)
	bl	__xpg_basename(PLT)
	mov	r1, r0
	mov	r0, r8
	bl	printf(PLT)
	mov	r1, r4
	mov	r0, r5
	bl	strcpy(PLT)
	bl	dirname(PLT)
	mov	r1, r0
	mov	r0, r9
	bl	printf(PLT)
	cmp	r7, r10
	bne	.L33
	movs	r0, #11
	ldr	fp, .L55+132
	bl	strsignal(PLT)
	mov	r4, r0
	movs	r0, #14
	movw	r8, #34079
	movt	r8, 20971
	bl	strsignal(PLT)
	mov	r7, r0
	movs	r0, #99
	bl	strsignal(PLT)
	mov	r3, r0
	ldr	r0, .L55+136
	mov	r2, r7
	mov	r1, r4
.LPIC60:
	add	fp, pc
.LPIC50:
	add	r0, pc
	bl	printf(PLT)
	mov	r1, r6
	movs	r2, #40
	movs	r0, #13
	bl	__xpg_strerror_r(PLT)
	mov	r1, r5
	mov	r4, r0
	movs	r2, #4
	movs	r0, #13
	bl	__xpg_strerror_r(PLT)
	mov	r3, r0
	ldr	r0, .L55+140
	mov	r2, r6
	mov	r1, r4
	str	r5, [sp]
.LPIC51:
	add	r0, pc
	bl	printf(PLT)
	movs	r2, #40
	mov	r1, r5
	movs	r0, #2
	bl	strerror_r(PLT)
	mov	r1, r0
	mov	r0, r9
	movw	r9, #20077
	movt	r9, 16838
	bl	printf(PLT)
	movs	r2, #5
	mvn	r1, #16
	add	r0, sp, #40
	bl	div(PLT)
	movs	r2, #5
	mvn	r1, #16
	add	r0, sp, #48
	ldr	r4, [sp, #40]
	bl	div(PLT)
	ldr	r0, .L55+144
	mov	r1, r4
	ldr	r2, [sp, #52]
.LPIC53:
	add	r0, pc
	bl	printf(PLT)
	ldr	r0, .L55+148
	movs	r2, #10
	movs	r1, #0
.LPIC54:
	add	r0, pc
	bl	strtoimax(PLT)
	mov	r5, r0
	ldr	r0, .L55+152
	mov	r4, r1
	movs	r2, #16
	movs	r1, #0
.LPIC55:
	add	r0, pc
	bl	strtoumax(PLT)
	mov	r6, r0
	ldr	r0, .L55+156
	mov	r7, r1
	mov	r3, r4
	mov	r2, r5
	strd	r6, [sp]
.LPIC56:
	add	r0, pc
	bl	printf(PLT)
	ldr	r4, .L55+160
	movs	r2, #4
	mvn	r1, #-2147483648
	movs	r0, #0
.LPIC58:
	add	r4, pc
	bl	reallocarray(PLT)
	clz	r1, r0
	ldr	r0, .L55+164
	add	r7, sp, #8
	lsrs	r1, r1, #5
	add	r10, r4, #2000
.LPIC57:
	add	r0, pc
	movs	r5, #0
	bl	printf(PLT)
	str	r5, [sp, #8]
.L34:
	ldr	r0, [fp]
	movw	r3, #12345
	mov	ip, #400
	ldr	r6, .L55+168
	mov	r1, r7
.LPIC62:
	add	r6, pc
	mla	r3, r9, r0, r3
	mov	r2, r6
	str	r3, [fp]
	ubfx	r3, r3, #16, #15
	umull	lr, r0, r8, r3
	lsrs	r0, r0, #7
	mls	r3, ip, r0, r3
	str	r3, [r4, #4]!
	mov	r0, r4
	bl	tsearch(PLT)
	ldr	r3, [r0]
	cmp	r3, r4
	it	eq
	addeq	r5, r5, #1
	cmp	r4, r10
	bne	.L34
	add	r8, sp, #56
	movs	r3, #0
	str	r3, [sp, #56]
.L35:
	mov	r2, r6
	mov	r1, r7
	mov	r0, r8
	bl	tdelete(PLT)
	ldr	r3, [sp, #56]
	cmp	r0, #0
	it	ne
	subne	r5, r5, #1
	adds	r3, r3, #3
	str	r3, [sp, #56]
	cmp	r3, #400
	blt	.L35
	ldr	r1, .L55+172
	add	r9, sp, #12
	ldr	r0, [sp, #8]
	mov	fp, #6
.LPIC64:
	add	r1, pc
	bl	twalk(PLT)
	mov	r1, r7
	movs	r3, #3
	ldr	r7, .L55+176
	str	r3, [sp, #12]
	mov	r2, r6
	ldr	r3, .L55+180
.LPIC65:
	add	r7, pc
	mov	r0, r9
.LPIC66:
	add	r3, pc
	ldr	r4, [r7]
	addw	r7, r7, #2004
	ldr	r10, [r3, #4]
	bl	tfind(PLT)
	clz	r0, r0
	mov	r2, r4
	mov	r3, r10
	mov	r1, r5
	lsrs	r0, r0, #5
	str	r0, [sp]
	ldr	r0, .L55+184
	add	r5, sp, #16
	movs	r4, #0
	mov	r10, #5
.LPIC68:
	add	r0, pc
	bl	printf(PLT)
	mov	r2, r5
	mov	r1, r8
	movs	r3, #2
	str	r6, [sp]
	mov	r0, r9
	str	r3, [sp, #16]
	movs	r3, #4
	mov	ip, #9
	strd	r4, r4, [sp, #64]
	str	ip, [sp, #12]
	strd	r10, [sp, #56]
	bl	lfind(PLT)
	clz	r1, r0
	ldr	r0, .L55+188
	lsrs	r1, r1, #5
.LPIC70:
	add	r0, pc
	bl	printf(PLT)
	mov	r1, r8
	movs	r3, #4
	mov	r2, r5
	str	r6, [sp]
	mov	r0, r9
	bl	lsearch(PLT)
	mov	r1, r8
	movs	r3, #4
	mov	r2, r5
	str	r6, [sp]
	mov	r0, r9
	ldr	r8, .L55+192
	bl	lsearch(PLT)
	ldr	r0, .L55+196
	add	r6, sp, #32
.LPIC75:
	add	r8, pc
	ldr	r2, [sp, #64]
	ldr	r1, [sp, #16]
.LPIC73:
	add	r0, pc
	bl	printf(PLT)
	movs	r0, #50
	bl	hcreate(PLT)
.L36:
	mov	r2, r4
	mov	r1, r8
	mov	r0, r7
	bl	sprintf(PLT)
	strd	r7, r4, [sp, #32]
	movs	r2, #1
	adds	r4, r4, #1
	ldm	r6, {r0, r1}
	bl	hsearch(PLT)
	adds	r7, r7, #8
	cmp	r4, #50
	bne	.L36
	ldr	r3, .L55+200
	movs	r4, #0
	mov	r2, r4
.LPIC76:
	add	r3, pc
	strd	r3, r4, [sp, #24]
	add	r3, sp, #24
	ldm	r3, {r0, r1}
	bl	hsearch(PLT)
	ldr	r3, .L55+204
	mov	r2, r4
	ldr	r5, [r0, #4]
.LPIC77:
	add	r3, pc
	strd	r3, r4, [sp, #32]
	ldm	r6, {r0, r1}
	bl	hsearch(PLT)
	clz	r2, r0
	ldr	r0, .L55+208
	mov	r1, r5
	ldr	r5, .L55+212
	lsrs	r2, r2, #5
.LPIC78:
	add	r0, pc
	bl	printf(PLT)
.LPIC80:
	add	r5, pc
	bl	hdestroy(PLT)
	ldr	r3, .L55+216
	movs	r2, #4
	add	r1, sp, #20
.LPIC79:
	add	r3, pc
	adds	r0, r5, r2
	str	r1, [sp]
	mov	r1, #-1
	str	r1, [sp, #20]
	mov	r1, #500
	bl	qsort_r(PLT)
	ldrd	r2, r3, [r5, #4]
	cmp	r2, r3
	blt	.L41
	ldr	r2, [r5, #1004]
	cmp	r3, r2
	bge	.L54
.L41:
	mov	r1, r4
.L37:
	ldr	r0, .L55+220
.LPIC85:
	add	r0, pc
	bl	printf(PLT)
	ldr	r0, .L55+224
.LPIC86:
	add	r0, pc
	bl	atexit(PLT)
	ldr	r0, .L55+228
.LPIC87:
	add	r0, pc
	bl	at_quick_exit(PLT)
	movs	r0, #4
	bl	quick_exit(PLT)
.L54:
	ldr	r1, [r5, #2000]
	cmp	r2, r1
	ite	lt
	movlt	r1, #0
	movge	r1, #1
	b	.L37
.L56:
	.align	2
.L55:
	.word	.LC4-(.LPIC14+4)
	.word	.LC5-(.LPIC15+4)
	.word	.LC11-(.LPIC21+4)
	.word	.LC6-(.LPIC16+4)
	.word	.LC7-(.LPIC17+4)
	.word	.LC8-(.LPIC18+4)
	.word	.LC9-(.LPIC19+4)
	.word	.LC10-(.LPIC20+4)
	.word	.LC13-(.LPIC24+4)
	.word	.LC12-(.LPIC23+4)
	.word	.LC12-(.LPIC26+4)
	.word	.LANCHOR0-(.LPIC27+4)
	.word	.LANCHOR2-(.LPIC29+4)
	.word	.LC3-(.LPIC13+4)
	.word	.LC14-(.LPIC30+4)
	.word	.LC2-(.LPIC12+4)
	.word	.LC12-(.LPIC31+4)
	.word	.LC15-(.LPIC32+4)
	.word	.LC16-(.LPIC33+4)
	.word	.LC17-(.LPIC34+4)
	.word	.LC18-(.LPIC35+4)
	.word	.LC19-(.LPIC36+4)
	.word	.LC20-(.LPIC37+4)
	.word	.LC21-(.LPIC38+4)
	.word	.LC22-(.LPIC39+4)
	.word	.LC23-(.LPIC40+4)
	.word	.LC26-(.LPIC43+4)
	.word	.LC24-(.LPIC41+4)
	.word	.LC25-(.LPIC42+4)
	.word	.LANCHOR3-(.LPIC46+4)
	.word	.LC28-(.LPIC47+4)
	.word	.LC29-(.LPIC49+4)
	.word	.LC27-(.LPIC45+4)
	.word	.LANCHOR0-(.LPIC60+4)
	.word	.LC30-(.LPIC50+4)
	.word	.LC31-(.LPIC51+4)
	.word	.LC32-(.LPIC53+4)
	.word	.LC33-(.LPIC54+4)
	.word	.LC34-(.LPIC55+4)
	.word	.LC35-(.LPIC56+4)
	.word	.LANCHOR1-(.LPIC58+4)
	.word	.LC36-(.LPIC57+4)
	.word	by_number-(.LPIC62+4)
	.word	visit-(.LPIC64+4)
	.word	.LANCHOR1-(.LPIC65+4)
	.word	.LANCHOR0-(.LPIC66+4)
	.word	.LC23-(.LPIC68+4)
	.word	.LC37-(.LPIC70+4)
	.word	.LC38-(.LPIC75+4)
	.word	.LC32-(.LPIC73+4)
	.word	.LC39-(.LPIC76+4)
	.word	.LC40-(.LPIC77+4)
	.word	.LC32-(.LPIC78+4)
	.word	.LANCHOR1-(.LPIC80+4)
	.word	by_way-(.LPIC79+4)
	.word	.LC36-(.LPIC85+4)
	.word	never-(.LPIC86+4)
	.word	bye-(.LPIC87+4)
	.size	main, .-main
	.section	.rodata.str1.4
	.align	2
.LC41:
	.ascii	"/usr/lib/x.c\000"
	.align	2
.LC42:
	.ascii	"/usr/\000"
	.align	2
.LC43:
	.ascii	"usr\000"
	.align	2
.LC44:
	.ascii	"/\000"
	.align	2
.LC45:
	.ascii	"a//b//\000"
	.align	2
.LC46:
	.ascii	".\000"
	.align	2
.LC47:
	.ascii	"//\000"
	.section	.rodata
	.align	2
	.set	.LANCHOR2,. + 0
	.type	ways.3, %object
	.size	ways.3, 40
ways.3:
	.word	0
	.word	1
	.word	2
	.word	4
	.word	5
	.word	8
	.word	16
	.word	7
	.word	32
	.word	32
	.data
	.align	2
	.set	.LANCHOR0,. + 0
	.type	seed, %object
	.size	seed, 4
seed:
	.word	7
	.type	ordered, %object
	.size	ordered, 4
ordered:
	.word	1
	.type	last, %object
	.size	last, 4
last:
	.word	-1
	.bss
	.align	2
	.set	.LANCHOR1,. + 0
	.type	seen, %object
	.size	seen, 4
seen:
	.space	4
	.type	numbers.1, %object
	.size	numbers.1, 2000
numbers.1:
	.space	2000
	.type	keys.0, %object
	.size	keys.0, 400
keys.0:
	.space	400
	.section	.data.rel.ro.local,"aw"
	.align	2
	.set	.LANCHOR3,. + 0
	.type	paths.2, %object
	.size	paths.2, 32
paths.2:
	.word	.LC41
	.word	.LC42
	.word	.LC43
	.word	.LC44
	.word	.LC45
	.word	.LC8
	.word	.LC46
	.word	.LC47
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

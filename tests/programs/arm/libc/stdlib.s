# exit: 3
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
	.file	"stdlib.c"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	by_value, %function
by_value:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r1]
	movw	r2, #26215
	movt	r2, 26214
	push	{r4}
	ldr	r4, [r0]
	asrs	r0, r4, #31
	smull	r1, r4, r2, r4
	smull	r1, r2, r2, r3
	asrs	r3, r3, #31
	rsb	r0, r0, r4, asr #2
	ldr	r4, [sp], #4
	sub	r3, r3, r2, asr #2
	add	r0, r0, r3
	bx	lr
	.size	by_value, .-by_value
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"first\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	first, %function
first:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L5
.LPIC0:
	add	r0, pc
	b	puts(PLT)
.L6:
	.align	2
.L5:
	.word	.LC0-(.LPIC0+4)
	.size	first, .-first
	.section	.rodata.str1.4
	.align	2
.LC1:
	.ascii	"bye\000"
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
	@ link register save eliminated.
	ldr	r0, .L8
.LPIC1:
	add	r0, pc
	b	puts(PLT)
.L9:
	.align	2
.L8:
	.word	.LC1-(.LPIC1+4)
	.size	bye, .-bye
	.section	.rodata.str1.4
	.align	2
.LC2:
	.ascii	"Hello, \000"
	.align	2
.LC3:
	.ascii	"World\000"
	.align	2
.LC4:
	.ascii	"!!!\000"
	.align	2
.LC5:
	.ascii	"abc\000"
	.align	2
.LC6:
	.ascii	"%s %d %s %d\012\000"
	.align	2
.LC7:
	.ascii	"b\000"
	.align	2
.LC8:
	.ascii	"a\000"
	.align	2
.LC9:
	.ascii	"ab\000"
	.align	2
.LC10:
	.ascii	"abd\000"
	.align	2
.LC11:
	.ascii	"hEllO\000"
	.align	2
.LC12:
	.ascii	"HeLLo\000"
	.align	2
.LC13:
	.ascii	"%d %d %d %d %d\012\000"
	.align	2
.LC14:
	.ascii	"Wor\000"
	.align	2
.LC15:
	.ascii	"xyzW\000"
	.align	2
.LC16:
	.ascii	"%s|%s|%s|%s|%d\012\000"
	.align	2
.LC17:
	.ascii	"aabbcc\000"
	.align	2
.LC18:
	.ascii	"c\000"
	.align	2
.LC19:
	.ascii	"%d %d %d\012\000"
	.align	2
.LC20:
	.ascii	" ,!\000"
	.align	2
.LC21:
	.ascii	"\000"
	.align	2
.LC22:
	.ascii	"MiXed 123, case.\000"
	.align	2
.LC23:
	.ascii	"[%s]\000"
	.align	2
.LC24:
	.ascii	" -0x1fz\000"
	.align	2
.LC25:
	.ascii	"777\000"
	.align	2
.LC26:
	.ascii	"4000000000\000"
	.align	2
.LC27:
	.ascii	"-9223372036854775809\000"
	.align	2
.LC28:
	.ascii	"zz\000"
	.align	2
.LC29:
	.ascii	"%ld %ld %lu %lld %llu\012\000"
	.align	2
.LC30:
	.ascii	"42 is it\000"
	.align	2
.LC31:
	.ascii	"%s %d\012\000"
	.align	2
.LC32:
	.ascii	"%d%c\000"
	.align	2
.LC33:
	.ascii	"%d\012\000"
	.global	__aeabi_idivmod
	.align	2
.LC34:
	.ascii	"%u\012\000"
	.align	2
.LC35:
	.ascii	"copied\000"
	.align	2
.LC36:
	.ascii	"%d %s\012\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 520
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r1, .L56
	sub	sp, sp, #540
	ldr	r4, .L56+4
	add	r6, sp, #40
.LPIC2:
	add	r1, pc
	mov	r0, r6
.LPIC5:
	add	r4, pc
	bl	strcpy(PLT)
	ldr	r1, .L56+8
	mov	r0, r6
	add	r5, sp, #104
.LPIC3:
	add	r1, pc
	ldr	r7, .L56+12
	bl	strcat(PLT)
	ldr	r1, .L56+16
	movs	r2, #1
	mov	r0, r6
.LPIC4:
	add	r1, pc
	ldr	r8, .L56+20
	bl	strncat(PLT)
	mov	r1, r4
	movs	r2, #10
	mov	r0, r5
	bl	strncpy(PLT)
	mov	r0, r6
	bl	strlen(PLT)
	mov	r2, r0
	ldr	r0, .L56+24
.LPIC7:
	add	r7, pc
	ldrb	r3, [r5, #9]	@ zero_extendqisi2
.LPIC8:
	add	r8, pc
	mov	r1, r6
	str	r3, [sp]
.LPIC6:
	add	r0, pc
	mov	r3, r5
	bl	printf(PLT)
	mov	r1, r7
	mov	r0, r8
	bl	strcmp(PLT)
	mov	r3, r0
	mov	r0, r7
	ldr	r7, .L56+28
	mov	r1, r8
	mov	r8, r3
.LPIC11:
	add	r7, pc
	bl	strcmp(PLT)
	mov	r1, r7
	mov	r9, r0
	mov	r0, r7
	bl	strcmp(PLT)
	ldr	r1, .L56+32
	movs	r2, #2
	mov	r3, r0
.LPIC13:
	add	r1, pc
	mov	r0, r4
	mov	r4, r3
	bl	strncmp(PLT)
	ldr	r1, .L56+36
	mov	r10, r0
	ldr	r0, .L56+40
.LPIC15:
	add	r1, pc
.LPIC16:
	add	r0, pc
	bl	strcasecmp(PLT)
	strd	r10, r0, [sp]
	ldr	r0, .L56+44
	cmp	r9, #0
	ite	le
	movle	r2, #0
	movgt	r2, #1
	mov	r3, r4
	lsr	r1, r8, #31
.LPIC17:
	add	r0, pc
	bl	printf(PLT)
	movs	r1, #111
	mov	r0, r6
	bl	strchr(PLT)
	movs	r1, #111
	mov	r4, r0
	mov	r0, r6
	bl	strrchr(PLT)
	ldr	r1, .L56+48
	mov	r8, r0
	mov	r0, r6
.LPIC18:
	add	r1, pc
	bl	strstr(PLT)
	ldr	r1, .L56+52
	mov	r9, r0
	mov	r0, r6
.LPIC19:
	add	r1, pc
	bl	strpbrk(PLT)
	movs	r1, #113
	mov	r10, r0
	mov	r0, r6
	bl	strchr(PLT)
	clz	r0, r0
	mov	r1, r4
	ldr	r4, .L56+56
	lsrs	r0, r0, #5
	str	r0, [sp, #4]
	ldr	r0, .L56+60
	mov	r2, r8
	mov	r3, r9
.LPIC22:
	add	r4, pc
.LPIC20:
	add	r0, pc
	str	r10, [sp]
	bl	printf(PLT)
	mov	r1, r7
	mov	r0, r4
	bl	strspn(PLT)
	ldr	r1, .L56+64
	mov	r3, r0
	mov	r0, r4
.LPIC23:
	add	r1, pc
	mov	r4, r3
	bl	strcspn(PLT)
	movs	r2, #20
	mov	r7, r0
	movs	r1, #44
	mov	r0, r6
	bl	memchr(PLT)
	mov	r1, r4
	subs	r3, r0, r6
	ldr	r4, .L56+68
	ldr	r0, .L56+72
	mov	r2, r7
.LPIC26:
	add	r4, pc
.LPIC25:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r6
	mov	r1, r4
	bl	strtok(PLT)
	cbz	r0, .L14
	ldr	r6, .L56+76
	mov	r1, r0
.LPIC29:
	add	r6, pc
.L11:
	mov	r0, r6
	bl	printf(PLT)
	mov	r1, r4
	movs	r0, #0
	bl	strtok(PLT)
	mov	r1, r0
	cmp	r0, #0
	bne	.L11
.L14:
	ldr	r0, .L56+80
.LPIC27:
	add	r0, pc
	bl	puts(PLT)
	ldr	r1, .L56+84
	mov	r0, r5
.LPIC28:
	add	r1, pc
	bl	strcpy(PLT)
	mov	r4, r0
	ldrb	r0, [r0]	@ zero_extendqisi2
	cbnz	r0, .L12
	b	.L13
.L54:
	bl	toupper(PLT)
	uxtb	r3, r0
.L18:
	strb	r3, [r4]
	ldrb	r0, [r4, #1]!	@ zero_extendqisi2
	cbz	r0, .L13
.L12:
	bl	isalpha(PLT)
	cmp	r0, #0
	beq	.L16
	ldrb	r0, [r4]	@ zero_extendqisi2
	lsls	r2, r0, #26
	bmi	.L54
	bl	tolower(PLT)
	uxtb	r3, r0
	strb	r3, [r4]
	ldrb	r0, [r4, #1]!	@ zero_extendqisi2
	cmp	r0, #0
	bne	.L12
.L13:
	mov	r0, r5
	add	r4, sp, #32
	bl	puts(PLT)
	ldr	r0, .L56+88
	mov	r1, r4
	movs	r2, #0
.LPIC31:
	add	r0, pc
	bl	strtol(PLT)
	mov	r6, r0
	ldr	r0, .L56+92
	movs	r2, #8
	movs	r1, #0
.LPIC32:
	add	r0, pc
	bl	strtol(PLT)
	mov	r7, r0
	ldr	r0, .L56+96
	movs	r2, #10
	movs	r1, #0
.LPIC33:
	add	r0, pc
	bl	strtoul(PLT)
	mov	r8, r0
	ldr	r0, .L56+100
	movs	r2, #10
	movs	r1, #0
.LPIC34:
	add	r0, pc
	bl	strtoll(PLT)
	mov	r9, r0
	ldr	r0, .L56+104
	mov	r5, r1
	movs	r2, #36
	movs	r1, #0
.LPIC35:
	add	r0, pc
	bl	strtoull(PLT)
	strd	r0, [sp, #8]
	ldr	r0, .L56+108
	mov	r3, r8
	mov	r2, r7
	mov	r1, r6
	str	r5, [sp, #4]
.LPIC36:
	add	r0, pc
	str	r9, [sp]
	movw	r5, #19923
	movt	r5, 4194
	bl	printf(PLT)
	ldr	r0, .L56+112
	add	r7, sp, #532
	ldr	r4, [sp, #32]
	mov	r6, #500
.LPIC37:
	add	r0, pc
	bl	atoi(PLT)
	mov	r1, r4
	mov	r2, r0
	add	r4, sp, #292
	ldr	r0, .L56+116
	mov	r8, r4
.LPIC38:
	add	r0, pc
	bl	printf(PLT)
	movs	r0, #7
	bl	srand(PLT)
.L15:
	bl	rand(PLT)
	smull	r1, r2, r5, r0
	asrs	r3, r0, #31
	rsb	r3, r3, r2, asr #5
	mls	r0, r6, r3, r0
	str	r0, [r8, #4]!
	cmp	r7, r8
	bne	.L15
	ldr	r7, .L56+120
	movw	r5, #52429
	movt	r5, 52428
	ldr	r3, .L56+124
.LPIC40:
	add	r7, pc
	mov	r9, #0
	movs	r6, #20
	add	r8, sp, #296
.LPIC39:
	add	r3, pc
	movs	r2, #4
	movs	r1, #60
	mov	r0, r8
	bl	qsort(PLT)
.L20:
	umull	r2, r3, r5, r9
	ldr	r1, [r4, #4]!
	mov	r0, r7
	lsrs	r3, r3, #4
	mls	r3, r6, r3, r9
	add	r9, r9, #1
	cmp	r3, #19
	ite	ne
	movne	r2, #32
	moveq	r2, #10
	bl	printf(PLT)
	cmp	r9, #60
	bne	.L20
	ldr	r3, .L56+128
	add	r4, sp, #36
	ldr	r0, [sp, #428]
	mov	r1, r8
.LPIC41:
	add	r3, pc
	str	r0, [sp, #36]
	str	r3, [sp]
	mov	r2, r9
	movs	r3, #4
	mov	r0, r4
	bl	bsearch(PLT)
	mov	r1, r0
	cbz	r0, .L21
	ldr	r0, [r0]
	movw	r1, #26215
	movt	r1, 26214
	ldr	r2, [sp, #36]
	asrs	r3, r0, #31
	smull	r4, r0, r1, r0
	smull	r4, r1, r1, r2
	asrs	r2, r2, #31
	rsb	r3, r3, r0, asr #2
	rsb	r2, r2, r1, asr #2
	subs	r1, r3, r2
	clz	r1, r1
	lsrs	r1, r1, #5
.L21:
	ldr	r0, .L56+132
	add	r7, sp, #168
	add	r9, sp, #232
	movs	r5, #0
.LPIC42:
	add	r0, pc
	movw	fp, #52429
	movt	fp, 52428
	bl	printf(PLT)
	movs	r2, #64
	movs	r1, #0
	mov	r0, r7
	mov	r8, r5
	bl	memset(PLT)
	movs	r2, #64
	movs	r1, #0
	mov	r0, r9
	bl	memset(PLT)
	movw	r3, #39321
	movt	r3, 6553
	str	r3, [sp, #20]
	movw	r3, #43691
	movt	r3, 43690
	str	r3, [sp, #24]
.L32:
	bl	rand(PLT)
	rsbs	r3, r0, #0
	and	r3, r3, #15
	and	r4, r0, #15
	it	pl
	rsbpl	r4, r3, #0
	bl	rand(PLT)
	mul	r3, fp, r5
	ldr	r2, [sp, #20]
	movw	r1, #5000
	cmp	r2, r3, ror #1
	it	cc
	movcc	r1, #200
	bl	__aeabi_idivmod(PLT)
	ldr	r10, [r7, r4, lsl #2]
	adds	r6, r1, #1
	cmp	r10, #0
	beq	.L55
	bl	rand(PLT)
	lsls	r3, r0, #31
	bpl	.L27
	ldr	r6, [r9, r4, lsl #2]
	cbz	r6, .L28
	add	r6, r6, r10
	mov	r1, r10
	movs	r3, #0
.L29:
	ldrb	r0, [r1], #1	@ zero_extendqisi2
	rsb	r3, r3, r3, lsl #5
	add	r3, r3, r0
	cmp	r1, r6
	bne	.L29
	add	r8, r8, r3
.L28:
	mov	r0, r10
	bl	free(PLT)
	movs	r3, #0
	str	r3, [r7, r4, lsl #2]
.L30:
	adds	r5, r5, #1
	cmp	r5, #600
	bne	.L32
	ldr	r0, .L56+136
	mov	r1, r8
.LPIC43:
	add	r0, pc
	bl	printf(PLT)
	mov	r1, #512
	mov	r0, #256
	bl	aligned_alloc(PLT)
	mov	r4, r0
	ldr	r0, .L56+140
.LPIC44:
	add	r0, pc
	bl	strdup(PLT)
	mov	r2, r0
	ldr	r0, .L56+144
	uxtb	r1, r4
.LPIC45:
	add	r0, pc
	bl	printf(PLT)
	ldr	r0, .L56+148
.LPIC46:
	add	r0, pc
	bl	atexit(PLT)
	ldr	r0, .L56+152
.LPIC47:
	add	r0, pc
	bl	atexit(PLT)
	movs	r0, #3
	bl	exit(PLT)
.L16:
	ldrb	r0, [r4]	@ zero_extendqisi2
	bl	isdigit(PLT)
	movs	r3, #35
	cmp	r0, #0
	bne	.L18
	ldrb	r0, [r4]	@ zero_extendqisi2
	bl	ispunct(PLT)
	movs	r3, #95
	cmp	r0, #0
	bne	.L18
	ldrb	r3, [r4]	@ zero_extendqisi2
	b	.L18
.L27:
	mov	r1, r6
	mov	r0, r10
	bl	realloc(PLT)
	ldr	r2, [r9, r4, lsl #2]
	str	r0, [r7, r4, lsl #2]
	cmp	r2, r6
	it	cs
	movcs	r2, r6
	subs	r3, r2, #1
.L26:
	cbz	r2, .L25
	adds	r3, r3, #1
	mov	r1, r0
	add	r3, r3, r0
	movs	r2, #0
.L31:
	ldrb	ip, [r1], #1	@ zero_extendqisi2
	rsb	r2, r2, r2, lsl #5
	add	r2, r2, ip
	cmp	r1, r3
	bne	.L31
	add	r8, r8, r2
.L25:
	mov	r2, r6
	mov	r1, r5
	bl	memset(PLT)
	str	r6, [r9, r4, lsl #2]
	b	.L30
.L55:
	ldr	r2, [sp, #24]
	mul	r2, r2, r5
	cmp	r2, #1431655765
	bls	.L24
	mov	r0, r6
	bl	malloc(PLT)
	str	r0, [r7, r4, lsl #2]
	b	.L25
.L24:
	str	r1, [sp, #28]
	mov	r0, r6
	movs	r1, #1
	bl	calloc(PLT)
	ldr	r3, [sp, #28]
	mov	r2, r6
	str	r0, [r7, r4, lsl #2]
	b	.L26
.L57:
	.align	2
.L56:
	.word	.LC2-(.LPIC2+4)
	.word	.LC5-(.LPIC5+4)
	.word	.LC3-(.LPIC3+4)
	.word	.LC7-(.LPIC7+4)
	.word	.LC4-(.LPIC4+4)
	.word	.LC8-(.LPIC8+4)
	.word	.LC6-(.LPIC6+4)
	.word	.LC9-(.LPIC11+4)
	.word	.LC10-(.LPIC13+4)
	.word	.LC11-(.LPIC15+4)
	.word	.LC12-(.LPIC16+4)
	.word	.LC13-(.LPIC17+4)
	.word	.LC14-(.LPIC18+4)
	.word	.LC15-(.LPIC19+4)
	.word	.LC17-(.LPIC22+4)
	.word	.LC16-(.LPIC20+4)
	.word	.LC18-(.LPIC23+4)
	.word	.LC20-(.LPIC26+4)
	.word	.LC19-(.LPIC25+4)
	.word	.LC23-(.LPIC29+4)
	.word	.LC21-(.LPIC27+4)
	.word	.LC22-(.LPIC28+4)
	.word	.LC24-(.LPIC31+4)
	.word	.LC25-(.LPIC32+4)
	.word	.LC26-(.LPIC33+4)
	.word	.LC27-(.LPIC34+4)
	.word	.LC28-(.LPIC35+4)
	.word	.LC29-(.LPIC36+4)
	.word	.LC30-(.LPIC37+4)
	.word	.LC31-(.LPIC38+4)
	.word	.LC32-(.LPIC40+4)
	.word	by_value-(.LPIC39+4)
	.word	by_value-(.LPIC41+4)
	.word	.LC33-(.LPIC42+4)
	.word	.LC34-(.LPIC43+4)
	.word	.LC35-(.LPIC44+4)
	.word	.LC36-(.LPIC45+4)
	.word	bye-(.LPIC46+4)
	.word	first-(.LPIC47+4)
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

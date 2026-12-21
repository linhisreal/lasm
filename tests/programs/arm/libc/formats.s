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
	.file	"formats.c"
	.text
	.align	1
	.p2align 2,,3
	.global	shown
	.syntax unified
	.thumb
	.thumb_func
	.type	shown, %function
shown:
	@ args = 4, pretend = 16, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r0, r1, r2, r3}
	push	{r4, lr}
	sub	sp, sp, #8
	add	r1, sp, #16
	ldr	r4, [r1], #4
	strd	r1, r1, [sp]
	mov	r0, r4
	bl	vprintf(PLT)
	ldr	r1, [sp, #4]
	mov	r0, r4
	bl	vprintf(PLT)
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	add	sp, sp, #16
	bx	lr
	.size	shown, .-shown
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"hello\000"
	.align	2
.LC1:
	.ascii	"world\000"
	.align	2
.LC2:
	.ascii	"%2$s, %1$s!\012\000"
	.align	2
.LC3:
	.ascii	"%3$d %1$d %2$d %1$d\012\000"
	.align	2
.LC4:
	.ascii	"[%1$*2$d] [%1$-*2$d] [%1$0*2$d]\012\000"
	.align	2
.LC5:
	.ascii	"[%2$.*1$f] [%3$*1$.*4$Lf]\012\000"
	.align	2
.LC6:
	.ascii	"text\000"
	.align	2
.LC7:
	.ascii	"%4$lld %3$g %2$s %1$c %5$p\012\000"
	.align	2
.LC8:
	.ascii	"%10$d%9$d%8$d%7$d%6$d%5$d%4$d%3$d%2$d%1$d\012\000"
	.align	2
.LC9:
	.ascii	"%1$5.2f|%2$e|%3$x|%3$#o|%3$'d\012\000"
	.align	2
.LC10:
	.ascii	"seven\000"
	.align	2
.LC11:
	.ascii	"%2$s=%1$ld;%3$.1f\012\000"
	.align	2
.LC12:
	.ascii	"abc%1$n%2$d\012\000"
	.align	2
.LC13:
	.ascii	"tail\000"
	.align	2
.LC14:
	.ascii	"%2$s%1$s\000"
	.align	2
.LC15:
	.ascii	"front\000"
	.align	2
.LC16:
	.ascii	"%d %d\012\000"
	.align	2
.LC17:
	.ascii	"a\000"
	.align	2
.LC18:
	.ascii	"b\000"
	.align	2
.LC19:
	.ascii	"%2$s-%1$s\000"
	.section	.rodata.str4.4,"aMS",%progbits,4
	.align	2
.LC20:
	.ascii	"%\000\000\0002\000\000\000$\000\000\000l\000\000\000"
	.ascii	"s\000\000\000|\000\000\000%\000\000\0001\000\000\000"
	.ascii	"$\000\000\000d\000\000\000\000\000\000\000"
	.align	2
.LC21:
	.ascii	"w\000\000\000i\000\000\000d\000\000\000e\000\000\000"
	.ascii	"\000\000\000\000"
	.section	.rodata.str1.4
	.align	2
.LC22:
	.ascii	"%d\012\000"
	.align	2
.LC23:
	.ascii	"%ls\012\000"
	.align	2
.LC24:
	.ascii	"%m\012\000"
	.align	2
.LC25:
	.ascii	"[%25m] [%-20m] [%.4m] %d\012\000"
	.align	2
.LC26:
	.ascii	"%s: %m: %s\012\000"
	.align	2
.LC27:
	.ascii	"%ms %m[^:]:%ms %d\000"
	.align	2
.LC28:
	.ascii	"  first second:third 42\000"
	.align	2
.LC29:
	.ascii	"%d \000"
	.align	2
.LC30:
	.ascii	"%s|%s|%s|%d\012\000"
	.align	2
.LC31:
	.ascii	"%3mc%ms\000"
	.align	2
.LC32:
	.ascii	"abcdef\000"
	.align	2
.LC33:
	.ascii	"%c%c%c|%s\012\000"
	.align	2
.LC34:
	.ascii	"%mls%*[ ]%m[a-s]\000"
	.align	2
.LC35:
	.ascii	"wide text\000"
	.align	2
.LC36:
	.ascii	"%ms\000"
	.align	2
.LC37:
	.ascii	"%2$d %1$d\000"
	.align	2
.LC38:
	.ascii	"10 20\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 360
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r4, #0
	ldr	r2, .L10+16
	sub	sp, sp, #396
	ldr	r1, .L10+20
	ldr	r0, .L10+24
.LPIC0:
	add	r2, pc
.LPIC1:
	add	r1, pc
	movs	r6, #3
.LPIC2:
	add	r0, pc
	str	r4, [sp, #36]
	bl	printf(PLT)
	ldr	r0, .L10+28
	movs	r3, #3
	movs	r2, #2
	movs	r1, #1
.LPIC3:
	add	r0, pc
	bl	printf(PLT)
	ldr	r0, .L10+32
	movs	r2, #8
	movs	r1, #42
.LPIC4:
	add	r0, pc
	mov	r9, #9
	bl	printf(PLT)
	ldr	r0, .L10+36
	movs	r2, #0
	movs	r1, #6
	str	r6, [sp, #8]
	movs	r3, #0
	movt	r3, 16388
.LPIC5:
	add	r0, pc
	strd	r2, [sp]
	mov	r8, #7
	adr	r3, .L10
	ldrd	r2, [r3]
	bl	printf(PLT)
	movs	r3, #16
	movs	r2, #0
	str	r3, [sp, #16]
	mov	r3, #256
	ldr	r0, .L10+40
	movs	r1, #99
	strd	r2, [sp, #8]
	movs	r2, #0
	movs	r3, #0
	movt	r3, 16376
	strd	r2, [sp]
.LPIC7:
	add	r0, pc
	ldr	r2, .L10+44
	movs	r7, #5
	mov	r10, #0
	mov	fp, #0
	movt	fp, 16352
.LPIC6:
	add	r2, pc
	bl	printf(PLT)
	ldr	r0, .L10+48
	mov	r1, r4
	movs	r3, #6
	movs	r2, #1
	strd	r7, r3, [sp, #8]
	str	r6, [sp]
	movs	r3, #4
	movs	r6, #8
	str	r8, [sp, #16]
	strd	r6, r9, [sp, #20]
.LPIC8:
	add	r0, pc
	str	r3, [sp, #4]
	movs	r3, #2
	bl	printf(PLT)
	ldr	r0, .L10+52
	movs	r3, #255
	str	r3, [sp, #8]
	adr	r3, .L10+8
	ldrd	r2, [r3]
	strd	r2, [sp]
.LPIC9:
	add	r0, pc
	movs	r2, #0
	mov	r3, #49152
	movt	r3, 16419
	bl	printf(PLT)
	ldr	r2, .L10+56
	ldr	r0, .L10+60
	mov	r1, r8
	strd	r10, [sp]
.LPIC10:
	add	r2, pc
.LPIC11:
	add	r0, pc
	ldr	r8, .L10+64
	bl	shown(PLT)
	ldr	r0, .L10+68
	mov	r2, r7
	add	r7, sp, #40
	mov	r1, r7
.LPIC12:
	add	r0, pc
	str	r4, [sp, #40]
	bl	printf(PLT)
	ldr	r3, .L10+72
	mov	r1, r6
	ldr	r2, .L10+76
	add	r6, sp, #192
.LPIC15:
	add	r3, pc
	str	r3, [sp]
	ldr	r3, .L10+80
.LPIC14:
	add	r2, pc
	mov	r0, r6
.LPIC16:
	add	r8, pc
.LPIC13:
	add	r3, pc
	ldr	r7, .L10+84
	bl	snprintf(PLT)
	ldr	r2, [sp, #40]
	mov	r1, r0
	mov	r0, r8
	bl	printf(PLT)
	mov	r0, r6
	ldr	r6, .L10+88
	bl	puts(PLT)
	ldr	r1, .L10+92
.LPIC18:
	add	r7, pc
.LPIC17:
	add	r6, pc
	add	r5, sp, #36
	mov	r3, r6
	mov	r2, r7
.LPIC19:
	add	r1, pc
	mov	r0, r5
	bl	asprintf(PLT)
	ldr	r0, [sp, #36]
	bl	puts(PLT)
	ldr	r3, .L10+96
	ldr	r2, .L10+100
	add	r5, sp, #72
	mov	r0, r5
.LPIC21:
	add	r3, pc
.LPIC20:
	add	r2, pc
	movs	r1, #30
	str	r3, [sp]
	movs	r3, #12
	bl	swprintf(PLT)
	mov	r1, r0
	ldr	r0, .L10+104
	add	fp, sp, #60
	ldr	r10, .L10+108
.LPIC22:
	add	r0, pc
	bl	printf(PLT)
	ldr	r0, .L10+112
	mov	r1, r5
	add	r5, sp, #44
.LPIC23:
	add	r0, pc
.LPIC31:
	add	r10, pc
	bl	printf(PLT)
	bl	__errno_location(PLT)
	movs	r3, #2
	str	r3, [r0]
	ldr	r0, .L10+116
.LPIC24:
	add	r0, pc
	bl	printf(PLT)
	bl	__errno_location(PLT)
	movs	r3, #13
	str	r3, [r0]
	mov	r1, r9
	ldr	r0, .L10+120
	add	r9, sp, #56
.LPIC25:
	add	r0, pc
	bl	printf(PLT)
	ldr	r0, .L10+124
	mov	r2, r7
	mov	r1, r6
.LPIC28:
	add	r0, pc
	add	r6, sp, #48
	bl	printf(PLT)
	ldr	r1, .L10+128
	ldr	r0, .L10+132
	movs	r3, #1
	mov	r2, r5
	add	r7, sp, #52
.LPIC29:
	add	r1, pc
	str	r7, [sp]
	strd	r3, r3, [sp, #48]
.LPIC30:
	add	r0, pc
	str	r3, [r5]
	mov	r3, r6
	str	fp, [sp, #4]
	str	r4, [sp, #60]
	str	r4, [sp, #56]
	bl	sscanf(PLT)
	mov	r1, r0
	mov	r0, r10
	bl	printf(PLT)
	ldr	r3, [sp, #60]
	str	r3, [sp]
	ldr	r0, .L10+136
	ldrd	r2, r3, [sp, #48]
.LPIC32:
	add	r0, pc
	ldr	r1, [r5]
	bl	printf(PLT)
	ldr	r0, [r5]
	bl	free(PLT)
	ldr	r0, [sp, #48]
	bl	free(PLT)
	ldr	r0, [sp, #52]
	bl	free(PLT)
	ldr	r1, .L10+140
	ldr	r0, .L10+144
	mov	r3, r6
	mov	r2, r5
.LPIC33:
	add	r1, pc
.LPIC34:
	add	r0, pc
	bl	sscanf(PLT)
	mov	r1, r0
	mov	r0, r10
	bl	printf(PLT)
	ldr	r1, [r5]
	ldr	r0, .L10+148
	ldr	r6, [sp, #48]
	ldrb	r3, [r1, #2]	@ zero_extendqisi2
.LPIC36:
	add	r0, pc
	ldrb	r2, [r1, #1]	@ zero_extendqisi2
	ldrb	r1, [r1]	@ zero_extendqisi2
	str	r6, [sp]
	bl	printf(PLT)
	ldr	r1, .L10+152
	ldr	r0, .L10+156
	mov	r3, r7
	mov	r2, r9
.LPIC37:
	add	r1, pc
.LPIC38:
	add	r0, pc
	bl	sscanf(PLT)
	mov	r1, r0
	mov	r0, r10
	bl	printf(PLT)
	ldr	r0, [sp, #56]
	bl	wcslen(PLT)
	ldr	r2, [sp, #52]
	mov	r1, r0
	mov	r0, r8
	clz	r2, r2
	lsrs	r2, r2, #5
	bl	printf(PLT)
	movw	r0, #1001
	bl	malloc(PLT)
	mov	r2, r4
	subs	r4, r0, #1
	movw	ip, #60495
	movt	ip, 20164
	mov	r1, r4
	mov	lr, #26
.L5:
	umull	r6, r3, ip, r2
	lsrs	r3, r3, #3
	mls	r3, lr, r3, r2
	adds	r2, r2, #1
	cmp	r2, #1000
	add	r3, r3, #97
	strb	r3, [r1, #1]!
	bne	.L5
	ldr	r1, .L10+160
	movs	r3, #0
	mov	r2, r5
	strb	r3, [r0, #1000]
.LPIC41:
	add	r1, pc
	bl	sscanf(PLT)
	mov	r1, r0
	ldr	r0, .L10+164
.LPIC42:
	add	r0, pc
	bl	printf(PLT)
	ldr	r5, [r5]
	movs	r1, #1
	subs	r3, r5, #1
	add	r5, r5, #1000
.L6:
	ldrb	r0, [r3, #1]!	@ zero_extendqisi2
	ldrb	r2, [r4, #1]!	@ zero_extendqisi2
	cmp	r0, r2
	ite	ne
	movne	r1, #0
	andeq	r1, r1, #1
	cmp	r3, r5
	bne	.L6
	ldr	r0, .L10+168
	add	r5, sp, #68
	add	r4, sp, #64
	movs	r6, #0
.LPIC43:
	add	r0, pc
	bl	printf(PLT)
	ldr	r1, .L10+172
	ldr	r0, .L10+176
	mov	r3, r5
	mov	r2, r4
.LPIC44:
	add	r1, pc
.LPIC45:
	add	r0, pc
	strd	r6, r6, [sp, #64]
	bl	sscanf(PLT)
	mov	r1, r0
	ldr	r0, .L10+180
.LPIC46:
	add	r0, pc
	bl	printf(PLT)
	ldr	r0, .L10+184
	ldrd	r1, r2, [sp, #64]
.LPIC47:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r6
	add	sp, sp, #396
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L11:
	.align	3
.L10:
	.word	1413754129
	.word	1074340347
	.word	-1698910392
	.word	1048238066
	.word	.LC0-(.LPIC0+4)
	.word	.LC1-(.LPIC1+4)
	.word	.LC2-(.LPIC2+4)
	.word	.LC3-(.LPIC3+4)
	.word	.LC4-(.LPIC4+4)
	.word	.LC5-(.LPIC5+4)
	.word	.LC7-(.LPIC7+4)
	.word	.LC6-(.LPIC6+4)
	.word	.LC8-(.LPIC8+4)
	.word	.LC9-(.LPIC9+4)
	.word	.LC10-(.LPIC10+4)
	.word	.LC11-(.LPIC11+4)
	.word	.LC16-(.LPIC16+4)
	.word	.LC12-(.LPIC12+4)
	.word	.LC15-(.LPIC15+4)
	.word	.LC14-(.LPIC14+4)
	.word	.LC13-(.LPIC13+4)
	.word	.LC18-(.LPIC18+4)
	.word	.LC17-(.LPIC17+4)
	.word	.LC19-(.LPIC19+4)
	.word	.LC21-(.LPIC21+4)
	.word	.LC20-(.LPIC20+4)
	.word	.LC22-(.LPIC22+4)
	.word	.LC29-(.LPIC31+4)
	.word	.LC23-(.LPIC23+4)
	.word	.LC24-(.LPIC24+4)
	.word	.LC25-(.LPIC25+4)
	.word	.LC26-(.LPIC28+4)
	.word	.LC27-(.LPIC29+4)
	.word	.LC28-(.LPIC30+4)
	.word	.LC30-(.LPIC32+4)
	.word	.LC31-(.LPIC33+4)
	.word	.LC32-(.LPIC34+4)
	.word	.LC33-(.LPIC36+4)
	.word	.LC34-(.LPIC37+4)
	.word	.LC35-(.LPIC38+4)
	.word	.LC36-(.LPIC41+4)
	.word	.LC29-(.LPIC42+4)
	.word	.LC22-(.LPIC43+4)
	.word	.LC37-(.LPIC44+4)
	.word	.LC38-(.LPIC45+4)
	.word	.LC29-(.LPIC46+4)
	.word	.LC16-(.LPIC47+4)
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

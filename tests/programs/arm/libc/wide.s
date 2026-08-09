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
	.file	"wide.c"
	.text
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"read\000"
	.align	2
.LC1:
	.ascii	"none\000"
	.align	2
.LC2:
	.ascii	"C.UTF-8\000"
	.align	2
.LC3:
	.ascii	"%s\012\000"
	.align	2
.LC4:
	.ascii	"h\303\251llo \342\202\254 \360\237\230\200\000"
	.align	2
.LC5:
	.ascii	"%d %x %x %x\012\000"
	.align	2
.LC6:
	.ascii	"%d %s %d\012\000"
	.align	2
.LC7:
	.ascii	"\300\200\000"
	.align	2
.LC8:
	.ascii	"\355\240\200\000"
	.align	2
.LC9:
	.ascii	"\364\220\200\200\000"
	.align	2
.LC10:
	.ascii	"\342\202\000"
	.align	2
.LC11:
	.ascii	"%d %d %d %d\012\000"
	.align	2
.LC12:
	.ascii	"\342\000"
	.align	2
.LC13:
	.ascii	"%d\000"
	.align	2
.LC14:
	.ascii	"\202\254\000"
	.align	2
.LC15:
	.ascii	" %d %x\012\000"
	.align	2
.LC16:
	.ascii	"%d %d\012\000"
	.section	.rodata.str4.4,"aMS",%progbits,4
	.align	2
.LC17:
	.ascii	"o\000\000\000n\000\000\000e\000\000\000,\000\000\000"
	.ascii	" \000\000\000t\000\000\000w\000\000\000o\000\000\000"
	.ascii	"\000\000\000\000"
	.align	2
.LC18:
	.ascii	";\000\000\000t\000\000\000h\000\000\000r\000\000\000"
	.ascii	"e\000\000\000e\000\000\000\000\000\000\000"
	.align	2
.LC19:
	.ascii	",\000\000\000 \000\000\000;\000\000\000\000\000\000"
	.ascii	"\000"
	.section	.rodata.str1.4
	.align	2
.LC20:
	.ascii	"[%ls]\000"
	.section	.rodata.str4.4
	.align	2
.LC21:
	.ascii	"b\000\000\000\000\000\000\000"
	.align	2
.LC22:
	.ascii	"a\000\000\000b\000\000\000\000\000\000\000"
	.align	2
.LC23:
	.ascii	"a\000\000\000b\000\000\000c\000\000\000\000\000\000"
	.ascii	"\000"
	.align	2
.LC24:
	.ascii	"a\000\000\000b\000\000\000a\000\000\000b\000\000\000"
	.ascii	"\000\000\000\000"
	.align	2
.LC25:
	.ascii	"i\000\000\000n\000\000\000\000\000\000\000"
	.align	2
.LC26:
	.ascii	"n\000\000\000e\000\000\000e\000\000\000d\000\000\000"
	.ascii	"l\000\000\000e\000\000\000 \000\000\000i\000\000\000"
	.ascii	"n\000\000\000 \000\000\000h\000\000\000a\000\000\000"
	.ascii	"y\000\000\000\000\000\000\000"
	.section	.rodata.str1.4
	.align	2
.LC27:
	.ascii	" %d %d %ls %ls\012\000"
	.section	.rodata.str4.4
	.align	2
.LC28:
	.ascii	" \000\000\000-\000\000\0000\000\000\000x\000\000\000"
	.ascii	"1\000\000\000f\000\000\000z\000\000\000\000\000\000"
	.ascii	"\000"
	.align	2
.LC29:
	.ascii	"2\000\000\000.\000\000\0005\000\000\000e\000\000\000"
	.ascii	"3\000\000\000\000\000\000\000"
	.section	.rodata.str1.4
	.align	2
.LC30:
	.ascii	"%d %ls %g\012\000"
	.align	2
.LC31:
	.ascii	"%c %d\012\000"
	.section	.rodata.str4.4
	.align	2
.LC32:
	.ascii	"a\000\000\000\254 \000\000b\000\000\000\000\000\000"
	.ascii	"\000"
	.align	2
.LC33:
	.ascii	"\351\000\000\000\000\000\000\000"
	.section	.rodata.str1.4
	.align	2
.LC34:
	.ascii	"[%5ls|%-4lc|%.4ls|%.6ls|%S]\000"
	.section	.rodata.str4.4
	.align	2
.LC35:
	.ascii	"a\000\000\000\254 \000\000\254 \000\000\000\000\000"
	.ascii	"\000"
	.section	.rodata.str1.4
	.align	2
.LC36:
	.ascii	"\000"
	.align	2
.LC37:
	.ascii	"\303\251\000"
	.section	.rodata.str4.4
	.align	2
.LC38:
	.ascii	"[\000\000\000%\000\000\0005\000\000\000s\000\000\000"
	.ascii	"|\000\000\000%\000\000\000-\000\000\0004\000\000\000"
	.ascii	"l\000\000\000c\000\000\000|\000\000\000%\000\000\000"
	.ascii	".\000\000\0002\000\000\000l\000\000\000s\000\000\000"
	.ascii	"|\000\000\000%\000\000\000.\000\000\0003\000\000\000"
	.ascii	"s\000\000\000|\000\000\000%\000\000\0000\000\000\000"
	.ascii	"5\000\000\000d\000\000\000|\000\000\000%\000\000\000"
	.ascii	"l\000\000\000s\000\000\000]\000\000\000\000\000\000"
	.ascii	"\000"
	.align	2
.LC39:
	.ascii	"\254 \000\000\000\000\000\000"
	.section	.rodata.str1.4
	.align	2
.LC40:
	.ascii	"\303\251\303\251\303\251\303\251\000"
	.section	.rodata.str4.4
	.align	2
.LC41:
	.ascii	"\254 \000\000\254 \000\000\254 \000\000\000\000\000"
	.ascii	"\000"
	.section	.rodata.str1.4
	.align	2
.LC42:
	.ascii	" %d %ls\000"
	.section	.rodata.str4.4
	.align	2
.LC43:
	.ascii	"%\000\000\000d\000\000\000\000\000\000\000"
	.section	.rodata.str1.4
	.align	2
.LC44:
	.ascii	" %d\012\000"
	.section	.rodata.str4.4
	.align	2
.LC45:
	.ascii	"%\000\000\000d\000\000\000 \000\000\000%\000\000\000"
	.ascii	"2\000\000\000l\000\000\000s\000\000\000%\000\000\000"
	.ascii	"n\000\000\000%\000\000\000s\000\000\000 \000\000\000"
	.ascii	"%\000\000\000*\000\000\000c\000\000\000 \000\000\000"
	.ascii	"%\000\000\000i\000\000\000\000\000\000\000"
	.align	2
.LC46:
	.ascii	"1\000\000\0002\000\000\000 \000\000\000\254 \000\000"
	.ascii	"\254 \000\000\254 \000\000 \000\000\000x\000\000\000"
	.ascii	" \000\000\0000\000\000\000x\000\000\0001\000\000\000"
	.ascii	"f\000\000\000\000\000\000\000"
	.section	.rodata.str1.4
	.align	2
.LC47:
	.ascii	" %d %ls %d %s %d\012\000"
	.align	2
.LC48:
	.ascii	"%ls %l[a-b]\000"
	.align	2
.LC49:
	.ascii	"\303\251\303\250 abc\000"
	.align	2
.LC50:
	.ascii	" %x %x %d %ls\012\000"
	.align	2
.LC51:
	.ascii	"w\000"
	.align	2
.LC52:
	.ascii	"lasm-wide.txt\000"
	.section	.rodata.str4.4
	.align	2
.LC53:
	.ascii	"%\000\000\000l\000\000\000s\000\000\000 \000\000\000"
	.ascii	"%\000\000\000d\000\000\000 \000\000\000%\000\000\000"
	.ascii	"s\000\000\000\012\000\000\000\000\000\000\000"
	.align	2
.LC54:
	.ascii	"t\000\000\000w\000\000\000o\000\000\000\254 \000\000"
	.ascii	" \000\000\0008\000\000\000\000\000\000\000"
	.section	.rodata.str1.4
	.align	2
.LC55:
	.ascii	"r\000"
	.align	2
.LC56:
	.ascii	" %s %d %ls\000"
	.section	.rodata.str4.4
	.align	2
.LC57:
	.ascii	"%\000\000\000l\000\000\000s\000\000\000 \000\000\000"
	.ascii	"%\000\000\000d\000\000\000\000\000\000\000"
	.section	.rodata.str1.4
	.align	2
.LC58:
	.ascii	"%d %ls %d\000"
	.align	2
.LC59:
	.ascii	" %x\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 672
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r0, #6
	ldr	r1, .L12
	sub	sp, sp, #700
	mov	fp, #0
.LPIC2:
	add	r1, pc
	add	r5, sp, #184
	bl	setlocale(PLT)
	mov	r1, r0
	ldr	r0, .L12+4
	add	r6, sp, #36
	add	r7, sp, #56
.LPIC3:
	add	r0, pc
	bl	printf(PLT)
	ldr	r1, .L12+8
	movs	r2, #64
	mov	r0, r5
.LPIC4:
	add	r1, pc
	bl	mbstowcs(PLT)
	ldr	r2, [r5, #32]
	ldr	r3, [r5, #24]
	mov	r1, r0
	str	r2, [sp]
	str	r0, [r6]
	ldr	r0, .L12+12
	ldr	r2, [r5, #4]
.LPIC5:
	add	r0, pc
	bl	printf(PLT)
	movs	r2, #128
	mov	r1, r5
	mov	r0, r7
	bl	wcstombs(PLT)
	mov	r4, r0
	mov	r0, r5
	str	r4, [r6]
	bl	wcslen(PLT)
	mov	r3, r0
	ldr	r0, .L12+16
	mov	r1, r4
	mov	r2, r7
	add	r4, sp, #440
.LPIC6:
	add	r0, pc
	bl	printf(PLT)
	ldr	r1, .L12+20
	movs	r2, #2
	mov	r0, r4
.LPIC7:
	add	r1, pc
	bl	mbtowc(PLT)
	ldr	r1, .L12+24
	mov	r8, r0
	movs	r2, #3
.LPIC8:
	add	r1, pc
	mov	r0, r4
	bl	mbtowc(PLT)
	ldr	r1, .L12+28
	mov	r9, r0
	movs	r2, #4
.LPIC9:
	add	r1, pc
	mov	r0, r4
	bl	mbtowc(PLT)
	ldr	r1, .L12+32
	mov	r10, r0
	movs	r2, #2
.LPIC10:
	add	r1, pc
	mov	r0, r4
	bl	mbtowc(PLT)
	str	r0, [sp]
	ldr	r0, .L12+36
	mov	r3, r10
	mov	r2, r9
	mov	r1, r8
.LPIC11:
	add	r0, pc
	add	r8, sp, #48
	bl	printf(PLT)
	ldr	r1, .L12+40
	mov	r3, r8
	movs	r2, #1
.LPIC12:
	add	r1, pc
	mov	r0, r4
	mov	r10, #0
	strd	r10, [sp, #48]
	bl	mbrtowc(PLT)
	mov	r1, r0
	str	r0, [r6]
	ldr	r0, .L12+44
	ldr	r9, .L12+48
.LPIC13:
	add	r0, pc
	bl	printf(PLT)
	ldr	r1, .L12+52
	mov	r3, r8
	movs	r2, #2
.LPIC14:
	add	r1, pc
	mov	r0, r4
	bl	mbrtowc(PLT)
	mov	r1, r0
	str	r0, [r6]
.LPIC19:
	add	r9, pc
	ldr	r0, .L12+56
	ldr	r2, [r4]
.LPIC15:
	add	r0, pc
	bl	printf(PLT)
	movw	r1, #57343
	mov	r0, r7
	bl	wctomb(PLT)
	movw	r1, #2047
	mov	r8, r0
	str	r0, [r6]
	mov	r0, r7
	bl	wctomb(PLT)
	mov	r2, r0
	ldr	r0, .L12+60
	mov	r1, r8
	add	r8, sp, #32
.LPIC16:
	add	r0, pc
	bl	printf(PLT)
	ldr	r1, .L12+64
	mov	r0, r4
.LPIC17:
	add	r1, pc
	bl	wcscpy(PLT)
	ldr	r1, .L12+68
	mov	r0, r4
.LPIC18:
	add	r1, pc
	bl	wcscat(PLT)
	mov	r2, r8
	mov	r0, r4
	mov	r1, r9
	bl	wcstok(PLT)
	cbz	r0, .L2
	ldr	r10, .L12+72
	mov	r1, r0
.LPIC20:
	add	r10, pc
.L3:
	mov	r0, r10
	bl	printf(PLT)
	mov	r1, r9
	mov	r2, r8
	movs	r0, #0
	bl	wcstok(PLT)
	mov	r1, r0
	cmp	r0, #0
	bne	.L3
.L2:
	ldr	r1, .L12+76
	ldr	r0, .L12+80
.LPIC22:
	add	r1, pc
.LPIC23:
	add	r0, pc
	bl	wcscmp(PLT)
	mov	r9, r0
	ldr	r0, .L12+84
	movs	r1, #120
.LPIC24:
	add	r0, pc
	bl	wcschr(PLT)
	mov	fp, r0
	ldr	r0, .L12+88
	movs	r1, #97
.LPIC25:
	add	r0, pc
	bl	wcsrchr(PLT)
	ldr	r1, .L12+92
	mov	r10, r0
	ldr	r0, .L12+96
.LPIC26:
	add	r1, pc
.LPIC27:
	add	r0, pc
	bl	wcsstr(PLT)
	clz	r2, fp
	str	r0, [sp]
	mov	r3, r10
	ldr	r0, .L12+100
	lsr	r1, r9, #31
	lsrs	r2, r2, #5
	ldr	fp, .L12+104
.LPIC28:
	add	r0, pc
	add	r10, sp, #44
	bl	printf(PLT)
	ldr	r0, .L12+108
	movs	r2, #0
	mov	r1, r8
.LPIC29:
	add	r0, pc
.LPIC41:
	add	fp, pc
	bl	wcstol(PLT)
	mov	r9, r0
	str	r0, [r6]
	movs	r1, #0
	ldr	r0, .L12+112
	ldr	r8, [r8]
.LPIC30:
	add	r0, pc
	bl	wcstod(PLT)
	ldr	r0, .L12+116
	vstr.64	d0, [sp]
	mov	r2, r8
	mov	r1, r9
.LPIC31:
	add	r0, pc
	bl	printf(PLT)
	movs	r0, #113
	bl	towupper(PLT)
	mov	r8, r0
	movs	r0, #49
	ldr	r9, .L12+120
	bl	iswalpha(PLT)
	subs	r2, r0, #0
	ldr	r0, .L12+124
	it	ne
	movne	r2, #1
	mov	r1, r8
.LPIC37:
	add	r9, pc
.LPIC32:
	add	r0, pc
	add	r8, sp, #40
	bl	printf(PLT)
	ldr	r3, .L12+128
	ldr	r1, .L12+132
	movs	r2, #233
.LPIC36:
	add	r3, pc
	ldr	r0, .L12+136
	strd	r3, r5, [sp]
.LPIC34:
	add	r1, pc
	ldr	r3, .L12+140
.LPIC35:
	add	r0, pc
.LPIC33:
	add	r3, pc
	bl	printf(PLT)
	mov	r1, r0
	mov	r0, r9
	bl	printf(PLT)
	ldr	r0, .L12+144
.LPIC38:
	add	r0, pc
	bl	puts(PLT)
	ldr	r2, .L12+148
	ldr	r3, .L12+152
	movs	r1, #64
.LPIC42:
	add	r2, pc
	str	r2, [sp, #8]
	ldr	r2, .L12+156
.LPIC39:
	add	r3, pc
	mov	r0, r4
	str	fp, [sp, #16]
.LPIC43:
	add	r2, pc
	str	r2, [sp, #4]
	mvn	r2, #41
	str	r2, [sp, #12]
	movs	r2, #233
	str	r2, [sp]
	ldr	r2, .L12+160
	str	r3, [sp, #28]
.LPIC40:
	add	r2, pc
	bl	swprintf(PLT)
	mov	r1, r0
	mov	r0, r9
	bl	printf(PLT)
	mov	r0, r4
	bl	wcslen(PLT)
	mov	r1, r0
	ldr	r0, .L12+164
	mov	r2, r4
.LPIC45:
	add	r0, pc
	bl	printf(PLT)
	ldr	r2, .L12+168
	movw	r3, #12345
	movs	r1, #4
.LPIC46:
	add	r2, pc
	mov	r0, r4
	bl	swprintf(PLT)
	mov	r1, r0
	ldr	r0, .L12+172
.LPIC47:
	add	r0, pc
	bl	printf(PLT)
	ldr	r1, .L12+176
	ldr	r0, .L12+180
	mov	ip, #0
	mov	r3, r4
	mov	r2, r8
	strd	r6, r7, [sp]
.LPIC48:
	add	r1, pc
	str	r10, [sp, #8]
.LPIC49:
	add	r0, pc
	str	ip, [r8]
	str	ip, [sp, #44]
	bl	swscanf(PLT)
	mov	r1, r0
	mov	r0, r9
	bl	printf(PLT)
	ldr	r3, [sp, #44]
	str	r7, [sp]
	mov	r2, r4
	str	r3, [sp, #4]
	ldr	r0, .L12+184
	ldr	r3, [r6]
	ldr	r1, [r8]
.LPIC51:
	add	r0, pc
	bl	printf(PLT)
	ldr	r1, .L12+188
	ldr	r0, .L12+192
	mov	r3, r4
	mov	r2, r5
.LPIC52:
	add	r1, pc
.LPIC53:
	add	r0, pc
	bl	sscanf(PLT)
	mov	r1, r0
	mov	r0, r9
	bl	printf(PLT)
	mov	r0, r5
	ldrd	r7, r10, [r5]
	bl	wcslen(PLT)
	mov	r3, r0
	ldr	r0, .L12+196
	mov	r2, r10
	mov	r1, r7
.LPIC55:
	add	r0, pc
	ldr	r7, .L12+200
	str	r4, [sp]
	bl	printf(PLT)
	ldr	r1, .L12+204
.LPIC57:
	add	r7, pc
.LPIC56:
	add	r1, pc
	mov	r0, r7
	bl	fopen(PLT)
	ldr	r1, .L12+208
	ldr	r3, [sp, #28]
	mov	r2, fp
.LPIC59:
	add	r1, pc
	str	r3, [sp]
	movs	r3, #7
	mov	r10, r0
	bl	fwprintf(PLT)
	mov	r1, r0
	mov	r0, r9
	bl	printf(PLT)
	ldr	r0, .L12+212
	mov	r1, r10
.LPIC62:
	add	r0, pc
	bl	fputws(PLT)
	mov	r1, r10
	mov	r0, #128512
	bl	fputwc(PLT)
	mov	r0, r10
	bl	fclose(PLT)
	ldr	r1, .L12+216
	mov	r0, r7
.LPIC63:
	add	r1, pc
	bl	fopen(PLT)
	movs	r1, #64
	mov	r7, r0
	mov	r2, r0
	mov	r0, r4
	bl	fgetws(PLT)
	cmp	r0, #0
	beq	.L5
	ldr	r9, .L12+220
.LPIC0:
	add	r9, pc
.L4:
	mov	r0, r4
	bl	wcslen(PLT)
	mov	r2, r0
	ldr	r0, .L12+224
	mov	r3, r4
	mov	r1, r9
.LPIC65:
	add	r0, pc
	bl	printf(PLT)
	ldr	r1, .L12+228
	mov	r3, r8
	mov	r2, r5
.LPIC66:
	add	r1, pc
	mov	r0, r7
	bl	fwscanf(PLT)
	mov	r1, r0
	str	r0, [r6]
	mov	r2, r5
	ldr	r0, .L12+232
	ldr	r3, [r8]
.LPIC67:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r7
	bl	fgetwc(PLT)
	mov	r1, r0
	ldr	r0, .L12+236
	str	r1, [r6]
.LPIC68:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r7
	bl	fgetwc(PLT)
	sub	r1, r0, #-1
	clz	r1, r1
	ldr	r0, .L12+240
	lsrs	r1, r1, #5
.LPIC69:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r7
	bl	fclose(PLT)
	ldr	r0, .L12+244
.LPIC70:
	add	r0, pc
	bl	remove(PLT)
	movs	r0, #0
	add	sp, sp, #700
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L5:
	ldr	r9, .L12+248
.LPIC1:
	add	r9, pc
	b	.L4
.L13:
	.align	2
.L12:
	.word	.LC2-(.LPIC2+4)
	.word	.LC3-(.LPIC3+4)
	.word	.LC4-(.LPIC4+4)
	.word	.LC5-(.LPIC5+4)
	.word	.LC6-(.LPIC6+4)
	.word	.LC7-(.LPIC7+4)
	.word	.LC8-(.LPIC8+4)
	.word	.LC9-(.LPIC9+4)
	.word	.LC10-(.LPIC10+4)
	.word	.LC11-(.LPIC11+4)
	.word	.LC12-(.LPIC12+4)
	.word	.LC13-(.LPIC13+4)
	.word	.LC19-(.LPIC19+4)
	.word	.LC14-(.LPIC14+4)
	.word	.LC15-(.LPIC15+4)
	.word	.LC16-(.LPIC16+4)
	.word	.LC17-(.LPIC17+4)
	.word	.LC18-(.LPIC18+4)
	.word	.LC20-(.LPIC20+4)
	.word	.LC21-(.LPIC22+4)
	.word	.LC22-(.LPIC23+4)
	.word	.LC23-(.LPIC24+4)
	.word	.LC24-(.LPIC25+4)
	.word	.LC25-(.LPIC26+4)
	.word	.LC26-(.LPIC27+4)
	.word	.LC27-(.LPIC28+4)
	.word	.LC39-(.LPIC41+4)
	.word	.LC28-(.LPIC29+4)
	.word	.LC29-(.LPIC30+4)
	.word	.LC30-(.LPIC31+4)
	.word	.LC13-(.LPIC37+4)
	.word	.LC31-(.LPIC32+4)
	.word	.LC35-(.LPIC36+4)
	.word	.LC33-(.LPIC34+4)
	.word	.LC34-(.LPIC35+4)
	.word	.LC32-(.LPIC33+4)
	.word	.LC36-(.LPIC38+4)
	.word	.LC40-(.LPIC42+4)
	.word	.LC37-(.LPIC39+4)
	.word	.LC41-(.LPIC43+4)
	.word	.LC38-(.LPIC40+4)
	.word	.LC42-(.LPIC45+4)
	.word	.LC43-(.LPIC46+4)
	.word	.LC44-(.LPIC47+4)
	.word	.LC45-(.LPIC48+4)
	.word	.LC46-(.LPIC49+4)
	.word	.LC47-(.LPIC51+4)
	.word	.LC48-(.LPIC52+4)
	.word	.LC49-(.LPIC53+4)
	.word	.LC50-(.LPIC55+4)
	.word	.LC52-(.LPIC57+4)
	.word	.LC51-(.LPIC56+4)
	.word	.LC53-(.LPIC59+4)
	.word	.LC54-(.LPIC62+4)
	.word	.LC55-(.LPIC63+4)
	.word	.LC0-(.LPIC0+4)
	.word	.LC56-(.LPIC65+4)
	.word	.LC57-(.LPIC66+4)
	.word	.LC58-(.LPIC67+4)
	.word	.LC59-(.LPIC68+4)
	.word	.LC44-(.LPIC69+4)
	.word	.LC52-(.LPIC70+4)
	.word	.LC1-(.LPIC1+4)
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

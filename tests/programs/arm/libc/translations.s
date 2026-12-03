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
	.file	"translations.cpp"
	.text
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"%d files\000"
	.align	2
.LC1:
	.ascii	"one file\000"
	.align	2
.LC2:
	.ascii	"\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL6countsv, %function
_ZL6countsv:
	.fnstart
.LFB85:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	.save {r4, r5, r6, r7, r8, lr}
	ldr	r4, .L6
	ldr	r8, .L6+4
	ldr	r7, .L6+8
.LPIC0:
	add	r4, pc
.LPIC1:
	add	r8, pc
	add	r6, r4, #60
.LPIC2:
	add	r7, pc
.L2:
	ldr	r5, [r4], #4
	mov	r1, r8
	mov	r0, r7
	mov	r2, r5
	bl	ngettext(PLT)
	mov	r2, r5
	mov	r1, r0
	movs	r0, #2
	bl	__printf_chk(PLT)
	movs	r0, #124
	bl	putchar(PLT)
	cmp	r4, r6
	bne	.L2
	ldr	r0, .L6+12
	pop	{r4, r5, r6, r7, r8, lr}
.LPIC3:
	add	r0, pc
	b	puts(PLT)
.L7:
	.align	2
.L6:
	.word	.LANCHOR0-(.LPIC0+4)
	.word	.LC0-(.LPIC1+4)
	.word	.LC1-(.LPIC2+4)
	.word	.LC2-(.LPIC3+4)
	.fnend
	.size	_ZL6countsv, .-_ZL6countsv
	.section	.rodata.str1.4
	.align	2
.LC3:
	.ascii	"%s/%s\000"
	.align	2
.LC4:
	.ascii	"%s/%s/%s\000"
	.align	2
.LC5:
	.ascii	"%s/%s/%s/%s.mo\000"
	.align	2
.LC6:
	.ascii	"tool\000"
	.align	2
.LC7:
	.ascii	"w\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL9cataloguePKcS0_S0_S0_PK4textii.constprop.0, %function
_ZL9cataloguePKcS0_S0_S0_PK4textii.constprop.0:
	.fnstart
.LFB87:
	@ args = 8, pretend = 0, frame = 248
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r6, r1
	movw	r1, #493
	.pad #268
	sub	sp, sp, #268
	mov	r4, r0
	mov	r9, r2
	mov	r7, r3
	add	r5, sp, #64
	ldr	r8, [sp, #304]
	bl	mkdir(PLT)
	ldr	r3, .L37
	movs	r2, #200
	movs	r1, #2
	strd	r4, r6, [sp]
.LPIC4:
	add	r3, pc
	mov	r0, r5
	bl	__sprintf_chk(PLT)
	movw	r1, #493
	mov	r0, r5
	bl	mkdir(PLT)
	ldr	r3, .L37+4
	movs	r2, #200
	movs	r1, #2
.LPIC5:
	add	r3, pc
	strd	r6, r9, [sp, #4]
	str	r4, [sp]
	mov	r0, r5
	bl	__sprintf_chk(PLT)
	movw	r1, #493
	mov	r0, r5
	bl	mkdir(PLT)
	ldr	r3, .L37+8
	ldr	r2, .L37+12
	movs	r1, #2
.LPIC6:
	add	r3, pc
	strd	r6, r9, [sp, #4]
.LPIC7:
	add	r2, pc
	str	r4, [sp]
	str	r2, [sp, #12]
	mov	r0, r5
	movs	r2, #200
	bl	__sprintf_chk(PLT)
	ldr	r1, .L37+16
	mov	r0, r5
.LPIC8:
	add	r1, pc
	bl	fopen64(PLT)
	movs	r2, #0
	str	r2, [sp, #56]
	lsl	r3, r8, #3
	str	r2, [sp, #40]
	adds	r3, r3, #28
	ldr	r2, [sp, #308]
	mov	r9, r0
	str	r8, [sp, #44]
	add	r0, sp, #36
	lsl	r8, r8, #4
	str	r3, [sp, #52]
	movs	r3, #28
	str	r3, [sp, #48]
	add	r4, r8, r3
	movw	r3, #4830
	movt	r3, 38148
	str	r4, [sp, #60]
	str	r3, [sp, #36]
	mov	r3, r0
	cbnz	r2, .L10
.L9:
	adds	r3, r3, #4
	cmp	r3, r5
	bne	.L9
.L11:
	mov	r3, r9
	movs	r2, #7
	movs	r1, #4
	add	r8, r8, r7
	bl	fwrite(PLT)
	mov	r10, #0
	str	r7, [sp, #20]
	add	fp, sp, #28
	str	r7, [sp, #16]
	mov	r6, r10
	ldr	r7, [sp, #308]
.L12:
	ldr	r5, [sp, #16]
	mov	r10, r7
	mov	r7, r6
.L16:
	cbz	r7, .L13
	ldr	r6, [r5, #12]
.L14:
	mov	ip, r4
	mov	lr, r6
	cmp	r10, #0
	beq	.L15
	rev	ip, r4
	rev	lr, r6
.L15:
	mov	r3, r9
	movs	r2, #2
	movs	r1, #4
	mov	r0, fp
	adds	r4, r4, #1
	adds	r5, r5, #16
	strd	lr, ip, [sp, #28]
	add	r4, r4, r6
	bl	fwrite(PLT)
	cmp	r5, r8
	bne	.L16
	mov	r6, r7
	mov	r7, r10
	cbnz	r6, .L22
	movs	r6, #1
	b	.L12
.L10:
	ldr	r2, [r3]
	rev	r2, r2
	str	r2, [r3], #4
	cmp	r3, r5
	beq	.L11
	ldr	r2, [r3]
	rev	r2, r2
	str	r2, [r3], #4
	cmp	r3, r5
	bne	.L10
	b	.L11
.L13:
	ldr	r6, [r5, #8]
	b	.L14
.L22:
	mov	r10, r6
	movs	r3, #0
	ldrd	r7, r6, [sp, #16]
.L17:
	cbz	r3, .L36
.L18:
	ldr	r2, [r6, #12]
	movs	r1, #1
	ldr	r0, [r6, #4]
	mov	r3, r9
	add	r2, r2, r1
	adds	r6, r6, #16
	bl	fwrite(PLT)
	cmp	r6, r8
	bne	.L18
	mov	r0, r9
	bl	fclose(PLT)
	add	sp, sp, #268
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L36:
	mov	r4, r7
.L20:
	ldr	r2, [r4, #8]
	movs	r1, #1
	ldr	r0, [r4], #16
	mov	r3, r9
	add	r2, r2, r1
	bl	fwrite(PLT)
	cmp	r4, r8
	bne	.L20
	mov	r3, r10
	b	.L17
.L38:
	.align	2
.L37:
	.word	.LC3-(.LPIC4+4)
	.word	.LC4-(.LPIC5+4)
	.word	.LC5-(.LPIC6+4)
	.word	.LC6-(.LPIC7+4)
	.word	.LC7-(.LPIC8+4)
	.fnend
	.size	_ZL9cataloguePKcS0_S0_S0_PK4textii.constprop.0, .-_ZL9cataloguePKcS0_S0_S0_PK4textii.constprop.0
	.section	.rodata.str1.4
	.align	2
.LC8:
	.ascii	"a set\000"
	.align	2
.LC9:
	.ascii	"no set\000"
	.align	2
.LC10:
	.ascii	"LC_MESSAGES\000"
	.align	2
.LC11:
	.ascii	"fr\000"
	.align	2
.LC12:
	.ascii	"texts\000"
	.align	2
.LC13:
	.ascii	"fr_CA\000"
	.align	2
.LC14:
	.ascii	"LC_TIME\000"
	.align	2
.LC15:
	.ascii	"pl.utf8\000"
	.align	2
.LC16:
	.ascii	"sl_SI\000"
	.align	2
.LC17:
	.ascii	"others\000"
	.align	2
.LC18:
	.ascii	"%s, \000"
	.align	2
.LC19:
	.ascii	"%s \000"
	.align	2
.LC20:
	.ascii	"UTF-8\000"
	.align	2
.LC21:
	.ascii	"Open\000"
	.align	2
.LC22:
	.ascii	"%d %s\012\000"
	.align	2
.LC23:
	.ascii	"fr_FR.UTF-8\000"
	.align	2
.LC24:
	.ascii	"no French\000"
	.align	2
.LC25:
	.ascii	"Close\000"
	.align	2
.LC26:
	.ascii	"Good \"day\"\012\000"
	.align	2
.LC27:
	.ascii	"%s, %s, %s%d\012\000"
	.align	2
.LC28:
	.ascii	"none\000"
	.align	2
.LC29:
	.ascii	"%s, %s, %s\012\000"
	.align	2
.LC30:
	.ascii	"door\004Open\000"
	.align	2
.LC31:
	.ascii	"Plural-Forms\000"
	.align	2
.LC32:
	.ascii	"%d\012\000"
	.align	2
.LC33:
	.ascii	"many\000"
	.align	2
.LC34:
	.ascii	"one\000"
	.align	2
.LC35:
	.ascii	"fr_CA.UTF-8\000"
	.align	2
.LC36:
	.ascii	"no Canadian French\000"
	.align	2
.LC37:
	.ascii	"%s, %s\000"
	.align	2
.LC38:
	.ascii	"pl_PL.UTF-8\000"
	.align	2
.LC39:
	.ascii	"no Polish\000"
	.align	2
.LC40:
	.ascii	"sl_SI.UTF-8\000"
	.align	2
.LC41:
	.ascii	"no Slovene\000"
	.align	2
.LC42:
	.ascii	"xx:pl:sl_SI:fr\000"
	.align	2
.LC43:
	.ascii	"LANGUAGE\000"
	.align	2
.LC44:
	.ascii	"%s, %s, %s\000"
	.align	2
.LC45:
	.ascii	"C:fr\000"
	.align	2
.LC46:
	.ascii	"C\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	.fnstart
.LFB86:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, lr}
	movs	r3, #5
	ldr	r8, .L53
	.pad #8
	sub	sp, sp, #8
	ldr	r6, .L53+4
	ldr	r9, .L53+8
.LPIC11:
	add	r8, pc
	ldr	r5, .L53+12
.LPIC12:
	add	r6, pc
.LPIC13:
	add	r9, pc
	movs	r4, #0
.LPIC14:
	add	r5, pc
	mov	r2, r6
	mov	r1, r9
	mov	r0, r5
	strd	r3, r4, [sp]
	mov	r3, r8
	bl	_ZL9cataloguePKcS0_S0_S0_PK4textii.constprop.0(PLT)
	ldr	r1, .L53+16
	add	r10, r8, #80
	movs	r7, #2
	mov	r2, r6
.LPIC17:
	add	r1, pc
	mov	r3, r10
	mov	r0, r5
	str	r4, [sp, #4]
	str	r7, [sp]
	bl	_ZL9cataloguePKcS0_S0_S0_PK4textii.constprop.0(PLT)
	ldr	r2, .L53+20
	add	r3, r8, #112
	mov	r1, r9
.LPIC20:
	add	r2, pc
	mov	r0, r5
	strd	r7, r4, [sp]
	bl	_ZL9cataloguePKcS0_S0_S0_PK4textii.constprop.0(PLT)
	ldr	r1, .L53+24
	mov	r2, r6
	movs	r3, #1
.LPIC25:
	add	r1, pc
	mov	r0, r5
	str	r3, [sp, #4]
	add	r3, r8, #144
	str	r7, [sp]
	bl	_ZL9cataloguePKcS0_S0_S0_PK4textii.constprop.0(PLT)
	ldr	r1, .L53+28
	add	r3, r8, #176
	movs	r2, #3
.LPIC29:
	add	r1, pc
	mov	r0, r5
	str	r2, [sp]
	mov	r2, r6
	str	r4, [sp, #4]
	bl	_ZL9cataloguePKcS0_S0_S0_PK4textii.constprop.0(PLT)
	ldr	r0, .L53+32
	ldr	r8, .L53+36
	mov	r3, r10
	mov	r2, r6
	mov	r1, r9
.LPIC34:
	add	r0, pc
	ldr	r6, .L53+40
	strd	r7, r4, [sp]
.LPIC35:
	add	r8, pc
	bl	_ZL9cataloguePKcS0_S0_S0_PK4textii.constprop.0(PLT)
	mov	r0, r4
.LPIC36:
	add	r6, pc
	bl	textdomain(PLT)
	mov	r1, r8
	mov	r2, r0
	mov	r0, r7
	bl	__printf_chk(PLT)
	mov	r1, r4
	mov	r0, r6
	bl	bindtextdomain(PLT)
	bl	puts(PLT)
	mov	r1, r5
	mov	r0, r6
	bl	bindtextdomain(PLT)
	mov	r1, r8
	mov	r2, r0
	mov	r0, r7
	bl	__printf_chk(PLT)
	mov	r1, r4
	mov	r0, r6
	bl	bindtextdomain(PLT)
	bl	puts(PLT)
	mov	r0, r6
	bl	textdomain(PLT)
	mov	r1, r8
	mov	r2, r0
	mov	r0, r7
	bl	__printf_chk(PLT)
	mov	r0, r4
	bl	textdomain(PLT)
	bl	puts(PLT)
	mov	r1, r4
	mov	r0, r6
	bl	bind_textdomain_codeset(PLT)
	cmp	r0, #0
	beq	.L46
	ldr	r2, .L53+44
.LPIC9:
	add	r2, pc
.L40:
	ldr	r1, .L53+48
	movs	r0, #2
	ldr	r4, .L53+52
.LPIC44:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldr	r1, .L53+56
	ldr	r0, .L53+60
.LPIC47:
	add	r4, pc
.LPIC45:
	add	r1, pc
.LPIC46:
	add	r0, pc
	bl	bind_textdomain_codeset(PLT)
	bl	puts(PLT)
	mov	r0, r4
	bl	gettext(PLT)
	mov	r5, r0
	mov	r0, r4
	bl	gettext(PLT)
	subs	r2, r5, r4
	ldr	r1, .L53+64
	clz	r2, r2
	mov	r3, r0
	movs	r0, #2
.LPIC50:
	add	r1, pc
	lsrs	r2, r2, #5
	bl	__printf_chk(PLT)
	bl	_ZL6countsv(PLT)
	ldr	r1, .L53+68
	movs	r0, #6
.LPIC51:
	add	r1, pc
	bl	setlocale(PLT)
	cmp	r0, #0
	beq	.L49
.L41:
	bl	__errno_location(PLT)
	ldr	r4, .L53+72
	mov	r5, r0
	movs	r3, #5
.LPIC53:
	add	r4, pc
	mov	r0, r4
	str	r3, [r5]
	bl	gettext(PLT)
	mov	r6, r0
	ldr	r0, .L53+76
.LPIC54:
	add	r0, pc
	bl	gettext(PLT)
	mov	r7, r0
	ldr	r0, .L53+80
.LPIC55:
	add	r0, pc
	bl	gettext(PLT)
	ldr	r1, [r5]
	str	r1, [sp, #4]
	mov	r2, r6
	ldr	r1, .L53+84
	mov	r3, r7
	ldr	r5, .L53+88
.LPIC56:
	add	r1, pc
	str	r0, [sp]
.LPIC58:
	add	r5, pc
	movs	r0, #2
	bl	__printf_chk(PLT)
	mov	r1, r4
	mov	r0, r5
	bl	dgettext(PLT)
	mov	r6, r0
	ldr	r0, .L53+92
	mov	r1, r4
.LPIC60:
	add	r0, pc
	bl	dgettext(PLT)
	mov	r1, r4
	mov	r3, r0
	movs	r2, #2
	mov	r0, r5
	mov	r4, r3
	bl	dcgettext(PLT)
	ldr	r1, .L53+96
	mov	r3, r4
	mov	r2, r6
.LPIC63:
	add	r1, pc
	mov	r5, r0
	movs	r0, #2
	str	r5, [sp]
	bl	__printf_chk(PLT)
	ldr	r0, .L53+100
	ldr	r4, .L53+104
.LPIC64:
	add	r0, pc
	bl	gettext(PLT)
.LPIC65:
	add	r4, pc
	bl	puts(PLT)
	mov	r0, r4
	bl	gettext(PLT)
	mov	r2, r0
	cbz	r0, .L42
	mov	r0, r4
	bl	gettext(PLT)
	ldr	r1, .L53+108
.LPIC67:
	add	r1, pc
	bl	strstr(PLT)
	subs	r2, r0, #0
	it	ne
	movne	r2, #1
.L42:
	ldr	r1, .L53+112
	movs	r0, #2
.LPIC68:
	add	r1, pc
	bl	__printf_chk(PLT)
	bl	_ZL6countsv(PLT)
	ldr	r2, .L53+116
	ldr	r1, .L53+120
	movs	r3, #2
	ldr	r0, .L53+124
.LPIC69:
	add	r2, pc
.LPIC70:
	add	r1, pc
.LPIC71:
	add	r0, pc
	bl	dngettext(PLT)
	bl	puts(PLT)
	ldr	r1, .L53+128
	movs	r0, #5
.LPIC72:
	add	r1, pc
	bl	setlocale(PLT)
	cmp	r0, #0
	beq	.L50
.L43:
	ldr	r0, .L53+132
.LPIC74:
	add	r0, pc
	bl	gettext(PLT)
	mov	r4, r0
	ldr	r0, .L53+136
.LPIC75:
	add	r0, pc
	bl	gettext(PLT)
	ldr	r1, .L53+140
	mov	r3, r0
	mov	r2, r4
.LPIC76:
	add	r1, pc
	movs	r0, #2
	bl	__printf_chk(PLT)
	ldr	r1, .L53+144
	movs	r0, #5
.LPIC77:
	add	r1, pc
	bl	setlocale(PLT)
	cmp	r0, #0
	beq	.L51
.L44:
	bl	_ZL6countsv(PLT)
	ldr	r1, .L53+148
	movs	r0, #5
.LPIC79:
	add	r1, pc
	bl	setlocale(PLT)
	cmp	r0, #0
	beq	.L52
.L45:
	ldr	r6, .L53+152
	bl	_ZL6countsv(PLT)
	ldr	r5, .L53+156
	movs	r2, #1
	ldr	r1, .L53+160
.LPIC82:
	add	r6, pc
	ldr	r7, .L53+164
.LPIC83:
	add	r5, pc
.LPIC81:
	add	r1, pc
	mov	r0, r6
	bl	setenv(PLT)
.LPIC84:
	add	r7, pc
	mov	r1, r5
	movs	r0, #5
	bl	setlocale(PLT)
	mov	r0, r7
	bl	gettext(PLT)
	mov	r4, r0
	ldr	r0, .L53+168
.LPIC85:
	add	r0, pc
	bl	gettext(PLT)
	mov	r8, r0
	ldr	r0, .L53+172
.LPIC86:
	add	r0, pc
	bl	gettext(PLT)
	ldr	r1, .L53+176
	mov	r3, r8
	mov	r2, r4
.LPIC87:
	add	r1, pc
	str	r0, [sp]
	movs	r0, #2
	ldr	r8, .L53+180
	bl	__printf_chk(PLT)
	ldr	r4, .L53+184
	bl	_ZL6countsv(PLT)
	ldr	r1, .L53+188
	movs	r2, #1
.LPIC91:
	add	r4, pc
.LPIC90:
	add	r8, pc
.LPIC88:
	add	r1, pc
	mov	r0, r6
	bl	setenv(PLT)
	mov	r1, r8
	mov	r0, r4
	bl	bindtextdomain(PLT)
	ldr	r1, .L53+192
	mov	r0, r4
.LPIC92:
	add	r1, pc
	bl	bindtextdomain(PLT)
	mov	r1, r5
	movs	r0, #5
	bl	setlocale(PLT)
	mov	r0, r7
	bl	gettext(PLT)
	bl	puts(PLT)
	mov	r0, r6
	bl	unsetenv(PLT)
	mov	r1, r5
	movs	r0, #5
	bl	setlocale(PLT)
	mov	r1, r8
	mov	r0, r4
	bl	bindtextdomain(PLT)
	mov	r0, r7
	bl	gettext(PLT)
	bl	puts(PLT)
	ldr	r1, .L53+196
	movs	r0, #6
.LPIC101:
	add	r1, pc
	bl	setlocale(PLT)
	mov	r0, r7
	bl	gettext(PLT)
	bl	puts(PLT)
	movs	r0, #0
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L46:
	ldr	r2, .L53+200
.LPIC10:
	add	r2, pc
	b	.L40
.L52:
	ldr	r0, .L53+204
.LPIC80:
	add	r0, pc
	bl	puts(PLT)
	b	.L45
.L49:
	ldr	r0, .L53+208
.LPIC52:
	add	r0, pc
	bl	puts(PLT)
	b	.L41
.L50:
	ldr	r0, .L53+212
.LPIC73:
	add	r0, pc
	bl	puts(PLT)
	b	.L43
.L51:
	ldr	r0, .L53+216
.LPIC78:
	add	r0, pc
	bl	puts(PLT)
	b	.L44
.L54:
	.align	2
.L53:
	.word	.LANCHOR1-(.LPIC11+4)
	.word	.LC10-(.LPIC12+4)
	.word	.LC11-(.LPIC13+4)
	.word	.LC12-(.LPIC14+4)
	.word	.LC13-(.LPIC17+4)
	.word	.LC14-(.LPIC20+4)
	.word	.LC15-(.LPIC25+4)
	.word	.LC16-(.LPIC29+4)
	.word	.LC17-(.LPIC34+4)
	.word	.LC18-(.LPIC35+4)
	.word	.LC6-(.LPIC36+4)
	.word	.LC8-(.LPIC9+4)
	.word	.LC19-(.LPIC44+4)
	.word	.LC21-(.LPIC47+4)
	.word	.LC20-(.LPIC45+4)
	.word	.LC6-(.LPIC46+4)
	.word	.LC22-(.LPIC50+4)
	.word	.LC23-(.LPIC51+4)
	.word	.LC21-(.LPIC53+4)
	.word	.LC25-(.LPIC54+4)
	.word	.LC26-(.LPIC55+4)
	.word	.LC27-(.LPIC56+4)
	.word	.LC6-(.LPIC58+4)
	.word	.LC28-(.LPIC60+4)
	.word	.LC29-(.LPIC63+4)
	.word	.LC30-(.LPIC64+4)
	.word	.LC2-(.LPIC65+4)
	.word	.LC31-(.LPIC67+4)
	.word	.LC32-(.LPIC68+4)
	.word	.LC33-(.LPIC69+4)
	.word	.LC34-(.LPIC70+4)
	.word	.LC28-(.LPIC71+4)
	.word	.LC35-(.LPIC72+4)
	.word	.LC21-(.LPIC74+4)
	.word	.LC26-(.LPIC75+4)
	.word	.LC37-(.LPIC76+4)
	.word	.LC38-(.LPIC77+4)
	.word	.LC40-(.LPIC79+4)
	.word	.LC43-(.LPIC82+4)
	.word	.LC23-(.LPIC83+4)
	.word	.LC42-(.LPIC81+4)
	.word	.LC21-(.LPIC84+4)
	.word	.LC25-(.LPIC85+4)
	.word	.LC26-(.LPIC86+4)
	.word	.LC44-(.LPIC87+4)
	.word	.LC17-(.LPIC90+4)
	.word	.LC6-(.LPIC91+4)
	.word	.LC45-(.LPIC88+4)
	.word	.LC12-(.LPIC92+4)
	.word	.LC46-(.LPIC101+4)
	.word	.LC9-(.LPIC10+4)
	.word	.LC41-(.LPIC80+4)
	.word	.LC24-(.LPIC52+4)
	.word	.LC36-(.LPIC73+4)
	.word	.LC39-(.LPIC78+4)
	.fnend
	.size	main, .-main
	.section	.rodata.str1.4
	.align	2
.LC47:
	.ascii	"Content-Type: text/plain; charset=UTF-8\012\000"
	.align	2
.LC48:
	.ascii	"Heure\000"
	.align	2
.LC49:
	.ascii	"Ouvrir (CA)\000"
	.align	2
.LC50:
	.ascii	"Content-Type: text/plain; charset=UTF-8\012Plural-F"
	.ascii	"orms: nplurals=4; plural=(n%100==1 ? 1 : n%100==2 ?"
	.ascii	" 2 : n%100==3 || n%100==4 ? 3 : 0);\012\000"
	.align	2
.LC51:
	.ascii	"Zapri\000"
	.align	2
.LC54:
	.ascii	"Content-Type: text/plain; charset=UTF-8\012Plural-F"
	.ascii	"orms: nplurals=3; plural=(n==1 ? 0 : n%10>=2 && n%1"
	.ascii	"0<=4 && (n%100<10 || n%100>=20) ? 1 : 2);\012\000"
	.align	2
.LC56:
	.ascii	"Content-Type: text/plain; charset=UTF-8\012Plural-F"
	.ascii	"orms: nplurals=2; plural=(n > 1);\012\000"
	.align	2
.LC57:
	.ascii	"Bonne \"journ\303\251e\"\012\000"
	.align	2
.LC58:
	.ascii	"Ouvrir\000"
	.align	2
.LC59:
	.ascii	"Ouverte\000"
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	_ZZL6countsvE3all, %object
	.size	_ZZL6countsvE3all, 60
_ZZL6countsvE3all:
	.word	0
	.word	1
	.word	2
	.word	3
	.word	4
	.word	5
	.word	11
	.word	12
	.word	21
	.word	22
	.word	25
	.word	101
	.word	103
	.word	112
	.word	122
.LC52:
	.ascii	"one file\000%d files\000"
	.space	2
.LC53:
	.ascii	"%d datotek\000%d datoteka\000%d datoteki\000%d dato"
	.ascii	"teke\000"
	.space	1
.LC55:
	.ascii	"plik\000%d pliki\000%d plik\303\263w\000"
	.space	3
.LC60:
	.ascii	"un fichier\000%d fichiers\000"
	.section	.data.rel.ro.local,"aw"
	.align	2
	.set	.LANCHOR1,. + 0
	.type	_ZL6french, %object
	.size	_ZL6french, 80
_ZL6french:
	.word	.LC2
	.word	.LC56
	.word	0
	.word	82
	.word	.LC26
	.word	.LC57
	.word	11
	.word	17
	.word	.LC21
	.word	.LC58
	.word	4
	.word	6
	.word	.LC30
	.word	.LC59
	.word	9
	.word	7
	.word	.LC52
	.word	.LC60
	.word	17
	.word	22
	.type	_ZL8canadian, %object
	.size	_ZL8canadian, 32
_ZL8canadian:
	.word	.LC2
	.word	.LC47
	.word	0
	.word	40
	.word	.LC21
	.word	.LC49
	.word	4
	.word	11
	.type	_ZL5times, %object
	.size	_ZL5times, 32
_ZL5times:
	.word	.LC2
	.word	.LC47
	.word	0
	.word	40
	.word	.LC21
	.word	.LC48
	.word	4
	.word	5
	.type	_ZL6polish, %object
	.size	_ZL6polish, 32
_ZL6polish:
	.word	.LC2
	.word	.LC54
	.word	0
	.word	141
	.word	.LC52
	.word	.LC55
	.word	17
	.word	24
	.type	_ZL7slovene, %object
	.size	_ZL7slovene, 48
_ZL7slovene:
	.word	.LC2
	.word	.LC50
	.word	0
	.word	135
	.word	.LC25
	.word	.LC51
	.word	5
	.word	5
	.word	.LC52
	.word	.LC53
	.word	17
	.word	46
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

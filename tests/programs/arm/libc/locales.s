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
	.file	"locales.c"
	.text
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"== %s\012\000"
	.align	2
.LC1:
	.ascii	"%.2f %8.3e %a %g|\000"
	.align	2
.LC2:
	.ascii	"%'d|%'15d|%'-15d|%'015d|%'.9d|%'llu|\000"
	.align	2
.LC3:
	.ascii	"%'.2f|%'16.2f|%'016.2f|%'.0f|%'g|%'.9g\012\000"
	.section	.rodata.str4.4,"aMS",%progbits,4
	.align	2
.LC4:
	.ascii	"%\000\000\000'\000\000\0001\000\000\0002\000\000\000"
	.ascii	"d\000\000\000|\000\000\000%\000\000\000'\000\000\000"
	.ascii	"0\000\000\0001\000\000\0004\000\000\000d\000\000\000"
	.ascii	"|\000\000\000%\000\000\000.\000\000\0001\000\000\000"
	.ascii	"f\000\000\000\000\000\000\000"
	.section	.rodata.str1.4
	.align	2
.LC5:
	.ascii	"%ls|\000"
	.align	2
.LC6:
	.ascii	"%'d %'.3f\000"
	.align	2
.LC7:
	.ascii	"%'d %'lf\000"
	.align	2
.LC8:
	.ascii	"%d \000"
	.align	2
.LC9:
	.ascii	"%d %.3f|\000"
	.align	2
.LC10:
	.ascii	"-12%s5e2x\000"
	.align	2
.LC11:
	.ascii	"%g %s|\000"
	.align	2
.LC12:
	.ascii	"%g %d|\000"
	.align	2
.LC13:
	.ascii	"%'d%39s\000"
	.align	2
.LC14:
	.ascii	"1,23,456.5 1.234\000"
	.align	2
.LC15:
	.ascii	"%d %d %s|\000"
	.align	2
.LC16:
	.ascii	"%Id|%'I14d|%I06d|%I.2f|%'I012.1f|\000"
	.align	2
.LC17:
	.ascii	"%Id %If\000"
	.align	2
.LC18:
	.ascii	"\340\245\252\340\245\250 \340\245\247.\340\245\253\000"
	.align	2
.LC19:
	.ascii	"%d\012\000"
	.align	2
.LC20:
	.ascii	"none\000"
	.align	2
.LC21:
	.ascii	"%ld %s;\000"
	.align	2
.LC22:
	.ascii	"\000"
	.align	2
.LC23:
	.ascii	"%s,\000"
	.align	2
.LC24:
	.ascii	"%c|%x|%X|%r|%p|%P|%A %a %B %b %^b %#p|%12A|%OB %Ob\000"
	.align	2
.LC25:
	.ascii	"%Ec|%Ex|%EX|%EC|%Ey|%EY|%-Ey|%-EY|%Od|%Om|%Oy|%OH|%"
	.ascii	"5OM|%Ed|%OY\000"
	.align	2
.LC26:
	.ascii	"%s\000"
	.align	2
.LC27:
	.ascii	"%s;\000"
	.align	2
.LC28:
	.ascii	"title\000"
	.align	2
.LC29:
	.ascii	"TITLE\000"
	.align	2
.LC30:
	.ascii	"nAME\000"
	.align	2
.LC31:
	.ascii	"Name\000"
	.align	2
.LC32:
	.ascii	"%x %x %d %d\012\000"
	.align	2
.LC33:
	.ascii	"%s \000"
	.align	2
.LC34:
	.ascii	"C\000"
	.align	2
.LC35:
	.ascii	"de_DE.UTF-8\000"
	.align	2
.LC36:
	.ascii	"sv_SE.utf8\000"
	.align	2
.LC37:
	.ascii	"%s %s\012\000"
	.align	2
.LC38:
	.ascii	"\303\244\000"
	.align	2
.LC39:
	.ascii	"z\000"
	.align	2
.LC40:
	.ascii	"%.1f %d %s\012\000"
	.align	2
.LC41:
	.ascii	"%.1f %d\012\000"
	.align	2
.LC42:
	.ascii	"LC_CTYPE=C;LC_TIME=C\000"
	.align	2
.LC43:
	.ascii	"LC_ALL\000"
	.align	2
.LC44:
	.ascii	"fr_FR.UTF-8\000"
	.align	2
.LC45:
	.ascii	"LANG\000"
	.align	2
.LC46:
	.ascii	"en_US.UTF-8\000"
	.align	2
.LC47:
	.ascii	"LC_NUMERIC\000"
	.align	2
.LC48:
	.ascii	"%s\012\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 1208
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movw	r2, #52145
	movt	r2, 116
	vpush.64	{d8}
	subw	sp, sp, #1252
	ldr	r3, .L49+64
	add	fp, sp, #448
	movw	ip, #54919
	movt	ip, 18
.LPIC0:
	add	r3, pc
	str	r2, [sp, #72]
	movw	r2, #722
	movt	r2, 18838
	str	r2, [sp, #76]
	subs	r2, r3, #4
	adds	r3, r3, #48
	str	r3, [sp, #68]
	ldr	r3, .L49+68
	movw	lr, #10617
	movt	lr, 65517
	str	r2, [sp, #56]
.LPIC23:
	add	r3, pc
	str	fp, [sp, #44]
	str	r3, [sp, #80]
	adds	r3, r3, #88
	strd	ip, lr, [sp, #60]
	str	r3, [sp, #84]
.L23:
	ldr	r3, [sp, #56]
	movs	r0, #6
	ldr	r1, [r3, #4]!
	str	r3, [sp, #56]
	bl	setlocale(PLT)
	mov	r1, r0
	cmp	r0, #0
	beq	.L2
	ldr	r0, .L49+72
	add	r6, sp, #116
	add	r10, sp, #112
	vldr.64	d8, .L49
.LPIC2:
	add	r0, pc
	movs	r7, #0
	bl	printf(PLT)
	movs	r1, #0
	movs	r2, #40
	mov	r0, r6
	bl	memset(PLT)
	ldr	r0, .L49+76
	movs	r2, #0
	movs	r3, #0
	vstr.64	d8, [sp]
.LPIC3:
	add	r0, pc
	strd	r2, [r10, #-8]
	movs	r2, #0
	movs	r3, #0
	movt	r3, 16336
	strd	r2, [sp, #16]
	movs	r2, #0
	movs	r3, #0
	movt	r3, 16376
	strd	r2, [sp, #8]
	vmov	r2, r3, d8
	str	r7, [sp, #100]
	bl	printf(PLT)
	ldr	r3, [sp, #60]
	mov	r4, #-1
	ldr	r0, .L49+80
	mov	r5, #-1
	strd	r3, r3, [sp]
	movw	r3, #54919
	movt	r3, 18
	ldr	r2, [sp, #64]
	mov	r1, r3
	strd	r4, [sp, #8]
.LPIC4:
	add	r0, pc
	add	r8, sp, #100
	bl	printf(PLT)
	ldr	r0, .L49+84
	adr	r3, .L49+24
	ldrd	r2, [r3]
	strd	r2, [sp, #32]
	adr	r5, .L49+32
	ldrd	r4, [r5]
.LPIC5:
	add	r0, pc
	adr	r3, .L49+40
	ldrd	r2, [r3]
	strd	r2, [sp, #24]
	adr	r3, .L49+48
	ldrd	r2, [r3]
	strd	r2, [sp, #16]
	adr	r3, .L49+56
	ldrd	r2, [r3]
	strd	r2, [sp, #8]
	strd	r4, [sp]
	mov	r2, r4
	mov	r3, r5
	bl	printf(PLT)
	ldr	r9, [sp, #44]
	vmov.f64	d7, #2.5e+0
	ldr	r2, .L49+88
	ldr	r3, [sp, #60]
	movs	r1, #200
.LPIC6:
	add	r2, pc
	vstr.64	d7, [sp, #8]
	mov	r0, r9
	str	r3, [sp]
	movw	r3, #54919
	movt	r3, 18
	bl	swprintf(PLT)
	ldr	r0, .L49+92
	mov	r1, r9
	str	r9, [sp, #44]
.LPIC7:
	add	r0, pc
	ldr	r9, .L49+96
	bl	printf(PLT)
	vldr.64	d7, .L49+8
	ldr	r1, .L49+100
	add	r3, sp, #248
	ldr	r2, [sp, #72]
	mov	r0, r3
	vstr.64	d7, [sp]
.LPIC8:
	add	r1, pc
	mov	fp, r3
	bl	sprintf(PLT)
	ldr	r1, .L49+104
	mov	r2, r8
	add	r3, sp, #104
.LPIC10:
	add	r9, pc
.LPIC9:
	add	r1, pc
	mov	r0, fp
	bl	sscanf(PLT)
	mov	r1, r0
	mov	r0, r9
	bl	printf(PLT)
	ldr	r0, .L49+108
	ldrd	r2, [r10, #-8]
.LPIC11:
	add	r0, pc
	ldr	r1, [sp, #100]
	bl	printf(PLT)
	bl	localeconv(PLT)
	ldr	r1, .L49+112
	ldr	r2, [r0]
	mov	r0, fp
.LPIC12:
	add	r1, pc
	str	fp, [sp, #52]
	add	fp, sp, #92
	bl	sprintf(PLT)
	mov	r1, fp
	ldr	r0, [sp, #52]
	bl	strtod(PLT)
	ldr	r0, .L49+116
	ldr	r3, [sp, #92]
	add	fp, sp, #96
	str	r3, [sp]
.LPIC13:
	add	r0, pc
	vmov	r2, r3, d0
	vstr.64	d0, [r10, #-8]
	bl	printf(PLT)
	movs	r2, #200
	ldr	r1, [sp, #52]
	ldr	r0, [sp, #44]
	bl	mbstowcs(PLT)
	mov	r1, fp
	ldr	r0, [sp, #44]
	bl	wcstod(PLT)
	ldr	r1, [sp, #44]
	ldr	r3, [sp, #96]
	ldr	r0, .L49+120
	subs	r3, r3, r1
.LPIC14:
	add	r0, pc
	asrs	r3, r3, #2
	str	r3, [sp]
	vmov	r2, r3, d0
	vstr.64	d0, [r10, #-8]
	bl	printf(PLT)
	ldr	fp, [sp, #44]
	ldr	r1, .L49+124
	mov	r3, r6
	ldr	r0, .L49+128
	mov	r2, fp
.LPIC15:
	add	r1, pc
.LPIC16:
	add	r0, pc
	bl	sscanf(PLT)
	mov	r1, r0
	str	r0, [sp, #100]
	mov	r3, r6
	ldr	r0, .L49+132
	ldr	r2, [fp]
.LPIC17:
	add	r0, pc
	str	fp, [sp, #44]
	bl	printf(PLT)
	vmov.f64	d7, #1.25e+1
	ldr	r0, .L49+136
	movs	r3, #42
	vstr.64	d7, [sp]
	ldr	r2, [sp, #64]
.LPIC18:
	add	r0, pc
	ldr	r1, [sp, #76]
	vstr.64	d8, [sp, #8]
	bl	printf(PLT)
	str	r7, [sp, #100]
	ldr	r1, .L49+140
	mov	r2, r8
	ldr	r7, [sp, #44]
	ldr	r0, .L49+144
.LPIC19:
	add	r1, pc
	mov	r3, r7
.LPIC20:
	add	r0, pc
	bl	sscanf(PLT)
	mov	r1, r0
	mov	r0, r9
	ldr	r9, .L49+148
	bl	printf(PLT)
	ldr	r0, .L49+152
	ldr	r1, [sp, #100]
.LPIC27:
	add	r9, pc
.LPIC22:
	add	r0, pc
	bl	printf(PLT)
	ldr	r2, [sp, #80]
	ldr	fp, [sp, #84]
	add	r8, r2, #48
	str	r6, [sp, #48]
.L3:
	ldr	r6, [r8, #4]!
	movs	r1, #200
	mov	r0, r7
	strd	r4, [sp]
	mov	r2, r6
	bl	strfmon(PLT)
	mov	r2, r7
	mov	r1, r0
	mov	r0, r9
	bl	printf(PLT)
	vldr.64	d7, .L49+16
	mov	r2, r6
	movs	r1, #200
	mov	r0, r7
	vstr.64	d7, [sp]
	bl	strfmon(PLT)
	mov	r2, r7
	mov	r1, r0
	mov	r0, r9
	bl	printf(PLT)
	cmp	r8, fp
	bne	.L3
	ldr	r6, [sp, #48]
	bl	localeconv(PLT)
	mov	r4, r0
	ldr	r0, .L49+156
	ldr	r5, .L49+160
	mov	r8, #0
.LPIC29:
	add	r0, pc
	mov	r9, #132
.LPIC30:
	add	r5, pc
	bl	puts(PLT)
	b	.L6
.L50:
	.align	3
.L49:
	.word	0
	.word	1083394560
	.word	0
	.word	1086187040
	.word	0
	.word	-1064089088
	.word	0
	.word	1093850759
	.word	-468151435
	.word	1093850759
	.word	0
	.word	1083394048
	.word	2025163840
	.word	1142271773
	.word	-468151435
	.word	-1053632889
	.word	.LANCHOR0-(.LPIC0+4)
	.word	.LANCHOR0-(.LPIC23+4)
	.word	.LC0-(.LPIC2+4)
	.word	.LC1-(.LPIC3+4)
	.word	.LC2-(.LPIC4+4)
	.word	.LC3-(.LPIC5+4)
	.word	.LC4-(.LPIC6+4)
	.word	.LC5-(.LPIC7+4)
	.word	.LC8-(.LPIC10+4)
	.word	.LC6-(.LPIC8+4)
	.word	.LC7-(.LPIC9+4)
	.word	.LC9-(.LPIC11+4)
	.word	.LC10-(.LPIC12+4)
	.word	.LC11-(.LPIC13+4)
	.word	.LC12-(.LPIC14+4)
	.word	.LC13-(.LPIC15+4)
	.word	.LC14-(.LPIC16+4)
	.word	.LC15-(.LPIC17+4)
	.word	.LC16-(.LPIC18+4)
	.word	.LC17-(.LPIC19+4)
	.word	.LC18-(.LPIC20+4)
	.word	.LC21-(.LPIC27+4)
	.word	.LC19-(.LPIC22+4)
	.word	.LC22-(.LPIC29+4)
	.word	.LC23-(.LPIC30+4)
.L5:
	add	r8, r8, #1
	cmp	r8, #10
	beq	.L44
.L6:
	lsr	r3, r9, r8
	lsls	r3, r3, #31
	bmi	.L5
	ldr	r1, [r4, r8, lsl #2]
	mov	r0, r5
	add	r8, r8, #1
	bl	printf(PLT)
	cmp	r8, #10
	bne	.L6
.L44:
	ldr	r5, .L51
	add	r8, r4, #39
	adds	r4, r4, #53
.LPIC31:
	add	r5, pc
.L8:
	ldrb	r1, [r8, #1]!	@ zero_extendqisi2
	mov	r0, r5
	and	r3, r1, #127
	cmp	r3, #127
	it	eq
	moveq	r1, #-1
	bl	printf(PLT)
	cmp	r8, r4
	bne	.L8
	ldr	r0, .L51+4
	ldr	r9, .L51+8
	ldr	r8, .L51+12
.LPIC32:
	add	r0, pc
	ldr	r5, .L51+16
.LPIC33:
	add	r9, pc
	bl	puts(PLT)
	ldr	r7, [sp, #44]
.LPIC34:
	add	r8, pc
.LPIC35:
	add	r5, pc
	add	r4, r9, #132
.L9:
	mov	r3, r9
	mov	r2, r8
	mov	r1, #600
	mov	r0, r7
	bl	strftime(PLT)
	mov	r0, r7
	bl	puts(PLT)
	mov	r3, r9
	mov	r2, r5
	mov	r1, #600
	mov	r0, r7
	add	r9, r9, #44
	bl	strftime(PLT)
	mov	r0, r7
	bl	puts(PLT)
	cmp	r9, r4
	bne	.L9
	ldr	r4, .L51+20
	ldr	r5, .L51+24
.LPIC36:
	add	r4, pc
	mov	r0, r4
	add	r8, r4, #132
	bl	asctime(PLT)
.LPIC39:
	add	r5, pc
	mov	r1, r0
	adds	r4, r4, #188
	ldr	r0, .L51+28
.LPIC37:
	add	r0, pc
	bl	printf(PLT)
.L10:
	ldr	r0, [r8], #4
	bl	nl_langinfo(PLT)
	mov	r1, r0
	mov	r0, r5
	bl	printf(PLT)
	cmp	r8, r4
	bne	.L10
	movs	r5, #0
	ldr	r0, .L51+32
	mov	r4, r5
.LPIC40:
	add	r0, pc
	bl	puts(PLT)
.L12:
	mov	r0, r5
	rsb	r4, r4, r4, lsl #5
	bl	towlower(PLT)
	mov	r7, r0
	mov	r0, r5
	add	r7, r7, r7, lsl #1
	bl	towupper(PLT)
	add	r7, r7, r0
	mov	r0, r5
	add	r4, r4, r7
	adds	r5, r5, #1
	bl	iswspace(PLT)
	cbz	r0, .L11
	adds	r4, r4, #5
.L11:
	cmp	r5, #5120
	bne	.L12
	mov	r8, #0
.L13:
	mov	r0, r8
	rsb	r5, r4, r4, lsl #5
	bl	tolower(PLT)
	mov	r4, r0
	mov	r0, r8
	add	r8, r8, #1
	add	r4, r4, r4, lsl #1
	bl	toupper(PLT)
	add	r4, r4, r0
	cmp	r8, #256
	add	r4, r4, r5
	bne	.L13
	movs	r0, #105
	add	r7, sp, #120
	bl	towupper(PLT)
	ldr	r1, .L51+36
	mov	r5, r0
	ldr	r0, .L51+40
.LPIC41:
	add	r1, pc
	mov	fp, #1
.LPIC42:
	add	r0, pc
	bl	strcasecmp(PLT)
	ldr	r1, .L51+44
	mov	r8, r0
	ldr	r0, .L51+48
.LPIC43:
	add	r1, pc
.LPIC44:
	add	r0, pc
	bl	strcasecmp(PLT)
	clz	r3, r8
	str	r0, [sp]
	mov	r2, r5
	ldr	r0, .L51+52
	mov	r1, r4
	lsrs	r3, r3, #5
.LPIC45:
	add	r0, pc
	bl	printf(PLT)
	ldr	r2, .L51+56
	str	r6, [sp, #48]
.LPIC46:
	add	r2, pc
	add	r9, r2, #92
	ldr	r2, [r2, #92]
	str	r2, [r6]
.L14:
	mov	r4, fp
	mov	r8, r7
	b	.L15
.L17:
	str	r5, [r8], #-4
	cmp	r4, #0
	beq	.L45
.L15:
	ldr	r5, [r8, #-4]
	mov	r6, r4
	ldr	r1, [r9, #4]
	subs	r4, r4, #1
	mov	r0, r5
	bl	strcoll(PLT)
	cmp	r0, #0
	bgt	.L17
	mov	r8, r6
.L16:
	ldr	r2, [sp, #48]
	add	fp, fp, #1
	ldr	r3, [r9, #4]!
	adds	r7, r7, #4
	cmp	fp, #33
	str	r3, [r2, r8, lsl #2]
	bne	.L14
	str	r10, [sp, #48]
	mov	r9, #0
	ldr	r10, .L51+60
	mov	r8, r9
.LPIC47:
	add	r10, pc
	mov	r3, r10
	mov	r10, r9
	mov	r9, r3
.L22:
	ldr	r3, [sp, #48]
	mov	r0, r9
	and	r6, r8, #1
	rsbs	r4, r6, #0
	ldr	fp, [r3, #4]!
	str	r3, [sp, #48]
	mov	r1, fp
	bl	printf(PLT)
	ldr	r3, [sp, #44]
	mov	r2, #300
	mov	r1, fp
	and	r5, r4, r2
	and	r4, r4, #80
	add	r5, r5, r3
	mov	r0, r5
	bl	strxfrm(PLT)
	ldr	r3, [sp, #52]
	movs	r2, #20
	mov	r1, fp
	add	r4, r4, r3
	mov	r7, r0
	mov	r0, r4
	bl	mbstowcs(PLT)
	mov	r0, r5
	bl	strlen(PLT)
	movs	r2, #1
	cmp	r7, r0
	beq	.L46
.L18:
	ldr	r3, [sp, #44]
	subs	r6, r6, #1
	and	r0, r6, #300
	mov	r1, r5
	add	r10, r10, r2
	add	r0, r0, r3
	cmp	r8, #0
	bne	.L47
	mov	r8, #1
	b	.L22
.L47:
	bl	strcmp(PLT)
	movs	r2, #1
	cmp	r0, #0
	ble	.L48
.L20:
	add	r8, r8, #1
	add	r10, r10, r2
	cmp	r8, #33
	bne	.L22
	ldr	r0, .L51+64
	mov	r1, r10
.LPIC48:
	add	r0, pc
	bl	printf(PLT)
.L4:
	ldr	r3, [sp, #56]
	ldr	r2, [sp, #68]
	cmp	r3, r2
	bne	.L23
	ldr	r6, .L51+68
	movs	r0, #6
	ldr	fp, [sp, #44]
.LPIC49:
	add	r6, pc
	ldr	r5, .L51+72
	mov	r1, r6
	bl	setlocale(PLT)
	ldr	r1, .L51+76
	movs	r0, #1
.LPIC55:
	add	r5, pc
.LPIC50:
	add	r1, pc
	bl	setlocale(PLT)
	ldr	r1, .L51+80
	mov	r4, r0
	movs	r0, #3
.LPIC51:
	add	r1, pc
	bl	setlocale(PLT)
	mov	r2, r0
	ldr	r0, .L51+84
	mov	r1, r4
.LPIC52:
	add	r0, pc
	bl	printf(PLT)
	ldr	r1, .L51+88
	ldr	r0, .L51+92
.LPIC53:
	add	r1, pc
.LPIC54:
	add	r0, pc
	bl	strcoll(PLT)
	mov	r4, r0
	movs	r1, #0
	movs	r0, #6
	bl	setlocale(PLT)
	lsrs	r4, r4, #31
	movs	r2, #0
	strd	r4, r0, [sp]
	movs	r3, #0
	movt	r3, 16352
	mov	r0, r5
	bl	printf(PLT)
	movs	r1, #0
	movs	r0, #6
	bl	setlocale(PLT)
	ldr	r1, .L51+96
	mov	r2, r0
	mov	r0, fp
.LPIC56:
	add	r1, pc
	bl	sprintf(PLT)
	mov	r1, r6
	movs	r0, #6
	bl	setlocale(PLT)
	mov	r1, fp
	movs	r0, #6
	bl	setlocale(PLT)
	subs	r1, r0, #0
	ldr	r0, .L51+100
	it	ne
	movne	r1, #1
	movs	r2, #0
	str	r1, [sp]
	movs	r3, #0
	movt	r3, 16352
.LPIC58:
	add	r0, pc
	bl	printf(PLT)
	ldr	r1, .L51+104
	movs	r0, #6
.LPIC59:
	add	r1, pc
	bl	setlocale(PLT)
	mov	r4, r0
	clz	r4, r4
	movs	r1, #0
	movs	r0, #1
	bl	setlocale(PLT)
	lsrs	r4, r4, #5
	mov	r6, r0
	movs	r2, #0
	strd	r4, r6, [sp]
	mov	r0, r5
	ldr	r4, .L51+108
	movs	r3, #0
	movt	r3, 16352
	bl	printf(PLT)
	ldr	r0, .L51+112
.LPIC61:
	add	r4, pc
	movs	r2, #1
	mov	r1, r4
.LPIC62:
	add	r0, pc
	bl	setenv(PLT)
	ldr	r1, .L51+116
	ldr	r0, .L51+120
	movs	r2, #1
.LPIC63:
	add	r1, pc
.LPIC64:
	add	r0, pc
	bl	setenv(PLT)
	ldr	r1, .L51+124
	ldr	r0, .L51+128
	movs	r2, #1
.LPIC65:
	add	r1, pc
.LPIC66:
	add	r0, pc
	bl	setenv(PLT)
	mov	r1, r4
	movs	r0, #6
	bl	setlocale(PLT)
	mov	r1, r0
	ldr	r0, .L51+132
.LPIC68:
	add	r0, pc
	bl	printf(PLT)
	movs	r0, #0
	addw	sp, sp, #1252
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L45:
	mov	r8, r4
	b	.L16
.L46:
	movs	r2, #0
	mov	r1, fp
	mov	r0, r2
	bl	strxfrm(PLT)
	subs	r2, r7, r0
	it	ne
	movne	r2, #1
	b	.L18
.L48:
	ldr	r3, [sp, #52]
	and	r6, r6, #80
	mov	r1, r4
	adds	r0, r3, r6
	bl	wcscoll(PLT)
	cmp	r0, #0
	ite	le
	movle	r2, #0
	movgt	r2, #1
	b	.L20
.L2:
	ldr	r1, .L51+136
	ldr	r0, .L51+140
.LPIC25:
	add	r1, pc
.LPIC26:
	add	r0, pc
	bl	printf(PLT)
	b	.L4
.L52:
	.align	2
.L51:
	.word	.LC8-(.LPIC31+4)
	.word	.LC22-(.LPIC32+4)
	.word	.LANCHOR1-(.LPIC33+4)
	.word	.LC24-(.LPIC34+4)
	.word	.LC25-(.LPIC35+4)
	.word	.LANCHOR1-(.LPIC36+4)
	.word	.LC27-(.LPIC39+4)
	.word	.LC26-(.LPIC37+4)
	.word	.LC22-(.LPIC40+4)
	.word	.LC28-(.LPIC41+4)
	.word	.LC29-(.LPIC42+4)
	.word	.LC30-(.LPIC43+4)
	.word	.LC31-(.LPIC44+4)
	.word	.LC32-(.LPIC45+4)
	.word	.LANCHOR0-(.LPIC46+4)
	.word	.LC33-(.LPIC47+4)
	.word	.LC19-(.LPIC48+4)
	.word	.LC34-(.LPIC49+4)
	.word	.LC40-(.LPIC55+4)
	.word	.LC35-(.LPIC50+4)
	.word	.LC36-(.LPIC51+4)
	.word	.LC37-(.LPIC52+4)
	.word	.LC38-(.LPIC53+4)
	.word	.LC39-(.LPIC54+4)
	.word	.LC26-(.LPIC56+4)
	.word	.LC41-(.LPIC58+4)
	.word	.LC42-(.LPIC59+4)
	.word	.LC22-(.LPIC61+4)
	.word	.LC43-(.LPIC62+4)
	.word	.LC44-(.LPIC63+4)
	.word	.LC45-(.LPIC64+4)
	.word	.LC46-(.LPIC65+4)
	.word	.LC47-(.LPIC66+4)
	.word	.LC48-(.LPIC68+4)
	.word	.LC20-(.LPIC25+4)
	.word	.LC0-(.LPIC26+4)
	.size	main, .-main
	.section	.rodata.str1.4
	.align	2
.LC49:
	.ascii	"cote\000"
	.align	2
.LC50:
	.ascii	"c\303\264te\000"
	.align	2
.LC51:
	.ascii	"cot\303\251\000"
	.align	2
.LC52:
	.ascii	"C\303\264t\303\251\000"
	.align	2
.LC53:
	.ascii	"zebra\000"
	.align	2
.LC54:
	.ascii	"Zebra\000"
	.align	2
.LC55:
	.ascii	"\303\245ngstr\303\266m\000"
	.align	2
.LC56:
	.ascii	"angle\000"
	.align	2
.LC57:
	.ascii	"\303\261u\000"
	.align	2
.LC58:
	.ascii	"nz\000"
	.align	2
.LC59:
	.ascii	"ch\000"
	.align	2
.LC60:
	.ascii	"cz\000"
	.align	2
.LC61:
	.ascii	"\303\266\000"
	.align	2
.LC62:
	.ascii	"oz\000"
	.align	2
.LC63:
	.ascii	"a-b\000"
	.align	2
.LC64:
	.ascii	"ab\000"
	.align	2
.LC65:
	.ascii	"a b\000"
	.align	2
.LC66:
	.ascii	"\303\206\000"
	.align	2
.LC67:
	.ascii	"ae\000"
	.align	2
.LC68:
	.ascii	"\303\237\000"
	.align	2
.LC69:
	.ascii	"ss\000"
	.align	2
.LC70:
	.ascii	"I\000"
	.align	2
.LC71:
	.ascii	"\304\261\000"
	.align	2
.LC72:
	.ascii	"i\000"
	.align	2
.LC73:
	.ascii	"1\000"
	.align	2
.LC74:
	.ascii	"10\000"
	.align	2
.LC75:
	.ascii	"2\000"
	.align	2
.LC76:
	.ascii	"\344\270\255\000"
	.align	2
.LC77:
	.ascii	"\340\271\200\340\270\201\000"
	.align	2
.LC78:
	.ascii	"\340\270\201\000"
	.align	2
.LC79:
	.ascii	"\340\244\225\000"
	.align	2
.LC80:
	.ascii	"\341\212\240\000"
	.align	2
.LC81:
	.ascii	"%n\000"
	.align	2
.LC82:
	.ascii	"%i\000"
	.align	2
.LC83:
	.ascii	"%!n\000"
	.align	2
.LC84:
	.ascii	"%=*#10n\000"
	.align	2
.LC85:
	.ascii	"%(n\000"
	.align	2
.LC86:
	.ascii	"%^n\000"
	.align	2
.LC87:
	.ascii	"%-22n|\000"
	.align	2
.LC88:
	.ascii	"%22n\000"
	.align	2
.LC89:
	.ascii	"%(#5i\000"
	.align	2
.LC90:
	.ascii	"%.0n\000"
	.align	2
.LC91:
	.ascii	"en_US.utf8\000"
	.align	2
.LC92:
	.ascii	"tr_TR.UTF-8\000"
	.align	2
.LC93:
	.ascii	"hi_IN\000"
	.align	2
.LC94:
	.ascii	"ja_JP.UTF-8\000"
	.align	2
.LC95:
	.ascii	"th_TH.UTF-8\000"
	.align	2
.LC96:
	.ascii	"sv_SE.UTF-8\000"
	.align	2
.LC97:
	.ascii	"ps_AF.UTF-8\000"
	.align	2
.LC98:
	.ascii	"de_CH.UTF-8\000"
	.align	2
.LC99:
	.ascii	"am_ET\000"
	.align	2
.LC100:
	.ascii	"xx_XX.UTF-8\000"
	.align	2
.LC101:
	.ascii	"de_DE.latin1\000"
	.section	.rodata
	.align	2
	.set	.LANCHOR1,. + 0
	.type	days.2, %object
	.size	days.2, 132
days.2:
	.word	9
	.word	5
	.word	15
	.word	14
	.word	8
	.word	119
	.word	6
	.word	256
	.word	0
	.space	8
	.word	0
	.word	0
	.word	3
	.word	7
	.word	0
	.word	89
	.word	6
	.word	6
	.word	0
	.space	8
	.word	59
	.word	59
	.word	23
	.word	1
	.word	4
	.word	24
	.word	4
	.word	121
	.word	0
	.space	8
	.type	items.1, %object
	.size	items.1, 56
items.1:
	.word	14
	.word	65536
	.word	65537
	.word	327680
	.word	327681
	.word	262159
	.word	131074
	.word	131112
	.word	131113
	.word	131115
	.word	131116
	.word	131180
	.word	131183
	.word	393216
	.section	.data.rel.ro.local,"aw"
	.align	2
	.set	.LANCHOR0,. + 0
	.type	names, %object
	.size	names, 52
names:
	.word	.LC35
	.word	.LC91
	.word	.LC44
	.word	.LC92
	.word	.LC93
	.word	.LC94
	.word	.LC95
	.word	.LC96
	.word	.LC97
	.word	.LC98
	.word	.LC99
	.word	.LC100
	.word	.LC101
	.type	formats.3, %object
	.size	formats.3, 40
formats.3:
	.word	.LC81
	.word	.LC82
	.word	.LC83
	.word	.LC84
	.word	.LC85
	.word	.LC86
	.word	.LC87
	.word	.LC88
	.word	.LC89
	.word	.LC90
	.type	words.0, %object
	.size	words.0, 132
words.0:
	.word	.LC49
	.word	.LC50
	.word	.LC51
	.word	.LC52
	.word	.LC53
	.word	.LC54
	.word	.LC55
	.word	.LC56
	.word	.LC57
	.word	.LC58
	.word	.LC59
	.word	.LC60
	.word	.LC61
	.word	.LC62
	.word	.LC63
	.word	.LC64
	.word	.LC65
	.word	.LC66
	.word	.LC67
	.word	.LC68
	.word	.LC69
	.word	.LC70
	.word	.LC71
	.word	.LC72
	.word	.LC73
	.word	.LC74
	.word	.LC75
	.word	.LC76
	.word	.LC77
	.word	.LC78
	.word	.LC79
	.word	.LC80
	.word	.LC22
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

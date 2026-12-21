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
	.file	"streams_c.c"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	give, %function
give:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cbz	r2, .L6
	ldr	r3, .L17
	subs	r1, r1, #1
	push	{r4, lr}
	movs	r4, #0
.LPIC0:
	add	r3, pc
	mov	lr, r4
	ldr	r3, [r3]
.L3:
	cbz	r3, .L16
	ldrb	ip, [r0]	@ zero_extendqisi2
	subs	r3, r3, #1
	add	lr, lr, #1
	movs	r4, #1
	add	ip, ip, r3
	cmp	r2, lr
	strb	ip, [r1, #1]!
	bne	.L3
	ldr	r1, .L17+4
	mov	r0, r2
.LPIC1:
	add	r1, pc
	str	r3, [r1]
	pop	{r4, pc}
.L16:
	cbz	r4, .L5
	ldr	r2, .L17+8
.LPIC2:
	add	r2, pc
	str	r3, [r2]
.L5:
	mov	r0, lr
	pop	{r4, pc}
.L6:
	mov	r0, r2
	bx	lr
.L18:
	.align	2
.L17:
	.word	.LANCHOR0-(.LPIC0+4)
	.word	.LANCHOR0-(.LPIC1+4)
	.word	.LANCHOR0-(.LPIC2+4)
	.size	give, .-give
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	take, %function
take:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	lr, r0
	mov	r0, r2
	cbz	r2, .L20
	adds	r4, r1, r2
	add	ip, r1, #-1
	subs	r4, r4, #1
.L21:
	ldrb	r3, [ip, #1]!	@ zero_extendqisi2
	sub	r3, #120
	cmp	r4, ip
	clz	r3, r3
	lsr	r3, r3, #5
	ldr	r1, [lr, r3, lsl #2]
	add	r1, r1, #1
	str	r1, [lr, r3, lsl #2]
	bne	.L21
.L20:
	pop	{r4, pc}
	.size	take, .-take
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	end, %function
end:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L28
	movs	r0, #0
.LPIC3:
	add	r2, pc
	ldr	r3, [r2]
	adds	r3, r3, #1
	str	r3, [r2]
	bx	lr
.L29:
	.align	2
.L28:
	.word	.LANCHOR1-(.LPIC3+4)
	.size	end, .-end
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC1:
	.ascii	"first line\012second\012\000"
	.align	2
.LC2:
	.ascii	"/tmp/lasm-streams\000"
	.align	2
.LC3:
	.ascii	"w+\000"
	.align	2
.LC4:
	.ascii	"/tmp/lasm-streams/a\000"
	.align	2
.LC5:
	.ascii	"%d %d\012\000"
	.align	2
.LC6:
	.ascii	"hird\000"
	.align	2
.LC7:
	.ascii	":4\012\000"
	.align	2
.LC8:
	.ascii	"%ld\012\000"
	.align	2
.LC9:
	.ascii	"%c%c %d\012\000"
	.align	2
.LC10:
	.ascii	"%ld \000"
	.align	2
.LC11:
	.ascii	"%s\000"
	.align	2
.LC12:
	.ascii	"%s\012\000"
	.align	2
.LC13:
	.ascii	"%d \000"
	.align	2
.LC14:
	.ascii	"%d %d %d %d\012\000"
	.align	2
.LC15:
	.ascii	"%d\012\000"
	.align	2
.LC16:
	.ascii	"%c %d\012\000"
	.align	2
.LC17:
	.ascii	"r\000"
	.align	2
.LC18:
	.ascii	"w\000"
	.align	2
.LC19:
	.ascii	"/tmp/lasm-streams/b\000"
	.align	2
.LC20:
	.ascii	"other\000"
	.align	2
.LC21:
	.ascii	"%d-%s\000"
	.align	2
.LC22:
	.ascii	"%d-%99s\000"
	.align	2
.LC23:
	.ascii	"%d %s\012\000"
	.align	2
.LC24:
	.ascii	"/tmp/lasm-streams/none/x\000"
	.align	2
.LC26:
	.ascii	"%d %s\000"
	.align	2
.LC27:
	.ascii	"%d %s \000"
	.align	2
.LC28:
	.ascii	"[%s] %d %ld\012\000"
	.align	2
.LC29:
	.ascii	"%05d\000"
	.align	2
.LC30:
	.ascii	"%s %ld\012\000"
	.align	2
.LC31:
	.ascii	"a+\000"
	.align	2
.LC32:
	.ascii	"+more\000"
	.align	2
.LC33:
	.ascii	"%s %s\012\000"
	.align	2
.LC34:
	.ascii	"%d,\000"
	.align	2
.LC35:
	.ascii	"%d %.12s %s\012\000"
	.align	2
.LC36:
	.ascii	"AB\000"
	.align	2
.LC37:
	.ascii	"%d %.6s\012\000"
	.section	.rodata.str4.4,"aMS",%progbits,4
	.align	2
.LC38:
	.ascii	"w\000\000\000i\000\000\000d\000\000\000e\000\000\000"
	.ascii	"\000\000\000\000"
	.align	2
.LC39:
	.ascii	"%\000\000\000d\000\000\000 \000\000\000%\000\000\000"
	.ascii	"l\000\000\000s\000\000\000\000\000\000\000"
	.section	.rodata.str1.4
	.align	2
.LC40:
	.ascii	"%d %ls\012\000"
	.align	2
.LC41:
	.ascii	"%s \000"
	.align	2
.LC42:
	.ascii	"xaxbx\000"
	.align	2
.LC43:
	.ascii	"%d %d %d\012\000"
	.align	2
.LC44:
	.ascii	"into the file\000"
	.align	2
.LC45:
	.ascii	" and more\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 192
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movw	r1, #511
	ldr	r0, .L52
	sub	sp, sp, #204
	movs	r3, #0
.LPIC6:
	add	r0, pc
	ldr	r7, .L52+4
	ldr	r6, .L52+8
	movs	r5, #102
	strd	r3, r3, [sp, #16]
	bl	mkdir(PLT)
	ldr	r1, .L52+12
.LPIC67:
	add	r7, pc
	ldr	r0, .L52+16
.LPIC5:
	add	r6, pc
.LPIC7:
	add	r1, pc
.LPIC8:
	add	r0, pc
	bl	fopen(PLT)
	mov	r4, r0
	bl	flockfile(PLT)
	mov	r0, r4
	bl	ftrylockfile(PLT)
	mov	r2, r0
	ldr	r0, .L52+20
	subs	r1, r4, #0
	it	ne
	movne	r1, #1
.LPIC9:
	add	r0, pc
	bl	printf(PLT)
	b	.L33
.L32:
	ldrb	r5, [r6, #1]!	@ zero_extendqisi2
	cbz	r5, .L48
.L33:
	ldrd	r3, r2, [r4, #20]
	cmp	r3, r2
	add	r1, r3, #1
	itt	cc
	strcc	r1, [r4, #20]
	strbcc	r5, [r3]
	bcc	.L32
	mov	r1, r5
	mov	r0, r4
	bl	__overflow(PLT)
	ldrb	r5, [r6, #1]!	@ zero_extendqisi2
	cmp	r5, #0
	bne	.L33
.L48:
	mov	r1, r4
	movs	r0, #116
	bl	putc_unlocked(PLT)
	ldr	r0, .L52+24
	mov	r1, r4
.LPIC10:
	add	r0, pc
	bl	fputs_unlocked(PLT)
	ldr	r0, .L52+28
	mov	r3, r4
	movs	r2, #3
	movs	r1, #1
.LPIC11:
	add	r0, pc
	bl	fwrite_unlocked(PLT)
	mov	r0, r4
	bl	funlockfile(PLT)
	mov	r0, r4
	bl	ftell(PLT)
	mov	r1, r0
	ldr	r0, .L52+32
.LPIC12:
	add	r0, pc
	bl	printf(PLT)
	mov	r2, r5
	mov	r1, r5
	mov	r0, r4
	bl	fseek(PLT)
	mov	r0, r4
	bl	getc_unlocked(PLT)
	mov	r5, r0
	ldrd	r3, r2, [r4, #4]
	cmp	r3, r2
	bcs	.L49
	adds	r2, r3, #1
	str	r2, [r4, #4]
	ldrb	r2, [r3]	@ zero_extendqisi2
.L35:
	ldr	r3, [r4]
	mov	r1, r5
	ldr	r0, .L52+36
	add	r6, sp, #20
	ldr	r8, .L52+40
	add	r5, sp, #16
	ubfx	r3, r3, #4, #1
.LPIC13:
	add	r0, pc
	bl	printf(PLT)
.LPIC14:
	add	r8, pc
	mov	r3, r4
	movs	r2, #10
	mov	r1, r6
	mov	r0, r5
	bl	__getdelim(PLT)
	mov	r1, r0
	mov	r0, r8
	bl	printf(PLT)
	ldr	r0, .L52+44
	ldr	r1, [sp, #16]
.LPIC15:
	add	r0, pc
	bl	printf(PLT)
	mov	r3, r4
	movs	r2, #58
	mov	r1, r6
	mov	r0, r5
	bl	__getdelim(PLT)
	mov	r1, r0
	mov	r0, r8
	add	r8, sp, #100
	bl	printf(PLT)
	ldr	r0, .L52+48
	ldr	r1, [sp, #16]
.LPIC17:
	add	r0, pc
	bl	printf(PLT)
	mov	r3, r4
	movs	r2, #50
	movs	r1, #1
	mov	r0, r8
	bl	fread_unlocked(PLT)
	mov	r1, r0
	ldr	r0, .L52+52
.LPIC18:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r4
	bl	feof_unlocked(PLT)
	subs	r5, r0, #0
	mov	r0, r4
	ldr	r6, [r4]
	it	ne
	movne	r5, #1
	bl	ferror_unlocked(PLT)
	ldrd	r3, r2, [r4, #4]
	ubfx	r6, r6, #4, #1
	mov	r9, r0
	cmp	r3, r2
	bcs	.L50
	adds	r2, r3, #1
	str	r2, [r4, #4]
	ldrb	r0, [r3]	@ zero_extendqisi2
.L37:
	str	r0, [sp]
	mov	r3, r9
	ldr	r0, .L52+56
	mov	r2, r6
	mov	r1, r5
.LPIC19:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r4
	bl	clearerr_unlocked(PLT)
	ldr	r1, [r4]
	ldr	r0, .L52+60
	ubfx	r2, r1, #5, #1
.LPIC20:
	add	r0, pc
	ubfx	r1, r1, #4, #1
	bl	printf(PLT)
	mov	r1, r4
	movs	r0, #122
	bl	ungetc(PLT)
	mov	r1, r0
	ldr	r0, .L52+64
.LPIC21:
	add	r0, pc
	bl	printf(PLT)
	ldrd	r3, r2, [r4, #4]
	cmp	r3, r2
	bcs	.L51
	adds	r2, r3, #1
	str	r2, [r4, #4]
	ldrb	r6, [r3]	@ zero_extendqisi2
.L39:
	mov	r0, r4
	ldr	r10, .L52+68
	bl	fileno_unlocked(PLT)
	mov	r5, r0
	mov	r0, r4
.LPIC25:
	add	r10, pc
	bl	fileno(PLT)
	subs	r2, r5, r0
	clz	r2, r2
	ldr	r0, .L52+72
	mov	r1, r6
	ldr	r5, .L52+76
	lsrs	r2, r2, #5
.LPIC22:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r4
	bl	fclose(PLT)
	ldr	r0, .L52+80
.LPIC23:
	add	r5, pc
	ldr	r9, .L52+84
	mov	r1, r5
.LPIC24:
	add	r0, pc
	bl	fopen(PLT)
	mov	r4, r0
	mov	r1, r0
	movs	r0, #120
	bl	fputc(PLT)
	mov	r1, r0
	mov	r0, r10
.LPIC27:
	add	r9, pc
	bl	printf(PLT)
	ldr	r3, [r4]
	mov	r0, r4
	add	fp, sp, #24
	ubfx	r6, r3, #5, #1
	bl	ferror(PLT)
	subs	r2, r0, #0
	ldr	r0, .L52+88
	it	ne
	movne	r2, #1
	mov	r1, r6
.LPIC26:
	add	r0, pc
	bl	printf(PLT)
	mov	r2, r4
	ldr	r4, .L52+92
	mov	r1, r9
.LPIC28:
	add	r4, pc
	mov	r0, r4
	bl	freopen(PLT)
	ldr	r3, .L52+96
	ldr	r1, .L52+100
	mov	r6, r0
.LPIC29:
	add	r3, pc
	movs	r2, #12
.LPIC30:
	add	r1, pc
	bl	fprintf(PLT)
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	bl	freopen(PLT)
	ldr	r1, .L52+104
	mov	r3, r8
	mov	r2, fp
.LPIC33:
	add	r1, pc
	movs	r4, #0
	mov	r6, r0
	str	r4, [sp, #24]
	bl	fscanf(PLT)
	mov	r1, r0
	mov	r0, r10
	bl	printf(PLT)
	ldr	r0, .L52+108
	ldr	r1, [sp, #24]
	mov	r2, r8
.LPIC35:
	add	r0, pc
	bl	printf(PLT)
	ldr	r0, .L52+112
	mov	r2, r6
	mov	r1, r5
.LPIC37:
	add	r0, pc
	add	r6, sp, #80
	bl	freopen(PLT)
	clz	r1, r0
	ldr	r0, .L52+116
	lsrs	r1, r1, #5
.LPIC38:
	add	r0, pc
	bl	printf(PLT)
	ldr	r3, .L52+120
	strh	r4, [sp, #98]	@ movhi
.LPIC39:
	add	r3, pc
	str	r4, [sp, #94]	@ unaligned
	ldm	r3, {r0, r1, r2, r3}
	stmia	r6!, {r0, r1, r2}
	mov	r2, r5
	add	r5, sp, #80
	movs	r1, #13
	mov	r0, r5
	strh	r3, [r6]	@ movhi
	bl	fmemopen(PLT)
	ldr	r1, .L52+124
	mov	r3, r8
	mov	r2, fp
.LPIC41:
	add	r1, pc
	mov	r6, r0
	bl	fscanf(PLT)
	mov	r1, r0
	mov	r0, r10
	bl	printf(PLT)
	ldr	r0, .L52+128
	ldr	r1, [sp, #24]
	mov	r2, r8
.LPIC43:
	add	r0, pc
	bl	printf(PLT)
	mov	r2, r6
	movs	r1, #100
	mov	r0, r8
	bl	fgets(PLT)
	mov	r0, r6
	bl	fgetc(PLT)
	mov	r10, r0
	mov	r0, r6
	bl	ftell(PLT)
	mov	r3, r0
	ldr	r0, .L52+132
	mov	r2, r10
	mov	r1, r8
.LPIC44:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r6
	bl	fclose(PLT)
	mov	r2, r9
	movs	r1, #20
	mov	r0, r5
	bl	fmemopen(PLT)
	mov	r3, r4
	movs	r2, #2
	mov	r1, r4
	mov	r6, r0
	bl	setvbuf(PLT)
	ldr	r1, .L52+136
	movs	r2, #42
	mov	r0, r6
	add	r9, sp, #32
.LPIC46:
	add	r1, pc
	bl	fprintf(PLT)
	mov	r0, r6
	bl	fflush(PLT)
	mov	r0, r6
	bl	ftell(PLT)
	mov	r2, r0
	ldr	r0, .L52+140
	mov	r1, r5
.LPIC47:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r6
	bl	fclose(PLT)
	ldr	r2, .L52+144
	movs	r1, #20
	mov	r0, r5
.LPIC48:
	add	r2, pc
	bl	fmemopen(PLT)
	mov	r6, r0
	ldr	r0, .L52+148
	mov	r1, r6
.LPIC49:
	add	r0, pc
	bl	fputs(PLT)
	mov	r2, r4
	movs	r1, #1
	mov	r0, r6
	bl	fseek(PLT)
	mov	r2, r6
	movs	r1, #100
	mov	r0, r8
	bl	fgets(PLT)
	mov	r0, r6
	bl	fclose(PLT)
	ldr	r0, .L52+152
	mov	r1, r5
	mov	r2, r8
	ldr	r6, .L52+156
.LPIC50:
	add	r0, pc
	bl	printf(PLT)
	mov	r1, r9
	add	r0, sp, #28
	strd	r4, r4, [sp, #28]
.LPIC51:
	add	r6, pc
	bl	open_memstream(PLT)
	mov	r5, r0
.L40:
	mov	r2, r4
	mov	r1, r6
	mov	r0, r5
	adds	r4, r4, #1
	bl	fprintf(PLT)
	cmp	r4, #100
	bne	.L40
	mov	r0, r5
	movs	r6, #0
	bl	fflush(PLT)
	ldr	r0, .L52+160
	ldrd	r2, r1, [sp, #28]
.LPIC52:
	add	r0, pc
	mov	r10, #0
	mov	fp, #0
	subs	r3, r1, #6
	add	r3, r3, r2
	bl	printf(PLT)
	movs	r2, #0
	mov	r1, r2
	mov	r0, r5
	bl	fseek(PLT)
	ldr	r0, .L52+164
	mov	r1, r5
.LPIC53:
	add	r0, pc
	bl	fputs(PLT)
	mov	r0, r5
	bl	fclose(PLT)
	ldr	r0, .L52+168
	ldrd	r2, r1, [sp, #28]
.LPIC54:
	add	r0, pc
	bl	printf(PLT)
	ldr	r0, [sp, #28]
	bl	free(PLT)
	mov	r1, r9
	add	r0, sp, #36
	str	r6, [sp, #36]
	bl	open_wmemstream(PLT)
	ldr	r3, .L52+172
	ldr	r1, .L52+176
	mov	r5, r0
.LPIC55:
	add	r3, pc
	movs	r2, #7
.LPIC56:
	add	r1, pc
	ldr	r9, .L52+180
	bl	fwprintf(PLT)
	mov	r0, r5
	bl	fclose(PLT)
	ldr	r0, .L52+184
	ldrd	r1, r2, [sp, #32]
.LPIC57:
	add	r0, pc
	bl	printf(PLT)
	ldr	r0, [sp, #36]
	bl	free(PLT)
	movs	r3, #97
	strb	r3, [sp, #15]
.LPIC59:
	add	r9, pc
	ldr	r3, .L52+188
	strd	r6, r6, [sp, #56]
.LPIC58:
	add	r3, pc
	str	r3, [sp, #48]
	add	r3, sp, #56
	str	r6, [sp, #52]
	strd	r10, [sp, #40]
	ldr	r10, .L52+192
	ldm	r3, {r0, r1}
	add	r3, sp, #48
	stm	sp, {r0, r1}
	mov	r1, r9
	add	r0, sp, #15
.LPIC61:
	add	r10, pc
	ldm	r3, {r2, r3}
	bl	fopencookie(PLT)
	mov	r1, r4
	mov	r2, r0
	mov	r5, r0
	mov	r0, r8
	bl	fgets(PLT)
	mov	r1, r0
	ldr	r0, .L52+196
.LPIC60:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r5
	bl	feof(PLT)
	subs	r1, r0, r6
	it	ne
	movne	r1, #1
	mov	r0, r10
	bl	printf(PLT)
	mov	r0, r5
	bl	fclose(PLT)
	ldr	r3, .L52+200
	add	r5, sp, #64
	ldr	ip, .L52+204
.LPIC62:
	add	r3, pc
	adds	r3, r3, #4
.LPIC63:
	add	ip, pc
	ldm	r3, {r0, r1, r2, r3}
	stm	r5, {r0, r1, r2, r3}
	add	r3, sp, #72
	ldm	r3, {r0, r1}
	stm	sp, {r0, r1}
	mov	r1, ip
	add	r0, sp, #40
	ldm	r5, {r2, r3}
	mov	r5, ip
	bl	fopencookie(PLT)
	mov	fp, r0
	ldr	r0, .L52+208
	mov	r1, fp
.LPIC64:
	add	r0, pc
	bl	fputs(PLT)
	mov	r0, fp
	bl	fclose(PLT)
	ldr	r3, .L52+212
	ldr	r0, .L52+216
.LPIC65:
	add	r3, pc
	ldrd	r1, r2, [sp, #40]
.LPIC66:
	add	r0, pc
	ldr	r3, [r3]
	bl	printf(PLT)
	ldr	r3, .L52+220
	ldr	r0, .L52+224
.LPIC68:
	add	r0, pc
	ldr	r3, [r7, r3]
	ldr	r1, [r3]
	subs	r1, r1, r6
	it	ne
	movne	r1, #1
	bl	printf(PLT)
	movs	r0, #111
	bl	putchar_unlocked(PLT)
	movs	r0, #107
	bl	putchar_unlocked(PLT)
	movs	r0, #10
	bl	putchar_unlocked(PLT)
	bl	getchar_unlocked(PLT)
	mov	r1, r0
	mov	r0, r10
	bl	printf(PLT)
	ldr	r3, .L52+228
	ldr	r10, [r7, r3]
	ldr	r0, [r10]
	bl	fflush(PLT)
	mov	r1, r5
	ldr	r5, .L52+232
	ldr	r2, [r10]
.LPIC71:
	add	r5, pc
	mov	r0, r5
	bl	freopen(PLT)
	ldr	r0, .L52+236
.LPIC72:
	add	r0, pc
	bl	printf(PLT)
	ldr	r0, .L52+240
.LPIC73:
	add	r0, pc
	bl	puts(PLT)
	ldr	r0, [r10]
	bl	fflush(PLT)
	mov	r1, r9
	mov	r0, r5
	bl	fopen(PLT)
	mov	r1, r4
	mov	r2, r0
	mov	r0, r8
	bl	fgets(PLT)
	ldr	r3, .L52+244
	ldr	r1, .L52+248
	mov	r2, r8
.LPIC76:
	add	r1, pc
	ldr	r3, [r7, r3]
	ldr	r0, [r3]
	bl	fprintf(PLT)
	ldrb	r3, [sp, #100]	@ zero_extendqisi2
	cmp	r3, #105
	bne	.L41
	ldrb	r6, [sp, #114]	@ zero_extendqisi2
	sub	r3, r6, #97
	rsbs	r6, r3, #0
	adcs	r6, r6, r3
.L41:
	ldr	r0, .L52+252
	str	r6, [sp, #24]
.LPIC77:
	add	r0, pc
	bl	unlink(PLT)
	ldr	r0, .L52+256
.LPIC78:
	add	r0, pc
	bl	unlink(PLT)
	ldr	r0, .L52+260
.LPIC79:
	add	r0, pc
	bl	rmdir(PLT)
	ldr	r3, [sp, #24]
	cmp	r3, #0
	ite	eq
	moveq	r0, #1
	movne	r0, #3
	add	sp, sp, #204
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L51:
	mov	r0, r4
	bl	__uflow(PLT)
	mov	r6, r0
	b	.L39
.L50:
	mov	r0, r4
	bl	__uflow(PLT)
	b	.L37
.L49:
	mov	r0, r4
	bl	__uflow(PLT)
	mov	r2, r0
	b	.L35
.L53:
	.align	2
.L52:
	.word	.LC2-(.LPIC6+4)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC67+4)
	.word	.LC1-(.LPIC5+4)
	.word	.LC3-(.LPIC7+4)
	.word	.LC4-(.LPIC8+4)
	.word	.LC5-(.LPIC9+4)
	.word	.LC6-(.LPIC10+4)
	.word	.LC7-(.LPIC11+4)
	.word	.LC8-(.LPIC12+4)
	.word	.LC9-(.LPIC13+4)
	.word	.LC10-(.LPIC14+4)
	.word	.LC11-(.LPIC15+4)
	.word	.LC12-(.LPIC17+4)
	.word	.LC13-(.LPIC18+4)
	.word	.LC14-(.LPIC19+4)
	.word	.LC5-(.LPIC20+4)
	.word	.LC15-(.LPIC21+4)
	.word	.LC13-(.LPIC25+4)
	.word	.LC16-(.LPIC22+4)
	.word	.LC17-(.LPIC23+4)
	.word	.LC4-(.LPIC24+4)
	.word	.LC18-(.LPIC27+4)
	.word	.LC5-(.LPIC26+4)
	.word	.LC19-(.LPIC28+4)
	.word	.LC20-(.LPIC29+4)
	.word	.LC21-(.LPIC30+4)
	.word	.LC22-(.LPIC33+4)
	.word	.LC23-(.LPIC35+4)
	.word	.LC24-(.LPIC37+4)
	.word	.LC15-(.LPIC38+4)
	.word	.LANCHOR2-(.LPIC39+4)
	.word	.LC26-(.LPIC41+4)
	.word	.LC27-(.LPIC43+4)
	.word	.LC28-(.LPIC44+4)
	.word	.LC29-(.LPIC46+4)
	.word	.LC30-(.LPIC47+4)
	.word	.LC31-(.LPIC48+4)
	.word	.LC32-(.LPIC49+4)
	.word	.LC33-(.LPIC50+4)
	.word	.LC34-(.LPIC51+4)
	.word	.LC35-(.LPIC52+4)
	.word	.LC36-(.LPIC53+4)
	.word	.LC37-(.LPIC54+4)
	.word	.LC38-(.LPIC55+4)
	.word	.LC39-(.LPIC56+4)
	.word	.LC17-(.LPIC59+4)
	.word	.LC40-(.LPIC57+4)
	.word	give-(.LPIC58+4)
	.word	.LC15-(.LPIC61+4)
	.word	.LC41-(.LPIC60+4)
	.word	.LANCHOR0-(.LPIC62+4)
	.word	.LC18-(.LPIC63+4)
	.word	.LC42-(.LPIC64+4)
	.word	.LANCHOR1-(.LPIC65+4)
	.word	.LC43-(.LPIC66+4)
	.word	stdin(GOT)
	.word	.LC13-(.LPIC68+4)
	.word	stdout(GOT)
	.word	.LC4-(.LPIC71+4)
	.word	.LC44-(.LPIC72+4)
	.word	.LC45-(.LPIC73+4)
	.word	stderr(GOT)
	.word	.LC11-(.LPIC76+4)
	.word	.LC4-(.LPIC77+4)
	.word	.LC19-(.LPIC78+4)
	.word	.LC2-(.LPIC79+4)
	.size	main, .-main
	.section	.rodata
	.align	2
	.set	.LANCHOR2,. + 0
.LC25:
	.ascii	"12 words here\000"
	.space	6
	.data
	.align	2
	.set	.LANCHOR0,. + 0
	.type	left, %object
	.size	left, 4
left:
	.word	5
.LC0:
	.word	0
	.word	take
	.word	0
	.word	end
	.bss
	.align	2
	.set	.LANCHOR1,. + 0
	.type	closed, %object
	.size	closed, 4
closed:
	.space	4
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

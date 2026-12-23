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
	.file	"files.c"
	.text
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"%d\000"
	.align	2
.LC1:
	.ascii	" %d\012\000"
	.align	2
.LC2:
	.ascii	"%d + %d = %lf\000"
	.align	2
.LC3:
	.ascii	" %d %d %g\012\000"
	.align	2
.LC4:
	.ascii	"%5s\000"
	.align	2
.LC5:
	.ascii	" %s\000"
	.align	2
.LC6:
	.ascii	" %c\000"
	.align	2
.LC7:
	.ascii	" %d\000"
	.align	2
.LC8:
	.ascii	" %c\012\000"
	.align	2
.LC9:
	.ascii	"%ld %s\000"
	.align	2
.LC10:
	.ascii	"%ld %d\012\000"
	.align	2
.LC11:
	.ascii	"%d %d\012\000"
	.align	2
.LC12:
	.ascii	"lasm-test.txt\000"
	.align	2
.LC13:
	.ascii	"r\000"
	.align	2
.LC14:
	.ascii	"%d %s\012\000"
	.align	2
.LC15:
	.ascii	"w+\000"
	.align	2
.LC16:
	.ascii	"first line\012second %d %x\012last\000"
	.align	2
.LC17:
	.ascii	"%d\012\000"
	.align	2
.LC18:
	.ascii	"%s\000"
	.align	2
.LC19:
	.ascii	"second %d %x\000"
	.align	2
.LC20:
	.ascii	" %d %d %ld\012\000"
	.align	2
.LC21:
	.ascii	" %s %d %d\012\000"
	.align	2
.LC22:
	.ascii	"LINE\000"
	.align	2
.LC23:
	.ascii	"a\000"
	.align	2
.LC24:
	.ascii	"!\012\000"
	.align	2
.LC25:
	.ascii	"%ld\012\000"
	.align	2
.LC26:
	.ascii	"lasm-test-2.txt\000"
	.align	2
.LC27:
	.ascii	"[%s]\000"
	.align	2
.LC28:
	.ascii	"x\000"
	.align	2
.LC29:
	.ascii	"\012%d\000"
	.align	2
.LC30:
	.ascii	"%s, %s, %s\012\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 96
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r0, #0
	ldr	r5, .L8
	ldr	r4, .L8+4
	sub	sp, sp, #108
.LPIC0:
	add	r5, pc
	bl	fflush(PLT)
.LPIC1:
	add	r4, pc
	mov	r2, r5
	movs	r3, #13
	movs	r1, #1
	movs	r0, #4
	add	r8, sp, #16
	bl	syscall(PLT)
	mov	r1, r0
	mov	r0, r4
	ldr	r6, .L8+8
	bl	printf(PLT)
	mov	r2, r5
	movs	r3, #1
	movs	r1, #99
	movs	r0, #4
	add	r5, sp, #40
	bl	syscall(PLT)
	mov	r1, r0
	ldr	r0, .L8+12
.LPIC11:
	add	r6, pc
	add	r7, sp, #28
.LPIC3:
	add	r0, pc
	bl	printf(PLT)
	ldr	r0, .L8+16
	add	r3, sp, #32
	add	r2, sp, #20
	movs	r1, #0
.LPIC4:
	add	r0, pc
	strd	r1, r1, [sp, #8]
	strd	r1, r1, [sp, #24]
	mov	r1, r8
	bl	scanf(PLT)
	mov	r1, r0
	mov	r0, r4
	bl	printf(PLT)
	ldr	r0, .L8+20
	ldrd	r2, [sp, #32]
	strd	r2, [sp]
.LPIC6:
	add	r0, pc
	ldrd	r1, r2, [sp, #16]
	bl	printf(PLT)
	ldr	r0, .L8+24
	mov	r1, r5
.LPIC7:
	add	r0, pc
	bl	scanf(PLT)
	mov	r1, r0
	mov	r0, r4
	bl	printf(PLT)
	ldr	r0, .L8+28
	mov	r1, r5
.LPIC9:
	add	r0, pc
	bl	printf(PLT)
	bl	getchar(PLT)
	mov	r1, r0
	ldr	r0, .L8+32
.LPIC10:
	add	r0, pc
	bl	printf(PLT)
	ldr	r3, .L8+36
	movs	r0, #33
	ldr	r4, [r6, r3]
	add	r6, sp, #24
	ldr	r1, [r4]
	bl	ungetc(PLT)
	mov	r1, r0
	ldr	r0, .L8+40
.LPIC12:
	add	r0, pc
	bl	printf(PLT)
	bl	getchar(PLT)
	mov	r1, r0
	ldr	r0, .L8+44
.LPIC13:
	add	r0, pc
	bl	printf(PLT)
	ldr	r2, [r4]
	mov	r1, r7
	mov	r0, r6
	bl	getline(PLT)
	mov	r1, r0
	ldr	r0, .L8+48
	ldr	r2, [sp, #24]
.LPIC14:
	add	r0, pc
	bl	printf(PLT)
	ldr	r2, [r4]
	mov	r1, r7
	mov	r0, r6
	bl	getline(PLT)
	ldr	r3, [sp, #24]
	mov	r1, r0
	add	r3, r3, r0
	ldr	r0, .L8+52
.LPIC15:
	add	r0, pc
	ldrb	r2, [r3, #-1]	@ zero_extendqisi2
	sub	r2, #121
	clz	r2, r2
	lsrs	r2, r2, #5
	bl	printf(PLT)
	b	.L2
.L3:
	bl	putchar(PLT)
.L2:
	bl	getchar(PLT)
	adds	r3, r0, #1
	bne	.L3
	ldr	r7, .L8+56
	ldr	r0, [r4]
.LPIC16:
	add	r7, pc
	bl	feof(PLT)
	mov	r1, r8
	mov	r4, r0
	mov	r0, r7
	ldr	r6, .L8+60
	bl	scanf(PLT)
	mov	r2, r0
	ldr	r0, .L8+64
	subs	r1, r4, #0
	it	ne
	movne	r1, #1
	ldr	r8, .L8+68
.LPIC17:
	add	r0, pc
.LPIC18:
	add	r6, pc
	bl	printf(PLT)
	ldr	r0, [sp, #24]
	bl	free(PLT)
.LPIC19:
	add	r8, pc
	mov	r0, r6
	ldr	r9, .L8+72
	bl	remove(PLT)
	mov	r1, r8
	mov	r0, r6
.LPIC25:
	add	r9, pc
	bl	fopen(PLT)
	mov	r4, r0
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	bl	strerror(PLT)
	clz	r1, r4
	mov	r2, r0
	ldr	r0, .L8+76
	lsrs	r1, r1, #5
.LPIC21:
	add	r0, pc
	bl	printf(PLT)
	ldr	r1, .L8+80
	mov	r0, r6
.LPIC22:
	add	r1, pc
	bl	fopen(PLT)
	ldr	r1, .L8+84
	movs	r3, #255
	movs	r2, #42
.LPIC24:
	add	r1, pc
	mov	r4, r0
	bl	fprintf(PLT)
	mov	r1, r0
	mov	r0, r9
	bl	printf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	mov	r0, r4
	bl	ftell(PLT)
	mov	r10, r0
	mov	r0, r4
	bl	fgetc(PLT)
	mov	r2, r0
	ldr	r0, .L8+88
	mov	r1, r10
.LPIC26:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r4
	bl	rewind(PLT)
	mov	r2, r4
	movs	r1, #64
	mov	r0, r5
	bl	fgets(PLT)
	mov	r1, r0
	ldr	r0, .L8+92
.LPIC27:
	add	r0, pc
	bl	printf(PLT)
	ldr	r1, .L8+96
	add	r3, sp, #12
	add	r2, sp, #8
.LPIC28:
	add	r1, pc
	mov	r0, r4
	bl	fscanf(PLT)
	mov	r1, r0
	mov	r0, r7
	bl	printf(PLT)
	mov	r0, r4
	ldrd	r10, fp, [sp, #8]
	bl	ftell(PLT)
	mov	r3, r0
	ldr	r0, .L8+100
	mov	r2, fp
	mov	r1, r10
.LPIC30:
	add	r0, pc
	bl	printf(PLT)
	movs	r2, #2
	mvn	r1, #3
	mov	r0, r4
	bl	fseek(PLT)
	movs	r2, #64
	movs	r1, #0
	mov	r0, r5
	bl	memset(PLT)
	mov	r3, r4
	movs	r2, #10
	movs	r1, #1
	mov	r0, r5
	bl	fread(PLT)
	mov	r1, r0
	mov	r0, r7
	bl	printf(PLT)
	mov	r0, r4
	bl	feof(PLT)
	mov	r7, r0
	mov	r0, r4
	bl	ferror(PLT)
	subs	r3, r0, #0
	ldr	r0, .L8+104
	it	ne
	movne	r3, #1
	subs	r2, r7, #0
	mov	r1, r5
	it	ne
	movne	r2, #1
.LPIC32:
	add	r0, pc
	bl	printf(PLT)
	movs	r2, #0
	movs	r1, #6
	mov	r0, r4
	bl	fseek(PLT)
	ldr	r0, .L8+108
	mov	r3, r4
	movs	r2, #4
	movs	r1, #1
.LPIC33:
	add	r0, pc
	bl	fwrite(PLT)
	mov	r0, r4
	bl	fclose(PLT)
	ldr	r1, .L8+112
	mov	r0, r6
	ldr	r7, .L8+116
.LPIC34:
	add	r1, pc
	bl	fopen(PLT)
	ldr	r1, .L8+120
	mov	r4, r0
.LPIC45:
	add	r7, pc
.LPIC36:
	add	r1, pc
	bl	fprintf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	mov	r0, r4
	bl	ftell(PLT)
	mov	r1, r0
	ldr	r0, .L8+124
.LPIC37:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r4
	ldr	r4, .L8+128
	bl	fclose(PLT)
	mov	r0, r6
.LPIC38:
	add	r4, pc
	mov	r1, r4
	bl	rename(PLT)
	mov	r1, r8
	mov	r0, r6
	bl	fopen(PLT)
	clz	r1, r0
	mov	r0, r9
	lsrs	r1, r1, #5
	bl	printf(PLT)
	mov	r1, r8
	mov	r0, r4
	bl	fopen(PLT)
	mov	r6, r0
	b	.L4
.L5:
	bl	printf(PLT)
.L4:
	movs	r1, #8
	mov	r2, r6
	mov	r0, r5
	bl	fgets(PLT)
	mov	r1, r5
	mov	r4, r0
	mov	r0, r7
	cmp	r4, #0
	bne	.L5
	ldr	r0, .L8+132
	movs	r2, #1
	mov	r3, r6
	mov	r1, r2
.LPIC46:
	add	r0, pc
	bl	fwrite(PLT)
	mov	r1, r0
	ldr	r0, .L8+136
.LPIC47:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r6
	bl	ferror(PLT)
	subs	r1, r0, #0
	ldr	r0, .L8+140
	it	ne
	movne	r1, #1
.LPIC48:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r6
	bl	clearerr(PLT)
	mov	r0, r6
	bl	ferror(PLT)
	subs	r1, r0, #0
	ldr	r0, .L8+144
	it	ne
	movne	r1, #1
.LPIC49:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r6
	ldr	r6, .L8+148
	bl	fclose(PLT)
.LPIC50:
	add	r6, pc
	mov	r0, r6
	bl	remove(PLT)
	mov	r5, r0
	mov	r0, r6
	str	r5, [sp, #8]
	bl	remove(PLT)
	mov	r2, r0
	ldr	r0, .L8+152
	mov	r1, r5
.LPIC52:
	add	r0, pc
	bl	printf(PLT)
	movs	r0, #22
	bl	strerror(PLT)
	mov	r5, r0
	mov	r0, r4
	bl	strerror(PLT)
	mov	r6, r0
	movw	r0, #1234
	bl	strerror(PLT)
	mov	r3, r0
	ldr	r0, .L8+156
	mov	r2, r6
	mov	r1, r5
.LPIC53:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r4
	add	sp, sp, #108
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L9:
	.align	2
.L8:
	.word	.LANCHOR0-(.LPIC0+4)
	.word	.LC0-(.LPIC1+4)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC11+4)
	.word	.LC1-(.LPIC3+4)
	.word	.LC2-(.LPIC4+4)
	.word	.LC3-(.LPIC6+4)
	.word	.LC4-(.LPIC7+4)
	.word	.LC5-(.LPIC9+4)
	.word	.LC6-(.LPIC10+4)
	.word	stdin(GOT)
	.word	.LC7-(.LPIC12+4)
	.word	.LC8-(.LPIC13+4)
	.word	.LC9-(.LPIC14+4)
	.word	.LC10-(.LPIC15+4)
	.word	.LC0-(.LPIC16+4)
	.word	.LC12-(.LPIC18+4)
	.word	.LC11-(.LPIC17+4)
	.word	.LC13-(.LPIC19+4)
	.word	.LC17-(.LPIC25+4)
	.word	.LC14-(.LPIC21+4)
	.word	.LC15-(.LPIC22+4)
	.word	.LC16-(.LPIC24+4)
	.word	.LC10-(.LPIC26+4)
	.word	.LC18-(.LPIC27+4)
	.word	.LC19-(.LPIC28+4)
	.word	.LC20-(.LPIC30+4)
	.word	.LC21-(.LPIC32+4)
	.word	.LC22-(.LPIC33+4)
	.word	.LC23-(.LPIC34+4)
	.word	.LC27-(.LPIC45+4)
	.word	.LC24-(.LPIC36+4)
	.word	.LC25-(.LPIC37+4)
	.word	.LC26-(.LPIC38+4)
	.word	.LC28-(.LPIC46+4)
	.word	.LC29-(.LPIC47+4)
	.word	.LC7-(.LPIC48+4)
	.word	.LC1-(.LPIC49+4)
	.word	.LC26-(.LPIC50+4)
	.word	.LC11-(.LPIC52+4)
	.word	.LC30-(.LPIC53+4)
	.size	main, .-main
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	hello.0, %object
	.size	hello.0, 14
hello.0:
	.ascii	"from syscall\012\000"
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

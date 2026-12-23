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
	.ascii	"%d + %d = %lf\000"
	.align	2
.LC1:
	.ascii	"%d\000"
	.align	2
.LC2:
	.ascii	" %d %d %g\012\000"
	.align	2
.LC3:
	.ascii	"%5s\000"
	.align	2
.LC4:
	.ascii	" %s\000"
	.align	2
.LC5:
	.ascii	" %c\000"
	.align	2
.LC6:
	.ascii	" %d\000"
	.align	2
.LC7:
	.ascii	" %c\012\000"
	.align	2
.LC8:
	.ascii	"%ld %s\000"
	.align	2
.LC9:
	.ascii	"%ld %d\012\000"
	.align	2
.LC10:
	.ascii	"%d %d\012\000"
	.align	2
.LC11:
	.ascii	"lasm-test.txt\000"
	.align	2
.LC12:
	.ascii	"r\000"
	.align	2
.LC13:
	.ascii	"%d %s\012\000"
	.align	2
.LC14:
	.ascii	"w+\000"
	.align	2
.LC15:
	.ascii	"first line\012second %d %x\012last\000"
	.align	2
.LC16:
	.ascii	"%d\012\000"
	.align	2
.LC17:
	.ascii	"%s\000"
	.align	2
.LC18:
	.ascii	"second %d %x\000"
	.align	2
.LC19:
	.ascii	" %d %d %ld\012\000"
	.align	2
.LC20:
	.ascii	" %s %d %d\012\000"
	.align	2
.LC21:
	.ascii	"LINE\000"
	.align	2
.LC22:
	.ascii	"a\000"
	.align	2
.LC23:
	.ascii	"!\012\000"
	.align	2
.LC24:
	.ascii	"%ld\012\000"
	.align	2
.LC25:
	.ascii	"lasm-test-2.txt\000"
	.align	2
.LC26:
	.ascii	"[%s]\000"
	.align	2
.LC27:
	.ascii	"x\000"
	.align	2
.LC28:
	.ascii	"\012%d\000"
	.align	2
.LC29:
	.ascii	" %d\012\000"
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
	movs	r5, #0
	ldr	r0, .L8
	sub	sp, sp, #108
	ldr	r6, .L8+4
	add	r8, sp, #16
	add	r3, sp, #32
	add	r2, sp, #20
	mov	r1, r8
.LPIC1:
	add	r6, pc
.LPIC0:
	add	r0, pc
	strd	r5, r5, [sp, #8]
	add	r7, sp, #28
	strd	r5, r5, [sp, #24]
	bl	scanf(PLT)
	mov	r1, r0
	mov	r0, r6
	bl	printf(PLT)
	ldr	r0, .L8+8
	ldrd	r2, [sp, #32]
	strd	r2, [sp]
.LPIC2:
	add	r0, pc
	add	r5, sp, #40
	ldrd	r1, r2, [sp, #16]
	bl	printf(PLT)
	ldr	r0, .L8+12
	mov	r1, r5
	ldr	r4, .L8+16
.LPIC3:
	add	r0, pc
	bl	scanf(PLT)
	mov	r1, r0
	mov	r0, r6
.LPIC7:
	add	r4, pc
	bl	printf(PLT)
	ldr	r0, .L8+20
	mov	r1, r5
	add	r6, sp, #24
.LPIC5:
	add	r0, pc
	bl	printf(PLT)
	bl	getchar(PLT)
	mov	r1, r0
	ldr	r0, .L8+24
.LPIC6:
	add	r0, pc
	bl	printf(PLT)
	ldr	r3, .L8+28
	movs	r0, #33
	ldr	r4, [r4, r3]
	ldr	r1, [r4]
	bl	ungetc(PLT)
	mov	r1, r0
	ldr	r0, .L8+32
.LPIC8:
	add	r0, pc
	bl	printf(PLT)
	bl	getchar(PLT)
	mov	r1, r0
	ldr	r0, .L8+36
.LPIC9:
	add	r0, pc
	bl	printf(PLT)
	ldr	r2, [r4]
	mov	r1, r7
	mov	r0, r6
	bl	getline(PLT)
	mov	r1, r0
	ldr	r0, .L8+40
	ldr	r2, [sp, #24]
.LPIC10:
	add	r0, pc
	bl	printf(PLT)
	ldr	r2, [r4]
	mov	r1, r7
	mov	r0, r6
	bl	getline(PLT)
	ldr	r3, [sp, #24]
	mov	r1, r0
	add	r3, r3, r0
	ldr	r0, .L8+44
.LPIC11:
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
	ldr	r7, .L8+48
	ldr	r0, [r4]
.LPIC12:
	add	r7, pc
	bl	feof(PLT)
	mov	r1, r8
	mov	r4, r0
	mov	r0, r7
	ldr	r6, .L8+52
	bl	scanf(PLT)
	mov	r2, r0
	ldr	r0, .L8+56
	subs	r1, r4, #0
	it	ne
	movne	r1, #1
	ldr	r8, .L8+60
.LPIC13:
	add	r0, pc
.LPIC14:
	add	r6, pc
	bl	printf(PLT)
	ldr	r0, [sp, #24]
	bl	free(PLT)
.LPIC15:
	add	r8, pc
	mov	r0, r6
	ldr	r9, .L8+64
	bl	remove(PLT)
	mov	r1, r8
	mov	r0, r6
.LPIC21:
	add	r9, pc
	bl	fopen(PLT)
	mov	r4, r0
	bl	__errno_location(PLT)
	ldr	r0, [r0]
	bl	strerror(PLT)
	clz	r1, r4
	mov	r2, r0
	ldr	r0, .L8+68
	lsrs	r1, r1, #5
.LPIC17:
	add	r0, pc
	bl	printf(PLT)
	ldr	r1, .L8+72
	mov	r0, r6
.LPIC18:
	add	r1, pc
	bl	fopen(PLT)
	ldr	r1, .L8+76
	movs	r3, #255
	movs	r2, #42
.LPIC20:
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
	ldr	r0, .L8+80
	mov	r1, r10
.LPIC22:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r4
	bl	rewind(PLT)
	mov	r2, r4
	movs	r1, #64
	mov	r0, r5
	bl	fgets(PLT)
	mov	r1, r0
	ldr	r0, .L8+84
.LPIC23:
	add	r0, pc
	bl	printf(PLT)
	ldr	r1, .L8+88
	add	r3, sp, #12
	add	r2, sp, #8
.LPIC24:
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
	ldr	r0, .L8+92
	mov	r2, fp
	mov	r1, r10
.LPIC26:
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
	ldr	r0, .L8+96
	it	ne
	movne	r3, #1
	subs	r2, r7, #0
	mov	r1, r5
	it	ne
	movne	r2, #1
.LPIC28:
	add	r0, pc
	bl	printf(PLT)
	movs	r2, #0
	movs	r1, #6
	mov	r0, r4
	bl	fseek(PLT)
	ldr	r0, .L8+100
	mov	r3, r4
	movs	r2, #4
	movs	r1, #1
.LPIC29:
	add	r0, pc
	bl	fwrite(PLT)
	mov	r0, r4
	bl	fclose(PLT)
	ldr	r1, .L8+104
	mov	r0, r6
	ldr	r7, .L8+108
.LPIC30:
	add	r1, pc
	bl	fopen(PLT)
	ldr	r1, .L8+112
	mov	r4, r0
.LPIC41:
	add	r7, pc
.LPIC32:
	add	r1, pc
	bl	fprintf(PLT)
	mov	r0, r4
	bl	fflush(PLT)
	mov	r0, r4
	bl	ftell(PLT)
	mov	r1, r0
	ldr	r0, .L8+116
.LPIC33:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r4
	ldr	r4, .L8+120
	bl	fclose(PLT)
	mov	r0, r6
.LPIC34:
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
	ldr	r0, .L8+124
	movs	r2, #1
	mov	r3, r6
	mov	r1, r2
.LPIC42:
	add	r0, pc
	bl	fwrite(PLT)
	mov	r1, r0
	ldr	r0, .L8+128
.LPIC43:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r6
	bl	ferror(PLT)
	subs	r1, r0, #0
	ldr	r0, .L8+132
	it	ne
	movne	r1, #1
.LPIC44:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r6
	bl	clearerr(PLT)
	mov	r0, r6
	bl	ferror(PLT)
	subs	r1, r0, #0
	ldr	r0, .L8+136
	it	ne
	movne	r1, #1
.LPIC45:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r6
	ldr	r6, .L8+140
	bl	fclose(PLT)
.LPIC46:
	add	r6, pc
	mov	r0, r6
	bl	remove(PLT)
	mov	r5, r0
	mov	r0, r6
	str	r5, [sp, #8]
	bl	remove(PLT)
	mov	r2, r0
	ldr	r0, .L8+144
	mov	r1, r5
.LPIC48:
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
	ldr	r0, .L8+148
	mov	r2, r6
	mov	r1, r5
.LPIC49:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r4
	add	sp, sp, #108
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L9:
	.align	2
.L8:
	.word	.LC0-(.LPIC0+4)
	.word	.LC1-(.LPIC1+4)
	.word	.LC2-(.LPIC2+4)
	.word	.LC3-(.LPIC3+4)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC7+4)
	.word	.LC4-(.LPIC5+4)
	.word	.LC5-(.LPIC6+4)
	.word	stdin(GOT)
	.word	.LC6-(.LPIC8+4)
	.word	.LC7-(.LPIC9+4)
	.word	.LC8-(.LPIC10+4)
	.word	.LC9-(.LPIC11+4)
	.word	.LC1-(.LPIC12+4)
	.word	.LC11-(.LPIC14+4)
	.word	.LC10-(.LPIC13+4)
	.word	.LC12-(.LPIC15+4)
	.word	.LC16-(.LPIC21+4)
	.word	.LC13-(.LPIC17+4)
	.word	.LC14-(.LPIC18+4)
	.word	.LC15-(.LPIC20+4)
	.word	.LC9-(.LPIC22+4)
	.word	.LC17-(.LPIC23+4)
	.word	.LC18-(.LPIC24+4)
	.word	.LC19-(.LPIC26+4)
	.word	.LC20-(.LPIC28+4)
	.word	.LC21-(.LPIC29+4)
	.word	.LC22-(.LPIC30+4)
	.word	.LC26-(.LPIC41+4)
	.word	.LC23-(.LPIC32+4)
	.word	.LC24-(.LPIC33+4)
	.word	.LC25-(.LPIC34+4)
	.word	.LC27-(.LPIC42+4)
	.word	.LC28-(.LPIC43+4)
	.word	.LC6-(.LPIC44+4)
	.word	.LC29-(.LPIC45+4)
	.word	.LC25-(.LPIC46+4)
	.word	.LC10-(.LPIC48+4)
	.word	.LC30-(.LPIC49+4)
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

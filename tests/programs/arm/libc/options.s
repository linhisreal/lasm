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
	.file	"options.c"
	.text
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC38:
	.ascii	"\000"
	.align	2
.LC39:
	.ascii	"-- %s\012\000"
	.align	2
.LC40:
	.ascii	"%d %d '%s' %d %d %d\012\000"
	.align	2
.LC41:
	.ascii	"[%s]\000"
	.text
	.align	1
	.p2align 2,,3
	.global	walk
	.syntax unified
	.thumb
	.thumb_func
	.type	walk, %function
walk:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r2
	ldr	r3, [r2]
	sub	sp, sp, #44
	ldr	r10, .L22
	mov	r5, r0
.LPIC2:
	add	r10, pc
	str	r1, [sp, #16]
	cmp	r3, #0
	beq	.L14
	mov	fp, #0
.L3:
	ldr	r3, [r2, #4]!
	add	fp, fp, #1
	cmp	r3, #0
	bne	.L3
.L2:
	ldr	r0, .L22+4
	ldr	r1, [sp, #16]
.LPIC1:
	add	r0, pc
	ldr	r8, .L22+8
	bl	printf(PLT)
	ldr	r2, .L22+12
	ldr	r1, .L22+16
	movs	r0, #0
	ldr	r3, .L22+20
.LPIC0:
	add	r8, pc
.LPIC3:
	add	r1, pc
	ldr	r7, [r10, r2]
.LPIC5:
	add	r3, pc
	ldr	r2, .L22+24
	str	r0, [r1]
	str	r0, [r7]
	ldr	r9, [r10, r2]
	str	r3, [sp, #24]
	ldr	r3, .L22+28
	str	r7, [sp, #20]
.LPIC4:
	add	r3, pc
	str	r3, [sp, #28]
.L11:
	movs	r0, #0
	mov	r3, #-1
	str	r3, [sp, #36]
	bl	fflush(PLT)
	add	r3, sp, #36
	cmp	r5, #0
	beq	.L19
	cmp	r5, #1
	beq	.L20
	str	r3, [sp]
	mov	r1, r4
	ldr	r3, [sp, #24]
	mov	r0, fp
	ldr	r2, [sp, #16]
	bl	getopt_long_only(PLT)
	mov	r6, r0
.L5:
	ldr	r3, [r9]
	ldr	r2, [sp, #20]
	ldr	r0, .L22+32
	cmp	r3, #0
	it	eq
	moveq	r3, r8
	cmp	r6, #63
	ldr	r2, [r2]
.LPIC9:
	add	r0, pc
	beq	.L21
	ldr	r0, [r0]
	mov	ip, #0
	str	r0, [sp, #8]
	mov	r1, r6
	ldr	r0, .L22+36
	ldr	r7, [sp, #36]
.LPIC8:
	add	r0, pc
	strd	ip, r7, [sp]
	bl	printf(PLT)
	adds	r6, r6, #1
	bne	.L11
	cmp	fp, #1
	ble	.L12
	ldr	r6, .L22+40
	adds	r5, r4, #4
	add	r4, r4, fp, lsl #2
.LPIC10:
	add	r6, pc
.L13:
	ldr	r1, [r5], #4
	mov	r0, r6
	bl	printf(PLT)
	cmp	r5, r4
	bne	.L13
.L12:
	ldr	r0, .L22+44
.LPIC11:
	add	r0, pc
	bl	puts(PLT)
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L21:
	ldr	r0, .L22+48
	mov	r1, r6
	ldr	r6, [sp, #36]
.LPIC7:
	add	r0, pc
	ldr	r0, [r0]
	str	r0, [sp, #8]
	ldr	r0, .L22+52
	str	r6, [sp, #4]
	ldr	r0, [r10, r0]
	ldr	r0, [r0]
	str	r0, [sp]
	ldr	r0, .L22+56
.LPIC6:
	add	r0, pc
	bl	printf(PLT)
	b	.L11
.L19:
	ldr	r2, [sp, #16]
	mov	r1, r4
	mov	r0, fp
	bl	getopt(PLT)
	mov	r6, r0
	b	.L5
.L20:
	add	r3, sp, #36
	ldr	r2, [sp, #16]
	str	r3, [sp]
	mov	r1, r4
	ldr	r3, [sp, #28]
	mov	r0, fp
	bl	getopt_long(PLT)
	mov	r6, r0
	b	.L5
.L14:
	mov	fp, r3
	b	.L2
.L23:
	.align	2
.L22:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC2+4)
	.word	.LC39-(.LPIC1+4)
	.word	.LC38-(.LPIC0+4)
	.word	optind(GOT)
	.word	.LANCHOR0-(.LPIC3+4)
	.word	.LANCHOR1-(.LPIC5+4)
	.word	optarg(GOT)
	.word	.LANCHOR1-(.LPIC4+4)
	.word	.LANCHOR0-(.LPIC9+4)
	.word	.LC40-(.LPIC8+4)
	.word	.LC41-(.LPIC10+4)
	.word	.LC38-(.LPIC11+4)
	.word	.LANCHOR0-(.LPIC7+4)
	.word	optopt(GOT)
	.word	.LC40-(.LPIC6+4)
	.size	walk, .-walk
	.section	.rodata.str1.4
	.align	2
.LC43:
	.ascii	"ab:c::\000"
	.align	2
.LC45:
	.ascii	"+ab:\000"
	.align	2
.LC47:
	.ascii	"-ab:\000"
	.align	2
.LC49:
	.ascii	"ab:\000"
	.align	2
.LC50:
	.ascii	":ab:\000"
	.align	2
.LC52:
	.ascii	"af:l::\000"
	.align	2
.LC54:
	.ascii	"a\000"
	.align	2
.LC56:
	.ascii	"af:\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 240
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	movs	r0, #0
	sub	sp, sp, #244
	bl	fflush(PLT)
	movs	r1, #2
	movs	r0, #1
	add	r5, sp, #36
	bl	dup2(PLT)
	ldr	ip, .L26
	add	lr, sp, #140
.LPIC12:
	add	ip, pc
	mov	r4, ip
	ldmia	ip!, {r0, r1, r2, r3}
	stmia	lr!, {r0, r1, r2, r3}
	ldmia	ip!, {r0, r1, r2, r3}
	stmia	lr!, {r0, r1, r2, r3}
	ldm	ip, {r0, r1, r2, r3}
	stm	lr, {r0, r1, r2, r3}
	ldr	r1, .L26+4
	add	r2, sp, #140
	movs	r0, #0
.LPIC13:
	add	r1, pc
	bl	walk(PLT)
	add	ip, r4, #48
	ldmia	ip!, {r0, r1, r2, r3}
	stmia	r5!, {r0, r1, r2, r3}
	ldr	r1, .L26+8
	add	r2, sp, #36
	movs	r0, #0
.LPIC15:
	add	r1, pc
	ldr	r3, [ip]
	str	r3, [r5]
	bl	walk(PLT)
	add	ip, r4, #68
	add	r5, sp, #56
	ldmia	ip!, {r0, r1, r2, r3}
	stmia	r5!, {r0, r1, r2, r3}
	ldr	r1, .L26+12
	add	r2, sp, #56
	movs	r0, #0
.LPIC17:
	add	r1, pc
	ldr	r3, [ip]
	str	r3, [r5]
	add	r5, r4, #88
	bl	walk(PLT)
	add	ip, sp, #4
	ldm	r5, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
	ldr	r1, .L26+16
	mov	r2, ip
	movs	r0, #0
.LPIC19:
	add	r1, pc
	bl	walk(PLT)
	ldm	r5, {r0, r1, r2, r3}
	add	r5, sp, #20
	stm	r5, {r0, r1, r2, r3}
	mov	r2, r5
	ldr	r1, .L26+20
	movs	r0, #0
.LPIC21:
	add	r1, pc
	bl	walk(PLT)
	add	lr, r4, #104
	add	ip, sp, #188
	ldmia	lr!, {r0, r1, r2, r3}
	stmia	ip!, {r0, r1, r2, r3}
	ldmia	lr!, {r0, r1, r2, r3}
	stmia	ip!, {r0, r1, r2, r3}
	ldmia	lr!, {r0, r1, r2, r3}
	stmia	ip!, {r0, r1, r2, r3}
	ldr	r1, .L26+24
	add	r2, sp, #188
	movs	r0, #1
.LPIC23:
	add	r1, pc
	ldr	r3, [lr]
	str	r3, [ip]
	bl	walk(PLT)
	add	lr, r4, #156
	add	ip, sp, #76
	ldmia	lr!, {r0, r1, r2, r3}
	stmia	ip!, {r0, r1, r2, r3}
	ldm	lr, {r0, r1, r2}
	stm	ip, {r0, r1, r2}
	ldr	r1, .L26+28
	add	r2, sp, #76
	movs	r0, #1
.LPIC25:
	add	r1, pc
	bl	walk(PLT)
	add	ip, r4, #184
	add	r4, sp, #104
	ldmia	ip!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldmia	ip!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldr	r1, .L26+32
	add	r2, sp, #104
	movs	r0, #2
.LPIC27:
	add	r1, pc
	ldr	r3, [ip]
	str	r3, [r4]
	bl	walk(PLT)
	movs	r0, #0
	add	sp, sp, #244
	@ sp needed
	pop	{r4, r5, pc}
.L27:
	.align	2
.L26:
	.word	.LANCHOR2-(.LPIC12+4)
	.word	.LC43-(.LPIC13+4)
	.word	.LC45-(.LPIC15+4)
	.word	.LC47-(.LPIC17+4)
	.word	.LC49-(.LPIC19+4)
	.word	.LC50-(.LPIC21+4)
	.word	.LC52-(.LPIC23+4)
	.word	.LC54-(.LPIC25+4)
	.word	.LC56-(.LPIC27+4)
	.size	main, .-main
	.section	.rodata.str1.4
	.align	2
.LC0:
	.ascii	"prog\000"
	.align	2
.LC32:
	.ascii	"-all\000"
	.align	2
.LC33:
	.ascii	"-file\000"
	.align	2
.LC18:
	.ascii	"x\000"
	.align	2
.LC1:
	.ascii	"-a\000"
	.align	2
.LC34:
	.ascii	"-lo\000"
	.align	2
.LC35:
	.ascii	"-zz\000"
	.align	2
.LC36:
	.ascii	"end\000"
	.align	2
.LC27:
	.ascii	"--al\000"
	.align	2
.LC28:
	.ascii	"--fi=1\000"
	.align	2
.LC29:
	.ascii	"--none\000"
	.align	2
.LC30:
	.ascii	"--all=1\000"
	.align	2
.LC17:
	.ascii	"--file\000"
	.align	2
.LC15:
	.ascii	"rest\000"
	.align	2
.LC16:
	.ascii	"--all\000"
	.align	2
.LC19:
	.ascii	"--file=y\000"
	.align	2
.LC20:
	.ascii	"--level\000"
	.align	2
.LC21:
	.ascii	"--level=3\000"
	.align	2
.LC22:
	.ascii	"--loud\000"
	.align	2
.LC23:
	.ascii	"-f\000"
	.align	2
.LC24:
	.ascii	"z\000"
	.align	2
.LC25:
	.ascii	"-l9\000"
	.align	2
.LC13:
	.ascii	"-x\000"
	.align	2
.LC4:
	.ascii	"-b\000"
	.align	2
.LC2:
	.ascii	"one\000"
	.align	2
.LC8:
	.ascii	"two\000"
	.align	2
.LC3:
	.ascii	"-bval\000"
	.align	2
.LC5:
	.ascii	"val\000"
	.align	2
.LC6:
	.ascii	"-c\000"
	.align	2
.LC7:
	.ascii	"-cx\000"
	.align	2
.LC9:
	.ascii	"--\000"
	.global	names
	.align	2
.LC57:
	.ascii	"all\000"
	.align	2
.LC58:
	.ascii	"also\000"
	.align	2
.LC59:
	.ascii	"file\000"
	.align	2
.LC60:
	.ascii	"level\000"
	.align	2
.LC61:
	.ascii	"loud\000"
	.global	loud
	.data
	.align	2
	.set	.LANCHOR2,. + 0
.LC42:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC1
	.word	0
.LC44:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC1
	.word	0
.LC46:
	.word	.LC0
	.word	.LC2
	.word	.LC1
	.word	.LC8
	.word	0
.LC48:
	.word	.LC0
	.word	.LC13
	.word	.LC4
	.word	0
.LC51:
	.word	.LC0
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.word	.LC19
	.word	.LC20
	.word	.LC21
	.word	.LC22
	.word	.LC23
	.word	.LC24
	.word	.LC25
	.word	0
.LC53:
	.word	.LC0
	.word	.LC27
	.word	.LC28
	.word	.LC29
	.word	.LC30
	.word	.LC17
	.word	0
.LC55:
	.word	.LC0
	.word	.LC32
	.word	.LC33
	.word	.LC18
	.word	.LC1
	.word	.LC34
	.word	.LC35
	.word	.LC36
	.word	0
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	loud, %object
	.size	loud, 4
loud:
	.space	4
	.section	.data.rel.ro.local,"aw"
	.align	2
	.set	.LANCHOR1,. + 0
	.type	names, %object
	.size	names, 96
names:
	.word	.LC57
	.word	0
	.word	0
	.word	97
	.word	.LC58
	.word	1
	.word	0
	.word	65
	.word	.LC59
	.word	1
	.word	0
	.word	102
	.word	.LC60
	.word	2
	.word	0
	.word	108
	.word	.LC61
	.word	0
	.word	loud
	.word	7
	.word	0
	.space	12
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

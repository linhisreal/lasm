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
	.file	"zones.c"
	.text
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"TZ\000"
	.align	2
.LC1:
	.ascii	"%s: %s %s %ld %d\012\000"
	.align	2
.LC2:
	.ascii	"%Y-%m-%d %H:%M:%S %Z %z %j\000"
	.align	2
.LC3:
	.ascii	" \000"
	.align	2
.LC4:
	.ascii	"%s %s %d\012\000"
	.align	2
.LC5:
	.ascii	"  %lld\000"
	.align	2
.LC6:
	.ascii	" %d %d\012\000"
	.align	2
.LC7:
	.ascii	"\000"
	.align	2
.LC8:
	.ascii	"  %d\012\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 176
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L8+8
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r4, .L8+12
.LPIC3:
	add	r3, pc
	vpush.64	{d8}
	sub	sp, sp, #188
	ldr	r0, .L8+16
	ldr	r1, .L8+20
	add	fp, sp, #104
	ldr	r4, [r3, r4]
	str	r4, [sp, #44]
	add	r4, sp, #56
	ldr	r2, .L8+24
	ldr	r0, [r3, r0]
	str	r0, [sp, #36]
.LPIC0:
	add	r2, pc
	vldr.64	d8, .L8	@ int
	ldr	r3, [r3, r1]
	str	r3, [sp, #40]
	add	r3, sp, #48
	str	r3, [sp, #16]
	ldr	r3, .L8+28
.LPIC2:
	add	r3, pc
	str	r3, [sp, #28]
	ldr	r3, .L8+32
.LPIC4:
	add	r3, pc
	str	r3, [sp, #32]
	mov	r3, r2
	subs	r2, r2, #4
	adds	r3, r3, #44
	str	r2, [sp, #20]
	str	r3, [sp, #24]
.L3:
	ldr	r3, [sp, #20]
	movs	r2, #1
	ldr	r0, [sp, #28]
	ldr	r8, .L8+36
	ldr	r5, [r3, #4]!
	str	r3, [sp, #20]
.LPIC6:
	add	r8, pc
	mov	r1, r5
	ldr	r10, .L8+40
	bl	setenv(PLT)
	bl	tzset(PLT)
	ldr	r3, [sp, #36]
	ldr	r2, [sp, #44]
	mov	r1, r5
	ldr	r5, [sp, #40]
.LPIC8:
	add	r10, pc
	ldr	r3, [r3]
	subs	r0, r3, #0
	ldr	r3, [r2, #4]
	it	ne
	movne	r0, #1
	ldr	r2, [r2]
	str	r0, [sp, #4]
	ldr	r0, [sp, #32]
	ldr	r5, [r5]
	str	r5, [sp]
	ldr	r5, .L8+44
	str	r3, [sp, #12]
	bl	printf(PLT)
.LPIC5:
	add	r5, pc
	ldr	r3, .L8+48
	add	r9, r5, #56
.LPIC7:
	add	r3, pc
	str	r3, [sp, #12]
.L2:
	ldr	r3, [r5], #4
	mov	r7, r4
	ldr	r0, [sp, #16]
	str	r3, [sp, #48]
	asrs	r3, r3, #31
	str	r3, [sp, #52]
	bl	__localtime64(PLT)
	mov	r6, r0
	ldmia	r6!, {r0, r1, r2, r3}
	stmia	r7!, {r0, r1, r2, r3}
	ldmia	r6!, {r0, r1, r2, r3}
	stmia	r7!, {r0, r1, r2, r3}
	mov	r3, r4
	ldm	r6, {r0, r1, r2}
	stm	r7, {r0, r1, r2}
	mov	r2, r8
	movs	r1, #80
	mov	r0, fp
	bl	strftime(PLT)
	ldr	r7, .L8+52
	mov	r2, fp
	ldr	r3, [sp, #88]
	ldr	r1, [sp, #12]
	mov	r0, r10
	bl	printf(PLT)
	ldr	r3, [sp, #72]
	mov	r0, r4
.LPIC9:
	add	r7, pc
	adds	r3, r3, #5
	movs	r6, #0
	str	r3, [sp, #72]
	str	r6, [sp, #88]
	bl	__mktime64(PLT)
	mov	r2, r0
	mov	r3, r1
	mov	r0, r7
	bl	printf(PLT)
	ldr	r0, .L8+56
	ldr	r2, [sp, #88]
	ldr	r1, [sp, #64]
.LPIC10:
	add	r0, pc
	bl	printf(PLT)
	cmp	r9, r5
	bne	.L2
	movs	r2, #44
	mov	r1, r6
	mov	r0, r4
	bl	memset(PLT)
	mov	r0, r4
	movs	r2, #30
	movs	r3, #12
	movs	r1, #32
	strd	r2, r3, [sp, #60]
	movs	r3, #6
	strd	r1, r3, [sp, #68]
	movs	r3, #124
	str	r3, [sp, #76]
	mov	r3, #-1
	str	r3, [sp, #88]
	bl	__mktime64(PLT)
	mov	r2, r0
	mov	r3, r1
	mov	r0, r7
	bl	printf(PLT)
	mov	r3, r4
	mov	r2, r8
	movs	r1, #80
	mov	r0, fp
	bl	strftime(PLT)
	ldr	r1, .L8+60
	ldr	r3, [sp, #88]
	mov	r2, fp
.LPIC13:
	add	r1, pc
	mov	r0, r10
	bl	printf(PLT)
	mov	r0, fp
	vstr.64	d8, [sp, #104]	@ int
	bl	__gmtime64(PLT)
	ldr	r1, [r0, #8]
	ldr	r0, .L8+64
.LPIC15:
	add	r0, pc
	bl	printf(PLT)
	ldrd	r3, r2, [sp, #20]
	cmp	r3, r2
	bne	.L3
	mov	r0, r6
	add	sp, sp, #188
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L9:
	.align	3
.L8:
	.word	1720000000
	.word	0
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC3+4)
	.word	tzname(GOT)
	.word	daylight(GOT)
	.word	timezone(GOT)
	.word	.LANCHOR0-(.LPIC0+4)
	.word	.LC0-(.LPIC2+4)
	.word	.LC1-(.LPIC4+4)
	.word	.LC2-(.LPIC6+4)
	.word	.LC4-(.LPIC8+4)
	.word	.LANCHOR1-(.LPIC5+4)
	.word	.LC3-(.LPIC7+4)
	.word	.LC5-(.LPIC9+4)
	.word	.LC6-(.LPIC10+4)
	.word	.LC7-(.LPIC13+4)
	.word	.LC8-(.LPIC15+4)
	.size	main, .-main
	.section	.rodata.str1.4
	.align	2
.LC9:
	.ascii	"UTC0\000"
	.align	2
.LC10:
	.ascii	"EST5EDT,M3.2.0,M11.1.0\000"
	.align	2
.LC11:
	.ascii	"CET-1CEST,M3.5.0,M10.5.0/3\000"
	.align	2
.LC12:
	.ascii	"AEST-10AEDT,M10.1.0,M4.1.0/3\000"
	.align	2
.LC13:
	.ascii	"<+0330>-3:30\000"
	.align	2
.LC14:
	.ascii	"NZST-12NZDT,M9.5.0,M4.1.0/3\000"
	.align	2
.LC15:
	.ascii	"<-03>3<-02>,M3.5.0/-2,M10.5.0/-1\000"
	.align	2
.LC16:
	.ascii	"GMT0BST,M3.5.0/1,M10.5.0\000"
	.align	2
.LC17:
	.ascii	"ABC5:15:30DEF3,J60/0,300/12:30\000"
	.align	2
.LC18:
	.ascii	":IST-5:30\000"
	.align	2
.LC19:
	.ascii	"9bad\000"
	.align	2
.LC20:
	.ascii	"Foo/Bar\000"
	.section	.rodata
	.align	2
	.set	.LANCHOR1,. + 0
	.type	times, %object
	.size	times, 56
times:
	.word	0
	.word	951782400
	.word	1111885199
	.word	1111885200
	.word	1711846799
	.word	1711846800
	.word	1710053999
	.word	1710054000
	.word	1730005200
	.word	1730611799
	.word	1730615400
	.word	1712415600
	.word	1728144000
	.word	2000000000
	.section	.data.rel.ro.local,"aw"
	.align	2
	.set	.LANCHOR0,. + 0
	.type	zones, %object
	.size	zones, 48
zones:
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.word	.LC19
	.word	.LC20
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

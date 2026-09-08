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
	.file	"places.c"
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
	.ascii	"%s %s %d\000"
	.align	2
.LC5:
	.ascii	" %s %s %ld\012\000"
	.align	2
.LC6:
	.ascii	" %lld\000"
	.align	2
.LC7:
	.ascii	"\000"
	.align	2
.LC8:
	.ascii	"\012\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 184
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r3, .L14
	sub	sp, sp, #196
	ldr	r1, .L14+4
	ldr	r4, .L14+8
.LPIC2:
	add	r3, pc
	ldr	r0, .L14+12
	add	r10, sp, #64
.LPIC0:
	add	r4, pc
	str	r4, [sp, #28]
	ldr	r2, .L14+16
	add	fp, sp, #112
	ldr	r1, [r3, r1]
	ldr	r7, [r3, r0]
	str	r1, [sp, #56]
	mov	r9, r7
	ldr	r3, [r3, r2]
	ldr	r2, .L14+20
	str	r3, [sp, #32]
	ldr	r3, .L14+24
.LPIC1:
	add	r2, pc
	str	r2, [sp, #48]
	ldr	r2, .L14+28
.LPIC4:
	add	r3, pc
	str	r3, [sp, #52]
	adds	r3, r3, #84
.LPIC12:
	add	r2, pc
	str	r2, [sp, #12]
	ldr	r2, .L14+32
	mov	r7, r3
.LPIC13:
	add	r2, pc
	str	r2, [sp, #24]
	add	r2, r4, #64
	str	r2, [sp, #44]
	add	r2, sp, #88
	str	r2, [sp, #60]
.L8:
	ldr	r3, [sp, #28]
	movs	r2, #1
	ldr	r0, [sp, #48]
	ldr	r6, .L14+36
	ldr	r4, [r3], #4
	str	r3, [sp, #28]
.LPIC7:
	add	r6, pc
	mov	r1, r4
	ldr	r5, .L14+40
	bl	setenv(PLT)
	bl	tzset(PLT)
	ldr	r3, [sp, #56]
	mov	r1, r4
	ldr	r4, [sp, #32]
.LPIC8:
	add	r5, pc
	ldr	r3, [r3]
	subs	r0, r3, #0
	it	ne
	movne	r0, #1
	ldrd	r2, r3, [r9]
	str	r0, [sp, #4]
	ldr	r0, .L14+44
	ldr	r4, [r4]
	str	r4, [sp]
.LPIC3:
	add	r0, pc
	bl	printf(PLT)
	ldr	r3, .L14+48
	ldr	r8, [sp, #32]
.LPIC6:
	add	r3, pc
	str	r3, [sp, #16]
	ldr	r3, [sp, #52]
	str	r5, [sp, #20]
	subs	r4, r3, #4
.L2:
	ldr	r3, [r4, #4]!
	mov	r0, r10
	str	r3, [sp, #64]
	asrs	r3, r3, #31
	str	r3, [sp, #68]
	bl	__localtime64(PLT)
	mov	r5, r0
	mov	r3, r0
	ldr	r2, [sp, #16]
	movs	r1, #80
	mov	r0, fp
	bl	strftime(PLT)
	ldr	r3, [r5, #32]
	mov	r2, fp
	mov	r1, r6
	ldr	r0, [sp, #20]
	bl	printf(PLT)
	ldr	r0, .L14+52
	ldr	r3, [r8]
	ldrd	r1, r2, [r9]
.LPIC9:
	add	r0, pc
	bl	printf(PLT)
	cmp	r4, r7
	bne	.L2
	ldr	r0, .L14+56
	mov	r1, #2024
	ldr	r3, .L14+60
	mov	lr, #10
	ldr	r2, .L14+64
.LPIC11:
	add	r0, pc
	ldr	r8, [sp, #60]
.LPIC10:
	add	r3, pc
.LPIC14:
	add	r2, pc
	strd	r7, r9, [sp, #36]
	str	r2, [sp, #16]
	mov	ip, #2
	movs	r2, #3
	movs	r6, #30
	movs	r5, #0
	mov	r9, r0
	add	r4, r3, #88
	add	r3, r3, #280
	str	r3, [sp, #20]
.L3:
	mov	r7, #-1
.L7:
	movs	r3, #0
	mov	r0, r10
	strd	r3, r3, [r8]
	subs	r2, r2, #1
	strd	r3, r3, [r8, #12]
	subw	r1, r1, #1900
	strd	r5, r6, [sp, #64]
	strd	ip, lr, [sp, #72]
	strd	r2, r1, [sp, #80]
	str	r7, [sp, #96]
	bl	__mktime64(PLT)
	mov	r5, r1
	mov	r2, r0
	mov	r3, r1
	mov	r6, r0
	mov	r0, r9
	bl	printf(PLT)
	ldr	r2, [sp, #12]
	movs	r1, #80
	mov	r3, r10
	cmp	r5, #-1
	it	eq
	cmpeq	r6, #-1
	beq	.L4
	mov	r0, fp
	bl	strftime(PLT)
	ldr	r3, [sp, #96]
	ldr	r1, [sp, #24]
	mov	r2, fp
	ldr	r0, [sp, #16]
	bl	printf(PLT)
.L4:
	ldr	r0, .L14+68
	adds	r7, r7, #1
.LPIC15:
	add	r0, pc
	bl	printf(PLT)
	cmp	r7, #2
	beq	.L13
	ldrd	r6, r5, [r4, #16]
	ldrd	lr, ip, [r4, #8]
	ldrd	r1, r2, [r4]
	b	.L7
.L13:
	ldr	r3, [sp, #20]
	cmp	r4, r3
	beq	.L6
	ldrd	r6, r5, [r4, #40]
	ldrd	lr, ip, [r4, #32]
	ldr	r2, [r4, #28]
	ldr	r1, [r4, #24]!
	b	.L3
.L6:
	ldr	r3, [sp, #28]
	ldr	r2, [sp, #44]
	ldrd	r7, r9, [sp, #36]
	cmp	r3, r2
	bne	.L8
	movs	r0, #0
	add	sp, sp, #196
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L15:
	.align	2
.L14:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC2+4)
	.word	daylight(GOT)
	.word	.LANCHOR0-(.LPIC0+4)
	.word	tzname(GOT)
	.word	timezone(GOT)
	.word	.LC0-(.LPIC1+4)
	.word	.LANCHOR1-(.LPIC4+4)
	.word	.LC2-(.LPIC12+4)
	.word	.LC7-(.LPIC13+4)
	.word	.LC3-(.LPIC7+4)
	.word	.LC4-(.LPIC8+4)
	.word	.LC1-(.LPIC3+4)
	.word	.LC2-(.LPIC6+4)
	.word	.LC5-(.LPIC9+4)
	.word	.LC6-(.LPIC11+4)
	.word	.LANCHOR1-(.LPIC10+4)
	.word	.LC4-(.LPIC14+4)
	.word	.LC8-(.LPIC15+4)
	.size	main, .-main
	.section	.rodata.str1.4
	.align	2
.LC9:
	.ascii	"America/New_York\000"
	.align	2
.LC10:
	.ascii	"Europe/London\000"
	.align	2
.LC11:
	.ascii	"Europe/Dublin\000"
	.align	2
.LC12:
	.ascii	"Asia/Ho_Chi_Minh\000"
	.align	2
.LC13:
	.ascii	"Asia/Kolkata\000"
	.align	2
.LC14:
	.ascii	"Australia/Lord_Howe\000"
	.align	2
.LC15:
	.ascii	"America/Sao_Paulo\000"
	.align	2
.LC16:
	.ascii	"Africa/Casablanca\000"
	.align	2
.LC17:
	.ascii	"Pacific/Apia\000"
	.align	2
.LC18:
	.ascii	":Asia/Tokyo\000"
	.align	2
.LC19:
	.ascii	"EST5EDT\000"
	.align	2
.LC20:
	.ascii	"UTC\000"
	.align	2
.LC21:
	.ascii	"Etc/GMT+5\000"
	.align	2
.LC22:
	.ascii	"Asia/Tehran\000"
	.align	2
.LC23:
	.ascii	"America/St_Johns\000"
	.align	2
.LC24:
	.ascii	"/no/such/file\000"
	.section	.rodata
	.align	2
	.set	.LANCHOR1,. + 0
	.type	times, %object
	.size	times, 88
times:
	.word	-2147483648
	.word	-1633280400
	.word	-1000000000
	.word	-880218000
	.word	0
	.word	9972000
	.word	120000000
	.word	467596800
	.word	828234000
	.word	1000000000
	.word	1111885199
	.word	1325239200
	.word	1325325600
	.word	1552201199
	.word	1552201200
	.word	1583000000
	.word	1711846800
	.word	1720000000
	.word	1730611799
	.word	1730615400
	.word	2000000000
	.word	2147483647
	.type	dates, %object
	.size	dates, 216
dates:
	.word	2024
	.word	3
	.word	10
	.word	2
	.word	30
	.word	0
	.word	2024
	.word	7
	.word	4
	.word	12
	.word	0
	.word	0
	.word	2024
	.word	1
	.word	31
	.word	23
	.word	59
	.word	59
	.word	2011
	.word	12
	.word	30
	.word	12
	.word	0
	.word	0
	.word	1969
	.word	7
	.word	20
	.word	20
	.word	17
	.word	40
	.word	1995
	.word	14
	.word	40
	.word	25
	.word	61
	.word	61
	.word	1943
	.word	6
	.word	1
	.word	0
	.word	0
	.word	0
	.word	2024
	.word	3
	.word	31
	.word	1
	.word	30
	.word	0
	.word	2090
	.word	7
	.word	1
	.word	0
	.word	0
	.word	0
	.section	.data.rel.ro.local,"aw"
	.align	2
	.set	.LANCHOR0,. + 0
	.type	zones, %object
	.size	zones, 64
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
	.word	.LC21
	.word	.LC22
	.word	.LC23
	.word	.LC24
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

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
	.file	"date.c"
	.text
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"%d-%d-%d %d:%d:%d %d %d %d\012\000"
	.align	2
.LC1:
	.ascii	"%a %A %b %B %C %d %D %e %F %g %G %H %I %j %k %l %m "
	.ascii	"%M %p %P %r\000"
	.align	2
.LC2:
	.ascii	"%R %s %S %T %u %U %V %w %W %x %X %y %Y %z %% %c\000"
	.align	2
.LC3:
	.ascii	"%ld %s\000"
	.align	2
.LC4:
	.ascii	"%s\000"
	.align	2
.LC5:
	.ascii	"[%-d|%_m|%5Y|%^a|%#p|%010j|%Ey]\000"
	.align	2
.LC6:
	.ascii	"%d\000"
	.align	2
.LC7:
	.ascii	"%Y\000"
	.align	2
.LC8:
	.ascii	" %s %d\012\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r3, .L6
	sub	sp, sp, #316
	ldr	r4, .L6+4
.LPIC1:
	add	r3, pc
	add	r5, sp, #64
.LPIC0:
	add	r4, pc
	add	r8, sp, #112
	str	r3, [sp, #48]
	ldr	r3, .L6+8
.LPIC2:
	add	r3, pc
	str	r3, [sp, #52]
	add	r3, r4, #32
	str	r3, [sp, #44]
.L2:
	mov	r0, r4
	adds	r4, r4, #4
	bl	gmtime(PLT)
	mov	ip, r0
	mov	lr, r5
	ldmia	ip!, {r0, r1, r2, r3}
	stmia	lr!, {r0, r1, r2, r3}
	ldrd	r7, r6, [sp, #68]
	ldmia	ip!, {r0, r1, r2, r3}
	stmia	lr!, {r0, r1, r2, r3}
	ldr	r3, [sp, #76]
	ldr	r9, [sp, #84]
	str	r3, [sp, #40]
	ldr	r3, [sp, #64]
	ldm	ip, {r0, r1, r2}
	stm	lr, {r0, r1, r2}
	ldr	r2, [sp, #88]
	str	r3, [sp, #28]
	mov	r0, r5
	str	r2, [sp, #32]
	ldr	r10, [sp, #80]
	ldr	r1, [sp, #92]
	str	r1, [sp, #36]
	bl	timegm(PLT)
	ldr	r2, [r4, #-4]
	ldr	r1, [sp, #36]
	sub	ip, r2, r0
	ldr	r3, [sp, #28]
	clz	ip, ip
	str	r1, [sp, #16]
	ldr	r1, [sp, #32]
	mov	r2, r10
	lsr	ip, ip, #5
	str	r1, [sp, #12]
	str	ip, [sp, #20]
	mov	r1, r9
	str	r3, [sp, #8]
	ldr	r0, [sp, #48]
	ldr	r3, [sp, #40]
	strd	r6, r7, [sp]
	bl	printf(PLT)
	ldr	r2, [sp, #52]
	mov	r3, r5
	movs	r1, #200
	mov	r0, r8
	bl	strftime(PLT)
	mov	r0, r8
	bl	puts(PLT)
	ldr	r2, .L6+12
	mov	r3, r5
	movs	r1, #200
.LPIC3:
	add	r2, pc
	mov	r0, r8
	bl	strftime(PLT)
	mov	r0, r8
	bl	puts(PLT)
	ldr	r3, [sp, #44]
	cmp	r4, r3
	bne	.L2
	mov	r0, r5
	movs	r4, #0
	movs	r3, #75
	mvn	r2, #2
	str	r3, [sp, #64]
	movs	r3, #31
	str	r2, [sp, #68]
	movs	r2, #50
	str	r4, [sp, #88]
	strd	r2, r3, [sp, #72]
	movs	r3, #123
	movs	r2, #13
	strd	r4, r4, [sp, #92]
	strd	r2, [sp, #80]
	strd	r4, r4, [sp, #100]
	bl	mktime(PLT)
	mov	r6, r0
	mov	r0, r5
	bl	asctime(PLT)
	mov	r1, r6
	ldr	r6, .L6+16
	mov	r2, r0
	ldr	r0, .L6+20
.LPIC5:
	add	r6, pc
	adds	r6, r6, #12
.LPIC4:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r6
	bl	ctime(PLT)
	mov	r1, r0
	ldr	r0, .L6+24
.LPIC6:
	add	r0, pc
	bl	printf(PLT)
	mov	r1, r5
	mov	r0, r6
	bl	localtime_r(PLT)
	ldr	r2, .L6+28
	mov	r3, r5
	movs	r1, #200
.LPIC8:
	add	r2, pc
	mov	r0, r8
	bl	strftime(PLT)
	mov	r1, r0
	ldr	r0, .L6+32
.LPIC9:
	add	r0, pc
	bl	printf(PLT)
	ldr	r2, .L6+36
	mov	r3, r5
	movs	r1, #4
.LPIC10:
	add	r2, pc
	add	r0, sp, #60
	bl	strftime(PLT)
	mov	r2, r0
	ldr	r0, .L6+40
	mov	r1, r8
.LPIC11:
	add	r0, pc
	bl	printf(PLT)
	mov	r0, r4
	add	sp, sp, #316
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L7:
	.align	2
.L6:
	.word	.LC0-(.LPIC1+4)
	.word	.LANCHOR0-(.LPIC0+4)
	.word	.LC1-(.LPIC2+4)
	.word	.LC2-(.LPIC3+4)
	.word	.LANCHOR0-(.LPIC5+4)
	.word	.LC3-(.LPIC4+4)
	.word	.LC4-(.LPIC6+4)
	.word	.LC5-(.LPIC8+4)
	.word	.LC6-(.LPIC9+4)
	.word	.LC7-(.LPIC10+4)
	.word	.LC8-(.LPIC11+4)
	.size	main, .-main
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	times.0, %object
	.size	times.0, 32
times.0:
	.word	0
	.word	-1
	.word	951782400
	.word	1709210096
	.word	1735603200
	.word	2147483647
	.word	-2147483648
	.word	-1234567890
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

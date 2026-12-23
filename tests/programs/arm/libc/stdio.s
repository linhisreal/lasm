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
	.file	"stdio.c"
	.text
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"%d [%s]\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	rest, %function
rest:
	@ args = 4, pretend = 12, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r1, r2, r3}
	movs	r1, #12
	push	{r4, lr}
	mov	r4, r0
	sub	sp, sp, #12
	add	r3, sp, #20
	ldr	r2, [r3], #4
	str	r3, [sp, #4]
	bl	vsnprintf(PLT)
	mov	r1, r0
	ldr	r0, .L4
	mov	r2, r4
.LPIC0:
	add	r0, pc
	bl	printf(PLT)
	add	sp, sp, #12
	@ sp needed
	pop	{r4, lr}
	add	sp, sp, #12
	bx	lr
.L5:
	.align	2
.L4:
	.word	.LC0-(.LPIC0+4)
	.size	rest, .-rest
	.section	.rodata.str1.4
	.align	2
.LC1:
	.ascii	"%lld %llu %llx %zu %ld %p\012\000"
	.align	2
.LC2:
	.ascii	"abc\000"
	.align	2
.LC3:
	.ascii	"%s|%10s|%-10s|%.2s|%c|%%|%*d|%-*d|%.*f\012\000"
	.align	2
.LC4:
	.ascii	"%d %f %d %f %d %f %d %f %d %f %d %f %d %f %d %f %d "
	.ascii	"%f %d %f\012\000"
	.align	2
.LC5:
	.ascii	"some\000"
	.align	2
.LC6:
	.ascii	"%s and %d\000"
	.align	2
.LC7:
	.ascii	"%d\000"
	.align	2
.LC8:
	.ascii	"counted\000"
	.align	2
.LC9:
	.ascii	"%s\000"
	.align	2
.LC10:
	.ascii	"%d\012\000"
	.align	2
.LC11:
	.ascii	"1234%n\000"
	.align	2
.LC12:
	.ascii	" %d\012\000"
	.align	2
.LC13:
	.ascii	"a line longer than the buffer that printf collects "
	.ascii	"its output in, so that it goes out on its own: ...."
	.ascii	"..................................................."
	.ascii	"..................................................."
	.ascii	"..................................................."
	.ascii	".................\000"
	.section	.text.startup,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 72
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r5, .L16+16
	sub	sp, sp, #216
.LPIC1:
	add	r5, pc
	add	r7, r5, #56
.L7:
	ldr	r4, .L16+20
.LPIC3:
	add	r4, pc
	add	r6, r4, #28
.L8:
	ldr	r1, [r4], #4
	ldr	r0, [r5]
	bl	printf(PLT)
	cmp	r4, r6
	bne	.L8
	movs	r0, #10
	adds	r5, r5, #4
	bl	putchar(PLT)
	cmp	r5, r7
	bne	.L7
	ldr	r7, .L16+24
	ldr	r8, .L16+28
.LPIC2:
	add	r7, pc
.LPIC4:
	add	r8, pc
	add	r5, r7, #56
	add	r6, r8, #176
	adds	r7, r7, #112
.L9:
	add	r4, r8, #32
.L10:
	ldrd	r2, [r4], #8
	ldr	r0, [r5]
	bl	printf(PLT)
	cmp	r4, r6
	bne	.L10
	movs	r0, #10
	adds	r5, r5, #4
	bl	putchar(PLT)
	cmp	r5, r7
	bne	.L9
	ldr	r0, .L16+32
	movs	r1, #88
	adr	r5, .L16
	ldrd	r4, [r5]
	strd	r4, [sp, #8]
	str	r1, [sp, #20]
	movs	r3, #77
	movw	r2, #4660
	str	r3, [sp, #16]
	str	r2, [sp, #24]
	mov	r3, #-1
	mov	r2, #-1
.LPIC5:
	add	r0, pc
	strd	r2, [sp]
	movs	r2, #0
	mov	r3, #-2147483648
	movs	r5, #5
	bl	printf(PLT)
	ldr	r3, .L16+36
	adr	r1, .L16+8
	ldrd	r0, [r1]
	strd	r0, [sp, #32]
	ldr	r0, .L16+40
.LPIC6:
	add	r3, pc
	movs	r4, #7
	movs	r6, #2
	mov	r1, r3
	strd	r4, r6, [sp, #20]
	strd	r4, r5, [sp, #12]
	movs	r2, #120
	str	r3, [sp]
.LPIC9:
	add	r0, pc
	str	r2, [sp, #4]
	mov	r2, r3
	str	r5, [sp, #8]
	bl	printf(PLT)
	movs	r0, #0
	movs	r1, #0
	movt	r1, 16421
	strd	r0, [sp, #136]
	movs	r1, #10
	movs	r0, #0
	str	r1, [sp, #128]
	movs	r1, #0
	movt	r1, 16419
	strd	r0, [sp, #120]
	movs	r1, #9
	movs	r0, #0
	str	r1, [sp, #112]
	movs	r1, #0
	movt	r1, 16417
	strd	r0, [sp, #104]
	movs	r1, #8
	movs	r0, #0
	str	r1, [sp, #96]
	movs	r1, #0
	movt	r1, 16414
	strd	r0, [sp, #88]
	movs	r0, #0
	movs	r1, #0
	movt	r1, 16410
	strd	r0, [sp, #72]
	movs	r1, #6
	movs	r0, #0
	str	r1, [sp, #64]
	movs	r1, #0
	movt	r1, 16406
	strd	r0, [sp, #56]
	movs	r0, #0
	movs	r1, #0
	movt	r1, 16402
	strd	r0, [sp, #40]
	movs	r1, #4
	movs	r0, #0
	str	r1, [sp, #32]
	movs	r1, #0
	movt	r1, 16396
	strd	r0, [sp, #24]
	movs	r1, #3
	movs	r0, #0
	str	r1, [sp, #16]
	movs	r1, #0
	movt	r1, 16388
	strd	r0, [sp, #8]
	movs	r2, #0
	ldr	r0, .L16+44
	movs	r1, #1
	str	r4, [sp, #80]
	movs	r3, #0
	movt	r3, 16376
	str	r6, [sp]
	str	r5, [sp, #48]
.LPIC11:
	add	r0, pc
	bl	printf(PLT)
	ldr	r2, .L16+48
	ldr	r1, .L16+52
	add	r4, sp, #152
	mov	r0, r4
.LPIC12:
	add	r2, pc
.LPIC13:
	add	r1, pc
	movw	r3, #54919
	movt	r3, 18
	bl	rest(PLT)
	ldr	r1, .L16+56
	mov	r2, r5
	mov	r0, r4
.LPIC14:
	add	r1, pc
	bl	rest(PLT)
	ldr	r3, .L16+60
	ldr	r2, .L16+64
	movs	r1, #0
.LPIC15:
	add	r3, pc
	mov	r0, r1
.LPIC16:
	add	r2, pc
	bl	snprintf(PLT)
	mov	r1, r0
	ldr	r0, .L16+68
.LPIC17:
	add	r0, pc
	bl	printf(PLT)
	ldr	r0, .L16+72
	add	r1, sp, #148
.LPIC18:
	add	r0, pc
	bl	printf(PLT)
	ldr	r0, .L16+76
	ldr	r1, [sp, #148]
.LPIC19:
	add	r0, pc
	bl	printf(PLT)
	ldr	r0, .L16+80
.LPIC20:
	add	r0, pc
	bl	puts(PLT)
	movs	r0, #0
	add	sp, sp, #216
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L17:
	.align	3
.L16:
	.word	-1985229329
	.word	19088743
	.word	-266631570
	.word	1074340345
	.word	.LANCHOR0-(.LPIC1+4)
	.word	.LANCHOR1-(.LPIC3+4)
	.word	.LANCHOR0-(.LPIC2+4)
	.word	.LANCHOR1-(.LPIC4+4)
	.word	.LC1-(.LPIC5+4)
	.word	.LC2-(.LPIC6+4)
	.word	.LC3-(.LPIC9+4)
	.word	.LC4-(.LPIC11+4)
	.word	.LC5-(.LPIC12+4)
	.word	.LC6-(.LPIC13+4)
	.word	.LC7-(.LPIC14+4)
	.word	.LC8-(.LPIC15+4)
	.word	.LC9-(.LPIC16+4)
	.word	.LC10-(.LPIC17+4)
	.word	.LC11-(.LPIC18+4)
	.word	.LC12-(.LPIC19+4)
	.word	.LC13-(.LPIC20+4)
	.size	main, .-main
	.section	.rodata.str1.4
	.align	2
.LC14:
	.ascii	"[%f]\000"
	.align	2
.LC15:
	.ascii	"[%.0f]\000"
	.align	2
.LC16:
	.ascii	"[%12.3f]\000"
	.align	2
.LC17:
	.ascii	"[%-12.1f]\000"
	.align	2
.LC18:
	.ascii	"[%+012.2f]\000"
	.align	2
.LC19:
	.ascii	"[%e]\000"
	.align	2
.LC20:
	.ascii	"[%.12e]\000"
	.align	2
.LC21:
	.ascii	"[%g]\000"
	.align	2
.LC22:
	.ascii	"[%.3g]\000"
	.align	2
.LC23:
	.ascii	"[%#.9g]\000"
	.align	2
.LC24:
	.ascii	"[%.17g]\000"
	.align	2
.LC25:
	.ascii	"[%a]\000"
	.align	2
.LC26:
	.ascii	"[%.2A]\000"
	.align	2
.LC27:
	.ascii	"[%G]\000"
	.align	2
.LC28:
	.ascii	"[%d]\000"
	.align	2
.LC29:
	.ascii	"[%8d]\000"
	.align	2
.LC30:
	.ascii	"[%-8d]\000"
	.align	2
.LC31:
	.ascii	"[%08d]\000"
	.align	2
.LC32:
	.ascii	"[%+d]\000"
	.align	2
.LC33:
	.ascii	"[% d]\000"
	.align	2
.LC34:
	.ascii	"[%.5d]\000"
	.align	2
.LC35:
	.ascii	"[%10.4d]\000"
	.align	2
.LC36:
	.ascii	"[%u]\000"
	.align	2
.LC37:
	.ascii	"[%x]\000"
	.align	2
.LC38:
	.ascii	"[%#X]\000"
	.align	2
.LC39:
	.ascii	"[%#o]\000"
	.align	2
.LC40:
	.ascii	"[%hhd]\000"
	.align	2
.LC41:
	.ascii	"[%hu]\000"
	.section	.rodata
	.align	3
	.set	.LANCHOR1,. + 0
	.type	values.2, %object
	.size	values.2, 28
values.2:
	.word	0
	.word	1
	.word	-1
	.word	42
	.word	-12345
	.word	2147483647
	.word	-2147483648
	.space	4
	.type	doubles.0, %object
	.size	doubles.0, 144
doubles.0:
	.word	0
	.word	0
	.word	0
	.word	-2147483648
	.word	0
	.word	1072693248
	.word	-1717986918
	.word	1069128089
	.word	0
	.word	1074003968
	.word	0
	.word	1074528256
	.word	1431655765
	.word	-1076538027
	.word	536870912
	.word	1107468383
	.word	1417674752
	.word	1100836660
	.word	-1998362383
	.word	1055193269
	.word	-900217577
	.word	1155522949
	.word	1
	.word	0
	.word	-1
	.word	2146435071
	.word	0
	.word	2146435072
	.word	0
	.word	-1048576
	.word	-350469331
	.word	1058682594
	.word	0
	.word	1093567615
	.word	-1546188227
	.word	1076100464
	.section	.data.rel.ro.local,"aw"
	.align	2
	.set	.LANCHOR0,. + 0
	.type	ints.3, %object
	.size	ints.3, 56
ints.3:
	.word	.LC28
	.word	.LC29
	.word	.LC30
	.word	.LC31
	.word	.LC32
	.word	.LC33
	.word	.LC34
	.word	.LC35
	.word	.LC36
	.word	.LC37
	.word	.LC38
	.word	.LC39
	.word	.LC40
	.word	.LC41
	.type	floats.1, %object
	.size	floats.1, 56
floats.1:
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
	.word	.LC25
	.word	.LC26
	.word	.LC27
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

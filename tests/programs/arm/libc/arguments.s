# exit: 0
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
	.file	"arguments.cpp"
	.text
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC51:
	.ascii	"%s %d:\000"
	.align	2
.LC52:
	.ascii	" [%s]\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL5wordsPKc, %function
_ZL5wordsPKc:
	.fnstart
.LFB97:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	movs	r2, #0
	mov	r5, r0
	.pad #16
	sub	sp, sp, #16
	add	r6, sp, #4
	mov	r1, r6
	str	r2, [sp, #4]
	strd	r2, r2, [r6, #4]
	bl	wordexp(PLT)
	ldr	r1, .L10
	mov	r4, r0
	mov	r3, r0
	mov	r2, r5
.LPIC0:
	add	r1, pc
	movs	r0, #2
	bl	__printf_chk(PLT)
	cbnz	r4, .L2
	ldr	r3, [sp, #4]
	ldr	r5, .L10+4
.LPIC1:
	add	r5, pc
	cbz	r3, .L4
.L3:
	ldr	r3, [sp, #8]
	mov	r1, r5
	movs	r0, #2
	ldr	r2, [r3, r4, lsl #2]
	adds	r4, r4, #1
	bl	__printf_chk(PLT)
	ldr	r3, [sp, #4]
	cmp	r3, r4
	bhi	.L3
.L4:
	movs	r0, #10
	bl	putchar(PLT)
	mov	r0, r6
	bl	wordfree(PLT)
.L1:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L2:
	movs	r0, #10
	bl	putchar(PLT)
	b	.L1
.L11:
	.align	2
.L10:
	.word	.LC51-(.LPIC0+4)
	.word	.LC52-(.LPIC1+4)
	.fnend
	.size	_ZL5wordsPKc, .-_ZL5wordsPKc
	.section	.rodata.str1.4
	.align	2
.LC53:
	.ascii	"unset\000"
	.align	2
.LC55:
	.ascii	"w\000"
	.align	2
.LC56:
	.ascii	"/dev/null\000"
	.align	2
.LC57:
	.ascii	"\"$*\"\000"
	.align	2
.LC58:
	.ascii	"9\000"
	.align	2
.LC59:
	.ascii	"two  words\000"
	.align	2
.LC60:
	.ascii	"one\000"
	.align	2
.LC61:
	.ascii	"again\000"
	.align	2
.LC62:
	.ascii	"/proc/self/exe\000"
	.align	2
.LC63:
	.ascii	"t*st\000"
	.align	2
.LC64:
	.ascii	"\000"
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
.LFB98:
	@ args = 0, pretend = 0, frame = 200
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	.save {r4, r5, r6, lr}
	movs	r2, #200
	ldr	r1, .L21
	.pad #216
	sub	sp, sp, #216
	ldr	r6, .L21+4
	add	r4, sp, #16
.LPIC3:
	add	r1, pc
	mov	r5, r0
	mov	r0, r4
	bl	memcpy(PLT)
	ldr	r3, .L21+8
.LPIC4:
	add	r6, pc
	ldr	r1, .L21+12
	ldr	r0, .L21+16
.LPIC5:
	add	r1, pc
	ldr	r3, [r6, r3]
.LPIC6:
	add	r0, pc
	ldr	r2, [r3]
	bl	freopen64(PLT)
.L13:
	ldr	r0, [r4], #4
	bl	_ZL5wordsPKc(PLT)
	add	r3, sp, #216
	cmp	r4, r3
	bne	.L13
	cmp	r5, #1
	bgt	.L20
	ldr	r3, .L21+20
	ldr	r4, .L21+24
.LPIC16:
	add	r4, pc
	ldr	r3, [r6, r3]
	ldr	r0, [r3]
	bl	fflush(PLT)
	ldr	r0, .L21+28
.LPIC10:
	add	r0, pc
	bl	unsetenv(PLT)
	ldr	r1, .L21+32
	movs	r0, #0
	ldr	r3, .L21+36
.LPIC15:
	add	r1, pc
	ldr	r2, .L21+40
	strd	r1, r0, [sp, #4]
.LPIC11:
	add	r3, pc
	ldr	r1, .L21+44
.LPIC12:
	add	r2, pc
	ldr	r0, .L21+48
.LPIC13:
	add	r1, pc
	str	r4, [sp]
.LPIC14:
	add	r0, pc
	bl	execl(PLT)
.L16:
	movs	r0, #0
	add	sp, sp, #216
	@ sp needed
	pop	{r4, r5, r6, pc}
.L20:
	ldr	r0, .L21+52
	ldr	r4, .L21+56
.LPIC7:
	add	r0, pc
.LPIC8:
	add	r4, pc
	bl	_ZL5wordsPKc(PLT)
	mov	r0, r4
	bl	getenv(PLT)
	cbz	r0, .L17
	mov	r0, r4
	bl	getenv(PLT)
.L15:
	bl	puts(PLT)
	b	.L16
.L17:
	ldr	r0, .L21+60
.LPIC2:
	add	r0, pc
	b	.L15
.L22:
	.align	2
.L21:
	.word	.LANCHOR0-(.LPIC3+4)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC4+4)
	.word	stderr(GOT)
	.word	.LC55-(.LPIC5+4)
	.word	.LC56-(.LPIC6+4)
	.word	stdout(GOT)
	.word	.LC64-(.LPIC16+4)
	.word	.LC58-(.LPIC10+4)
	.word	.LC63-(.LPIC15+4)
	.word	.LC59-(.LPIC11+4)
	.word	.LC60-(.LPIC12+4)
	.word	.LC61-(.LPIC13+4)
	.word	.LC62-(.LPIC14+4)
	.word	.LC57-(.LPIC7+4)
	.word	.LC58-(.LPIC8+4)
	.word	.LC53-(.LPIC2+4)
	.fnend
	.size	main, .-main
	.section	.rodata.str1.4
	.align	2
.LC0:
	.ascii	"$1\000"
	.align	2
.LC1:
	.ascii	"$2\000"
	.align	2
.LC2:
	.ascii	"$9\000"
	.align	2
.LC3:
	.ascii	"$#\000"
	.align	2
.LC4:
	.ascii	"$@\000"
	.align	2
.LC5:
	.ascii	"$*\000"
	.align	2
.LC6:
	.ascii	"\"$@\"\000"
	.align	2
.LC7:
	.ascii	"\"a$@b\"\000"
	.align	2
.LC8:
	.ascii	"${1}\000"
	.align	2
.LC9:
	.ascii	"${#1}\000"
	.align	2
.LC10:
	.ascii	"${#@}\000"
	.align	2
.LC11:
	.ascii	"${#*}\000"
	.align	2
.LC12:
	.ascii	"${##}\000"
	.align	2
.LC13:
	.ascii	"${2:-x}\000"
	.align	2
.LC14:
	.ascii	"${9:-x}\000"
	.align	2
.LC15:
	.ascii	"${1#o}\000"
	.align	2
.LC16:
	.ascii	"${@:-q}\000"
	.align	2
.LC17:
	.ascii	"${10}\000"
	.align	2
.LC18:
	.ascii	"\"${@}\"\000"
	.align	2
.LC19:
	.ascii	"a$@b\000"
	.align	2
.LC20:
	.ascii	"${1:=z}\000"
	.align	2
.LC21:
	.ascii	"${9:=z}\000"
	.align	2
.LC22:
	.ascii	"${#}\000"
	.align	2
.LC23:
	.ascii	"${*}\000"
	.align	2
.LC24:
	.ascii	"${1+y}\000"
	.align	2
.LC25:
	.ascii	"${#9}\000"
	.align	2
.LC26:
	.ascii	"\"\"$9\000"
	.align	2
.LC27:
	.ascii	"\"$9\"\000"
	.align	2
.LC28:
	.ascii	"${3%t*}\000"
	.align	2
.LC29:
	.ascii	"${@:=z}\000"
	.align	2
.LC30:
	.ascii	"${*=z}\000"
	.align	2
.LC31:
	.ascii	"${#:-x}\000"
	.align	2
.LC32:
	.ascii	"${#%4}\000"
	.align	2
.LC33:
	.ascii	"${@#o}\000"
	.align	2
.LC34:
	.ascii	"\"${@#o}\"\000"
	.align	2
.LC35:
	.ascii	"\"${@:-x}\"\000"
	.align	2
.LC36:
	.ascii	"${@%t}\000"
	.align	2
.LC37:
	.ascii	"${##4}\000"
	.align	2
.LC38:
	.ascii	"${1:?m}\000"
	.align	2
.LC39:
	.ascii	"${9:?m}\000"
	.align	2
.LC40:
	.ascii	"${@+k}\000"
	.align	2
.LC41:
	.ascii	"${9=q}\000"
	.align	2
.LC42:
	.ascii	"${09}\000"
	.align	2
.LC43:
	.ascii	"${01}\000"
	.align	2
.LC44:
	.ascii	"\"${1}\"\000"
	.align	2
.LC45:
	.ascii	"${#1:-x}\000"
	.align	2
.LC46:
	.ascii	"${@:?m}\000"
	.align	2
.LC47:
	.ascii	"${1\000"
	.align	2
.LC48:
	.ascii	"${#*%x}\000"
	.align	2
.LC49:
	.ascii	"$1$2\000"
	.data
	.align	2
	.set	.LANCHOR0,. + 0
.LC54:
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
	.word	.LC25
	.word	.LC26
	.word	.LC27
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
	.word	.LC42
	.word	.LC43
	.word	.LC44
	.word	.LC45
	.word	.LC46
	.word	.LC47
	.word	.LC48
	.word	.LC49
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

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
	.file	"regex.c"
	.text
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC50:
	.ascii	"/%s/ %d\000"
	.align	2
.LC51:
	.ascii	" error %d %d %s\012\000"
	.align	2
.LC52:
	.ascii	" (%d) '%s' %d\000"
	.align	2
.LC53:
	.ascii	" %d:%d-%d\000"
	.align	2
.LC39:
	.ascii	"\000"
	.text
	.align	1
	.p2align 2,,3
	.global	try
	.syntax unified
	.thumb
	.thumb_func
	.type	try, %function
try:
	@ args = 0, pretend = 0, frame = 72
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	mov	r4, r1
	sub	sp, sp, #80
	mov	r7, r2
	add	r6, sp, #8
	mov	r2, r1
	mov	r1, r0
	mov	r0, r6
	mov	r8, r3
	bl	regcomp(PLT)
	mov	r1, r5
	mov	r5, r0
	ldr	r0, .L19
	mov	r2, r4
.LPIC0:
	add	r0, pc
	bl	printf(PLT)
	cmp	r5, #0
	bne	.L16
	tst	r8, #4
	bne	.L17
	lsls	r3, r4, #28
	bmi	.L5
.L18:
	add	r5, sp, #40
	movs	r2, #5
	mov	r3, r5
	mov	r1, r7
	mov	r0, r6
	str	r8, [sp]
	bl	regexec(PLT)
	mov	r4, r0
	mov	r3, r0
	ldr	r0, .L19+4
	ldr	r1, [sp, #32]
	mov	r2, r7
.LPIC2:
	add	r0, pc
	bl	printf(PLT)
	cbnz	r4, .L9
	ldr	r7, .L19+8
.LPIC3:
	add	r7, pc
.L8:
	ldr	r2, [r5]
	mov	r1, r4
	mov	r0, r7
	cmp	r2, #0
	blt	.L7
	ldr	r3, [r5, #4]
	bl	printf(PLT)
.L7:
	adds	r4, r4, #1
	adds	r5, r5, #8
	cmp	r4, #5
	bne	.L8
.L9:
	ldr	r0, .L19+12
.LPIC4:
	add	r0, pc
	bl	puts(PLT)
	mov	r0, r6
	bl	regfree(PLT)
	add	sp, sp, #80
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L17:
	mov	r0, r7
	movs	r3, #2
	str	r3, [sp, #40]
	bl	strlen(PLT)
	lsls	r3, r4, #28
	add	r0, r0, #-1
	str	r0, [sp, #44]
	bpl	.L18
.L5:
	add	r3, sp, #40
	mov	r1, r7
	movs	r2, #0
	mov	r0, r6
	str	r8, [sp]
	bl	regexec(PLT)
	mov	r3, r0
	ldr	r0, .L19+16
	mov	r2, r7
	ldr	r1, [sp, #32]
.LPIC5:
	add	r0, pc
	bl	printf(PLT)
	b	.L9
.L16:
	add	r4, sp, #40
	mov	r1, r6
	mov	r2, r4
	movs	r3, #24
	mov	r0, r5
	bl	regerror(PLT)
	mov	r2, r0
	ldr	r0, .L19+20
	mov	r3, r4
	mov	r1, r5
.LPIC1:
	add	r0, pc
	bl	printf(PLT)
	add	sp, sp, #80
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L20:
	.align	2
.L19:
	.word	.LC50-(.LPIC0+4)
	.word	.LC52-(.LPIC2+4)
	.word	.LC53-(.LPIC3+4)
	.word	.LC39-(.LPIC4+4)
	.word	.LC52-(.LPIC5+4)
	.word	.LC51-(.LPIC1+4)
	.size	try, .-try
	.section	.rodata.str1.4
	.align	2
.LC55:
	.ascii	"xaab\000"
	.align	2
.LC56:
	.ascii	"\\(a\\+\\)b\\|c\000"
	.align	2
.LC57:
	.ascii	"x*aaa\000"
	.align	2
.LC58:
	.ascii	"*a\\{1,2\\}\000"
	.align	2
.LC59:
	.ascii	"aa+(b)\000"
	.align	2
.LC60:
	.ascii	"a+(b)\000"
	.align	2
.LC61:
	.ascii	"xb\000"
	.align	2
.LC62:
	.ascii	"x\\(^a\\|b$\\)\000"
	.align	2
.LC63:
	.ascii	"\\(x\000"
	.align	2
.LC64:
	.ascii	"say HEllO WYz\000"
	.align	2
.LC65:
	.ascii	"HeLLo [w-z]+\000"
	.align	2
.LC66:
	.ascii	"abc\012bcd\012b\000"
	.align	2
.LC67:
	.ascii	"^b.*$\000"
	.align	2
.LC68:
	.ascii	"b\012c bxc\000"
	.align	2
.LC69:
	.ascii	"b.c\000"
	.align	2
.LC0:
	.ascii	"abc\000"
	.align	2
.LC70:
	.ascii	"(b)\000"
	.align	2
.LC71:
	.ascii	"^a\000"
	.align	2
.LC72:
	.ascii	"c$\000"
	.align	2
.LC73:
	.ascii	"abbbbb\000"
	.align	2
.LC74:
	.ascii	"b*\000"
	.align	2
.LC75:
	.ascii	"xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx\000"
	.align	2
.LC76:
	.ascii	"(x+x+)+y\000"
	.align	2
.LC77:
	.ascii	"\303\251\303\251\000"
	.align	2
.LC78:
	.ascii	"^.\303\251\000"
	.align	2
.LC79:
	.ascii	"C.UTF-8\000"
	.align	2
.LC80:
	.ascii	"\303\251ab\303\274\000"
	.align	2
.LC81:
	.ascii	"[^\303\251]+\000"
	.align	2
.LC82:
	.ascii	"a\303\251\303\274\000"
	.align	2
.LC83:
	.ascii	"\303\211\\w\000"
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
	movs	r2, #240
	ldr	r1, .L25
	sub	sp, sp, #244
	add	r5, sp, #240
	mov	r4, sp
.LPIC6:
	add	r1, pc
	mov	r0, r4
	bl	memcpy(PLT)
.L22:
	ldr	r2, [r4, #4]
	movs	r3, #0
	ldr	r0, [r4], #8
	movs	r1, #1
	bl	try(PLT)
	cmp	r4, r5
	bne	.L22
	ldr	r2, .L25+4
	movs	r3, #0
	ldr	r0, .L25+8
	mov	r1, r3
.LPIC7:
	add	r2, pc
	ldr	r4, .L25+12
.LPIC8:
	add	r0, pc
	ldr	r5, .L25+16
	bl	try(PLT)
	ldr	r2, .L25+20
	ldr	r0, .L25+24
	movs	r3, #0
	mov	r1, r3
.LPIC9:
	add	r2, pc
.LPIC10:
	add	r0, pc
.LPIC23:
	add	r4, pc
	bl	try(PLT)
	ldr	r2, .L25+28
	ldr	r0, .L25+32
	movs	r3, #0
	mov	r1, r3
.LPIC11:
	add	r2, pc
.LPIC12:
	add	r0, pc
.LPIC33:
	add	r5, pc
	bl	try(PLT)
	ldr	r2, .L25+36
	ldr	r0, .L25+40
	movs	r3, #0
	mov	r1, r3
.LPIC13:
	add	r2, pc
.LPIC14:
	add	r0, pc
	bl	try(PLT)
	ldr	r2, .L25+44
	ldr	r0, .L25+48
	movs	r3, #0
	mov	r1, r3
.LPIC15:
	add	r2, pc
.LPIC16:
	add	r0, pc
	bl	try(PLT)
	ldr	r2, .L25+52
	ldr	r0, .L25+56
	movs	r3, #0
.LPIC17:
	add	r2, pc
	movs	r1, #3
.LPIC18:
	add	r0, pc
	bl	try(PLT)
	ldr	r2, .L25+60
	ldr	r0, .L25+64
	movs	r3, #0
.LPIC19:
	add	r2, pc
	movs	r1, #5
.LPIC20:
	add	r0, pc
	bl	try(PLT)
	ldr	r2, .L25+68
	ldr	r0, .L25+72
	movs	r3, #0
.LPIC21:
	add	r2, pc
	movs	r1, #5
.LPIC22:
	add	r0, pc
	bl	try(PLT)
	ldr	r0, .L25+76
	mov	r2, r4
	movs	r3, #0
.LPIC24:
	add	r0, pc
	movs	r1, #9
	bl	try(PLT)
	ldr	r0, .L25+80
	movs	r3, #1
	mov	r2, r4
	mov	r1, r3
.LPIC26:
	add	r0, pc
	bl	try(PLT)
	ldr	r0, .L25+84
	mov	r2, r4
	movs	r3, #2
.LPIC28:
	add	r0, pc
	movs	r1, #1
	bl	try(PLT)
	ldr	r2, .L25+88
	ldr	r0, .L25+92
	movs	r3, #4
.LPIC29:
	add	r2, pc
	movs	r1, #1
.LPIC30:
	add	r0, pc
	ldr	r4, .L25+96
	bl	try(PLT)
	ldr	r2, .L25+100
	ldr	r0, .L25+104
.LPIC34:
	add	r4, pc
.LPIC31:
	add	r2, pc
	movs	r3, #0
.LPIC32:
	add	r0, pc
	movs	r1, #1
	bl	try(PLT)
	mov	r2, r5
	movs	r3, #0
	mov	r0, r4
	movs	r1, #1
	bl	try(PLT)
	ldr	r1, .L25+108
	movs	r0, #6
.LPIC35:
	add	r1, pc
	bl	setlocale(PLT)
	mov	r2, r5
	mov	r0, r4
	movs	r3, #0
	movs	r1, #1
	bl	try(PLT)
	ldr	r2, .L25+112
	ldr	r0, .L25+116
	movs	r3, #0
.LPIC38:
	add	r2, pc
	movs	r1, #1
.LPIC39:
	add	r0, pc
	bl	try(PLT)
	ldr	r2, .L25+120
	ldr	r0, .L25+124
	movs	r3, #0
.LPIC40:
	add	r2, pc
	movs	r1, #3
.LPIC41:
	add	r0, pc
	bl	try(PLT)
	movs	r0, #0
	add	sp, sp, #244
	@ sp needed
	pop	{r4, r5, pc}
.L26:
	.align	2
.L25:
	.word	.LANCHOR0-(.LPIC6+4)
	.word	.LC55-(.LPIC7+4)
	.word	.LC56-(.LPIC8+4)
	.word	.LC0-(.LPIC23+4)
	.word	.LC77-(.LPIC33+4)
	.word	.LC57-(.LPIC9+4)
	.word	.LC58-(.LPIC10+4)
	.word	.LC59-(.LPIC11+4)
	.word	.LC60-(.LPIC12+4)
	.word	.LC61-(.LPIC13+4)
	.word	.LC62-(.LPIC14+4)
	.word	.LC39-(.LPIC15+4)
	.word	.LC63-(.LPIC16+4)
	.word	.LC64-(.LPIC17+4)
	.word	.LC65-(.LPIC18+4)
	.word	.LC66-(.LPIC19+4)
	.word	.LC67-(.LPIC20+4)
	.word	.LC68-(.LPIC21+4)
	.word	.LC69-(.LPIC22+4)
	.word	.LC70-(.LPIC24+4)
	.word	.LC71-(.LPIC26+4)
	.word	.LC72-(.LPIC28+4)
	.word	.LC73-(.LPIC29+4)
	.word	.LC74-(.LPIC30+4)
	.word	.LC78-(.LPIC34+4)
	.word	.LC75-(.LPIC31+4)
	.word	.LC76-(.LPIC32+4)
	.word	.LC79-(.LPIC35+4)
	.word	.LC80-(.LPIC38+4)
	.word	.LC81-(.LPIC39+4)
	.word	.LC82-(.LPIC40+4)
	.word	.LC83-(.LPIC41+4)
	.size	main, .-main
	.section	.rodata.str1.4
	.align	2
.LC1:
	.ascii	"xxabcabc\000"
	.align	2
.LC2:
	.ascii	"a*b\000"
	.align	2
.LC3:
	.ascii	"caaab\000"
	.align	2
.LC4:
	.ascii	"(a|ab)(c|bcd)(d*)\000"
	.align	2
.LC5:
	.ascii	"abcd\000"
	.align	2
.LC6:
	.ascii	"(a*)*\000"
	.align	2
.LC7:
	.ascii	"aab\000"
	.align	2
.LC8:
	.ascii	"(a*)+\000"
	.align	2
.LC9:
	.ascii	"b\000"
	.align	2
.LC10:
	.ascii	"x{2,3}\000"
	.align	2
.LC11:
	.ascii	"axxxxb\000"
	.align	2
.LC12:
	.ascii	"(foo|foobar|bar)+\000"
	.align	2
.LC13:
	.ascii	"a foobarfoo\000"
	.align	2
.LC14:
	.ascii	"^[^@]+@[^@]+\\.com$\000"
	.align	2
.LC15:
	.ascii	"me@there.com\000"
	.align	2
.LC16:
	.ascii	"([0-9]+)-([0-9]+)\000"
	.align	2
.LC17:
	.ascii	"tel 555-1234\000"
	.align	2
.LC18:
	.ascii	"[[:space:]]+$\000"
	.align	2
.LC19:
	.ascii	"ends  \000"
	.align	2
.LC20:
	.ascii	"(a)|(b)\000"
	.align	2
.LC21:
	.ascii	"\\bword\\b\000"
	.align	2
.LC22:
	.ascii	"a word.\000"
	.align	2
.LC23:
	.ascii	"([a-c]+)\\1\000"
	.align	2
.LC24:
	.ascii	"xabcabc\000"
	.align	2
.LC25:
	.ascii	"()\000"
	.align	2
.LC26:
	.ascii	"z\000"
	.align	2
.LC27:
	.ascii	"a{0}b\000"
	.align	2
.LC28:
	.ascii	"ab\000"
	.align	2
.LC29:
	.ascii	"[]a-]+\000"
	.align	2
.LC30:
	.ascii	"x]-a\000"
	.align	2
.LC31:
	.ascii	"(((a)b)?c)*\000"
	.align	2
.LC32:
	.ascii	"abcc\000"
	.align	2
.LC33:
	.ascii	".*\000"
	.align	2
.LC34:
	.ascii	"all\012of it\000"
	.align	2
.LC35:
	.ascii	"(a?){3}b\000"
	.align	2
.LC36:
	.ascii	"((a|b)*c)*d\000"
	.align	2
.LC37:
	.ascii	"abcacd\000"
	.align	2
.LC38:
	.ascii	"(\000"
	.align	2
.LC40:
	.ascii	"a)\000"
	.align	2
.LC41:
	.ascii	"[a\000"
	.align	2
.LC42:
	.ascii	"a{2\000"
	.align	2
.LC43:
	.ascii	"*a\000"
	.align	2
.LC44:
	.ascii	"[[:none:]]\000"
	.align	2
.LC45:
	.ascii	"\\\000"
	.align	2
.LC46:
	.ascii	"[b-a]\000"
	.align	2
.LC47:
	.ascii	"a{3,2}\000"
	.align	2
.LC48:
	.ascii	"(a)\\2\000"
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
	.word	.LC9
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
	.word	.LC7
	.word	.LC36
	.word	.LC37
	.word	.LC38
	.word	.LC39
	.word	.LC40
	.word	.LC40
	.word	.LC41
	.word	.LC39
	.word	.LC42
	.word	.LC39
	.word	.LC43
	.word	.LC39
	.word	.LC44
	.word	.LC39
	.word	.LC45
	.word	.LC39
	.word	.LC46
	.word	.LC39
	.word	.LC47
	.word	.LC39
	.word	.LC48
	.word	.LC39
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

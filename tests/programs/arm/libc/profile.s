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
	.file	"profile.cpp"
	.text
	.align	1
	.p2align 2,,3
	.global	_Z3mixdid
	.syntax unified
	.thumb
	.thumb_func
	.type	_Z3mixdid, %function
_Z3mixdid:
	.fnstart
.LFB76:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{lr}
	bl	__gnu_mcount_nc
	vmov	s14, r0	@ int
	ldr	r3, .L3
	vcvt.f64.s32	d7, s14
.LPIC0:
	add	r3, pc
	ldr	r2, [r3]
	vmla.f64	d1, d7, d0
	adds	r2, r2, #1
	str	r2, [r3]
	vmov.f64	d0, d1
	bx	lr
.L4:
	.align	2
.L3:
	.word	.LANCHOR0-(.LPIC0+4)
	.cantunwind
	.fnend
	.size	_Z3mixdid, .-_Z3mixdid
	.align	1
	.p2align 2,,3
	.global	_Z5inneri
	.syntax unified
	.thumb
	.thumb_func
	.type	_Z5inneri, %function
_Z5inneri:
	.fnstart
.LFB77:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{lr}
	bl	__gnu_mcount_nc
	cmp	r0, #0
	ble	.L5
	ldr	r1, .L9
	movs	r3, #0
.LPIC2:
	add	r1, pc
.L7:
	ldr	r2, [r1]
	add	r2, r2, r3
	adds	r3, r3, #1
	cmp	r0, r3
	str	r2, [r1]
	bne	.L7
.L5:
	bx	lr
.L10:
	.align	2
.L9:
	.word	.LANCHOR0-(.LPIC2+4)
	.cantunwind
	.fnend
	.size	_Z5inneri, .-_Z5inneri
	.align	1
	.p2align 2,,3
	.global	_Z5outeri
	.syntax unified
	.thumb
	.thumb_func
	.type	_Z5outeri, %function
_Z5outeri:
	.fnstart
.LFB78:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	push	{lr}
	bl	__gnu_mcount_nc
	mov	r4, r0
	bl	_Z5inneri(PLT)
	mov	r0, r4
	bl	_Z5inneri(PLT)
	mov	r0, r4
	bl	_Z5inneri(PLT)
	ldr	r2, .L12
.LPIC4:
	add	r2, pc
	ldr	r3, [r2]
	adds	r3, r3, #1
	str	r3, [r2]
	pop	{r4, pc}
.L13:
	.align	2
.L12:
	.word	.LANCHOR0-(.LPIC4+4)
	.cantunwind
	.fnend
	.size	_Z5outeri, .-_Z5outeri
	.align	1
	.p2align 2,,3
	.global	_Z4manyPKcz
	.syntax unified
	.thumb
	.thumb_func
	.type	_Z4manyPKcz, %function
_Z4manyPKcz:
	.fnstart
.LFB79:
	@ args = 4, pretend = 16, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	@ link register save eliminated.
	push	{r0, r1, r2, r3}
	push	{r4}
	sub	sp, sp, #12
	push	{lr}
	bl	__gnu_mcount_nc
	add	r3, sp, #16
	ldr	r4, [r3], #4
	str	r3, [sp, #4]
	ldrb	r1, [r4]	@ zero_extendqisi2
	cbz	r1, .L19
	movs	r0, #0
	vmov.f64	d6, #1.0e+1
.L18:
	cmp	r1, #100
	add	r2, r3, #7
	it	eq
	ldreq	r2, [r3], #4
	beq	.L17
	bic	r3, r2, #7
	vldmia.64	r3!, {d7}
	vmul.f64	d7, d7, d6
	vcvt.s32.f64	s15, d7
	vmov	r2, s15	@ int
.L17:
	ldrb	r1, [r4, #1]!	@ zero_extendqisi2
	add	r0, r0, r2
	cmp	r1, #0
	bne	.L18
	add	sp, sp, #12
	@ sp needed
	ldr	r4, [sp], #4
	add	sp, sp, #16
	bx	lr
.L19:
	mov	r0, r1
	add	sp, sp, #12
	@ sp needed
	ldr	r4, [sp], #4
	add	sp, sp, #16
	bx	lr
	.cantunwind
	.fnend
	.size	_Z4manyPKcz, .-_Z4manyPKcz
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC6:
	.ascii	"dfdfdf\000"
	.align	2
.LC7:
	.ascii	"d\000"
	.align	2
.LC8:
	.ascii	"%g %d\012\000"
	.align	2
.LC9:
	.ascii	"%g\012\000"
	.align	2
.LC10:
	.ascii	"/tmp\000"
	.align	2
.LC11:
	.ascii	"gmon.out\000"
	.align	2
.LC12:
	.ascii	"%.4s %d\012\000"
	.align	2
.LC14:
	.ascii	"times: %d %d %.7s %c\012\000"
	.align	2
.LC15:
	.ascii	"bad record %d\012\000"
	.align	2
.LC16:
	.ascii	"ticks: %d\012\000"
	.align	2
.LC17:
	.ascii	"%s: %u\012\000"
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
.LFB82:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush.64	{d8}
	.vsave {d8}
	.pad #100
	sub	sp, sp, #100
	push	{lr}
	bl	__gnu_mcount_nc
	movs	r0, #2
	vmov.f64	d1, #2.5e-1
	vmov.f64	d0, #1.5e+0
	bl	_Z3mixdid(PLT)
	ldr	r3, .L49+32
	vmov	r4, r5, d0
.LPIC9:
	add	r3, pc
	ldr	r3, [r3]
	cmp	r3, #0
	beq	.L35
	ldr	r0, .L49+36
.LPIC6:
	add	r0, pc
.L22:
	adr	r3, .L49+8
	ldrd	r2, [r3]
	strd	r2, [sp, #24]
	movs	r3, #5
	str	r3, [sp, #16]
	adr	r3, .L49+16
	ldrd	r2, [r3]
	strd	r2, [sp, #8]
	movs	r1, #1
	movs	r3, #3
	str	r3, [sp]
	adr	r3, .L49+24
	ldrd	r2, [r3]
	bl	_Z4manyPKcz(PLT)
	vldr.64	d8, .L49
	mov	r2, r4
	ldr	r1, .L49+40
	movs	r4, #0
	mov	r6, r0
	mov	r3, r5
.LPIC10:
	add	r1, pc
	movs	r0, #2
	str	r6, [sp]
	bl	__printf_chk(PLT)
.L23:
	vmov	s15, r4	@ int
	movs	r0, #2
	adds	r4, r4, #1
	vmov.f64	d1, #5.0e-1
	vcvt.f64.s32	d0, s15
	bl	_Z3mixdid(PLT)
	cmp	r4, #1000
	vadd.f64	d8, d8, d0
	bne	.L23
	ldr	r4, .L49+44
	movs	r5, #10
	ldr	r1, .L49+48
	movw	r6, #20000
.LPIC12:
	add	r4, pc
	vmov	r2, r3, d8
.LPIC11:
	add	r1, pc
	movs	r0, #2
	bl	__printf_chk(PLT)
.L24:
	ldr	r0, [r4]
	and	r0, r0, #1
	add	r0, r0, r6
	bl	_Z5outeri(PLT)
	subs	r5, r5, #1
	bne	.L24
	ldr	r0, .L49+52
	add	r10, sp, #76
	ldr	r7, .L49+56
	ldr	r6, .L49+60
.LPIC13:
	add	r0, pc
.LPIC14:
	add	r7, pc
	bl	chdir(PLT)
.LPIC15:
	add	r6, pc
	bl	_mcleanup(PLT)
	mov	r1, r5
	mov	r0, r7
	bl	open64(PLT)
	mov	r1, r6
	mov	r2, #131072
	mov	r9, r0
	bl	read(PLT)
	mov	r8, r0
	mov	r0, r9
	add	r9, sp, #56
	bl	close(PLT)
	mov	r0, r7
	bl	unlink(PLT)
	ldr	r1, .L49+64
	ldrb	r3, [r6, #4]	@ zero_extendqisi2
	mov	r2, r6
.LPIC19:
	add	r1, pc
	movs	r0, #2
	bl	__printf_chk(PLT)
	adds	r3, r4, #4
	add	r7, sp, #40
	adds	r4, r4, #20
	mov	ip, r10
	add	r8, r8, r6
	ldm	r3, {r0, r1, r2, r3}
	stm	r7, {r0, r1, r2, r3}
	adds	r6, r6, #20
	ldmia	r4!, {r0, r1, r2, r3}
	stmia	ip!, {r0, r1, r2, r3}
	cmp	r8, r6
	str	r5, [sp, #56]
	strd	r5, r5, [r9, #4]
	strd	r5, r5, [r9, #12]
	ldr	r3, [r4]
	str	r3, [ip]
	bls	.L25
	ldr	fp, .L49+68
	str	r7, [sp, #36]
.LPIC24:
	add	fp, pc
.L33:
	ldrb	r4, [r6]	@ zero_extendqisi2
	cmp	r4, #0
	beq	.L48
	cmp	r4, #1
	bne	.L29
	ldr	r4, [r6, #5]	@ unaligned
	mov	r0, r10
	movs	r3, #0
	mov	r2, #-1
.L31:
	ldr	r1, [r0], #4
	cmp	r1, r4
	bhi	.L30
	add	r7, sp, #96
	cmp	r2, #0
	add	r7, r7, r2, lsl #2
	it	lt
	movlt	r2, r3
	blt	.L30
	ldr	r7, [r7, #-20]
	cmp	r1, r7
	it	hi
	movhi	r2, r3
.L30:
	adds	r3, r3, #1
	cmp	r3, #5
	bne	.L31
	cmp	r2, #0
	blt	.L32
	add	r3, sp, #96
	ldr	r1, [r6, #9]	@ unaligned
	add	r2, r3, r2, lsl #2
	ldr	r3, [r2, #-40]
	add	r3, r3, r1
	str	r3, [r2, #-40]
.L32:
	adds	r6, r6, #13
.L27:
	cmp	r8, r6
	bhi	.L33
	ldr	r7, [sp, #36]
.L25:
	movw	r2, #9999
	cmp	r5, r2
	ldr	r5, .L49+72
	mov	r4, r9
	ldr	r1, .L49+76
	it	hi
	movhi	r2, #0
.LPIC27:
	add	r5, pc
	it	ls
	movls	r2, #1
.LPIC26:
	add	r1, pc
	movs	r0, #2
	bl	__printf_chk(PLT)
.L34:
	ldr	r2, [r7], #4
	mov	r1, r5
	ldr	r3, [r4], #4
	movs	r0, #2
	bl	__printf_chk(PLT)
	cmp	r7, r9
	bne	.L34
	movs	r0, #0
	add	sp, sp, #100
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L48:
	ldr	r2, [r6, #1]	@ unaligned
	movs	r0, #2
	ldr	r1, [r6, #5]	@ unaligned
	ldr	r3, [r6, #13]	@ unaligned
	ldr	r7, [r6, #9]	@ unaligned
	cmp	r1, r2
	it	ls
	movls	r2, #0
	ldrb	r1, [r6, #32]	@ zero_extendqisi2
	it	hi
	movhi	r2, #1
	cmp	r3, #99
	str	r1, [sp, #4]
	it	ls
	movls	r3, #0
	add	r1, r6, #17
	it	hi
	movhi	r3, #1
	str	r1, [sp]
	mov	r1, fp
	adds	r6, r6, #33
	bl	__printf_chk(PLT)
	cmp	r7, #0
	beq	.L27
	mov	r3, r6
.L28:
	ldrh	r2, [r3], #2	@ unaligned
	adds	r4, r4, #1
	cmp	r4, r7
	add	r5, r5, r2
	bne	.L28
	add	r6, r6, r4, lsl #1
	b	.L27
.L35:
	ldr	r0, .L49+80
.LPIC7:
	add	r0, pc
	b	.L22
.L29:
	ldr	r1, .L49+84
	mov	r2, r4
	movs	r0, #2
	ldr	r7, [sp, #36]
.LPIC25:
	add	r1, pc
	bl	__printf_chk(PLT)
	b	.L25
.L50:
	.align	3
.L49:
	.word	0
	.word	0
	.word	858993459
	.word	1071854387
	.word	-1717986918
	.word	1071225241
	.word	-1717986918
	.word	1070176665
	.word	.LANCHOR0-(.LPIC9+4)
	.word	.LC6-(.LPIC6+4)
	.word	.LC8-(.LPIC10+4)
	.word	.LANCHOR0-(.LPIC12+4)
	.word	.LC9-(.LPIC11+4)
	.word	.LC10-(.LPIC13+4)
	.word	.LC11-(.LPIC14+4)
	.word	_ZZ4mainE3all-(.LPIC15+4)
	.word	.LC12-(.LPIC19+4)
	.word	.LC14-(.LPIC24+4)
	.word	.LC17-(.LPIC27+4)
	.word	.LC16-(.LPIC26+4)
	.word	.LC7-(.LPIC7+4)
	.word	.LC15-(.LPIC25+4)
	.fnend
	.size	main, .-main
	.section	.rodata.str1.4
	.align	2
.LC0:
	.ascii	"mix\000"
	.align	2
.LC1:
	.ascii	"inner\000"
	.align	2
.LC2:
	.ascii	"outer\000"
	.align	2
.LC3:
	.ascii	"many\000"
	.data
	.align	2
	.set	.LANCHOR0,. + 0
	.type	_ZL4work, %object
	.size	_ZL4work, 4
_ZL4work:
	.word	1
.LC13:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
.LC5:
	.word	_Z3mixdid
	.word	_Z5inneri
	.word	_Z5outeri
	.word	_Z4manyPKcz
	.word	main
	.bss
	.align	2
	.type	_ZZ4mainE3all, %object
	.size	_ZZ4mainE3all, 131072
_ZZ4mainE3all:
	.space	131072
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

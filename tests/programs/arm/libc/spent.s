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
	.file	"spent.cpp"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL4ringi, %function
_ZL4ringi:
	.fnstart
.LFB81:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L3
.LPIC0:
	add	r3, pc
	ldr	r2, [r3, r0, lsl #2]
	adds	r2, r2, #1
	str	r2, [r3, r0, lsl #2]
	bx	lr
.L4:
	.align	2
.L3:
	.word	.LANCHOR0-(.LPIC0+4)
	.cantunwind
	.fnend
	.size	_ZL4ringi, .-_ZL4ringi
	.global	__aeabi_l2d
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL2ati, %function
_ZL2ati:
	.fnstart
.LFB82:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{lr}
	sub	sp, sp, #20
	mov	r1, sp
	bl	__clock_gettime64(PLT)
	ldrd	r0, [sp]
	bl	__aeabi_l2d(PLT)
	vldr.32	s15, [sp, #8]	@ int
	vmov	d0, r0, r1
	vldr.64	d5, .L7
	vcvt.f64.s32	d7, s15
	vdiv.f64	d6, d7, d5
	vadd.f64	d0, d0, d6
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L8:
	.align	3
.L7:
	.word	0
	.word	1104006501
	.cantunwind
	.fnend
	.size	_ZL2ati, .-_ZL2ati
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL4spind, %function
_ZL4spind:
	.fnstart
.LFB84:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	movs	r0, #2
	ldr	r4, .L16+8
	vpush.64	{d8, d9, d10}
	sub	sp, sp, #20
	mov	r5, sp
	vmov.f64	d9, d0
	mov	r1, r5
	vldr.64	d10, .L16
	bl	__clock_gettime64(PLT)
.LPIC2:
	add	r4, pc
	ldrd	r0, [sp]
	bl	__aeabi_l2d(PLT)
	vldr.32	s15, [sp, #8]	@ int
	vmov	d8, r0, r1
	vcvt.f64.s32	d7, s15
	vdiv.f64	d6, d7, d10
	vadd.f64	d8, d8, d6
.L10:
	mov	r1, r5
	movs	r0, #2
	bl	__clock_gettime64(PLT)
	ldrd	r0, [sp]
	bl	__aeabi_l2d(PLT)
	vldr.32	s13, [sp, #8]	@ int
	vmov	d7, r0, r1
	vcvt.f64.s32	d6, s13
	vdiv.f64	d5, d6, d10
	vadd.f64	d7, d7, d5
	vsub.f64	d7, d7, d8
	vcmpe.f64	d7, d9
	vmrs	APSR_nzcv, FPSCR
	bpl	.L15
	movs	r3, #0
.L11:
	ldr	r2, [r4, #128]
	add	r2, r2, r3
	adds	r3, r3, #1
	cmp	r3, #500
	str	r2, [r4, #128]
	bne	.L11
	b	.L10
.L15:
	add	sp, sp, #20
	@ sp needed
	vldm	sp!, {d8-d10}
	pop	{r4, r5, pc}
.L17:
	.align	3
.L16:
	.word	0
	.word	1104006501
	.word	.LANCHOR0-(.LPIC2+4)
	.cantunwind
	.fnend
	.size	_ZL4spind, .-_ZL4spind
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC2:
	.ascii	"right\000"
	.align	2
.LC3:
	.ascii	"wrong\000"
	.align	2
.LC4:
	.ascii	"SIGPROF\000"
	.align	2
.LC5:
	.ascii	"something else\000"
	.align	2
.LC6:
	.ascii	"asleep: %d, used %d, clock %d\012\000"
	.align	2
.LC7:
	.ascii	"busy: %s\012\000"
	.align	2
.LC8:
	.ascii	"thread: %d\012\000"
	.align	2
.LC9:
	.ascii	"set: %d\012\000"
	.align	2
.LC10:
	.ascii	"left: %d\012\000"
	.align	2
.LC11:
	.ascii	"asleep: %d\012\000"
	.align	2
.LC12:
	.ascii	"awake: %d, left %d\012\000"
	.align	2
.LC13:
	.ascii	"often: %d, every %d\012\000"
	.align	2
.LC14:
	.ascii	"fourth: %d\000"
	.align	2
.LC15:
	.ascii	" %d\012\000"
	.align	2
.LC16:
	.ascii	"child starts at %d\012\000"
	.align	2
.LC17:
	.ascii	"before wait: %d\012\000"
	.align	2
.LC18:
	.ascii	"after: %s\012\000"
	.align	2
.LC19:
	.ascii	"own: %d\012\000"
	.align	2
.LC20:
	.ascii	"times: %d %d %d\012\000"
	.align	2
.LC21:
	.ascii	"bad: %d %d\012\000"
	.align	2
.LC22:
	.ascii	"while :; do :; done\000"
	.align	2
.LC23:
	.ascii	"-c\000"
	.align	2
.LC24:
	.ascii	"sh\000"
	.align	2
.LC25:
	.ascii	"/bin/sh\000"
	.align	2
.LC26:
	.ascii	"ended by %s\012\000"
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
.LFB86:
	@ args = 0, pretend = 0, frame = 200
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r0, .L45+56
	movs	r3, #0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r1, r3
	ldr	r4, .L45+60
.LPIC12:
	add	r0, pc
	vpush.64	{d8, d9, d10, d11}
	.vsave {d8, d9, d10, d11}
	movs	r2, #2
	.pad #212
	sub	sp, sp, #212
	movw	r5, #34463
	movt	r5, 1
	ldr	r0, [r0, r4]
	ldr	r0, [r0]
	bl	setvbuf(PLT)
	movs	r0, #1
	bl	_ZL2ati(PLT)
	movs	r0, #2
	vmov.f64	d11, d0
	bl	_ZL2ati(PLT)
	vmov.f64	d8, d0
	bl	clock(PLT)
	mov	r4, r0
	movw	r0, #18928
	movt	r0, 2
	bl	usleep(PLT)
	movs	r0, #1
	bl	_ZL2ati(PLT)
	movs	r0, #2
	vmov.f64	d9, d0
	bl	_ZL2ati(PLT)
	vmov.f64	d10, d0
	bl	clock(PLT)
	vldr.64	d6, .L45
	subs	r4, r0, r4
	vldr.64	d7, .L45+8
	movs	r0, #2
	vsub.f64	d9, d9, d11
	ldr	r1, .L45+64
	vsub.f64	d10, d10, d8
.LPIC13:
	add	r1, pc
	vcmpe.f64	d10, d6
	vmrs	APSR_nzcv, FPSCR
	vcmpe.f64	d9, d7
	ite	mi
	movmi	r3, #1
	movpl	r3, #0
	vmrs	APSR_nzcv, FPSCR
	ite	ge
	movge	r2, #1
	movlt	r2, #0
	cmp	r4, r5
	ite	gt
	movgt	r4, #0
	movle	r4, #1
	str	r4, [sp]
	bl	__printf_chk(PLT)
	vldr.64	d0, .L45+16
	bl	_ZL4spind(PLT)
	movs	r0, #2
	bl	_ZL2ati(PLT)
	vsub.f64	d0, d0, d8
	vldr.64	d7, .L45+24
	vcmpe.f64	d0, d7
	vmrs	APSR_nzcv, FPSCR
	ble	.L37
	vldr.64	d7, .L45+32
	vcmpe.f64	d0, d7
	vmrs	APSR_nzcv, FPSCR
	bpl	.L40
	ldr	r2, .L45+68
.LPIC4:
	add	r2, pc
	b	.L19
.L37:
	ldr	r2, .L45+72
.LPIC5:
	add	r2, pc
.L19:
	ldr	r1, .L45+76
	movs	r0, #2
	add	r8, sp, #16
	add	fp, sp, #24
.LPIC14:
	add	r1, pc
	add	r7, sp, #56
	bl	__printf_chk(PLT)
	movs	r0, #3
	bl	_ZL2ati(PLT)
	vsub.f64	d0, d0, d8
	vldr.64	d7, .L45+16
	movs	r0, #2
	ldr	r1, .L45+80
	add	r10, sp, #88
	add	r9, sp, #120
	vcmpe.f64	d0, d7
.LPIC15:
	add	r1, pc
	vmrs	APSR_nzcv, FPSCR
	ite	ge
	movge	r2, #1
	movlt	r2, #0
	bl	__printf_chk(PLT)
	movs	r3, #2
	movs	r2, #1
	strd	r2, [sp, #16]
	ldr	r3, .L45+84
.LPIC16:
	add	r3, pc
	str	r3, [sp, #12]
.L22:
	ldr	r4, [r8], #4
	ldr	r1, [sp, #12]
	cmp	r4, #1
	ldr	r6, .L45+88
	ite	ne
	movne	r5, #27
	moveq	r5, #26
	mov	r0, r5
.LPIC19:
	add	r6, pc
	bl	signal(PLT)
	movs	r2, #0
	movs	r3, #0
	mov	r1, fp
	strd	r2, [sp, #24]
	mov	r0, r4
	strd	r2, [sp, #32]
	strd	r2, [sp, #40]
	movs	r3, #0
	movw	r2, #30000
	strd	r2, [sp, #48]
	movs	r2, #0
	bl	__setitimer64(PLT)
	ldr	r1, .L45+92
	mov	r2, r0
	movs	r0, #2
.LPIC17:
	add	r1, pc
	bl	__printf_chk(PLT)
	mov	r1, r7
	mov	r0, r4
	bl	__getitimer64(PLT)
	movw	r1, #40000
	ldrd	r3, r2, [sp, #80]
	movs	r0, #2
	subs	r3, r3, #1
	adc	r2, r2, #-1
	cmp	r3, r1
	ldr	r1, .L45+96
	sbcs	r2, r2, #0
	ite	cc
	movcc	r2, #1
	movcs	r2, #0
.LPIC18:
	add	r1, pc
	bl	__printf_chk(PLT)
	movw	r0, #60000
	bl	usleep(PLT)
	ldr	r1, .L45+100
	ldr	r2, [r6, r5, lsl #2]
	movs	r0, #2
.LPIC20:
	add	r1, pc
	bl	__printf_chk(PLT)
	vldr.64	d0, .L45+40
	bl	_ZL4spind(PLT)
	mov	r1, r7
	mov	r0, r4
	bl	__getitimer64(PLT)
	ldr	r1, .L45+104
	ldr	r2, [r6, r5, lsl #2]
	movs	r0, #2
	ldr	r3, [sp, #80]
.LPIC22:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldr	lr, .L45+108
	mov	ip, r10
.LPIC23:
	add	lr, pc
	ldmia	lr!, {r0, r1, r2, r3}
	stmia	ip!, {r0, r1, r2, r3}
	ldm	lr, {r0, r1, r2, r3}
	stm	ip, {r0, r1, r2, r3}
	movs	r2, #32
	movs	r1, #0
	mov	r0, r9
	bl	memset(PLT)
	movs	r2, #0
	mov	r1, r10
	mov	r0, r4
	bl	__setitimer64(PLT)
	vldr.64	d0, .L45+48
	bl	_ZL4spind(PLT)
	mov	r2, r7
	mov	r1, r9
	mov	r0, r4
	bl	__setitimer64(PLT)
	ldr	r2, [r6, r5, lsl #2]
	ldr	r1, .L45+112
	movs	r0, #2
	cmp	r2, #3
	ldr	r3, [sp, #64]
	ite	le
	movle	r2, #0
	movgt	r2, #1
.LPIC25:
	add	r1, pc
	bl	__printf_chk(PLT)
	cmp	r8, fp
	bne	.L22
	movs	r2, #0
	movs	r0, #3
	mov	r1, r2
	bl	__setitimer64(PLT)
	ldr	r1, .L45+116
	mov	r2, r0
	movs	r0, #2
.LPIC26:
	add	r1, pc
	bl	__printf_chk(PLT)
	bl	__errno_location(PLT)
	ldr	r2, [r0]
	ldr	r1, .L45+120
	mov	r4, r0
	sub	r2, #22
	movs	r0, #2
	clz	r2, r2
.LPIC27:
	add	r1, pc
	lsrs	r2, r2, #5
	bl	__printf_chk(PLT)
	bl	fork(PLT)
	mov	r5, r0
	cmp	r0, #0
	bne	.L23
	vldr.64	d8, .L45+16
	movs	r0, #2
	bl	_ZL2ati(PLT)
	ldr	r1, .L45+124
	movs	r0, #2
	vcmpe.f64	d0, d8
.LPIC28:
	add	r1, pc
	vmrs	APSR_nzcv, FPSCR
	ite	mi
	movmi	r2, #1
	movpl	r2, #0
	bl	__printf_chk(PLT)
	vmov.f64	d0, d8
	bl	_ZL4spind(PLT)
	mov	r0, r5
	bl	_exit(PLT)
.L46:
	.align	3
.L45:
	.word	-1717986918
	.word	1069128089
	.word	858993459
	.word	1069757235
	.word	-1717986918
	.word	1068079513
	.word	515396077
	.word	1067576197
	.word	858993460
	.word	1069757235
	.word	-343597384
	.word	1068415057
	.word	1202590843
	.word	1068792545
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC12+4)
	.word	stdout(GOT)
	.word	.LC6-(.LPIC13+4)
	.word	.LC2-(.LPIC4+4)
	.word	.LC3-(.LPIC5+4)
	.word	.LC7-(.LPIC14+4)
	.word	.LC8-(.LPIC15+4)
	.word	_ZL4ringi-(.LPIC16+4)
	.word	.LANCHOR0-(.LPIC19+4)
	.word	.LC9-(.LPIC17+4)
	.word	.LC10-(.LPIC18+4)
	.word	.LC11-(.LPIC20+4)
	.word	.LC12-(.LPIC22+4)
	.word	.LANCHOR1-(.LPIC23+4)
	.word	.LC13-(.LPIC25+4)
	.word	.LC14-(.LPIC26+4)
	.word	.LC15-(.LPIC27+4)
	.word	.LC16-(.LPIC28+4)
.L23:
	mov	r1, r9
	mov	r0, #-1
	bl	__getrusage64(PLT)
	vldr.64	d10, .L47
	ldrd	r0, [sp, #128]
	bl	__aeabi_l2d(PLT)
	vmov	d7, r0, r1
	ldrd	r0, [sp, #120]
	vdiv.f64	d8, d7, d10
	bl	__aeabi_l2d(PLT)
	vmov	d6, r0, r1
	vldr.64	d7, .L47+8
	ldr	r1, .L47+32
	movs	r0, #2
.LPIC29:
	add	r1, pc
	vadd.f64	d8, d8, d6
	vmul.f64	d8, d8, d7
	vcvt.s32.f64	s15, d8
	vmov	r2, s15	@ int
	bl	__printf_chk(PLT)
	movs	r0, #0
	bl	wait(PLT)
	mov	r1, r9
	mov	r0, #-1
	bl	__getrusage64(PLT)
	ldrd	r0, [sp, #144]
	bl	__aeabi_l2d(PLT)
	vmov	d7, r0, r1
	ldrd	r0, [sp, #136]
	vdiv.f64	d8, d7, d10
	bl	__aeabi_l2d(PLT)
	vmov	d7, r0, r1
	ldrd	r0, [sp, #128]
	vadd.f64	d8, d8, d7
	bl	__aeabi_l2d(PLT)
	vmov	d7, r0, r1
	ldrd	r0, [sp, #120]
	vdiv.f64	d9, d7, d10
	bl	__aeabi_l2d(PLT)
	vmov	d7, r0, r1
	vldr.64	d6, .L47+16
	vadd.f64	d9, d9, d7
	vadd.f64	d8, d8, d9
	vcmpe.f64	d8, d6
	vmrs	APSR_nzcv, FPSCR
	bgt	.L41
	ldr	r2, .L47+36
.LPIC8:
	add	r2, pc
.L24:
	ldr	r1, .L47+40
	movs	r0, #2
	vldr.64	d10, .L47
.LPIC30:
	add	r1, pc
	bl	__printf_chk(PLT)
	mov	r1, r9
	movs	r0, #0
	bl	__getrusage64(PLT)
	ldrd	r0, [sp, #144]
	bl	__aeabi_l2d(PLT)
	vmov	d7, r0, r1
	ldrd	r0, [sp, #136]
	vdiv.f64	d8, d7, d10
	bl	__aeabi_l2d(PLT)
	vmov	d7, r0, r1
	ldrd	r0, [sp, #128]
	vadd.f64	d8, d8, d7
	bl	__aeabi_l2d(PLT)
	vmov	d7, r0, r1
	ldrd	r0, [sp, #120]
	vdiv.f64	d9, d7, d10
	bl	__aeabi_l2d(PLT)
	vmov	d6, r0, r1
	vmov.f64	d7, #2.5e-1
	ldr	r1, .L47+44
	movs	r0, #2
.LPIC31:
	add	r1, pc
	vadd.f64	d9, d9, d6
	vadd.f64	d8, d8, d9
	vcmpe.f64	d8, d7
	vmrs	APSR_nzcv, FPSCR
	ite	gt
	movgt	r2, #1
	movle	r2, #0
	bl	__printf_chk(PLT)
	mov	r0, r7
	bl	times(PLT)
	ldr	r1, [sp, #60]
	ldr	r3, [sp, #56]
	cmp	r0, #0
	ite	le
	movle	r2, #0
	movgt	r2, #1
	add	r3, r3, r1
	ldrd	r1, r0, [sp, #64]
	cmp	r3, #24
	ite	le
	movle	r3, #0
	movgt	r3, #1
	add	r1, r1, r0
	movs	r0, #2
	cmp	r1, #3
	ite	le
	movle	r1, #0
	movgt	r1, #1
	str	r1, [sp]
	ldr	r1, .L47+48
.LPIC32:
	add	r1, pc
	bl	__printf_chk(PLT)
	mov	r1, r9
	movs	r0, #7
	bl	__getrusage64(PLT)
	ldr	r3, [r4]
	ldr	r1, .L47+52
	mov	r2, r0
	sub	r4, r3, #22
	movs	r0, #2
	rsbs	r3, r4, #0
.LPIC33:
	add	r1, pc
	adcs	r3, r3, r4
	bl	__printf_chk(PLT)
	movs	r1, #0
	movs	r0, #27
	bl	signal(PLT)
	bl	fork(PLT)
	mov	r4, r0
	cbz	r0, .L42
.L26:
	mov	r0, r10
	bl	wait(PLT)
	ldr	r3, [sp, #88]
	and	r3, r3, #127
	cmp	r3, #27
	beq	.L43
	ldr	r2, .L47+56
.LPIC11:
	add	r2, pc
.L27:
	ldr	r1, .L47+60
	movs	r0, #2
.LPIC38:
	add	r1, pc
	bl	__printf_chk(PLT)
	movs	r0, #0
	add	sp, sp, #212
	@ sp needed
	vldm	sp!, {d8-d11}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L41:
	vldr.64	d6, .L47+24
	vcmpe.f64	d8, d6
	vmrs	APSR_nzcv, FPSCR
	bpl	.L44
	ldr	r2, .L47+64
.LPIC7:
	add	r2, pc
	b	.L24
.L40:
	ldr	r2, .L47+68
.LPIC6:
	add	r2, pc
	b	.L19
.L44:
	ldr	r2, .L47+72
.LPIC9:
	add	r2, pc
	b	.L24
.L43:
	ldr	r2, .L47+76
.LPIC10:
	add	r2, pc
	b	.L27
.L42:
	movs	r3, #0
	movs	r2, #0
	mov	r1, r10
	strd	r2, [sp, #88]
	strd	r2, [sp, #96]
	movs	r7, #0
	strd	r2, [sp, #104]
	mov	r2, r0
	movs	r0, #2
	movw	r6, #20000
	strd	r6, [sp, #112]
	bl	__setitimer64(PLT)
	ldr	r3, .L47+80
	ldr	r2, .L47+84
	ldr	r1, .L47+88
.LPIC34:
	add	r3, pc
	ldr	r0, .L47+92
.LPIC35:
	add	r2, pc
.LPIC36:
	add	r1, pc
	str	r4, [sp]
.LPIC37:
	add	r0, pc
	bl	execl(PLT)
	b	.L26
.L48:
	.align	3
.L47:
	.word	0
	.word	1093567616
	.word	0
	.word	1079574528
	.word	515396077
	.word	1067576197
	.word	858993460
	.word	1069757235
	.word	.LC17-(.LPIC29+4)
	.word	.LC3-(.LPIC8+4)
	.word	.LC18-(.LPIC30+4)
	.word	.LC19-(.LPIC31+4)
	.word	.LC20-(.LPIC32+4)
	.word	.LC21-(.LPIC33+4)
	.word	.LC5-(.LPIC11+4)
	.word	.LC26-(.LPIC38+4)
	.word	.LC2-(.LPIC7+4)
	.word	.LC3-(.LPIC6+4)
	.word	.LC3-(.LPIC9+4)
	.word	.LC4-(.LPIC10+4)
	.word	.LC22-(.LPIC34+4)
	.word	.LC23-(.LPIC35+4)
	.word	.LC24-(.LPIC36+4)
	.word	.LC25-(.LPIC37+4)
	.fnend
	.size	main, .-main
	.section	.rodata
	.align	3
	.set	.LANCHOR1,. + 0
.LC1:
	.word	0
	.word	0
	.word	10000
	.word	0
	.word	0
	.word	0
	.word	10000
	.word	0
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	_ZL4rung, %object
	.size	_ZL4rung, 128
_ZL4rung:
	.space	128
	.type	_ZL4work, %object
	.size	_ZL4work, 4
_ZL4work:
	.space	4
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

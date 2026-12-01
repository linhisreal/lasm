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
	.file	"pthreads.cpp"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL3c11Pv, %function
_ZL3c11Pv:
	.fnstart
.LFB113:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	.save {r4, lr}
	mov	r4, r0
	bl	mtx_lock(PLT)
	ldr	r3, .L4
	mov	r0, r4
	mov	r2, #-1
.LPIC0:
	add	r3, pc
	str	r2, [r3]
	bl	mtx_unlock(PLT)
	movs	r0, #12
	pop	{r4, pc}
.L5:
	.align	2
.L4:
	.word	.LANCHOR0-(.LPIC0+4)
	.fnend
	.size	_ZL3c11Pv, .-_ZL3c11Pv
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL5adderPv, %function
_ZL5adderPv:
	.fnstart
.LFB110:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	movw	r7, #5977
	movt	r7, 53687
	ldr	r5, .L10
	movs	r4, #0
.LPIC3:
	add	r5, pc
	adds	r6, r5, #4
.L7:
	umull	r2, r3, r7, r4
	movw	r2, #5000
	ldr	r1, .L10+4
	mov	r0, r6
	lsrs	r3, r3, #12
.LPIC1:
	add	r1, pc
	mls	r3, r2, r3, r4
	adds	r4, r4, #1
	ldr	r2, [r1, r3, lsl #2]
	adds	r2, r2, #1
	str	r2, [r1, r3, lsl #2]
	bl	pthread_spin_lock(PLT)
	ldr	r3, [r5]
	mov	r0, r6
	adds	r3, r3, #1
	str	r3, [r5]
	bl	pthread_spin_unlock(PLT)
	movw	r3, #20000
	cmp	r4, r3
	bne	.L7
	movs	r0, #0
	pop	{r3, r4, r5, r6, r7, pc}
.L11:
	.align	2
.L10:
	.word	.LANCHOR0-(.LPIC3+4)
	.word	_ZL3big-(.LPIC1+4)
	.cantunwind
	.fnend
	.size	_ZL5adderPv, .-_ZL5adderPv
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL4gonePv, %function
_ZL4gonePv:
	.fnstart
.LFB108:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	strlen(PLT)
	dmb	ish
	ldr	r3, .L15
.LPIC7:
	add	r3, pc
	adds	r3, r3, #8
.L13:
	ldrex	r1, [r3]
	add	r1, r1, r0
	strex	r2, r1, [r3]
	cmp	r2, #0
	bne	.L13
	mov	r0, r4
	dmb	ish
	pop	{r4, lr}
	b	free(PLT)
.L16:
	.align	2
.L15:
	.word	.LANCHOR0-(.LPIC7+4)
	.cantunwind
	.fnend
	.size	_ZL4gonePv, .-_ZL4gonePv
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"clean %s\012\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL5cleanPv, %function
_ZL5cleanPv:
	.fnstart
.LFB111:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r1, .L18
	mov	r2, r0
	movs	r0, #2
.LPIC8:
	add	r1, pc
	b	__printf_chk(PLT)
.L19:
	.align	2
.L18:
	.word	.LC0-(.LPIC8+4)
	.cantunwind
	.fnend
	.size	_ZL5cleanPv, .-_ZL5cleanPv
	.section	.rodata.str1.4
	.align	2
.LC1:
	.ascii	"one\000"
	.align	2
.LC2:
	.ascii	"zero\000"
	.align	2
.LC3:
	.ascii	"turn %ld own %d\012\000"
	.align	2
.LC4:
	.ascii	"x%d\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL6playerPv, %function
_ZL6playerPv:
	.fnstart
.LFB109:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L46+4
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	.save {r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
.LPIC11:
	add	r3, pc
	.pad #28
	sub	sp, sp, #28
	ldr	r5, [r3, #12]
	cmp	r0, #0
	beq	.L34
	ldr	r0, .L46+8
.LPIC9:
	add	r0, pc
.L21:
	ldr	r8, .L46+12
	bl	strdup(PLT)
	ldr	r6, .L46+16
	mov	r1, r0
	mov	r0, r5
.LPIC12:
	add	r8, pc
	bl	pthread_setspecific(PLT)
	ldr	fp, .L46+20
	ldr	r3, .L46+24
	clz	r1, r4
	mov	r9, #3
.LPIC20:
	add	r6, pc
	mrc	p15, 0, r10, c13, c0, 3	@ load_tp_hard
	add	r5, r8, #16
	lsrs	r1, r1, #5
.LPIC14:
	add	r3, pc
	add	r2, r8, #48
	str	r3, [sp, #16]
	str	r1, [sp, #20]
	str	r2, [sp, #12]
.L23:
	mov	r0, r5
	bl	pthread_mutex_lock(PLT)
	ldr	r3, [r8, #40]
	cmp	r4, r3
	beq	.L25
	add	r7, r6, #48
.L22:
	mov	r1, r5
	mov	r0, r7
	bl	pthread_cond_wait(PLT)
	ldr	r3, [r6, #40]
	cmp	r3, r4
	bne	.L22
.L25:
	ldr	r3, [fp, r10]
	mov	r2, r4
	ldr	r1, [sp, #16]
	movs	r0, #2
	adds	r7, r3, #1
	str	r7, [fp, r10]
	bl	__printf_chk(PLT)
	ldr	r3, [r8, #44]
	ldr	r2, [sp, #20]
	ldr	r0, [sp, #12]
	adds	r3, r3, #1
	str	r2, [r8, #40]
	str	r3, [r8, #44]
	bl	pthread_cond_signal(PLT)
	add	r0, r8, #16
	bl	pthread_mutex_unlock(PLT)
	subs	r9, r9, #1
	bne	.L23
	ldr	r2, [sp, #12]
	cbz	r4, .L40
	sub	r4, r2, #48
	b	.L26
.L28:
	movs	r0, #100
	bl	usleep(PLT)
.L26:
	dmb	ish
	ldr	r3, [r4, #40]
	dmb	ish
	cmp	r3, #5
	bne	.L28
	add	r0, r4, #96
	bl	pthread_barrier_wait(PLT)
	adds	r0, r0, #1
	beq	.L33
	ldr	r0, [fp, r10]
	adds	r0, r0, #40
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L34:
	ldr	r0, .L46+28
.LPIC10:
	add	r0, pc
	b	.L21
.L40:
	ldr	r3, [fp, r10]
	movs	r2, #100
	str	r3, [sp]
	movs	r1, #2
	ldr	r0, .L46
	ldr	r3, .L46+32
	add	r0, r0, r10
.LPIC24:
	add	r3, pc
	bl	__sprintf_chk(PLT)
	add	r0, r8, #96
	bl	pthread_barrier_wait(PLT)
	adds	r0, r0, #1
	beq	.L30
.L32:
	ldr	r0, [fp, r10]
	bl	pthread_exit(PLT)
.L33:
	dmb	ish
.L44:
	ldrex	r3, [r4]
	adds	r3, r3, #100
	strex	r2, r3, [r4]
	cmp	r2, #0
	bne	.L44
	dmb	ish
	ldr	r0, [fp, r10]
	adds	r0, r0, #40
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L30:
	dmb	ish
.L43:
	ldrex	r3, [r8]
	adds	r3, r3, #100
	strex	r2, r3, [r8]
	cmp	r2, #0
	bne	.L43
	dmb	ish
	b	.L32
.L47:
	.align	2
.L46:
	.word	.LANCHOR2(tpoff)
	.word	.LANCHOR0-(.LPIC11+4)
	.word	.LC1-(.LPIC9+4)
	.word	.LANCHOR0-(.LPIC12+4)
	.word	.LANCHOR0-(.LPIC20+4)
	.word	.LANCHOR1(tpoff)
	.word	.LC3-(.LPIC14+4)
	.word	.LC2-(.LPIC10+4)
	.word	.LC4-(.LPIC24+4)
	.fnend
	.size	_ZL6playerPv, .-_ZL6playerPv
	.section	.rodata.str1.4
	.align	2
.LC5:
	.ascii	"last\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZZ4mainENUlPvE0_4_FUNES_, %function
_ZZ4mainENUlPvE0_4_FUNES_:
	.fnstart
.LFB119:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.save {r3, lr}
	mov	r0, #1000
	bl	usleep(PLT)
	ldr	r0, .L50
.LPIC29:
	add	r0, pc
	bl	puts(PLT)
	movs	r0, #0
	pop	{r3, pc}
.L51:
	.align	2
.L50:
	.word	.LC5-(.LPIC29+4)
	.fnend
	.size	_ZZ4mainENUlPvE0_4_FUNES_, .-_ZZ4mainENUlPvE0_4_FUNES_
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZZ4mainENUlPvE_4_FUNES_, %function
_ZZ4mainENUlPvE_4_FUNES_:
	.fnstart
.LFB116:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	pthread_mutex_unlock(PLT)
	cmp	r0, #1
	it	ne
	movne	r0, #0
	beq	.L56
	pop	{r4, pc}
.L56:
	mov	r0, r4
	bl	pthread_mutex_trylock(PLT)
	sub	r0, #16
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r4, pc}
	.cantunwind
	.fnend
	.size	_ZZ4mainENUlPvE_4_FUNES_, .-_ZZ4mainENUlPvE_4_FUNES_
	.section	.rodata.str1.4
	.align	2
.LC6:
	.ascii	"up\000"
	.text
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	_ZL5waitsPv, %function
_ZL5waitsPv:
	.fnstart
.LFB112:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r0, .L62
	push	{r3, lr}
	.save {r3, lr}
.LPIC30:
	add	r0, pc
	adds	r0, r0, #116
.LEHB0:
	bl	sem_wait(PLT)
	ldr	r0, .L62+4
.LPIC31:
	add	r0, pc
	adds	r0, r0, #116
	bl	sem_post(PLT)
.L58:
	movs	r0, #1
	bl	sleep(PLT)
.LEHE0:
	b	.L58
.L60:
	ldr	r0, .L62+8
.LPIC32:
	add	r0, pc
	bl	_ZL5cleanPv(PLT)
.LEHB1:
	bl	__cxa_end_cleanup(PLT)
.LEHE1:
.L63:
	.align	2
.L62:
	.word	.LANCHOR0-(.LPIC30+4)
	.word	.LANCHOR0-(.LPIC31+4)
	.word	.LC6-(.LPIC32+4)
	.global	__gxx_personality_v0
	.personality	__gxx_personality_v0
	.handlerdata
.LLSDA112:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE112-.LLSDACSB112
.LLSDACSB112:
	.uleb128 .LEHB0-.LFB112
	.uleb128 .LEHE0-.LEHB0
	.uleb128 .L60-.LFB112
	.uleb128 0
	.uleb128 .LEHB1-.LFB112
	.uleb128 .LEHE1-.LEHB1
	.uleb128 0
	.uleb128 0
.LLSDACSE112:
	.text
	.fnend
	.size	_ZL5waitsPv, .-_ZL5waitsPv
	.section	.rodata.str1.4
	.align	2
.LC7:
	.ascii	"%ld %ld %d own %d freed %d\012\000"
	.align	2
.LC8:
	.ascii	"%d\012\000"
	.align	2
.LC9:
	.ascii	"cancel %d\012\000"
	.align	2
.LC10:
	.ascii	"%ld\012\000"
	.align	2
.LC11:
	.ascii	"%d %d\012\000"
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
.LFB114:
	@ args = 0, pretend = 0, frame = 120
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r0, .L76+4
	movs	r3, #0
	push	{r4, r5, r6, r7, r8, r9, lr}
	.save {r4, r5, r6, r7, r8, r9, lr}
	mov	r1, r3
	ldr	r4, .L76+8
.LPIC33:
	add	r0, pc
	.pad #140
	sub	sp, sp, #140
	movs	r2, #2
	ldr	r5, .L76+12
	add	r7, sp, #56
	ldr	r0, [r0, r4]
.LPIC37:
	add	r5, pc
	ldr	r4, .L76+16
	ldr	r0, [r0]
.LPIC35:
	add	r4, pc
	bl	setvbuf(PLT)
	ldr	r1, .L76+20
	add	r0, r4, #12
.LPIC34:
	add	r1, pc
	bl	pthread_key_create(PLT)
	movs	r2, #3
	movs	r1, #0
	add	r0, r4, #96
	bl	pthread_barrier_init(PLT)
	movs	r3, #0
	mov	r2, r5
	mov	r1, r3
	add	r0, sp, #20
	bl	pthread_create(PLT)
	mov	r2, r5
	movs	r3, #1
	movs	r1, #0
	add	r5, r4, #16
	add	r0, sp, #24
	bl	pthread_create(PLT)
	mov	r0, r5
	bl	pthread_mutex_lock(PLT)
	mov	r1, r7
	movs	r0, #0
	bl	__clock_gettime64(PLT)
	mov	r0, r5
	bl	pthread_mutex_unlock(PLT)
	movw	r0, #3000
	bl	usleep(PLT)
	b	.L65
.L66:
	mov	r0, #300
	bl	usleep(PLT)
.L65:
	dmb	ish
	ldr	r3, [r4, #44]
	dmb	ish
	cmp	r3, #6
	bne	.L66
	dmb	ish
	movs	r3, #5
	str	r3, [r4, #40]
	add	r0, r4, #96
	dmb	ish
	bl	pthread_barrier_wait(PLT)
	adds	r0, r0, #1
	beq	.L75
.L67:
	ldr	r4, .L76+24
	add	r8, sp, #28
	mov	r1, r8
	ldr	r0, [sp, #20]
.LPIC46:
	add	r4, pc
	bl	pthread_join(PLT)
	add	r1, sp, #32
	ldr	r0, [sp, #24]
	bl	pthread_join(PLT)
	ldr	r2, .L76
	ldr	r1, [r4, #8]
	mrc	p15, 0, r3, c13, c0, 3	@ load_tp_hard
	str	r1, [sp, #8]
	movs	r0, #2
	ldr	r1, .L76+28
	add	r6, sp, #88
	ldr	r2, [r2, r3]
	ldr	r3, [r4]
.LPIC45:
	add	r1, pc
	strd	r3, r2, [sp]
	ldr	r9, .L76+32
	ldrd	r2, r3, [sp, #28]
	bl	__printf_chk(PLT)
	mov	r0, r4
	add	r4, sp, #72
	mov	r5, r4
.LPIC50:
	add	r9, pc
	movs	r1, #0
	str	r1, [r0], #4
	bl	pthread_spin_init(PLT)
.L68:
	movs	r3, #0
	mov	r0, r5
	mov	r2, r9
	mov	r1, r3
	adds	r5, r5, #4
	bl	pthread_create(PLT)
	cmp	r5, r6
	bne	.L68
.L69:
	ldr	r0, [r4], #4
	movs	r1, #0
	bl	pthread_join(PLT)
	cmp	r4, r6
	bne	.L69
	ldr	r6, .L76+36
	movs	r0, #2
	ldr	r5, .L76+40
.LPIC51:
	add	r6, pc
.LPIC52:
	add	r5, pc
	mov	r1, r5
	ldr	r2, [r6], #116
	bl	__printf_chk(PLT)
	movs	r2, #0
	mov	r1, r2
	mov	r0, r6
	bl	sem_init(PLT)
	ldr	r2, .L76+44
	movs	r3, #0
	add	r0, sp, #36
	mov	r1, r3
.LPIC54:
	add	r2, pc
	bl	pthread_create(PLT)
	mov	r0, r6
	bl	sem_post(PLT)
	mov	r0, #500
	bl	usleep(PLT)
	ldr	r0, [sp, #36]
	bl	pthread_cancel(PLT)
	ldr	r1, .L76+48
	mov	r2, r0
	movs	r0, #2
.LPIC56:
	add	r1, pc
	add	r6, sp, #40
	bl	__printf_chk(PLT)
	mov	r1, r8
	ldr	r0, [sp, #36]
	bl	pthread_join(PLT)
	ldr	r2, [sp, #28]
	mov	r1, r5
	movs	r0, #2
	sub	r2, r2, #-1
	clz	r2, r2
	lsrs	r2, r2, #5
	bl	__printf_chk(PLT)
	mov	r0, r6
	bl	pthread_mutexattr_init(PLT)
	movs	r1, #2
	mov	r0, r6
	bl	pthread_mutexattr_settype(PLT)
	mov	r1, r6
	mov	r0, r4
	add	r6, sp, #44
	bl	pthread_mutex_init(PLT)
	mov	r0, r4
	bl	pthread_mutex_lock(PLT)
	mov	r0, r4
	bl	pthread_mutex_lock(PLT)
	sub	r2, r0, #35
	clz	r2, r2
	mov	r1, r5
	movs	r0, #2
	lsrs	r2, r2, #5
	bl	__printf_chk(PLT)
	ldr	r2, .L76+52
	mov	r3, r4
	movs	r1, #0
.LPIC59:
	add	r2, pc
	mov	r0, r6
	bl	pthread_create(PLT)
	mov	r1, r8
	ldr	r0, [sp, #44]
	bl	pthread_join(PLT)
	ldr	r1, .L76+56
	ldr	r2, [sp, #28]
	movs	r0, #2
.LPIC60:
	add	r1, pc
	bl	__printf_chk(PLT)
	mov	r1, r7
	movs	r0, #0
	bl	__clock_gettime64(PLT)
	ldr	r1, [sp, #64]
	movw	r2, #51711
	movt	r2, 15258
	add	r3, r1, #1998848
	add	r3, r3, #1152
	str	r3, [sp, #64]
	cmp	r3, r2
	ble	.L70
	ldrd	r3, r2, [sp, #56]
	adds	r3, r3, #1
	str	r3, [sp, #56]
	movw	r3, #47744
	movt	r3, 50307
	adc	r2, r2, #0
	add	r3, r3, r1
	strd	r2, r3, [sp, #60]
.L70:
	ldr	r5, .L76+60
.LPIC61:
	add	r5, pc
	add	r4, r5, #16
	mov	r0, r4
	bl	pthread_mutex_lock(PLT)
	mov	r1, r4
	mov	r2, r7
	add	r0, r5, #48
	bl	__pthread_cond_timedwait64(PLT)
	sub	r2, r0, #110
	ldr	r1, .L76+64
	clz	r2, r2
	movs	r0, #2
	lsrs	r2, r2, #5
.LPIC64:
	add	r1, pc
	bl	__printf_chk(PLT)
	mov	r0, r4
	add	r4, sp, #112
	bl	pthread_mutex_unlock(PLT)
	movs	r1, #0
	mov	r0, r4
	bl	mtx_init(PLT)
	ldr	r1, .L76+68
	mov	r2, r4
	add	r0, sp, #48
.LPIC66:
	add	r1, pc
	bl	thrd_create(PLT)
	add	r1, sp, #52
	ldr	r0, [sp, #48]
	bl	thrd_join(PLT)
	ldr	r1, .L76+72
	ldr	r3, [r5]
	movs	r0, #2
	ldr	r2, [sp, #52]
.LPIC68:
	add	r1, pc
	bl	__printf_chk(PLT)
	ldr	r2, .L76+76
	movs	r3, #0
	mov	r0, r6
.LPIC69:
	add	r2, pc
	mov	r1, r3
	bl	pthread_create(PLT)
	ldr	r0, [sp, #44]
	bl	pthread_detach(PLT)
	movs	r0, #0
	bl	pthread_exit(PLT)
.L75:
	dmb	ish
.L73:
	ldrex	r3, [r4]
	adds	r3, r3, #100
	strex	r2, r3, [r4]
	cmp	r2, #0
	bne	.L73
	dmb	ish
	b	.L67
.L77:
	.align	2
.L76:
	.word	.LANCHOR1(tpoff)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC33+4)
	.word	stdout(GOT)
	.word	_ZL6playerPv-(.LPIC37+4)
	.word	.LANCHOR0-(.LPIC35+4)
	.word	_ZL4gonePv-(.LPIC34+4)
	.word	.LANCHOR0-(.LPIC46+4)
	.word	.LC7-(.LPIC45+4)
	.word	_ZL5adderPv-(.LPIC50+4)
	.word	.LANCHOR0-(.LPIC51+4)
	.word	.LC8-(.LPIC52+4)
	.word	_ZL5waitsPv-(.LPIC54+4)
	.word	.LC9-(.LPIC56+4)
	.word	_ZZ4mainENUlPvE_4_FUNES_-(.LPIC59+4)
	.word	.LC10-(.LPIC60+4)
	.word	.LANCHOR0-(.LPIC61+4)
	.word	.LC8-(.LPIC64+4)
	.word	_ZL3c11Pv-(.LPIC66+4)
	.word	.LC11-(.LPIC68+4)
	.word	_ZZ4mainENUlPvE0_4_FUNES_-(.LPIC69+4)
	.fnend
	.size	main, .-main
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	_ZL5count, %object
	.size	_ZL5count, 4
_ZL5count:
	.space	4
	.type	_ZL4spin, %object
	.size	_ZL4spin, 4
_ZL4spin:
	.space	4
	.type	_ZL5freed, %object
	.size	_ZL5freed, 4
_ZL5freed:
	.space	4
	.type	_ZL3key, %object
	.size	_ZL3key, 4
_ZL3key:
	.space	4
	.type	_ZL1m, %object
	.size	_ZL1m, 24
_ZL1m:
	.space	24
	.type	_ZL4turn, %object
	.size	_ZL4turn, 4
_ZL4turn:
	.space	4
	.type	_ZL5games, %object
	.size	_ZL5games, 4
_ZL5games:
	.space	4
	.type	_ZL1c, %object
	.size	_ZL1c, 48
_ZL1c:
	.space	48
	.type	_ZL3bar, %object
	.size	_ZL3bar, 20
_ZL3bar:
	.space	20
	.type	_ZL3sem, %object
	.size	_ZL3sem, 16
_ZL3sem:
	.space	16
	.type	_ZL3big, %object
	.size	_ZL3big, 20000
_ZL3big:
	.space	20000
	.section	.tbss,"awT",%nobits
	.align	2
	.set	.LANCHOR2,. + 0
	.type	_ZL3buf, %object
	.size	_ZL3buf, 100
_ZL3buf:
	.space	100
	.section	.tdata,"awT",%progbits
	.align	2
	.set	.LANCHOR1,. + 0
	.type	_ZL3own, %object
	.size	_ZL3own, 4
_ZL3own:
	.word	3
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits

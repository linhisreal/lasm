	.text
	.file	"pthreads.cpp"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #288
	.cfi_def_cfa_offset 288
	stp	x29, x30, [sp, #224]            // 16-byte Folded Spill
	str	x28, [sp, #240]                 // 8-byte Folded Spill
	stp	x22, x21, [sp, #256]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #272]            // 16-byte Folded Spill
	add	x29, sp, #224
	.cfi_def_cfa w29, 64
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w28, -48
	.cfi_offset w30, -56
	.cfi_offset w29, -64
	adrp	x8, stdout
	mov	x1, xzr
	mov	w2, #2                          // =0x2
	ldr	x0, [x8, :lo12:stdout]
	mov	x3, xzr
	bl	setvbuf
	adrp	x0, _ZL3key
	add	x0, x0, :lo12:_ZL3key
	adrp	x1, _ZL4gonePv
	add	x1, x1, :lo12:_ZL4gonePv
	bl	pthread_key_create
	adrp	x0, _ZL3bar
	add	x0, x0, :lo12:_ZL3bar
	mov	x1, xzr
	mov	w2, #3                          // =0x3
	bl	pthread_barrier_init
	adrp	x19, _ZL6playerPv
	add	x19, x19, :lo12:_ZL6playerPv
	sub	x0, x29, #8
	mov	x1, xzr
	mov	x2, x19
	mov	x3, xzr
	bl	pthread_create
	sub	x0, x29, #16
	mov	x1, xzr
	mov	x2, x19
	mov	w3, #1                          // =0x1
	bl	pthread_create
	adrp	x19, _ZL1m
	add	x19, x19, :lo12:_ZL1m
	mov	x0, x19
	bl	pthread_mutex_lock
	sub	x1, x29, #32
	mov	w0, wzr
	bl	clock_gettime
	mov	x0, x19
	bl	pthread_mutex_unlock
	mov	w0, #3000                       // =0xbb8
	bl	usleep
	adrp	x19, _ZL5games
	add	x19, x19, :lo12:_ZL5games
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	ldar	w8, [x19]
	cmp	w8, #6
	b.eq	.LBB0_3
// %bb.2:                               //   in Loop: Header=BB0_1 Depth=1
	mov	w0, #300                        // =0x12c
	bl	usleep
	b	.LBB0_1
.LBB0_3:
	mov	w8, #5                          // =0x5
	adrp	x9, _ZL4turn
	add	x9, x9, :lo12:_ZL4turn
	adrp	x0, _ZL3bar
	add	x0, x0, :lo12:_ZL3bar
	sub	x22, x29, #80
	stlr	w8, [x9]
	bl	pthread_barrier_wait
	cmn	w0, #1
	b.ne	.LBB0_5
// %bb.4:
	adrp	x1, _ZL5count
	add	x1, x1, :lo12:_ZL5count
	mov	w0, #100                        // =0x64
	bl	__aarch64_ldadd4_acq_rel
.LBB0_5:
	ldr	x0, [x22, #72]
	sub	x1, x29, #40
	bl	pthread_join
	ldr	x0, [x22, #64]
	sub	x1, x29, #48
	bl	pthread_join
	mrs	x8, TPIDR_EL0
	ldp	x2, x1, [x22, #32]
	add	x8, x8, :tprel_hi12:_ZL3own
	adrp	x21, _ZL5count
	adrp	x9, _ZL5freed
	add	x8, x8, :tprel_lo12_nc:_ZL3own
	ldr	w3, [x21, :lo12:_ZL5count]
	ldr	w5, [x9, :lo12:_ZL5freed]
	ldr	w4, [x8]
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	bl	printf
	adrp	x0, _ZL4spin
	add	x0, x0, :lo12:_ZL4spin
	mov	w1, wzr
	str	wzr, [x21, :lo12:_ZL5count]
	bl	pthread_spin_init
	adrp	x19, _ZL5adderPv
	add	x19, x19, :lo12:_ZL5adderPv
	sub	x0, x29, #80
	mov	x1, xzr
	mov	x2, x19
	mov	x3, xzr
	sub	x20, x29, #80
	bl	pthread_create
	add	x0, x20, #8
	mov	x1, xzr
	mov	x2, x19
	mov	x3, xzr
	bl	pthread_create
	add	x0, x20, #16
	mov	x1, xzr
	mov	x2, x19
	mov	x3, xzr
	bl	pthread_create
	add	x0, x20, #24
	mov	x1, xzr
	mov	x2, x19
	mov	x3, xzr
	bl	pthread_create
	ldr	x0, [x22]
	mov	x1, xzr
	bl	pthread_join
	ldr	x0, [x22, #8]
	mov	x1, xzr
	bl	pthread_join
	ldr	x0, [x22, #16]
	mov	x1, xzr
	bl	pthread_join
	ldr	x0, [x22, #24]
	mov	x1, xzr
	bl	pthread_join
	ldr	w1, [x21, :lo12:_ZL5count]
	adrp	x19, .L.str.1
	add	x19, x19, :lo12:.L.str.1
	mov	x0, x19
	bl	printf
	adrp	x20, _ZL3sem
	add	x20, x20, :lo12:_ZL3sem
	mov	w1, wzr
	mov	x0, x20
	mov	w2, wzr
	bl	sem_init
	adrp	x2, _ZL5waitsPv
	add	x2, x2, :lo12:_ZL5waitsPv
	sub	x0, x29, #88
	mov	x1, xzr
	mov	x3, xzr
	bl	pthread_create
	mov	x0, x20
	bl	sem_post
	mov	w0, #500                        // =0x1f4
	bl	usleep
	ldur	x0, [x29, #-88]
	bl	pthread_cancel
	mov	w1, w0
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	bl	printf
	ldur	x0, [x29, #-88]
	sub	x1, x29, #40
	bl	pthread_join
	ldr	x8, [x22, #40]
	mov	x0, x19
	cmn	x8, #1
	cset	w1, eq
	bl	printf
	sub	x0, x29, #96
	bl	pthread_mutexattr_init
	sub	x0, x29, #96
	mov	w1, #2                          // =0x2
	bl	pthread_mutexattr_settype
	add	x0, sp, #80
	sub	x1, x29, #96
	bl	pthread_mutex_init
	add	x0, sp, #80
	bl	pthread_mutex_lock
	add	x0, sp, #80
	bl	pthread_mutex_lock
	cmp	w0, #35
	mov	x0, x19
	cset	w1, eq
	bl	printf
	adrp	x2, _ZZ4mainEN3$_08__invokeEPv
	add	x2, x2, :lo12:_ZZ4mainEN3$_08__invokeEPv
	add	x0, sp, #72
	add	x3, sp, #80
	mov	x1, xzr
	bl	pthread_create
	ldr	x0, [sp, #72]
	sub	x1, x29, #40
	bl	pthread_join
	ldr	x1, [x22, #40]
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	bl	printf
	sub	x1, x29, #32
	mov	w0, wzr
	bl	clock_gettime
	ldr	x8, [x22, #56]
	mov	w10, #17792                     // =0x4580
	movk	w10, #15228, lsl #16
	add	x9, x8, #488, lsl #12           // =1998848
	cmp	x8, x10
	add	x9, x9, #1152
	str	x9, [x22, #56]
	b.lt	.LBB0_7
// %bb.6:
	ldr	x9, [x22, #48]
	mov	x10, #-17792                    // =0xffffffffffffba80
	movk	x10, #50307, lsl #16
	add	x9, x9, #1
	add	x8, x8, x10
	stp	x9, x8, [x22, #48]
.LBB0_7:
	adrp	x19, _ZL1m
	add	x19, x19, :lo12:_ZL1m
	mov	x0, x19
	bl	pthread_mutex_lock
	adrp	x0, _ZL1c
	add	x0, x0, :lo12:_ZL1c
	sub	x2, x29, #32
	mov	x1, x19
	bl	pthread_cond_timedwait
	cmp	w0, #110
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	cset	w1, eq
	bl	printf
	mov	x0, x19
	bl	pthread_mutex_unlock
	add	x0, sp, #24
	mov	w1, wzr
	bl	mtx_init
	adrp	x1, _ZL3c11Pv
	add	x1, x1, :lo12:_ZL3c11Pv
	add	x0, sp, #16
	add	x2, sp, #24
	bl	thrd_create
	ldr	x0, [sp, #16]
	add	x1, sp, #12
	bl	thrd_join
	ldr	w1, [sp, #12]
	ldr	w2, [x21, :lo12:_ZL5count]
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	bl	printf
	adrp	x2, _ZZ4mainEN3$_18__invokeEPv
	add	x2, x2, :lo12:_ZZ4mainEN3$_18__invokeEPv
	add	x0, sp, #72
	mov	x1, xzr
	mov	x3, xzr
	bl	pthread_create
	ldr	x0, [sp, #72]
	bl	pthread_detach
	mov	x0, xzr
	bl	pthread_exit
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL4gonePv
	.type	_ZL4gonePv,@function
_ZL4gonePv:                             // @_ZL4gonePv
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	str	x19, [sp, #16]                  // 8-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	mov	x19, x0
	bl	strlen
	adrp	x1, _ZL5freed
	add	x1, x1, :lo12:_ZL5freed
                                        // kill: def $w0 killed $w0 killed $x0
	bl	__aarch64_ldadd4_acq_rel
	mov	x0, x19
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	b	free
.Lfunc_end1:
	.size	_ZL4gonePv, .Lfunc_end1-_ZL4gonePv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL6playerPv
	.type	_ZL6playerPv,@function
_ZL6playerPv:                           // @_ZL6playerPv
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-80]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 80
	stp	x26, x25, [sp, #16]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 80
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w24, -48
	.cfi_offset w25, -56
	.cfi_offset w26, -64
	.cfi_offset w30, -72
	.cfi_offset w29, -80
	.cfi_remember_state
	adrp	x8, _ZL3key
	adrp	x9, .L.str.5
	add	x9, x9, :lo12:.L.str.5
	cmp	x0, #0
	ldr	w20, [x8, :lo12:_ZL3key]
	adrp	x8, .L.str.6
	add	x8, x8, :lo12:.L.str.6
	mov	x19, x0
	cset	w24, eq
	csel	x0, x8, x9, eq
	bl	strdup
	mov	x1, x0
	mov	w0, w20
	bl	pthread_setspecific
	mrs	x23, TPIDR_EL0
	adrp	x0, _ZL1m
	add	x0, x0, :lo12:_ZL1m
	add	x8, x23, :tprel_hi12:_ZL3own
	add	x22, x8, :tprel_lo12_nc:_ZL3own
	bl	pthread_mutex_lock
	adrp	x25, _ZL4turn
	ldr	w8, [x25, :lo12:_ZL4turn]
	cmp	x8, x19
	b.eq	.LBB2_3
// %bb.1:
	adrp	x20, _ZL1c
	add	x20, x20, :lo12:_ZL1c
	adrp	x21, _ZL1m
	add	x21, x21, :lo12:_ZL1m
.LBB2_2:                                // =>This Inner Loop Header: Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	pthread_cond_wait
	ldr	w8, [x25, :lo12:_ZL4turn]
	cmp	x8, x19
	b.ne	.LBB2_2
.LBB2_3:
	ldr	w2, [x22]
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	mov	x1, x19
	add	w8, w2, #1
	str	w8, [x22]
	bl	printf
	adrp	x26, _ZL5games
	adrp	x0, _ZL1c
	add	x0, x0, :lo12:_ZL1c
	ldr	w8, [x26, :lo12:_ZL5games]
	str	w24, [x25, :lo12:_ZL4turn]
	add	w8, w8, #1
	str	w8, [x26, :lo12:_ZL5games]
	bl	pthread_cond_signal
	adrp	x20, _ZL1m
	add	x20, x20, :lo12:_ZL1m
	mov	x0, x20
	bl	pthread_mutex_unlock
	mov	x0, x20
	bl	pthread_mutex_lock
	ldr	w8, [x25, :lo12:_ZL4turn]
	cmp	x8, x19
	b.eq	.LBB2_6
// %bb.4:
	adrp	x20, _ZL1c
	add	x20, x20, :lo12:_ZL1c
	adrp	x21, _ZL1m
	add	x21, x21, :lo12:_ZL1m
.LBB2_5:                                // =>This Inner Loop Header: Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	pthread_cond_wait
	ldr	w8, [x25, :lo12:_ZL4turn]
	cmp	x8, x19
	b.ne	.LBB2_5
.LBB2_6:
	ldr	w2, [x22]
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	mov	x1, x19
	add	w8, w2, #1
	str	w8, [x22]
	bl	printf
	ldr	w8, [x26, :lo12:_ZL5games]
	adrp	x0, _ZL1c
	add	x0, x0, :lo12:_ZL1c
	str	w24, [x25, :lo12:_ZL4turn]
	add	w8, w8, #1
	str	w8, [x26, :lo12:_ZL5games]
	bl	pthread_cond_signal
	adrp	x20, _ZL1m
	add	x20, x20, :lo12:_ZL1m
	mov	x0, x20
	bl	pthread_mutex_unlock
	mov	x0, x20
	bl	pthread_mutex_lock
	ldr	w8, [x25, :lo12:_ZL4turn]
	cmp	x8, x19
	b.eq	.LBB2_9
// %bb.7:
	adrp	x20, _ZL1c
	add	x20, x20, :lo12:_ZL1c
	adrp	x21, _ZL1m
	add	x21, x21, :lo12:_ZL1m
.LBB2_8:                                // =>This Inner Loop Header: Depth=1
	mov	x0, x20
	mov	x1, x21
	bl	pthread_cond_wait
	ldr	w8, [x25, :lo12:_ZL4turn]
	cmp	x8, x19
	b.ne	.LBB2_8
.LBB2_9:
	ldr	w2, [x22]
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	mov	x1, x19
	add	w8, w2, #1
	str	w8, [x22]
	bl	printf
	ldr	w8, [x26, :lo12:_ZL5games]
	adrp	x0, _ZL1c
	add	x0, x0, :lo12:_ZL1c
	str	w24, [x25, :lo12:_ZL4turn]
	add	w8, w8, #1
	str	w8, [x26, :lo12:_ZL5games]
	bl	pthread_cond_signal
	adrp	x0, _ZL1m
	add	x0, x0, :lo12:_ZL1m
	bl	pthread_mutex_unlock
	cbz	x19, .LBB2_13
// %bb.10:
	adrp	x20, _ZL4turn
	add	x20, x20, :lo12:_ZL4turn
.LBB2_11:                               // =>This Inner Loop Header: Depth=1
	ldar	w8, [x20]
	cmp	w8, #5
	b.eq	.LBB2_14
// %bb.12:                              //   in Loop: Header=BB2_11 Depth=1
	mov	w0, #100                        // =0x64
	bl	usleep
	b	.LBB2_11
.LBB2_13:
	add	x8, x23, :tprel_hi12:_ZL3buf
	ldr	w2, [x22]
	adrp	x1, .L.str.8
	add	x1, x1, :lo12:.L.str.8
	add	x0, x8, :tprel_lo12_nc:_ZL3buf
	bl	sprintf
.LBB2_14:
	adrp	x0, _ZL3bar
	add	x0, x0, :lo12:_ZL3bar
	bl	pthread_barrier_wait
	cmn	w0, #1
	b.ne	.LBB2_16
// %bb.15:
	adrp	x1, _ZL5count
	add	x1, x1, :lo12:_ZL5count
	mov	w0, #100                        // =0x64
	bl	__aarch64_ldadd4_acq_rel
.LBB2_16:
	ldrsw	x0, [x22]
	cbz	x19, .LBB2_18
// %bb.17:
	add	w8, w0, #40
	sxtw	x0, w8
	.cfi_def_cfa wsp, 80
	ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #80             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w24
	.cfi_restore w25
	.cfi_restore w26
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB2_18:
	.cfi_restore_state
	bl	pthread_exit
.Lfunc_end2:
	.size	_ZL6playerPv, .Lfunc_end2-_ZL6playerPv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL5adderPv
	.type	_ZL5adderPv,@function
_ZL5adderPv:                            // @_ZL5adderPv
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-80]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 80
	str	x25, [sp, #16]                  // 8-byte Folded Spill
	stp	x24, x23, [sp, #32]             // 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             // 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 80
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w24, -48
	.cfi_offset w25, -64
	.cfi_offset w30, -72
	.cfi_offset w29, -80
	mov	w20, wzr
	adrp	x21, _ZL3big
	add	x21, x21, :lo12:_ZL3big
	mov	w22, #6711                      // =0x1a37
	adrp	x19, _ZL4spin
	add	x19, x19, :lo12:_ZL4spin
	mov	w23, #5000                      // =0x1388
	adrp	x24, _ZL5count
	mov	w25, #20000                     // =0x4e20
.LBB3_1:                                // =>This Inner Loop Header: Depth=1
	ubfx	w8, w20, #3, #13
	mov	x0, x19
	mul	w8, w8, w22
	lsr	w8, w8, #22
	msub	w8, w8, w23, w20
	and	x8, x8, #0xffff
	lsl	x8, x8, #2
	ldr	w9, [x21, x8]
	add	w9, w9, #1
	str	w9, [x21, x8]
	bl	pthread_spin_lock
	ldr	w8, [x24, :lo12:_ZL5count]
	mov	x0, x19
	add	w8, w8, #1
	str	w8, [x24, :lo12:_ZL5count]
	bl	pthread_spin_unlock
	add	w20, w20, #1
	cmp	w20, w25
	b.ne	.LBB3_1
// %bb.2:
	mov	x0, xzr
	.cfi_def_cfa wsp, 80
	ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
	ldr	x25, [sp, #16]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #80             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w24
	.cfi_restore w25
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end3:
	.size	_ZL5adderPv, .Lfunc_end3-_ZL5adderPv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZL5waitsPv
	.type	_ZL5waitsPv,@function
_ZL5waitsPv:                            // @_ZL5waitsPv
.Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gxx_personality_v0
	.cfi_lsda 28, .Lexception0
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	str	x19, [sp, #16]                  // 8-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
.Ltmp0:
	adrp	x0, _ZL3sem
	add	x0, x0, :lo12:_ZL3sem
	bl	sem_wait
.Ltmp1:
// %bb.1:
	adrp	x0, _ZL3sem
	add	x0, x0, :lo12:_ZL3sem
	bl	sem_post
.LBB4_2:                                // =>This Inner Loop Header: Depth=1
.Ltmp3:
	mov	w0, #1                          // =0x1
	bl	sleep
.Ltmp4:
	b	.LBB4_2
.LBB4_3:
.Ltmp5:
	b	.LBB4_5
.LBB4_4:
.Ltmp2:
.LBB4_5:
	mov	x19, x0
	adrp	x0, .L.str.10
	add	x0, x0, :lo12:.L.str.10
	adrp	x1, .L.str.9
	add	x1, x1, :lo12:.L.str.9
	bl	printf
	mov	x0, x19
	bl	_Unwind_Resume
.Lfunc_end4:
	.size	_ZL5waitsPv, .Lfunc_end4-_ZL5waitsPv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table4:
.Lexception0:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end0-.Lcst_begin0
.Lcst_begin0:
	.uleb128 .Ltmp0-.Lfunc_begin0           // >> Call Site 1 <<
	.uleb128 .Ltmp1-.Ltmp0                  //   Call between .Ltmp0 and .Ltmp1
	.uleb128 .Ltmp2-.Lfunc_begin0           //     jumps to .Ltmp2
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp3-.Lfunc_begin0           // >> Call Site 2 <<
	.uleb128 .Ltmp4-.Ltmp3                  //   Call between .Ltmp3 and .Ltmp4
	.uleb128 .Ltmp5-.Lfunc_begin0           //     jumps to .Ltmp5
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp4-.Lfunc_begin0           // >> Call Site 3 <<
	.uleb128 .Lfunc_end4-.Ltmp4             //   Call between .Ltmp4 and .Lfunc_end4
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end0:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _ZL3c11Pv
	.type	_ZL3c11Pv,@function
_ZL3c11Pv:                              // @_ZL3c11Pv
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	str	x19, [sp, #16]                  // 8-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	mov	x19, x0
	bl	mtx_lock
	adrp	x8, _ZL5count
	mov	w9, #-1                         // =0xffffffff
	mov	x0, x19
	str	w9, [x8, :lo12:_ZL5count]
	bl	mtx_unlock
	mov	w0, #12                         // =0xc
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end5:
	.size	_ZL3c11Pv, .Lfunc_end5-_ZL3c11Pv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZZ4mainEN3$_08__invokeEPv
	.type	_ZZ4mainEN3$_08__invokeEPv,@function
_ZZ4mainEN3$_08__invokeEPv:             // @"_ZZ4mainEN3$_08__invokeEPv"
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	str	x19, [sp, #16]                  // 8-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	mov	x19, x0
	bl	pthread_mutex_unlock
	cmp	w0, #1
	b.ne	.LBB6_2
// %bb.1:
	mov	x0, x19
	bl	pthread_mutex_trylock
	cmp	w0, #16
	cset	w0, eq
	b	.LBB6_3
.LBB6_2:
	mov	x0, xzr
.LBB6_3:
	.cfi_def_cfa wsp, 32
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end6:
	.size	_ZZ4mainEN3$_08__invokeEPv, .Lfunc_end6-_ZZ4mainEN3$_08__invokeEPv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _ZZ4mainEN3$_18__invokeEPv
	.type	_ZZ4mainEN3$_18__invokeEPv,@function
_ZZ4mainEN3$_18__invokeEPv:             // @"_ZZ4mainEN3$_18__invokeEPv"
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	w0, #1000                       // =0x3e8
	bl	usleep
	adrp	x0, .Lstr
	add	x0, x0, :lo12:.Lstr
	bl	puts
	mov	x0, xzr
	.cfi_def_cfa wsp, 16
	ldp	x29, x30, [sp], #16             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end7:
	.size	_ZZ4mainEN3$_18__invokeEPv, .Lfunc_end7-_ZZ4mainEN3$_18__invokeEPv
	.cfi_endproc
                                        // -- End function
	.type	_ZL3key,@object                 // @_ZL3key
	.local	_ZL3key
	.comm	_ZL3key,4,4
	.type	_ZL3bar,@object                 // @_ZL3bar
	.local	_ZL3bar
	.comm	_ZL3bar,32,8
	.type	_ZL1m,@object                   // @_ZL1m
	.local	_ZL1m
	.comm	_ZL1m,48,8
	.type	_ZL5games,@object               // @_ZL5games
	.local	_ZL5games
	.comm	_ZL5games,4,4
	.type	_ZL4turn,@object                // @_ZL4turn
	.local	_ZL4turn
	.comm	_ZL4turn,4,4
	.type	_ZL5count,@object               // @_ZL5count
	.local	_ZL5count
	.comm	_ZL5count,4,4
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%ld %ld %d own %d freed %d\n"
	.size	.L.str, 28

	.type	_ZL3own,@object                 // @_ZL3own
	.section	.tdata,"awT",@progbits
	.p2align	2, 0x0
_ZL3own:
	.word	3                               // 0x3
	.size	_ZL3own, 4

	.type	_ZL5freed,@object               // @_ZL5freed
	.local	_ZL5freed
	.comm	_ZL5freed,4,4
	.type	_ZL4spin,@object                // @_ZL4spin
	.local	_ZL4spin
	.comm	_ZL4spin,4,4
	.type	.L.str.1,@object                // @.str.1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.asciz	"%d\n"
	.size	.L.str.1, 4

	.type	_ZL3sem,@object                 // @_ZL3sem
	.local	_ZL3sem
	.comm	_ZL3sem,32,8
	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"cancel %d\n"
	.size	.L.str.2, 11

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"%ld\n"
	.size	.L.str.3, 5

	.type	_ZL1c,@object                   // @_ZL1c
	.local	_ZL1c
	.comm	_ZL1c,48,8
	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"%d %d\n"
	.size	.L.str.4, 7

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"one"
	.size	.L.str.5, 4

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"zero"
	.size	.L.str.6, 5

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"turn %ld own %d\n"
	.size	.L.str.7, 17

	.type	_ZL3buf,@object                 // @_ZL3buf
	.section	.tbss,"awT",@nobits
_ZL3buf:
	.zero	100
	.size	_ZL3buf, 100

	.type	.L.str.8,@object                // @.str.8
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.8:
	.asciz	"x%d"
	.size	.L.str.8, 4

	.type	_ZL3big,@object                 // @_ZL3big
	.local	_ZL3big
	.comm	_ZL3big,20000,4
	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"up"
	.size	.L.str.9, 3

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"clean %s\n"
	.size	.L.str.10, 10

	.type	.Lstr,@object                   // @str
.Lstr:
	.asciz	"last"
	.size	.Lstr, 5

	.section	".linker-options","e",@llvm_linker_options
	.hidden	DW.ref.__gxx_personality_v0
	.weak	DW.ref.__gxx_personality_v0
	.section	.data.DW.ref.__gxx_personality_v0,"awG",@progbits,DW.ref.__gxx_personality_v0,comdat
	.p2align	3, 0x0
	.type	DW.ref.__gxx_personality_v0,@object
	.size	DW.ref.__gxx_personality_v0, 8
DW.ref.__gxx_personality_v0:
	.xword	__gxx_personality_v0
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _ZL4gonePv
	.addrsig_sym _ZL6playerPv
	.addrsig_sym _ZL5adderPv
	.addrsig_sym _ZL5waitsPv
	.addrsig_sym _ZL3c11Pv
	.addrsig_sym __gxx_personality_v0
	.addrsig_sym _ZZ4mainEN3$_08__invokeEPv
	.addrsig_sym _ZZ4mainEN3$_18__invokeEPv
	.addrsig_sym _Unwind_Resume
	.addrsig_sym _ZL3key
	.addrsig_sym _ZL3bar
	.addrsig_sym _ZL1m
	.addrsig_sym _ZL5count
	.addrsig_sym _ZL5freed
	.addrsig_sym _ZL4spin
	.addrsig_sym _ZL3sem
	.addrsig_sym _ZL1c

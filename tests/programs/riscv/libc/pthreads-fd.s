	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"pthreads.cpp"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -144
	.cfi_def_cfa_offset 144
	sw	ra, 140(sp)                     # 4-byte Folded Spill
	sw	s0, 136(sp)                     # 4-byte Folded Spill
	sw	s1, 132(sp)                     # 4-byte Folded Spill
	sw	s2, 128(sp)                     # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	li	a2, 2
	li	a1, 0
	li	a3, 0
	call	setvbuf
	lui	a0, %hi(_ZL3key)
	addi	a0, a0, %lo(_ZL3key)
	lui	a1, %hi(_ZL4gonePv)
	addi	a1, a1, %lo(_ZL4gonePv)
	call	pthread_key_create
	lui	a0, %hi(_ZL3bar)
	addi	s2, a0, %lo(_ZL3bar)
	li	a2, 3
	mv	a0, s2
	li	a1, 0
	call	pthread_barrier_init
	lui	a0, %hi(_ZL6playerPv)
	addi	s1, a0, %lo(_ZL6playerPv)
	addi	a0, sp, 124
	li	a1, 0
	mv	a2, s1
	li	a3, 0
	call	pthread_create
	addi	a0, sp, 120
	li	a3, 1
	li	a1, 0
	mv	a2, s1
	call	pthread_create
	lui	a0, %hi(_ZL1m)
	addi	s1, a0, %lo(_ZL1m)
	mv	a0, s1
	call	pthread_mutex_lock
	addi	a1, sp, 104
	li	a0, 0
	call	clock_gettime
	mv	a0, s1
	call	pthread_mutex_unlock
	lui	a0, 1
	addi	a0, a0, -1096
	call	usleep
	fence	rw, rw
	lui	s1, %hi(_ZL5games)
	lw	a0, %lo(_ZL5games)(s1)
	li	s0, 6
	fence	r, rw
	beq	a0, s0, .LBB0_2
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	li	a0, 300
	call	usleep
	fence	rw, rw
	lw	a0, %lo(_ZL5games)(s1)
	fence	r, rw
	bne	a0, s0, .LBB0_1
.LBB0_2:
	fence	rw, w
	lui	a0, %hi(_ZL4turn)
	li	a1, 5
	sw	a1, %lo(_ZL4turn)(a0)
	mv	a0, s2
	call	pthread_barrier_wait
	li	a1, -1
	bne	a0, a1, .LBB0_4
# %bb.3:
	lui	a0, %hi(_ZL5count)
	addi	a0, a0, %lo(_ZL5count)
	li	a1, 100
	amoadd.w.aqrl	zero, a1, (a0)
.LBB0_4:
	lw	a0, 124(sp)
	addi	a1, sp, 100
	call	pthread_join
	lw	a0, 120(sp)
	addi	a1, sp, 96
	call	pthread_join
	lw	a1, 100(sp)
	lw	a2, 96(sp)
	lui	s2, %hi(_ZL5count)
	lw	a3, %lo(_ZL5count)(s2)
	lui	a0, %tprel_hi(_ZL3own)
	add	a0, a0, tp, %tprel_add(_ZL3own)
	lw	a4, %tprel_lo(_ZL3own)(a0)
	lui	a0, %hi(_ZL5freed)
	lw	a5, %lo(_ZL5freed)(a0)
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	call	printf
	sw	zero, %lo(_ZL5count)(s2)
	lui	a0, %hi(_ZL4spin)
	addi	a0, a0, %lo(_ZL4spin)
	li	a1, 0
	call	pthread_spin_init
	lui	a0, %hi(_ZL5adderPv)
	addi	s0, a0, %lo(_ZL5adderPv)
	addi	a0, sp, 80
	li	a1, 0
	mv	a2, s0
	li	a3, 0
	call	pthread_create
	addi	a0, sp, 84
	li	a1, 0
	mv	a2, s0
	li	a3, 0
	call	pthread_create
	addi	a0, sp, 88
	li	a1, 0
	mv	a2, s0
	li	a3, 0
	call	pthread_create
	addi	a0, sp, 92
	li	a1, 0
	mv	a2, s0
	li	a3, 0
	call	pthread_create
	lw	a0, 80(sp)
	li	a1, 0
	call	pthread_join
	lw	a0, 84(sp)
	li	a1, 0
	call	pthread_join
	lw	a0, 88(sp)
	li	a1, 0
	call	pthread_join
	lw	a0, 92(sp)
	li	a1, 0
	call	pthread_join
	lw	a1, %lo(_ZL5count)(s2)
	lui	a0, %hi(.L.str.1)
	addi	s0, a0, %lo(.L.str.1)
	mv	a0, s0
	call	printf
	lui	a0, %hi(_ZL3sem)
	addi	s1, a0, %lo(_ZL3sem)
	mv	a0, s1
	li	a1, 0
	li	a2, 0
	call	sem_init
	lui	a0, %hi(_ZL5waitsPv)
	addi	a2, a0, %lo(_ZL5waitsPv)
	addi	a0, sp, 76
	li	a1, 0
	li	a3, 0
	call	pthread_create
	mv	a0, s1
	call	sem_post
	li	a0, 500
	call	usleep
	lw	a0, 76(sp)
	call	pthread_cancel
	mv	a1, a0
	lui	a0, %hi(.L.str.2)
	addi	a0, a0, %lo(.L.str.2)
	call	printf
	lw	a0, 76(sp)
	addi	a1, sp, 100
	call	pthread_join
	lw	a0, 100(sp)
	addi	a0, a0, 1
	seqz	a1, a0
	mv	a0, s0
	call	printf
	addi	a0, sp, 72
	call	pthread_mutexattr_init
	addi	a0, sp, 72
	li	a1, 2
	call	pthread_mutexattr_settype
	addi	a0, sp, 48
	addi	a1, sp, 72
	call	pthread_mutex_init
	addi	a0, sp, 48
	call	pthread_mutex_lock
	addi	a0, sp, 48
	call	pthread_mutex_lock
	addi	a0, a0, -35
	seqz	a1, a0
	mv	a0, s0
	call	printf
	lui	a0, %hi(_ZZ4mainEN3$_08__invokeEPv)
	addi	a2, a0, %lo(_ZZ4mainEN3$_08__invokeEPv)
	addi	a0, sp, 44
	addi	a3, sp, 48
	li	a1, 0
	call	pthread_create
	lw	a0, 44(sp)
	addi	a1, sp, 100
	call	pthread_join
	lw	a1, 100(sp)
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	call	printf
	addi	a1, sp, 104
	li	a0, 0
	call	clock_gettime
	lw	a0, 112(sp)
	lui	a1, 488
	addi	a1, a1, 1152
	add	a1, a1, a0
	lui	a2, 243652
	addi	a2, a2, 1408
	sw	a1, 112(sp)
	blt	a0, a2, .LBB0_6
# %bb.5:
	lw	a1, 104(sp)
	lw	a2, 108(sp)
	addi	a1, a1, 1
	seqz	a3, a1
	add	a2, a2, a3
	sw	a1, 104(sp)
	sw	a2, 108(sp)
	lui	a1, 804924
	addi	a1, a1, -1408
	add	a0, a0, a1
	sw	a0, 112(sp)
.LBB0_6:
	lui	a0, %hi(_ZL1m)
	addi	s1, a0, %lo(_ZL1m)
	mv	a0, s1
	call	pthread_mutex_lock
	lui	a0, %hi(_ZL1c)
	addi	a0, a0, %lo(_ZL1c)
	addi	a2, sp, 104
	mv	a1, s1
	call	pthread_cond_timedwait
	addi	a0, a0, -110
	seqz	a1, a0
	mv	a0, s0
	call	printf
	mv	a0, s1
	call	pthread_mutex_unlock
	addi	a0, sp, 20
	li	a1, 0
	call	mtx_init
	lui	a0, %hi(_ZL3c11Pv)
	addi	a1, a0, %lo(_ZL3c11Pv)
	addi	a0, sp, 16
	addi	a2, sp, 20
	call	thrd_create
	lw	a0, 16(sp)
	addi	a1, sp, 12
	call	thrd_join
	lw	a1, 12(sp)
	lw	a2, %lo(_ZL5count)(s2)
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	call	printf
	lui	a0, %hi(_ZZ4mainEN3$_18__invokeEPv)
	addi	a2, a0, %lo(_ZZ4mainEN3$_18__invokeEPv)
	addi	a0, sp, 44
	li	a1, 0
	li	a3, 0
	call	pthread_create
	lw	a0, 44(sp)
	call	pthread_detach
	li	a0, 0
	call	pthread_exit
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL4gonePv
	.type	_ZL4gonePv,@function
_ZL4gonePv:                             # @_ZL4gonePv
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	call	strlen
	lui	a1, %hi(_ZL5freed)
	addi	a1, a1, %lo(_ZL5freed)
	amoadd.w.aqrl	zero, a0, (a1)
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	free
.Lfunc_end1:
	.size	_ZL4gonePv, .Lfunc_end1-_ZL4gonePv
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL6playerPv
	.type	_ZL6playerPv,@function
_ZL6playerPv:                           # @_ZL6playerPv
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 24(sp)                      # 4-byte Folded Spill
	sw	s5, 20(sp)                      # 4-byte Folded Spill
	sw	s6, 16(sp)                      # 4-byte Folded Spill
	sw	s7, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	.cfi_offset s7, -36
	lui	a1, %hi(_ZL3key)
	lw	s0, %lo(_ZL3key)(a1)
	mv	s3, a0
	beqz	a0, .LBB2_2
# %bb.1:
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	j	.LBB2_3
.LBB2_2:
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
.LBB2_3:
	seqz	s5, s3
	call	strdup
	mv	a1, a0
	mv	a0, s0
	call	pthread_setspecific
	lui	a0, %tprel_hi(_ZL3own)
	add	a0, a0, tp, %tprel_add(_ZL3own)
	addi	s4, a0, %tprel_lo(_ZL3own)
	lui	a0, %hi(_ZL1m)
	addi	s1, a0, %lo(_ZL1m)
	mv	a0, s1
	call	pthread_mutex_lock
	lui	s7, %hi(_ZL4turn)
	lw	a0, %lo(_ZL4turn)(s7)
	beq	a0, s3, .LBB2_6
# %bb.4:
	lui	a0, %hi(_ZL1c)
	addi	s0, a0, %lo(_ZL1c)
.LBB2_5:                                # =>This Inner Loop Header: Depth=1
	mv	a0, s0
	mv	a1, s1
	call	pthread_cond_wait
	lw	a0, %lo(_ZL4turn)(s7)
	bne	a0, s3, .LBB2_5
.LBB2_6:
	lw	a2, 0(s4)
	addi	a0, a2, 1
	sw	a0, 0(s4)
	lui	a0, %hi(.L.str.7)
	addi	s2, a0, %lo(.L.str.7)
	mv	a0, s2
	mv	a1, s3
	call	printf
	lui	s6, %hi(_ZL5games)
	lw	a0, %lo(_ZL5games)(s6)
	sw	s5, %lo(_ZL4turn)(s7)
	addi	a0, a0, 1
	sw	a0, %lo(_ZL5games)(s6)
	lui	a0, %hi(_ZL1c)
	addi	s0, a0, %lo(_ZL1c)
	mv	a0, s0
	call	pthread_cond_signal
	mv	a0, s1
	call	pthread_mutex_unlock
	mv	a0, s1
	call	pthread_mutex_lock
	lw	a0, %lo(_ZL4turn)(s7)
	beq	a0, s3, .LBB2_9
# %bb.7:
	lui	a0, %hi(_ZL1m)
	addi	s1, a0, %lo(_ZL1m)
	lui	s7, %hi(_ZL4turn)
.LBB2_8:                                # =>This Inner Loop Header: Depth=1
	mv	a0, s0
	mv	a1, s1
	call	pthread_cond_wait
	lw	a0, %lo(_ZL4turn)(s7)
	bne	a0, s3, .LBB2_8
.LBB2_9:
	lw	a2, 0(s4)
	addi	a0, a2, 1
	sw	a0, 0(s4)
	mv	a0, s2
	mv	a1, s3
	call	printf
	lw	a0, %lo(_ZL5games)(s6)
	lui	s2, %hi(_ZL4turn)
	sw	s5, %lo(_ZL4turn)(s2)
	addi	a0, a0, 1
	sw	a0, %lo(_ZL5games)(s6)
	mv	a0, s0
	call	pthread_cond_signal
	lui	a0, %hi(_ZL1m)
	addi	s1, a0, %lo(_ZL1m)
	mv	a0, s1
	call	pthread_mutex_unlock
	mv	a0, s1
	call	pthread_mutex_lock
	lw	a0, %lo(_ZL4turn)(s2)
	beq	a0, s3, .LBB2_12
# %bb.10:
	lui	a0, %hi(_ZL1c)
	addi	s0, a0, %lo(_ZL1c)
.LBB2_11:                               # =>This Inner Loop Header: Depth=1
	mv	a0, s0
	mv	a1, s1
	call	pthread_cond_wait
	lw	a0, %lo(_ZL4turn)(s2)
	bne	a0, s3, .LBB2_11
.LBB2_12:
	lw	a2, 0(s4)
	addi	a0, a2, 1
	sw	a0, 0(s4)
	lui	a0, %hi(.L.str.7)
	addi	a0, a0, %lo(.L.str.7)
	mv	a1, s3
	call	printf
	lui	a0, %hi(_ZL5games)
	lw	a1, %lo(_ZL5games)(a0)
	sw	s5, %lo(_ZL4turn)(s2)
	addi	a1, a1, 1
	sw	a1, %lo(_ZL5games)(a0)
	lui	a0, %hi(_ZL1c)
	addi	a0, a0, %lo(_ZL1c)
	call	pthread_cond_signal
	mv	a0, s1
	call	pthread_mutex_unlock
	beqz	s3, .LBB2_15
# %bb.13:
	fence	rw, rw
	lui	s0, %hi(_ZL4turn)
	lw	a0, %lo(_ZL4turn)(s0)
	li	s1, 5
	fence	r, rw
	beq	a0, s1, .LBB2_16
.LBB2_14:                               # =>This Inner Loop Header: Depth=1
	li	a0, 100
	call	usleep
	fence	rw, rw
	lw	a0, %lo(_ZL4turn)(s0)
	fence	r, rw
	bne	a0, s1, .LBB2_14
	j	.LBB2_16
.LBB2_15:
	lui	a0, %tprel_hi(_ZL3buf)
	add	a0, a0, tp, %tprel_add(_ZL3buf)
	lw	a2, 0(s4)
	addi	a0, a0, %tprel_lo(_ZL3buf)
	lui	a1, %hi(.L.str.8)
	addi	a1, a1, %lo(.L.str.8)
	call	sprintf
.LBB2_16:
	lui	a0, %hi(_ZL3bar)
	addi	a0, a0, %lo(_ZL3bar)
	call	pthread_barrier_wait
	li	a1, -1
	bne	a0, a1, .LBB2_18
# %bb.17:
	lui	a0, %hi(_ZL5count)
	addi	a0, a0, %lo(_ZL5count)
	li	a1, 100
	amoadd.w.aqrl	zero, a1, (a0)
.LBB2_18:
	lw	a0, 0(s4)
	beqz	s3, .LBB2_20
# %bb.19:
	addi	a0, a0, 40
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	lw	s5, 20(sp)                      # 4-byte Folded Reload
	lw	s6, 16(sp)                      # 4-byte Folded Reload
	lw	s7, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB2_20:
	call	pthread_exit
.Lfunc_end2:
	.size	_ZL6playerPv, .Lfunc_end2-_ZL6playerPv
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL5adderPv
	.type	_ZL5adderPv,@function
_ZL5adderPv:                            # @_ZL5adderPv
# %bb.0:
	addi	sp, sp, -48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 24(sp)                      # 4-byte Folded Spill
	sw	s5, 20(sp)                      # 4-byte Folded Spill
	sw	s6, 16(sp)                      # 4-byte Folded Spill
	sw	s7, 12(sp)                      # 4-byte Folded Spill
	li	s1, 0
	lui	a0, 2
	addi	s2, a0, -1481
	lui	a0, 1
	addi	s3, a0, 904
	lui	s4, 16
	addi	s4, s4, -1
	lui	a0, %hi(_ZL3big)
	addi	s5, a0, %lo(_ZL3big)
	lui	a0, %hi(_ZL4spin)
	addi	s0, a0, %lo(_ZL4spin)
	lui	s6, %hi(_ZL5count)
	lui	a0, 5
	addi	s7, a0, -480
.LBB3_1:                                # =>This Inner Loop Header: Depth=1
	slli	a0, s1, 16
	srli	a0, a0, 19
	mul	a0, a0, s2
	srli	a0, a0, 22
	mul	a0, a0, s3
	sub	a0, s1, a0
	and	a0, a0, s4
	slli	a0, a0, 2
	add	a0, a0, s5
	lw	a1, 0(a0)
	addi	a1, a1, 1
	sw	a1, 0(a0)
	mv	a0, s0
	call	pthread_spin_lock
	lw	a0, %lo(_ZL5count)(s6)
	addi	a0, a0, 1
	sw	a0, %lo(_ZL5count)(s6)
	mv	a0, s0
	call	pthread_spin_unlock
	addi	s1, s1, 1
	bne	s1, s7, .LBB3_1
# %bb.2:
	li	a0, 0
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	lw	s5, 20(sp)                      # 4-byte Folded Reload
	lw	s6, 16(sp)                      # 4-byte Folded Reload
	lw	s7, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end3:
	.size	_ZL5adderPv, .Lfunc_end3-_ZL5adderPv
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL5waitsPv
	.type	_ZL5waitsPv,@function
_ZL5waitsPv:                            # @_ZL5waitsPv
.Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception0
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
.Ltmp0:
	lui	a0, %hi(_ZL3sem)
	addi	s0, a0, %lo(_ZL3sem)
	mv	a0, s0
	call	sem_wait
.Ltmp1:
# %bb.1:
	mv	a0, s0
	call	sem_post
.LBB4_2:                                # =>This Inner Loop Header: Depth=1
.Ltmp3:
	li	a0, 1
	call	sleep
.Ltmp4:
	j	.LBB4_2
.LBB4_3:
.Ltmp5:
	j	.LBB4_5
.LBB4_4:
.Ltmp2:
.LBB4_5:
	mv	s0, a0
	lui	a0, %hi(.L.str.10)
	addi	a0, a0, %lo(.L.str.10)
	lui	a1, %hi(.L.str.9)
	addi	a1, a1, %lo(.L.str.9)
	call	printf
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end4:
	.size	_ZL5waitsPv, .Lfunc_end4-_ZL5waitsPv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table4:
.Lexception0:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end0-.Lcst_begin0
.Lcst_begin0:
	.word	.Ltmp0-.Lfunc_begin0            # >> Call Site 1 <<
	.word	.Ltmp1-.Ltmp0                   #   Call between .Ltmp0 and .Ltmp1
	.word	.Ltmp2-.Lfunc_begin0            #     jumps to .Ltmp2
	.byte	0                               #   On action: cleanup
	.word	.Ltmp3-.Lfunc_begin0            # >> Call Site 2 <<
	.word	.Ltmp4-.Ltmp3                   #   Call between .Ltmp3 and .Ltmp4
	.word	.Ltmp5-.Lfunc_begin0            #     jumps to .Ltmp5
	.byte	0                               #   On action: cleanup
	.word	.Ltmp4-.Lfunc_begin0            # >> Call Site 3 <<
	.word	.Lfunc_end4-.Ltmp4              #   Call between .Ltmp4 and .Lfunc_end4
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end0:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZL3c11Pv
	.type	_ZL3c11Pv,@function
_ZL3c11Pv:                              # @_ZL3c11Pv
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	call	mtx_lock
	lui	a0, %hi(_ZL5count)
	li	a1, -1
	sw	a1, %lo(_ZL5count)(a0)
	mv	a0, s0
	call	mtx_unlock
	li	a0, 12
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end5:
	.size	_ZL3c11Pv, .Lfunc_end5-_ZL3c11Pv
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZZ4mainEN3$_08__invokeEPv
	.type	_ZZ4mainEN3$_08__invokeEPv,@function
_ZZ4mainEN3$_08__invokeEPv:             # @"_ZZ4mainEN3$_08__invokeEPv"
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	call	pthread_mutex_unlock
	li	a1, 1
	bne	a0, a1, .LBB6_2
# %bb.1:
	mv	a0, s0
	call	pthread_mutex_trylock
	addi	a0, a0, -16
	seqz	a0, a0
	j	.LBB6_3
.LBB6_2:
	li	a0, 0
.LBB6_3:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end6:
	.size	_ZZ4mainEN3$_08__invokeEPv, .Lfunc_end6-_ZZ4mainEN3$_08__invokeEPv
                                        # -- End function
	.p2align	1                               # -- Begin function _ZZ4mainEN3$_18__invokeEPv
	.type	_ZZ4mainEN3$_18__invokeEPv,@function
_ZZ4mainEN3$_18__invokeEPv:             # @"_ZZ4mainEN3$_18__invokeEPv"
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	li	a0, 1000
	call	usleep
	lui	a0, %hi(.Lstr)
	addi	a0, a0, %lo(.Lstr)
	call	puts
	li	a0, 0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end7:
	.size	_ZZ4mainEN3$_18__invokeEPv, .Lfunc_end7-_ZZ4mainEN3$_18__invokeEPv
	.cfi_endproc
                                        # -- End function
	.type	_ZL3key,@object                 # @_ZL3key
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
_ZL3key:
	.word	0                               # 0x0
	.size	_ZL3key, 4

	.type	_ZL3bar,@object                 # @_ZL3bar
	.local	_ZL3bar
	.comm	_ZL3bar,20,4
	.type	_ZL1m,@object                   # @_ZL1m
	.local	_ZL1m
	.comm	_ZL1m,24,4
	.type	_ZL5games,@object               # @_ZL5games
	.p2align	2, 0x0
_ZL5games:
	.word	0                               # 0x0
	.size	_ZL5games, 4

	.type	_ZL4turn,@object                # @_ZL4turn
	.p2align	2, 0x0
_ZL4turn:
	.word	0                               # 0x0
	.size	_ZL4turn, 4

	.type	_ZL5count,@object               # @_ZL5count
	.p2align	2, 0x0
_ZL5count:
	.word	0                               # 0x0
	.size	_ZL5count, 4

	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%ld %ld %d own %d freed %d\n"
	.size	.L.str, 28

	.type	_ZL3own,@object                 # @_ZL3own
	.section	.tdata,"awT",@progbits
	.p2align	2, 0x0
_ZL3own:
	.word	3                               # 0x3
	.size	_ZL3own, 4

	.type	_ZL5freed,@object               # @_ZL5freed
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
_ZL5freed:
	.word	0                               # 0x0
	.size	_ZL5freed, 4

	.type	_ZL4spin,@object                # @_ZL4spin
	.p2align	2, 0x0
_ZL4spin:
	.word	0                               # 0x0
	.size	_ZL4spin, 4

	.type	.L.str.1,@object                # @.str.1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.asciz	"%d\n"
	.size	.L.str.1, 4

	.type	_ZL3sem,@object                 # @_ZL3sem
	.local	_ZL3sem
	.comm	_ZL3sem,16,4
	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"cancel %d\n"
	.size	.L.str.2, 11

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"%ld\n"
	.size	.L.str.3, 5

	.type	_ZL1c,@object                   # @_ZL1c
	.local	_ZL1c
	.comm	_ZL1c,48,8
	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"%d %d\n"
	.size	.L.str.4, 7

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"one"
	.size	.L.str.5, 4

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"zero"
	.size	.L.str.6, 5

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"turn %ld own %d\n"
	.size	.L.str.7, 17

	.type	_ZL3buf,@object                 # @_ZL3buf
	.section	.tbss,"awT",@nobits
_ZL3buf:
	.zero	100
	.size	_ZL3buf, 100

	.type	.L.str.8,@object                # @.str.8
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.8:
	.asciz	"x%d"
	.size	.L.str.8, 4

	.type	_ZL3big,@object                 # @_ZL3big
	.local	_ZL3big
	.comm	_ZL3big,20000,4
	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"up"
	.size	.L.str.9, 3

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"clean %s\n"
	.size	.L.str.10, 10

	.type	.Lstr,@object                   # @str
.Lstr:
	.asciz	"last"
	.size	.Lstr, 5

	.section	".linker-options","e",@llvm_linker_options
	.hidden	DW.ref.__gxx_personality_v0
	.weak	DW.ref.__gxx_personality_v0
	.section	.data.DW.ref.__gxx_personality_v0,"awG",@progbits,DW.ref.__gxx_personality_v0,comdat
	.p2align	2, 0x0
	.type	DW.ref.__gxx_personality_v0,@object
	.size	DW.ref.__gxx_personality_v0, 4
DW.ref.__gxx_personality_v0:
	.word	__gxx_personality_v0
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

# exit: 0
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_c2p0"
	.file	"forks_in_handlers.cpp"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -528
	.cfi_def_cfa_offset 528
	sw	ra, 524(sp)                     # 4-byte Folded Spill
	sw	s0, 520(sp)                     # 4-byte Folded Spill
	sw	s1, 516(sp)                     # 4-byte Folded Spill
	sw	s2, 512(sp)                     # 4-byte Folded Spill
	sw	s3, 508(sp)                     # 4-byte Folded Spill
	sw	s4, 504(sp)                     # 4-byte Folded Spill
	sw	s5, 500(sp)                     # 4-byte Folded Spill
	sw	s6, 496(sp)                     # 4-byte Folded Spill
	sw	s7, 492(sp)                     # 4-byte Folded Spill
	sw	s8, 488(sp)                     # 4-byte Folded Spill
	sw	s9, 484(sp)                     # 4-byte Folded Spill
	sw	s10, 480(sp)                    # 4-byte Folded Spill
	sw	s11, 476(sp)                    # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	.cfi_offset s7, -36
	.cfi_offset s8, -40
	.cfi_offset s9, -44
	.cfi_offset s10, -48
	.cfi_offset s11, -52
	addi	a0, sp, 340
	li	a2, 136
	li	a1, 0
	call	memset
	lui	a0, %hi(_ZL6splitsi)
	addi	a0, a0, %lo(_ZL6splitsi)
	sw	a0, 336(sp)
	li	a0, 10
	addi	a1, sp, 336
	li	a2, 0
	call	sigaction
	lui	s0, %hi(_ZL5count)
	sw	zero, %lo(_ZL5count)(s0)
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	call	fork
	lui	a1, %hi(_ZL5poker)
	sw	a0, %lo(_ZL5poker)(a1)
	beqz	a0, .LBB0_31
# %bb.1:
	lw	a0, %lo(_ZL5count)(s0)
	beqz	a0, .LBB0_3
# %bb.2:
	li	s7, 0
	li	s3, 0
	li	s2, 0
	li	a0, 0
	li	a2, 0
	li	a1, 0
	li	a4, 0
	li	s10, 0
	li	s9, 0
	li	s11, 0
	lui	s4, 261888
	lui	s8, 262128
	lui	s6, 261888
	lui	s5, 262128
	j	.LBB0_12
.LBB0_3:
	li	s7, 0
	li	s1, 0
	li	s2, 0
	li	s10, 0
	li	s9, 0
	lui	s4, 261888
	lui	s8, 262128
	li	s0, 1
	lui	s3, 262172
	lui	s11, %hi(_ZL5count)
.LBB0_4:                                # =>This Inner Loop Header: Depth=1
	addi	s0, s0, 1
	slli	a0, s9, 5
	sub	s5, a0, s9
	add	s9, s0, s5
	lui	a3, 262272
	mv	a0, s10
	mv	a1, s4
	li	a2, 0
	call	__divdf3
	lui	a3, 261888
	li	a2, 0
	call	__adddf3
	mv	s10, a0
	mv	s4, a1
	sw	s3, 236(sp)
	sw	zero, 232(sp)
	sw	zero, 228(sp)
	sw	zero, 224(sp)
	sw	s7, 240(sp)
	sw	s1, 244(sp)
	sw	s2, 248(sp)
	addi	a0, sp, 256
	addi	a1, sp, 240
	addi	a2, sp, 224
	sw	s8, 252(sp)
	call	__divtf3
	lw	s6, 256(sp)
	lw	s7, 260(sp)
	lw	s8, 264(sp)
	lw	s1, 268(sp)
	addi	a0, sp, 272
	mv	a1, s0
	call	__floatunsitf
	lw	a0, 272(sp)
	lw	a1, 276(sp)
	lw	a2, 280(sp)
	lw	a3, 284(sp)
	sw	a3, 188(sp)
	sw	a2, 184(sp)
	sw	a1, 180(sp)
	sw	a0, 176(sp)
	sw	s1, 204(sp)
	sw	s8, 200(sp)
	sw	s7, 196(sp)
	addi	a0, sp, 208
	addi	a1, sp, 192
	addi	a2, sp, 176
	sw	s6, 192(sp)
	call	__addtf3
	lw	s8, 220(sp)
	lw	s2, 216(sp)
	lw	s1, 212(sp)
	lw	s7, 208(sp)
	lw	a0, %lo(_ZL5count)(s11)
	beqz	a0, .LBB0_4
# %bb.5:
	li	a0, 2
	add	a2, s0, s5
	bgeu	s0, a0, .LBB0_7
# %bb.6:
	li	a1, 0
	li	a4, 0
	mv	a0, s10
	li	s10, 0
	li	s9, 0
	li	s11, 0
	lui	s5, 262128
	mv	s3, s1
	lui	s6, 261888
	j	.LBB0_12
.LBB0_7:
	sw	s7, 12(sp)                      # 4-byte Folded Spill
	sw	a2, 16(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 24(sp)                      # 4-byte Folded Spill
	sw	s10, 28(sp)                     # 4-byte Folded Spill
	addi	s0, s0, 1
	li	a0, 3
	bltu	a0, s0, .LBB0_9
# %bb.8:
	li	s0, 3
.LBB0_9:
	li	s10, 0
	li	s9, 0
	li	s11, 0
	li	a4, 0
	li	s2, 0
	lui	s6, 261888
	lui	s5, 262128
	li	s1, 2
.LBB0_10:                               # =>This Inner Loop Header: Depth=1
	slli	a0, s2, 5
	sub	s3, a0, s2
	add	s2, s1, s3
	lui	a3, 262272
	mv	a0, a4
	mv	a1, s6
	li	a2, 0
	call	__divdf3
	lui	a3, 261888
	li	a2, 0
	call	__adddf3
	mv	s7, a0
	mv	s6, a1
	lui	a0, 262172
	sw	a0, 124(sp)
	sw	zero, 120(sp)
	sw	zero, 116(sp)
	sw	zero, 112(sp)
	sw	s10, 128(sp)
	sw	s9, 132(sp)
	sw	s11, 136(sp)
	addi	a0, sp, 144
	addi	a1, sp, 128
	addi	a2, sp, 112
	sw	s5, 140(sp)
	call	__divtf3
	lw	s5, 144(sp)
	lw	s9, 148(sp)
	lw	s10, 152(sp)
	mv	s11, s0
	lw	s0, 156(sp)
	addi	a0, sp, 160
	mv	a1, s1
	call	__floatunsitf
	lw	a0, 160(sp)
	lw	a1, 164(sp)
	lw	a2, 168(sp)
	lw	a3, 172(sp)
	sw	a3, 76(sp)
	sw	a2, 72(sp)
	sw	a1, 68(sp)
	sw	a0, 64(sp)
	sw	s0, 92(sp)
	mv	s0, s11
	sw	s10, 88(sp)
	sw	s9, 84(sp)
	addi	a0, sp, 96
	addi	a1, sp, 80
	addi	a2, sp, 64
	sw	s5, 80(sp)
	call	__addtf3
	mv	a4, s7
	lw	s5, 108(sp)
	lw	s11, 104(sp)
	lw	s9, 100(sp)
	lw	s10, 96(sp)
	addi	s1, s1, 1
	bne	s0, s1, .LBB0_10
# %bb.11:
	add	a0, s3, s1
	addi	a1, a0, -1
	lw	a0, 28(sp)                      # 4-byte Folded Reload
	lw	s2, 24(sp)                      # 4-byte Folded Reload
	lw	s3, 20(sp)                      # 4-byte Folded Reload
	lw	a2, 16(sp)                      # 4-byte Folded Reload
	lw	s7, 12(sp)                      # 4-byte Folded Reload
.LBB0_12:
	xor	a1, a1, a2
	seqz	s1, a1
	mv	a1, s4
	mv	a2, a4
	mv	a3, s6
	call	__eqdf2
	seqz	s0, a0
	sw	s10, 32(sp)
	sw	s7, 48(sp)
	sw	s9, 36(sp)
	sw	s3, 52(sp)
	sw	s11, 40(sp)
	sw	s2, 56(sp)
	sw	s5, 44(sp)
	addi	a0, sp, 48
	addi	a1, sp, 32
	sw	s8, 60(sp)
	call	__eqtf2
	seqz	a3, a0
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	mv	a1, s1
	mv	a2, s0
	call	printf
	call	_ZL4donev
	lui	s3, %hi(_ZL5count)
	sw	zero, %lo(_ZL5count)(s3)
	lui	s4, %hi(stdout)
	lw	a0, %lo(stdout)(s4)
	call	fflush
	call	fork
	lui	s1, %hi(_ZL5poker)
	sw	a0, %lo(_ZL5poker)(s1)
	beqz	a0, .LBB0_31
# %bb.13:
	call	pause
	mv	s0, a0
	call	__errno_location
	mv	s2, a0
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	mv	a1, s0
	call	printf
	call	_ZL4donev
	sw	zero, %lo(_ZL5count)(s3)
	lw	a0, %lo(stdout)(s4)
	call	fflush
	call	fork
	sw	a0, %lo(_ZL5poker)(s1)
	beqz	a0, .LBB0_31
# %bb.14:
	sw	zero, 332(sp)
	sw	zero, 328(sp)
	sw	zero, 324(sp)
	li	a0, 5
	sw	a0, 320(sp)
	sw	zero, 316(sp)
	sw	zero, 312(sp)
	sw	zero, 308(sp)
	sw	zero, 304(sp)
	addi	a0, sp, 320
	addi	a1, sp, 304
	call	nanosleep
	lw	a1, 0(s2)
	mv	s0, a0
	mv	a0, a1
	call	strerror
	lw	a1, 304(sp)
	lw	a3, 308(sp)
	mv	a2, a0
	xori	a0, a1, 4
	or	a0, a0, a3
	seqz	a3, a0
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	mv	a1, s0
	call	printf
	call	_ZL4donev
	li	a0, 45
	sb	a0, 295(sp)
	addi	a0, sp, 296
	call	pipe
	lui	s3, %hi(_ZL5count)
	sw	zero, %lo(_ZL5count)(s3)
	lui	s4, %hi(stdout)
	lw	a0, %lo(stdout)(s4)
	call	fflush
	call	fork
	lui	s1, %hi(_ZL5poker)
	sw	a0, %lo(_ZL5poker)(s1)
	beqz	a0, .LBB0_31
# %bb.15:
	lw	a0, 296(sp)
	addi	a1, sp, 295
	li	a2, 1
	call	read
	lw	a1, 0(s2)
	mv	s0, a0
	mv	a0, a1
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	mv	a1, s0
	call	printf
	call	_ZL4donev
	sw	zero, %lo(_ZL5count)(s3)
	lw	a0, %lo(stdout)(s4)
	call	fflush
	call	fork
	sw	a0, %lo(_ZL5poker)(s1)
	beqz	a0, .LBB0_31
# %bb.16:
	lw	a0, 300(sp)
	lui	a1, %hi(_ZZL5waitsvE4many)
	addi	s3, a1, %lo(_ZZL5waitsvE4many)
	lui	a1, 24
	addi	s0, a1, 1696
	mv	a1, s3
	mv	a2, s0
	call	write
	mv	s1, a0
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	mv	a1, s1
	call	printf
	call	_ZL4donev
	blez	s1, .LBB0_18
.LBB0_17:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 296(sp)
	mv	a1, s3
	mv	a2, s0
	call	read
	sub	s1, s1, a0
	bgtz	s1, .LBB0_17
.LBB0_18:
	addi	a0, sp, 340
	li	a2, 136
	li	a1, 0
	call	memset
	lui	a0, %hi(_ZL6splitsi)
	addi	a0, a0, %lo(_ZL6splitsi)
	sw	a0, 336(sp)
	lui	a0, 65536
	sw	a0, 468(sp)
	li	a0, 10
	addi	a1, sp, 336
	li	a2, 0
	call	sigaction
	lui	s3, %hi(stdout)
	lw	a0, %lo(stdout)(s3)
	call	fflush
	lui	s0, %hi(_ZL5count)
	sw	zero, %lo(_ZL5count)(s0)
	call	fork
	lui	s1, %hi(_ZL5poker)
	sw	a0, %lo(_ZL5poker)(s1)
	beqz	a0, .LBB0_33
# %bb.19:
	lw	a0, 296(sp)
	addi	a1, sp, 295
	li	a2, 1
	call	read
	lbu	a2, 295(sp)
	lw	a3, %lo(_ZL5count)(s0)
	mv	a1, a0
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	call	printf
	call	_ZL4donev
	sw	zero, %lo(_ZL5count)(s0)
	lw	a0, %lo(stdout)(s3)
	call	fflush
	call	fork
	sw	a0, %lo(_ZL5poker)(s1)
	beqz	a0, .LBB0_34
# %bb.20:
	addi	a1, sp, 288
	li	a2, 0
	call	waitpid
	lui	a1, %hi(_ZL4copy)
	lw	a1, %lo(_ZL4copy)(a1)
	mv	s0, a0
	beqz	a1, .LBB0_22
# %bb.21:
	lw	a0, 0(s2)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.9)
	addi	a0, a0, %lo(.L.str.9)
	mv	a1, s0
	call	printf
	call	_ZL4donev
.LBB0_22:
	lui	s1, %hi(_ZL5poker)
	lw	a0, %lo(_ZL5poker)(s1)
	lui	a1, %hi(_ZL6status)
	lw	a2, %lo(_ZL6status)(a1)
	xor	a0, a0, s0
	seqz	a1, a0
	lui	a0, %hi(.L.str.10)
	addi	a0, a0, %lo(.L.str.10)
	call	printf
	addi	a0, sp, 340
	li	a2, 136
	li	a1, 0
	call	memset
	lui	a0, %hi(_ZL6splitsi)
	addi	a0, a0, %lo(_ZL6splitsi)
	sw	a0, 336(sp)
	li	a0, 10
	addi	a1, sp, 336
	li	a2, 0
	call	sigaction
	addi	a0, sp, 340
	li	a2, 136
	li	a1, 0
	call	memset
	lui	a0, %hi(_ZL6withini)
	addi	s0, a0, %lo(_ZL6withini)
	sw	s0, 336(sp)
	li	a0, 10
	addi	a1, sp, 336
	li	a2, 0
	call	sigaction
	addi	a0, sp, 340
	li	a2, 136
	li	a1, 0
	call	memset
	sw	s0, 336(sp)
	li	a0, 12
	addi	a1, sp, 336
	li	a2, 0
	call	sigaction
	lui	s0, %hi(_ZL7deepest)
	sw	zero, %lo(_ZL7deepest)(s0)
	lui	a0, %hi(_ZL5count)
	sw	zero, %lo(_ZL5count)(a0)
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	call	fork
	sw	a0, %lo(_ZL5poker)(s1)
	beqz	a0, .LBB0_31
# %bb.23:
	lui	s1, %hi(_ZL5depth)
	j	.LBB0_25
.LBB0_24:                               #   in Loop: Header=BB0_25 Depth=1
	call	pause
.LBB0_25:                               # =>This Inner Loop Header: Depth=1
	lw	a0, %lo(_ZL7deepest)(s0)
	beqz	a0, .LBB0_24
# %bb.26:                               #   in Loop: Header=BB0_25 Depth=1
	lw	a0, %lo(_ZL5depth)(s1)
	bnez	a0, .LBB0_24
# %bb.27:
	lui	a0, %hi(_ZL5depth)
	lw	a1, %lo(_ZL5depth)(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
	call	printf
	call	_ZL4donev
	call	_ZL6leavesv
	addi	a0, sp, 340
	li	a2, 136
	li	a1, 0
	call	memset
	lui	a0, %hi(_ZL6splitsi)
	addi	a0, a0, %lo(_ZL6splitsi)
	sw	a0, 336(sp)
	li	a0, 10
	addi	a1, sp, 336
	li	a2, 0
	call	sigaction
	lui	s0, %hi(_ZL5count)
	sw	zero, %lo(_ZL5count)(s0)
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	call	fork
	lui	a1, %hi(_ZL5poker)
	sw	a0, %lo(_ZL5poker)(a1)
	beqz	a0, .LBB0_31
.LBB0_28:                               # =>This Inner Loop Header: Depth=1
	lw	a0, %lo(_ZL5count)(s0)
	beqz	a0, .LBB0_28
# %bb.29:
	lui	s1, %hi(_ZL4copy)
	lw	a0, %lo(_ZL4copy)(s1)
	bnez	a0, .LBB0_35
# %bb.30:
	lui	a0, %hi(.L.str.18)
	addi	a0, a0, %lo(.L.str.18)
	call	printf
	call	_ZL4donev
	addi	a0, sp, 340
	li	a2, 136
	li	a1, 0
	call	memset
	lui	a0, %hi(_ZL6splitsi)
	addi	a0, a0, %lo(_ZL6splitsi)
	sw	a0, 336(sp)
	li	a0, 12
	addi	a1, sp, 336
	li	a2, 0
	call	sigaction
	addi	a0, sp, 336
	call	sigemptyset
	addi	a0, sp, 336
	li	a1, 12
	call	sigaddset
	lui	a0, %hi(_ZL5worksPv)
	addi	a2, a0, %lo(_ZL5worksPv)
	addi	a0, sp, 320
	li	a1, 0
	li	a3, 0
	call	pthread_create
	addi	a1, sp, 336
	li	a0, 0
	li	a2, 0
	call	pthread_sigmask
	lw	a0, 320(sp)
	addi	a1, sp, 304
	call	pthread_join
	lw	a0, 304(sp)
	seqz	a1, a0
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	call	printf
	li	a0, 0
	lw	ra, 524(sp)                     # 4-byte Folded Reload
	lw	s0, 520(sp)                     # 4-byte Folded Reload
	lw	s1, 516(sp)                     # 4-byte Folded Reload
	lw	s2, 512(sp)                     # 4-byte Folded Reload
	lw	s3, 508(sp)                     # 4-byte Folded Reload
	lw	s4, 504(sp)                     # 4-byte Folded Reload
	lw	s5, 500(sp)                     # 4-byte Folded Reload
	lw	s6, 496(sp)                     # 4-byte Folded Reload
	lw	s7, 492(sp)                     # 4-byte Folded Reload
	lw	s8, 488(sp)                     # 4-byte Folded Reload
	lw	s9, 484(sp)                     # 4-byte Folded Reload
	lw	s10, 480(sp)                    # 4-byte Folded Reload
	lw	s11, 476(sp)                    # 4-byte Folded Reload
	addi	sp, sp, 528
	ret
.LBB0_31:
	li	a0, 20
	call	_ZL3napi
	call	getppid
	li	a1, 10
	call	kill
	li	a0, 0
.LBB0_32:
	call	_ZL3napi
	li	a0, 0
	call	_exit
.LBB0_33:
	li	a0, 20
	call	_ZL3napi
	call	getppid
	li	a1, 10
	call	kill
	li	a0, 60
	call	_ZL3napi
	lw	a0, 300(sp)
	lui	a1, %hi(.L.str.7)
	addi	a1, a1, %lo(.L.str.7)
	li	a2, 2
	call	write
	li	a0, 0
	call	_exit
.LBB0_34:
	li	a0, 20
	call	_ZL3napi
	call	getppid
	li	a1, 10
	call	kill
	li	a0, 60
	j	.LBB0_32
.LBB0_35:
	li	a0, 10
	li	a1, 0
	call	_ZL4pokeiii
	call	pause
	lw	a1, 0(s2)
	mv	s0, a0
	mv	a0, a1
	call	strerror
	lw	a3, %lo(_ZL4copy)(s1)
	mv	a2, a0
	lui	a0, %hi(.L.str.16)
	addi	a0, a0, %lo(.L.str.16)
	mv	a1, s0
	call	printf
	lw	a0, %lo(_ZL4copy)(s1)
	li	a1, 2
	bne	a0, a1, .LBB0_37
# %bb.36:
	call	_ZL4donev
.LBB0_37:
	lui	a0, %hi(_ZL5poker)
	lw	a0, %lo(_ZL5poker)(a0)
	call	_ZL5endedi
	lui	a1, %hi(_ZL6status)
	lw	a1, %lo(_ZL6status)(a1)
	mv	a2, a0
	lui	a0, %hi(.L.str.17)
	addi	a0, a0, %lo(.L.str.17)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	li	a0, 9
	call	_exit
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL6leavesv
	.type	_ZL6leavesv,@function
_ZL6leavesv:                            # @_ZL6leavesv
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -288
	.cfi_def_cfa_offset 288
	sw	ra, 284(sp)                     # 4-byte Folded Spill
	sw	s0, 280(sp)                     # 4-byte Folded Spill
	sw	s1, 276(sp)                     # 4-byte Folded Spill
	sw	s2, 272(sp)                     # 4-byte Folded Spill
	sw	s3, 268(sp)                     # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	addi	a0, sp, 132
	li	a2, 136
	li	s0, 0
	li	a1, 0
	call	memset
	lui	a0, %hi(_ZL5leapsi)
	addi	a0, a0, %lo(_ZL5leapsi)
	sw	a0, 128(sp)
	li	a0, 10
	addi	a1, sp, 128
	li	a2, 0
	call	sigaction
	lui	a0, %hi(_ZL7outside)
	addi	a0, a0, %lo(_ZL7outside)
	li	a1, 1
	call	__sigsetjmp
	bnez	a0, .LBB1_4
# %bb.1:
	mv	s1, a0
	lui	s0, %hi(_ZL5count)
	sw	zero, %lo(_ZL5count)(s0)
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	call	fork
	lui	a1, %hi(_ZL5poker)
	sw	a0, %lo(_ZL5poker)(a1)
	beqz	a0, .LBB1_6
# %bb.2:
	mv	a0, s1
.LBB1_3:                                # =>This Inner Loop Header: Depth=1
	lw	a1, %lo(_ZL5count)(s0)
	beqz	a1, .LBB1_3
.LBB1_4:
	mv	s2, a0
	mv	s1, sp
	li	s0, 0
	li	a0, 0
	li	a1, 0
	mv	a2, s1
	call	sigprocmask
	li	s3, 10
	mv	a0, s1
	mv	a1, s3
	call	sigismember
	mv	a2, a0
	lui	a0, %hi(.L.str.13)
	addi	a0, a0, %lo(.L.str.13)
	mv	a1, s2
	call	printf
	call	_ZL4donev
	addi	a0, sp, 132
	li	s1, 136
	li	a1, 0
	mv	a2, s1
	call	memset
	lui	a0, %hi(_ZL5outeri)
	addi	a0, a0, %lo(_ZL5outeri)
	sw	a0, 128(sp)
	addi	a1, sp, 128
	mv	a0, s3
	li	a2, 0
	call	sigaction
	addi	a0, sp, 132
	li	a1, 0
	mv	a2, s1
	call	memset
	lui	a0, %hi(_ZL5inneri)
	addi	a0, a0, %lo(_ZL5inneri)
	sw	a0, 128(sp)
	li	a0, 12
	addi	a1, sp, 128
	li	a2, 0
	call	sigaction
	lui	a0, %hi(_ZL5count)
	sw	zero, %lo(_ZL5count)(a0)
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	call	fork
	lui	s0, %hi(_ZL5poker)
	sw	a0, %lo(_ZL5poker)(s0)
	beqz	a0, .LBB1_6
# %bb.5:
	mv	s1, a0
	call	pause
	sw	s1, %lo(_ZL5poker)(s0)
	lui	a0, %hi(.L.str.14)
	addi	a0, a0, %lo(.L.str.14)
	call	printf
	call	_ZL4donev
	lw	ra, 284(sp)                     # 4-byte Folded Reload
	lw	s0, 280(sp)                     # 4-byte Folded Reload
	lw	s1, 276(sp)                     # 4-byte Folded Reload
	lw	s2, 272(sp)                     # 4-byte Folded Reload
	lw	s3, 268(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 288
	ret
.LBB1_6:
	li	a0, 20
	call	_ZL3napi
	call	getppid
	li	a1, 10
	call	kill
	li	a0, 0
	call	_ZL3napi
	li	a0, 0
	call	_exit
.Lfunc_end1:
	.size	_ZL6leavesv, .Lfunc_end1-_ZL6leavesv
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL6splitsi
	.type	_ZL6splitsi,@function
_ZL6splitsi:                            # @_ZL6splitsi
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	call	__errno_location
	mv	s0, a0
	lw	s2, 0(a0)
	lui	a0, %hi(_ZL5count)
	lw	a1, %lo(_ZL5count)(a0)
	addi	a1, a1, 1
	sw	a1, %lo(_ZL5count)(a0)
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	call	fork
	beqz	a0, .LBB2_5
# %bb.1:
	mv	s1, a0
	li	s3, 4
.LBB2_2:                                # =>This Inner Loop Header: Depth=1
	addi	a1, sp, 8
	mv	a0, s1
	li	a2, 0
	call	waitpid
	bgez	a0, .LBB2_6
# %bb.3:                                #   in Loop: Header=BB2_2 Depth=1
	lw	a0, 0(s0)
	beq	a0, s3, .LBB2_2
# %bb.4:
	neg	a0, a0
	j	.LBB2_9
.LBB2_5:
	lui	a0, %hi(_ZL4copy)
	lw	a1, %lo(_ZL4copy)(a0)
	addi	a1, a1, 1
	sw	a1, %lo(_ZL4copy)(a0)
	j	.LBB2_10
.LBB2_6:
	lw	a0, 8(sp)
	andi	a1, a0, 127
	beqz	a1, .LBB2_8
# %bb.7:
	addi	a0, a1, 1000
	j	.LBB2_9
.LBB2_8:
	slli	a0, a0, 16
	srli	a0, a0, 24
.LBB2_9:
	lui	a1, %hi(_ZL6status)
	sw	a0, %lo(_ZL6status)(a1)
.LBB2_10:
	sw	s2, 0(s0)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end2:
	.size	_ZL6splitsi, .Lfunc_end2-_ZL6splitsi
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL4pokeiii
	.type	_ZL4pokeiii,@function
_ZL4pokeiii:                            # @_ZL4pokeiii
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	lui	a2, %hi(_ZL5count)
	sw	zero, %lo(_ZL5count)(a2)
	lui	a2, %hi(stdout)
	lw	a2, %lo(stdout)(a2)
	mv	s0, a1
	mv	s1, a0
	mv	a0, a2
	call	fflush
	call	fork
	lui	a1, %hi(_ZL5poker)
	sw	a0, %lo(_ZL5poker)(a1)
	beqz	a0, .LBB3_2
# %bb.1:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB3_2:
	li	a0, 20
	call	_ZL3napi
	call	getppid
	mv	a1, s1
	call	kill
	mv	a0, s0
	call	_ZL3napi
	li	a0, 0
	call	_exit
.Lfunc_end3:
	.size	_ZL4pokeiii, .Lfunc_end3-_ZL4pokeiii
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL4donev
	.type	_ZL4donev,@function
_ZL4donev:                              # @_ZL4donev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	lui	s0, %hi(_ZL4copy)
	lw	a0, %lo(_ZL4copy)(s0)
	bnez	a0, .LBB4_9
# %bb.1:
	lui	a0, %hi(_ZL6status)
	lw	s2, %lo(_ZL6status)(a0)
	lui	a0, %hi(_ZL5poker)
	lw	s1, %lo(_ZL5poker)(a0)
	li	s0, 4
.LBB4_2:                                # =>This Inner Loop Header: Depth=1
	addi	a1, sp, 12
	mv	a0, s1
	li	a2, 0
	call	waitpid
	bgez	a0, .LBB4_5
# %bb.3:                                #   in Loop: Header=BB4_2 Depth=1
	call	__errno_location
	lw	a0, 0(a0)
	beq	a0, s0, .LBB4_2
# %bb.4:
	neg	a2, a0
	j	.LBB4_8
.LBB4_5:
	lw	a0, 12(sp)
	andi	a1, a0, 127
	beqz	a1, .LBB4_7
# %bb.6:
	addi	a2, a1, 1000
	j	.LBB4_8
.LBB4_7:
	slli	a0, a0, 16
	srli	a2, a0, 24
.LBB4_8:
	lui	a0, %hi(.L.str.2)
	addi	a0, a0, %lo(.L.str.2)
	mv	a1, s2
	call	printf
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB4_9:
	lui	a0, %hi(.Lstr)
	addi	a0, a0, %lo(.Lstr)
	call	puts
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	lw	a0, %lo(_ZL4copy)(s0)
	addi	a0, a0, 30
	call	_exit
.Lfunc_end4:
	.size	_ZL4donev, .Lfunc_end4-_ZL4donev
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL5endedi
	.type	_ZL5endedi,@function
_ZL5endedi:                             # @_ZL5endedi
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	mv	s0, a0
	li	s1, 4
.LBB5_1:                                # =>This Inner Loop Header: Depth=1
	mv	a1, sp
	mv	a0, s0
	li	a2, 0
	call	waitpid
	bgez	a0, .LBB5_4
# %bb.2:                                #   in Loop: Header=BB5_1 Depth=1
	call	__errno_location
	lw	a0, 0(a0)
	beq	a0, s1, .LBB5_1
# %bb.3:
	neg	a0, a0
	j	.LBB5_7
.LBB5_4:
	lw	a0, 0(sp)
	andi	a1, a0, 127
	beqz	a1, .LBB5_6
# %bb.5:
	addi	a0, a1, 1000
	j	.LBB5_7
.LBB5_6:
	slli	a0, a0, 16
	srli	a0, a0, 24
.LBB5_7:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end5:
	.size	_ZL5endedi, .Lfunc_end5-_ZL5endedi
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL3napi
	.type	_ZL3napi,@function
_ZL3napi:                               # @_ZL3napi
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	sw	zero, 12(sp)
	sw	zero, 8(sp)
	lui	a1, 67109
	addi	a1, a1, -557
	mulhu	a1, a0, a1
	srli	a1, a1, 6
	li	a2, 1000
	mul	a1, a1, a2
	sub	a0, a0, a1
	lui	a1, 244
	addi	a1, a1, 576
	mul	a0, a0, a1
	sw	a0, 16(sp)
	li	s0, 4
.LBB6_1:                                # =>This Inner Loop Header: Depth=1
	addi	a0, sp, 8
	addi	a1, sp, 8
	call	nanosleep
	beqz	a0, .LBB6_3
# %bb.2:                                #   in Loop: Header=BB6_1 Depth=1
	call	__errno_location
	lw	a0, 0(a0)
	beq	a0, s0, .LBB6_1
.LBB6_3:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end6:
	.size	_ZL3napi, .Lfunc_end6-_ZL3napi
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL6withini
	.type	_ZL6withini,@function
_ZL6withini:                            # @_ZL6withini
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
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	lui	a1, %hi(_ZL5depth)
	lw	s2, %lo(_ZL5depth)(a1)
	lw	a2, %lo(_ZL5depth)(a1)
	addi	a2, a2, 1
	li	a3, 10
	sw	a2, %lo(_ZL5depth)(a1)
	bne	a0, a3, .LBB7_7
# %bb.1:
	call	fork
	beqz	a0, .LBB7_20
# %bb.2:
	mv	s4, a0
	lui	s3, %hi(_ZL7deepest)
	lw	a0, %lo(_ZL7deepest)(s3)
	beqz	a0, .LBB7_10
.LBB7_3:
	li	s0, 4
.LBB7_4:                                # =>This Inner Loop Header: Depth=1
	addi	a1, sp, 8
	mv	a0, s4
	li	a2, 0
	call	waitpid
	bgez	a0, .LBB7_8
# %bb.5:                                #   in Loop: Header=BB7_4 Depth=1
	call	__errno_location
	lw	a0, 0(a0)
	beq	a0, s0, .LBB7_4
# %bb.6:
	neg	a3, a0
	j	.LBB7_16
.LBB7_7:
	lui	a0, %hi(_ZL7deepest)
	li	a1, 1
	sw	a1, %lo(_ZL7deepest)(a0)
	call	_ZL6splitsi
	j	.LBB7_19
.LBB7_8:
	lw	a0, 8(sp)
	andi	a1, a0, 127
	beqz	a1, .LBB7_15
# %bb.9:
	addi	a3, a1, 1000
	j	.LBB7_16
.LBB7_10:
	lui	a0, 1221
	addi	s0, a0, -1216
	li	s1, 4
	j	.LBB7_12
.LBB7_11:                               #   in Loop: Header=BB7_12 Depth=1
	lw	a0, %lo(_ZL7deepest)(s3)
	bnez	a0, .LBB7_3
.LBB7_12:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB7_13 Depth 2
	sw	zero, 12(sp)
	sw	zero, 8(sp)
	sw	s0, 16(sp)
.LBB7_13:                               #   Parent Loop BB7_12 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	addi	a0, sp, 8
	addi	a1, sp, 8
	call	nanosleep
	beqz	a0, .LBB7_11
# %bb.14:                               #   in Loop: Header=BB7_13 Depth=2
	call	__errno_location
	lw	a0, 0(a0)
	beq	a0, s1, .LBB7_13
	j	.LBB7_11
.LBB7_15:
	slli	a0, a0, 16
	srli	a3, a0, 24
.LBB7_16:
	lui	a0, %hi(_ZL4copy)
	lw	a0, %lo(_ZL4copy)(a0)
	beqz	a0, .LBB7_18
# %bb.17:
	addi	a3, a3, 10
	seqz	a3, a3
.LBB7_18:
	lui	a0, %hi(_ZL5depth)
	lw	a4, %lo(_ZL5depth)(a0)
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	li	a1, 1
	mv	a2, s2
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
.LBB7_19:
	lui	a0, %hi(_ZL5depth)
	lw	a1, %lo(_ZL5depth)(a0)
	addi	a1, a1, -1
	sw	a1, %lo(_ZL5depth)(a0)
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB7_20:
	call	getppid
	li	a1, 12
	call	kill
	li	a0, 0
	call	_exit
.Lfunc_end7:
	.size	_ZL6withini, .Lfunc_end7-_ZL6withini
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL5leapsi
	.type	_ZL5leapsi,@function
_ZL5leapsi:                             # @_ZL5leapsi
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	call	_ZL6splitsi
	lui	a0, %hi(_ZL4copy)
	lw	a0, %lo(_ZL4copy)(a0)
	bnez	a0, .LBB8_2
# %bb.1:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB8_2:
	lui	a0, %hi(_ZL7outside)
	addi	a0, a0, %lo(_ZL7outside)
	li	a1, 5
	call	siglongjmp
.Lfunc_end8:
	.size	_ZL5leapsi, .Lfunc_end8-_ZL5leapsi
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL5outeri
	.type	_ZL5outeri,@function
_ZL5outeri:                             # @_ZL5outeri
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	li	a0, 77
	sw	a0, 4(sp)
	lui	a0, %hi(_ZL7between)
	addi	a0, a0, %lo(_ZL7between)
	li	a1, 1
	call	__sigsetjmp
	bnez	a0, .LBB9_10
# %bb.1:
	mv	s2, a0
	lui	s0, %hi(_ZL5count)
	sw	zero, %lo(_ZL5count)(s0)
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	call	fork
	lui	a1, %hi(_ZL5poker)
	sw	a0, %lo(_ZL5poker)(a1)
	beqz	a0, .LBB9_11
# %bb.2:
	lw	a1, %lo(_ZL5count)(s0)
	mv	s0, a0
	bnez	a1, .LBB9_6
# %bb.3:
	lui	s0, %hi(_ZL5count)
.LBB9_4:                                # =>This Inner Loop Header: Depth=1
	call	pause
	lw	a0, %lo(_ZL5count)(s0)
	beqz	a0, .LBB9_4
# %bb.5:
	lui	a0, %hi(_ZL5poker)
	lw	s0, %lo(_ZL5poker)(a0)
.LBB9_6:
	addi	s1, sp, 8
	li	s3, 4
.LBB9_7:                                # =>This Inner Loop Header: Depth=1
	li	a2, 0
	mv	a0, s0
	mv	a1, s1
	call	waitpid
	bgez	a0, .LBB9_9
# %bb.8:                                #   in Loop: Header=BB9_7 Depth=1
	call	__errno_location
	lw	a0, 0(a0)
	beq	a0, s3, .LBB9_7
.LBB9_9:
	mv	a0, s2
.LBB9_10:
	lw	a2, 4(sp)
	mv	a1, a0
	lui	a0, %hi(.L.str.15)
	addi	a0, a0, %lo(.L.str.15)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB9_11:
	li	a0, 20
	call	_ZL3napi
	call	getppid
	li	a1, 12
	call	kill
	li	a0, 0
	call	_ZL3napi
	li	a0, 0
	call	_exit
.Lfunc_end9:
	.size	_ZL5outeri, .Lfunc_end9-_ZL5outeri
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL5inneri
	.type	_ZL5inneri,@function
_ZL5inneri:                             # @_ZL5inneri
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	call	_ZL6splitsi
	lui	a0, %hi(_ZL4copy)
	lw	a0, %lo(_ZL4copy)(a0)
	bnez	a0, .LBB10_2
# %bb.1:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB10_2:
	lui	a0, %hi(_ZL7between)
	addi	a0, a0, %lo(_ZL7between)
	li	a1, 6
	call	siglongjmp
.Lfunc_end10:
	.size	_ZL5inneri, .Lfunc_end10-_ZL5inneri
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL5worksPv
	.type	_ZL5worksPv,@function
_ZL5worksPv:                            # @_ZL5worksPv
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	sw	s2, 0(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	lui	a1, %tprel_hi(_ZL3own)
	add	s1, a1, tp, %tprel_add(_ZL3own)
	li	a1, 8
	sw	a1, %tprel_lo(_ZL3own)(s1)
	lui	s0, %hi(_ZL5count)
	sw	zero, %lo(_ZL5count)(s0)
	lui	a1, %hi(stdout)
	lw	a1, %lo(stdout)(a1)
	mv	s2, a0
	mv	a0, a1
	call	fflush
	call	fork
	lui	a1, %hi(_ZL5poker)
	sw	a0, %lo(_ZL5poker)(a1)
	beqz	a0, .LBB11_6
# %bb.1:
	lw	a0, %lo(_ZL5count)(s0)
	addi	a1, s1, %tprel_lo(_ZL3own)
	beqz	a0, .LBB11_3
# %bb.2:
	li	a0, 0
	li	s0, 0
	li	a3, 0
	li	s1, 0
	j	.LBB11_5
.LBB11_3:
	li	a3, 0
	li	s1, 0
	li	s0, 0
	lui	a5, %hi(_ZL5count)
.LBB11_4:                               # =>This Inner Loop Header: Depth=1
	addi	a3, a3, 1
	seqz	a4, a3
	add	s1, s1, a4
	lw	a4, %lo(_ZL5count)(a5)
	add	a0, a0, a3
	sltu	a2, a0, a3
	add	s0, s0, s1
	add	s0, s0, a2
	beqz	a4, .LBB11_4
.LBB11_5:
	lw	a1, 0(a1)
	addi	a2, a3, 1
	seqz	a4, a2
	add	a4, a4, s1
	mul	a5, a2, s1
	mulhu	s1, a2, a3
	add	a5, a5, s1
	mul	a4, a4, a3
	add	a4, a4, a5
	mul	a2, a2, a3
	slli	a3, a4, 31
	srli	a2, a2, 1
	or	a2, a2, a3
	srli	a4, a4, 1
	xor	a4, a4, s0
	xor	a0, a0, a2
	or	a0, a0, a4
	seqz	a2, a0
	lui	a0, %hi(.L.str.20)
	addi	a0, a0, %lo(.L.str.20)
	call	printf
	call	_ZL4donev
	mv	a0, s2
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB11_6:
	li	a0, 20
	call	_ZL3napi
	call	getppid
	li	a1, 12
	call	kill
	li	a0, 0
	call	_ZL3napi
	li	a0, 0
	call	_exit
.Lfunc_end11:
	.size	_ZL5worksPv, .Lfunc_end11-_ZL5worksPv
	.cfi_endproc
                                        # -- End function
	.type	_ZL5count,@object               # @_ZL5count
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
_ZL5count:
	.word	0                               # 0x0
	.size	_ZL5count, 4

	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"spin %d %d %d"
	.size	.L.str, 14

	.type	_ZL4copy,@object                # @_ZL4copy
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
_ZL4copy:
	.word	0                               # 0x0
	.size	_ZL4copy, 4

	.type	_ZL6status,@object              # @_ZL6status
	.p2align	2, 0x0
_ZL6status:
	.word	0                               # 0x0
	.size	_ZL6status, 4

	.type	_ZL5poker,@object               # @_ZL5poker
	.p2align	2, 0x0
_ZL5poker:
	.word	0                               # 0x0
	.size	_ZL5poker, 4

	.type	.L.str.2,@object                # @.str.2
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.2:
	.asciz	", child %d, end %d\n"
	.size	.L.str.2, 20

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"pause %d %s"
	.size	.L.str.3, 12

	.type	.L__const._ZL5waitsv.t,@object  # @__const._ZL5waitsv.t
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	3, 0x0
.L__const._ZL5waitsv.t:
	.quad	5                               # 0x5
	.word	0                               # 0x0
	.zero	4
	.size	.L__const._ZL5waitsv.t, 16

	.type	.L.str.4,@object                # @.str.4
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.4:
	.asciz	"sleep %d %s, left %d"
	.size	.L.str.4, 21

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"read %d %s"
	.size	.L.str.5, 11

	.type	_ZZL5waitsvE4many,@object       # @_ZZL5waitsvE4many
	.local	_ZZL5waitsvE4many
	.comm	_ZZL5waitsvE4many,100000,1
	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"write %d"
	.size	.L.str.6, 9

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"xy"
	.size	.L.str.7, 3

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"restarted read %d %c, count %d"
	.size	.L.str.8, 31

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"restarted wait %d %s"
	.size	.L.str.9, 21

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"restarted wait %d, child %d\n"
	.size	.L.str.10, 29

	.type	_ZL7deepest,@object             # @_ZL7deepest
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
_ZL7deepest:
	.word	0                               # 0x0
	.size	_ZL7deepest, 4

	.type	_ZL5depth,@object               # @_ZL5depth
	.p2align	2, 0x0
_ZL5depth:
	.word	0                               # 0x0
	.size	_ZL5depth, 4

	.type	.L.str.11,@object               # @.str.11
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.11:
	.asciz	"nested %d"
	.size	.L.str.11, 10

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"middle %d %d, waited %d, depth %d\n"
	.size	.L.str.12, 35

	.type	_ZL7outside,@object             # @_ZL7outside
	.local	_ZL7outside
	.comm	_ZL7outside,392,8
	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"leaped %d, masked %d"
	.size	.L.str.13, 21

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"out again"
	.size	.L.str.14, 10

	.type	_ZL7between,@object             # @_ZL7between
	.local	_ZL7between
	.comm	_ZL7between,392,8
	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"between %d %d\n"
	.size	.L.str.15, 15

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"again %d %s, copies %d"
	.size	.L.str.16, 23

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	", grandchild %d, end %d\n"
	.size	.L.str.17, 25

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"first"
	.size	.L.str.18, 6

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"joined %d\n"
	.size	.L.str.19, 11

	.type	_ZL3own,@object                 # @_ZL3own
	.section	.tbss,"awT",@nobits
	.p2align	2, 0x0
_ZL3own:
	.word	0                               # 0x0
	.size	_ZL3own, 4

	.type	.L.str.20,@object               # @.str.20
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.20:
	.asciz	"thread %d %d"
	.size	.L.str.20, 13

	.type	.Lstr,@object                   # @str
.Lstr:
	.asciz	", in the child"
	.size	.Lstr, 15

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _ZL6splitsi
	.addrsig_sym _ZL6withini
	.addrsig_sym _ZL5leapsi
	.addrsig_sym _ZL5outeri
	.addrsig_sym _ZL5inneri
	.addrsig_sym _ZL5worksPv
	.addrsig_sym _ZL5count
	.addrsig_sym _ZL4copy
	.addrsig_sym _ZL6status
	.addrsig_sym _ZZL5waitsvE4many
	.addrsig_sym _ZL7deepest
	.addrsig_sym _ZL5depth
	.addrsig_sym _ZL7outside
	.addrsig_sym _ZL7between

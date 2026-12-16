# exit: 138
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"arrivals.cpp"
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0                          # -- Begin function main
.LCPI0_0:
	.quad	0x3ff0000000000000              # double 1
.LCPI0_1:
	.quad	0x4008000000000000              # double 3
	.text
	.globl	main
	.p2align	1
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -608
	.cfi_def_cfa_offset 608
	sw	ra, 604(sp)                     # 4-byte Folded Spill
	sw	s0, 600(sp)                     # 4-byte Folded Spill
	sw	s1, 596(sp)                     # 4-byte Folded Spill
	sw	s2, 592(sp)                     # 4-byte Folded Spill
	sw	s3, 588(sp)                     # 4-byte Folded Spill
	sw	s4, 584(sp)                     # 4-byte Folded Spill
	sw	s5, 580(sp)                     # 4-byte Folded Spill
	sw	s6, 576(sp)                     # 4-byte Folded Spill
	fsd	fs0, 568(sp)                    # 8-byte Folded Spill
	fsd	fs1, 560(sp)                    # 8-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	.cfi_offset fs0, -40
	.cfi_offset fs1, -48
	addi	a0, sp, 420
	li	a2, 136
	li	a1, 0
	call	memset
	lui	a0, %hi(_ZL4notei)
	addi	a0, a0, %lo(_ZL4notei)
	sw	a0, 416(sp)
	li	a0, 10
	addi	a1, sp, 416
	li	a2, 0
	call	sigaction
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	call	fork
	beqz	a0, .LBB0_44
# %bb.1:
	mv	s0, a0
	lui	a0, %hi(_ZL5count)
	lw	a2, %lo(_ZL5count)(a0)
	lui	a1, %hi(.LCPI0_0)
	bnez	a2, .LBB0_6
# %bb.2:
	fld	fa5, %lo(.LCPI0_0)(a1)
	lui	a1, %hi(.LCPI0_1)
	fld	fa4, %lo(.LCPI0_1)(a1)
	li	a1, 1
	fmv.d	fs0, fa5
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	addi	a1, a1, 1
	slli	a3, a2, 5
	lw	a4, %lo(_ZL5count)(a0)
	sub	s2, a3, a2
	add	a2, a1, s2
	fdiv.d	fa3, fs0, fa4
	fadd.d	fs0, fa3, fa5
	beqz	a4, .LBB0_3
# %bb.4:
	li	a0, 2
	add	s2, s2, a1
	bgeu	a1, a0, .LBB0_7
# %bb.5:
	lui	a0, %hi(.LCPI0_0)
	fld	fs1, %lo(.LCPI0_0)(a0)
	li	s3, 0
	j	.LBB0_12
.LBB0_6:
	fld	fs0, %lo(.LCPI0_0)(a1)
	li	s2, 0
	li	s3, 0
	fmv.d	fs1, fs0
	j	.LBB0_12
.LBB0_7:
	addi	a1, a1, 1
	li	a0, 3
	bltu	a0, a1, .LBB0_9
# %bb.8:
	li	a1, 3
.LBB0_9:
	li	a0, 0
	lui	a2, %hi(.LCPI0_0)
	fld	fa5, %lo(.LCPI0_0)(a2)
	lui	a2, %hi(.LCPI0_1)
	fld	fa4, %lo(.LCPI0_1)(a2)
	addi	a1, a1, -2
	li	a3, 2
	li	a2, -1
	fmv.d	fs1, fa5
.LBB0_10:                               # =>This Inner Loop Header: Depth=1
	slli	a4, a0, 5
	sub	a4, a4, a0
	add	a0, a3, a4
	fdiv.d	fa3, fs1, fa4
	fadd.d	fs1, fa3, fa5
	addi	a3, a3, 1
	addi	a1, a1, -1
	addi	a2, a2, -1
	bnez	a1, .LBB0_10
# %bb.11:
	sub	s3, a4, a2
.LBB0_12:
	lui	a0, %hi(_ZL4last)
	lw	s4, %lo(_ZL4last)(a0)
	li	s1, 4
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	addi	a1, sp, 416
	mv	a0, s0
	li	a2, 0
	call	waitpid
	bgez	a0, .LBB0_16
# %bb.14:                               #   in Loop: Header=BB0_13 Depth=1
	call	__errno_location
	lw	a0, 0(a0)
	beq	a0, s1, .LBB0_13
# %bb.15:
	neg	a4, a0
	j	.LBB0_19
.LBB0_16:
	lw	a0, 416(sp)
	andi	a1, a0, 127
	beqz	a1, .LBB0_18
# %bb.17:
	addi	a4, a1, 1000
	j	.LBB0_19
.LBB0_18:
	slli	a0, a0, 16
	srli	a4, a0, 24
.LBB0_19:
	feq.d	a3, fs0, fs1
	xor	a0, s2, s3
	seqz	a2, a0
	addi	s4, s4, -10
	seqz	a1, s4
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	call	printf
	lui	s3, %hi(_ZL5count)
	sw	zero, %lo(_ZL5count)(s3)
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	call	fork
	beqz	a0, .LBB0_44
# %bb.20:
	mv	s1, a0
	call	pause
	mv	s2, a0
	call	__errno_location
	mv	s6, a0
	lw	a0, 0(a0)
	call	strerror
	lw	s3, %lo(_ZL5count)(s3)
	mv	s4, a0
	li	s0, 4
.LBB0_21:                               # =>This Inner Loop Header: Depth=1
	addi	a1, sp, 416
	mv	a0, s1
	li	a2, 0
	call	waitpid
	bgez	a0, .LBB0_24
# %bb.22:                               #   in Loop: Header=BB0_21 Depth=1
	lw	a0, 0(s6)
	beq	a0, s0, .LBB0_21
# %bb.23:
	neg	a4, a0
	j	.LBB0_27
.LBB0_24:
	lw	a0, 416(sp)
	andi	a1, a0, 127
	beqz	a1, .LBB0_26
# %bb.25:
	addi	a4, a1, 1000
	j	.LBB0_27
.LBB0_26:
	slli	a0, a0, 16
	srli	a4, a0, 24
.LBB0_27:
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	mv	a1, s2
	mv	a2, s4
	mv	a3, s3
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	call	fork
	beqz	a0, .LBB0_44
# %bb.28:
	mv	s1, a0
	sw	zero, 292(sp)
	sw	zero, 288(sp)
	sw	zero, 284(sp)
	li	a0, 5
	sw	a0, 280(sp)
	sw	zero, 164(sp)
	sw	zero, 160(sp)
	sw	zero, 156(sp)
	sw	zero, 152(sp)
	addi	a0, sp, 280
	addi	a1, sp, 152
	call	nanosleep
	lw	a1, 0(s6)
	mv	s2, a0
	mv	a0, a1
	call	strerror
	lw	a1, 152(sp)
	lw	a2, 156(sp)
	mv	s3, a0
	xori	a0, a1, 4
	or	a0, a0, a2
	seqz	s4, a0
	li	s0, 4
.LBB0_29:                               # =>This Inner Loop Header: Depth=1
	addi	a1, sp, 416
	mv	a0, s1
	li	a2, 0
	call	waitpid
	bgez	a0, .LBB0_32
# %bb.30:                               #   in Loop: Header=BB0_29 Depth=1
	lw	a0, 0(s6)
	beq	a0, s0, .LBB0_29
# %bb.31:
	neg	a4, a0
	j	.LBB0_35
.LBB0_32:
	lw	a0, 416(sp)
	andi	a1, a0, 127
	beqz	a1, .LBB0_34
# %bb.33:
	addi	a4, a1, 1000
	j	.LBB0_35
.LBB0_34:
	slli	a0, a0, 16
	srli	a4, a0, 24
.LBB0_35:
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	mv	a1, s2
	mv	a2, s3
	mv	a3, s4
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	call	fork
	beqz	a0, .LBB0_44
# %bb.36:
	mv	s1, a0
	li	a0, 5
	call	sleep
	andi	a0, a0, -2
	addi	a0, a0, -4
	seqz	s2, a0
	li	s0, 4
.LBB0_37:                               # =>This Inner Loop Header: Depth=1
	addi	a1, sp, 416
	mv	a0, s1
	li	a2, 0
	call	waitpid
	bgez	a0, .LBB0_40
# %bb.38:                               #   in Loop: Header=BB0_37 Depth=1
	lw	a0, 0(s6)
	beq	a0, s0, .LBB0_37
# %bb.39:
	neg	a2, a0
	j	.LBB0_43
.LBB0_40:
	lw	a0, 416(sp)
	andi	a1, a0, 127
	beqz	a1, .LBB0_42
# %bb.41:
	addi	a2, a1, 1000
	j	.LBB0_43
.LBB0_42:
	slli	a0, a0, 16
	srli	a2, a0, 24
.LBB0_43:
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	mv	a1, s2
	call	printf
	li	a0, 45
	sb	a0, 8(sp)
	addi	a0, sp, 24
	call	pipe
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	call	fork
	bnez	a0, .LBB0_45
.LBB0_44:
	call	_ZL4pokev
	li	a0, 0
	call	_exit
.LBB0_45:
	mv	s1, a0
	lw	a0, 24(sp)
	addi	a1, sp, 8
	li	a2, 1
	call	read
	lw	a1, 0(s6)
	mv	s2, a0
	mv	a0, a1
	call	strerror
	mv	s3, a0
	li	s0, 4
.LBB0_46:                               # =>This Inner Loop Header: Depth=1
	addi	a1, sp, 416
	mv	a0, s1
	li	a2, 0
	call	waitpid
	bgez	a0, .LBB0_49
# %bb.47:                               #   in Loop: Header=BB0_46 Depth=1
	lw	a0, 0(s6)
	beq	a0, s0, .LBB0_46
# %bb.48:
	neg	a3, a0
	j	.LBB0_52
.LBB0_49:
	lw	a0, 416(sp)
	andi	a1, a0, 127
	beqz	a1, .LBB0_51
# %bb.50:
	addi	a3, a1, 1000
	j	.LBB0_52
.LBB0_51:
	slli	a0, a0, 16
	srli	a3, a0, 24
.LBB0_52:
	lui	a0, %hi(.L.str.7)
	addi	a0, a0, %lo(.L.str.7)
	mv	a1, s2
	mv	a2, s3
	call	printf
	addi	a0, sp, 420
	li	a2, 136
	li	a1, 0
	call	memset
	lui	a0, %hi(_ZL4notei)
	addi	a0, a0, %lo(_ZL4notei)
	sw	a0, 416(sp)
	lui	a0, 65536
	sw	a0, 548(sp)
	li	a0, 10
	addi	a1, sp, 416
	li	a2, 0
	call	sigaction
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	call	fork
	bnez	a0, .LBB0_54
# %bb.53:
	li	a0, 20
	call	_ZL3napi
	call	getppid
	li	a1, 10
	call	kill
	li	a0, 20
	call	_ZL3napi
	lw	a0, 28(sp)
	lui	a1, %hi(.L.str.8)
	addi	a1, a1, %lo(.L.str.8)
	li	a2, 1
	call	write
	li	a0, 3
	call	_exit
.LBB0_54:
	mv	s1, a0
	lui	s0, %hi(_ZL5count)
	sw	zero, %lo(_ZL5count)(s0)
	lw	a0, 24(sp)
	addi	a1, sp, 8
	li	a2, 1
	call	read
	lbu	s3, 8(sp)
	lw	s2, %lo(_ZL5count)(s0)
	mv	s4, a0
	li	s0, 4
.LBB0_55:                               # =>This Inner Loop Header: Depth=1
	addi	a1, sp, 416
	mv	a0, s1
	li	a2, 0
	call	waitpid
	bgez	a0, .LBB0_58
# %bb.56:                               #   in Loop: Header=BB0_55 Depth=1
	lw	a0, 0(s6)
	beq	a0, s0, .LBB0_55
# %bb.57:
	neg	a4, a0
	j	.LBB0_61
.LBB0_58:
	lw	a0, 416(sp)
	andi	a1, a0, 127
	beqz	a1, .LBB0_60
# %bb.59:
	addi	a4, a1, 1000
	j	.LBB0_61
.LBB0_60:
	slli	a0, a0, 16
	srli	a4, a0, 24
.LBB0_61:
	lui	a0, %hi(.L.str.9)
	addi	a0, a0, %lo(.L.str.9)
	mv	a1, s4
	mv	a2, s3
	mv	a3, s2
	call	printf
	addi	a0, sp, 420
	li	a2, 136
	li	a1, 0
	call	memset
	lui	a0, %hi(_ZL4notei)
	addi	a0, a0, %lo(_ZL4notei)
	sw	a0, 416(sp)
	li	a0, 10
	addi	a1, sp, 416
	li	a2, 0
	call	sigaction
	addi	a0, sp, 420
	li	a2, 136
	li	a1, 0
	call	memset
	lui	a0, %hi(_ZL4telliP9siginfo_tPv)
	addi	a0, a0, %lo(_ZL4telliP9siginfo_tPv)
	sw	a0, 416(sp)
	li	s2, 4
	sw	s2, 548(sp)
	li	a0, 17
	addi	a1, sp, 416
	li	a2, 0
	call	sigaction
	lui	s3, %hi(_ZL5count)
	sw	zero, %lo(_ZL5count)(s3)
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	call	fork
	beqz	a0, .LBB0_70
# %bb.62:
	mv	s1, a0
	call	pause
	lui	a0, %hi(_ZL4last)
	lw	a0, %lo(_ZL4last)(a0)
	addi	a0, a0, -17
	lw	a2, %lo(_ZL5count)(s3)
	lui	a1, %hi(_ZL12sender_known)
	lw	a3, %lo(_ZL12sender_known)(a1)
	lui	a1, %hi(_ZL4code)
	lw	a4, %lo(_ZL4code)(a1)
	lui	a1, %hi(_ZL6status)
	lw	a5, %lo(_ZL6status)(a1)
	seqz	a1, a0
	addi	a4, a4, -1
	seqz	a4, a4
	lui	a0, %hi(.L.str.10)
	addi	a0, a0, %lo(.L.str.10)
	call	printf
.LBB0_63:                               # =>This Inner Loop Header: Depth=1
	addi	a1, sp, 280
	mv	a0, s1
	li	a2, 0
	call	waitpid
	bgez	a0, .LBB0_66
# %bb.64:                               #   in Loop: Header=BB0_63 Depth=1
	lw	a0, 0(s6)
	beq	a0, s2, .LBB0_63
# %bb.65:
	neg	a1, a0
	j	.LBB0_69
.LBB0_66:
	lw	a0, 280(sp)
	andi	a1, a0, 127
	beqz	a1, .LBB0_68
# %bb.67:
	addi	a1, a1, 1000
	j	.LBB0_69
.LBB0_68:
	slli	a0, a0, 16
	srli	a1, a0, 24
.LBB0_69:
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	call	fork
	bnez	a0, .LBB0_71
.LBB0_70:
	call	_ZL4slowv
.LBB0_71:
	mv	s1, a0
	li	a1, 15
	call	kill
	lui	s2, %hi(_ZL5count)
	lw	a0, %lo(_ZL5count)(s2)
	li	a1, 1
	blt	a1, a0, .LBB0_74
# %bb.72:
	li	s0, 2
.LBB0_73:                               # =>This Inner Loop Header: Depth=1
	call	pause
	lw	a0, %lo(_ZL5count)(s2)
	blt	a0, s0, .LBB0_73
.LBB0_74:
	lui	a0, %hi(_ZL4code)
	lw	s3, %lo(_ZL4code)(a0)
	lui	a0, %hi(_ZL6status)
	lw	s2, %lo(_ZL6status)(a0)
	li	s0, 4
.LBB0_75:                               # =>This Inner Loop Header: Depth=1
	addi	a1, sp, 280
	mv	a0, s1
	li	a2, 0
	call	waitpid
	bgez	a0, .LBB0_78
# %bb.76:                               #   in Loop: Header=BB0_75 Depth=1
	lw	a0, 0(s6)
	beq	a0, s0, .LBB0_75
# %bb.77:
	neg	a3, a0
	j	.LBB0_81
.LBB0_78:
	lw	a0, 280(sp)
	andi	a1, a0, 127
	beqz	a1, .LBB0_80
# %bb.79:
	addi	a3, a1, 1000
	j	.LBB0_81
.LBB0_80:
	slli	a0, a0, 16
	srli	a3, a0, 24
.LBB0_81:
	addi	s3, s3, -2
	seqz	a1, s3
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	mv	a2, s2
	call	printf
	li	a0, 17
	li	a1, 0
	call	signal
	addi	a0, sp, 416
	call	sigemptyset
	addi	a0, sp, 416
	li	a1, 10
	call	sigaddset
	addi	a1, sp, 416
	addi	a2, sp, 280
	li	a0, 0
	call	sigprocmask
	lui	a0, %hi(_ZL5count)
	sw	zero, %lo(_ZL5count)(a0)
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	call	fork
	beqz	a0, .LBB0_44
# %bb.82:
	mv	s1, a0
	li	s0, 4
.LBB0_83:                               # =>This Inner Loop Header: Depth=1
	addi	a1, sp, 152
	mv	a0, s1
	li	a2, 0
	call	waitpid
	bgez	a0, .LBB0_86
# %bb.84:                               #   in Loop: Header=BB0_83 Depth=1
	lw	a0, 0(s6)
	beq	a0, s0, .LBB0_83
# %bb.85:
	neg	a1, a0
	j	.LBB0_89
.LBB0_86:
	lw	a0, 152(sp)
	andi	a1, a0, 127
	beqz	a1, .LBB0_88
# %bb.87:
	addi	a1, a1, 1000
	j	.LBB0_89
.LBB0_88:
	slli	a0, a0, 16
	srli	a1, a0, 24
.LBB0_89:
	lui	a0, %hi(_ZL5count)
	lw	a2, %lo(_ZL5count)(a0)
	lui	a0, %hi(.L.str.13)
	addi	a0, a0, %lo(.L.str.13)
	call	printf
	sw	zero, 156(sp)
	sw	zero, 152(sp)
	lui	a0, 1221
	addi	a0, a0, -1216
	sw	a0, 160(sp)
	li	s0, 4
.LBB0_90:                               # =>This Inner Loop Header: Depth=1
	addi	a0, sp, 152
	addi	a1, sp, 152
	call	nanosleep
	beqz	a0, .LBB0_92
# %bb.91:                               #   in Loop: Header=BB0_90 Depth=1
	lw	a0, 0(s6)
	beq	a0, s0, .LBB0_90
.LBB0_92:
	addi	a0, sp, 152
	call	sigpending
	addi	a0, sp, 152
	li	a1, 10
	call	sigismember
	mv	a1, a0
	lui	a0, %hi(.L.str.14)
	addi	a0, a0, %lo(.L.str.14)
	call	printf
	addi	a0, sp, 280
	call	sigsuspend
	lw	a1, 0(s6)
	mv	s1, a0
	mv	a0, a1
	call	strerror
	lui	s3, %hi(_ZL5count)
	lw	a3, %lo(_ZL5count)(s3)
	mv	a2, a0
	lui	a0, %hi(.L.str.15)
	addi	a0, a0, %lo(.L.str.15)
	mv	a1, s1
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	call	fork
	beqz	a0, .LBB0_44
# %bb.93:
	mv	s1, a0
	sw	zero, 20(sp)
	sw	zero, 16(sp)
	sw	zero, 12(sp)
	li	a0, 5
	sw	a0, 8(sp)
	addi	a0, sp, 416
	addi	a1, sp, 24
	addi	a2, sp, 8
	call	sigtimedwait
	lw	a1, 36(sp)
	addi	a0, a0, -10
	seqz	s2, a0
	lw	a0, 32(sp)
	xor	a1, a1, s1
	lw	s3, %lo(_ZL5count)(s3)
	seqz	s4, a1
	seqz	s5, a0
	li	s0, 4
.LBB0_94:                               # =>This Inner Loop Header: Depth=1
	addi	a1, sp, 412
	mv	a0, s1
	li	a2, 0
	call	waitpid
	bgez	a0, .LBB0_97
# %bb.95:                               #   in Loop: Header=BB0_94 Depth=1
	lw	a0, 0(s6)
	beq	a0, s0, .LBB0_94
# %bb.96:
	neg	a5, a0
	j	.LBB0_100
.LBB0_97:
	lw	a0, 412(sp)
	andi	a1, a0, 127
	beqz	a1, .LBB0_99
# %bb.98:
	addi	a5, a1, 1000
	j	.LBB0_100
.LBB0_99:
	slli	a0, a0, 16
	srli	a5, a0, 24
.LBB0_100:
	lui	a0, %hi(.L.str.16)
	addi	a0, a0, %lo(.L.str.16)
	mv	a1, s2
	mv	a2, s4
	mv	a3, s5
	mv	a4, s3
	call	printf
	sw	zero, 12(sp)
	sw	zero, 8(sp)
	lui	a0, 244
	addi	a0, a0, 576
	sw	a0, 16(sp)
	addi	a0, sp, 416
	addi	a2, sp, 8
	li	a1, 0
	call	sigtimedwait
	lw	a1, 0(s6)
	mv	s1, a0
	mv	a0, a1
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.17)
	addi	a0, a0, %lo(.L.str.17)
	mv	a1, s1
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	call	fork
	beqz	a0, .LBB0_44
# %bb.101:
	mv	s1, a0
	lui	s0, %hi(_ZL6target)
	addi	a1, s0, %lo(_ZL6target)
	addi	a0, sp, 416
	call	sigwait
	lw	s3, %lo(_ZL6target)(s0)
	mv	s2, a0
	li	s0, 4
.LBB0_102:                              # =>This Inner Loop Header: Depth=1
	addi	a1, sp, 412
	mv	a0, s1
	li	a2, 0
	call	waitpid
	bgez	a0, .LBB0_105
# %bb.103:                              #   in Loop: Header=BB0_102 Depth=1
	lw	a0, 0(s6)
	beq	a0, s0, .LBB0_102
# %bb.104:
	neg	a3, a0
	j	.LBB0_108
.LBB0_105:
	lw	a0, 412(sp)
	andi	a1, a0, 127
	beqz	a1, .LBB0_107
# %bb.106:
	addi	a3, a1, 1000
	j	.LBB0_108
.LBB0_107:
	slli	a0, a0, 16
	srli	a3, a0, 24
.LBB0_108:
	addi	s3, s3, -10
	seqz	a2, s3
	lui	a0, %hi(.L.str.18)
	addi	a0, a0, %lo(.L.str.18)
	mv	a1, s2
	call	printf
	li	a0, 2
	addi	a1, sp, 280
	li	a2, 0
	call	sigprocmask
	call	_ZL6leavesv
	addi	a0, sp, 420
	li	a2, 136
	li	a1, 0
	call	memset
	lui	a0, %hi(_ZL5outeri)
	addi	s0, a0, %lo(_ZL5outeri)
	sw	s0, 416(sp)
	li	a0, 10
	addi	a1, sp, 416
	li	a2, 0
	call	sigaction
	addi	a0, sp, 420
	li	a2, 136
	li	a1, 0
	call	memset
	sw	s0, 416(sp)
	li	a0, 12
	addi	a1, sp, 416
	li	a2, 0
	call	sigaction
	lui	s0, %hi(_ZL5count)
	sw	zero, %lo(_ZL5count)(s0)
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	call	fork
	beqz	a0, .LBB0_44
# %bb.109:
	mv	s5, a0
	lw	a0, %lo(_ZL5count)(s0)
	li	a1, 1
	blt	a1, a0, .LBB0_112
# %bb.110:
	lui	s0, %hi(_ZL5count)
	li	s1, 2
.LBB0_111:                              # =>This Inner Loop Header: Depth=1
	call	pause
	lw	a0, %lo(_ZL5count)(s0)
	blt	a0, s1, .LBB0_111
.LBB0_112:
	sw	zero, 420(sp)
	sw	zero, 416(sp)
	lui	a0, 244
	addi	a0, a0, 576
	sw	a0, 424(sp)
	li	s0, 4
.LBB0_113:                              # =>This Inner Loop Header: Depth=1
	addi	a0, sp, 416
	addi	a1, sp, 416
	call	nanosleep
	beqz	a0, .LBB0_115
# %bb.114:                              #   in Loop: Header=BB0_113 Depth=1
	lw	a0, 0(s6)
	beq	a0, s0, .LBB0_113
.LBB0_115:
	lui	a0, %hi(_ZL5count)
	lw	s2, %lo(_ZL5count)(a0)
	lui	a0, %hi(_ZL4last)
	lw	s4, %lo(_ZL4last)(a0)
	lui	a0, %hi(_ZL6status)
	lw	s3, %lo(_ZL6status)(a0)
	li	s0, 4
.LBB0_116:                              # =>This Inner Loop Header: Depth=1
	addi	a1, sp, 416
	mv	a0, s5
	li	a2, 0
	call	waitpid
	bgez	a0, .LBB0_119
# %bb.117:                              #   in Loop: Header=BB0_116 Depth=1
	lw	a0, 0(s6)
	beq	a0, s0, .LBB0_116
# %bb.118:
	neg	a4, a0
	j	.LBB0_122
.LBB0_119:
	lw	a0, 416(sp)
	andi	a1, a0, 127
	beqz	a1, .LBB0_121
# %bb.120:
	addi	a4, a1, 1000
	j	.LBB0_122
.LBB0_121:
	slli	a0, a0, 16
	srli	a4, a0, 24
.LBB0_122:
	addi	s4, s4, -12
	seqz	a2, s4
	lui	a0, %hi(.L.str.21)
	addi	a0, a0, %lo(.L.str.21)
	mv	a1, s2
	mv	a3, s3
	call	printf
	addi	a0, sp, 420
	li	a2, 136
	li	a1, 0
	call	memset
	lui	a0, %hi(_ZL4notei)
	addi	a0, a0, %lo(_ZL4notei)
	sw	a0, 416(sp)
	li	a0, 12
	addi	a1, sp, 416
	li	a2, 0
	call	sigaction
	lui	s0, %hi(_ZL5count)
	sw	zero, %lo(_ZL5count)(s0)
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	call	fork
	beqz	a0, .LBB0_134
# %bb.123:
	mv	s1, a0
	lw	a0, %lo(_ZL5count)(s0)
	bnez	a0, .LBB0_126
# %bb.124:
	lui	s0, %hi(_ZL5count)
.LBB0_125:                              # =>This Inner Loop Header: Depth=1
	call	pause
	lw	a0, %lo(_ZL5count)(s0)
	beqz	a0, .LBB0_125
.LBB0_126:
	li	a1, 15
	mv	a0, s1
	call	kill
	li	s0, 4
.LBB0_127:                              # =>This Inner Loop Header: Depth=1
	addi	a1, sp, 416
	mv	a0, s1
	li	a2, 0
	call	waitpid
	bgez	a0, .LBB0_130
# %bb.128:                              #   in Loop: Header=BB0_127 Depth=1
	lw	a0, 0(s6)
	beq	a0, s0, .LBB0_127
# %bb.129:
	neg	a1, a0
	j	.LBB0_133
.LBB0_130:
	lw	a0, 416(sp)
	andi	a1, a0, 127
	beqz	a1, .LBB0_132
# %bb.131:
	addi	a1, a1, 1000
	j	.LBB0_133
.LBB0_132:
	slli	a0, a0, 16
	srli	a1, a0, 24
.LBB0_133:
	lui	a0, %hi(.L.str.22)
	addi	a0, a0, %lo(.L.str.22)
	call	printf
	lui	s2, %hi(_ZL5count)
	sw	zero, %lo(_ZL5count)(s2)
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	call	fork
	bnez	a0, .LBB0_135
.LBB0_134:
	call	_ZL4stayv
.LBB0_135:
	mv	s1, a0
	lw	a0, %lo(_ZL5count)(s2)
	bnez	a0, .LBB0_138
# %bb.136:
	lui	s0, %hi(_ZL5count)
.LBB0_137:                              # =>This Inner Loop Header: Depth=1
	call	pause
	lw	a0, %lo(_ZL5count)(s0)
	beqz	a0, .LBB0_137
.LBB0_138:
	li	a1, 9
	mv	a0, s1
	call	kill
	li	s0, 4
.LBB0_139:                              # =>This Inner Loop Header: Depth=1
	addi	a1, sp, 416
	mv	a0, s1
	li	a2, 0
	call	waitpid
	bgez	a0, .LBB0_142
# %bb.140:                              #   in Loop: Header=BB0_139 Depth=1
	lw	a0, 0(s6)
	beq	a0, s0, .LBB0_139
# %bb.141:
	neg	a0, a0
	j	.LBB0_145
.LBB0_142:
	lw	a0, 416(sp)
	andi	a1, a0, 127
	beqz	a1, .LBB0_144
# %bb.143:
	addi	a0, a1, 1000
	j	.LBB0_145
.LBB0_144:
	slli	a0, a0, 16
	srli	a0, a0, 24
.LBB0_145:
	addi	a1, a0, -1000
	lui	a0, %hi(.L.str.23)
	addi	a0, a0, %lo(.L.str.23)
	call	printf
	lui	a0, %hi(_ZL5ready)
	addi	s1, a0, %lo(_ZL5ready)
	mv	a0, s1
	li	a1, 0
	li	a2, 0
	call	sem_init
	call	pthread_self
	lui	a1, %hi(_ZL11main_thread)
	sw	a0, %lo(_ZL11main_thread)(a1)
	addi	a0, sp, 420
	li	a2, 136
	li	a1, 0
	call	memset
	lui	a0, %hi(_ZL4posti)
	addi	a0, a0, %lo(_ZL4posti)
	sw	a0, 416(sp)
	lui	a0, 65536
	sw	a0, 548(sp)
	li	a0, 10
	addi	a1, sp, 416
	li	a2, 0
	call	sigaction
	lui	a0, %hi(_ZL5count)
	sw	zero, %lo(_ZL5count)(a0)
	lui	a0, %hi(_ZL6workerPv)
	addi	a2, a0, %lo(_ZL6workerPv)
	addi	a0, sp, 152
	li	a1, 0
	li	a3, 0
	call	pthread_create
.LBB0_146:                              # =>This Inner Loop Header: Depth=1
	mv	a0, s1
	call	sem_wait
	bnez	a0, .LBB0_146
# %bb.147:
	lui	a0, %hi(_ZL4took)
	lw	a0, %lo(_ZL4took)(a0)
	lui	a1, %hi(_ZL11main_thread)
	lw	a1, %lo(_ZL11main_thread)(a1)
	xor	a0, a0, a1
	seqz	a1, a0
	lui	a0, %hi(.L.str.24)
	addi	a0, a0, %lo(.L.str.24)
	call	printf
	lw	a0, 152(sp)
	li	a1, 10
	call	pthread_kill
	lui	a0, %hi(_ZL5ready)
	addi	s1, a0, %lo(_ZL5ready)
.LBB0_148:                              # =>This Inner Loop Header: Depth=1
	mv	a0, s1
	call	sem_wait
	bnez	a0, .LBB0_148
# %bb.149:
	lui	a0, %hi(_ZL4took)
	lw	a0, %lo(_ZL4took)(a0)
	lw	a1, 152(sp)
	xor	a0, a0, a1
	seqz	a1, a0
	lui	a0, %hi(.L.str.25)
	addi	a0, a0, %lo(.L.str.25)
	call	printf
	lw	a0, 152(sp)
	li	a1, 0
	call	pthread_join
	addi	a0, sp, 416
	call	sigemptyset
	addi	a0, sp, 416
	li	a1, 10
	call	sigaddset
	addi	a1, sp, 416
	li	a0, 0
	li	a2, 0
	call	pthread_sigmask
	lui	a0, %hi(_ZL5guardPv)
	addi	a2, a0, %lo(_ZL5guardPv)
	addi	a0, sp, 152
	addi	a3, sp, 416
	li	a1, 0
	call	pthread_create
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	call	fork
	beqz	a0, .LBB0_44
# %bb.150:
	mv	s1, a0
	lw	a0, 152(sp)
	addi	a1, sp, 24
	call	pthread_join
	lw	s3, 24(sp)
	lui	a0, %hi(_ZL5count)
	lw	s2, %lo(_ZL5count)(a0)
	li	s0, 4
.LBB0_151:                              # =>This Inner Loop Header: Depth=1
	addi	a1, sp, 280
	mv	a0, s1
	li	a2, 0
	call	waitpid
	bgez	a0, .LBB0_154
# %bb.152:                              #   in Loop: Header=BB0_151 Depth=1
	lw	a0, 0(s6)
	beq	a0, s0, .LBB0_151
# %bb.153:
	neg	a3, a0
	j	.LBB0_157
.LBB0_154:
	lw	a0, 280(sp)
	andi	a1, a0, 127
	beqz	a1, .LBB0_156
# %bb.155:
	addi	a3, a1, 1000
	j	.LBB0_157
.LBB0_156:
	slli	a0, a0, 16
	srli	a3, a0, 24
.LBB0_157:
	addi	s3, s3, -10
	seqz	a1, s3
	lui	a0, %hi(.L.str.26)
	addi	a0, a0, %lo(.L.str.26)
	mv	a2, s2
	call	printf
	li	a0, 1
	addi	a1, sp, 416
	li	a2, 0
	call	pthread_sigmask
	addi	a0, sp, 420
	li	a2, 136
	li	a1, 0
	call	memset
	lui	a0, %hi(_ZL4notei)
	addi	a0, a0, %lo(_ZL4notei)
	sw	a0, 416(sp)
	li	a0, 17
	addi	a1, sp, 416
	li	a2, 0
	call	sigaction
	lui	a0, %hi(_ZL5count)
	sw	zero, %lo(_ZL5count)(a0)
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	system
	srai	a1, a0, 8
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	call	printf
	li	a0, 17
	li	a1, 0
	call	signal
	li	a0, 10
	li	a1, 1
	call	signal
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	call	fork
	beqz	a0, .LBB0_44
# %bb.158:
	mv	s1, a0
	li	s0, 4
.LBB0_159:                              # =>This Inner Loop Header: Depth=1
	addi	a1, sp, 416
	mv	a0, s1
	li	a2, 0
	call	waitpid
	bgez	a0, .LBB0_162
# %bb.160:                              #   in Loop: Header=BB0_159 Depth=1
	lw	a0, 0(s6)
	beq	a0, s0, .LBB0_159
# %bb.161:
	neg	a1, a0
	j	.LBB0_165
.LBB0_162:
	lw	a0, 416(sp)
	andi	a1, a0, 127
	beqz	a1, .LBB0_164
# %bb.163:
	addi	a1, a1, 1000
	j	.LBB0_165
.LBB0_164:
	slli	a0, a0, 16
	srli	a1, a0, 24
.LBB0_165:
	lui	a0, %hi(.L.str.2)
	addi	a0, a0, %lo(.L.str.2)
	call	printf
	li	a0, 10
	li	a1, 0
	call	signal
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	call	fork
	call	getppid
	li	a1, 10
	call	kill
	li	a0, 0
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
	addi	sp, sp, -160
	.cfi_def_cfa_offset 160
	sw	ra, 156(sp)                     # 4-byte Folded Spill
	sw	s0, 152(sp)                     # 4-byte Folded Spill
	sw	s1, 148(sp)                     # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	addi	a0, sp, 12
	li	a2, 136
	li	s0, 0
	li	a1, 0
	call	memset
	lui	a0, %hi(_ZL4leapi)
	addi	a0, a0, %lo(_ZL4leapi)
	sw	a0, 8(sp)
	li	a0, 10
	addi	a1, sp, 8
	li	a2, 0
	call	sigaction
	sw	zero, 4(sp)
	lui	a0, %hi(_ZL4back)
	addi	a0, a0, %lo(_ZL4back)
	li	a1, 1
	call	__sigsetjmp
	li	a1, 99
	blt	a1, a0, .LBB1_5
# %bb.1:
	lw	a0, 4(sp)
	li	a1, 59
	blt	a1, a0, .LBB1_5
# %bb.2:
	lw	a0, 4(sp)
	addi	a0, a0, 1
	sw	a0, 4(sp)
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	call	fork
	beqz	a0, .LBB1_8
# %bb.3:
	lw	zero, 4(sp)
.LBB1_4:                                # =>This Inner Loop Header: Depth=1
	call	pause
	j	.LBB1_4
.LBB1_5:
	lw	a1, 4(sp)
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	call	printf
	li	a2, -1
	li	s0, 0
.LBB1_6:                                # =>This Inner Loop Header: Depth=1
	mv	s1, a2
	li	a0, 0
	call	wait
	addi	a1, s1, 1
	mv	a2, a1
	bgtz	a0, .LBB1_6
# %bb.7:
	lui	a0, %hi(.L.str.20)
	addi	a0, a0, %lo(.L.str.20)
	call	printf
	addi	a0, sp, 12
	li	a2, 136
	li	a1, 0
	call	memset
	lui	a0, %hi(_ZL4notei)
	addi	a0, a0, %lo(_ZL4notei)
	sw	a0, 8(sp)
	li	a0, 10
	addi	a1, sp, 8
	li	a2, 0
	call	sigaction
	lw	ra, 156(sp)                     # 4-byte Folded Reload
	lw	s0, 152(sp)                     # 4-byte Folded Reload
	lw	s1, 148(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 160
	ret
.LBB1_8:
	call	_ZL4pokev
	li	a0, 0
	call	_exit
.Lfunc_end1:
	.size	_ZL6leavesv, .Lfunc_end1-_ZL6leavesv
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL4notei
	.type	_ZL4notei,@function
_ZL4notei:                              # @_ZL4notei
# %bb.0:
	lui	a1, %hi(_ZL4last)
	sw	a0, %lo(_ZL4last)(a1)
	lui	a0, %hi(_ZL5count)
	lw	a1, %lo(_ZL5count)(a0)
	addi	a1, a1, 1
	sw	a1, %lo(_ZL5count)(a0)
	ret
.Lfunc_end2:
	.size	_ZL4notei, .Lfunc_end2-_ZL4notei
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL4pokev
	.type	_ZL4pokev,@function
_ZL4pokev:                              # @_ZL4pokev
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
	lui	a0, 4883
	addi	a0, a0, -768
	sw	a0, 16(sp)
	li	s0, 4
.LBB3_1:                                # =>This Inner Loop Header: Depth=1
	addi	a0, sp, 8
	addi	a1, sp, 8
	call	nanosleep
	beqz	a0, .LBB3_3
# %bb.2:                                #   in Loop: Header=BB3_1 Depth=1
	call	__errno_location
	lw	a0, 0(a0)
	beq	a0, s0, .LBB3_1
.LBB3_3:
	call	getppid
	li	a1, 10
	call	kill
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end3:
	.size	_ZL4pokev, .Lfunc_end3-_ZL4pokev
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
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	addi	a0, sp, 8
	addi	a1, sp, 8
	call	nanosleep
	beqz	a0, .LBB4_3
# %bb.2:                                #   in Loop: Header=BB4_1 Depth=1
	call	__errno_location
	lw	a0, 0(a0)
	beq	a0, s0, .LBB4_1
.LBB4_3:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end4:
	.size	_ZL3napi, .Lfunc_end4-_ZL3napi
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL4telliP9siginfo_tPv
	.type	_ZL4telliP9siginfo_tPv,@function
_ZL4telliP9siginfo_tPv:                 # @_ZL4telliP9siginfo_tPv
# %bb.0:
	lui	a2, %hi(_ZL4last)
	sw	a0, %lo(_ZL4last)(a2)
	lui	a0, %hi(_ZL5count)
	lw	a2, %lo(_ZL5count)(a0)
	addi	a2, a2, 1
	sw	a2, %lo(_ZL5count)(a0)
	lw	a0, 12(a1)
	sgtz	a0, a0
	lui	a2, %hi(_ZL12sender_known)
	sw	a0, %lo(_ZL12sender_known)(a2)
	lw	a0, 8(a1)
	lui	a2, %hi(_ZL4code)
	sw	a0, %lo(_ZL4code)(a2)
	lw	a0, 20(a1)
	lui	a1, %hi(_ZL6status)
	sw	a0, %lo(_ZL6status)(a1)
	ret
.Lfunc_end5:
	.size	_ZL4telliP9siginfo_tPv, .Lfunc_end5-_ZL4telliP9siginfo_tPv
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL4slowv
	.type	_ZL4slowv,@function
_ZL4slowv:                              # @_ZL4slowv
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	li	a0, 60
	call	_ZL3napi
	li	a0, 4
	call	_exit
.Lfunc_end6:
	.size	_ZL4slowv, .Lfunc_end6-_ZL4slowv
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL4leapi
	.type	_ZL4leapi,@function
_ZL4leapi:                              # @_ZL4leapi
# %bb.0:
	mv	a1, a0
	lui	a0, %hi(_ZL4back)
	addi	a0, a0, %lo(_ZL4back)
	call	siglongjmp
.Lfunc_end7:
	.size	_ZL4leapi, .Lfunc_end7-_ZL4leapi
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL5outeri
	.type	_ZL5outeri,@function
_ZL5outeri:                             # @_ZL5outeri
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
	lui	a1, %hi(_ZL4last)
	sw	a0, %lo(_ZL4last)(a1)
	lui	a1, %hi(_ZL5count)
	lw	a2, %lo(_ZL5count)(a1)
	addi	a2, a2, 1
	li	a3, 10
	sw	a2, %lo(_ZL5count)(a1)
	bne	a0, a3, .LBB8_10
# %bb.1:
	call	getpid
	li	a1, 12
	call	kill
	call	fork
	beqz	a0, .LBB8_11
# %bb.2:
	mv	s0, a0
	li	s1, 4
.LBB8_3:                                # =>This Inner Loop Header: Depth=1
	mv	a1, sp
	mv	a0, s0
	li	a2, 0
	call	waitpid
	bgez	a0, .LBB8_6
# %bb.4:                                #   in Loop: Header=BB8_3 Depth=1
	call	__errno_location
	lw	a0, 0(a0)
	beq	a0, s1, .LBB8_3
# %bb.5:
	neg	a0, a0
	j	.LBB8_9
.LBB8_6:
	lw	a0, 0(sp)
	andi	a1, a0, 127
	beqz	a1, .LBB8_8
# %bb.7:
	addi	a0, a1, 1000
	j	.LBB8_9
.LBB8_8:
	slli	a0, a0, 16
	srli	a0, a0, 24
.LBB8_9:
	lui	a1, %hi(_ZL6status)
	sw	a0, %lo(_ZL6status)(a1)
.LBB8_10:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB8_11:
	li	a0, 6
	call	_exit
.Lfunc_end8:
	.size	_ZL5outeri, .Lfunc_end8-_ZL5outeri
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL4stayv
	.type	_ZL4stayv,@function
_ZL4stayv:                              # @_ZL4stayv
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -160
	.cfi_def_cfa_offset 160
	sw	ra, 156(sp)                     # 4-byte Folded Spill
	sw	s0, 152(sp)                     # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	addi	a0, sp, 16
	li	a2, 136
	li	a1, 0
	call	memset
	lui	a0, %hi(_ZL4notei)
	addi	a0, a0, %lo(_ZL4notei)
	sw	a0, 12(sp)
	li	a0, 15
	addi	a1, sp, 12
	li	a2, 0
	call	sigaction
	call	getppid
	li	a1, 12
	call	kill
	lui	s0, %hi(_ZL5count)
	lw	a0, %lo(_ZL5count)(s0)
	bnez	a0, .LBB9_2
.LBB9_1:                                # =>This Inner Loop Header: Depth=1
	call	pause
	lw	a0, %lo(_ZL5count)(s0)
	beqz	a0, .LBB9_1
.LBB9_2:
	lw	a0, %lo(_ZL5count)(s0)
	addi	a0, a0, 40
	call	_exit
.Lfunc_end9:
	.size	_ZL4stayv, .Lfunc_end9-_ZL4stayv
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL4posti
	.type	_ZL4posti,@function
_ZL4posti:                              # @_ZL4posti
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	call	pthread_self
	lui	a1, %hi(_ZL4took)
	sw	a0, %lo(_ZL4took)(a1)
	lui	a0, %hi(_ZL4last)
	sw	s0, %lo(_ZL4last)(a0)
	lui	a1, %hi(_ZL5count)
	lw	a0, %lo(_ZL5count)(a1)
	addi	a2, a0, 1
	lui	a0, %hi(_ZL5ready)
	addi	a0, a0, %lo(_ZL5ready)
	sw	a2, %lo(_ZL5count)(a1)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	sem_post
.Lfunc_end10:
	.size	_ZL4posti, .Lfunc_end10-_ZL4posti
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL6workerPv
	.type	_ZL6workerPv,@function
_ZL6workerPv:                           # @_ZL6workerPv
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
	lui	a1, %hi(_ZL11main_thread)
	lw	a2, %lo(_ZL11main_thread)(a1)
	mv	s2, a0
	li	a1, 10
	mv	a0, a2
	call	pthread_kill
	lui	s3, %hi(_ZL5count)
	lw	a0, %lo(_ZL5count)(s3)
	li	a1, 1
	blt	a1, a0, .LBB11_6
# %bb.1:
	lui	a0, 244
	addi	s0, a0, 576
	li	s4, 2
	li	s1, 4
	j	.LBB11_3
.LBB11_2:                               #   in Loop: Header=BB11_3 Depth=1
	lw	a0, %lo(_ZL5count)(s3)
	bge	a0, s4, .LBB11_6
.LBB11_3:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB11_4 Depth 2
	sw	zero, 12(sp)
	sw	zero, 8(sp)
	sw	s0, 16(sp)
.LBB11_4:                               #   Parent Loop BB11_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	addi	a0, sp, 8
	addi	a1, sp, 8
	call	nanosleep
	beqz	a0, .LBB11_2
# %bb.5:                                #   in Loop: Header=BB11_4 Depth=2
	call	__errno_location
	lw	a0, 0(a0)
	beq	a0, s1, .LBB11_4
	j	.LBB11_2
.LBB11_6:
	mv	a0, s2
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end11:
	.size	_ZL6workerPv, .Lfunc_end11-_ZL6workerPv
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL5guardPv
	.type	_ZL5guardPv,@function
_ZL5guardPv:                            # @_ZL5guardPv
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	addi	a1, sp, 8
	call	sigwait
	lw	a0, 8(sp)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end12:
	.size	_ZL5guardPv, .Lfunc_end12-_ZL5guardPv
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
	.asciz	"system %d\n"
	.size	.L.str, 11

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"exit 7"
	.size	.L.str.1, 7

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"ignored end %d\n"
	.size	.L.str.2, 16

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"spin %d %d %d, end %d\n"
	.size	.L.str.3, 23

	.type	_ZL4last,@object                # @_ZL4last
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
_ZL4last:
	.word	0                               # 0x0
	.size	_ZL4last, 4

	.type	.L.str.4,@object                # @.str.4
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.4:
	.asciz	"pause %d %s, count %d, end %d\n"
	.size	.L.str.4, 31

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"sleep %d %s, left %d, end %d\n"
	.size	.L.str.5, 30

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"rest %d, end %d\n"
	.size	.L.str.6, 17

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"read %d %s, end %d\n"
	.size	.L.str.7, 20

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"x"
	.size	.L.str.8, 2

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"restarted read %d %c, count %d, end %d\n"
	.size	.L.str.9, 40

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"child %d %d, known %d, exited %d, status %d"
	.size	.L.str.10, 44

	.type	_ZL12sender_known,@object       # @_ZL12sender_known
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
_ZL12sender_known:
	.word	0                               # 0x0
	.size	_ZL12sender_known, 4

	.type	_ZL4code,@object                # @_ZL4code
	.p2align	2, 0x0
_ZL4code:
	.word	0                               # 0x0
	.size	_ZL4code, 4

	.type	_ZL6status,@object              # @_ZL6status
	.p2align	2, 0x0
_ZL6status:
	.word	0                               # 0x0
	.size	_ZL6status, 4

	.type	.L.str.11,@object               # @.str.11
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.11:
	.asciz	", end %d\n"
	.size	.L.str.11, 10

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"child killed %d, status %d, end %d\n"
	.size	.L.str.12, 36

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"end %d, count %d"
	.size	.L.str.13, 17

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	", pending %d"
	.size	.L.str.14, 13

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	", suspended %d %s, count %d\n"
	.size	.L.str.15, 29

	.type	.L__const._ZL6maskedv.t,@object # @__const._ZL6maskedv.t
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	3, 0x0
.L__const._ZL6maskedv.t:
	.quad	5                               # 0x5
	.word	0                               # 0x0
	.zero	4
	.size	.L__const._ZL6maskedv.t, 16

	.type	.L.str.16,@object               # @.str.16
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.16:
	.asciz	"waited %d %d, user %d, count %d, end %d\n"
	.size	.L.str.16, 41

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"nothing %d %s\n"
	.size	.L.str.17, 15

	.type	_ZL6target,@object              # @_ZL6target
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
_ZL6target:
	.word	0                               # 0x0
	.size	_ZL6target, 4

	.type	.L.str.18,@object               # @.str.18
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.18:
	.asciz	"sigwait %d %d, end %d\n"
	.size	.L.str.18, 23

	.type	_ZL4back,@object                # @_ZL4back
	.local	_ZL4back
	.comm	_ZL4back,392,8
	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"jumps %d"
	.size	.L.str.19, 9

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	", children %d\n"
	.size	.L.str.20, 15

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"nested %d, last %d, status %d, end %d\n"
	.size	.L.str.21, 39

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"child caught it %d\n"
	.size	.L.str.22, 20

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"nobody catches %d\n"
	.size	.L.str.23, 19

	.type	_ZL5ready,@object               # @_ZL5ready
	.local	_ZL5ready
	.comm	_ZL5ready,16,4
	.type	_ZL11main_thread,@object        # @_ZL11main_thread
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
_ZL11main_thread:
	.word	0                               # 0x0
	.size	_ZL11main_thread, 4

	.type	.L.str.24,@object               # @.str.24
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.24:
	.asciz	"in main %d"
	.size	.L.str.24, 11

	.type	_ZL4took,@object                # @_ZL4took
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
_ZL4took:
	.word	0                               # 0x0
	.size	_ZL4took, 4

	.type	.L.str.25,@object               # @.str.25
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.25:
	.asciz	", in the other %d"
	.size	.L.str.25, 18

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	", guard %d, count %d, end %d\n"
	.size	.L.str.26, 30

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _ZL4notei
	.addrsig_sym _ZL4telliP9siginfo_tPv
	.addrsig_sym _ZL4leapi
	.addrsig_sym _ZL5outeri
	.addrsig_sym _ZL4posti
	.addrsig_sym _ZL6workerPv
	.addrsig_sym _ZL5guardPv
	.addrsig_sym _ZL5count
	.addrsig_sym _ZL4last
	.addrsig_sym _ZL12sender_known
	.addrsig_sym _ZL4code
	.addrsig_sym _ZL6status
	.addrsig_sym _ZL6target
	.addrsig_sym _ZL4back
	.addrsig_sym _ZL5ready
	.addrsig_sym _ZL4took

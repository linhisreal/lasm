	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"processes.cpp"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
.Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception0
# %bb.0:
	addi	sp, sp, -176
	.cfi_def_cfa_offset 176
	sw	ra, 172(sp)                     # 4-byte Folded Spill
	sw	s0, 168(sp)                     # 4-byte Folded Spill
	sw	s1, 164(sp)                     # 4-byte Folded Spill
	sw	s2, 160(sp)                     # 4-byte Folded Spill
	sw	s3, 156(sp)                     # 4-byte Folded Spill
	sw	s4, 152(sp)                     # 4-byte Folded Spill
	sw	s5, 148(sp)                     # 4-byte Folded Spill
	sw	s6, 144(sp)                     # 4-byte Folded Spill
	sw	s7, 140(sp)                     # 4-byte Folded Spill
	sw	s8, 136(sp)                     # 4-byte Folded Spill
	sw	s9, 132(sp)                     # 4-byte Folded Spill
	sw	s10, 128(sp)                    # 4-byte Folded Spill
	sw	s11, 124(sp)                    # 4-byte Folded Spill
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
	call	getpid
	lui	a1, %hi(stdout)
	lw	a1, %lo(stdout)(a1)
	sw	a0, 112(sp)
	addi	a0, sp, 112
	sw	a0, 32(sp)
	mv	a0, a1
	call	fflush
	call	fork
	beqz	a0, .LBB0_83
# %bb.1:
	mv	s0, a0
	addi	a1, sp, 116
	li	a2, 0
	call	waitpid
	xor	a0, a0, s0
	seqz	a1, a0
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	call	printf
	lw	a0, 116(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_3
# %bb.2:
	lui	a0, %hi(.L.str.18)
	addi	a0, a0, %lo(.L.str.18)
	j	.LBB0_4
.LBB0_3:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.17)
	addi	a0, a0, %lo(.L.str.17)
.LBB0_4:
	lui	a1, %hi(.L.str.1)
	addi	a1, a1, %lo(.L.str.1)
	call	printf
	lui	s3, %hi(stdout)
	lw	a0, %lo(stdout)(s3)
	call	fflush
	lui	a0, %hi(_ZL6shared)
	lw	a1, %lo(_ZL6shared)(a0)
	lui	a0, %hi(.L.str.2)
	addi	a0, a0, %lo(.L.str.2)
	call	printf
	addi	a0, sp, 116
	call	wait
	mv	s0, a0
	call	__errno_location
	mv	s2, a0
	lw	a0, 0(a0)
	addi	a0, a0, -10
	seqz	a2, a0
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	mv	a1, s0
	call	printf
	addi	a0, sp, 104
	addi	s0, sp, 104
	call	pipe
	addi	a0, sp, 96
	addi	s1, sp, 96
	call	pipe
	lw	a0, %lo(stdout)(s3)
	sw	s0, 32(sp)
	sw	s1, 36(sp)
	call	fflush
	call	fork
	beqz	a0, .LBB0_84
# %bb.5:
	mv	s1, a0
	lw	a0, 104(sp)
	call	close
	lw	a0, 100(sp)
	call	close
	lui	a0, 49
	addi	s0, a0, -704
	mv	a0, s0
	call	_Znwj
	mv	s3, a0
	li	a1, 0
	mv	a2, s0
	call	memset
	li	a0, 0
	li	a1, 0
.LBB0_6:                                # =>This Inner Loop Header: Depth=1
	srli	a2, a1, 8
	add	a2, a2, a0
	add	a3, s3, a1
	sb	a2, 0(a3)
	addi	a1, a1, 1
	addi	a0, a0, 7
	bne	a1, s0, .LBB0_6
# %bb.7:
	lw	a0, 108(sp)
.Ltmp0:
	lui	a1, 49
	addi	a2, a1, -704
	mv	a1, s3
	call	write
	mv	a1, a0
.Ltmp1:
# %bb.8:
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	call	printf
	lw	a0, 108(sp)
.Ltmp2:
	call	close
.Ltmp3:
# %bb.9:
	lw	a0, 96(sp)
.Ltmp5:
	addi	a1, sp, 32
	li	a2, 64
	call	read
	mv	a1, a0
.Ltmp6:
# %bb.10:
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	addi	a2, sp, 32
	call	printf
	lw	a0, 96(sp)
.Ltmp7:
	addi	a1, sp, 32
	li	a2, 64
	call	read
	mv	a1, a0
.Ltmp8:
# %bb.11:
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	call	printf
	lw	a0, 96(sp)
.Ltmp9:
	call	close
.Ltmp10:
# %bb.12:
.Ltmp11:
	addi	a1, sp, 116
	mv	a0, s1
	li	a2, 0
	call	waitpid
.Ltmp12:
# %bb.13:
	lw	a0, 116(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_15
# %bb.14:
	lui	a0, %hi(.L.str.18)
	addi	a0, a0, %lo(.L.str.18)
	j	.LBB0_16
.LBB0_15:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.17)
	addi	a0, a0, %lo(.L.str.17)
.LBB0_16:
	lui	a1, %hi(.L.str.6)
	addi	a1, a1, %lo(.L.str.6)
	call	printf
	lui	s1, %hi(stdout)
	lw	a0, %lo(stdout)(s1)
	call	fflush
	addi	a0, sp, 104
	addi	s4, sp, 104
	call	pipe
	lw	a0, %lo(stdout)(s1)
	sw	s4, 120(sp)
	call	fflush
	call	fork
	beqz	a0, .LBB0_85
# %bb.17:
	mv	s0, a0
	lw	a0, %lo(stdout)(s1)
	sw	s4, 120(sp)
	call	fflush
	call	fork
	beqz	a0, .LBB0_88
# %bb.18:
	mv	s1, a0
	lw	a0, 104(sp)
.Ltmp14:
	call	close
.Ltmp15:
# %bb.19:
	lw	a0, 108(sp)
.Ltmp16:
	call	close
.Ltmp17:
# %bb.20:
.Ltmp18:
	mv	a0, s0
	li	a1, 0
	li	a2, 0
	call	waitpid
.Ltmp19:
# %bb.21:
.Ltmp20:
	mv	a0, s1
	li	a1, 0
	li	a2, 0
	call	waitpid
.Ltmp21:
# %bb.22:
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	call	fork
	beqz	a0, .LBB0_89
# %bb.23:
.Ltmp22:
	addi	a1, sp, 116
	li	a2, 0
	call	waitpid
.Ltmp23:
# %bb.24:
	lw	a0, 116(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_26
# %bb.25:
	lui	a0, %hi(.L.str.18)
	addi	a0, a0, %lo(.L.str.18)
	j	.LBB0_27
.LBB0_26:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.17)
	addi	a0, a0, %lo(.L.str.17)
.LBB0_27:
	lui	a1, %hi(.L.str.7)
	addi	a1, a1, %lo(.L.str.7)
	call	printf
	lui	s0, %hi(stdout)
	lw	a0, %lo(stdout)(s0)
	call	fflush
	lw	a0, %lo(stdout)(s0)
	call	fflush
	call	fork
	beqz	a0, .LBB0_90
# %bb.28:
.Ltmp24:
	addi	a1, sp, 116
	li	a2, 0
	call	waitpid
.Ltmp25:
# %bb.29:
	lw	a0, 116(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_31
# %bb.30:
	lui	a0, %hi(.L.str.18)
	addi	a0, a0, %lo(.L.str.18)
	j	.LBB0_32
.LBB0_31:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.17)
	addi	a0, a0, %lo(.L.str.17)
.LBB0_32:
	lui	a1, %hi(.L.str.8)
	addi	a1, a1, %lo(.L.str.8)
	call	printf
	lui	s0, %hi(stdout)
	lw	a0, %lo(stdout)(s0)
	call	fflush
	lw	a0, %lo(stdout)(s0)
	call	fflush
	call	fork
	mv	s1, a0
.Ltmp26:
	addi	a1, sp, 116
	li	a2, 1
	call	waitpid
	mv	a1, a0
.Ltmp27:
# %bb.33:
	lui	a0, %hi(.L.str)
	addi	s0, a0, %lo(.L.str)
	mv	a0, s0
	call	printf
	mv	a0, s1
	li	a1, 0
	call	kill
	mv	a1, a0
	mv	a0, s0
	call	printf
	li	a1, 9
	mv	a0, s1
	call	kill
	mv	a1, a0
	mv	a0, s0
	call	printf
.Ltmp28:
	addi	a1, sp, 116
	mv	a0, s1
	li	a2, 0
	call	waitpid
.Ltmp29:
# %bb.34:
	lw	a0, 116(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_36
# %bb.35:
	lui	a0, %hi(.L.str.18)
	addi	a0, a0, %lo(.L.str.18)
	j	.LBB0_37
.LBB0_36:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.17)
	addi	a0, a0, %lo(.L.str.17)
.LBB0_37:
	lui	a1, %hi(.L.str.9)
	addi	a1, a1, %lo(.L.str.9)
	call	printf
	lui	s0, %hi(stdout)
	lw	a0, %lo(stdout)(s0)
	call	fflush
	li	a1, 9
	mv	a0, s1
	call	kill
	lw	a2, 0(s2)
	mv	a1, a0
	addi	a2, a2, -3
	seqz	a2, a2
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	call	printf
	addi	a0, sp, 104
	addi	s1, sp, 104
	call	pipe
	lw	a0, %lo(stdout)(s0)
	sw	s1, 120(sp)
	call	fflush
	call	fork
	beqz	a0, .LBB0_91
# %bb.38:
	mv	s0, a0
	lw	a0, 104(sp)
.Ltmp30:
	call	close
.Ltmp31:
# %bb.39:
.Ltmp32:
	addi	a1, sp, 116
	mv	a0, s0
	li	a2, 0
	call	waitpid
.Ltmp33:
# %bb.40:
	lw	a0, 116(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_42
# %bb.41:
	lui	a0, %hi(.L.str.18)
	addi	a0, a0, %lo(.L.str.18)
	j	.LBB0_43
.LBB0_42:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.17)
	addi	a0, a0, %lo(.L.str.17)
.LBB0_43:
	lui	a1, %hi(.L.str.10)
	addi	a1, a1, %lo(.L.str.10)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	li	a0, 13
	li	a1, 1
	call	signal
	lw	a0, 108(sp)
.Ltmp34:
	lui	a1, %hi(.L.str.11)
	addi	a1, a1, %lo(.L.str.11)
	li	a2, 1
	call	write
	mv	a1, a0
.Ltmp35:
# %bb.44:
	lw	a0, 0(s2)
	addi	a0, a0, -32
	seqz	a2, a0
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	call	printf
	lw	a0, 108(sp)
.Ltmp36:
	call	close
.Ltmp37:
# %bb.45:
	li	a1, 1
	slli	a1, a1, 11
	addi	a0, sp, 104
	call	pipe2
	lw	a0, 104(sp)
.Ltmp38:
	addi	a1, sp, 32
	li	a2, 1
	call	read
	mv	a1, a0
.Ltmp39:
# %bb.46:
	lw	a0, 0(s2)
	addi	a0, a0, -11
	seqz	a2, a0
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	call	printf
.Ltmp40:
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	li	a1, 578
	li	a2, 384
	call	open64
.Ltmp41:
# %bb.47:
	sw	a0, 28(sp)
	lui	a0, %hi(.L.str.13)
	addi	a0, a0, %lo(.L.str.13)
	call	strdup
	sw	a0, 24(sp)
	lui	a1, 1
	li	a2, 3
	li	a3, 34
	li	a4, -1
	li	a0, 0
	li	a5, 0
	li	a6, 0
	call	mmap64
	sw	a0, 20(sp)
	li	a1, 101
	sb	a1, 4(a0)
	li	a1, 100
	sb	a1, 5(a0)
	sb	zero, 6(a0)
	li	a1, 112
	sb	a1, 3(a0)
	sb	a1, 2(a0)
	li	a1, 97
	sb	a1, 1(a0)
	li	a1, 109
	sb	a1, 0(a0)
	addi	a0, sp, 24
	sw	a0, 8(sp)
	addi	a1, sp, 20
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	sw	a1, 12(sp)
	addi	a1, sp, 28
	sw	a1, 16(sp)
	call	fflush
	call	fork
	beqz	a0, .LBB0_94
# %bb.48:
.Ltmp43:
	li	a1, 0
	li	a2, 0
	call	waitpid
.Ltmp44:
# %bb.49:
	lw	a0, 28(sp)
.Ltmp45:
	lui	a1, %hi(.L.str.15)
	addi	a1, a1, %lo(.L.str.15)
	li	a2, 6
	call	write
.Ltmp46:
# %bb.50:
	addi	a0, sp, 32
	li	a2, 64
	li	a1, 0
	call	memset
	lw	a0, 28(sp)
.Ltmp47:
	call	close
.Ltmp48:
# %bb.51:
.Ltmp49:
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	li	a1, 0
	call	open64
.Ltmp50:
# %bb.52:
	sw	a0, 28(sp)
.Ltmp51:
	addi	a1, sp, 32
	li	a2, 64
	call	read
.Ltmp52:
# %bb.53:
	lw	a1, 24(sp)
	lw	a2, 20(sp)
	lui	a0, %hi(.L.str.16)
	addi	a0, a0, %lo(.L.str.16)
	addi	a3, sp, 32
	call	printf
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	call	unlink
	li	s4, 0
	li	s5, 0
	li	s2, 0
	sw	zero, 4(sp)
	addi	s6, sp, 4
	lui	s7, %hi(stdout)
	lui	s8, 524288
	addi	s8, s8, -4
	lui	s9, 131072
	addi	s9, s9, -1
	li	s10, 4
	j	.LBB0_56
.LBB0_54:                               #   in Loop: Header=BB0_56 Depth=1
	sw	s1, 0(s5)
.LBB0_55:                               #   in Loop: Header=BB0_56 Depth=1
	lw	a0, 4(sp)
	addi	s5, s5, 4
	addi	a1, a0, 1
	sw	a1, 4(sp)
	bge	a0, s10, .LBB0_72
.LBB0_56:                               # =>This Inner Loop Header: Depth=1
	lw	a0, %lo(stdout)(s7)
	sw	s6, 120(sp)
	call	fflush
	call	fork
	beqz	a0, .LBB0_79
# %bb.57:                               #   in Loop: Header=BB0_56 Depth=1
	mv	s1, a0
	bne	s5, s2, .LBB0_54
# %bb.58:                               #   in Loop: Header=BB0_56 Depth=1
	sub	s5, s5, s4
	beq	s5, s8, .LBB0_81
# %bb.59:                               #   in Loop: Header=BB0_56 Depth=1
	srai	s11, s5, 2
	seqz	a0, s11
	add	a0, a0, s11
	add	a1, a0, s11
	mv	a2, a1
	bgeu	a1, s9, .LBB0_64
# %bb.60:                               #   in Loop: Header=BB0_56 Depth=1
	mv	a3, s9
	bgeu	a1, a0, .LBB0_65
.LBB0_61:                               #   in Loop: Header=BB0_56 Depth=1
	slli	s2, a3, 2
	beqz	a3, .LBB0_66
.LBB0_62:                               #   in Loop: Header=BB0_56 Depth=1
.Ltmp53:
	mv	a0, s2
	call	_Znwj
.Ltmp54:
# %bb.63:                               #   in Loop: Header=BB0_56 Depth=1
	mv	s0, a0
	j	.LBB0_67
.LBB0_64:                               #   in Loop: Header=BB0_56 Depth=1
	mv	a2, s9
	mv	a3, s9
	bltu	a1, a0, .LBB0_61
.LBB0_65:                               #   in Loop: Header=BB0_56 Depth=1
	mv	a3, a2
	slli	s2, a2, 2
	bnez	a2, .LBB0_62
.LBB0_66:                               #   in Loop: Header=BB0_56 Depth=1
	li	s0, 0
.LBB0_67:                               #   in Loop: Header=BB0_56 Depth=1
	slli	s11, s11, 2
	add	s11, s11, s0
	sw	s1, 0(s11)
	blez	s5, .LBB0_69
# %bb.68:                               #   in Loop: Header=BB0_56 Depth=1
	mv	a0, s0
	mv	a1, s4
	mv	a2, s5
	call	memmove
.LBB0_69:                               #   in Loop: Header=BB0_56 Depth=1
	beqz	s4, .LBB0_71
# %bb.70:                               #   in Loop: Header=BB0_56 Depth=1
	mv	a0, s4
	call	_ZdlPv
.LBB0_71:                               #   in Loop: Header=BB0_56 Depth=1
	add	s5, s5, s0
	add	s2, s2, s0
	mv	s4, s0
	j	.LBB0_55
.LBB0_72:
	li	s0, 0
.LBB0_73:                               # =>This Inner Loop Header: Depth=1
.Ltmp56:
	addi	a0, sp, 116
	call	wait
.Ltmp57:
# %bb.74:                               #   in Loop: Header=BB0_73 Depth=1
	blez	a0, .LBB0_76
# %bb.75:                               #   in Loop: Header=BB0_73 Depth=1
	lbu	a0, 117(sp)
	add	s0, s0, a0
	j	.LBB0_73
.LBB0_76:
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	mv	a1, s0
	call	printf
	beqz	s4, .LBB0_78
# %bb.77:
	mv	a0, s4
	call	_ZdlPv
.LBB0_78:
	mv	a0, s3
	call	_ZdlPv
	li	a0, 0
	lw	ra, 172(sp)                     # 4-byte Folded Reload
	lw	s0, 168(sp)                     # 4-byte Folded Reload
	lw	s1, 164(sp)                     # 4-byte Folded Reload
	lw	s2, 160(sp)                     # 4-byte Folded Reload
	lw	s3, 156(sp)                     # 4-byte Folded Reload
	lw	s4, 152(sp)                     # 4-byte Folded Reload
	lw	s5, 148(sp)                     # 4-byte Folded Reload
	lw	s6, 144(sp)                     # 4-byte Folded Reload
	lw	s7, 140(sp)                     # 4-byte Folded Reload
	lw	s8, 136(sp)                     # 4-byte Folded Reload
	lw	s9, 132(sp)                     # 4-byte Folded Reload
	lw	s10, 128(sp)                    # 4-byte Folded Reload
	lw	s11, 124(sp)                    # 4-byte Folded Reload
	addi	sp, sp, 176
	ret
.LBB0_79:
.Ltmp61:
	addi	a0, sp, 120
	call	_ZZ4mainENK3$_9clEv
.Ltmp62:
# %bb.80:
.LBB0_81:
.Ltmp59:
	lui	a0, %hi(.L.str.32)
	addi	a0, a0, %lo(.L.str.32)
	call	_ZSt20__throw_length_errorPKc
.Ltmp60:
# %bb.82:
.LBB0_83:
	addi	a0, sp, 32
	call	_ZZ4mainENK3$_0clEv
.LBB0_84:
	addi	a0, sp, 32
	call	_ZZ4mainENK3$_1clEv
	lw	a0, %lo(stdout)(s3)
	call	fflush
	li	a0, 0
	call	_exit
.LBB0_85:
.Ltmp76:
	addi	a0, sp, 120
	call	_ZZ4mainENK3$_2clEv
.Ltmp77:
# %bb.86:
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
.Ltmp78:
	li	a0, 0
	call	_exit
.Ltmp79:
# %bb.87:
.LBB0_88:
.Ltmp71:
	addi	a0, sp, 120
	call	_ZZ4mainENK3$_3clEv
.Ltmp72:
	j	.LBB0_92
.LBB0_89:
	call	abort
.LBB0_90:
	li	a0, 1
	sw	a0, 16(zero)
	j	.LBB0_92
.LBB0_91:
.Ltmp69:
	addi	a0, sp, 120
	call	_ZZ4mainENK3$_7clEv
.Ltmp70:
.LBB0_92:
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
.Ltmp73:
	li	a0, 0
	call	_exit
.Ltmp74:
# %bb.93:
.LBB0_94:
.Ltmp64:
	addi	a0, sp, 8
	call	_ZZ4mainENK3$_8clEv
.Ltmp65:
# %bb.95:
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
.Ltmp66:
	li	a0, 0
	call	_exit
.Ltmp67:
# %bb.96:
.LBB0_97:
.Ltmp42:
	mv	s2, a0
	j	.LBB0_108
.LBB0_98:
.Ltmp80:
	mv	s2, a0
	j	.LBB0_108
.LBB0_99:
.Ltmp4:
	mv	s2, a0
	j	.LBB0_108
.LBB0_100:
.Ltmp13:
	mv	s2, a0
	j	.LBB0_108
.LBB0_101:
.Ltmp68:
	mv	s2, a0
	j	.LBB0_108
.LBB0_102:
.Ltmp55:
	j	.LBB0_106
.LBB0_103:
.Ltmp75:
	mv	s2, a0
	j	.LBB0_108
.LBB0_104:
.Ltmp58:
	j	.LBB0_106
.LBB0_105:
.Ltmp63:
.LBB0_106:
	mv	s2, a0
	beqz	s4, .LBB0_108
# %bb.107:
	mv	a0, s4
	call	_ZdlPv
.LBB0_108:
	mv	a0, s3
	call	_ZdlPv
	mv	a0, s2
	call	_Unwind_Resume
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table0:
.Lexception0:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end0-.Lcst_begin0
.Lcst_begin0:
	.word	.Lfunc_begin0-.Lfunc_begin0     # >> Call Site 1 <<
	.word	.Ltmp0-.Lfunc_begin0            #   Call between .Lfunc_begin0 and .Ltmp0
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp0-.Lfunc_begin0            # >> Call Site 2 <<
	.word	.Ltmp3-.Ltmp0                   #   Call between .Ltmp0 and .Ltmp3
	.word	.Ltmp4-.Lfunc_begin0            #     jumps to .Ltmp4
	.byte	0                               #   On action: cleanup
	.word	.Ltmp5-.Lfunc_begin0            # >> Call Site 3 <<
	.word	.Ltmp12-.Ltmp5                  #   Call between .Ltmp5 and .Ltmp12
	.word	.Ltmp13-.Lfunc_begin0           #     jumps to .Ltmp13
	.byte	0                               #   On action: cleanup
	.word	.Ltmp14-.Lfunc_begin0           # >> Call Site 4 <<
	.word	.Ltmp39-.Ltmp14                 #   Call between .Ltmp14 and .Ltmp39
	.word	.Ltmp75-.Lfunc_begin0           #     jumps to .Ltmp75
	.byte	0                               #   On action: cleanup
	.word	.Ltmp40-.Lfunc_begin0           # >> Call Site 5 <<
	.word	.Ltmp41-.Ltmp40                 #   Call between .Ltmp40 and .Ltmp41
	.word	.Ltmp42-.Lfunc_begin0           #     jumps to .Ltmp42
	.byte	0                               #   On action: cleanup
	.word	.Ltmp43-.Lfunc_begin0           # >> Call Site 6 <<
	.word	.Ltmp46-.Ltmp43                 #   Call between .Ltmp43 and .Ltmp46
	.word	.Ltmp68-.Lfunc_begin0           #     jumps to .Ltmp68
	.byte	0                               #   On action: cleanup
	.word	.Ltmp46-.Lfunc_begin0           # >> Call Site 7 <<
	.word	.Ltmp47-.Ltmp46                 #   Call between .Ltmp46 and .Ltmp47
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp47-.Lfunc_begin0           # >> Call Site 8 <<
	.word	.Ltmp52-.Ltmp47                 #   Call between .Ltmp47 and .Ltmp52
	.word	.Ltmp68-.Lfunc_begin0           #     jumps to .Ltmp68
	.byte	0                               #   On action: cleanup
	.word	.Ltmp53-.Lfunc_begin0           # >> Call Site 9 <<
	.word	.Ltmp54-.Ltmp53                 #   Call between .Ltmp53 and .Ltmp54
	.word	.Ltmp55-.Lfunc_begin0           #     jumps to .Ltmp55
	.byte	0                               #   On action: cleanup
	.word	.Ltmp54-.Lfunc_begin0           # >> Call Site 10 <<
	.word	.Ltmp56-.Ltmp54                 #   Call between .Ltmp54 and .Ltmp56
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp56-.Lfunc_begin0           # >> Call Site 11 <<
	.word	.Ltmp57-.Ltmp56                 #   Call between .Ltmp56 and .Ltmp57
	.word	.Ltmp58-.Lfunc_begin0           #     jumps to .Ltmp58
	.byte	0                               #   On action: cleanup
	.word	.Ltmp61-.Lfunc_begin0           # >> Call Site 12 <<
	.word	.Ltmp60-.Ltmp61                 #   Call between .Ltmp61 and .Ltmp60
	.word	.Ltmp63-.Lfunc_begin0           #     jumps to .Ltmp63
	.byte	0                               #   On action: cleanup
	.word	.Ltmp60-.Lfunc_begin0           # >> Call Site 13 <<
	.word	.Ltmp76-.Ltmp60                 #   Call between .Ltmp60 and .Ltmp76
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp76-.Lfunc_begin0           # >> Call Site 14 <<
	.word	.Ltmp79-.Ltmp76                 #   Call between .Ltmp76 and .Ltmp79
	.word	.Ltmp80-.Lfunc_begin0           #     jumps to .Ltmp80
	.byte	0                               #   On action: cleanup
	.word	.Ltmp71-.Lfunc_begin0           # >> Call Site 15 <<
	.word	.Ltmp74-.Ltmp71                 #   Call between .Ltmp71 and .Ltmp74
	.word	.Ltmp75-.Lfunc_begin0           #     jumps to .Ltmp75
	.byte	0                               #   On action: cleanup
	.word	.Ltmp64-.Lfunc_begin0           # >> Call Site 16 <<
	.word	.Ltmp67-.Ltmp64                 #   Call between .Ltmp64 and .Ltmp67
	.word	.Ltmp68-.Lfunc_begin0           #     jumps to .Ltmp68
	.byte	0                               #   On action: cleanup
	.word	.Ltmp67-.Lfunc_begin0           # >> Call Site 17 <<
	.word	.Lfunc_end0-.Ltmp67             #   Call between .Ltmp67 and .Lfunc_end0
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end0:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZZ4mainENK3$_0clEv
	.type	_ZZ4mainENK3$_0clEv,@function
_ZZ4mainENK3$_0clEv:                    # @"_ZZ4mainENK3$_0clEv"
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
	lui	a1, %hi(_ZL6shared)
	lw	s0, %lo(_ZL6shared)(a1)
	mv	s1, a0
	addi	s0, s0, 1
	sw	s0, %lo(_ZL6shared)(a1)
	call	getppid
	lw	a1, 0(s1)
	lw	a1, 0(a1)
	bne	a0, a1, .LBB1_2
# %bb.1:
	call	getpid
	lw	a1, 0(s1)
	lw	a1, 0(a1)
	xor	a0, a0, a1
	snez	a2, a0
	j	.LBB1_3
.LBB1_2:
	li	a2, 0
.LBB1_3:
	lui	a0, %hi(.L.str.20)
	addi	a0, a0, %lo(.L.str.20)
	mv	a1, s0
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	li	a0, 3
	call	_exit
.Lfunc_end1:
	.size	_ZZ4mainENK3$_0clEv, .Lfunc_end1-_ZZ4mainENK3$_0clEv
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZZ4mainENK3$_1clEv
	.type	_ZZ4mainENK3$_1clEv,@function
_ZZ4mainENK3$_1clEv:                    # @"_ZZ4mainENK3$_1clEv"
.Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception1
# %bb.0:
	addi	sp, sp, -1136
	.cfi_def_cfa_offset 1136
	sw	ra, 1132(sp)                    # 4-byte Folded Spill
	sw	s0, 1128(sp)                    # 4-byte Folded Spill
	sw	s1, 1124(sp)                    # 4-byte Folded Spill
	sw	s2, 1120(sp)                    # 4-byte Folded Spill
	sw	s3, 1116(sp)                    # 4-byte Folded Spill
	sw	s4, 1112(sp)                    # 4-byte Folded Spill
	sw	s5, 1108(sp)                    # 4-byte Folded Spill
	sw	s6, 1104(sp)                    # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	mv	s5, a0
	lw	a0, 0(a0)
	lw	a0, 4(a0)
	call	close
	lw	a0, 4(s5)
	lw	a0, 0(a0)
	call	close
	lw	a0, 0(s5)
	lw	a0, 0(a0)
	addi	a1, sp, 104
	li	a2, 1000
	call	read
	li	s1, 0
	li	s0, 0
	blez	a0, .LBB2_12
# %bb.1:
	addi	s2, sp, 104
.LBB2_2:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_3 Depth 2
	add	a1, s2, a0
	addi	a2, sp, 104
.LBB2_3:                                #   Parent Loop BB2_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lbu	a3, 0(a2)
	slli	a4, s1, 5
	sub	a4, a4, s1
	addi	a2, a2, 1
	add	s1, a4, a3
	bne	a2, a1, .LBB2_3
# %bb.4:                                #   in Loop: Header=BB2_2 Depth=1
	lw	a1, 0(s5)
	lw	a3, 0(a1)
	add	s0, s0, a0
	addi	a1, sp, 104
	li	a2, 1000
	mv	a0, a3
	call	read
	bgtz	a0, .LBB2_2
# %bb.5:
	li	a0, 10
	li	a1, 1
	bltu	s0, a0, .LBB2_13
# %bb.6:
	li	a1, 4
	li	a0, 99
	li	a7, 999
	li	a6, 625
	lui	a2, 858993
	addi	a4, a2, 1881
	lui	a2, 24
	addi	a5, a2, 1695
	mv	a2, s0
.LBB2_7:                                # =>This Inner Loop Header: Depth=1
	bgeu	a0, a2, .LBB2_65
# %bb.8:                                #   in Loop: Header=BB2_7 Depth=1
	mv	a3, a2
	bgeu	a7, a2, .LBB2_66
# %bb.9:                                #   in Loop: Header=BB2_7 Depth=1
	srli	a2, a3, 4
	bltu	a2, a6, .LBB2_13
# %bb.10:                               #   in Loop: Header=BB2_7 Depth=1
	mulhu	a2, a3, a4
	srli	a2, a2, 13
	addi	a1, a1, 4
	bltu	a5, a3, .LBB2_7
# %bb.11:
	addi	a1, a1, -3
	j	.LBB2_13
.LBB2_12:
	li	a1, 1
.LBB2_13:
	addi	s2, sp, 40
	sw	s2, 32(sp)
.Ltmp81:
	addi	a0, sp, 32
	li	a2, 0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEjc
.Ltmp82:
# %bb.14:
	lw	a6, 32(sp)
	li	a7, 100
	bltu	s0, a7, .LBB2_19
# %bb.15:
	lw	a0, 36(sp)
	add	a0, a0, a6
	addi	a2, a0, -1
	lui	a0, 335544
	addi	a3, a0, 1311
	lui	a0, %hi(.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits)
	addi	a5, a0, %lo(.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits)
	li	t0, 624
.LBB2_16:                               # =>This Inner Loop Header: Depth=1
	mulhu	a4, s0, a3
	srli	a4, a4, 5
	mul	a1, a4, a7
	sub	a1, s0, a1
	slli	a1, a1, 1
	add	a1, a1, a5
	lbu	a0, 1(a1)
	sb	a0, 0(a2)
	lbu	a0, 0(a1)
	sb	a0, -1(a2)
	srli	a0, s0, 4
	addi	a2, a2, -2
	mv	s0, a4
	bltu	t0, a0, .LBB2_16
# %bb.17:
	li	a0, 10
	bltu	a4, a0, .LBB2_20
.LBB2_18:
	slli	a4, a4, 1
	lui	a0, %hi(.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits)
	addi	a0, a0, %lo(.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits)
	add	a0, a0, a4
	lbu	a1, 1(a0)
	sb	a1, 1(a6)
	lbu	a0, 0(a0)
	j	.LBB2_21
.LBB2_19:
	mv	a4, s0
	li	a0, 10
	bgeu	s0, a0, .LBB2_18
.LBB2_20:
	ori	a0, a4, 48
.LBB2_21:
	sb	a0, 0(a6)
	lw	a0, 36(sp)
	srli	a0, a0, 3
	lui	a1, 32768
	addi	a1, a1, -1
	beq	a0, a1, .LBB2_67
# %bb.22:
.Ltmp84:
	lui	a0, %hi(.L.str.21)
	addi	a1, a0, %lo(.L.str.21)
	addi	a0, sp, 32
	li	a2, 8
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcj
.Ltmp85:
# %bb.23:
	addi	s3, sp, 64
	sw	s3, 56(sp)
	lw	a1, 0(a0)
	addi	s0, a0, 8
	beq	a1, s0, .LBB2_25
# %bb.24:
	lw	a2, 8(a0)
	sw	a2, 64(sp)
	lw	s4, 4(a0)
	sw	a1, 56(sp)
	j	.LBB2_26
.LBB2_25:
	lw	s4, 4(a0)
	addi	a2, s4, 1
	mv	s6, a0
	mv	a0, s3
	call	memcpy
	mv	a0, s6
.LBB2_26:
	sw	s4, 60(sp)
	sw	s0, 0(a0)
	sw	zero, 4(a0)
	sb	zero, 8(a0)
	li	a0, 10
	li	a1, 1
	bltu	s1, a0, .LBB2_35
# %bb.27:
	li	a1, 4
	li	a0, 99
	li	a2, 999
	li	a6, 625
	lui	a3, 858993
	addi	a4, a3, 1881
	lui	a3, 24
	addi	a5, a3, 1695
	mv	a3, s1
.LBB2_28:                               # =>This Inner Loop Header: Depth=1
	bgeu	a0, a3, .LBB2_33
# %bb.29:                               #   in Loop: Header=BB2_28 Depth=1
	mv	s0, a3
	bgeu	a2, a3, .LBB2_34
# %bb.30:                               #   in Loop: Header=BB2_28 Depth=1
	srli	a3, s0, 4
	bltu	a3, a6, .LBB2_35
# %bb.31:                               #   in Loop: Header=BB2_28 Depth=1
	mulhu	a3, s0, a4
	srli	a3, a3, 13
	addi	a1, a1, 4
	bltu	a5, s0, .LBB2_28
# %bb.32:
	addi	a1, a1, -3
	j	.LBB2_35
.LBB2_33:
	addi	a1, a1, -2
	j	.LBB2_35
.LBB2_34:
	addi	a1, a1, -1
.LBB2_35:
	addi	s4, sp, 16
	sw	s4, 8(sp)
.Ltmp86:
	addi	a0, sp, 8
	li	a2, 0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEjc
.Ltmp87:
# %bb.36:
	lw	a6, 8(sp)
	li	a7, 100
	bltu	s1, a7, .LBB2_41
# %bb.37:
	lw	a2, 12(sp)
	add	a2, a2, a6
	addi	a2, a2, -1
	lui	a3, 335544
	addi	a3, a3, 1311
	lui	a4, %hi(.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits)
	addi	a5, a4, %lo(.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits)
	li	s0, 624
.LBB2_38:                               # =>This Inner Loop Header: Depth=1
	mulhu	a4, s1, a3
	srli	a4, a4, 5
	mul	a0, a4, a7
	sub	a0, s1, a0
	slli	a0, a0, 1
	add	a0, a0, a5
	lbu	a1, 1(a0)
	sb	a1, 0(a2)
	lbu	a0, 0(a0)
	sb	a0, -1(a2)
	srli	a0, s1, 4
	addi	a2, a2, -2
	mv	s1, a4
	bltu	s0, a0, .LBB2_38
# %bb.39:
	li	a0, 10
	bltu	a4, a0, .LBB2_42
.LBB2_40:
	slli	a4, a4, 1
	lui	a0, %hi(.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits)
	addi	a0, a0, %lo(.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits)
	add	a0, a0, a4
	lbu	a1, 1(a0)
	sb	a1, 1(a6)
	lbu	a1, 0(a0)
	j	.LBB2_43
.LBB2_41:
	mv	a4, s1
	li	a0, 10
	bgeu	s1, a0, .LBB2_40
.LBB2_42:
	ori	a1, a4, 48
.LBB2_43:
	sb	a1, 0(a6)
	lw	a4, 60(sp)
	lw	a2, 12(sp)
	lw	a3, 56(sp)
	add	a0, a2, a4
	bne	a3, s3, .LBB2_45
# %bb.44:
	li	a1, 15
	bltu	a1, a0, .LBB2_46
	j	.LBB2_50
.LBB2_45:
	lw	a1, 64(sp)
	bgeu	a1, a0, .LBB2_50
.LBB2_46:
	lw	a1, 8(sp)
	bne	a1, s4, .LBB2_49
# %bb.47:
	li	a1, 15
	bltu	a1, a0, .LBB2_50
.LBB2_48:
.Ltmp89:
	addi	a0, sp, 8
	li	a1, 0
	li	a2, 0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
.Ltmp90:
	j	.LBB2_52
.LBB2_49:
	lw	a1, 16(sp)
	bgeu	a1, a0, .LBB2_48
.LBB2_50:
	lui	a0, 262144
	addi	a0, a0, -1
	sub	a0, a0, a4
	bltu	a0, a2, .LBB2_69
# %bb.51:
	lw	a1, 8(sp)
.Ltmp91:
	addi	a0, sp, 56
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcj
.Ltmp92:
.LBB2_52:
	addi	a3, sp, 88
	sw	a3, 80(sp)
	lw	a1, 0(a0)
	addi	s0, a0, 8
	beq	a1, s0, .LBB2_54
# %bb.53:
	lw	a2, 0(s0)
	sw	a1, 80(sp)
	sw	a2, 88(sp)
	j	.LBB2_55
.LBB2_54:
	lw	a2, 4(a0)
	addi	a2, a2, 1
	mv	s1, a0
	mv	a0, a3
	call	memcpy
	mv	a0, s1
.LBB2_55:
	lw	a2, 4(a0)
	addi	a1, a0, 4
	sw	a2, 84(sp)
	sw	s0, 0(a0)
	lw	a0, 8(sp)
	sw	zero, 0(a1)
	sb	zero, 0(s0)
	beq	a0, s4, .LBB2_57
# %bb.56:
	call	_ZdlPv
.LBB2_57:
	lw	a0, 56(sp)
	beq	a0, s3, .LBB2_59
# %bb.58:
	call	_ZdlPv
.LBB2_59:
	lw	a0, 32(sp)
	beq	a0, s2, .LBB2_61
# %bb.60:
	call	_ZdlPv
.LBB2_61:
	lw	a0, 4(s5)
	lw	a0, 4(a0)
	lw	a2, 84(sp)
	lw	a1, 80(sp)
	addi	a2, a2, 1
.Ltmp93:
	call	write
.Ltmp94:
# %bb.62:
	lw	a0, 80(sp)
	addi	a1, sp, 88
	beq	a0, a1, .LBB2_64
# %bb.63:
	call	_ZdlPv
.LBB2_64:
	lw	ra, 1132(sp)                    # 4-byte Folded Reload
	lw	s0, 1128(sp)                    # 4-byte Folded Reload
	lw	s1, 1124(sp)                    # 4-byte Folded Reload
	lw	s2, 1120(sp)                    # 4-byte Folded Reload
	lw	s3, 1116(sp)                    # 4-byte Folded Reload
	lw	s4, 1112(sp)                    # 4-byte Folded Reload
	lw	s5, 1108(sp)                    # 4-byte Folded Reload
	lw	s6, 1104(sp)                    # 4-byte Folded Reload
	addi	sp, sp, 1136
	ret
.LBB2_65:
	addi	a1, a1, -2
	j	.LBB2_13
.LBB2_66:
	addi	a1, a1, -1
	j	.LBB2_13
.LBB2_67:
.Ltmp99:
	lui	a0, %hi(.L.str.24)
	addi	a0, a0, %lo(.L.str.24)
	call	_ZSt20__throw_length_errorPKc
.Ltmp100:
# %bb.68:
.LBB2_69:
.Ltmp96:
	lui	a0, %hi(.L.str.24)
	addi	a0, a0, %lo(.L.str.24)
	call	_ZSt20__throw_length_errorPKc
.Ltmp97:
# %bb.70:
.LBB2_71:
.Ltmp95:
	lw	a1, 80(sp)
	addi	a2, sp, 88
	mv	s0, a0
	beq	a1, a2, .LBB2_82
# %bb.72:
	mv	a0, a1
	j	.LBB2_81
.LBB2_73:
.Ltmp88:
	call	__clang_call_terminate
.LBB2_74:
.Ltmp83:
	call	__clang_call_terminate
.LBB2_75:
.Ltmp98:
	lw	a1, 8(sp)
	mv	s0, a0
	beq	a1, s4, .LBB2_77
# %bb.76:
	mv	a0, a1
	call	_ZdlPv
.LBB2_77:
	lw	a0, 56(sp)
	beq	a0, s3, .LBB2_80
# %bb.78:
	call	_ZdlPv
	j	.LBB2_80
.LBB2_79:
.Ltmp101:
	mv	s0, a0
.LBB2_80:
	lw	a0, 32(sp)
	beq	a0, s2, .LBB2_82
.LBB2_81:
	call	_ZdlPv
.LBB2_82:
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end2:
	.size	_ZZ4mainENK3$_1clEv, .Lfunc_end2-_ZZ4mainENK3$_1clEv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table2:
.Lexception1:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase0-.Lttbaseref0
.Lttbaseref0:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.word	.Lfunc_begin1-.Lfunc_begin1     # >> Call Site 1 <<
	.word	.Ltmp81-.Lfunc_begin1           #   Call between .Lfunc_begin1 and .Ltmp81
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp81-.Lfunc_begin1           # >> Call Site 2 <<
	.word	.Ltmp82-.Ltmp81                 #   Call between .Ltmp81 and .Ltmp82
	.word	.Ltmp83-.Lfunc_begin1           #     jumps to .Ltmp83
	.byte	1                               #   On action: 1
	.word	.Ltmp84-.Lfunc_begin1           # >> Call Site 3 <<
	.word	.Ltmp85-.Ltmp84                 #   Call between .Ltmp84 and .Ltmp85
	.word	.Ltmp101-.Lfunc_begin1          #     jumps to .Ltmp101
	.byte	0                               #   On action: cleanup
	.word	.Ltmp85-.Lfunc_begin1           # >> Call Site 4 <<
	.word	.Ltmp86-.Ltmp85                 #   Call between .Ltmp85 and .Ltmp86
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp86-.Lfunc_begin1           # >> Call Site 5 <<
	.word	.Ltmp87-.Ltmp86                 #   Call between .Ltmp86 and .Ltmp87
	.word	.Ltmp88-.Lfunc_begin1           #     jumps to .Ltmp88
	.byte	1                               #   On action: 1
	.word	.Ltmp89-.Lfunc_begin1           # >> Call Site 6 <<
	.word	.Ltmp92-.Ltmp89                 #   Call between .Ltmp89 and .Ltmp92
	.word	.Ltmp98-.Lfunc_begin1           #     jumps to .Ltmp98
	.byte	0                               #   On action: cleanup
	.word	.Ltmp92-.Lfunc_begin1           # >> Call Site 7 <<
	.word	.Ltmp93-.Ltmp92                 #   Call between .Ltmp92 and .Ltmp93
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp93-.Lfunc_begin1           # >> Call Site 8 <<
	.word	.Ltmp94-.Ltmp93                 #   Call between .Ltmp93 and .Ltmp94
	.word	.Ltmp95-.Lfunc_begin1           #     jumps to .Ltmp95
	.byte	0                               #   On action: cleanup
	.word	.Ltmp99-.Lfunc_begin1           # >> Call Site 9 <<
	.word	.Ltmp100-.Ltmp99                #   Call between .Ltmp99 and .Ltmp100
	.word	.Ltmp101-.Lfunc_begin1          #     jumps to .Ltmp101
	.byte	0                               #   On action: cleanup
	.word	.Ltmp96-.Lfunc_begin1           # >> Call Site 10 <<
	.word	.Ltmp97-.Ltmp96                 #   Call between .Ltmp96 and .Ltmp97
	.word	.Ltmp98-.Lfunc_begin1           #     jumps to .Ltmp98
	.byte	0                               #   On action: cleanup
	.word	.Ltmp97-.Lfunc_begin1           # >> Call Site 11 <<
	.word	.Lfunc_end2-.Ltmp97             #   Call between .Ltmp97 and .Lfunc_end2
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end1:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase0:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text.__clang_call_terminate,"axG",@progbits,__clang_call_terminate,comdat
	.hidden	__clang_call_terminate          # -- Begin function __clang_call_terminate
	.weak	__clang_call_terminate
	.p2align	1
	.type	__clang_call_terminate,@function
__clang_call_terminate:                 # @__clang_call_terminate
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	call	__cxa_begin_catch
	call	_ZSt9terminatev
.Lfunc_end3:
	.size	__clang_call_terminate, .Lfunc_end3-__clang_call_terminate
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZZ4mainENK3$_2clEv
	.type	_ZZ4mainENK3$_2clEv,@function
_ZZ4mainENK3$_2clEv:                    # @"_ZZ4mainENK3$_2clEv"
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lw	a0, 0(a0)
	lw	a0, 4(a0)
	li	a1, 1
	call	dup2
	lw	a0, 0(s0)
	lw	a0, 0(a0)
	call	close
	lw	a0, 0(s0)
	lw	a0, 4(a0)
	call	close
	lui	a0, %hi(.L.str.26)
	addi	s0, a0, %lo(.L.str.26)
	mv	a0, s0
	li	a1, 0
	call	printf
	li	a1, 1
	mv	a0, s0
	call	printf
	li	a1, 2
	mv	a0, s0
	call	printf
	li	a1, 3
	mv	a0, s0
	call	printf
	li	a1, 4
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	printf
.Lfunc_end4:
	.size	_ZZ4mainENK3$_2clEv, .Lfunc_end4-_ZZ4mainENK3$_2clEv
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZZ4mainENK3$_3clEv
	.type	_ZZ4mainENK3$_3clEv,@function
_ZZ4mainENK3$_3clEv:                    # @"_ZZ4mainENK3$_3clEv"
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -80
	.cfi_def_cfa_offset 80
	sw	ra, 76(sp)                      # 4-byte Folded Spill
	sw	s0, 72(sp)                      # 4-byte Folded Spill
	sw	s1, 68(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	mv	s0, a0
	lw	a0, 0(a0)
	lw	a0, 0(a0)
	li	a1, 0
	call	dup2
	lw	a0, 0(s0)
	lw	a0, 0(a0)
	call	close
	lw	a0, 0(s0)
	lw	a0, 4(a0)
	call	close
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	call	fork
	beqz	a0, .LBB5_5
# %bb.1:
	addi	a1, sp, 64
	li	a2, 0
	call	waitpid
	lui	s1, %hi(stdin)
	lw	a2, %lo(stdin)(s1)
	mv	a0, sp
	li	a1, 64
	call	fgets
	beqz	a0, .LBB5_4
# %bb.2:
	lui	a0, %hi(.L.str.27)
	addi	s0, a0, %lo(.L.str.27)
.LBB5_3:                                # =>This Inner Loop Header: Depth=1
	lbu	a1, 65(sp)
	mv	a2, sp
	mv	a0, s0
	call	printf
	lw	a2, %lo(stdin)(s1)
	mv	a0, sp
	li	a1, 64
	call	fgets
	bnez	a0, .LBB5_3
.LBB5_4:
	lw	ra, 76(sp)                      # 4-byte Folded Reload
	lw	s0, 72(sp)                      # 4-byte Folded Reload
	lw	s1, 68(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 80
	ret
.LBB5_5:
	call	_ZZZ4mainENK3$_3clEvENKUlvE_clEv
.Lfunc_end5:
	.size	_ZZ4mainENK3$_3clEv, .Lfunc_end5-_ZZ4mainENK3$_3clEv
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZZZ4mainENK3$_3clEvENKUlvE_clEv
	.type	_ZZZ4mainENK3$_3clEvENKUlvE_clEv,@function
_ZZZ4mainENK3$_3clEvENKUlvE_clEv:       # @"_ZZZ4mainENK3$_3clEvENKUlvE_clEv"
# %bb.0:
	li	a0, 7
	call	exit
.Lfunc_end6:
	.size	_ZZZ4mainENK3$_3clEvENKUlvE_clEv, .Lfunc_end6-_ZZZ4mainENK3$_3clEvENKUlvE_clEv
                                        # -- End function
	.p2align	1                               # -- Begin function _ZZ4mainENK3$_7clEv
	.type	_ZZ4mainENK3$_7clEv,@function
_ZZ4mainENK3$_7clEv:                    # @"_ZZ4mainENK3$_7clEv"
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lw	a0, 0(a0)
	lw	a0, 0(a0)
	call	close
	lw	a0, 0(s0)
	lw	a0, 4(a0)
	lui	a1, %hi(.L.str.11)
	addi	a1, a1, %lo(.L.str.11)
	li	a2, 1
	call	write
	lui	a0, %hi(.L.str.28)
	addi	a0, a0, %lo(.L.str.28)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	puts
.Lfunc_end7:
	.size	_ZZ4mainENK3$_7clEv, .Lfunc_end7-_ZZ4mainENK3$_7clEv
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZZ4mainENK3$_8clEv
	.type	_ZZ4mainENK3$_8clEv,@function
_ZZ4mainENK3$_8clEv:                    # @"_ZZ4mainENK3$_8clEv"
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lw	a0, 0(a0)
	lw	a0, 0(a0)
	sb	zero, 5(a0)
	li	a1, 114
	sb	a1, 4(a0)
	li	a1, 101
	sb	a1, 3(a0)
	li	a1, 116
	sb	a1, 2(a0)
	li	a1, 102
	sb	a1, 1(a0)
	li	a1, 97
	sb	a1, 0(a0)
	lw	a0, 0(s0)
	lw	a2, 4(s0)
	lw	a1, 0(a0)
	lw	a2, 0(a2)
	lui	a0, %hi(.L.str.30)
	addi	a0, a0, %lo(.L.str.30)
	li	a3, 1
	call	printf
	lw	a0, 8(s0)
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.31)
	addi	a1, a1, %lo(.L.str.31)
	li	a2, 6
	call	write
	lw	a0, 4(s0)
	lw	a0, 0(a0)
	lui	a1, 1
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	munmap
.Lfunc_end8:
	.size	_ZZ4mainENK3$_8clEv, .Lfunc_end8-_ZZ4mainENK3$_8clEv
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZZ4mainENK3$_9clEv
	.type	_ZZ4mainENK3$_9clEv,@function
_ZZ4mainENK3$_9clEv:                    # @"_ZZ4mainENK3$_9clEv"
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	lw	a0, 0(a0)
	lw	a0, 0(a0)
	li	a1, 10
	mul	a0, a0, a1
	call	_exit
.Lfunc_end9:
	.size	_ZZ4mainENK3$_9clEv, .Lfunc_end9-_ZZ4mainENK3$_9clEv
	.cfi_endproc
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d\n"
	.size	.L.str, 4

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"changed"
	.size	.L.str.1, 8

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"parent has %d\n"
	.size	.L.str.2, 15

	.type	_ZL6shared,@object              # @_ZL6shared
	.section	.sdata,"aw",@progbits
	.p2align	2, 0x0
_ZL6shared:
	.word	5                               # 0x5
	.size	_ZL6shared, 4

	.type	.L.str.3,@object                # @.str.3
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.3:
	.asciz	"wrote %zd\n"
	.size	.L.str.3, 11

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"%zd %s\n"
	.size	.L.str.4, 8

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"then %zd\n"
	.size	.L.str.5, 10

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"sum"
	.size	.L.str.6, 4

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"abort"
	.size	.L.str.7, 6

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"fault"
	.size	.L.str.8, 6

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"loop"
	.size	.L.str.9, 5

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"broken"
	.size	.L.str.10, 7

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"x"
	.size	.L.str.11, 2

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"/tmp/lasm-processes"
	.size	.L.str.12, 20

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"before"
	.size	.L.str.13, 7

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"mapped"
	.size	.L.str.14, 7

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"parent"
	.size	.L.str.15, 7

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"%s %s %s\n"
	.size	.L.str.16, 10

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"%s: exit %d\n"
	.size	.L.str.17, 13

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"%s: signal %d\n"
	.size	.L.str.18, 15

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"%ld %d\n"
	.size	.L.str.19, 8

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"child has %d, a parent %d\n"
	.size	.L.str.20, 27

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	" bytes, "
	.size	.L.str.21, 9

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"basic_string::append"
	.size	.L.str.24, 21

	.type	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits,@object # @__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits:
	.asciz	"00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899"
	.size	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits, 201

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	"line %d\n"
	.size	.L.str.26, 9

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"%d: %s"
	.size	.L.str.27, 7

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	"not here"
	.size	.L.str.28, 9

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"after"
	.size	.L.str.29, 6

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"%s %s %d\n"
	.size	.L.str.30, 10

	.type	.L.str.31,@object               # @.str.31
.L.str.31:
	.asciz	"child "
	.size	.L.str.31, 7

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	"vector::_M_realloc_insert"
	.size	.L.str.32, 26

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
	.addrsig_sym __gxx_personality_v0
	.addrsig_sym _Unwind_Resume

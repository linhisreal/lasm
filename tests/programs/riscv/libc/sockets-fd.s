	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"sockets.cpp"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -2032
	.cfi_def_cfa_offset 2032
	sw	ra, 2028(sp)                    # 4-byte Folded Spill
	sw	s0, 2024(sp)                    # 4-byte Folded Spill
	sw	s1, 2020(sp)                    # 4-byte Folded Spill
	sw	s2, 2016(sp)                    # 4-byte Folded Spill
	sw	s3, 2012(sp)                    # 4-byte Folded Spill
	sw	s4, 2008(sp)                    # 4-byte Folded Spill
	sw	s5, 2004(sp)                    # 4-byte Folded Spill
	sw	s6, 2000(sp)                    # 4-byte Folded Spill
	sw	s7, 1996(sp)                    # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	.cfi_offset s7, -36
	addi	sp, sp, -2048
	addi	sp, sp, -1312
	.cfi_def_cfa_offset 5392
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	li	a2, 1
	li	s0, 1
	li	a1, 0
	li	a3, 0
	call	setvbuf
	li	a0, 2
	li	a1, 1
	li	s1, 2
	li	a2, 0
	call	socket
	mv	s2, a0
	sw	s0, 304(sp)
	li	a1, 1
	li	a2, 2
	addi	a3, sp, 304
	li	a4, 4
	call	setsockopt
	sw	zero, 132(sp)
	sw	zero, 128(sp)
	sw	s1, 120(sp)
	lui	a0, 4096
	addi	a0, a0, 127
	sw	a0, 124(sp)
	addi	a1, sp, 120
	li	a2, 16
	mv	a0, s2
	call	bind
	bltz	a0, .LBB0_2
# %bb.1:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_3
.LBB0_2:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_3:
	lui	a1, %hi(.L.str.5)
	addi	a1, a1, %lo(.L.str.5)
	call	printf
	li	a1, 4
	mv	a0, s2
	call	listen
	bltz	a0, .LBB0_5
# %bb.4:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_6
.LBB0_5:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_6:
	lui	a1, %hi(.L.str.6)
	addi	a1, a1, %lo(.L.str.6)
	call	printf
	li	s1, 16
	sw	s1, 252(sp)
	addi	a1, sp, 120
	addi	a2, sp, 252
	mv	a0, s2
	call	getsockname
	lhu	a1, 122(sp)
	lw	a0, 124(sp)
	snez	s0, a1
	call	inet_ntoa
	lw	a3, 252(sp)
	mv	a2, a0
	lui	a0, %hi(.L.str.7)
	addi	a0, a0, %lo(.L.str.7)
	mv	a1, s0
	call	printf
	call	fork
	bnez	a0, .LBB0_7
	j	.LBB0_169
.LBB0_7:
	mv	s3, a0
	sw	s1, 252(sp)
	addi	a1, sp, 8
	addi	a2, sp, 252
	mv	a0, s2
	call	accept
	lw	a1, 12(sp)
	mv	s1, a0
	mv	a0, a1
	call	inet_ntoa
	lhu	a2, 10(sp)
	mv	a1, a0
	snez	a2, a2
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	call	printf
	addi	a0, sp, 356
	li	a2, 64
	li	a1, 0
	call	memset
	addi	a1, sp, 356
	li	a2, 63
	mv	a0, s1
	call	read
	mv	a1, a0
	lui	a0, %hi(.L.str.13)
	addi	a0, a0, %lo(.L.str.13)
	addi	a2, sp, 356
	call	printf
	lui	a0, %hi(.L.str.14)
	addi	a1, a0, %lo(.L.str.14)
	li	a2, 8
	mv	a0, s1
	call	write
	li	a1, 1
	mv	a0, s1
	call	shutdown
	mv	s0, a0
	addi	a1, sp, 280
	mv	a0, s3
	li	a2, 0
	call	waitpid
	lbu	a2, 281(sp)
	lui	a0, %hi(.L.str.15)
	addi	a0, a0, %lo(.L.str.15)
	mv	a1, s0
	call	printf
	addi	a1, sp, 356
	li	a2, 64
	mv	a0, s1
	call	read
	bltz	a0, .LBB0_9
# %bb.8:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_10
.LBB0_9:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_10:
	lui	a1, %hi(.L.str.16)
	addi	a1, a1, %lo(.L.str.16)
	call	printf
	mv	a0, s1
	call	close
	mv	a0, s2
	call	close
	li	a0, 2
	li	a1, 1
	li	a2, 0
	call	socket
	mv	s0, a0
	addi	a1, sp, 120
	li	a2, 16
	call	connect
	bltz	a0, .LBB0_12
# %bb.11:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_13
.LBB0_12:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_13:
	lui	a1, %hi(.L.str.17)
	addi	a1, a1, %lo(.L.str.17)
	call	printf
	mv	a0, s0
	call	close
	lui	a0, 1
	addi	a1, a0, -2047
	li	a0, 2
	li	s0, 2
	li	a2, 0
	call	socket
	mv	s2, a0
	sw	zero, 368(sp)
	sw	zero, 364(sp)
	sw	s0, 356(sp)
	lui	a0, 4096
	addi	a0, a0, 127
	sw	a0, 360(sp)
	addi	a1, sp, 356
	li	a2, 16
	li	s0, 16
	mv	a0, s2
	call	bind
	li	a1, 1
	mv	a0, s2
	call	listen
	sw	s0, 252(sp)
	addi	a1, sp, 356
	addi	a2, sp, 252
	mv	a0, s2
	call	getsockname
	mv	a0, s2
	li	a1, 0
	li	a2, 0
	call	accept
	bltz	a0, .LBB0_15
# %bb.14:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_16
.LBB0_15:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_16:
	lui	a1, %hi(.L.str.18)
	addi	a1, a1, %lo(.L.str.18)
	call	printf
	li	a0, 2
	li	a1, 1
	li	a2, 0
	call	socket
	mv	s0, a0
	addi	a1, sp, 356
	li	a2, 16
	call	bind
	bltz	a0, .LBB0_18
# %bb.17:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_19
.LBB0_18:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_19:
	lui	a1, %hi(.L.str.19)
	addi	a1, a1, %lo(.L.str.19)
	call	printf
	mv	a0, s0
	call	close
	lui	a0, 1
	addi	a1, a0, -2047
	li	a0, 2
	li	a2, 0
	call	socket
	mv	s0, a0
	addi	a1, sp, 356
	li	a2, 16
	call	connect
	bltz	a0, .LBB0_21
# %bb.20:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_22
.LBB0_21:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_22:
	lui	a1, %hi(.L.str.20)
	addi	a1, a1, %lo(.L.str.20)
	call	printf
	sw	s2, 120(sp)
	li	a0, 1
	sw	a0, 124(sp)
	sw	s0, 128(sp)
	li	a0, 5
	sw	a0, 132(sp)
	addi	a0, sp, 120
	li	a1, 2
	li	a2, 1000
	call	poll
	lh	a2, 126(sp)
	lh	a3, 134(sp)
	mv	a1, a0
	lui	a0, %hi(.L.str.21)
	addi	a0, a0, %lo(.L.str.21)
	call	printf
	li	a0, -1
	sw	a0, 280(sp)
	li	a0, 4
	sw	a0, 252(sp)
	li	a1, 1
	li	a2, 4
	addi	a3, sp, 280
	addi	a4, sp, 252
	mv	a0, s0
	call	getsockopt
	lw	a1, 280(sp)
	lui	a0, %hi(.L.str.22)
	addi	a0, a0, %lo(.L.str.22)
	call	printf
	lui	a3, 128
	mv	a0, s2
	li	a1, 0
	li	a2, 0
	call	accept4
	mv	s1, a0
	addi	a1, sp, 280
	li	a2, 4
	mv	a0, s0
	li	a3, 0
	call	recv
	bltz	a0, .LBB0_24
# %bb.23:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_25
.LBB0_24:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_25:
	lui	a1, %hi(.L.str.23)
	addi	a1, a1, %lo(.L.str.23)
	call	printf
	li	a1, 1
	mv	a0, s1
	call	fcntl
	mv	a1, a0
	lui	a0, %hi(.L.str.24)
	addi	a0, a0, %lo(.L.str.24)
	call	printf
	sw	zero, 20(sp)
	lui	a0, 5
	addi	a0, a0, -480
	sw	a0, 16(sp)
	sw	zero, 12(sp)
	sw	zero, 8(sp)
	li	a1, 1
	li	a2, 66
	addi	a3, sp, 8
	li	a4, 16
	mv	a0, s1
	call	setsockopt
	addi	a1, sp, 280
	li	a2, 4
	mv	a0, s1
	li	a3, 0
	call	recv
	bltz	a0, .LBB0_27
# %bb.26:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_28
.LBB0_27:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_28:
	lui	a1, %hi(.L.str.25)
	addi	a1, a1, %lo(.L.str.25)
	call	printf
	lui	a0, %hi(.L.str.26)
	addi	a1, a0, %lo(.L.str.26)
	li	a2, 6
	mv	a0, s0
	li	a3, 0
	call	send
	addi	a1, sp, 304
	li	a2, 3
	li	a3, 2
	mv	a0, s1
	call	recv
	bltz	a0, .LBB0_30
# %bb.29:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_31
.LBB0_30:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_31:
	lui	a1, %hi(.L.str.27)
	addi	a1, a1, %lo(.L.str.27)
	call	printf
	addi	a1, sp, 304
	li	a2, 6
	li	a3, 256
	mv	a0, s1
	call	recv
	bltz	a0, .LBB0_33
# %bb.32:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_34
.LBB0_33:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_34:
	lui	a1, %hi(.L.str.28)
	addi	a1, a1, %lo(.L.str.28)
	call	printf
	lui	a0, %hi(.L.str.29)
	addi	a0, a0, %lo(.L.str.29)
	addi	a1, sp, 304
	call	printf
	mv	a0, s0
	call	close
	sw	s1, 120(sp)
	lui	s3, 2
	addi	a0, s3, 1
	sw	a0, 124(sp)
	addi	a0, sp, 120
	li	a1, 1
	li	a2, 0
	call	poll
	mv	a1, a0
	lui	a0, %hi(.L.str.30)
	addi	a0, a0, %lo(.L.str.30)
	call	printf
	lh	a1, 126(sp)
	lui	a0, %hi(.L.str.31)
	addi	a0, a0, %lo(.L.str.31)
	call	printf
	li	a0, 13
	li	a1, 1
	call	signal
	lui	a0, %hi(.L.str.32)
	addi	s0, a0, %lo(.L.str.32)
	li	a2, 1
	mv	a0, s1
	mv	a1, s0
	li	a3, 0
	call	send
	addi	a0, s3, 1808
	call	usleep
	li	a2, 1
	lui	a3, 4
	mv	a0, s1
	mv	a1, s0
	call	send
	bltz	a0, .LBB0_36
# %bb.35:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_37
.LBB0_36:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_37:
	lui	a1, %hi(.L.str.33)
	addi	a1, a1, %lo(.L.str.33)
	call	printf
	li	a0, 4
	sw	a0, 252(sp)
	li	a1, 1
	li	a2, 3
	addi	a3, sp, 240
	addi	a4, sp, 252
	mv	a0, s2
	call	getsockopt
	li	a1, 1
	li	a2, 30
	addi	a3, sp, 348
	addi	a4, sp, 252
	mv	a0, s2
	call	getsockopt
	lw	a1, 240(sp)
	lw	a2, 348(sp)
	lui	a0, %hi(.L.str.34)
	addi	a0, a0, %lo(.L.str.34)
	call	printf
	li	a1, 6
	li	a2, 1
	addi	a3, sp, 240
	li	a4, 4
	mv	a0, s2
	call	setsockopt
	li	a1, 6
	li	a2, 1
	addi	a3, sp, 240
	addi	a4, sp, 252
	mv	a0, s2
	call	getsockopt
	lw	a0, 240(sp)
	snez	a1, a0
	lui	a0, %hi(.L.str.35)
	addi	a0, a0, %lo(.L.str.35)
	call	printf
	mv	a0, s1
	call	close
	mv	a0, s2
	call	close
	li	a0, 2
	li	a1, 2
	li	s1, 2
	li	a2, 0
	call	socket
	mv	s2, a0
	li	a0, 2
	li	a1, 2
	li	a2, 0
	call	socket
	mv	s0, a0
	sw	zero, 368(sp)
	sw	zero, 364(sp)
	sw	s1, 356(sp)
	lui	a0, 4096
	addi	a0, a0, 127
	sw	a0, 360(sp)
	addi	a1, sp, 356
	li	a2, 16
	li	s1, 16
	mv	a0, s2
	call	bind
	sw	s1, 304(sp)
	addi	a1, sp, 356
	addi	a2, sp, 304
	mv	a0, s2
	call	getsockname
	lui	a0, %hi(.L.str.37)
	addi	a1, a0, %lo(.L.str.37)
	li	a2, 5
	addi	a4, sp, 356
	li	a5, 16
	mv	a0, s0
	li	a3, 0
	call	sendto
	bltz	a0, .LBB0_39
# %bb.38:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_40
.LBB0_39:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_40:
	lui	a1, %hi(.L.str.36)
	addi	a1, a1, %lo(.L.str.36)
	call	printf
	lui	a0, %hi(.L.str.39)
	addi	a1, a0, %lo(.L.str.39)
	addi	a4, sp, 356
	li	a5, 16
	mv	a0, s0
	li	a2, 0
	li	a3, 0
	call	sendto
	bltz	a0, .LBB0_42
# %bb.41:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_43
.LBB0_42:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_43:
	lui	a1, %hi(.L.str.38)
	addi	a1, a1, %lo(.L.str.38)
	call	printf
	sw	zero, 20(sp)
	sw	zero, 16(sp)
	sw	zero, 12(sp)
	sw	zero, 8(sp)
	li	a0, 16
	sw	a0, 304(sp)
	addi	a1, sp, 8
	li	a2, 3
	li	a3, 32
	addi	a4, sp, 120
	addi	a5, sp, 304
	mv	a0, s2
	call	recvfrom
	bltz	a0, .LBB0_45
# %bb.44:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_46
.LBB0_45:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_46:
	lui	a1, %hi(.L.str.40)
	addi	a1, a1, %lo(.L.str.40)
	call	printf
	lw	a0, 124(sp)
	call	inet_ntoa
	mv	a2, a0
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	addi	a1, sp, 8
	call	printf
	addi	a1, sp, 8
	li	a2, 16
	mv	a0, s2
	li	a3, 0
	call	recv
	bltz	a0, .LBB0_48
# %bb.47:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_49
.LBB0_48:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_49:
	lui	a1, %hi(.L.str.38)
	addi	a1, a1, %lo(.L.str.38)
	call	printf
	addi	a1, sp, 8
	li	a2, 16
	li	a3, 64
	mv	a0, s2
	call	recv
	bltz	a0, .LBB0_51
# %bb.50:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_52
.LBB0_51:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_52:
	lui	a1, %hi(.L.str.42)
	addi	a1, a1, %lo(.L.str.42)
	call	printf
	lw	a5, 304(sp)
	lui	a0, %hi(.L.str.44)
	addi	a1, a0, %lo(.L.str.44)
	li	a2, 4
	addi	a4, sp, 120
	mv	a0, s2
	li	a3, 0
	call	sendto
	bltz	a0, .LBB0_54
# %bb.53:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_55
.LBB0_54:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_55:
	lui	a1, %hi(.L.str.43)
	addi	a1, a1, %lo(.L.str.43)
	call	printf
	addi	a1, sp, 8
	li	a2, 16
	mv	a0, s0
	call	read
	bltz	a0, .LBB0_57
# %bb.56:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_58
.LBB0_57:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_58:
	lui	a1, %hi(.L.str.45)
	addi	a1, a1, %lo(.L.str.45)
	call	printf
	lui	a0, %hi(.L.str.32)
	addi	a1, a0, %lo(.L.str.32)
	li	a2, 1
	mv	a0, s0
	li	a3, 0
	call	send
	bltz	a0, .LBB0_60
# %bb.59:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_61
.LBB0_60:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_61:
	lui	a1, %hi(.L.str.46)
	addi	a1, a1, %lo(.L.str.46)
	call	printf
	addi	a1, sp, 356
	li	a2, 16
	mv	a0, s0
	call	connect
	bltz	a0, .LBB0_63
# %bb.62:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_64
.LBB0_63:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_64:
	lui	a1, %hi(.L.str.47)
	addi	a1, a1, %lo(.L.str.47)
	call	printf
	lui	a0, %hi(.L.str.49)
	addi	a1, a0, %lo(.L.str.49)
	li	a2, 3
	mv	a0, s0
	li	a3, 0
	call	send
	bltz	a0, .LBB0_66
# %bb.65:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_67
.LBB0_66:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_67:
	lui	a1, %hi(.L.str.48)
	addi	a1, a1, %lo(.L.str.48)
	call	printf
	addi	a1, sp, 8
	li	a2, 16
	mv	a0, s2
	li	a3, 0
	call	recv
	bltz	a0, .LBB0_69
# %bb.68:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_70
.LBB0_69:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_70:
	lui	a1, %hi(.L.str.45)
	addi	a1, a1, %lo(.L.str.45)
	call	printf
	mv	a0, s2
	call	close
	lui	a0, %hi(.L.str.32)
	addi	s1, a0, %lo(.L.str.32)
	li	a2, 1
	mv	a0, s0
	mv	a1, s1
	li	a3, 0
	call	send
	li	a2, 1
	mv	a0, s0
	mv	a1, s1
	li	a3, 0
	call	send
	bltz	a0, .LBB0_72
# %bb.71:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_73
.LBB0_72:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_73:
	lui	a1, %hi(.L.str.50)
	addi	a1, a1, %lo(.L.str.50)
	call	printf
	mv	a0, s0
	call	close
	li	a0, 1
	li	a1, 1
	addi	a3, sp, 348
	li	a2, 0
	call	socketpair
	bltz	a0, .LBB0_75
# %bb.74:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_76
.LBB0_75:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_76:
	lui	a1, %hi(.L.str.51)
	addi	a1, a1, %lo(.L.str.51)
	call	printf
	addi	a0, sp, 340
	call	pipe
	li	a0, 70
	sb	a0, 339(sp)
	sw	zero, 332(sp)
	sw	zero, 328(sp)
	sw	zero, 324(sp)
	sw	zero, 320(sp)
	sw	zero, 316(sp)
	sw	zero, 312(sp)
	sw	zero, 308(sp)
	sw	zero, 304(sp)
	addi	a0, sp, 339
	sw	a0, 296(sp)
	li	a0, 1
	sw	a0, 300(sp)
	sw	zero, 276(sp)
	addi	a1, sp, 296
	sw	a1, 260(sp)
	sw	a0, 264(sp)
	addi	a1, sp, 280
	sw	a1, 268(sp)
	li	a1, 16
	sw	a1, 272(sp)
	sw	a0, 284(sp)
	sw	a0, 288(sp)
	sw	a1, 280(sp)
	lw	a1, 344(sp)
	lw	a0, 348(sp)
	sw	zero, 256(sp)
	sw	zero, 252(sp)
	sw	a1, 292(sp)
	addi	a1, sp, 252
	li	a2, 0
	call	sendmsg
	bltz	a0, .LBB0_78
# %bb.77:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_79
.LBB0_78:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_79:
	lui	a1, %hi(.L.str.52)
	addi	a1, a1, %lo(.L.str.52)
	call	printf
	lw	a0, 344(sp)
	call	close
	sw	zero, 280(sp)
	sw	zero, 284(sp)
	sw	zero, 288(sp)
	lw	a0, 352(sp)
	sw	zero, 292(sp)
	li	a1, 16
	sw	a1, 272(sp)
	addi	a1, sp, 252
	li	a2, 0
	call	recvmsg
	bltz	a0, .LBB0_81
# %bb.80:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_82
.LBB0_81:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_82:
	lui	a1, %hi(.L.str.53)
	addi	a1, a1, %lo(.L.str.53)
	call	printf
	lw	a0, 272(sp)
	li	a1, 0
	li	a2, 12
	li	s0, -1
	bltu	a0, a2, .LBB0_85
# %bb.83:
	lw	a0, 268(sp)
	beqz	a0, .LBB0_85
# %bb.84:
	lw	a1, 8(a0)
	lw	s0, 12(a0)
	addi	a1, a1, -1
	seqz	a1, a1
.LBB0_85:
	lbu	a2, 339(sp)
	lui	a0, %hi(.L.str.54)
	addi	a0, a0, %lo(.L.str.54)
	call	printf
	lui	a0, %hi(.L.str.55)
	addi	a1, a0, %lo(.L.str.55)
	li	a2, 7
	mv	a0, s0
	call	write
	mv	a0, s0
	call	close
	lw	a0, 340(sp)
	addi	a1, sp, 304
	li	a2, 32
	call	read
	bltz	a0, .LBB0_87
# %bb.86:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_88
.LBB0_87:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_88:
	lui	a1, %hi(.L.str.56)
	addi	a1, a1, %lo(.L.str.56)
	call	printf
	lw	a0, 340(sp)
	addi	a1, sp, 304
	li	a2, 32
	call	read
	bltz	a0, .LBB0_90
# %bb.89:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_91
.LBB0_90:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_91:
	lui	a1, %hi(.L.str.57)
	addi	a1, a1, %lo(.L.str.57)
	call	printf
	lw	a0, 348(sp)
	li	a1, 12
	sw	a1, 236(sp)
	li	a1, 1
	li	a2, 17
	addi	a3, sp, 240
	addi	a4, sp, 236
	call	getsockopt
	lw	s0, 240(sp)
	call	getpid
	xor	a0, a0, s0
	seqz	a1, a0
	lui	a0, %hi(.L.str.58)
	addi	a0, a0, %lo(.L.str.58)
	call	printf
	lw	a0, 348(sp)
	addi	a1, sp, 120
	call	fstat64
	lw	a0, 136(sp)
	lui	a1, 15
	and	a0, a0, a1
	lui	a1, 12
	xor	a0, a0, a1
	seqz	a1, a0
	lui	a0, %hi(.L.str.59)
	addi	a0, a0, %lo(.L.str.59)
	call	printf
	lw	a0, 348(sp)
	li	a1, 0
	li	a2, 0
	li	a3, 0
	call	lseek64
	bltz	a0, .LBB0_93
# %bb.92:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_94
.LBB0_93:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_94:
	lui	a1, %hi(.L.str.60)
	addi	a1, a1, %lo(.L.str.60)
	call	printf
	lw	a0, 348(sp)
	call	close
	lw	a0, 352(sp)
	addi	a1, sp, 304
	li	a2, 1
	call	read
	bltz	a0, .LBB0_96
# %bb.95:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_97
.LBB0_96:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_97:
	lui	a1, %hi(.L.str.16)
	addi	a1, a1, %lo(.L.str.16)
	call	printf
	lw	a0, 352(sp)
	call	close
	addi	s2, sp, 10
	li	a2, 108
	mv	a0, s2
	li	a1, 0
	call	memset
	li	a0, 1
	sh	a0, 8(sp)
	call	getpid
	mv	a3, a0
	lui	a0, %hi(.L.str.61)
	addi	a2, a0, %lo(.L.str.61)
	li	a1, 108
	mv	a0, s2
	call	snprintf
	li	a0, 1
	li	a1, 1
	li	a2, 0
	call	socket
	mv	s1, a0
	addi	a1, sp, 8
	li	a2, 110
	call	bind
	bltz	a0, .LBB0_99
# %bb.98:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_100
.LBB0_99:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_100:
	lui	a1, %hi(.L.str.5)
	addi	a1, a1, %lo(.L.str.5)
	call	printf
	addi	a1, sp, 120
	mv	a0, s2
	call	stat64
	lw	a0, 136(sp)
	lui	a1, 15
	and	a0, a0, a1
	lui	a1, 12
	xor	a0, a0, a1
	seqz	a1, a0
	lui	a0, %hi(.L.str.62)
	addi	a0, a0, %lo(.L.str.62)
	call	printf
	li	a0, 1
	li	a1, 1
	li	a2, 0
	call	socket
	mv	s0, a0
	addi	a1, sp, 8
	li	a2, 110
	call	connect
	bltz	a0, .LBB0_102
# %bb.101:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_103
.LBB0_102:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_103:
	lui	a1, %hi(.L.str.63)
	addi	a1, a1, %lo(.L.str.63)
	call	printf
	li	a1, 5
	mv	a0, s1
	call	listen
	addi	a1, sp, 8
	li	a2, 110
	mv	a0, s0
	call	connect
	bltz	a0, .LBB0_105
# %bb.104:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_106
.LBB0_105:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_106:
	lui	a1, %hi(.L.str.47)
	addi	a1, a1, %lo(.L.str.47)
	call	printf
	mv	a0, s1
	li	a1, 0
	li	a2, 0
	call	accept
	mv	s1, a0
	lui	a0, %hi(.L.str.64)
	addi	a1, a0, %lo(.L.str.64)
	li	a2, 11
	mv	a0, s0
	call	write
	addi	a0, sp, 356
	li	a2, 128
	addi	s0, sp, 356
	li	a1, 0
	call	memset
	srai	a0, s1, 31
	srli	a0, a0, 27
	add	a0, a0, s1
	srai	a0, a0, 5
	slli	a0, a0, 2
	add	a0, a0, s0
	lw	a1, 0(a0)
	li	a2, 1
	sll	a2, a2, s1
	or	a1, a1, a2
	sw	a1, 0(a0)
	addi	a0, s1, 1
	addi	a1, sp, 356
	li	a2, 0
	li	a3, 0
	li	a4, 0
	call	select
	bltz	a0, .LBB0_108
# %bb.107:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_109
.LBB0_108:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_109:
	lui	a1, %hi(.L.str.65)
	addi	a1, a1, %lo(.L.str.65)
	call	printf
	addi	a1, sp, 304
	li	a2, 32
	mv	a0, s1
	call	read
	bltz	a0, .LBB0_111
# %bb.110:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_112
.LBB0_111:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_112:
	lui	a1, %hi(.L.str.66)
	addi	a1, a1, %lo(.L.str.66)
	call	printf
	li	a0, 1
	li	a1, 1
	li	a2, 0
	call	socket
	mv	s0, a0
	addi	a1, sp, 8
	li	a2, 110
	call	bind
	bltz	a0, .LBB0_114
# %bb.113:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_115
.LBB0_114:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_115:
	lui	a1, %hi(.L.str.67)
	addi	a1, a1, %lo(.L.str.67)
	call	printf
	mv	a0, s2
	call	unlink
	addi	a1, sp, 8
	li	a2, 110
	mv	a0, s0
	call	connect
	bltz	a0, .LBB0_117
# %bb.116:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_118
.LBB0_117:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_118:
	lui	a1, %hi(.L.str.68)
	addi	a1, a1, %lo(.L.str.68)
	call	printf
	li	a0, 1
	li	a1, 5
	addi	a3, sp, 348
	li	a2, 0
	call	socketpair
	bltz	a0, .LBB0_120
# %bb.119:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_121
.LBB0_120:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_121:
	lui	a1, %hi(.L.str.69)
	addi	a1, a1, %lo(.L.str.69)
	call	printf
	lw	a0, 348(sp)
	lui	a1, %hi(.L.str.70)
	addi	a1, a1, %lo(.L.str.70)
	li	a2, 5
	li	a3, 0
	call	send
	lw	a0, 348(sp)
	lui	a1, %hi(.L.str.71)
	addi	a1, a1, %lo(.L.str.71)
	li	a2, 6
	li	a3, 0
	call	send
	lw	a0, 352(sp)
	addi	a1, sp, 304
	li	a2, 32
	li	a3, 0
	call	recv
	bltz	a0, .LBB0_123
# %bb.122:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_124
.LBB0_123:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_124:
	lui	a1, %hi(.L.str.72)
	addi	a1, a1, %lo(.L.str.72)
	call	printf
	lw	a0, 352(sp)
	addi	a1, sp, 304
	li	a2, 32
	li	a3, 0
	call	recv
	bltz	a0, .LBB0_126
# %bb.125:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_127
.LBB0_126:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_127:
	lui	a1, %hi(.L.str.73)
	addi	a1, a1, %lo(.L.str.73)
	call	printf
	li	a0, 1
	li	a1, 1
	addi	a3, sp, 120
	li	a2, 0
	call	socketpair
	call	fork
	beqz	a0, .LBB0_174
# %bb.128:
	mv	s2, a0
	lw	a0, 124(sp)
	call	close
	lw	a0, 120(sp)
	addi	a1, sp, 356
	lui	a2, 1
	lui	s0, 1
	call	read
	blez	a0, .LBB0_133
# %bb.129:
	li	s1, 0
	li	s3, 0
	lui	a1, 429497
	addi	s4, a1, -1107
	addi	s6, s0, 904
	addi	s5, sp, 356
.LBB0_130:                              # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_131 Depth 2
	add	a1, s5, a0
	addi	a2, sp, 356
	mv	a3, s3
.LBB0_131:                              #   Parent Loop BB0_130 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lbu	a4, 0(a2)
	mulh	a5, a3, s4
	srli	s0, a5, 31
	srai	a5, a5, 11
	add	a5, a5, s0
	mul	a5, a5, s6
	sub	s0, a3, a5
	slli	a5, s0, 3
	sub	a5, a5, s0
	andi	a5, a5, 255
	xor	a4, a4, a5
	snez	a4, a4
	add	s1, s1, a4
	addi	a2, a2, 1
	addi	a3, a3, 1
	bne	a2, a1, .LBB0_131
# %bb.132:                              #   in Loop: Header=BB0_130 Depth=1
	lw	a3, 120(sp)
	add	s3, s3, a0
	addi	a1, sp, 356
	lui	a2, 1
	mv	a0, a3
	call	read
	bgtz	a0, .LBB0_130
	j	.LBB0_134
.LBB0_133:
	li	s3, 0
	li	s1, 0
.LBB0_134:
	lui	a0, %hi(.L.str.74)
	addi	a0, a0, %lo(.L.str.74)
	mv	a1, s3
	mv	a2, s1
	call	printf
	mv	a0, s2
	li	a1, 0
	li	a2, 0
	call	waitpid
	sw	zero, 356(sp)
	sw	zero, 120(sp)
	lui	a0, %hi(.L.str.75)
	addi	s0, a0, %lo(.L.str.75)
	li	a0, 2
	addi	a2, sp, 356
	mv	a1, s0
	call	inet_pton
	mv	s3, a0
	addi	a1, sp, 120
	mv	a0, s0
	call	inet_aton
	lw	a1, 356(sp)
	mv	a4, a0
	srli	a0, a1, 8
	lui	a2, 16
	addi	s1, a2, -256
	and	a0, a0, s1
	srli	a2, a1, 24
	or	a0, a0, a2
	and	a2, a1, s1
	slli	a2, a2, 8
	lw	a5, 120(sp)
	slli	a1, a1, 24
	or	a1, a1, a2
	or	a3, a1, a0
	srli	a0, a5, 8
	and	a0, a0, s1
	srli	a1, a5, 24
	or	a0, a0, a1
	and	a1, a5, s1
	slli	a1, a1, 8
	slli	a5, a5, 24
	or	a1, a1, a5
	or	a5, a1, a0
	lui	a0, %hi(.L.str.81)
	addi	s2, a0, %lo(.L.str.81)
	mv	a0, s2
	mv	a1, s0
	mv	a2, s3
	call	printf
	sw	zero, 356(sp)
	sw	zero, 120(sp)
	lui	a0, %hi(.L.str.76)
	addi	s0, a0, %lo(.L.str.76)
	li	a0, 2
	addi	a2, sp, 356
	mv	a1, s0
	call	inet_pton
	mv	s3, a0
	addi	a1, sp, 120
	mv	a0, s0
	call	inet_aton
	lw	a1, 356(sp)
	mv	a4, a0
	srli	a0, a1, 8
	and	a0, a0, s1
	srli	a2, a1, 24
	or	a0, a0, a2
	and	a2, a1, s1
	slli	a2, a2, 8
	lw	a5, 120(sp)
	slli	a1, a1, 24
	or	a1, a1, a2
	or	a3, a1, a0
	srli	a0, a5, 8
	and	a0, a0, s1
	srli	a1, a5, 24
	or	a0, a0, a1
	and	a1, a5, s1
	slli	a1, a1, 8
	slli	a5, a5, 24
	or	a1, a1, a5
	or	a5, a1, a0
	mv	a0, s2
	mv	a1, s0
	mv	a2, s3
	call	printf
	sw	zero, 356(sp)
	sw	zero, 120(sp)
	lui	a0, %hi(.L.str.77)
	addi	s0, a0, %lo(.L.str.77)
	li	a0, 2
	addi	a2, sp, 356
	mv	a1, s0
	call	inet_pton
	mv	s3, a0
	addi	a1, sp, 120
	mv	a0, s0
	call	inet_aton
	lw	a1, 356(sp)
	mv	a4, a0
	srli	a0, a1, 8
	and	a0, a0, s1
	srli	a2, a1, 24
	or	a0, a0, a2
	and	a2, a1, s1
	slli	a2, a2, 8
	lw	a5, 120(sp)
	slli	a1, a1, 24
	or	a1, a1, a2
	or	a3, a1, a0
	srli	a0, a5, 8
	and	a0, a0, s1
	srli	a1, a5, 24
	or	a0, a0, a1
	and	a1, a5, s1
	slli	a1, a1, 8
	slli	a5, a5, 24
	or	a1, a1, a5
	or	a5, a1, a0
	mv	a0, s2
	mv	a1, s0
	mv	a2, s3
	call	printf
	sw	zero, 356(sp)
	sw	zero, 120(sp)
	lui	a0, %hi(.L.str.78)
	addi	s0, a0, %lo(.L.str.78)
	li	a0, 2
	addi	a2, sp, 356
	mv	a1, s0
	call	inet_pton
	mv	s3, a0
	addi	a1, sp, 120
	mv	a0, s0
	call	inet_aton
	lw	a1, 356(sp)
	mv	a4, a0
	srli	a0, a1, 8
	and	a0, a0, s1
	srli	a2, a1, 24
	or	a0, a0, a2
	and	a2, a1, s1
	slli	a2, a2, 8
	lw	a5, 120(sp)
	slli	a1, a1, 24
	or	a1, a1, a2
	or	a3, a1, a0
	srli	a0, a5, 8
	and	a0, a0, s1
	srli	a1, a5, 24
	or	a0, a0, a1
	and	a1, a5, s1
	slli	a1, a1, 8
	slli	a5, a5, 24
	or	a1, a1, a5
	or	a5, a1, a0
	mv	a0, s2
	mv	a1, s0
	mv	a2, s3
	call	printf
	sw	zero, 356(sp)
	sw	zero, 120(sp)
	lui	a0, %hi(.L.str.79)
	addi	s0, a0, %lo(.L.str.79)
	li	a0, 2
	addi	a2, sp, 356
	mv	a1, s0
	call	inet_pton
	mv	s3, a0
	addi	a1, sp, 120
	mv	a0, s0
	call	inet_aton
	lw	a1, 356(sp)
	mv	a4, a0
	srli	a0, a1, 8
	and	a0, a0, s1
	srli	a2, a1, 24
	or	a0, a0, a2
	and	a2, a1, s1
	slli	a2, a2, 8
	lw	a5, 120(sp)
	slli	a1, a1, 24
	or	a1, a1, a2
	or	a3, a1, a0
	srli	a0, a5, 8
	and	a0, a0, s1
	srli	a1, a5, 24
	or	a0, a0, a1
	and	a1, a5, s1
	slli	a1, a1, 8
	slli	a5, a5, 24
	or	a1, a1, a5
	or	a5, a1, a0
	mv	a0, s2
	mv	a1, s0
	mv	a2, s3
	call	printf
	sw	zero, 356(sp)
	sw	zero, 120(sp)
	lui	a0, %hi(.L.str.80)
	addi	s0, a0, %lo(.L.str.80)
	li	a0, 2
	addi	a2, sp, 356
	mv	a1, s0
	call	inet_pton
	mv	s3, a0
	addi	a1, sp, 120
	mv	a0, s0
	call	inet_aton
	lw	a1, 356(sp)
	mv	a4, a0
	srli	a0, a1, 8
	and	a0, a0, s1
	srli	a2, a1, 24
	or	a0, a0, a2
	and	a2, a1, s1
	slli	a2, a2, 8
	lw	a5, 120(sp)
	slli	a1, a1, 24
	or	a1, a1, a2
	or	a3, a1, a0
	srli	a0, a5, 8
	and	a0, a0, s1
	srli	a1, a5, 24
	or	a0, a0, a1
	and	s1, s1, a5
	slli	s1, s1, 8
	slli	a5, a5, 24
	or	a5, a5, s1
	or	a5, a5, a0
	mv	a0, s2
	mv	a1, s0
	mv	a2, s3
	call	printf
	lui	a0, %hi(.L__const._ZL5namesv.v6)
	addi	s0, a0, %lo(.L__const._ZL5namesv.v6)
	addi	s2, sp, 357
	li	s5, 45
	li	s6, 1
	lui	a0, %hi(.L.str.97)
	addi	s3, a0, %lo(.L.str.97)
	addi	s7, s0, 60
	j	.LBB0_136
.LBB0_135:                              #   in Loop: Header=BB0_136 Depth=1
	addi	a3, sp, 356
	mv	a0, s3
	mv	a1, s4
	mv	a2, s1
	call	printf
	addi	s0, s0, 4
	beq	s0, s7, .LBB0_138
.LBB0_136:                              # =>This Inner Loop Header: Depth=1
	lw	s4, 0(s0)
	li	a2, 45
	mv	a0, s2
	li	a1, 0
	call	memset
	sb	s5, 356(sp)
	li	a0, 10
	addi	a2, sp, 120
	mv	a1, s4
	call	inet_pton
	mv	s1, a0
	bne	a0, s6, .LBB0_135
# %bb.137:                              #   in Loop: Header=BB0_136 Depth=1
	li	a0, 10
	addi	a1, sp, 120
	addi	a2, sp, 356
	li	a3, 46
	call	inet_ntop
	j	.LBB0_135
.LBB0_138:
	lui	a0, 4096
	addi	a0, a0, 127
	sw	a0, 252(sp)
	li	a0, 2
	addi	a1, sp, 252
	addi	a2, sp, 304
	li	a3, 4
	call	inet_ntop
	beqz	a0, .LBB0_140
# %bb.139:
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	lui	a1, %hi(.L.str.98)
	addi	a1, a1, %lo(.L.str.98)
	li	a2, 0
	j	.LBB0_141
.LBB0_140:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
	lui	a1, %hi(.L.str.98)
	addi	a1, a1, %lo(.L.str.98)
.LBB0_141:
	call	printf
	sw	zero, 148(sp)
	sw	zero, 144(sp)
	sw	zero, 140(sp)
	sw	zero, 136(sp)
	sw	zero, 132(sp)
	sw	zero, 128(sp)
	sw	zero, 124(sp)
	sw	zero, 120(sp)
	sw	zero, 280(sp)
	li	a0, 1
	sw	a0, 128(sp)
	li	a0, 2
	sw	a0, 124(sp)
	lui	a0, %hi(.L.str.99)
	addi	a0, a0, %lo(.L.str.99)
	lui	a1, %hi(.L.str.100)
	addi	s2, a1, %lo(.L.str.100)
	addi	a2, sp, 120
	addi	a3, sp, 280
	mv	a1, s2
	call	getaddrinfo
	mv	a1, a0
	lui	a0, %hi(.L.str.101)
	addi	a0, a0, %lo(.L.str.101)
	call	printf
	lw	s0, 280(sp)
	beqz	s0, .LBB0_145
# %bb.142:
	lui	a0, %hi(.L.str.102)
	addi	s1, a0, %lo(.L.str.102)
.LBB0_143:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 20(s0)
	lw	a1, 16(s0)
	addi	a2, sp, 356
	li	a3, 64
	addi	a4, sp, 8
	li	a5, 32
	li	a6, 3
	call	getnameinfo
	lw	a1, 4(s0)
	lw	a2, 8(s0)
	lw	a3, 12(s0)
	mv	a6, a0
	addi	a4, sp, 356
	addi	a5, sp, 8
	mv	a0, s1
	call	printf
	lw	s0, 28(s0)
	bnez	s0, .LBB0_143
# %bb.144:
	lw	a0, 280(sp)
	j	.LBB0_146
.LBB0_145:
	li	a0, 0
.LBB0_146:
	call	freeaddrinfo
	sw	zero, 124(sp)
	sw	zero, 128(sp)
	li	a0, 4
	sw	a0, 120(sp)
	lui	a0, %hi(.L.str.104)
	addi	a0, a0, %lo(.L.str.104)
	addi	a2, sp, 120
	addi	a3, sp, 280
	mv	a1, s2
	call	getaddrinfo
	call	gai_strerror
	call	puts
	lui	a0, %hi(.L.str.106)
	addi	a0, a0, %lo(.L.str.106)
	lui	a1, %hi(.L.str.107)
	addi	a1, a1, %lo(.L.str.107)
	addi	a2, sp, 120
	addi	a3, sp, 280
	call	getaddrinfo
	mv	a1, a0
	lui	a0, %hi(.L.str.105)
	addi	a0, a0, %lo(.L.str.105)
	call	printf
	lw	s1, 280(sp)
	beqz	s1, .LBB0_150
# %bb.147:
	lui	a0, %hi(.L.str.108)
	addi	s0, a0, %lo(.L.str.108)
.LBB0_148:                              # =>This Inner Loop Header: Depth=1
	lw	a1, 4(s1)
	lw	a2, 8(s1)
	lw	a3, 12(s1)
	lw	a4, 16(s1)
	mv	a0, s0
	call	printf
	lw	s1, 28(s1)
	bnez	s1, .LBB0_148
# %bb.149:
	lw	a0, 280(sp)
	j	.LBB0_151
.LBB0_150:
	li	a0, 0
.LBB0_151:
	call	freeaddrinfo
	li	a0, 1
	sw	a0, 120(sp)
	sw	a0, 128(sp)
	lui	a0, %hi(.L.str.109)
	addi	a1, a0, %lo(.L.str.109)
	addi	a2, sp, 120
	addi	a3, sp, 280
	li	a0, 0
	call	getaddrinfo
	lw	s1, 280(sp)
	beqz	s1, .LBB0_155
# %bb.152:
	lui	a0, %hi(.L.str.110)
	addi	s0, a0, %lo(.L.str.110)
.LBB0_153:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 20(s1)
	lhu	a0, 2(a0)
	lw	a1, 4(s1)
	srli	a2, a0, 8
	slli	a0, a0, 8
	or	a0, a0, a2
	slli	a0, a0, 16
	srli	a2, a0, 16
	mv	a0, s0
	call	printf
	lw	s1, 28(s1)
	bnez	s1, .LBB0_153
# %bb.154:
	lw	a0, 280(sp)
	j	.LBB0_156
.LBB0_155:
	li	a0, 0
.LBB0_156:
	call	freeaddrinfo
	addi	a2, sp, 120
	addi	a3, sp, 280
	li	a0, 0
	li	a1, 0
	call	getaddrinfo
	call	gai_strerror
	call	puts
	lui	a0, %hi(.L.str.111)
	addi	a0, a0, %lo(.L.str.111)
	call	gethostbyname
	lw	a1, 0(a0)
	lw	a2, 8(a0)
	lw	a3, 12(a0)
	lui	a0, %hi(.L.str.112)
	addi	a0, a0, %lo(.L.str.112)
	call	printf
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	li	a1, 2
	call	open64
	li	a1, 1
	call	listen
	bltz	a0, .LBB0_158
# %bb.157:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_159
.LBB0_158:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_159:
	lui	a1, %hi(.L.str.1)
	addi	a1, a1, %lo(.L.str.1)
	call	printf
	li	a0, 77
	li	a1, 1
	li	a2, 0
	call	socket
	bltz	a0, .LBB0_161
# %bb.160:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_162
.LBB0_161:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_162:
	lui	a1, %hi(.L.str.2)
	addi	a1, a1, %lo(.L.str.2)
	call	printf
	li	a0, 2
	li	a1, 1
	li	a2, 17
	call	socket
	bltz	a0, .LBB0_164
# %bb.163:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_165
.LBB0_164:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_165:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	call	printf
	li	a0, 2
	li	a1, 1
	li	a2, 0
	call	socket
	mv	s0, a0
	li	a0, 99
	li	a1, 0
	li	a2, 0
	call	connect
	bltz	a0, .LBB0_167
# %bb.166:
	mv	a2, a0
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	j	.LBB0_168
.LBB0_167:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.113)
	addi	a0, a0, %lo(.L.str.113)
.LBB0_168:
	lui	a1, %hi(.L.str.4)
	addi	a1, a1, %lo(.L.str.4)
	call	printf
	mv	a0, s0
	call	close
	li	a0, 0
	addi	sp, sp, 2032
	addi	sp, sp, 1328
	lw	ra, 2028(sp)                    # 4-byte Folded Reload
	lw	s0, 2024(sp)                    # 4-byte Folded Reload
	lw	s1, 2020(sp)                    # 4-byte Folded Reload
	lw	s2, 2016(sp)                    # 4-byte Folded Reload
	lw	s3, 2012(sp)                    # 4-byte Folded Reload
	lw	s4, 2008(sp)                    # 4-byte Folded Reload
	lw	s5, 2004(sp)                    # 4-byte Folded Reload
	lw	s6, 2000(sp)                    # 4-byte Folded Reload
	lw	s7, 1996(sp)                    # 4-byte Folded Reload
	addi	sp, sp, 2032
	ret
.LBB0_169:
	li	a0, 2
	li	a1, 1
	li	a2, 0
	call	socket
	mv	s0, a0
	addi	a1, sp, 120
	li	a2, 16
	call	connect
	bnez	a0, .LBB0_180
# %bb.170:
	lui	a0, %hi(.L.str.8)
	addi	a1, a0, %lo(.L.str.8)
	mv	a0, s0
	call	fdopen
	mv	s0, a0
	lui	a0, %hi(.L.str.9)
	addi	a1, a0, %lo(.L.str.9)
	lui	a0, %hi(.L.str.10)
	addi	a2, a0, %lo(.L.str.10)
	mv	a0, s0
	call	fprintf
	mv	a0, s0
	call	fflush
	addi	a0, sp, 356
	li	a1, 64
	mv	a2, s0
	call	fgets
	beqz	a0, .LBB0_173
# %bb.171:
	lui	a0, %hi(.L.str.11)
	addi	s1, a0, %lo(.L.str.11)
.LBB0_172:                              # =>This Inner Loop Header: Depth=1
	addi	a1, sp, 356
	mv	a0, s1
	call	printf
	addi	a0, sp, 356
	li	a1, 64
	mv	a2, s0
	call	fgets
	bnez	a0, .LBB0_172
.LBB0_173:
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	li	a0, 7
	call	_exit
.LBB0_174:
	lw	a0, 120(sp)
	call	close
	li	a0, 0
	addi	a1, sp, 356
	lui	a2, 1
	addi	a2, a2, 904
.LBB0_175:                              # =>This Inner Loop Header: Depth=1
	slli	a3, a0, 3
	sub	a3, a3, a0
	add	a4, a1, a0
	addi	a0, a0, 1
	sb	a3, 0(a4)
	bne	a0, a2, .LBB0_175
# %bb.176:
	li	s1, 100
	lui	a0, 1
	addi	s0, a0, 904
.LBB0_177:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 124(sp)
	addi	a1, sp, 356
	mv	a2, s0
	call	write
	bne	a0, s0, .LBB0_180
# %bb.178:                              #   in Loop: Header=BB0_177 Depth=1
	addi	s1, s1, -1
	bnez	s1, .LBB0_177
# %bb.179:
	li	a0, 0
	call	_exit
.LBB0_180:
	li	a0, 1
	call	_exit
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"/dev/null"
	.size	.L.str, 10

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"no socket"
	.size	.L.str.1, 10

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"family"
	.size	.L.str.2, 7

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"protocol"
	.size	.L.str.3, 9

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"bad number"
	.size	.L.str.4, 11

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"bind"
	.size	.L.str.5, 5

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"listen"
	.size	.L.str.6, 7

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"named %d %s %d\n"
	.size	.L.str.7, 16

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"r+"
	.size	.L.str.8, 3

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"GET /%s\n"
	.size	.L.str.9, 9

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"hello"
	.size	.L.str.10, 6

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"child: %s"
	.size	.L.str.11, 10

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"from %s %d\n"
	.size	.L.str.12, 12

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"server: %ld %s"
	.size	.L.str.13, 15

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"one\ntwo\n"
	.size	.L.str.14, 9

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"shutdown %d left %d\n"
	.size	.L.str.15, 21

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"end"
	.size	.L.str.16, 4

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"refused"
	.size	.L.str.17, 8

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"nobody"
	.size	.L.str.18, 7

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"taken"
	.size	.L.str.19, 6

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"under way"
	.size	.L.str.20, 10

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"poll %d %x %x\n"
	.size	.L.str.21, 15

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"error %d\n"
	.size	.L.str.22, 10

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"nothing yet"
	.size	.L.str.23, 12

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"cloexec %d\n"
	.size	.L.str.24, 12

	.type	.L__const._ZL7waitingv.limit,@object # @__const._ZL7waitingv.limit
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	3, 0x0
.L__const._ZL7waitingv.limit:
	.quad	0                               # 0x0
	.quad	20000                           # 0x4e20
	.size	.L__const._ZL7waitingv.limit, 16

	.type	.L.str.25,@object               # @.str.25
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.25:
	.asciz	"too late"
	.size	.L.str.25, 9

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	"abcdef"
	.size	.L.str.26, 7

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"peek"
	.size	.L.str.27, 5

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	"whole"
	.size	.L.str.28, 6

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"%.6s\n"
	.size	.L.str.29, 6

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"poll %d"
	.size	.L.str.30, 8

	.type	.L.str.31,@object               # @.str.31
.L.str.31:
	.asciz	" %x\n"
	.size	.L.str.31, 5

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	"x"
	.size	.L.str.32, 2

	.type	.L.str.33,@object               # @.str.33
.L.str.33:
	.asciz	"broken"
	.size	.L.str.33, 7

	.type	.L.str.34,@object               # @.str.34
.L.str.34:
	.asciz	"kind %d listens %d\n"
	.size	.L.str.34, 20

	.type	.L.str.35,@object               # @.str.35
.L.str.35:
	.asciz	"no delay %d\n"
	.size	.L.str.35, 13

	.type	.L.str.36,@object               # @.str.36
.L.str.36:
	.asciz	"sendto"
	.size	.L.str.36, 7

	.type	.L.str.37,@object               # @.str.37
.L.str.37:
	.asciz	"ping!"
	.size	.L.str.37, 6

	.type	.L.str.38,@object               # @.str.38
.L.str.38:
	.asciz	"empty"
	.size	.L.str.38, 6

	.type	.L.str.39,@object               # @.str.39
.L.str.39:
	.zero	1
	.size	.L.str.39, 1

	.type	.L.str.40,@object               # @.str.40
.L.str.40:
	.asciz	"cut"
	.size	.L.str.40, 4

	.type	.L.str.41,@object               # @.str.41
.L.str.41:
	.asciz	"%s from %s\n"
	.size	.L.str.41, 12

	.type	.L.str.42,@object               # @.str.42
.L.str.42:
	.asciz	"none"
	.size	.L.str.42, 5

	.type	.L.str.43,@object               # @.str.43
.L.str.43:
	.asciz	"reply"
	.size	.L.str.43, 6

	.type	.L.str.44,@object               # @.str.44
.L.str.44:
	.asciz	"pong"
	.size	.L.str.44, 5

	.type	.L.str.45,@object               # @.str.45
.L.str.45:
	.asciz	"got"
	.size	.L.str.45, 4

	.type	.L.str.46,@object               # @.str.46
.L.str.46:
	.asciz	"unconnected"
	.size	.L.str.46, 12

	.type	.L.str.47,@object               # @.str.47
.L.str.47:
	.asciz	"connect"
	.size	.L.str.47, 8

	.type	.L.str.48,@object               # @.str.48
.L.str.48:
	.asciz	"send"
	.size	.L.str.48, 5

	.type	.L.str.49,@object               # @.str.49
.L.str.49:
	.asciz	"xyz"
	.size	.L.str.49, 4

	.type	.L.str.50,@object               # @.str.50
.L.str.50:
	.asciz	"gone"
	.size	.L.str.50, 5

	.type	.L.str.51,@object               # @.str.51
.L.str.51:
	.asciz	"pair"
	.size	.L.str.51, 5

	.type	.L.str.52,@object               # @.str.52
.L.str.52:
	.asciz	"sendmsg"
	.size	.L.str.52, 8

	.type	.L.str.53,@object               # @.str.53
.L.str.53:
	.asciz	"recvmsg"
	.size	.L.str.53, 8

	.type	.L.str.54,@object               # @.str.54
.L.str.54:
	.asciz	"rights %d %c\n"
	.size	.L.str.54, 14

	.type	.L.str.55,@object               # @.str.55
.L.str.55:
	.asciz	"through"
	.size	.L.str.55, 8

	.type	.L.str.56,@object               # @.str.56
.L.str.56:
	.asciz	"pipe"
	.size	.L.str.56, 5

	.type	.L.str.57,@object               # @.str.57
.L.str.57:
	.asciz	"closed"
	.size	.L.str.57, 7

	.type	.L.str.58,@object               # @.str.58
.L.str.58:
	.asciz	"peer %d\n"
	.size	.L.str.58, 9

	.type	.L.str.59,@object               # @.str.59
.L.str.59:
	.asciz	"socket %d\n"
	.size	.L.str.59, 11

	.type	.L.str.60,@object               # @.str.60
.L.str.60:
	.asciz	"seek"
	.size	.L.str.60, 5

	.type	.L.str.61,@object               # @.str.61
.L.str.61:
	.asciz	"/tmp/lasm-socket-%d"
	.size	.L.str.61, 20

	.type	.L.str.62,@object               # @.str.62
.L.str.62:
	.asciz	"file %d\n"
	.size	.L.str.62, 9

	.type	.L.str.63,@object               # @.str.63
.L.str.63:
	.asciz	"too early"
	.size	.L.str.63, 10

	.type	.L.str.64,@object               # @.str.64
.L.str.64:
	.asciz	"over a file"
	.size	.L.str.64, 12

	.type	.L.str.65,@object               # @.str.65
.L.str.65:
	.asciz	"select"
	.size	.L.str.65, 7

	.type	.L.str.66,@object               # @.str.66
.L.str.66:
	.asciz	"read"
	.size	.L.str.66, 5

	.type	.L.str.67,@object               # @.str.67
.L.str.67:
	.asciz	"in use"
	.size	.L.str.67, 7

	.type	.L.str.68,@object               # @.str.68
.L.str.68:
	.asciz	"unlinked"
	.size	.L.str.68, 9

	.type	.L.str.69,@object               # @.str.69
.L.str.69:
	.asciz	"packets"
	.size	.L.str.69, 8

	.type	.L.str.70,@object               # @.str.70
.L.str.70:
	.asciz	"first"
	.size	.L.str.70, 6

	.type	.L.str.71,@object               # @.str.71
.L.str.71:
	.asciz	"second"
	.size	.L.str.71, 7

	.type	.L.str.72,@object               # @.str.72
.L.str.72:
	.asciz	"one"
	.size	.L.str.72, 4

	.type	.L.str.73,@object               # @.str.73
.L.str.73:
	.asciz	"two"
	.size	.L.str.73, 4

	.type	.L.str.74,@object               # @.str.74
.L.str.74:
	.asciz	"much %ld wrong %ld\n"
	.size	.L.str.74, 20

	.type	.L.str.75,@object               # @.str.75
.L.str.75:
	.asciz	"1.2.3.4"
	.size	.L.str.75, 8

	.type	.L.str.76,@object               # @.str.76
.L.str.76:
	.asciz	"1.2.3"
	.size	.L.str.76, 6

	.type	.L.str.77,@object               # @.str.77
.L.str.77:
	.asciz	"01.2.3.4"
	.size	.L.str.77, 9

	.type	.L.str.78,@object               # @.str.78
.L.str.78:
	.asciz	"256.1.1.1"
	.size	.L.str.78, 10

	.type	.L.str.79,@object               # @.str.79
.L.str.79:
	.asciz	"1.2.3.4x"
	.size	.L.str.79, 9

	.type	.L.str.80,@object               # @.str.80
.L.str.80:
	.asciz	"0.0.0.0"
	.size	.L.str.80, 8

	.type	.L.str.81,@object               # @.str.81
.L.str.81:
	.asciz	"%s %d %08x %d %08x\n"
	.size	.L.str.81, 20

	.type	.L.str.82,@object               # @.str.82
.L.str.82:
	.asciz	"::"
	.size	.L.str.82, 3

	.type	.L.str.83,@object               # @.str.83
.L.str.83:
	.asciz	"::1"
	.size	.L.str.83, 4

	.type	.L.str.84,@object               # @.str.84
.L.str.84:
	.asciz	"1::"
	.size	.L.str.84, 4

	.type	.L.str.85,@object               # @.str.85
.L.str.85:
	.asciz	"2001:db8::ff00:42:8329"
	.size	.L.str.85, 23

	.type	.L.str.86,@object               # @.str.86
.L.str.86:
	.asciz	"::ffff:1.2.3.4"
	.size	.L.str.86, 15

	.type	.L.str.87,@object               # @.str.87
.L.str.87:
	.asciz	"1:2:3:4:5:6:7:8"
	.size	.L.str.87, 16

	.type	.L.str.88,@object               # @.str.88
.L.str.88:
	.asciz	"1:0:0:2:0:0:0:3"
	.size	.L.str.88, 16

	.type	.L.str.89,@object               # @.str.89
.L.str.89:
	.asciz	"1:2:3:4:5:6:7"
	.size	.L.str.89, 14

	.type	.L.str.90,@object               # @.str.90
.L.str.90:
	.asciz	"1::2::3"
	.size	.L.str.90, 8

	.type	.L.str.91,@object               # @.str.91
.L.str.91:
	.asciz	":1"
	.size	.L.str.91, 3

	.type	.L.str.92,@object               # @.str.92
.L.str.92:
	.asciz	"1:"
	.size	.L.str.92, 3

	.type	.L.str.93,@object               # @.str.93
.L.str.93:
	.asciz	"12345::"
	.size	.L.str.93, 8

	.type	.L.str.94,@object               # @.str.94
.L.str.94:
	.asciz	"::1.2.3.4"
	.size	.L.str.94, 10

	.type	.L.str.95,@object               # @.str.95
.L.str.95:
	.asciz	"1:2:3:4:5:6:7::"
	.size	.L.str.95, 16

	.type	.L.str.96,@object               # @.str.96
.L.str.96:
	.asciz	"fe80::1%lo"
	.size	.L.str.96, 11

	.type	.L__const._ZL5namesv.v6,@object # @__const._ZL5namesv.v6
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
.L__const._ZL5namesv.v6:
	.word	.L.str.82
	.word	.L.str.83
	.word	.L.str.84
	.word	.L.str.85
	.word	.L.str.86
	.word	.L.str.87
	.word	.L.str.88
	.word	.L.str.89
	.word	.L.str.90
	.word	.L.str.91
	.word	.L.str.92
	.word	.L.str.93
	.word	.L.str.94
	.word	.L.str.95
	.word	.L.str.96
	.size	.L__const._ZL5namesv.v6, 60

	.type	.L.str.97,@object               # @.str.97
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.97:
	.asciz	"%s %d %s\n"
	.size	.L.str.97, 10

	.type	.L.str.98,@object               # @.str.98
.L.str.98:
	.asciz	"room"
	.size	.L.str.98, 5

	.type	.L.str.99,@object               # @.str.99
.L.str.99:
	.asciz	"localhost"
	.size	.L.str.99, 10

	.type	.L.str.100,@object              # @.str.100
.L.str.100:
	.asciz	"80"
	.size	.L.str.100, 3

	.type	.L.str.101,@object              # @.str.101
.L.str.101:
	.asciz	"info %d\n"
	.size	.L.str.101, 9

	.type	.L.str.102,@object              # @.str.102
.L.str.102:
	.asciz	"%d %d %d %s %s %d\n"
	.size	.L.str.102, 19

	.type	.L.str.104,@object              # @.str.104
.L.str.104:
	.asciz	"example"
	.size	.L.str.104, 8

	.type	.L.str.105,@object              # @.str.105
.L.str.105:
	.asciz	"%d\n"
	.size	.L.str.105, 4

	.type	.L.str.106,@object              # @.str.106
.L.str.106:
	.asciz	"10.1.2.3"
	.size	.L.str.106, 9

	.type	.L.str.107,@object              # @.str.107
.L.str.107:
	.asciz	"1234"
	.size	.L.str.107, 5

	.type	.L.str.108,@object              # @.str.108
.L.str.108:
	.asciz	"%d %d %d %d\n"
	.size	.L.str.108, 13

	.type	.L.str.109,@object              # @.str.109
.L.str.109:
	.asciz	"8080"
	.size	.L.str.109, 5

	.type	.L.str.110,@object              # @.str.110
.L.str.110:
	.asciz	"%d %d\n"
	.size	.L.str.110, 7

	.type	.L.str.111,@object              # @.str.111
.L.str.111:
	.asciz	"127.0.0.1"
	.size	.L.str.111, 10

	.type	.L.str.112,@object              # @.str.112
.L.str.112:
	.asciz	"%s %d %d\n"
	.size	.L.str.112, 10

	.type	.L.str.113,@object              # @.str.113
.L.str.113:
	.asciz	"%s: %s\n"
	.size	.L.str.113, 8

	.type	.L.str.114,@object              # @.str.114
.L.str.114:
	.asciz	"%s: %ld\n"
	.size	.L.str.114, 9

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig

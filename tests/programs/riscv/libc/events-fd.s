# exit: 0
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"events.cpp"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -512
	.cfi_def_cfa_offset 512
	sw	ra, 508(sp)                     # 4-byte Folded Spill
	sw	s0, 504(sp)                     # 4-byte Folded Spill
	sw	s1, 500(sp)                     # 4-byte Folded Spill
	sw	s2, 496(sp)                     # 4-byte Folded Spill
	sw	s3, 492(sp)                     # 4-byte Folded Spill
	sw	s4, 488(sp)                     # 4-byte Folded Spill
	sw	s5, 484(sp)                     # 4-byte Folded Spill
	sw	s6, 480(sp)                     # 4-byte Folded Spill
	sw	s7, 476(sp)                     # 4-byte Folded Spill
	sw	s8, 472(sp)                     # 4-byte Folded Spill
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
	lui	a0, 129
	addi	a1, a0, -2048
	li	a0, 3
	call	eventfd
	mv	s2, a0
	sw	zero, 12(sp)
	sw	zero, 8(sp)
	addi	a1, sp, 8
	call	eventfd_read
	lui	a1, %hi(.L.str.13)
	addi	s1, a1, %lo(.L.str.13)
	mv	s0, a0
	mv	s4, s1
	mv	a4, s1
	bgez	a0, .LBB0_2
# %bb.1:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.12)
	addi	s4, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_2:
	lui	a0, %hi(.L.str.11)
	addi	s3, a0, %lo(.L.str.11)
	lui	a0, %hi(.L.str)
	addi	a1, a0, %lo(.L.str)
	mv	a0, s3
	mv	a2, s0
	mv	a3, s4
	call	printf
	lw	a3, 12(sp)
	lw	a2, 8(sp)
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	addi	a1, sp, 8
	mv	a0, s2
	call	eventfd_read
	mv	s0, a0
	mv	a4, s1
	bgez	a0, .LBB0_4
# %bb.3:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.12)
	addi	s1, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_4:
	lui	a0, %hi(.L.str.2)
	addi	a1, a0, %lo(.L.str.2)
	mv	a0, s3
	mv	a2, s0
	mv	a3, s1
	call	printf
	li	a1, -1
	mv	a0, s2
	li	a2, 0
	call	eventfd_write
	li	a1, 1
	li	a2, 1
	mv	a0, s2
	call	eventfd_write
	addi	a1, sp, 8
	mv	a0, s2
	call	eventfd_read
	lw	a3, 12(sp)
	lw	a2, 8(sp)
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	call	printf
	li	a1, -2
	li	a2, -1
	mv	a0, s2
	call	eventfd_write
	lui	a1, %hi(.L.str.13)
	addi	s1, a1, %lo(.L.str.13)
	mv	s0, a0
	mv	s4, s1
	mv	a4, s1
	bgez	a0, .LBB0_6
# %bb.5:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.12)
	addi	s4, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_6:
	lui	a0, %hi(.L.str.11)
	addi	s3, a0, %lo(.L.str.11)
	lui	a0, %hi(.L.str.4)
	addi	a1, a0, %lo(.L.str.4)
	mv	a0, s3
	mv	a2, s0
	mv	a3, s4
	call	printf
	li	a1, 1
	mv	a0, s2
	li	a2, 0
	call	eventfd_write
	mv	s0, a0
	mv	a4, s1
	bgez	a0, .LBB0_8
# %bb.7:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.12)
	addi	s1, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_8:
	lui	a0, %hi(.L.str.5)
	addi	a1, a0, %lo(.L.str.5)
	mv	a0, s3
	mv	a2, s0
	mv	a3, s1
	call	printf
	li	a1, -1
	li	a2, -1
	mv	a0, s2
	call	eventfd_write
	lui	a1, %hi(.L.str.13)
	addi	s1, a1, %lo(.L.str.13)
	mv	s0, a0
	mv	s4, s1
	mv	a4, s1
	bgez	a0, .LBB0_10
# %bb.9:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.12)
	addi	s4, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_10:
	lui	a0, %hi(.L.str.11)
	addi	s3, a0, %lo(.L.str.11)
	lui	a0, %hi(.L.str.6)
	addi	a1, a0, %lo(.L.str.6)
	mv	a0, s3
	mv	a2, s0
	mv	a3, s4
	call	printf
	addi	a1, sp, 8
	li	a2, 4
	mv	a0, s2
	call	read
	mv	s0, a0
	mv	a4, s1
	bgez	a0, .LBB0_12
# %bb.11:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.12)
	addi	s1, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_12:
	lui	a0, %hi(.L.str.7)
	addi	a1, a0, %lo(.L.str.7)
	mv	a0, s3
	mv	a2, s0
	mv	a3, s1
	call	printf
	li	a1, 1
	li	s5, 1
	mv	a0, s2
	call	fcntl
	mv	a1, a0
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	call	printf
	mv	a0, s2
	call	close
	lui	a0, 1
	addi	a1, a0, -2047
	li	a0, 2
	call	eventfd
	mv	s0, a0
	sw	zero, 12(sp)
	sw	zero, 8(sp)
	addi	a1, sp, 8
	call	eventfd_read
	lw	a3, 12(sp)
	lw	a2, 8(sp)
	mv	a1, a0
	lui	a0, %hi(.L.str.9)
	addi	s1, a0, %lo(.L.str.9)
	mv	a0, s1
	call	printf
	sw	zero, 12(sp)
	sw	zero, 8(sp)
	addi	a1, sp, 8
	mv	a0, s0
	call	eventfd_read
	lw	a3, 12(sp)
	lw	a2, 8(sp)
	mv	a1, a0
	mv	a0, s1
	call	printf
	sw	zero, 12(sp)
	sw	zero, 8(sp)
	addi	a1, sp, 8
	mv	a0, s0
	call	eventfd_read
	lw	a3, 12(sp)
	lw	a2, 8(sp)
	mv	a1, a0
	mv	a0, s1
	call	printf
	mv	a0, s0
	call	close
	li	a1, 16
	li	a0, 0
	call	eventfd
	lui	a1, %hi(.L.str.13)
	addi	s3, a1, %lo(.L.str.13)
	mv	s0, a0
	mv	s1, s3
	mv	a4, s3
	bgez	a0, .LBB0_14
# %bb.13:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.12)
	addi	s1, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_14:
	lui	a0, %hi(.L.str.11)
	addi	s2, a0, %lo(.L.str.11)
	lui	a0, %hi(.L.str.10)
	addi	a1, a0, %lo(.L.str.10)
	mv	a0, s2
	mv	a2, s0
	mv	a3, s1
	call	printf
	lui	a0, 128
	call	epoll_create1
	mv	s4, a0
	addi	a0, sp, 152
	call	pipe
	addi	a0, sp, 408
	call	pipe
	lw	a2, 152(sp)
	sw	zero, 12(sp)
	sw	s5, 8(sp)
	lui	a0, 74565
	addi	a0, a0, 1656
	sw	a0, 20(sp)
	sw	s5, 16(sp)
	li	a1, 1
	addi	a3, sp, 8
	mv	a0, s4
	call	epoll_ctl
	mv	s0, a0
	mv	a4, s3
	bgez	a0, .LBB0_16
# %bb.15:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.12)
	addi	s3, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_16:
	lui	a0, %hi(.L.str.14)
	addi	a1, a0, %lo(.L.str.14)
	mv	a0, s2
	mv	a2, s0
	mv	a3, s3
	call	printf
	lw	a2, 152(sp)
	sw	zero, 12(sp)
	li	s5, 1
	sw	s5, 8(sp)
	sw	zero, 20(sp)
	sw	s5, 16(sp)
	li	a1, 1
	addi	a3, sp, 8
	mv	a0, s4
	call	epoll_ctl
	lui	a1, %hi(.L.str.13)
	addi	s1, a1, %lo(.L.str.13)
	mv	s0, a0
	mv	s3, s1
	mv	a4, s1
	bgez	a0, .LBB0_18
# %bb.17:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.12)
	addi	s3, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_18:
	lui	a0, %hi(.L.str.11)
	addi	s2, a0, %lo(.L.str.11)
	lui	a0, %hi(.L.str.15)
	addi	a1, a0, %lo(.L.str.15)
	mv	a0, s2
	mv	a2, s0
	mv	a3, s3
	call	printf
	lw	a2, 408(sp)
	sw	zero, 12(sp)
	sw	s5, 8(sp)
	sw	zero, 20(sp)
	li	a0, 2
	sw	a0, 16(sp)
	li	a1, 1
	addi	a3, sp, 8
	mv	a0, s4
	call	epoll_ctl
	mv	s0, a0
	mv	a4, s1
	bgez	a0, .LBB0_20
# %bb.19:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.12)
	addi	s1, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_20:
	lui	a0, %hi(.L.str.16)
	addi	a1, a0, %lo(.L.str.16)
	mv	a0, s2
	mv	a2, s0
	mv	a3, s1
	call	printf
	lw	a2, 156(sp)
	sw	zero, 12(sp)
	li	s5, 1
	sw	s5, 8(sp)
	sw	zero, 20(sp)
	sw	s5, 16(sp)
	li	a1, 3
	addi	a3, sp, 8
	mv	a0, s4
	call	epoll_ctl
	lui	a1, %hi(.L.str.13)
	addi	s1, a1, %lo(.L.str.13)
	mv	s0, a0
	mv	s3, s1
	mv	a4, s1
	bgez	a0, .LBB0_22
# %bb.21:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.12)
	addi	s3, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_22:
	lui	a0, %hi(.L.str.11)
	addi	s2, a0, %lo(.L.str.11)
	lui	a0, %hi(.L.str.17)
	addi	a1, a0, %lo(.L.str.17)
	mv	a0, s2
	mv	a2, s0
	mv	a3, s3
	call	printf
	sw	zero, 12(sp)
	sw	s5, 8(sp)
	sw	zero, 20(sp)
	sw	s5, 16(sp)
	li	a1, 1
	addi	a3, sp, 8
	mv	a0, s4
	mv	a2, s4
	call	epoll_ctl
	mv	s0, a0
	mv	a4, s1
	bgez	a0, .LBB0_24
# %bb.23:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.12)
	addi	s1, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_24:
	lui	a0, %hi(.L.str.18)
	addi	a1, a0, %lo(.L.str.18)
	mv	a0, s2
	mv	a2, s0
	mv	a3, s1
	call	printf
	sw	zero, 12(sp)
	li	s5, 1
	sw	s5, 8(sp)
	sw	zero, 20(sp)
	sw	s5, 16(sp)
	li	a1, 1
	li	a2, 99
	addi	a3, sp, 8
	mv	a0, s4
	call	epoll_ctl
	lui	a1, %hi(.L.str.13)
	addi	s1, a1, %lo(.L.str.13)
	mv	s0, a0
	mv	s2, s1
	mv	a4, s1
	bgez	a0, .LBB0_26
# %bb.25:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.12)
	addi	s2, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_26:
	lui	a0, %hi(.L.str.11)
	addi	s3, a0, %lo(.L.str.11)
	lui	a0, %hi(.L.str.19)
	addi	a1, a0, %lo(.L.str.19)
	mv	a0, s3
	mv	a2, s0
	mv	a3, s2
	call	printf
	lui	a0, %hi(.L.str.20)
	addi	a0, a0, %lo(.L.str.20)
	li	a1, 0
	call	memfd_create
	mv	s2, a0
	sw	zero, 12(sp)
	sw	s5, 8(sp)
	sw	zero, 20(sp)
	sw	s5, 16(sp)
	li	a1, 1
	addi	a3, sp, 8
	mv	a0, s4
	mv	a2, s2
	call	epoll_ctl
	mv	s0, a0
	mv	a4, s1
	bgez	a0, .LBB0_28
# %bb.27:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.12)
	addi	s1, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_28:
	lui	a0, %hi(.L.str.21)
	addi	a1, a0, %lo(.L.str.21)
	mv	a0, s3
	mv	a2, s0
	mv	a3, s1
	call	printf
	lw	a0, 152(sp)
	lw	a2, 408(sp)
	sw	zero, 12(sp)
	li	a1, 1
	sw	a1, 8(sp)
	sw	zero, 20(sp)
	sw	a1, 16(sp)
	li	a1, 1
	addi	a3, sp, 8
	call	epoll_ctl
	mv	s0, a0
	bltz	a0, .LBB0_30
# %bb.29:
	lui	a0, %hi(.L.str.13)
	addi	s1, a0, %lo(.L.str.13)
	mv	a4, s1
	j	.LBB0_31
.LBB0_30:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.12)
	addi	s1, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_31:
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
	lui	a1, %hi(.L.str.22)
	addi	a1, a1, %lo(.L.str.22)
	mv	a2, s0
	mv	a3, s1
	call	printf
	addi	a1, sp, 8
	li	a2, 8
	mv	a0, s4
	li	a3, 0
	call	epoll_wait
	mv	s0, a0
	lui	a0, %hi(.L.str.53)
	addi	s3, a0, %lo(.L.str.53)
	lui	a0, %hi(.L.str.23)
	addi	a1, a0, %lo(.L.str.23)
	mv	a0, s3
	mv	a2, s0
	call	printf
	blez	s0, .LBB0_34
# %bb.32:
	addi	s1, sp, 16
	slli	s0, s0, 4
	add	s5, s1, s0
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
.LBB0_33:                               # =>This Inner Loop Header: Depth=1
	lw	a3, 4(s1)
	lw	a2, 0(s1)
	lw	a4, -8(s1)
	mv	a0, s0
	call	printf
	addi	s1, s1, 16
	bne	s1, s5, .LBB0_33
.LBB0_34:
	li	a0, 10
	call	putchar
	lw	a0, 412(sp)
	lui	a1, %hi(.L.str.24)
	addi	a1, a1, %lo(.L.str.24)
	li	a2, 1
	call	write
	lw	a0, 156(sp)
	lui	a1, %hi(.L.str.25)
	addi	a1, a1, %lo(.L.str.25)
	li	a2, 1
	call	write
	addi	a1, sp, 8
	li	a2, 8
	mv	a0, s4
	li	a3, 0
	call	epoll_wait
	mv	s0, a0
	lui	a0, %hi(.L.str.26)
	addi	a1, a0, %lo(.L.str.26)
	mv	a0, s3
	mv	a2, s0
	call	printf
	blez	s0, .LBB0_37
# %bb.35:
	addi	s1, sp, 16
	slli	s0, s0, 4
	add	s3, s1, s0
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
.LBB0_36:                               # =>This Inner Loop Header: Depth=1
	lw	a3, 4(s1)
	lw	a2, 0(s1)
	lw	a4, -8(s1)
	mv	a0, s0
	call	printf
	addi	s1, s1, 16
	bne	s1, s3, .LBB0_36
.LBB0_37:
	li	a0, 10
	call	putchar
	addi	a1, sp, 8
	li	a2, 1
	mv	a0, s4
	li	a3, 0
	call	epoll_wait
	mv	s1, a0
	lui	a0, %hi(.L.str.53)
	addi	s3, a0, %lo(.L.str.53)
	lui	a0, %hi(.L.str.27)
	addi	a1, a0, %lo(.L.str.27)
	mv	a0, s3
	mv	a2, s1
	call	printf
	blez	s1, .LBB0_40
# %bb.38:
	addi	s0, sp, 16
	slli	s1, s1, 4
	add	s5, s0, s1
	lui	a0, %hi(.L.str.54)
	addi	s1, a0, %lo(.L.str.54)
.LBB0_39:                               # =>This Inner Loop Header: Depth=1
	lw	a3, 4(s0)
	lw	a2, 0(s0)
	lw	a4, -8(s0)
	mv	a0, s1
	call	printf
	addi	s0, s0, 16
	bne	s0, s5, .LBB0_39
.LBB0_40:
	li	a0, 10
	call	putchar
	addi	a1, sp, 8
	li	a2, 1
	mv	a0, s4
	li	a3, 0
	call	epoll_wait
	mv	s0, a0
	lui	a0, %hi(.L.str.28)
	addi	a1, a0, %lo(.L.str.28)
	mv	a0, s3
	mv	a2, s0
	call	printf
	blez	s0, .LBB0_43
# %bb.41:
	addi	s1, sp, 16
	slli	s0, s0, 4
	add	s3, s1, s0
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
.LBB0_42:                               # =>This Inner Loop Header: Depth=1
	lw	a3, 4(s1)
	lw	a2, 0(s1)
	lw	a4, -8(s1)
	mv	a0, s0
	call	printf
	addi	s1, s1, 16
	bne	s1, s3, .LBB0_42
.LBB0_43:
	li	a0, 10
	call	putchar
	addi	a1, sp, 8
	li	a2, 1
	mv	a0, s4
	li	a3, 0
	call	epoll_wait
	mv	s1, a0
	lui	a0, %hi(.L.str.53)
	addi	s3, a0, %lo(.L.str.53)
	lui	a0, %hi(.L.str.29)
	addi	a1, a0, %lo(.L.str.29)
	mv	a0, s3
	mv	a2, s1
	call	printf
	blez	s1, .LBB0_46
# %bb.44:
	addi	s0, sp, 16
	slli	s1, s1, 4
	add	s5, s0, s1
	lui	a0, %hi(.L.str.54)
	addi	s1, a0, %lo(.L.str.54)
.LBB0_45:                               # =>This Inner Loop Header: Depth=1
	lw	a3, 4(s0)
	lw	a2, 0(s0)
	lw	a4, -8(s0)
	mv	a0, s1
	call	printf
	addi	s0, s0, 16
	bne	s0, s5, .LBB0_45
.LBB0_46:
	li	a0, 10
	call	putchar
	lw	a0, 152(sp)
	addi	a1, sp, 280
	li	a2, 1
	call	read
	addi	a1, sp, 8
	li	a2, 8
	mv	a0, s4
	li	a3, 0
	call	epoll_wait
	mv	s0, a0
	lui	a0, %hi(.L.str.30)
	addi	a1, a0, %lo(.L.str.30)
	mv	a0, s3
	mv	a2, s0
	call	printf
	blez	s0, .LBB0_49
# %bb.47:
	addi	s1, sp, 16
	slli	s0, s0, 4
	add	s3, s1, s0
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
.LBB0_48:                               # =>This Inner Loop Header: Depth=1
	lw	a3, 4(s1)
	lw	a2, 0(s1)
	lw	a4, -8(s1)
	mv	a0, s0
	call	printf
	addi	s1, s1, 16
	bne	s1, s3, .LBB0_48
.LBB0_49:
	li	a0, 10
	call	putchar
	lw	a2, 408(sp)
	sw	zero, 12(sp)
	lui	a0, 524288
	addi	a0, a0, 1
	sw	a0, 8(sp)
	sw	zero, 20(sp)
	li	a0, 2
	sw	a0, 16(sp)
	li	a1, 3
	addi	a3, sp, 8
	mv	a0, s4
	call	epoll_ctl
	addi	a1, sp, 8
	li	a2, 8
	mv	a0, s4
	li	a3, 0
	call	epoll_wait
	mv	s1, a0
	lui	a0, %hi(.L.str.53)
	addi	s3, a0, %lo(.L.str.53)
	lui	a0, %hi(.L.str.31)
	addi	a1, a0, %lo(.L.str.31)
	mv	a0, s3
	mv	a2, s1
	call	printf
	blez	s1, .LBB0_52
# %bb.50:
	addi	s0, sp, 16
	slli	s1, s1, 4
	add	s5, s0, s1
	lui	a0, %hi(.L.str.54)
	addi	s1, a0, %lo(.L.str.54)
.LBB0_51:                               # =>This Inner Loop Header: Depth=1
	lw	a3, 4(s0)
	lw	a2, 0(s0)
	lw	a4, -8(s0)
	mv	a0, s1
	call	printf
	addi	s0, s0, 16
	bne	s0, s5, .LBB0_51
.LBB0_52:
	li	a0, 10
	call	putchar
	addi	a1, sp, 8
	li	a2, 8
	mv	a0, s4
	li	a3, 0
	call	epoll_wait
	mv	s0, a0
	lui	a0, %hi(.L.str.32)
	addi	a1, a0, %lo(.L.str.32)
	mv	a0, s3
	mv	a2, s0
	call	printf
	blez	s0, .LBB0_55
# %bb.53:
	addi	s1, sp, 16
	slli	s0, s0, 4
	add	s3, s1, s0
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
.LBB0_54:                               # =>This Inner Loop Header: Depth=1
	lw	a3, 4(s1)
	lw	a2, 0(s1)
	lw	a4, -8(s1)
	mv	a0, s0
	call	printf
	addi	s1, s1, 16
	bne	s1, s3, .LBB0_54
.LBB0_55:
	li	a0, 10
	call	putchar
	lw	a0, 412(sp)
	lui	a1, %hi(.L.str.33)
	addi	a1, a1, %lo(.L.str.33)
	li	a2, 1
	call	write
	addi	a1, sp, 8
	li	a2, 8
	mv	a0, s4
	li	a3, 0
	call	epoll_wait
	mv	s1, a0
	lui	a0, %hi(.L.str.53)
	addi	s3, a0, %lo(.L.str.53)
	lui	a0, %hi(.L.str.34)
	addi	a1, a0, %lo(.L.str.34)
	mv	a0, s3
	mv	a2, s1
	call	printf
	blez	s1, .LBB0_58
# %bb.56:
	addi	s0, sp, 16
	slli	s1, s1, 4
	add	s5, s0, s1
	lui	a0, %hi(.L.str.54)
	addi	s1, a0, %lo(.L.str.54)
.LBB0_57:                               # =>This Inner Loop Header: Depth=1
	lw	a3, 4(s0)
	lw	a2, 0(s0)
	lw	a4, -8(s0)
	mv	a0, s1
	call	printf
	addi	s0, s0, 16
	bne	s0, s5, .LBB0_57
.LBB0_58:
	li	a0, 10
	call	putchar
	addi	a1, sp, 8
	li	a2, 8
	mv	a0, s4
	li	a3, 0
	call	epoll_wait
	mv	s0, a0
	lui	a0, %hi(.L.str.35)
	addi	a1, a0, %lo(.L.str.35)
	mv	a0, s3
	mv	a2, s0
	call	printf
	blez	s0, .LBB0_61
# %bb.59:
	addi	s1, sp, 16
	slli	s0, s0, 4
	add	s3, s1, s0
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
.LBB0_60:                               # =>This Inner Loop Header: Depth=1
	lw	a3, 4(s1)
	lw	a2, 0(s1)
	lw	a4, -8(s1)
	mv	a0, s0
	call	printf
	addi	s1, s1, 16
	bne	s1, s3, .LBB0_60
.LBB0_61:
	li	a0, 10
	call	putchar
	lw	a2, 408(sp)
	sw	zero, 12(sp)
	lui	a0, 262144
	addi	a0, a0, 1
	sw	a0, 8(sp)
	sw	zero, 20(sp)
	li	a0, 3
	sw	a0, 16(sp)
	li	a1, 3
	addi	a3, sp, 8
	mv	a0, s4
	call	epoll_ctl
	addi	a1, sp, 8
	li	a2, 8
	mv	a0, s4
	li	a3, 0
	call	epoll_wait
	mv	s1, a0
	lui	a0, %hi(.L.str.53)
	addi	s3, a0, %lo(.L.str.53)
	lui	a0, %hi(.L.str.36)
	addi	a1, a0, %lo(.L.str.36)
	mv	a0, s3
	mv	a2, s1
	call	printf
	blez	s1, .LBB0_64
# %bb.62:
	addi	s0, sp, 16
	slli	s1, s1, 4
	add	s5, s0, s1
	lui	a0, %hi(.L.str.54)
	addi	s1, a0, %lo(.L.str.54)
.LBB0_63:                               # =>This Inner Loop Header: Depth=1
	lw	a3, 4(s0)
	lw	a2, 0(s0)
	lw	a4, -8(s0)
	mv	a0, s1
	call	printf
	addi	s0, s0, 16
	bne	s0, s5, .LBB0_63
.LBB0_64:
	li	a0, 10
	call	putchar
	addi	a1, sp, 8
	li	a2, 8
	mv	a0, s4
	li	a3, 0
	call	epoll_wait
	mv	s0, a0
	lui	a0, %hi(.L.str.37)
	addi	a1, a0, %lo(.L.str.37)
	mv	a0, s3
	mv	a2, s0
	call	printf
	blez	s0, .LBB0_67
# %bb.65:
	addi	s1, sp, 16
	slli	s0, s0, 4
	add	s3, s1, s0
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
.LBB0_66:                               # =>This Inner Loop Header: Depth=1
	lw	a3, 4(s1)
	lw	a2, 0(s1)
	lw	a4, -8(s1)
	mv	a0, s0
	call	printf
	addi	s1, s1, 16
	bne	s1, s3, .LBB0_66
.LBB0_67:
	li	a0, 10
	call	putchar
	lw	a2, 408(sp)
	sw	zero, 12(sp)
	lui	a0, 262144
	addi	a0, a0, 1
	sw	a0, 8(sp)
	sw	zero, 20(sp)
	li	a0, 4
	sw	a0, 16(sp)
	li	a1, 3
	addi	a3, sp, 8
	mv	a0, s4
	call	epoll_ctl
	addi	a1, sp, 8
	li	a2, 8
	mv	a0, s4
	li	a3, 0
	call	epoll_wait
	mv	s0, a0
	lui	a0, %hi(.L.str.53)
	addi	a0, a0, %lo(.L.str.53)
	lui	a1, %hi(.L.str.38)
	addi	a1, a1, %lo(.L.str.38)
	mv	a2, s0
	call	printf
	blez	s0, .LBB0_70
# %bb.68:
	addi	s1, sp, 16
	slli	s0, s0, 4
	add	s3, s1, s0
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
.LBB0_69:                               # =>This Inner Loop Header: Depth=1
	lw	a3, 4(s1)
	lw	a2, 0(s1)
	lw	a4, -8(s1)
	mv	a0, s0
	call	printf
	addi	s1, s1, 16
	bne	s1, s3, .LBB0_69
.LBB0_70:
	li	a0, 10
	call	putchar
	lw	a2, 408(sp)
	li	a1, 2
	mv	a0, s4
	li	a3, 0
	call	epoll_ctl
	mv	s0, a0
	bltz	a0, .LBB0_72
# %bb.71:
	lui	a0, %hi(.L.str.13)
	addi	s1, a0, %lo(.L.str.13)
	mv	a4, s1
	j	.LBB0_73
.LBB0_72:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.12)
	addi	s1, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_73:
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
	lui	a1, %hi(.L.str.39)
	addi	a1, a1, %lo(.L.str.39)
	mv	a2, s0
	mv	a3, s1
	call	printf
	lw	a2, 156(sp)
	sw	zero, 12(sp)
	lui	a0, 524288
	addi	a0, a0, 4
	sw	a0, 8(sp)
	sw	zero, 20(sp)
	li	a0, 5
	sw	a0, 16(sp)
	li	a1, 1
	addi	a3, sp, 8
	li	s1, 1
	mv	a0, s4
	call	epoll_ctl
	addi	a1, sp, 8
	li	a2, 8
	mv	a0, s4
	li	a3, 0
	call	epoll_wait
	mv	s3, a0
	lui	a0, %hi(.L.str.53)
	addi	a0, a0, %lo(.L.str.53)
	lui	a1, %hi(.L.str.40)
	addi	a1, a1, %lo(.L.str.40)
	mv	a2, s3
	call	printf
	blez	s3, .LBB0_76
# %bb.74:
	addi	s0, sp, 16
	slli	s3, s3, 4
	add	s5, s0, s3
	lui	a0, %hi(.L.str.54)
	addi	s3, a0, %lo(.L.str.54)
.LBB0_75:                               # =>This Inner Loop Header: Depth=1
	lw	a3, 4(s0)
	lw	a2, 0(s0)
	lw	a4, -8(s0)
	mv	a0, s3
	call	printf
	addi	s0, s0, 16
	bne	s0, s5, .LBB0_75
.LBB0_76:
	addi	s7, sp, 16
	li	a0, 10
	call	putchar
	lw	a0, 156(sp)
	slli	a2, s1, 11
	li	a1, 4
	call	fcntl
	lui	a0, %hi(_ZZL5pollsvE5block)
	addi	s0, a0, %lo(_ZZL5pollsvE5block)
.LBB0_77:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 156(sp)
	lui	a2, 1
	mv	a1, s0
	call	write
	addi	s1, s1, -1
	bgtz	a0, .LBB0_77
# %bb.78:
	neg	a1, s1
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	call	printf
	lw	a2, 152(sp)
	sw	zero, 20(sp)
	sw	zero, 16(sp)
	sw	zero, 12(sp)
	sw	zero, 8(sp)
	li	a1, 2
	addi	a3, sp, 8
	mv	a0, s4
	call	epoll_ctl
	addi	a1, sp, 8
	li	a2, 8
	mv	a0, s4
	li	a3, 0
	call	epoll_wait
	mv	s3, a0
	lui	a0, %hi(.L.str.53)
	addi	a0, a0, %lo(.L.str.53)
	lui	a1, %hi(.L.str.42)
	addi	a1, a1, %lo(.L.str.42)
	mv	a2, s3
	call	printf
	blez	s3, .LBB0_81
# %bb.79:
	addi	s0, sp, 16
	slli	s3, s3, 4
	add	s5, s0, s3
	lui	a0, %hi(.L.str.54)
	addi	s3, a0, %lo(.L.str.54)
.LBB0_80:                               # =>This Inner Loop Header: Depth=1
	lw	a3, 4(s0)
	lw	a2, 0(s0)
	lw	a4, -8(s0)
	mv	a0, s3
	call	printf
	addi	s0, s0, 16
	bne	s0, s5, .LBB0_80
.LBB0_81:
	li	a0, 10
	call	putchar
	beqz	s1, .LBB0_84
# %bb.82:
	lui	a0, %hi(_ZZL5pollsvE5block)
	addi	s0, a0, %lo(_ZZL5pollsvE5block)
.LBB0_83:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 152(sp)
	lui	a2, 1
	mv	a1, s0
	call	read
	addi	s1, s1, 1
	bnez	s1, .LBB0_83
.LBB0_84:
	addi	a1, sp, 8
	li	a2, 8
	mv	a0, s4
	li	a3, 0
	call	epoll_wait
	mv	s1, a0
	lui	a0, %hi(.L.str.53)
	addi	s3, a0, %lo(.L.str.53)
	lui	a0, %hi(.L.str.43)
	addi	a1, a0, %lo(.L.str.43)
	mv	a0, s3
	mv	a2, s1
	call	printf
	blez	s1, .LBB0_87
# %bb.85:
	addi	s0, sp, 16
	slli	s1, s1, 4
	add	s5, s0, s1
	lui	a0, %hi(.L.str.54)
	addi	s1, a0, %lo(.L.str.54)
.LBB0_86:                               # =>This Inner Loop Header: Depth=1
	lw	a3, 4(s0)
	lw	a2, 0(s0)
	lw	a4, -8(s0)
	mv	a0, s1
	call	printf
	addi	s0, s0, 16
	bne	s0, s5, .LBB0_86
.LBB0_87:
	li	a0, 10
	call	putchar
	lw	a0, 152(sp)
	call	close
	addi	a1, sp, 8
	li	a2, 8
	mv	a0, s4
	li	a3, 0
	call	epoll_wait
	mv	s0, a0
	lui	a0, %hi(.L.str.44)
	addi	a1, a0, %lo(.L.str.44)
	mv	a0, s3
	mv	a2, s0
	call	printf
	blez	s0, .LBB0_90
# %bb.88:
	addi	s1, sp, 16
	slli	s0, s0, 4
	add	s3, s1, s0
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
.LBB0_89:                               # =>This Inner Loop Header: Depth=1
	lw	a3, 4(s1)
	lw	a2, 0(s1)
	lw	a4, -8(s1)
	mv	a0, s0
	call	printf
	addi	s1, s1, 16
	bne	s1, s3, .LBB0_89
.LBB0_90:
	li	a0, 10
	call	putchar
	lw	a0, 156(sp)
	call	close
	addi	a1, sp, 8
	li	a2, 8
	mv	a0, s4
	li	a3, 0
	call	epoll_wait
	mv	s0, a0
	lui	a0, %hi(.L.str.53)
	addi	a0, a0, %lo(.L.str.53)
	lui	a1, %hi(.L.str.45)
	addi	a1, a1, %lo(.L.str.45)
	mv	a2, s0
	call	printf
	blez	s0, .LBB0_93
# %bb.91:
	addi	s1, sp, 16
	slli	s0, s0, 4
	add	s3, s1, s0
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
.LBB0_92:                               # =>This Inner Loop Header: Depth=1
	lw	a3, 4(s1)
	lw	a2, 0(s1)
	lw	a4, -8(s1)
	mv	a0, s0
	call	printf
	addi	s1, s1, 16
	bne	s1, s3, .LBB0_92
.LBB0_93:
	li	a0, 10
	call	putchar
	li	a0, 1
	li	s8, 1
	call	epoll_create
	mv	s3, a0
	lw	a2, 408(sp)
	sw	zero, 12(sp)
	lui	a0, 2
	addi	a0, a0, 1
	sw	a0, 8(sp)
	sw	zero, 20(sp)
	li	a0, 6
	sw	a0, 16(sp)
	li	a1, 1
	addi	a3, sp, 8
	mv	a0, s4
	call	epoll_ctl
	sw	zero, 12(sp)
	sw	s8, 8(sp)
	sw	zero, 20(sp)
	li	a0, 7
	sw	a0, 16(sp)
	li	a1, 1
	addi	a3, sp, 8
	mv	a0, s3
	mv	a2, s4
	call	epoll_ctl
	lui	a1, %hi(.L.str.13)
	addi	s1, a1, %lo(.L.str.13)
	mv	s0, a0
	mv	s6, s1
	mv	a4, s1
	bgez	a0, .LBB0_95
# %bb.94:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.12)
	addi	s6, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_95:
	lui	a0, %hi(.L.str.11)
	addi	s5, a0, %lo(.L.str.11)
	lui	a0, %hi(.L.str.46)
	addi	a1, a0, %lo(.L.str.46)
	mv	a0, s5
	mv	a2, s0
	mv	a3, s6
	call	printf
	sw	zero, 12(sp)
	sw	s8, 8(sp)
	sw	zero, 20(sp)
	li	a0, 8
	sw	a0, 16(sp)
	li	a1, 1
	addi	a3, sp, 8
	mv	a0, s4
	mv	a2, s3
	call	epoll_ctl
	mv	s0, a0
	mv	a4, s1
	bgez	a0, .LBB0_97
# %bb.96:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.12)
	addi	s1, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_97:
	lui	a0, %hi(.L.str.47)
	addi	a1, a0, %lo(.L.str.47)
	mv	a0, s5
	mv	a2, s0
	mv	a3, s1
	call	printf
	addi	a1, sp, 8
	li	a2, 8
	mv	a0, s3
	li	a3, 0
	call	epoll_wait
	mv	s1, a0
	lui	a0, %hi(.L.str.53)
	addi	s6, a0, %lo(.L.str.53)
	lui	a0, %hi(.L.str.48)
	addi	a1, a0, %lo(.L.str.48)
	mv	a0, s6
	mv	a2, s1
	call	printf
	blez	s1, .LBB0_100
# %bb.98:
	addi	s0, sp, 16
	slli	s1, s1, 4
	add	s5, s0, s1
	lui	a0, %hi(.L.str.54)
	addi	s1, a0, %lo(.L.str.54)
.LBB0_99:                               # =>This Inner Loop Header: Depth=1
	lw	a3, 4(s0)
	lw	a2, 0(s0)
	lw	a4, -8(s0)
	mv	a0, s1
	call	printf
	addi	s0, s0, 16
	bne	s0, s5, .LBB0_99
.LBB0_100:
	li	a0, 10
	call	putchar
	lw	a0, 408(sp)
	call	dup
	lw	a1, 408(sp)
	mv	s5, a0
	mv	a0, a1
	call	close
	addi	a1, sp, 8
	li	a2, 8
	mv	a0, s4
	li	a3, 0
	call	epoll_wait
	mv	s0, a0
	lui	a0, %hi(.L.str.49)
	addi	a1, a0, %lo(.L.str.49)
	mv	a0, s6
	mv	a2, s0
	call	printf
	blez	s0, .LBB0_103
# %bb.101:
	addi	s1, sp, 16
	slli	s0, s0, 4
	add	s6, s1, s0
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
.LBB0_102:                              # =>This Inner Loop Header: Depth=1
	lw	a3, 4(s1)
	lw	a2, 0(s1)
	lw	a4, -8(s1)
	mv	a0, s0
	call	printf
	addi	s1, s1, 16
	bne	s1, s6, .LBB0_102
.LBB0_103:
	li	a0, 10
	call	putchar
	mv	a0, s5
	call	close
	addi	a1, sp, 8
	li	a2, 8
	mv	a0, s4
	li	a3, 0
	call	epoll_wait
	mv	s0, a0
	lui	a0, %hi(.L.str.53)
	addi	a0, a0, %lo(.L.str.53)
	lui	a1, %hi(.L.str.50)
	addi	a1, a1, %lo(.L.str.50)
	mv	a2, s0
	call	printf
	blez	s0, .LBB0_106
# %bb.104:
	addi	s1, sp, 16
	slli	s0, s0, 4
	add	s5, s1, s0
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
.LBB0_105:                              # =>This Inner Loop Header: Depth=1
	lw	a3, 4(s1)
	lw	a2, 0(s1)
	lw	a4, -8(s1)
	mv	a0, s0
	call	printf
	addi	s1, s1, 16
	bne	s1, s5, .LBB0_105
.LBB0_106:
	li	a0, 10
	call	putchar
	mv	a0, s4
	li	a1, 0
	li	a2, 0
	li	a3, 0
	call	epoll_wait
	lui	a1, %hi(.L.str.13)
	addi	s0, a1, %lo(.L.str.13)
	mv	s1, a0
	mv	s6, s0
	mv	a4, s0
	bgez	a0, .LBB0_108
# %bb.107:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.12)
	addi	s6, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_108:
	lui	a0, %hi(.L.str.11)
	addi	s5, a0, %lo(.L.str.11)
	lui	a0, %hi(.L.str.51)
	addi	a1, a0, %lo(.L.str.51)
	mv	a0, s5
	mv	a2, s1
	mv	a3, s6
	call	printf
	li	a0, -1
	call	epoll_create
	mv	s1, a0
	mv	a4, s0
	bgez	a0, .LBB0_110
# %bb.109:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.12)
	addi	s0, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_110:
	lui	a0, %hi(.L.str.52)
	addi	a1, a0, %lo(.L.str.52)
	mv	a0, s5
	mv	a2, s1
	mv	a3, s0
	call	printf
	mv	a0, s3
	call	close
	mv	a0, s4
	call	close
	lw	a0, 412(sp)
	call	close
	mv	a0, s2
	call	close
	li	a0, 0
	call	epoll_create1
	mv	s2, a0
	lui	a0, 1
	addi	a1, a0, -2047
	li	a0, 1
	addi	a3, sp, 152
	li	s0, 1
	li	a2, 0
	call	socketpair
	lw	a2, 152(sp)
	sw	zero, 12(sp)
	lui	a0, 524290
	addi	a0, a0, 5
	sw	a0, 8(sp)
	sw	zero, 20(sp)
	sw	s0, 16(sp)
	li	a1, 1
	addi	a3, sp, 8
	mv	a0, s2
	call	epoll_ctl
	addi	a1, sp, 8
	li	a2, 8
	mv	a0, s2
	li	a3, 0
	call	epoll_wait
	mv	s0, a0
	lui	a0, %hi(.L.str.53)
	addi	s3, a0, %lo(.L.str.53)
	lui	a0, %hi(.L.str.55)
	addi	a1, a0, %lo(.L.str.55)
	mv	a0, s3
	mv	a2, s0
	call	printf
	blez	s0, .LBB0_113
# %bb.111:
	addi	s1, sp, 16
	slli	s0, s0, 4
	add	s4, s1, s0
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
.LBB0_112:                              # =>This Inner Loop Header: Depth=1
	lw	a3, 4(s1)
	lw	a2, 0(s1)
	lw	a4, -8(s1)
	mv	a0, s0
	call	printf
	addi	s1, s1, 16
	bne	s1, s4, .LBB0_112
.LBB0_113:
	li	a0, 10
	call	putchar
	lw	a0, 156(sp)
	lui	a1, %hi(.L.str.56)
	addi	a1, a1, %lo(.L.str.56)
	li	a2, 5
	call	write
	addi	a1, sp, 8
	li	a2, 8
	mv	a0, s2
	li	a3, 0
	call	epoll_wait
	mv	s0, a0
	lui	a0, %hi(.L.str.57)
	addi	a1, a0, %lo(.L.str.57)
	mv	a0, s3
	mv	a2, s0
	call	printf
	blez	s0, .LBB0_116
# %bb.114:
	addi	s1, sp, 16
	slli	s0, s0, 4
	add	s3, s1, s0
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
.LBB0_115:                              # =>This Inner Loop Header: Depth=1
	lw	a3, 4(s1)
	lw	a2, 0(s1)
	lw	a4, -8(s1)
	mv	a0, s0
	call	printf
	addi	s1, s1, 16
	bne	s1, s3, .LBB0_115
.LBB0_116:
	li	a0, 10
	call	putchar
	lw	a0, 156(sp)
	li	a1, 1
	call	shutdown
	addi	a1, sp, 8
	li	a2, 8
	mv	a0, s2
	li	a3, 0
	call	epoll_wait
	mv	s0, a0
	lui	a0, %hi(.L.str.53)
	addi	s3, a0, %lo(.L.str.53)
	lui	a0, %hi(.L.str.58)
	addi	a1, a0, %lo(.L.str.58)
	mv	a0, s3
	mv	a2, s0
	call	printf
	blez	s0, .LBB0_119
# %bb.117:
	addi	s1, sp, 16
	slli	s0, s0, 4
	add	s4, s1, s0
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
.LBB0_118:                              # =>This Inner Loop Header: Depth=1
	lw	a3, 4(s1)
	lw	a2, 0(s1)
	lw	a4, -8(s1)
	mv	a0, s0
	call	printf
	addi	s1, s1, 16
	bne	s1, s4, .LBB0_118
.LBB0_119:
	li	a0, 10
	call	putchar
	lw	a0, 156(sp)
	call	close
	addi	a1, sp, 8
	li	a2, 8
	mv	a0, s2
	li	a3, 0
	call	epoll_wait
	mv	s0, a0
	lui	a0, %hi(.L.str.19)
	addi	a1, a0, %lo(.L.str.19)
	mv	a0, s3
	mv	a2, s0
	call	printf
	blez	s0, .LBB0_122
# %bb.120:
	addi	s1, sp, 16
	slli	s0, s0, 4
	add	s3, s1, s0
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
.LBB0_121:                              # =>This Inner Loop Header: Depth=1
	lw	a3, 4(s1)
	lw	a2, 0(s1)
	lw	a4, -8(s1)
	mv	a0, s0
	call	printf
	addi	s1, s1, 16
	bne	s1, s3, .LBB0_121
.LBB0_122:
	li	a0, 10
	call	putchar
	lw	a0, 152(sp)
	call	close
	mv	a0, s2
	call	close
	li	a1, 1
	slli	a1, a1, 11
	li	a0, 1
	call	timerfd_create
	mv	s3, a0
	li	a0, 0
	call	epoll_create1
	mv	s2, a0
	sw	zero, 180(sp)
	sw	zero, 176(sp)
	sw	zero, 172(sp)
	sw	zero, 168(sp)
	sw	zero, 164(sp)
	sw	zero, 160(sp)
	sw	zero, 156(sp)
	sw	zero, 152(sp)
	sw	zero, 404(sp)
	sw	zero, 400(sp)
	addi	a1, sp, 400
	li	a2, 8
	mv	a0, s3
	call	read
	lui	a1, %hi(.L.str.13)
	addi	s1, a1, %lo(.L.str.13)
	mv	s0, a0
	mv	s5, s1
	mv	a4, s1
	bgez	a0, .LBB0_124
# %bb.123:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.12)
	addi	s5, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_124:
	lui	a0, %hi(.L.str.11)
	addi	s4, a0, %lo(.L.str.11)
	lui	a0, %hi(.L.str.59)
	addi	a1, a0, %lo(.L.str.59)
	mv	a0, s4
	mv	a2, s0
	mv	a3, s5
	call	printf
	lui	a0, 7324
	addi	a0, a0, 896
	sw	a0, 176(sp)
	lui	a0, 4883
	addi	a0, a0, -768
	sw	a0, 160(sp)
	addi	a2, sp, 152
	mv	a0, s3
	li	a1, 0
	li	a3, 0
	call	timerfd_settime
	mv	s0, a0
	mv	a4, s1
	bgez	a0, .LBB0_126
# %bb.125:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.12)
	addi	s1, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_126:
	lui	a0, %hi(.L.str.60)
	addi	a1, a0, %lo(.L.str.60)
	mv	a0, s4
	mv	a2, s0
	mv	a3, s1
	call	printf
	addi	a1, sp, 408
	mv	a0, s3
	call	timerfd_gettime
	lw	a0, 432(sp)
	lw	a2, 416(sp)
	sgtz	a1, a0
	lui	a0, %hi(.L.str.61)
	addi	a0, a0, %lo(.L.str.61)
	call	printf
	sw	zero, 12(sp)
	li	a0, 1
	sw	a0, 8(sp)
	sw	zero, 20(sp)
	li	a0, 9
	sw	a0, 16(sp)
	li	a1, 1
	addi	a3, sp, 8
	mv	a0, s2
	mv	a2, s3
	call	epoll_ctl
	addi	a1, sp, 8
	li	a2, 8
	mv	a0, s2
	li	a3, 0
	call	epoll_wait
	mv	s1, a0
	lui	a0, %hi(.L.str.53)
	addi	s4, a0, %lo(.L.str.53)
	lui	a0, %hi(.L.str.62)
	addi	a1, a0, %lo(.L.str.62)
	mv	a0, s4
	mv	a2, s1
	call	printf
	blez	s1, .LBB0_129
# %bb.127:
	addi	s0, sp, 16
	slli	s1, s1, 4
	add	s5, s0, s1
	lui	a0, %hi(.L.str.54)
	addi	s1, a0, %lo(.L.str.54)
.LBB0_128:                              # =>This Inner Loop Header: Depth=1
	lw	a3, 4(s0)
	lw	a2, 0(s0)
	lw	a4, -8(s0)
	mv	a0, s1
	call	printf
	addi	s0, s0, 16
	bne	s0, s5, .LBB0_128
.LBB0_129:
	li	a0, 10
	call	putchar
	addi	a1, sp, 8
	li	a2, 8
	li	a3, -1
	mv	a0, s2
	call	epoll_wait
	mv	s0, a0
	lui	a0, %hi(.L.str.63)
	addi	a1, a0, %lo(.L.str.63)
	mv	a0, s4
	mv	a2, s0
	call	printf
	blez	s0, .LBB0_132
# %bb.130:
	addi	s1, sp, 16
	slli	s0, s0, 4
	add	s4, s1, s0
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
.LBB0_131:                              # =>This Inner Loop Header: Depth=1
	lw	a3, 4(s1)
	lw	a2, 0(s1)
	lw	a4, -8(s1)
	mv	a0, s0
	call	printf
	addi	s1, s1, 16
	bne	s1, s4, .LBB0_131
.LBB0_132:
	addi	s5, sp, 168
	li	a0, 10
	call	putchar
	addi	a1, sp, 400
	li	a2, 8
	mv	a0, s3
	call	read
	mv	a1, a0
	lui	a0, %hi(.L.str.64)
	addi	a0, a0, %lo(.L.str.64)
	call	printf
	lw	a0, 404(sp)
	lw	a1, 400(sp)
	or	a0, a0, a1
	snez	a1, a0
	lui	a0, %hi(.L.str.65)
	addi	a0, a0, %lo(.L.str.65)
	call	printf
	lui	a0, 17
	addi	a0, a0, 368
	call	usleep
	addi	a1, sp, 400
	li	a2, 8
	mv	a0, s3
	call	read
	lw	a0, 404(sp)
	lw	a1, 400(sp)
	snez	a0, a0
	sltiu	a1, a1, 3
	xori	a1, a1, 1
	or	a1, a1, a0
	lui	a0, %hi(.L.str.66)
	addi	a0, a0, %lo(.L.str.66)
	call	printf
	sw	zero, 152(sp)
	sw	zero, 156(sp)
	sw	zero, 160(sp)
	sw	zero, 164(sp)
	sw	zero, 168(sp)
	sw	zero, 172(sp)
	sw	zero, 176(sp)
	sw	zero, 180(sp)
	addi	a2, sp, 152
	addi	a3, sp, 408
	mv	a0, s3
	li	a1, 0
	call	timerfd_settime
	lw	a1, 416(sp)
	lui	a0, %hi(.L.str.67)
	addi	a0, a0, %lo(.L.str.67)
	call	printf
	addi	a1, sp, 8
	li	a2, 8
	li	a3, 30
	mv	a0, s2
	call	epoll_wait
	mv	s0, a0
	lui	a0, %hi(.L.str.53)
	addi	a0, a0, %lo(.L.str.53)
	lui	a1, %hi(.L.str.68)
	addi	a1, a1, %lo(.L.str.68)
	mv	a2, s0
	call	printf
	blez	s0, .LBB0_135
# %bb.133:
	addi	s1, sp, 16
	slli	s0, s0, 4
	add	s4, s1, s0
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
.LBB0_134:                              # =>This Inner Loop Header: Depth=1
	lw	a3, 4(s1)
	lw	a2, 0(s1)
	lw	a4, -8(s1)
	mv	a0, s0
	call	printf
	addi	s1, s1, 16
	bne	s1, s4, .LBB0_134
.LBB0_135:
	li	a0, 10
	call	putchar
	li	a1, 4
	mv	a0, s3
	li	a2, 0
	call	fcntl
	li	a0, 1
	addi	a1, sp, 8
	call	clock_gettime
	lw	a0, 16(sp)
	lw	a1, 8(sp)
	lw	a2, 20(sp)
	sw	a0, 8(s5)
	lw	a3, 12(sp)
	sw	a1, 0(s5)
	sw	a2, 12(s5)
	lw	a0, 176(sp)
	sw	a3, 4(s5)
	lui	a1, 4883
	addi	a1, a1, -768
	add	a1, a1, a0
	lui	a2, 239258
	addi	a2, a2, -768
	sw	a1, 176(sp)
	blt	a0, a2, .LBB0_137
# %bb.136:
	lw	a1, 168(sp)
	lw	a2, 172(sp)
	addi	a1, a1, 1
	seqz	a3, a1
	add	a2, a2, a3
	sw	a1, 168(sp)
	sw	a2, 172(sp)
	lui	a1, 809318
	addi	a1, a1, 768
	add	a0, a0, a1
	sw	a0, 176(sp)
.LBB0_137:
	li	a1, 1
	addi	a2, sp, 152
	mv	a0, s3
	li	a3, 0
	call	timerfd_settime
	sw	zero, 404(sp)
	sw	zero, 400(sp)
	addi	a1, sp, 400
	li	a2, 8
	mv	a0, s3
	call	read
	mv	a1, a0
	lui	a0, %hi(.L.str.69)
	addi	a0, a0, %lo(.L.str.69)
	call	printf
	lw	a3, 404(sp)
	lw	a2, 400(sp)
	lui	a0, %hi(.L.str.70)
	addi	a0, a0, %lo(.L.str.70)
	call	printf
	li	a0, 0
	li	a1, 0
	call	timerfd_create
	mv	s4, a0
	addi	a1, sp, 8
	li	a0, 0
	call	clock_gettime
	lw	a0, 8(sp)
	lw	a1, 12(sp)
	lw	a2, 16(sp)
	lw	a3, 20(sp)
	sw	a0, 0(s5)
	sw	a1, 4(s5)
	sw	a2, 8(s5)
	sw	a3, 12(s5)
	li	a1, 1
	addi	a2, sp, 152
	mv	a0, s4
	li	a3, 0
	call	timerfd_settime
	addi	a1, sp, 400
	li	a2, 8
	mv	a0, s4
	call	read
	mv	a1, a0
	lui	a0, %hi(.L.str.71)
	addi	a0, a0, %lo(.L.str.71)
	call	printf
	li	a0, 3
	li	a1, 0
	call	timerfd_create
	lui	a1, %hi(.L.str.13)
	addi	s0, a1, %lo(.L.str.13)
	mv	s1, a0
	mv	s6, s0
	mv	a4, s0
	bgez	a0, .LBB0_139
# %bb.138:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.12)
	addi	s6, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_139:
	lui	a0, %hi(.L.str.11)
	addi	s5, a0, %lo(.L.str.11)
	lui	a0, %hi(.L.str.72)
	addi	a1, a0, %lo(.L.str.72)
	mv	a0, s5
	mv	a2, s1
	mv	a3, s6
	call	printf
	lui	a0, 244141
	addi	a0, a0, -1536
	sw	a0, 176(sp)
	addi	a2, sp, 152
	mv	a0, s4
	li	a1, 0
	li	a3, 0
	call	timerfd_settime
	mv	s1, a0
	mv	a4, s0
	bgez	a0, .LBB0_141
# %bb.140:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.12)
	addi	s0, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_141:
	lui	a0, %hi(.L.str.73)
	addi	a1, a0, %lo(.L.str.73)
	mv	a0, s5
	mv	a2, s1
	mv	a3, s0
	call	printf
	addi	a1, sp, 408
	mv	a0, s2
	call	timerfd_gettime
	lui	a1, %hi(.L.str.13)
	addi	s0, a1, %lo(.L.str.13)
	mv	s1, a0
	mv	s6, s0
	mv	a4, s0
	bgez	a0, .LBB0_143
# %bb.142:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.12)
	addi	s6, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_143:
	lui	a0, %hi(.L.str.11)
	addi	s5, a0, %lo(.L.str.11)
	lui	a0, %hi(.L.str.74)
	addi	a1, a0, %lo(.L.str.74)
	mv	a0, s5
	mv	a2, s1
	mv	a3, s6
	call	printf
	addi	a1, sp, 400
	li	a2, 8
	mv	a0, s4
	call	write
	mv	s1, a0
	mv	a4, s0
	bgez	a0, .LBB0_145
# %bb.144:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.12)
	addi	s0, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_145:
	lui	a0, %hi(.L.str.75)
	addi	a1, a0, %lo(.L.str.75)
	mv	a0, s5
	mv	a2, s1
	mv	a3, s0
	call	printf
	sw	zero, 292(sp)
	lui	a0, 244
	addi	a0, a0, 576
	sw	a0, 288(sp)
	sw	zero, 284(sp)
	sw	zero, 280(sp)
	addi	a1, sp, 344
	li	a2, 1
	addi	a3, sp, 280
	li	s5, 1
	mv	a0, s2
	li	a4, 0
	call	epoll_pwait2
	mv	s0, a0
	bltz	a0, .LBB0_147
# %bb.146:
	lui	a0, %hi(.L.str.13)
	addi	s1, a0, %lo(.L.str.13)
	mv	a4, s1
	j	.LBB0_148
.LBB0_147:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.12)
	addi	s1, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_148:
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
	lui	a1, %hi(.L.str.76)
	addi	a1, a1, %lo(.L.str.76)
	mv	a2, s0
	mv	a3, s1
	call	printf
	mv	a0, s4
	call	close
	mv	a0, s3
	call	close
	mv	a0, s2
	call	close
	li	a0, 0
	li	a1, 0
	call	eventfd
	lui	s2, %hi(_ZL4wake)
	sw	a0, %lo(_ZL4wake)(s2)
	li	a0, 0
	call	epoll_create1
	mv	s3, a0
	lw	a2, %lo(_ZL4wake)(s2)
	sw	zero, 12(sp)
	sw	s5, 8(sp)
	sw	zero, 20(sp)
	li	a0, 10
	sw	a0, 16(sp)
	li	a1, 1
	addi	a3, sp, 8
	mv	a0, s3
	call	epoll_ctl
	lui	a0, %hi(_ZL5otherPv)
	addi	a2, a0, %lo(_ZL5otherPv)
	addi	a0, sp, 280
	li	a1, 0
	li	a3, 0
	call	pthread_create
	addi	a1, sp, 8
	li	a2, 8
	li	a3, -1
	mv	a0, s3
	call	epoll_wait
	mv	s1, a0
	lui	a0, %hi(.L.str.53)
	addi	a0, a0, %lo(.L.str.53)
	lui	a1, %hi(.L.str.77)
	addi	a1, a1, %lo(.L.str.77)
	mv	a2, s1
	call	printf
	blez	s1, .LBB0_151
# %bb.149:
	addi	s0, sp, 16
	slli	s1, s1, 4
	add	s4, s0, s1
	lui	a0, %hi(.L.str.54)
	addi	s1, a0, %lo(.L.str.54)
.LBB0_150:                              # =>This Inner Loop Header: Depth=1
	lw	a3, 4(s0)
	lw	a2, 0(s0)
	lw	a4, -8(s0)
	mv	a0, s1
	call	printf
	addi	s0, s0, 16
	bne	s0, s4, .LBB0_150
.LBB0_151:
	li	a0, 10
	call	putchar
	lw	a0, 280(sp)
	li	a1, 0
	call	pthread_join
	lw	a0, %lo(_ZL4wake)(s2)
	addi	a1, sp, 408
	call	eventfd_read
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	call	fork
	beqz	a0, .LBB0_194
# %bb.152:
	addi	a1, sp, 8
	li	a2, 8
	li	a3, -1
	mv	a0, s3
	call	epoll_wait
	mv	s0, a0
	lui	a0, %hi(.L.str.53)
	addi	s2, a0, %lo(.L.str.53)
	lui	a0, %hi(.L.str.78)
	addi	a1, a0, %lo(.L.str.78)
	mv	a0, s2
	mv	a2, s0
	call	printf
	blez	s0, .LBB0_155
# %bb.153:
	slli	s0, s0, 4
	add	s1, s7, s0
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
.LBB0_154:                              # =>This Inner Loop Header: Depth=1
	lw	a3, 4(s7)
	lw	a2, 0(s7)
	lw	a4, -8(s7)
	mv	a0, s0
	call	printf
	addi	s7, s7, 16
	bne	s7, s1, .LBB0_154
.LBB0_155:
	li	a0, 10
	call	putchar
	li	a0, 0
	call	wait
	lui	s4, %hi(_ZL4wake)
	lw	a0, %lo(_ZL4wake)(s4)
	addi	a1, sp, 408
	call	eventfd_read
	lw	a3, 412(sp)
	lw	a2, 408(sp)
	lui	a0, %hi(.L.str.79)
	addi	a0, a0, %lo(.L.str.79)
	call	printf
	addi	a0, sp, 12
	li	a2, 136
	li	a1, 0
	call	memset
	lui	a0, %hi(_ZL7handleri)
	addi	a0, a0, %lo(_ZL7handleri)
	sw	a0, 8(sp)
	li	a0, 14
	addi	a1, sp, 8
	li	a2, 0
	call	sigaction
	lui	a0, 2
	addi	a0, a0, 1808
	li	a1, 0
	call	ualarm
	addi	a1, sp, 152
	li	a2, 8
	li	a3, -1
	mv	a0, s3
	call	epoll_wait
	mv	s0, a0
	lui	a0, %hi(.L.str.80)
	addi	a1, a0, %lo(.L.str.80)
	mv	a0, s2
	mv	a2, s0
	call	printf
	blez	s0, .LBB0_158
# %bb.156:
	addi	s1, sp, 160
	slli	s0, s0, 4
	add	s2, s1, s0
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
.LBB0_157:                              # =>This Inner Loop Header: Depth=1
	lw	a3, 4(s1)
	lw	a2, 0(s1)
	lw	a4, -8(s1)
	mv	a0, s0
	call	printf
	addi	s1, s1, 16
	bne	s1, s2, .LBB0_157
.LBB0_158:
	li	a0, 10
	call	putchar
	lui	a0, %hi(_ZL6caught)
	lw	s0, %lo(_ZL6caught)(a0)
	call	__errno_location
	mv	s2, a0
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.81)
	addi	a0, a0, %lo(.L.str.81)
	mv	a1, s0
	call	printf
	lw	a0, %lo(_ZL4wake)(s4)
	call	close
	mv	a0, s3
	call	close
	addi	a0, sp, 408
	li	a2, 64
	li	a1, 0
	call	memset
	lui	a0, %hi(.L.str.82)
	addi	a0, a0, %lo(.L.str.82)
	li	a1, 3
	call	memfd_create
	mv	s4, a0
	lui	a0, %hi(.L.str.83)
	addi	a0, a0, %lo(.L.str.83)
	li	a1, 0
	call	memfd_create
	mv	s3, a0
	addi	a0, sp, 400
	call	pipe
	lui	a0, %hi(.L.str.84)
	addi	a1, a0, %lo(.L.str.84)
	li	a2, 16
	mv	a0, s4
	call	write
	sw	zero, 396(sp)
	li	a0, 4
	sw	a0, 392(sp)
	addi	a2, sp, 392
	li	a3, 6
	mv	a0, s3
	mv	a1, s4
	call	sendfile64
	lui	a1, %hi(.L.str.13)
	addi	s6, a1, %lo(.L.str.13)
	mv	s0, a0
	mv	s1, s6
	mv	a4, s6
	bgez	a0, .LBB0_160
# %bb.159:
	lw	a0, 0(s2)
	lui	a1, %hi(.L.str.12)
	addi	s1, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_160:
	lui	a0, %hi(.L.str.11)
	addi	s5, a0, %lo(.L.str.11)
	lui	a0, %hi(.L.str.85)
	addi	a1, a0, %lo(.L.str.85)
	mv	a0, s5
	mv	a2, s0
	mv	a3, s1
	call	printf
	lw	s0, 392(sp)
	li	a3, 1
	mv	a0, s4
	li	a1, 0
	li	a2, 0
	call	lseek64
	mv	a2, a0
	lui	a0, %hi(.L.str.86)
	addi	a0, a0, %lo(.L.str.86)
	mv	a1, s0
	call	printf
	li	a1, 12
	mv	a0, s4
	li	a2, 0
	li	a3, 0
	call	lseek64
	lw	a0, 404(sp)
	li	a3, 100
	mv	a1, s4
	li	a2, 0
	call	sendfile64
	mv	s0, a0
	mv	a4, s6
	bgez	a0, .LBB0_162
# %bb.161:
	lw	a0, 0(s2)
	lui	a1, %hi(.L.str.12)
	addi	s6, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_162:
	lui	a0, %hi(.L.str.87)
	addi	a1, a0, %lo(.L.str.87)
	mv	a0, s5
	mv	a2, s0
	mv	a3, s6
	call	printf
	li	a3, 1
	mv	a0, s4
	li	a1, 0
	li	a2, 0
	call	lseek64
	mv	a1, a0
	lui	a0, %hi(.L.str.88)
	addi	a0, a0, %lo(.L.str.88)
	call	printf
	lw	a1, 400(sp)
	li	a3, 4
	mv	a0, s3
	li	a2, 0
	call	sendfile64
	lui	a1, %hi(.L.str.13)
	addi	s0, a1, %lo(.L.str.13)
	mv	s1, a0
	mv	s6, s0
	mv	a4, s0
	bgez	a0, .LBB0_164
# %bb.163:
	lw	a0, 0(s2)
	lui	a1, %hi(.L.str.12)
	addi	s6, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_164:
	lui	a0, %hi(.L.str.11)
	addi	s5, a0, %lo(.L.str.11)
	lui	a0, %hi(.L.str.89)
	addi	a1, a0, %lo(.L.str.89)
	mv	a0, s5
	mv	a2, s1
	mv	a3, s6
	call	printf
	addi	a0, sp, 384
	call	pipe
	lw	a0, 400(sp)
	lw	a1, 388(sp)
	li	a2, 100
	li	a3, 0
	call	tee
	mv	s1, a0
	mv	a4, s0
	bgez	a0, .LBB0_166
# %bb.165:
	lw	a0, 0(s2)
	lui	a1, %hi(.L.str.12)
	addi	s0, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_166:
	lui	a0, %hi(.L.str.90)
	addi	a1, a0, %lo(.L.str.90)
	mv	a0, s5
	mv	a2, s1
	mv	a3, s0
	call	printf
	lw	a0, 400(sp)
	sw	zero, 380(sp)
	li	a1, 1
	sw	a1, 376(sp)
	addi	a3, sp, 376
	li	a4, 100
	li	a1, 0
	mv	a2, s3
	li	a5, 0
	call	splice
	lui	a1, %hi(.L.str.13)
	addi	s0, a1, %lo(.L.str.13)
	mv	s1, a0
	mv	s6, s0
	mv	a4, s0
	bgez	a0, .LBB0_168
# %bb.167:
	lw	a0, 0(s2)
	lui	a1, %hi(.L.str.12)
	addi	s6, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_168:
	lui	a0, %hi(.L.str.11)
	addi	s5, a0, %lo(.L.str.11)
	lui	a0, %hi(.L.str.91)
	addi	a1, a0, %lo(.L.str.91)
	mv	a0, s5
	mv	a2, s1
	mv	a3, s6
	call	printf
	li	a4, 10
	mv	a0, s4
	li	a1, 0
	mv	a2, s3
	li	a3, 0
	li	a5, 0
	call	splice
	mv	s1, a0
	mv	a4, s0
	bgez	a0, .LBB0_170
# %bb.169:
	lw	a0, 0(s2)
	lui	a1, %hi(.L.str.12)
	addi	s0, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_170:
	lui	a0, %hi(.L.str.92)
	addi	a1, a0, %lo(.L.str.92)
	mv	a0, s5
	mv	a2, s1
	mv	a3, s0
	call	printf
	lw	a0, 384(sp)
	addi	a1, sp, 376
	li	a4, 10
	mv	a2, s3
	li	a3, 0
	li	a5, 0
	call	splice
	lui	a1, %hi(.L.str.13)
	addi	s0, a1, %lo(.L.str.13)
	mv	s1, a0
	mv	s6, s0
	mv	a4, s0
	bgez	a0, .LBB0_172
# %bb.171:
	lw	a0, 0(s2)
	lui	a1, %hi(.L.str.12)
	addi	s6, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_172:
	lui	a0, %hi(.L.str.11)
	addi	s5, a0, %lo(.L.str.11)
	lui	a0, %hi(.L.str.93)
	addi	a1, a0, %lo(.L.str.93)
	mv	a0, s5
	mv	a2, s1
	mv	a3, s6
	call	printf
	lw	a0, 400(sp)
	li	a4, 10
	li	a5, 2
	li	a1, 0
	mv	a2, s3
	li	a3, 0
	call	splice
	mv	s1, a0
	mv	a4, s0
	bgez	a0, .LBB0_174
# %bb.173:
	lw	a0, 0(s2)
	lui	a1, %hi(.L.str.12)
	addi	s0, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_174:
	lui	a0, %hi(.L.str.94)
	addi	a1, a0, %lo(.L.str.94)
	mv	a0, s5
	mv	a2, s1
	mv	a3, s0
	call	printf
	addi	a1, sp, 408
	li	a2, 63
	addi	s7, sp, 408
	mv	a0, s3
	li	a3, 0
	li	a4, 0
	call	pread64
	mv	a1, a0
	lui	a0, %hi(.L.str.64)
	addi	a0, a0, %lo(.L.str.64)
	call	printf
	lui	a0, %hi(.L.str.95)
	addi	a0, a0, %lo(.L.str.95)
	addi	a1, sp, 408
	call	printf
	sw	zero, 372(sp)
	sw	zero, 368(sp)
	sw	zero, 364(sp)
	li	a0, 6
	sw	a0, 360(sp)
	addi	a1, sp, 368
	addi	a3, sp, 360
	li	a4, 3
	li	s8, 3
	mv	a0, s4
	mv	a2, s3
	li	a5, 0
	call	copy_file_range
	lui	a1, %hi(.L.str.13)
	addi	s6, a1, %lo(.L.str.13)
	mv	s0, a0
	mv	s1, s6
	mv	a4, s6
	bgez	a0, .LBB0_176
# %bb.175:
	lw	a0, 0(s2)
	lui	a1, %hi(.L.str.12)
	addi	s1, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_176:
	lui	a0, %hi(.L.str.11)
	addi	s5, a0, %lo(.L.str.11)
	lui	a0, %hi(.L.str.96)
	addi	a1, a0, %lo(.L.str.96)
	mv	a0, s5
	mv	a2, s0
	mv	a3, s1
	call	printf
	lw	a1, 368(sp)
	lw	a2, 360(sp)
	lui	a0, %hi(.L.str.97)
	addi	a0, a0, %lo(.L.str.97)
	call	printf
	addi	a0, sp, 408
	li	a2, 64
	li	a1, 0
	call	memset
	addi	a1, sp, 408
	li	a2, 63
	mv	a0, s3
	li	a3, 0
	li	a4, 0
	call	pread64
	addi	a0, sp, 408
	call	puts
	sw	s7, 344(sp)
	li	a0, 2
	sw	a0, 348(sp)
	lw	a0, 404(sp)
	addi	a1, sp, 412
	sw	a1, 352(sp)
	sw	s8, 356(sp)
	addi	a1, sp, 344
	li	a2, 2
	li	a3, 0
	call	vmsplice
	mv	s0, a0
	mv	a4, s6
	bgez	a0, .LBB0_178
# %bb.177:
	lw	a0, 0(s2)
	lui	a1, %hi(.L.str.12)
	addi	s6, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_178:
	lui	a0, %hi(.L.str.98)
	addi	a1, a0, %lo(.L.str.98)
	mv	a0, s5
	mv	a2, s0
	mv	a3, s6
	call	printf
	addi	a0, sp, 280
	li	a2, 64
	li	a1, 0
	call	memset
	lw	a0, 400(sp)
	addi	a1, sp, 280
	li	a2, 63
	call	read
	addi	a0, sp, 280
	call	puts
	li	a1, 1034
	mv	a0, s4
	call	fcntl
	lui	a1, %hi(.L.str.13)
	addi	s0, a1, %lo(.L.str.13)
	mv	s1, a0
	mv	s6, s0
	mv	a4, s0
	bgez	a0, .LBB0_180
# %bb.179:
	lw	a0, 0(s2)
	lui	a1, %hi(.L.str.12)
	addi	s6, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_180:
	lui	a0, %hi(.L.str.11)
	addi	s5, a0, %lo(.L.str.11)
	lui	a0, %hi(.L.str.99)
	addi	a1, a0, %lo(.L.str.99)
	mv	a0, s5
	mv	a2, s1
	mv	a3, s6
	call	printf
	li	a1, 1033
	li	a2, 6
	mv	a0, s4
	call	fcntl
	mv	s1, a0
	mv	a4, s0
	bgez	a0, .LBB0_182
# %bb.181:
	lw	a0, 0(s2)
	lui	a1, %hi(.L.str.12)
	addi	s0, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_182:
	lui	a0, %hi(.L.str.100)
	addi	a1, a0, %lo(.L.str.100)
	mv	a0, s5
	mv	a2, s1
	mv	a3, s0
	call	printf
	li	a1, 100
	mv	a0, s4
	li	a2, 0
	call	ftruncate64
	lui	a1, %hi(.L.str.13)
	addi	s0, a1, %lo(.L.str.13)
	mv	s1, a0
	mv	s6, s0
	mv	a4, s0
	bgez	a0, .LBB0_184
# %bb.183:
	lw	a0, 0(s2)
	lui	a1, %hi(.L.str.12)
	addi	s6, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_184:
	lui	a0, %hi(.L.str.11)
	addi	s5, a0, %lo(.L.str.11)
	lui	a0, %hi(.L.str.101)
	addi	a1, a0, %lo(.L.str.101)
	mv	a0, s5
	mv	a2, s1
	mv	a3, s6
	call	printf
	li	a1, 1
	mv	a0, s4
	li	a2, 0
	call	ftruncate64
	mv	s1, a0
	mv	a4, s0
	bgez	a0, .LBB0_186
# %bb.185:
	lw	a0, 0(s2)
	lui	a1, %hi(.L.str.12)
	addi	s0, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_186:
	lui	a0, %hi(.L.str.102)
	addi	a1, a0, %lo(.L.str.102)
	mv	a0, s5
	mv	a2, s1
	mv	a3, s0
	call	printf
	lui	a0, %hi(.L.str.104)
	addi	a1, a0, %lo(.L.str.104)
	li	a2, 1
	mv	a0, s4
	li	a3, 0
	li	a4, 0
	call	pwrite64
	lui	a1, %hi(.L.str.13)
	addi	s0, a1, %lo(.L.str.13)
	mv	s1, a0
	mv	s5, s0
	mv	a4, s0
	bgez	a0, .LBB0_188
# %bb.187:
	lw	a0, 0(s2)
	lui	a1, %hi(.L.str.12)
	addi	s5, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_188:
	lui	a0, %hi(.L.str.11)
	addi	s4, a0, %lo(.L.str.11)
	lui	a0, %hi(.L.str.103)
	addi	a1, a0, %lo(.L.str.103)
	mv	a0, s4
	mv	a2, s1
	mv	a3, s5
	call	printf
	li	a1, 1033
	li	a2, 8
	mv	a0, s3
	call	fcntl
	mv	s1, a0
	mv	a4, s0
	bgez	a0, .LBB0_190
# %bb.189:
	lw	a0, 0(s2)
	lui	a1, %hi(.L.str.12)
	addi	s0, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_190:
	lui	a0, %hi(.L.str.105)
	addi	a1, a0, %lo(.L.str.105)
	mv	a0, s4
	mv	a2, s1
	mv	a3, s0
	call	printf
	addi	a0, sp, 8
	li	a2, 128
	addi	s3, sp, 8
	li	a1, 0
	call	memset
	addi	a0, sp, 152
	li	a2, 128
	addi	s4, sp, 152
	li	a1, 0
	call	memset
	lw	a0, 384(sp)
	srai	a1, a0, 31
	srli	a1, a1, 27
	add	a1, a1, a0
	srai	a1, a1, 5
	slli	a1, a1, 2
	add	a1, a1, s3
	lw	a2, 0(a1)
	li	a3, 1
	lw	a4, 400(sp)
	sll	a0, a3, a0
	or	a0, a0, a2
	sw	a0, 0(a1)
	sll	a0, a3, a4
	srai	a1, a4, 31
	srli	a1, a1, 27
	add	a1, a1, a4
	srai	a1, a1, 5
	lw	a2, 404(sp)
	slli	a1, a1, 2
	add	a1, a1, s3
	lw	a4, 0(a1)
	srai	a5, a2, 31
	srli	a5, a5, 27
	add	a5, a5, a2
	srai	a5, a5, 5
	slli	a5, a5, 2
	add	a5, a5, s4
	lw	s1, 0(a5)
	or	a0, a0, a4
	sw	a0, 0(a1)
	sll	a0, a3, a2
	or	a0, a0, s1
	sw	a0, 0(a5)
	li	a0, 64
	addi	a1, sp, 8
	addi	a2, sp, 152
	li	a3, 0
	li	a4, 0
	call	select
	mv	s0, a0
	bltz	a0, .LBB0_192
# %bb.191:
	lui	a0, %hi(.L.str.13)
	addi	s1, a0, %lo(.L.str.13)
	mv	a4, s1
	j	.LBB0_193
.LBB0_192:
	lw	a0, 0(s2)
	lui	a1, %hi(.L.str.12)
	addi	s1, a1, %lo(.L.str.12)
	call	strerror
	mv	a4, a0
.LBB0_193:
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
	lui	a1, %hi(.L.str.106)
	addi	a1, a1, %lo(.L.str.106)
	mv	a2, s0
	mv	a3, s1
	call	printf
	lw	a0, 384(sp)
	srai	a1, a0, 31
	srli	a1, a1, 27
	add	a1, a1, a0
	srai	a1, a1, 5
	slli	a1, a1, 2
	add	a1, a1, s3
	lw	a1, 0(a1)
	lw	a2, 400(sp)
	srl	a1, a1, a0
	srai	a0, a2, 31
	srli	a0, a0, 27
	add	a0, a0, a2
	srai	a0, a0, 5
	lw	a3, 404(sp)
	slli	a0, a0, 2
	add	a0, a0, s3
	lw	a0, 0(a0)
	srai	a4, a3, 31
	srli	a4, a4, 27
	add	a4, a4, a3
	srai	a4, a4, 5
	slli	a4, a4, 2
	add	a4, a4, s4
	lw	a4, 0(a4)
	andi	a1, a1, 1
	srl	a2, a0, a2
	andi	a2, a2, 1
	srl	a3, a4, a3
	andi	a3, a3, 1
	lui	a0, %hi(.L.str.107)
	addi	a0, a0, %lo(.L.str.107)
	call	printf
	li	a0, 0
	lw	ra, 508(sp)                     # 4-byte Folded Reload
	lw	s0, 504(sp)                     # 4-byte Folded Reload
	lw	s1, 500(sp)                     # 4-byte Folded Reload
	lw	s2, 496(sp)                     # 4-byte Folded Reload
	lw	s3, 492(sp)                     # 4-byte Folded Reload
	lw	s4, 488(sp)                     # 4-byte Folded Reload
	lw	s5, 484(sp)                     # 4-byte Folded Reload
	lw	s6, 480(sp)                     # 4-byte Folded Reload
	lw	s7, 476(sp)                     # 4-byte Folded Reload
	lw	s8, 472(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 512
	ret
.LBB0_194:
	lui	a0, %hi(_ZL4wake)
	lw	a0, %lo(_ZL4wake)(a0)
	li	a1, 11
	li	a2, 0
	call	eventfd_write
	li	a0, 0
	call	_exit
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL5otherPv
	.type	_ZL5otherPv,@function
_ZL5otherPv:                            # @_ZL5otherPv
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	lui	a0, 2
	addi	a0, a0, 1808
	call	usleep
	lui	a0, %hi(_ZL4wake)
	lw	a0, %lo(_ZL4wake)(a0)
	li	a1, 7
	li	a2, 0
	call	eventfd_write
	li	a0, 0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end1:
	.size	_ZL5otherPv, .Lfunc_end1-_ZL5otherPv
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL7handleri
	.type	_ZL7handleri,@function
_ZL7handleri:                           # @_ZL7handleri
# %bb.0:
	lui	a0, %hi(_ZL6caught)
	lw	a1, %lo(_ZL6caught)(a0)
	addi	a1, a1, 1
	sw	a1, %lo(_ZL6caught)(a0)
	ret
.Lfunc_end2:
	.size	_ZL7handleri, .Lfunc_end2-_ZL7handleri
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"read"
	.size	.L.str, 5

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"value %llu\n"
	.size	.L.str.1, 12

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"empty"
	.size	.L.str.2, 6

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"sum %llx\n"
	.size	.L.str.3, 10

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"most"
	.size	.L.str.4, 5

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"one more"
	.size	.L.str.5, 9

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"invalid"
	.size	.L.str.6, 8

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"short"
	.size	.L.str.7, 6

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"cloexec %d\n"
	.size	.L.str.8, 12

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"semaphore %d %llu\n"
	.size	.L.str.9, 19

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"bad flags"
	.size	.L.str.10, 10

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"%s: %ld%s%s\n"
	.size	.L.str.11, 13

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	" "
	.size	.L.str.12, 2

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.zero	1
	.size	.L.str.13, 1

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"add"
	.size	.L.str.14, 4

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"again"
	.size	.L.str.15, 6

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"second"
	.size	.L.str.16, 7

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"not there"
	.size	.L.str.17, 10

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"itself"
	.size	.L.str.18, 7

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"closed"
	.size	.L.str.19, 7

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"file"
	.size	.L.str.20, 5

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"a file"
	.size	.L.str.21, 7

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"not a poll"
	.size	.L.str.22, 11

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"nothing"
	.size	.L.str.23, 8

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"b"
	.size	.L.str.24, 2

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"a"
	.size	.L.str.25, 2

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	"both in order"
	.size	.L.str.26, 14

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"one at a time"
	.size	.L.str.27, 14

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	"the other"
	.size	.L.str.28, 10

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"the first again"
	.size	.L.str.29, 16

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"one left"
	.size	.L.str.30, 9

	.type	.L.str.31,@object               # @.str.31
.L.str.31:
	.asciz	"edge"
	.size	.L.str.31, 5

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	"no new edge"
	.size	.L.str.32, 12

	.type	.L.str.33,@object               # @.str.33
.L.str.33:
	.asciz	"c"
	.size	.L.str.33, 2

	.type	.L.str.34,@object               # @.str.34
.L.str.34:
	.asciz	"new edge"
	.size	.L.str.34, 9

	.type	.L.str.35,@object               # @.str.35
.L.str.35:
	.asciz	"told"
	.size	.L.str.35, 5

	.type	.L.str.36,@object               # @.str.36
.L.str.36:
	.asciz	"once"
	.size	.L.str.36, 5

	.type	.L.str.37,@object               # @.str.37
.L.str.37:
	.asciz	"not twice"
	.size	.L.str.37, 10

	.type	.L.str.38,@object               # @.str.38
.L.str.38:
	.asciz	"set again"
	.size	.L.str.38, 10

	.type	.L.str.39,@object               # @.str.39
.L.str.39:
	.asciz	"remove"
	.size	.L.str.39, 7

	.type	.L.str.40,@object               # @.str.40
.L.str.40:
	.asciz	"writable"
	.size	.L.str.40, 9

	.type	_ZZL5pollsvE5block,@object      # @_ZZL5pollsvE5block
	.local	_ZZL5pollsvE5block
	.comm	_ZZL5pollsvE5block,4096,1
	.type	.L.str.41,@object               # @.str.41
.L.str.41:
	.asciz	"blocks %d\n"
	.size	.L.str.41, 11

	.type	.L.str.42,@object               # @.str.42
.L.str.42:
	.asciz	"full"
	.size	.L.str.42, 5

	.type	.L.str.43,@object               # @.str.43
.L.str.43:
	.asciz	"room again"
	.size	.L.str.43, 11

	.type	.L.str.44,@object               # @.str.44
.L.str.44:
	.asciz	"nobody reads"
	.size	.L.str.44, 13

	.type	.L.str.45,@object               # @.str.45
.L.str.45:
	.asciz	"closed ones go"
	.size	.L.str.45, 15

	.type	.L.str.46,@object               # @.str.46
.L.str.46:
	.asciz	"nested"
	.size	.L.str.46, 7

	.type	.L.str.47,@object               # @.str.47
.L.str.47:
	.asciz	"a loop"
	.size	.L.str.47, 7

	.type	.L.str.48,@object               # @.str.48
.L.str.48:
	.asciz	"through two"
	.size	.L.str.48, 12

	.type	.L.str.49,@object               # @.str.49
.L.str.49:
	.asciz	"still open"
	.size	.L.str.49, 11

	.type	.L.str.50,@object               # @.str.50
.L.str.50:
	.asciz	"gone"
	.size	.L.str.50, 5

	.type	.L.str.51,@object               # @.str.51
.L.str.51:
	.asciz	"no room"
	.size	.L.str.51, 8

	.type	.L.str.52,@object               # @.str.52
.L.str.52:
	.asciz	"negative"
	.size	.L.str.52, 9

	.type	.L.str.53,@object               # @.str.53
.L.str.53:
	.asciz	"%s: %d"
	.size	.L.str.53, 7

	.type	.L.str.54,@object               # @.str.54
.L.str.54:
	.asciz	" %llx=%x"
	.size	.L.str.54, 9

	.type	.L.str.55,@object               # @.str.55
.L.str.55:
	.asciz	"fresh"
	.size	.L.str.55, 6

	.type	.L.str.56,@object               # @.str.56
.L.str.56:
	.asciz	"hello"
	.size	.L.str.56, 6

	.type	.L.str.57,@object               # @.str.57
.L.str.57:
	.asciz	"arrived"
	.size	.L.str.57, 8

	.type	.L.str.58,@object               # @.str.58
.L.str.58:
	.asciz	"half closed"
	.size	.L.str.58, 12

	.type	.L.str.59,@object               # @.str.59
.L.str.59:
	.asciz	"not set"
	.size	.L.str.59, 8

	.type	.L.str.60,@object               # @.str.60
.L.str.60:
	.asciz	"set"
	.size	.L.str.60, 4

	.type	.L.str.61,@object               # @.str.61
.L.str.61:
	.asciz	"left %d every %ld\n"
	.size	.L.str.61, 19

	.type	.L.str.62,@object               # @.str.62
.L.str.62:
	.asciz	"not yet"
	.size	.L.str.62, 8

	.type	.L.str.63,@object               # @.str.63
.L.str.63:
	.asciz	"timer"
	.size	.L.str.63, 6

	.type	.L.str.64,@object               # @.str.64
.L.str.64:
	.asciz	"read %ld"
	.size	.L.str.64, 9

	.type	.L.str.65,@object               # @.str.65
.L.str.65:
	.asciz	" %d\n"
	.size	.L.str.65, 5

	.type	.L.str.66,@object               # @.str.66
.L.str.66:
	.asciz	"missed %d\n"
	.size	.L.str.66, 11

	.type	.L.str.67,@object               # @.str.67
.L.str.67:
	.asciz	"was every %ld\n"
	.size	.L.str.67, 15

	.type	.L.str.68,@object               # @.str.68
.L.str.68:
	.asciz	"off"
	.size	.L.str.68, 4

	.type	.L.str.69,@object               # @.str.69
.L.str.69:
	.asciz	"waited %ld"
	.size	.L.str.69, 11

	.type	.L.str.70,@object               # @.str.70
.L.str.70:
	.asciz	" %llu\n"
	.size	.L.str.70, 7

	.type	.L.str.71,@object               # @.str.71
.L.str.71:
	.asciz	"past %ld\n"
	.size	.L.str.71, 10

	.type	.L.str.72,@object               # @.str.72
.L.str.72:
	.asciz	"bad clock"
	.size	.L.str.72, 10

	.type	.L.str.73,@object               # @.str.73
.L.str.73:
	.asciz	"bad time"
	.size	.L.str.73, 9

	.type	.L.str.74,@object               # @.str.74
.L.str.74:
	.asciz	"no timer"
	.size	.L.str.74, 9

	.type	.L.str.75,@object               # @.str.75
.L.str.75:
	.asciz	"write"
	.size	.L.str.75, 6

	.type	.L__const._ZL5timesv.most,@object # @__const._ZL5timesv.most
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	3, 0x0
.L__const._ZL5timesv.most:
	.quad	0                               # 0x0
	.word	1000000                         # 0xf4240
	.zero	4
	.size	.L__const._ZL5timesv.most, 16

	.type	.L.str.76,@object               # @.str.76
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.76:
	.asciz	"pwait2"
	.size	.L.str.76, 7

	.type	_ZL4wake,@object                # @_ZL4wake
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
_ZL4wake:
	.word	0                               # 0x0
	.size	_ZL4wake, 4

	.type	.L.str.77,@object               # @.str.77
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.77:
	.asciz	"a thread"
	.size	.L.str.77, 9

	.type	.L.str.78,@object               # @.str.78
.L.str.78:
	.asciz	"a process"
	.size	.L.str.78, 10

	.type	.L.str.79,@object               # @.str.79
.L.str.79:
	.asciz	"from it %llu\n"
	.size	.L.str.79, 14

	.type	.L.str.80,@object               # @.str.80
.L.str.80:
	.asciz	"a signal"
	.size	.L.str.80, 9

	.type	.L.str.81,@object               # @.str.81
.L.str.81:
	.asciz	"caught %d %s\n"
	.size	.L.str.81, 14

	.type	_ZL6caught,@object              # @_ZL6caught
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
_ZL6caught:
	.word	0                               # 0x0
	.size	_ZL6caught, 4

	.type	.L.str.82,@object               # @.str.82
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.82:
	.asciz	"from"
	.size	.L.str.82, 5

	.type	.L.str.83,@object               # @.str.83
.L.str.83:
	.asciz	"to"
	.size	.L.str.83, 3

	.type	.L.str.84,@object               # @.str.84
.L.str.84:
	.asciz	"0123456789abcdef"
	.size	.L.str.84, 17

	.type	.L.str.85,@object               # @.str.85
.L.str.85:
	.asciz	"sendfile"
	.size	.L.str.85, 9

	.type	.L.str.86,@object               # @.str.86
.L.str.86:
	.asciz	"offset %ld, own %ld\n"
	.size	.L.str.86, 21

	.type	.L.str.87,@object               # @.str.87
.L.str.87:
	.asciz	"its own"
	.size	.L.str.87, 8

	.type	.L.str.88,@object               # @.str.88
.L.str.88:
	.asciz	"own %ld\n"
	.size	.L.str.88, 9

	.type	.L.str.89,@object               # @.str.89
.L.str.89:
	.asciz	"from a pipe"
	.size	.L.str.89, 12

	.type	.L.str.90,@object               # @.str.90
.L.str.90:
	.asciz	"tee"
	.size	.L.str.90, 4

	.type	.L.str.91,@object               # @.str.91
.L.str.91:
	.asciz	"splice"
	.size	.L.str.91, 7

	.type	.L.str.92,@object               # @.str.92
.L.str.92:
	.asciz	"no pipe"
	.size	.L.str.92, 8

	.type	.L.str.93,@object               # @.str.93
.L.str.93:
	.asciz	"pipe offset"
	.size	.L.str.93, 12

	.type	.L.str.94,@object               # @.str.94
.L.str.94:
	.asciz	"splice none"
	.size	.L.str.94, 12

	.type	.L.str.95,@object               # @.str.95
.L.str.95:
	.asciz	" %s\n"
	.size	.L.str.95, 5

	.type	.L.str.96,@object               # @.str.96
.L.str.96:
	.asciz	"range"
	.size	.L.str.96, 6

	.type	.L.str.97,@object               # @.str.97
.L.str.97:
	.asciz	"offsets %ld %ld\n"
	.size	.L.str.97, 17

	.type	.L.str.98,@object               # @.str.98
.L.str.98:
	.asciz	"vmsplice"
	.size	.L.str.98, 9

	.type	.L.str.99,@object               # @.str.99
.L.str.99:
	.asciz	"seals"
	.size	.L.str.99, 6

	.type	.L.str.100,@object              # @.str.100
.L.str.100:
	.asciz	"seal"
	.size	.L.str.100, 5

	.type	.L.str.101,@object              # @.str.101
.L.str.101:
	.asciz	"grow"
	.size	.L.str.101, 5

	.type	.L.str.102,@object              # @.str.102
.L.str.102:
	.asciz	"shrink"
	.size	.L.str.102, 7

	.type	.L.str.103,@object              # @.str.103
.L.str.103:
	.asciz	"same"
	.size	.L.str.103, 5

	.type	.L.str.104,@object              # @.str.104
.L.str.104:
	.asciz	"Z"
	.size	.L.str.104, 2

	.type	.L.str.105,@object              # @.str.105
.L.str.105:
	.asciz	"sealed"
	.size	.L.str.105, 7

	.type	.L.str.106,@object              # @.str.106
.L.str.106:
	.asciz	"select"
	.size	.L.str.106, 7

	.type	.L.str.107,@object              # @.str.107
.L.str.107:
	.asciz	"%d %d %d\n"
	.size	.L.str.107, 10

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _ZL5otherPv
	.addrsig_sym _ZL7handleri
	.addrsig_sym _ZZL5pollsvE5block

	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"links.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -112
	sw	ra, 108(sp)                     # 4-byte Folded Spill
	sw	s0, 104(sp)                     # 4-byte Folded Spill
	sw	s1, 100(sp)                     # 4-byte Folded Spill
	sw	s2, 96(sp)                      # 4-byte Folded Spill
	sw	s3, 92(sp)                      # 4-byte Folded Spill
	li	s0, -1
	li	s1, 136
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	mv	a0, s0
	call	strerror
	call	puts
	addi	s0, s0, 1
	bne	s0, s1, .LBB0_1
# %bb.2:
	sb	zero, 24(sp)
	lui	a0, 361862
	addi	a0, a0, -1960
	sw	a0, 20(sp)
	lui	a0, 361863
	addi	a0, a0, 875
	sw	a0, 16(sp)
	lui	a0, 452247
	addi	a0, a0, -977
	sw	a0, 12(sp)
	lui	a0, 460503
	addi	a0, a0, 1071
	sw	a0, 8(sp)
	lui	a0, 739
	addi	a0, a0, -466
	sw	a0, 4(sp)
	addi	a0, sp, 8
	call	mkdtemp
	li	s0, 1
	bnez	a0, .LBB0_3
	j	.LBB0_113
.LBB0_3:
	addi	a0, sp, 8
	call	chdir
	bgez	a0, .LBB0_4
	j	.LBB0_113
.LBB0_4:
	lui	a0, %hi(base)
	addi	a0, a0, %lo(base)
	lui	a1, 1
	call	getcwd
	bnez	a0, .LBB0_5
	j	.LBB0_113
.LBB0_5:
	lui	a0, %hi(.L.str)
	addi	s0, a0, %lo(.L.str)
	lui	a0, %hi(.L.str.77)
	addi	a1, a0, %lo(.L.str.77)
	mv	a0, s0
	call	fopen
	beqz	a0, .LBB0_7
# %bb.6:
	mv	s1, a0
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	li	a1, 5
	li	a2, 1
	mv	a3, s1
	call	fwrite
	mv	a0, s1
	call	fclose
	j	.LBB0_8
.LBB0_7:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a3, a0
	lui	a0, %hi(.L.str.78)
	addi	a0, a0, %lo(.L.str.78)
	li	a2, -1
	mv	a1, s0
	call	printf
.LBB0_8:
	lui	a0, %hi(.L.str)
	addi	s3, a0, %lo(.L.str)
	lui	a0, %hi(.L.str.3)
	addi	s0, a0, %lo(.L.str.3)
	mv	a0, s3
	mv	a1, s0
	call	link
	lui	a1, %hi(.L.str.19)
	addi	s2, a1, %lo(.L.str.19)
	mv	a2, a0
	mv	a3, s2
	bgez	a0, .LBB0_10
# %bb.9:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a3, a0
	li	a2, -1
.LBB0_10:
	lui	a0, %hi(.L.str.78)
	addi	s1, a0, %lo(.L.str.78)
	lui	a0, %hi(.L.str.2)
	addi	a1, a0, %lo(.L.str.2)
	mv	a0, s1
	call	printf
	mv	a0, s3
	mv	a1, s0
	call	link
	mv	a2, a0
	bgez	a0, .LBB0_12
# %bb.11:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	s2, a0
	li	a2, -1
.LBB0_12:
	lui	a0, %hi(.L.str.4)
	addi	a1, a0, %lo(.L.str.4)
	mv	a0, s1
	mv	a3, s2
	call	printf
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	call	kind
	lui	a0, %hi(.L.str.3)
	addi	s0, a0, %lo(.L.str.3)
	lui	a0, %hi(.L.str.77)
	addi	a1, a0, %lo(.L.str.77)
	mv	a0, s0
	call	fopen
	beqz	a0, .LBB0_14
# %bb.13:
	mv	s1, a0
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	li	a1, 6
	li	a2, 1
	mv	a3, s1
	call	fwrite
	mv	a0, s1
	call	fclose
	j	.LBB0_15
.LBB0_14:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a3, a0
	lui	a0, %hi(.L.str.78)
	addi	a0, a0, %lo(.L.str.78)
	li	a2, -1
	mv	a1, s0
	call	printf
.LBB0_15:
	lui	a0, %hi(.L.str)
	addi	s1, a0, %lo(.L.str)
	mv	a0, s1
	call	get
	mv	a0, s1
	call	unlink
	lui	a1, %hi(.L.str.19)
	addi	s2, a1, %lo(.L.str.19)
	mv	a2, a0
	mv	a3, s2
	bgez	a0, .LBB0_17
# %bb.16:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a3, a0
	li	a2, -1
.LBB0_17:
	lui	a0, %hi(.L.str.78)
	addi	s3, a0, %lo(.L.str.78)
	lui	a0, %hi(.L.str.6)
	addi	a1, a0, %lo(.L.str.6)
	mv	a0, s3
	call	printf
	lui	a0, %hi(.L.str.3)
	addi	s0, a0, %lo(.L.str.3)
	mv	a0, s0
	call	kind
	mv	a0, s0
	call	get
	lui	a0, %hi(.L.str.8)
	addi	a1, a0, %lo(.L.str.8)
	mv	a0, s1
	call	link
	mv	a2, a0
	bgez	a0, .LBB0_19
# %bb.18:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	s2, a0
	li	a2, -1
.LBB0_19:
	lui	a0, %hi(.L.str.7)
	addi	a1, a0, %lo(.L.str.7)
	mv	a0, s3
	mv	a3, s2
	call	printf
	lui	a0, %hi(.L.str.9)
	addi	s0, a0, %lo(.L.str.9)
	li	a1, 493
	mv	a0, s0
	call	mkdir
	lui	a0, %hi(.L.str.11)
	addi	a1, a0, %lo(.L.str.11)
	mv	a0, s0
	call	link
	lui	a1, %hi(.L.str.19)
	addi	s2, a1, %lo(.L.str.19)
	mv	a2, a0
	mv	a3, s2
	bgez	a0, .LBB0_21
# %bb.20:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a3, a0
	li	a2, -1
.LBB0_21:
	lui	a0, %hi(.L.str.78)
	addi	s3, a0, %lo(.L.str.78)
	lui	a0, %hi(.L.str.10)
	addi	a1, a0, %lo(.L.str.10)
	mv	a0, s3
	call	printf
	lui	a0, %hi(.L.str.3)
	addi	s0, a0, %lo(.L.str.3)
	lui	a0, %hi(.L.str.13)
	addi	s1, a0, %lo(.L.str.13)
	li	a0, -100
	li	a2, -100
	mv	a1, s0
	mv	a3, s1
	li	a4, 0
	call	linkat
	mv	a2, a0
	bgez	a0, .LBB0_23
# %bb.22:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	s2, a0
	li	a2, -1
.LBB0_23:
	lui	a0, %hi(.L.str.12)
	addi	a1, a0, %lo(.L.str.12)
	mv	a0, s3
	mv	a3, s2
	call	printf
	mv	a0, s0
	mv	a1, s1
	call	rename
	lui	a1, %hi(.L.str.19)
	addi	s2, a1, %lo(.L.str.19)
	mv	a2, a0
	mv	a3, s2
	bgez	a0, .LBB0_25
# %bb.24:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a3, a0
	li	a2, -1
.LBB0_25:
	lui	a0, %hi(.L.str.78)
	addi	s3, a0, %lo(.L.str.78)
	lui	a0, %hi(.L.str.14)
	addi	a1, a0, %lo(.L.str.14)
	mv	a0, s3
	call	printf
	lui	a0, %hi(.L.str.3)
	addi	s0, a0, %lo(.L.str.3)
	mv	a0, s0
	call	kind
	lui	a0, %hi(.L.str.16)
	addi	s1, a0, %lo(.L.str.16)
	mv	a0, s0
	mv	a1, s1
	call	symlink
	mv	a2, a0
	bgez	a0, .LBB0_27
# %bb.26:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	s2, a0
	li	a2, -1
.LBB0_27:
	lui	a0, %hi(.L.str.15)
	addi	a1, a0, %lo(.L.str.15)
	mv	a0, s3
	mv	a3, s2
	call	printf
	mv	a0, s0
	mv	a1, s1
	call	symlink
	lui	a1, %hi(.L.str.19)
	addi	s0, a1, %lo(.L.str.19)
	mv	a2, a0
	mv	a3, s0
	bgez	a0, .LBB0_29
# %bb.28:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a3, a0
	li	a2, -1
.LBB0_29:
	lui	a0, %hi(.L.str.78)
	addi	s1, a0, %lo(.L.str.78)
	lui	a0, %hi(.L.str.17)
	addi	a1, a0, %lo(.L.str.17)
	mv	a0, s1
	call	printf
	lui	a0, %hi(.L.str.20)
	addi	a1, a0, %lo(.L.str.20)
	mv	a0, s0
	call	symlink
	mv	a2, a0
	bgez	a0, .LBB0_31
# %bb.30:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	s0, a0
	li	a2, -1
.LBB0_31:
	lui	a0, %hi(.L.str.18)
	addi	a1, a0, %lo(.L.str.18)
	mv	a0, s1
	mv	a3, s0
	call	printf
	lui	a0, %hi(.L.str.9)
	addi	a0, a0, %lo(.L.str.9)
	lui	a1, %hi(.L.str.22)
	addi	a1, a1, %lo(.L.str.22)
	call	symlink
	lui	a1, %hi(.L.str.19)
	addi	s0, a1, %lo(.L.str.19)
	mv	a2, a0
	mv	a3, s0
	bgez	a0, .LBB0_33
# %bb.32:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a3, a0
	li	a2, -1
.LBB0_33:
	lui	a0, %hi(.L.str.78)
	addi	s1, a0, %lo(.L.str.78)
	lui	a0, %hi(.L.str.21)
	addi	a1, a0, %lo(.L.str.21)
	mv	a0, s1
	call	printf
	lui	a0, %hi(.L.str.24)
	addi	a0, a0, %lo(.L.str.24)
	lui	a1, %hi(.L.str.25)
	addi	a1, a1, %lo(.L.str.25)
	call	symlink
	mv	a2, a0
	bgez	a0, .LBB0_35
# %bb.34:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	s0, a0
	li	a2, -1
.LBB0_35:
	lui	a0, %hi(.L.str.23)
	addi	a1, a0, %lo(.L.str.23)
	mv	a0, s1
	mv	a3, s0
	call	printf
	lui	a0, %hi(.L.str.27)
	addi	a0, a0, %lo(.L.str.27)
	mv	a1, a0
	call	symlink
	lui	a1, %hi(.L.str.19)
	addi	s0, a1, %lo(.L.str.19)
	mv	a2, a0
	mv	a3, s0
	bgez	a0, .LBB0_37
# %bb.36:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a3, a0
	li	a2, -1
.LBB0_37:
	lui	a0, %hi(.L.str.78)
	addi	s1, a0, %lo(.L.str.78)
	lui	a0, %hi(.L.str.26)
	addi	a1, a0, %lo(.L.str.26)
	mv	a0, s1
	call	printf
	lui	a0, %hi(.L.str.29)
	addi	a0, a0, %lo(.L.str.29)
	lui	a1, %hi(.L.str.30)
	addi	s2, a1, %lo(.L.str.30)
	mv	a1, s2
	call	symlink
	mv	a2, a0
	bgez	a0, .LBB0_39
# %bb.38:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	s0, a0
	li	a2, -1
.LBB0_39:
	lui	a0, %hi(.L.str.28)
	addi	a1, a0, %lo(.L.str.28)
	mv	a0, s1
	mv	a3, s0
	call	printf
	lui	a0, %hi(.L.str.16)
	addi	s0, a0, %lo(.L.str.16)
	mv	a0, s0
	call	kind
	lui	a0, %hi(.L.str.22)
	addi	a0, a0, %lo(.L.str.22)
	call	kind
	lui	a0, %hi(.L.str.31)
	addi	a0, a0, %lo(.L.str.31)
	call	kind
	lui	a0, %hi(.L.str.25)
	addi	a0, a0, %lo(.L.str.25)
	call	kind
	lui	a0, %hi(.L.str.27)
	addi	s1, a0, %lo(.L.str.27)
	mv	a0, s1
	call	kind
	mv	a0, s2
	call	kind
	mv	a0, s0
	call	get
	lui	a0, %hi(.L.str.32)
	addi	a0, a0, %lo(.L.str.32)
	call	get
	lui	a0, %hi(.L.str.33)
	addi	a0, a0, %lo(.L.str.33)
	call	get
	mv	a0, s1
	call	get
	mv	a0, s2
	call	get
	addi	a1, sp, 28
	li	a2, 64
	mv	a0, s0
	call	readlink
	bltz	a0, .LBB0_41
# %bb.40:
	mv	a2, a0
	lui	a0, %hi(.L.str.84)
	addi	a0, a0, %lo(.L.str.84)
	addi	a3, sp, 28
	j	.LBB0_42
.LBB0_41:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a3, a0
	lui	a0, %hi(.L.str.78)
	addi	a0, a0, %lo(.L.str.78)
	li	a2, -1
.LBB0_42:
	mv	a1, s0
	call	printf
	lui	a0, %hi(.L.str.22)
	addi	s0, a0, %lo(.L.str.22)
	addi	a1, sp, 28
	li	a2, 64
	mv	a0, s0
	call	readlink
	bltz	a0, .LBB0_44
# %bb.43:
	mv	a2, a0
	lui	a0, %hi(.L.str.84)
	addi	a0, a0, %lo(.L.str.84)
	addi	a3, sp, 28
	j	.LBB0_45
.LBB0_44:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a3, a0
	lui	a0, %hi(.L.str.78)
	addi	a0, a0, %lo(.L.str.78)
	li	a2, -1
.LBB0_45:
	mv	a1, s0
	call	printf
	lui	a0, %hi(.L.str.25)
	addi	s0, a0, %lo(.L.str.25)
	addi	a1, sp, 28
	li	a2, 64
	mv	a0, s0
	call	readlink
	bltz	a0, .LBB0_47
# %bb.46:
	mv	a2, a0
	lui	a0, %hi(.L.str.84)
	addi	a0, a0, %lo(.L.str.84)
	addi	a3, sp, 28
	j	.LBB0_48
.LBB0_47:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a3, a0
	lui	a0, %hi(.L.str.78)
	addi	a0, a0, %lo(.L.str.78)
	li	a2, -1
.LBB0_48:
	mv	a1, s0
	call	printf
	lui	a0, %hi(.L.str.3)
	addi	s0, a0, %lo(.L.str.3)
	addi	a1, sp, 28
	li	a2, 64
	mv	a0, s0
	call	readlink
	bltz	a0, .LBB0_50
# %bb.49:
	mv	a2, a0
	lui	a0, %hi(.L.str.84)
	addi	a0, a0, %lo(.L.str.84)
	addi	a3, sp, 28
	j	.LBB0_51
.LBB0_50:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a3, a0
	lui	a0, %hi(.L.str.78)
	addi	a0, a0, %lo(.L.str.78)
	li	a2, -1
.LBB0_51:
	mv	a1, s0
	call	printf
	lui	a0, %hi(.L.str.31)
	addi	s0, a0, %lo(.L.str.31)
	addi	a1, sp, 28
	li	a2, 64
	mv	a0, s0
	call	readlink
	bltz	a0, .LBB0_53
# %bb.52:
	mv	a2, a0
	lui	a0, %hi(.L.str.84)
	addi	a0, a0, %lo(.L.str.84)
	addi	a3, sp, 28
	j	.LBB0_54
.LBB0_53:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a3, a0
	lui	a0, %hi(.L.str.78)
	addi	a0, a0, %lo(.L.str.78)
	li	a2, -1
.LBB0_54:
	mv	a1, s0
	call	printf
	lui	a0, %hi(.L.str.34)
	addi	s0, a0, %lo(.L.str.34)
	addi	a1, sp, 28
	li	a2, 64
	mv	a0, s0
	call	readlink
	bltz	a0, .LBB0_56
# %bb.55:
	mv	a2, a0
	lui	a0, %hi(.L.str.84)
	addi	a0, a0, %lo(.L.str.84)
	addi	a3, sp, 28
	j	.LBB0_57
.LBB0_56:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a3, a0
	lui	a0, %hi(.L.str.78)
	addi	a0, a0, %lo(.L.str.78)
	li	a2, -1
.LBB0_57:
	mv	a1, s0
	call	printf
	lui	a0, %hi(.L.str.25)
	addi	s1, a0, %lo(.L.str.25)
	addi	a1, sp, 4
	li	a2, 3
	mv	a0, s1
	call	readlink
	lui	a1, %hi(.L.str.19)
	addi	s2, a1, %lo(.L.str.19)
	mv	a2, a0
	mv	a3, s2
	bgez	a0, .LBB0_59
# %bb.58:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a3, a0
	li	a2, -1
.LBB0_59:
	lui	a0, %hi(.L.str.78)
	addi	s0, a0, %lo(.L.str.78)
	lui	a0, %hi(.L.str.35)
	addi	a1, a0, %lo(.L.str.35)
	mv	a0, s0
	call	printf
	addi	a0, sp, 4
	call	puts
	addi	a1, sp, 4
	mv	a0, s1
	li	a2, 0
	call	readlink
	mv	a2, a0
	bgez	a0, .LBB0_61
# %bb.60:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	s2, a0
	li	a2, -1
.LBB0_61:
	lui	a0, %hi(.L.str.36)
	addi	a1, a0, %lo(.L.str.36)
	mv	a0, s0
	mv	a3, s2
	call	printf
	lui	a0, %hi(.L.str.16)
	addi	s0, a0, %lo(.L.str.16)
	mv	a0, s0
	call	where
	lui	a0, %hi(.L.str.33)
	addi	a0, a0, %lo(.L.str.33)
	call	where
	lui	a0, %hi(.L.str.37)
	addi	a0, a0, %lo(.L.str.37)
	call	where
	lui	a0, %hi(.L.str.27)
	addi	a0, a0, %lo(.L.str.27)
	call	where
	lui	a0, %hi(.L.str.30)
	addi	a0, a0, %lo(.L.str.30)
	call	where
	lui	a0, %hi(.L.str.38)
	addi	a0, a0, %lo(.L.str.38)
	call	where
	lui	a0, %hi(.L.str.39)
	addi	a0, a0, %lo(.L.str.39)
	call	where
	lui	a0, %hi(.L.str.40)
	addi	a0, a0, %lo(.L.str.40)
	call	where
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	call	where
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	call	where
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	where
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	call	where
	lui	a0, %hi(.L.str.77)
	addi	a1, a0, %lo(.L.str.77)
	mv	a0, s0
	call	fopen
	beqz	a0, .LBB0_63
# %bb.62:
	mv	s1, a0
	lui	a0, %hi(.L.str.44)
	addi	a0, a0, %lo(.L.str.44)
	li	a1, 5
	li	a2, 1
	mv	a3, s1
	call	fwrite
	mv	a0, s1
	call	fclose
	j	.LBB0_64
.LBB0_63:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a3, a0
	lui	a0, %hi(.L.str.78)
	addi	a0, a0, %lo(.L.str.78)
	li	a2, -1
	mv	a1, s0
	call	printf
.LBB0_64:
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	call	get
	lui	a0, %hi(.L.str.30)
	addi	s0, a0, %lo(.L.str.30)
	li	a1, 193
	li	a2, 420
	mv	a0, s0
	call	open
	bltz	a0, .LBB0_66
# %bb.65:
	mv	a2, a0
	lui	a0, %hi(.L.str.19)
	addi	a3, a0, %lo(.L.str.19)
	j	.LBB0_67
.LBB0_66:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a3, a0
	li	a2, -1
.LBB0_67:
	lui	a0, %hi(.L.str.78)
	addi	s1, a0, %lo(.L.str.78)
	lui	a0, %hi(.L.str.45)
	addi	a1, a0, %lo(.L.str.45)
	mv	a0, s1
	call	printf
	lui	a0, %hi(.L.str.77)
	addi	a1, a0, %lo(.L.str.77)
	mv	a0, s0
	call	fopen
	beqz	a0, .LBB0_69
# %bb.68:
	mv	s0, a0
	lui	a0, %hi(.L.str.46)
	addi	a0, a0, %lo(.L.str.46)
	li	a1, 7
	li	a2, 1
	mv	a3, s0
	call	fwrite
	mv	a0, s0
	call	fclose
	j	.LBB0_70
.LBB0_69:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a3, a0
	lui	a0, %hi(.L.str.30)
	addi	a1, a0, %lo(.L.str.30)
	li	a2, -1
	mv	a0, s1
	call	printf
.LBB0_70:
	lui	a0, %hi(.L.str.29)
	addi	a0, a0, %lo(.L.str.29)
	call	get
	lui	a0, %hi(.L.str.16)
	addi	a0, a0, %lo(.L.str.16)
	lui	a1, 32
	call	open
	lui	a1, %hi(.L.str.19)
	addi	s2, a1, %lo(.L.str.19)
	mv	a2, a0
	mv	a3, s2
	bgez	a0, .LBB0_72
# %bb.71:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a3, a0
	li	a2, -1
.LBB0_72:
	lui	a0, %hi(.L.str.78)
	addi	s1, a0, %lo(.L.str.78)
	lui	a0, %hi(.L.str.47)
	addi	a1, a0, %lo(.L.str.47)
	mv	a0, s1
	call	printf
	lui	a0, %hi(.L.str.22)
	addi	s0, a0, %lo(.L.str.22)
	lui	a1, 48
	mv	a0, s0
	call	open
	mv	a2, a0
	bgez	a0, .LBB0_74
# %bb.73:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	s2, a0
	li	a2, -1
.LBB0_74:
	lui	a0, %hi(.L.str.48)
	addi	a1, a0, %lo(.L.str.48)
	mv	a0, s1
	mv	a3, s2
	call	printf
	li	a1, 493
	mv	a0, s0
	call	mkdir
	lui	a1, %hi(.L.str.19)
	addi	s0, a1, %lo(.L.str.19)
	mv	a2, a0
	mv	a3, s0
	bgez	a0, .LBB0_76
# %bb.75:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a3, a0
	li	a2, -1
.LBB0_76:
	lui	a0, %hi(.L.str.78)
	addi	s1, a0, %lo(.L.str.78)
	lui	a0, %hi(.L.str.49)
	addi	a1, a0, %lo(.L.str.49)
	mv	a0, s1
	call	printf
	lui	a0, %hi(.L.str.22)
	addi	a0, a0, %lo(.L.str.22)
	call	rmdir
	mv	a2, a0
	bgez	a0, .LBB0_78
# %bb.77:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	s0, a0
	li	a2, -1
.LBB0_78:
	lui	a0, %hi(.L.str.50)
	addi	a1, a0, %lo(.L.str.50)
	mv	a0, s1
	mv	a3, s0
	call	printf
	lui	a0, %hi(.L.str.31)
	addi	s1, a0, %lo(.L.str.31)
	mv	a0, s1
	call	rmdir
	lui	a1, %hi(.L.str.19)
	addi	s2, a1, %lo(.L.str.19)
	mv	a2, a0
	mv	a3, s2
	bgez	a0, .LBB0_80
# %bb.79:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a3, a0
	li	a2, -1
.LBB0_80:
	lui	a0, %hi(.L.str.78)
	addi	s0, a0, %lo(.L.str.78)
	lui	a0, %hi(.L.str.51)
	addi	a1, a0, %lo(.L.str.51)
	mv	a0, s0
	call	printf
	mv	a0, s1
	call	unlink
	mv	a2, a0
	bgez	a0, .LBB0_82
# %bb.81:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	s2, a0
	li	a2, -1
.LBB0_82:
	lui	a0, %hi(.L.str.52)
	addi	a1, a0, %lo(.L.str.52)
	mv	a0, s0
	mv	a3, s2
	call	printf
	lui	a0, %hi(.L.str.16)
	addi	a0, a0, %lo(.L.str.16)
	lui	a1, %hi(.L.str.54)
	addi	a1, a1, %lo(.L.str.54)
	call	rename
	bltz	a0, .LBB0_84
# %bb.83:
	mv	a2, a0
	lui	a0, %hi(.L.str.19)
	addi	a3, a0, %lo(.L.str.19)
	j	.LBB0_85
.LBB0_84:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a3, a0
	li	a2, -1
.LBB0_85:
	lui	a0, %hi(.L.str.78)
	addi	s1, a0, %lo(.L.str.78)
	lui	a0, %hi(.L.str.53)
	addi	a1, a0, %lo(.L.str.53)
	mv	a0, s1
	call	printf
	lui	a0, %hi(.L.str.55)
	addi	s0, a0, %lo(.L.str.55)
	addi	a1, sp, 28
	li	a2, 64
	mv	a0, s0
	call	readlink
	bltz	a0, .LBB0_87
# %bb.86:
	mv	a2, a0
	lui	a0, %hi(.L.str.84)
	addi	a0, a0, %lo(.L.str.84)
	addi	a3, sp, 28
	j	.LBB0_88
.LBB0_87:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a3, a0
	li	a2, -1
	mv	a0, s1
.LBB0_88:
	mv	a1, s0
	call	printf
	lui	a0, %hi(.L.str.55)
	addi	a0, a0, %lo(.L.str.55)
	call	get
	lui	a0, %hi(.L.str.22)
	addi	a0, a0, %lo(.L.str.22)
	lui	a1, %hi(.L.str.57)
	addi	s0, a1, %lo(.L.str.57)
	mv	a1, s0
	call	link
	bltz	a0, .LBB0_90
# %bb.89:
	mv	a2, a0
	lui	a0, %hi(.L.str.19)
	addi	a3, a0, %lo(.L.str.19)
	j	.LBB0_91
.LBB0_90:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a3, a0
	li	a2, -1
.LBB0_91:
	lui	a0, %hi(.L.str.78)
	addi	s1, a0, %lo(.L.str.78)
	lui	a0, %hi(.L.str.56)
	addi	a1, a0, %lo(.L.str.56)
	mv	a0, s1
	call	printf
	addi	a1, sp, 28
	li	a2, 64
	mv	a0, s0
	call	readlink
	bltz	a0, .LBB0_93
# %bb.92:
	mv	a2, a0
	lui	a0, %hi(.L.str.84)
	addi	a0, a0, %lo(.L.str.84)
	lui	a1, %hi(.L.str.57)
	addi	a1, a1, %lo(.L.str.57)
	addi	a3, sp, 28
	j	.LBB0_94
.LBB0_93:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a3, a0
	lui	a0, %hi(.L.str.57)
	addi	a1, a0, %lo(.L.str.57)
	li	a2, -1
	mv	a0, s1
.LBB0_94:
	call	printf
	lui	a0, %hi(.L.str.57)
	addi	a0, a0, %lo(.L.str.57)
	call	kind
	lui	a0, %hi(.L.str.30)
	addi	a1, a0, %lo(.L.str.30)
	lui	a0, %hi(.L.str.59)
	addi	s1, a0, %lo(.L.str.59)
	li	a0, -100
	li	a2, -100
	li	a4, 1024
	mv	a3, s1
	call	linkat
	lui	a1, %hi(.L.str.19)
	addi	s2, a1, %lo(.L.str.19)
	mv	a2, a0
	mv	a3, s2
	bgez	a0, .LBB0_96
# %bb.95:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a3, a0
	li	a2, -1
.LBB0_96:
	lui	a0, %hi(.L.str.78)
	addi	s0, a0, %lo(.L.str.78)
	lui	a0, %hi(.L.str.58)
	addi	a1, a0, %lo(.L.str.58)
	mv	a0, s0
	call	printf
	mv	a0, s1
	call	kind
	lui	a0, %hi(.L.str.22)
	addi	a0, a0, %lo(.L.str.22)
	call	chdir
	mv	a2, a0
	bgez	a0, .LBB0_98
# %bb.97:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	s2, a0
	li	a2, -1
.LBB0_98:
	lui	a0, %hi(.L.str.60)
	addi	a1, a0, %lo(.L.str.60)
	mv	a0, s0
	mv	a3, s2
	call	printf
	lui	a0, %hi(.L.str.61)
	addi	s0, a0, %lo(.L.str.61)
	mv	a0, s0
	call	where
	mv	a0, s0
	call	opendir
	mv	s2, a0
	lui	a0, %hi(alphasort64)
	addi	a3, a0, %lo(alphasort64)
	mv	a1, sp
	mv	a0, s0
	li	a2, 0
	call	scandir64
	blez	a0, .LBB0_101
# %bb.99:
	li	s1, 0
	slli	s3, a0, 2
	lui	a0, %hi(.L.str.62)
	addi	s0, a0, %lo(.L.str.62)
.LBB0_100:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 0(sp)
	add	a0, a0, s1
	lw	a1, 0(a0)
	lbu	a2, 18(a1)
	addi	a1, a1, 19
	mv	a0, s0
	call	printf
	addi	s1, s1, 4
	bne	s1, s3, .LBB0_100
.LBB0_101:
	mv	a0, s2
	call	dirfd
	lui	a1, %hi(.L.str.64)
	addi	a1, a1, %lo(.L.str.64)
	addi	a2, sp, 4
	li	a3, 3
	call	readlinkat
	lui	a1, %hi(.L.str.19)
	addi	s3, a1, %lo(.L.str.19)
	mv	a2, a0
	mv	a3, s3
	bgez	a0, .LBB0_103
# %bb.102:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a3, a0
	li	a2, -1
.LBB0_103:
	lui	a0, %hi(.L.str.78)
	addi	s0, a0, %lo(.L.str.78)
	lui	a0, %hi(.L.str.63)
	addi	a1, a0, %lo(.L.str.63)
	mv	a0, s0
	call	printf
	mv	a0, s2
	call	dirfd
	mv	a1, a0
	lui	a0, %hi(.L.str.66)
	addi	a0, a0, %lo(.L.str.66)
	lui	a2, %hi(.L.str.67)
	addi	s1, a2, %lo(.L.str.67)
	mv	a2, s1
	call	symlinkat
	mv	a2, a0
	bgez	a0, .LBB0_105
# %bb.104:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	s3, a0
	li	a2, -1
.LBB0_105:
	lui	a0, %hi(.L.str.65)
	addi	a1, a0, %lo(.L.str.65)
	mv	a0, s0
	mv	a3, s3
	call	printf
	addi	a1, sp, 28
	li	a2, 64
	mv	a0, s1
	call	readlink
	bltz	a0, .LBB0_107
# %bb.106:
	mv	a2, a0
	lui	a0, %hi(.L.str.84)
	addi	a0, a0, %lo(.L.str.84)
	lui	a1, %hi(.L.str.67)
	addi	a1, a1, %lo(.L.str.67)
	addi	a3, sp, 28
	j	.LBB0_108
.LBB0_107:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a3, a0
	lui	a0, %hi(.L.str.78)
	addi	a0, a0, %lo(.L.str.78)
	lui	a1, %hi(.L.str.67)
	addi	a1, a1, %lo(.L.str.67)
	li	a2, -1
.LBB0_108:
	call	printf
	mv	a0, s2
	call	closedir
	lui	a0, %hi(.L__const.main.made)
	addi	s0, a0, %lo(.L__const.main.made)
	lui	a0, %hi(.L.str.78)
	addi	s2, a0, %lo(.L.str.78)
	addi	s3, s0, 48
	j	.LBB0_110
.LBB0_109:                              #   in Loop: Header=BB0_110 Depth=1
	addi	s0, s0, 4
	beq	s0, s3, .LBB0_112
.LBB0_110:                              # =>This Inner Loop Header: Depth=1
	lw	s1, 0(s0)
	mv	a0, s1
	call	remove
	bgez	a0, .LBB0_109
# %bb.111:                              #   in Loop: Header=BB0_110 Depth=1
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a3, a0
	li	a2, -1
	mv	a0, s2
	mv	a1, s1
	call	printf
	j	.LBB0_109
.LBB0_112:
	addi	a0, sp, 8
	call	rmdir
	srli	s0, a0, 31
.LBB0_113:
	mv	a0, s0
	lw	ra, 108(sp)                     # 4-byte Folded Reload
	lw	s0, 104(sp)                     # 4-byte Folded Reload
	lw	s1, 100(sp)                     # 4-byte Folded Reload
	lw	s2, 96(sp)                      # 4-byte Folded Reload
	lw	s3, 92(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 112
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.p2align	1                               # -- Begin function kind
	.type	kind,@function
kind:                                   # @kind
# %bb.0:
	addi	sp, sp, -288
	sw	ra, 284(sp)                     # 4-byte Folded Spill
	sw	s0, 280(sp)                     # 4-byte Folded Spill
	sw	s1, 276(sp)                     # 4-byte Folded Spill
	sw	s2, 272(sp)                     # 4-byte Folded Spill
	mv	s0, a0
	addi	a1, sp, 136
	call	stat
	mv	s1, a0
	mv	a1, sp
	mv	a0, s0
	call	lstat
	bltz	a0, .LBB1_3
# %bb.1:
	lw	a0, 16(sp)
	lui	s2, 15
	and	a2, a0, s2
	lui	a0, 4
	xor	a0, a0, a2
	lw	a1, 20(sp)
	lw	a4, 40(sp)
	seqz	a0, a0
	addi	a0, a0, -1
	and	a3, a0, a1
	and	a4, a4, a0
	lui	a0, %hi(.L.str.79)
	addi	a0, a0, %lo(.L.str.79)
	mv	a1, s0
	call	printf
	beqz	s1, .LBB1_4
# %bb.2:
	lui	a0, %hi(.Lstr)
	addi	a0, a0, %lo(.Lstr)
	lw	ra, 284(sp)                     # 4-byte Folded Reload
	lw	s0, 280(sp)                     # 4-byte Folded Reload
	lw	s1, 276(sp)                     # 4-byte Folded Reload
	lw	s2, 272(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 288
	tail	puts
.LBB1_3:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	lui	a1, %hi(.L.str.78)
	addi	a1, a1, %lo(.L.str.78)
	li	a2, -1
	mv	a3, a0
	mv	a0, a1
	mv	a1, s0
	lw	ra, 284(sp)                     # 4-byte Folded Reload
	lw	s0, 280(sp)                     # 4-byte Folded Reload
	lw	s1, 276(sp)                     # 4-byte Folded Reload
	lw	s2, 272(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 288
	tail	printf
.LBB1_4:
	lw	a0, 152(sp)
	lw	a2, 144(sp)
	lw	a3, 148(sp)
	lw	a4, 12(sp)
	lw	a5, 8(sp)
	and	a1, a0, s2
	xor	a3, a3, a4
	xor	a2, a2, a5
	or	a2, a2, a3
	seqz	a2, a2
	lui	a0, %hi(.L.str.80)
	addi	a0, a0, %lo(.L.str.80)
	lw	ra, 284(sp)                     # 4-byte Folded Reload
	lw	s0, 280(sp)                     # 4-byte Folded Reload
	lw	s1, 276(sp)                     # 4-byte Folded Reload
	lw	s2, 272(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 288
	tail	printf
.Lfunc_end1:
	.size	kind, .Lfunc_end1-kind
                                        # -- End function
	.p2align	1                               # -- Begin function get
	.type	get,@function
get:                                    # @get
# %bb.0:
	addi	sp, sp, -80
	sw	ra, 76(sp)                      # 4-byte Folded Spill
	sw	s0, 72(sp)                      # 4-byte Folded Spill
	sw	s1, 68(sp)                      # 4-byte Folded Spill
	mv	s0, a0
	addi	a0, sp, 4
	li	a2, 64
	li	a1, 0
	call	memset
	lui	a0, %hi(.L.str.82)
	addi	a1, a0, %lo(.L.str.82)
	mv	a0, s0
	call	fopen
	beqz	a0, .LBB2_2
# %bb.1:
	mv	s1, a0
	addi	a0, sp, 4
	li	a1, 64
	mv	a2, s1
	call	fgets
	mv	a0, s1
	call	fclose
	lui	a0, %hi(.L.str.83)
	addi	a0, a0, %lo(.L.str.83)
	addi	a2, sp, 4
	mv	a1, s0
	call	printf
	lw	ra, 76(sp)                      # 4-byte Folded Reload
	lw	s0, 72(sp)                      # 4-byte Folded Reload
	lw	s1, 68(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 80
	ret
.LBB2_2:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	lui	a1, %hi(.L.str.78)
	addi	a1, a1, %lo(.L.str.78)
	li	a2, -1
	mv	a3, a0
	mv	a0, a1
	mv	a1, s0
	lw	ra, 76(sp)                      # 4-byte Folded Reload
	lw	s0, 72(sp)                      # 4-byte Folded Reload
	lw	s1, 68(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 80
	tail	printf
.Lfunc_end2:
	.size	get, .Lfunc_end2-get
                                        # -- End function
	.p2align	1                               # -- Begin function where
	.type	where,@function
where:                                  # @where
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	mv	s2, a0
	li	a1, 0
	call	realpath
	beqz	a0, .LBB3_2
# %bb.1:
	mv	s1, a0
	lui	a0, %hi(base)
	addi	s0, a0, %lo(base)
	mv	a0, s0
	call	strlen
	mv	s3, a0
	mv	a0, s1
	mv	a1, s0
	mv	a2, s3
	call	strncmp
	snez	a0, a0
	addi	a0, a0, -1
	and	a2, a0, s3
	add	a2, a2, s1
	lui	a0, %hi(.L.str.85)
	addi	a0, a0, %lo(.L.str.85)
	mv	a1, s2
	call	printf
	mv	a0, s1
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	tail	free
.LBB3_2:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	lui	a1, %hi(.L.str.78)
	addi	a1, a1, %lo(.L.str.78)
	li	a2, -1
	mv	a3, a0
	mv	a0, a1
	mv	a1, s2
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	tail	printf
.Lfunc_end3:
	.size	where, .Lfunc_end3-where
                                        # -- End function
	.type	.L__const.main.name,@object     # @__const.main.name
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__const.main.name:
	.asciz	"/tmp/linksXXXXXX"
	.size	.L__const.main.name, 17

	.type	base,@object                    # @base
	.local	base
	.comm	base,4096,1
	.type	.L.str,@object                  # @.str
.L.str:
	.asciz	"one"
	.size	.L.str, 4

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"first"
	.size	.L.str.1, 6

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"link"
	.size	.L.str.2, 5

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"two"
	.size	.L.str.3, 4

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"link again"
	.size	.L.str.4, 11

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"second"
	.size	.L.str.5, 7

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"unlink"
	.size	.L.str.6, 7

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"link gone"
	.size	.L.str.7, 10

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"three"
	.size	.L.str.8, 6

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"dir"
	.size	.L.str.9, 4

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"link a folder"
	.size	.L.str.10, 14

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"other"
	.size	.L.str.11, 6

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"link into"
	.size	.L.str.12, 10

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"dir/inner"
	.size	.L.str.13, 10

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"rename onto itself"
	.size	.L.str.14, 19

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"symlink"
	.size	.L.str.15, 8

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"soft"
	.size	.L.str.16, 5

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"symlink again"
	.size	.L.str.17, 14

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"symlink nothing"
	.size	.L.str.18, 16

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.zero	1
	.size	.L.str.19, 1

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"empty"
	.size	.L.str.20, 6

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"symlink folder"
	.size	.L.str.21, 15

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"way"
	.size	.L.str.22, 4

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"symlink up"
	.size	.L.str.23, 11

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"../way/./inner"
	.size	.L.str.24, 15

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"dir/up"
	.size	.L.str.25, 7

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	"symlink round"
	.size	.L.str.26, 14

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"round"
	.size	.L.str.27, 6

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	"symlink nowhere"
	.size	.L.str.28, 16

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"made"
	.size	.L.str.29, 5

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"nowhere"
	.size	.L.str.30, 8

	.type	.L.str.31,@object               # @.str.31
.L.str.31:
	.asciz	"way/"
	.size	.L.str.31, 5

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	"way/inner"
	.size	.L.str.32, 10

	.type	.L.str.33,@object               # @.str.33
.L.str.33:
	.asciz	"way/up"
	.size	.L.str.33, 7

	.type	.L.str.34,@object               # @.str.34
.L.str.34:
	.asciz	"none"
	.size	.L.str.34, 5

	.type	.L.str.35,@object               # @.str.35
.L.str.35:
	.asciz	"readlink short"
	.size	.L.str.35, 15

	.type	.L.str.36,@object               # @.str.36
.L.str.36:
	.asciz	"readlink none"
	.size	.L.str.36, 14

	.type	.L.str.37,@object               # @.str.37
.L.str.37:
	.asciz	"way/../soft"
	.size	.L.str.37, 12

	.type	.L.str.38,@object               # @.str.38
.L.str.38:
	.asciz	"two/"
	.size	.L.str.38, 5

	.type	.L.str.39,@object               # @.str.39
.L.str.39:
	.asciz	"two/."
	.size	.L.str.39, 6

	.type	.L.str.40,@object               # @.str.40
.L.str.40:
	.asciz	"/"
	.size	.L.str.40, 2

	.type	.L.str.41,@object               # @.str.41
.L.str.41:
	.asciz	"//tmp/../"
	.size	.L.str.41, 10

	.type	.L.str.42,@object               # @.str.42
.L.str.42:
	.asciz	"way//"
	.size	.L.str.42, 6

	.type	.L.str.43,@object               # @.str.43
.L.str.43:
	.asciz	"none/.."
	.size	.L.str.43, 8

	.type	.L.str.44,@object               # @.str.44
.L.str.44:
	.asciz	"third"
	.size	.L.str.44, 6

	.type	.L.str.45,@object               # @.str.45
.L.str.45:
	.asciz	"exclusive"
	.size	.L.str.45, 10

	.type	.L.str.46,@object               # @.str.46
.L.str.46:
	.asciz	"through"
	.size	.L.str.46, 8

	.type	.L.str.47,@object               # @.str.47
.L.str.47:
	.asciz	"open link itself"
	.size	.L.str.47, 17

	.type	.L.str.48,@object               # @.str.48
.L.str.48:
	.asciz	"open link as folder"
	.size	.L.str.48, 20

	.type	.L.str.49,@object               # @.str.49
.L.str.49:
	.asciz	"mkdir on a link"
	.size	.L.str.49, 16

	.type	.L.str.50,@object               # @.str.50
.L.str.50:
	.asciz	"rmdir a link"
	.size	.L.str.50, 13

	.type	.L.str.51,@object               # @.str.51
.L.str.51:
	.asciz	"rmdir through"
	.size	.L.str.51, 14

	.type	.L.str.52,@object               # @.str.52
.L.str.52:
	.asciz	"unlink through"
	.size	.L.str.52, 15

	.type	.L.str.53,@object               # @.str.53
.L.str.53:
	.asciz	"rename a link"
	.size	.L.str.53, 14

	.type	.L.str.54,@object               # @.str.54
.L.str.54:
	.asciz	"way/moved"
	.size	.L.str.54, 10

	.type	.L.str.55,@object               # @.str.55
.L.str.55:
	.asciz	"dir/moved"
	.size	.L.str.55, 10

	.type	.L.str.56,@object               # @.str.56
.L.str.56:
	.asciz	"hard link to a link"
	.size	.L.str.56, 20

	.type	.L.str.57,@object               # @.str.57
.L.str.57:
	.asciz	"copy"
	.size	.L.str.57, 5

	.type	.L.str.58,@object               # @.str.58
.L.str.58:
	.asciz	"hard link through"
	.size	.L.str.58, 18

	.type	.L.str.59,@object               # @.str.59
.L.str.59:
	.asciz	"real"
	.size	.L.str.59, 5

	.type	.L.str.60,@object               # @.str.60
.L.str.60:
	.asciz	"chdir"
	.size	.L.str.60, 6

	.type	.L.str.61,@object               # @.str.61
.L.str.61:
	.asciz	"."
	.size	.L.str.61, 2

	.type	.L.str.62,@object               # @.str.62
.L.str.62:
	.asciz	"%s %d\n"
	.size	.L.str.62, 7

	.type	.L.str.63,@object               # @.str.63
.L.str.63:
	.asciz	"readlinkat"
	.size	.L.str.63, 11

	.type	.L.str.64,@object               # @.str.64
.L.str.64:
	.asciz	"moved"
	.size	.L.str.64, 6

	.type	.L.str.65,@object               # @.str.65
.L.str.65:
	.asciz	"symlinkat"
	.size	.L.str.65, 10

	.type	.L.str.66,@object               # @.str.66
.L.str.66:
	.asciz	"up"
	.size	.L.str.66, 3

	.type	.L.str.67,@object               # @.str.67
.L.str.67:
	.asciz	"more"
	.size	.L.str.67, 5

	.type	.L.str.68,@object               # @.str.68
.L.str.68:
	.asciz	"inner"
	.size	.L.str.68, 6

	.type	.L.str.69,@object               # @.str.69
.L.str.69:
	.asciz	"../way"
	.size	.L.str.69, 7

	.type	.L.str.70,@object               # @.str.70
.L.str.70:
	.asciz	"../copy"
	.size	.L.str.70, 8

	.type	.L.str.71,@object               # @.str.71
.L.str.71:
	.asciz	"../nowhere"
	.size	.L.str.71, 11

	.type	.L.str.72,@object               # @.str.72
.L.str.72:
	.asciz	"../made"
	.size	.L.str.72, 8

	.type	.L.str.73,@object               # @.str.73
.L.str.73:
	.asciz	"../real"
	.size	.L.str.73, 8

	.type	.L.str.74,@object               # @.str.74
.L.str.74:
	.asciz	"../round"
	.size	.L.str.74, 9

	.type	.L.str.75,@object               # @.str.75
.L.str.75:
	.asciz	"../two"
	.size	.L.str.75, 7

	.type	.L.str.76,@object               # @.str.76
.L.str.76:
	.asciz	"../dir"
	.size	.L.str.76, 7

	.type	.L__const.main.made,@object     # @__const.main.made
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
.L__const.main.made:
	.word	.L.str.67
	.word	.L.str.64
	.word	.L.str.66
	.word	.L.str.68
	.word	.L.str.69
	.word	.L.str.70
	.word	.L.str.71
	.word	.L.str.72
	.word	.L.str.73
	.word	.L.str.74
	.word	.L.str.75
	.word	.L.str.76
	.size	.L__const.main.made, 48

	.type	.L.str.77,@object               # @.str.77
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.77:
	.asciz	"w"
	.size	.L.str.77, 2

	.type	.L.str.78,@object               # @.str.78
.L.str.78:
	.asciz	"%s: %ld %s\n"
	.size	.L.str.78, 12

	.type	.L.str.79,@object               # @.str.79
.L.str.79:
	.asciz	"%s: %o, links %d, size %d"
	.size	.L.str.79, 26

	.type	.L.str.80,@object               # @.str.80
.L.str.80:
	.asciz	", leads to %o, same %d\n"
	.size	.L.str.80, 24

	.type	.L.str.82,@object               # @.str.82
.L.str.82:
	.asciz	"r"
	.size	.L.str.82, 2

	.type	.L.str.83,@object               # @.str.83
.L.str.83:
	.asciz	"%s holds \"%s\"\n"
	.size	.L.str.83, 15

	.type	.L.str.84,@object               # @.str.84
.L.str.84:
	.asciz	"%s -> %.*s\n"
	.size	.L.str.84, 12

	.type	.L.str.85,@object               # @.str.85
.L.str.85:
	.asciz	"%s is %s\n"
	.size	.L.str.85, 10

	.type	.Lstr,@object                   # @str
.Lstr:
	.asciz	", leads nowhere"
	.size	.Lstr, 16

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym alphasort64
	.addrsig_sym base

	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"folders.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -336
	sw	ra, 332(sp)                     # 4-byte Folded Spill
	sw	s0, 328(sp)                     # 4-byte Folded Spill
	sw	s1, 324(sp)                     # 4-byte Folded Spill
	sw	s2, 320(sp)                     # 4-byte Folded Spill
	sw	s3, 316(sp)                     # 4-byte Folded Spill
	sw	s4, 312(sp)                     # 4-byte Folded Spill
	sw	s5, 308(sp)                     # 4-byte Folded Spill
	sw	s6, 304(sp)                     # 4-byte Folded Spill
	sw	s7, 300(sp)                     # 4-byte Folded Spill
	lui	a0, %hi(.L.str.1)
	addi	s2, a0, %lo(.L.str.1)
	li	a1, 511
	mv	a0, s2
	call	mkdir
	mv	s1, a0
	lui	a0, %hi(.L.str.51)
	addi	s3, a0, %lo(.L.str.51)
	lui	a0, %hi(.L.str)
	addi	a1, a0, %lo(.L.str)
	mv	a0, s3
	mv	a2, s1
	call	printf
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
	mv	s5, s0
	mv	a2, s0
	bgez	s1, .LBB0_2
# %bb.1:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s5, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_2:
	lui	a0, %hi(.L.str.52)
	addi	s4, a0, %lo(.L.str.52)
	mv	a0, s4
	mv	a1, s5
	call	printf
	li	a1, 511
	mv	a0, s2
	call	mkdir
	mv	s1, a0
	lui	a0, %hi(.L.str.2)
	addi	a1, a0, %lo(.L.str.2)
	mv	a0, s3
	mv	a2, s1
	call	printf
	mv	a2, s0
	bgez	s1, .LBB0_4
# %bb.3:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s0, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_4:
	mv	a0, s4
	mv	a1, s0
	call	printf
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	li	a1, 511
	call	mkdir
	mv	s1, a0
	lui	a0, %hi(.L.str.51)
	addi	s2, a0, %lo(.L.str.51)
	lui	a0, %hi(.L.str.3)
	addi	a1, a0, %lo(.L.str.3)
	mv	a0, s2
	mv	a2, s1
	call	printf
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
	mv	s4, s0
	mv	a2, s0
	bgez	s1, .LBB0_6
# %bb.5:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s4, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_6:
	lui	a0, %hi(.L.str.52)
	addi	s3, a0, %lo(.L.str.52)
	mv	a0, s3
	mv	a1, s4
	call	printf
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	li	a1, 488
	call	mkdir
	mv	s1, a0
	lui	a0, %hi(.L.str.5)
	addi	a1, a0, %lo(.L.str.5)
	mv	a0, s2
	mv	a2, s1
	call	printf
	mv	a2, s0
	bgez	s1, .LBB0_8
# %bb.7:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s0, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_8:
	mv	a0, s3
	mv	a1, s0
	call	printf
	lui	a0, %hi(.L.str.7)
	addi	a0, a0, %lo(.L.str.7)
	lui	a1, %hi(.L.str.55)
	addi	s0, a1, %lo(.L.str.55)
	mv	a1, s0
	call	fopen
	mv	s1, a0
	li	a0, 49
	mv	a1, s1
	call	fputc
	mv	a0, s1
	call	fclose
	lui	a0, %hi(.L.str.9)
	addi	a0, a0, %lo(.L.str.9)
	mv	a1, s0
	call	fopen
	mv	s0, a0
	lui	a0, %hi(.L.str.10)
	addi	a0, a0, %lo(.L.str.10)
	li	a1, 2
	li	a2, 1
	mv	a3, s0
	call	fwrite
	mv	a0, s0
	call	fclose
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	li	a1, 511
	call	mkdir
	mv	s0, a0
	lui	a0, %hi(.L.str.51)
	addi	a0, a0, %lo(.L.str.51)
	lui	a1, %hi(.L.str.11)
	addi	a1, a1, %lo(.L.str.11)
	mv	a2, s0
	call	printf
	bltz	s0, .LBB0_10
# %bb.9:
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
	mv	a2, s0
	j	.LBB0_11
.LBB0_10:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s0, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_11:
	lui	a0, %hi(.L.str.52)
	addi	a0, a0, %lo(.L.str.52)
	mv	a1, s0
	call	printf
	lui	a0, %hi(.L.str.1)
	addi	s2, a0, %lo(.L.str.1)
	mv	a0, s2
	call	list
	lui	a0, %hi(late)
	addi	a2, a0, %lo(late)
	lui	a0, %hi(alphasort)
	addi	a3, a0, %lo(alphasort)
	mv	a1, sp
	mv	a0, s2
	call	scandir
	mv	s1, a0
	lui	a0, %hi(.L.str.61)
	addi	a0, a0, %lo(.L.str.61)
	mv	a1, s2
	mv	a2, s1
	call	printf
	blez	s1, .LBB0_16
# %bb.12:
	li	s0, 0
	slli	s3, s1, 2
	lui	a0, %hi(.L.str.54)
	addi	s4, a0, %lo(.L.str.54)
	lui	a0, %hi(.L.str.59)
	addi	s5, a0, %lo(.L.str.59)
	li	s6, 4
	lui	a0, %hi(.L.str.58)
	addi	s1, a0, %lo(.L.str.58)
	j	.LBB0_14
.LBB0_13:                               #   in Loop: Header=BB0_14 Depth=1
	addi	a1, a1, 19
	mv	a0, s1
	call	printf
	lw	a0, 0(sp)
	add	a0, a0, s0
	lw	a0, 0(a0)
	call	free
	addi	s0, s0, 4
	beq	s0, s3, .LBB0_16
.LBB0_14:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 0(sp)
	add	a0, a0, s0
	lw	a1, 0(a0)
	lbu	a0, 18(a1)
	mv	a2, s5
	beq	a0, s6, .LBB0_13
# %bb.15:                               #   in Loop: Header=BB0_14 Depth=1
	mv	a2, s4
	j	.LBB0_13
.LBB0_16:
	li	a0, 10
	call	putchar
	lw	a0, 0(sp)
	call	free
	mv	a0, s2
	call	show
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	call	show
	lui	a0, %hi(.L.str.9)
	addi	a0, a0, %lo(.L.str.9)
	call	show
	lui	a0, %hi(.L.str.13)
	addi	a0, a0, %lo(.L.str.13)
	call	show
	lui	a0, %hi(.L.str.14)
	addi	a0, a0, %lo(.L.str.14)
	call	show
	lui	a0, %hi(.L.str.15)
	addi	a0, a0, %lo(.L.str.15)
	call	show
	mv	a0, s2
	call	rmdir
	mv	s0, a0
	lui	a0, %hi(.L.str.51)
	addi	s2, a0, %lo(.L.str.51)
	lui	a0, %hi(.L.str.16)
	addi	a1, a0, %lo(.L.str.16)
	mv	a0, s2
	mv	a2, s0
	call	printf
	lui	a0, %hi(.L.str.54)
	addi	s1, a0, %lo(.L.str.54)
	mv	s3, s1
	mv	a2, s1
	bgez	s0, .LBB0_18
# %bb.17:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s3, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_18:
	lui	a0, %hi(.L.str.52)
	addi	s4, a0, %lo(.L.str.52)
	mv	a0, s4
	mv	a1, s3
	call	printf
	lui	a0, %hi(.L.str.7)
	addi	a0, a0, %lo(.L.str.7)
	call	rmdir
	mv	s0, a0
	lui	a0, %hi(.L.str.17)
	addi	a1, a0, %lo(.L.str.17)
	mv	a0, s2
	mv	a2, s0
	call	printf
	mv	a2, s1
	bgez	s0, .LBB0_20
# %bb.19:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s1, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_20:
	mv	a0, s4
	mv	a1, s1
	call	printf
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	call	unlink
	srli	a2, a0, 31
	lui	a0, %hi(.L.str.51)
	addi	s3, a0, %lo(.L.str.51)
	lui	a0, %hi(.L.str.18)
	addi	a1, a0, %lo(.L.str.18)
	mv	a0, s3
	call	printf
	lui	a0, %hi(.L.str.54)
	addi	s1, a0, %lo(.L.str.54)
	mv	a0, s4
	mv	a1, s1
	mv	a2, s1
	call	printf
	lui	a0, %hi(.L.str.20)
	addi	a0, a0, %lo(.L.str.20)
	call	rmdir
	mv	s0, a0
	lui	a0, %hi(.L.str.19)
	addi	a1, a0, %lo(.L.str.19)
	mv	a0, s3
	mv	a2, s0
	call	printf
	mv	s2, s1
	mv	a2, s1
	bgez	s0, .LBB0_22
# %bb.21:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s2, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_22:
	lui	a0, %hi(.L.str.52)
	addi	s5, a0, %lo(.L.str.52)
	mv	a0, s5
	mv	a1, s2
	call	printf
	lui	a0, %hi(.L.str.1)
	addi	s4, a0, %lo(.L.str.1)
	mv	a0, s4
	li	a1, 0
	call	open
	mv	s2, a0
	addi	a1, sp, 256
	li	a2, 1
	call	read
	mv	s0, a0
	lui	a0, %hi(.L.str.21)
	addi	a1, a0, %lo(.L.str.21)
	mv	a0, s3
	mv	a2, s0
	call	printf
	mv	a2, s1
	bgez	s0, .LBB0_24
# %bb.23:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s1, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_24:
	mv	a0, s5
	mv	a1, s1
	call	printf
	li	a1, 1
	mv	a0, s4
	call	open
	mv	s1, a0
	lui	a0, %hi(.L.str.51)
	addi	s4, a0, %lo(.L.str.51)
	lui	a0, %hi(.L.str.22)
	addi	a1, a0, %lo(.L.str.22)
	mv	a0, s4
	mv	a2, s1
	call	printf
	lui	a0, %hi(.L.str.54)
	addi	s6, a0, %lo(.L.str.54)
	mv	s0, s6
	mv	a2, s6
	bgez	s1, .LBB0_26
# %bb.25:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s0, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_26:
	lui	a0, %hi(.L.str.52)
	addi	s5, a0, %lo(.L.str.52)
	mv	a0, s5
	mv	a1, s0
	call	printf
	lui	a0, %hi(.L.str.23)
	addi	a1, a0, %lo(.L.str.23)
	mv	a0, s2
	li	a2, 0
	call	openat
	mv	s3, a0
	addi	a1, sp, 256
	li	a2, 1
	call	read
	mv	s0, a0
	lui	a0, %hi(.L.str.24)
	addi	a1, a0, %lo(.L.str.24)
	mv	a0, s4
	mv	a2, s0
	call	printf
	mv	a2, s6
	bgez	s0, .LBB0_28
# %bb.27:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s6, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_28:
	mv	a0, s5
	mv	a1, s6
	call	printf
	lui	a0, %hi(.L.str.26)
	addi	s4, a0, %lo(.L.str.26)
	li	a2, 511
	mv	a0, s2
	mv	a1, s4
	call	mkdirat
	mv	s1, a0
	lui	a0, %hi(.L.str.51)
	addi	s5, a0, %lo(.L.str.51)
	lui	a0, %hi(.L.str.25)
	addi	a1, a0, %lo(.L.str.25)
	mv	a0, s5
	mv	a2, s1
	call	printf
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
	mv	s7, s0
	mv	a2, s0
	bgez	s1, .LBB0_30
# %bb.29:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s7, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_30:
	lui	a0, %hi(.L.str.52)
	addi	s6, a0, %lo(.L.str.52)
	mv	a0, s6
	mv	a1, s7
	call	printf
	li	a2, 512
	mv	a0, s2
	mv	a1, s4
	call	unlinkat
	mv	s1, a0
	lui	a0, %hi(.L.str.27)
	addi	a1, a0, %lo(.L.str.27)
	mv	a0, s5
	mv	a2, s1
	call	printf
	mv	a2, s0
	bgez	s1, .LBB0_32
# %bb.31:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s0, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_32:
	mv	a0, s6
	mv	a1, s0
	call	printf
	lui	a0, %hi(.L.str.23)
	addi	s4, a0, %lo(.L.str.23)
	mv	a0, s3
	mv	a1, s4
	li	a2, 0
	call	openat
	mv	s1, a0
	lui	a0, %hi(.L.str.51)
	addi	s5, a0, %lo(.L.str.51)
	lui	a0, %hi(.L.str.28)
	addi	a1, a0, %lo(.L.str.28)
	mv	a0, s5
	mv	a2, s1
	call	printf
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
	mv	s7, s0
	mv	a2, s0
	bgez	s1, .LBB0_34
# %bb.33:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s7, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_34:
	lui	a0, %hi(.L.str.52)
	addi	s6, a0, %lo(.L.str.52)
	mv	a0, s6
	mv	a1, s7
	call	printf
	li	a0, 99
	mv	a1, s4
	li	a2, 0
	call	openat
	mv	s1, a0
	lui	a0, %hi(.L.str.29)
	addi	a1, a0, %lo(.L.str.29)
	mv	a0, s5
	mv	a2, s1
	call	printf
	mv	a2, s0
	bgez	s1, .LBB0_36
# %bb.35:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s0, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_36:
	mv	a0, s6
	mv	a1, s0
	call	printf
	mv	a0, s3
	call	close
	mv	a0, s2
	call	close
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	opendir
	mv	s1, a0
	li	s0, -2
.LBB0_37:                               # =>This Inner Loop Header: Depth=1
	mv	a0, s1
	call	readdir64
	addi	s0, s0, 1
	bnez	a0, .LBB0_37
# %bb.38:
	mv	a0, s1
	call	rewinddir
.LBB0_39:                               # =>This Inner Loop Header: Depth=1
	mv	a0, s1
	call	readdir64
	addi	s0, s0, 1
	bnez	a0, .LBB0_39
# %bb.40:
	lui	a0, %hi(.L.str.51)
	addi	s2, a0, %lo(.L.str.51)
	lui	a0, %hi(.L.str.30)
	addi	a1, a0, %lo(.L.str.30)
	mv	a0, s2
	mv	a2, s0
	call	printf
	lui	a0, %hi(.L.str.52)
	addi	s3, a0, %lo(.L.str.52)
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
	mv	a0, s3
	mv	a1, s0
	mv	a2, s0
	call	printf
	mv	a0, s1
	call	closedir
	mv	s1, a0
	lui	a0, %hi(.L.str.31)
	addi	a1, a0, %lo(.L.str.31)
	mv	a0, s2
	mv	a2, s1
	call	printf
	mv	s4, s0
	mv	a2, s0
	bgez	s1, .LBB0_42
# %bb.41:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s4, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_42:
	mv	a0, s3
	mv	a1, s4
	call	printf
	lui	a0, %hi(.L.str.7)
	addi	a0, a0, %lo(.L.str.7)
	call	opendir
	mv	s1, a0
	snez	a2, a0
	addi	a2, a2, -1
	lui	a0, %hi(.L.str.32)
	addi	a1, a0, %lo(.L.str.32)
	mv	a0, s2
	call	printf
	mv	a2, s0
	bnez	s1, .LBB0_44
# %bb.43:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s0, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_44:
	lui	a0, %hi(.L.str.52)
	addi	s3, a0, %lo(.L.str.52)
	mv	a0, s3
	mv	a1, s0
	call	printf
	li	a0, 0
	li	a1, 0
	call	getcwd
	mv	s2, a0
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	call	chdir
	mv	s0, a0
	lui	a0, %hi(.L.str.51)
	addi	s4, a0, %lo(.L.str.51)
	lui	a0, %hi(.L.str.33)
	addi	a1, a0, %lo(.L.str.33)
	mv	a0, s4
	mv	a2, s0
	call	printf
	lui	a0, %hi(.L.str.54)
	addi	s5, a0, %lo(.L.str.54)
	mv	s1, s5
	mv	a2, s5
	bgez	s0, .LBB0_46
# %bb.45:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s1, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_46:
	mv	a0, s3
	mv	a1, s1
	call	printf
	mv	a0, sp
	li	a1, 256
	call	getcwd
	lui	a0, %hi(.L.str.35)
	addi	a1, a0, %lo(.L.str.35)
	mv	a0, sp
	call	strstr
	call	puts
	mv	a0, sp
	li	a1, 3
	call	getcwd
	mv	s0, a0
	snez	a2, a0
	addi	a2, a2, -1
	lui	a0, %hi(.L.str.36)
	addi	a1, a0, %lo(.L.str.36)
	mv	a0, s4
	call	printf
	mv	a2, s5
	bnez	s0, .LBB0_48
# %bb.47:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s5, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_48:
	lui	a0, %hi(.L.str.52)
	addi	s3, a0, %lo(.L.str.52)
	mv	a0, s3
	mv	a1, s5
	call	printf
	lui	a0, %hi(.L.str.37)
	addi	a0, a0, %lo(.L.str.37)
	lui	a1, %hi(.L.str.55)
	addi	a1, a1, %lo(.L.str.55)
	call	fopen
	mv	s0, a0
	lui	a0, %hi(.L.str.38)
	addi	a0, a0, %lo(.L.str.38)
	li	a1, 3
	li	a2, 1
	mv	a3, s0
	call	fwrite
	mv	a0, s0
	call	fclose
	lui	a0, %hi(.L.str.39)
	addi	a0, a0, %lo(.L.str.39)
	call	show
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	call	chdir
	mv	s0, a0
	lui	a0, %hi(.L.str.51)
	addi	s4, a0, %lo(.L.str.51)
	lui	a0, %hi(.L.str.40)
	addi	a1, a0, %lo(.L.str.40)
	mv	a0, s4
	mv	a2, s0
	call	printf
	lui	a0, %hi(.L.str.54)
	addi	s6, a0, %lo(.L.str.54)
	mv	s5, s6
	mv	a2, s6
	bgez	s0, .LBB0_50
# %bb.49:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s5, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_50:
	mv	a0, s3
	mv	a1, s5
	call	printf
	lui	a0, %hi(.L.str.42)
	addi	s0, a0, %lo(.L.str.42)
	mv	a0, s0
	call	chdir
	mv	s1, a0
	mv	a0, s4
	mv	a1, s0
	mv	a2, s1
	call	printf
	mv	a2, s6
	bgez	s1, .LBB0_52
# %bb.51:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s6, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_52:
	lui	a0, %hi(.L.str.52)
	addi	s3, a0, %lo(.L.str.52)
	mv	a0, s3
	mv	a1, s6
	call	printf
	lui	a0, %hi(.L.str.6)
	addi	s4, a0, %lo(.L.str.6)
	mv	a0, s4
	call	list
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	lui	a1, %hi(.L.str.44)
	addi	a1, a1, %lo(.L.str.44)
	call	rename
	mv	s1, a0
	lui	a0, %hi(.L.str.51)
	addi	s5, a0, %lo(.L.str.51)
	lui	a0, %hi(.L.str.43)
	addi	a1, a0, %lo(.L.str.43)
	mv	a0, s5
	mv	a2, s1
	call	printf
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
	mv	s6, s0
	mv	a2, s0
	bgez	s1, .LBB0_54
# %bb.53:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s6, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_54:
	mv	a0, s3
	mv	a1, s6
	call	printf
	lui	a0, %hi(.L.str.7)
	addi	s6, a0, %lo(.L.str.7)
	mv	a0, s6
	mv	a1, s4
	call	rename
	mv	s1, a0
	lui	a0, %hi(.L.str.45)
	addi	a1, a0, %lo(.L.str.45)
	mv	a0, s5
	mv	a2, s1
	call	printf
	mv	a2, s0
	bgez	s1, .LBB0_56
# %bb.55:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s0, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_56:
	lui	a0, %hi(.L.str.52)
	addi	s5, a0, %lo(.L.str.52)
	mv	a0, s5
	mv	a1, s0
	call	printf
	lui	a0, %hi(.L.str.6)
	addi	s3, a0, %lo(.L.str.6)
	mv	a0, s3
	mv	a1, s6
	call	rename
	mv	s1, a0
	lui	a0, %hi(.L.str.51)
	addi	s4, a0, %lo(.L.str.51)
	lui	a0, %hi(.L.str.46)
	addi	a1, a0, %lo(.L.str.46)
	mv	a0, s4
	mv	a2, s1
	call	printf
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
	mv	s6, s0
	mv	a2, s0
	bgez	s1, .LBB0_58
# %bb.57:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s6, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_58:
	mv	a0, s5
	mv	a1, s6
	call	printf
	lui	a0, %hi(.L.str.48)
	addi	s5, a0, %lo(.L.str.48)
	mv	a0, s3
	mv	a1, s5
	call	rename
	mv	s1, a0
	lui	a0, %hi(.L.str.47)
	addi	a1, a0, %lo(.L.str.47)
	mv	a0, s4
	mv	a2, s1
	call	printf
	mv	a2, s0
	bgez	s1, .LBB0_60
# %bb.59:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s0, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_60:
	lui	a0, %hi(.L.str.52)
	addi	s3, a0, %lo(.L.str.52)
	mv	a0, s3
	mv	a1, s0
	call	printf
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	list
	mv	a0, s5
	call	list
	lui	a0, %hi(.L.str.50)
	addi	a0, a0, %lo(.L.str.50)
	call	remove
	mv	s1, a0
	lui	a0, %hi(.L.str.51)
	addi	s4, a0, %lo(.L.str.51)
	lui	a0, %hi(.L.str.49)
	addi	s5, a0, %lo(.L.str.49)
	mv	a0, s4
	mv	a1, s5
	mv	a2, s1
	call	printf
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
	mv	s6, s0
	mv	a2, s0
	bgez	s1, .LBB0_62
# %bb.61:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s6, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_62:
	mv	a0, s3
	mv	a1, s6
	call	printf
	lui	a0, %hi(.L.str.48)
	addi	a0, a0, %lo(.L.str.48)
	call	remove
	mv	s1, a0
	mv	a0, s4
	mv	a1, s5
	mv	a2, s1
	call	printf
	mv	a2, s0
	bgez	s1, .LBB0_64
# %bb.63:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s0, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_64:
	lui	a0, %hi(.L.str.52)
	addi	s3, a0, %lo(.L.str.52)
	mv	a0, s3
	mv	a1, s0
	call	printf
	mv	a0, s2
	call	free
	lui	a0, %hi(.L.str.63)
	addi	s2, a0, %lo(.L.str.63)
	lui	a0, %hi(.L.str.55)
	addi	a1, a0, %lo(.L.str.55)
	mv	a0, s2
	call	fopen
	mv	s0, a0
	lui	a0, %hi(.L.str.64)
	addi	a0, a0, %lo(.L.str.64)
	li	a1, 4
	li	a2, 1
	mv	a3, s0
	call	fwrite
	mv	a0, s0
	call	fclose
	li	a1, 292
	mv	a0, s2
	call	chmod
	mv	s1, a0
	lui	a0, %hi(.L.str.51)
	addi	s4, a0, %lo(.L.str.51)
	lui	a0, %hi(.L.str.65)
	addi	a1, a0, %lo(.L.str.65)
	mv	a0, s4
	mv	a2, s1
	call	printf
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
	mv	s5, s0
	mv	a2, s0
	bgez	s1, .LBB0_66
# %bb.65:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s5, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_66:
	mv	a0, s3
	mv	a1, s5
	call	printf
	li	a1, 1
	mv	a0, s2
	call	open
	mv	s1, a0
	lui	a0, %hi(.L.str.66)
	addi	a1, a0, %lo(.L.str.66)
	mv	a0, s4
	mv	a2, s1
	call	printf
	mv	a2, s0
	bgez	s1, .LBB0_68
# %bb.67:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s0, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_68:
	lui	a0, %hi(.L.str.52)
	addi	s3, a0, %lo(.L.str.52)
	mv	a0, s3
	mv	a1, s0
	call	printf
	lui	a0, %hi(.L.str.63)
	addi	s2, a0, %lo(.L.str.63)
	mv	a0, s2
	li	a1, 0
	call	open
	srli	a2, a0, 31
	lui	a0, %hi(.L.str.51)
	addi	s4, a0, %lo(.L.str.51)
	lui	a0, %hi(.L.str.67)
	addi	a1, a0, %lo(.L.str.67)
	mv	a0, s4
	call	printf
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
	mv	a0, s3
	mv	a1, s0
	mv	a2, s0
	call	printf
	li	a1, 4
	mv	a0, s2
	call	access
	mv	s1, a0
	lui	a0, %hi(.L.str.68)
	addi	s5, a0, %lo(.L.str.68)
	mv	a0, s4
	mv	a1, s5
	mv	a2, s1
	call	printf
	mv	s6, s0
	mv	a2, s0
	bgez	s1, .LBB0_70
# %bb.69:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s6, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_70:
	mv	a0, s3
	mv	a1, s6
	call	printf
	li	a1, 2
	mv	a0, s2
	call	access
	mv	s1, a0
	mv	a0, s4
	mv	a1, s5
	mv	a2, s1
	call	printf
	mv	a2, s0
	bgez	s1, .LBB0_72
# %bb.71:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s0, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_72:
	lui	a0, %hi(.L.str.52)
	addi	s3, a0, %lo(.L.str.52)
	mv	a0, s3
	mv	a1, s0
	call	printf
	lui	a0, %hi(.L.str.69)
	addi	a0, a0, %lo(.L.str.69)
	li	a1, 0
	call	access
	mv	s1, a0
	lui	a0, %hi(.L.str.51)
	addi	s2, a0, %lo(.L.str.51)
	lui	a0, %hi(.L.str.68)
	addi	a1, a0, %lo(.L.str.68)
	mv	a0, s2
	mv	a2, s1
	call	printf
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
	mv	s4, s0
	mv	a2, s0
	bgez	s1, .LBB0_74
# %bb.73:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s4, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_74:
	mv	a0, s3
	mv	a1, s4
	call	printf
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	li	a1, 320
	call	chmod
	mv	s1, a0
	lui	a0, %hi(.L.str.70)
	addi	a1, a0, %lo(.L.str.70)
	mv	a0, s2
	mv	a2, s1
	call	printf
	mv	a2, s0
	bgez	s1, .LBB0_76
# %bb.75:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s0, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_76:
	lui	a0, %hi(.L.str.52)
	addi	s2, a0, %lo(.L.str.52)
	mv	a0, s2
	mv	a1, s0
	call	printf
	lui	a0, %hi(.L.str.72)
	addi	a0, a0, %lo(.L.str.72)
	li	a1, 65
	li	a2, 384
	call	open
	mv	s1, a0
	lui	a0, %hi(.L.str.51)
	addi	s3, a0, %lo(.L.str.51)
	lui	a0, %hi(.L.str.71)
	addi	a1, a0, %lo(.L.str.71)
	mv	a0, s3
	mv	a2, s1
	call	printf
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
	mv	s4, s0
	mv	a2, s0
	bgez	s1, .LBB0_78
# %bb.77:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s4, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_78:
	mv	a0, s2
	mv	a1, s4
	call	printf
	lui	a0, %hi(.L.str.9)
	addi	s2, a0, %lo(.L.str.9)
	mv	a0, s2
	call	unlink
	mv	s1, a0
	lui	a0, %hi(.L.str.73)
	addi	a1, a0, %lo(.L.str.73)
	mv	a0, s3
	mv	a2, s1
	call	printf
	mv	a2, s0
	bgez	s1, .LBB0_80
# %bb.79:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s0, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_80:
	lui	a0, %hi(.L.str.52)
	addi	s4, a0, %lo(.L.str.52)
	mv	a0, s4
	mv	a1, s0
	call	printf
	lui	a0, %hi(.L.str.1)
	addi	s3, a0, %lo(.L.str.1)
	li	a1, 384
	mv	a0, s3
	call	chmod
	mv	a0, s2
	li	a1, 0
	call	open
	mv	s0, a0
	lui	a0, %hi(.L.str.51)
	addi	s2, a0, %lo(.L.str.51)
	lui	a0, %hi(.L.str.5)
	addi	a1, a0, %lo(.L.str.5)
	mv	a0, s2
	mv	a2, s0
	call	printf
	lui	a0, %hi(.L.str.54)
	addi	s5, a0, %lo(.L.str.54)
	mv	s1, s5
	mv	a2, s5
	bgez	s0, .LBB0_82
# %bb.81:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s1, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_82:
	mv	a0, s4
	mv	a1, s1
	call	printf
	li	a1, 448
	mv	a0, s3
	call	chmod
	li	a0, 63
	call	umask
	mv	a1, a0
	lui	a0, %hi(.L.str.74)
	addi	a0, a0, %lo(.L.str.74)
	call	printf
	lui	a0, %hi(.L.str.75)
	addi	s0, a0, %lo(.L.str.75)
	li	a1, 65
	li	a2, 438
	mv	a0, s0
	call	open
	call	close
	li	a0, 18
	call	umask
	mv	a1, a0
	lui	a0, %hi(.L.str.76)
	addi	a0, a0, %lo(.L.str.76)
	call	printf
	mv	a0, s0
	call	show
	mv	a0, s0
	call	unlink
	lui	a0, %hi(.L.str.63)
	addi	a0, a0, %lo(.L.str.63)
	call	unlink
	lui	a0, %hi(.L.str.7)
	addi	a0, a0, %lo(.L.str.7)
	call	unlink
	lui	a0, %hi(.L.str.9)
	addi	a0, a0, %lo(.L.str.9)
	call	unlink
	mv	a0, s3
	call	rmdir
	mv	s0, a0
	lui	a0, %hi(.L.str.77)
	addi	a1, a0, %lo(.L.str.77)
	mv	a0, s2
	mv	a2, s0
	call	printf
	mv	a2, s5
	bgez	s0, .LBB0_84
# %bb.83:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s5, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_84:
	lui	a0, %hi(.L.str.52)
	addi	a0, a0, %lo(.L.str.52)
	mv	a1, s5
	call	printf
	lui	a0, 1414
	addi	a0, a0, -1960
	sw	a0, 292(sp)
	lui	a1, 361862
	addi	a2, a1, -1932
	sw	a2, 288(sp)
	sw	a0, 284(sp)
	addi	a0, a1, -1948
	sw	a0, 280(sp)
	sb	zero, 278(sp)
	lui	a0, 6
	addi	a0, a0, -1960
	sh	a0, 276(sp)
	sw	a2, 272(sp)
	sw	zero, 268(sp)
	sw	zero, 264(sp)
	sw	zero, 260(sp)
	sw	zero, 256(sp)
	call	tmpfile
	mv	s0, a0
	lui	a0, %hi(.L.str.78)
	addi	a0, a0, %lo(.L.str.78)
	li	a1, 7
	li	a2, 1
	mv	a3, s0
	call	fwrite
	mv	a0, s0
	call	rewind
	addi	a0, sp, 256
	li	a1, 16
	mv	a2, s0
	call	fgets
	mv	a0, s0
	call	ftell
	mv	a2, a0
	lui	a0, %hi(.L.str.79)
	addi	a0, a0, %lo(.L.str.79)
	addi	a1, sp, 256
	call	printf
	li	a0, 99
	mv	a1, s0
	call	ungetc
	li	a0, 98
	mv	a1, s0
	call	ungetc
	li	a0, 97
	mv	a1, s0
	call	ungetc
	mv	a0, s0
	call	ftell
	mv	a1, a0
	lui	a0, %hi(.L.str.81)
	addi	a0, a0, %lo(.L.str.81)
	call	printf
	mv	a0, s0
	call	fgetc
	mv	a1, a0
	lui	a0, %hi(.L.str.82)
	addi	a0, a0, %lo(.L.str.82)
	call	printf
	mv	a0, s0
	call	fgetc
	call	putchar
	mv	a0, s0
	call	fgetc
	call	putchar
	mv	a0, s0
	call	fgetc
	mv	a1, a0
	lui	a0, %hi(.L.str.84)
	addi	a0, a0, %lo(.L.str.84)
	call	printf
	mv	a0, s0
	call	fclose
	addi	a0, sp, 288
	addi	s0, sp, 288
	call	mkstemp
	mv	s3, a0
	lui	a0, %hi(.L.str.85)
	addi	a1, a0, %lo(.L.str.85)
	addi	a0, sp, 288
	li	a2, 8
	call	memcmp
	beqz	a0, .LBB0_86
# %bb.85:
	lui	a0, %hi(.L.str.69)
	addi	s0, a0, %lo(.L.str.69)
.LBB0_86:
	mv	a0, s0
	call	show
	mv	a1, sp
	mv	a0, s3
	call	fstat
	lw	a1, 16(sp)
	lw	a2, 40(sp)
	lui	a0, %hi(.L.str.86)
	addi	a0, a0, %lo(.L.str.86)
	call	printf
	lui	a0, %hi(.L.str.87)
	addi	a1, a0, %lo(.L.str.87)
	li	a2, 10
	mv	a0, s3
	call	write
	li	a1, 4
	mv	a0, s3
	call	ftruncate
	mv	s0, a0
	lui	a0, %hi(.L.str.51)
	addi	s2, a0, %lo(.L.str.51)
	lui	a0, %hi(.L.str.88)
	addi	a1, a0, %lo(.L.str.88)
	mv	a0, s2
	mv	a2, s0
	call	printf
	lui	a0, %hi(.L.str.54)
	addi	s1, a0, %lo(.L.str.54)
	mv	s5, s1
	mv	a2, s1
	bgez	s0, .LBB0_88
# %bb.87:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s5, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_88:
	lui	a0, %hi(.L.str.52)
	addi	s4, a0, %lo(.L.str.52)
	mv	a0, s4
	mv	a1, s5
	call	printf
	li	a1, 6
	mv	a0, s3
	call	ftruncate
	mv	s0, a0
	lui	a0, %hi(.L.str.89)
	addi	a1, a0, %lo(.L.str.89)
	mv	a0, s2
	mv	a2, s0
	call	printf
	mv	a2, s1
	bgez	s0, .LBB0_90
# %bb.89:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s1, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_90:
	mv	a0, s4
	mv	a1, s1
	call	printf
	mv	a0, s3
	call	dup
	mv	s0, a0
	lui	a0, %hi(.L.str.90)
	addi	a1, a0, %lo(.L.str.90)
	li	a2, 1
	mv	a0, s0
	call	write
	mv	a1, sp
	mv	a0, s3
	call	fstat
	lw	a1, 40(sp)
	lui	a0, %hi(.L.str.91)
	addi	a0, a0, %lo(.L.str.91)
	call	printf
	li	a1, 20
	mv	a0, s3
	call	dup2
	mv	a1, a0
	lui	a0, %hi(.L.str.84)
	addi	a0, a0, %lo(.L.str.84)
	call	printf
	mv	a0, s3
	call	close
	mv	a0, s0
	call	close
	li	a0, 20
	li	a1, 2
	call	ftruncate
	mv	s1, a0
	lui	a0, %hi(.L.str.51)
	addi	s2, a0, %lo(.L.str.51)
	lui	a0, %hi(.L.str.92)
	addi	a1, a0, %lo(.L.str.92)
	mv	a0, s2
	mv	a2, s1
	call	printf
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
	mv	s4, s0
	mv	a2, s0
	bgez	s1, .LBB0_92
# %bb.91:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s4, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_92:
	lui	a0, %hi(.L.str.52)
	addi	s3, a0, %lo(.L.str.52)
	mv	a0, s3
	mv	a1, s4
	call	printf
	li	a0, 20
	call	close
	li	a0, 20
	li	a1, 2
	call	ftruncate
	mv	s1, a0
	lui	a0, %hi(.L.str.93)
	addi	a1, a0, %lo(.L.str.93)
	mv	a0, s2
	mv	a2, s1
	call	printf
	mv	a2, s0
	bgez	s1, .LBB0_94
# %bb.93:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s0, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_94:
	mv	a0, s3
	mv	a1, s0
	call	printf
	addi	a0, sp, 288
	li	a1, 1
	call	truncate
	mv	s1, a0
	lui	a0, %hi(.L.str.51)
	addi	s2, a0, %lo(.L.str.51)
	lui	a0, %hi(.L.str.94)
	addi	a1, a0, %lo(.L.str.94)
	mv	a0, s2
	mv	a2, s1
	call	printf
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
	mv	s4, s0
	mv	a2, s0
	bgez	s1, .LBB0_96
# %bb.95:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s4, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_96:
	lui	a0, %hi(.L.str.52)
	addi	s3, a0, %lo(.L.str.52)
	mv	a0, s3
	mv	a1, s4
	call	printf
	addi	a0, sp, 288
	call	unlink
	addi	a0, sp, 280
	call	mkdtemp
	mv	s1, a0
	snez	a2, a0
	addi	a2, a2, -1
	lui	a0, %hi(.L.str.95)
	addi	a1, a0, %lo(.L.str.95)
	mv	a0, s2
	call	printf
	mv	a2, s0
	bnez	s1, .LBB0_98
# %bb.97:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s0, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_98:
	mv	a0, s3
	mv	a1, s0
	call	printf
	addi	a0, sp, 280
	call	rmdir
	mv	s1, a0
	lui	a0, %hi(.L.str.51)
	addi	s2, a0, %lo(.L.str.51)
	lui	a0, %hi(.L.str.77)
	addi	a1, a0, %lo(.L.str.77)
	mv	a0, s2
	mv	a2, s1
	call	printf
	lui	a0, %hi(.L.str.54)
	addi	s0, a0, %lo(.L.str.54)
	mv	s4, s0
	mv	a2, s0
	bgez	s1, .LBB0_100
# %bb.99:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s4, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_100:
	lui	a0, %hi(.L.str.52)
	addi	s3, a0, %lo(.L.str.52)
	mv	a0, s3
	mv	a1, s4
	call	printf
	addi	a0, sp, 272
	call	mkstemp
	mv	s1, a0
	lui	a0, %hi(.L.str.96)
	addi	a1, a0, %lo(.L.str.96)
	mv	a0, s2
	mv	a2, s1
	call	printf
	mv	a2, s0
	bgez	s1, .LBB0_102
# %bb.101:
	call	__errno_location
	lw	a0, 0(a0)
	lui	a1, %hi(.L.str.53)
	addi	s0, a1, %lo(.L.str.53)
	call	strerror
	mv	a2, a0
.LBB0_102:
	mv	a0, s3
	mv	a1, s0
	call	printf
	li	a0, 0
	lw	ra, 332(sp)                     # 4-byte Folded Reload
	lw	s0, 328(sp)                     # 4-byte Folded Reload
	lw	s1, 324(sp)                     # 4-byte Folded Reload
	lw	s2, 320(sp)                     # 4-byte Folded Reload
	lw	s3, 316(sp)                     # 4-byte Folded Reload
	lw	s4, 312(sp)                     # 4-byte Folded Reload
	lw	s5, 308(sp)                     # 4-byte Folded Reload
	lw	s6, 304(sp)                     # 4-byte Folded Reload
	lw	s7, 300(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 336
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.p2align	1                               # -- Begin function list
	.type	list,@function
list:                                   # @list
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	sw	s5, 4(sp)                       # 4-byte Folded Spill
	mv	s1, a0
	lui	a0, %hi(plain)
	addi	a2, a0, %lo(plain)
	lui	a0, %hi(alphasort64)
	addi	a3, a0, %lo(alphasort64)
	mv	a1, sp
	mv	a0, s1
	call	scandir64
	mv	s0, a0
	lui	a0, %hi(.L.str.57)
	addi	a0, a0, %lo(.L.str.57)
	mv	a1, s1
	mv	a2, s0
	call	printf
	blez	s0, .LBB1_5
# %bb.1:
	li	s1, 0
	slli	s2, s0, 2
	lui	a0, %hi(.L.str.54)
	addi	s3, a0, %lo(.L.str.54)
	lui	a0, %hi(.L.str.59)
	addi	s4, a0, %lo(.L.str.59)
	li	s5, 4
	lui	a0, %hi(.L.str.58)
	addi	s0, a0, %lo(.L.str.58)
	j	.LBB1_3
.LBB1_2:                                #   in Loop: Header=BB1_3 Depth=1
	addi	a1, a1, 19
	mv	a0, s0
	call	printf
	lw	a0, 0(sp)
	add	a0, a0, s1
	lw	a0, 0(a0)
	call	free
	addi	s1, s1, 4
	beq	s1, s2, .LBB1_5
.LBB1_3:                                # =>This Inner Loop Header: Depth=1
	lw	a0, 0(sp)
	add	a0, a0, s1
	lw	a1, 0(a0)
	lbu	a0, 18(a1)
	mv	a2, s4
	beq	a0, s5, .LBB1_2
# %bb.4:                                #   in Loop: Header=BB1_3 Depth=1
	mv	a2, s3
	j	.LBB1_2
.LBB1_5:
	li	a0, 10
	call	putchar
	lw	a0, 0(sp)
	call	free
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	lw	s5, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end1:
	.size	list, .Lfunc_end1-list
                                        # -- End function
	.p2align	1                               # -- Begin function show
	.type	show,@function
show:                                   # @show
# %bb.0:
	addi	sp, sp, -144
	sw	ra, 140(sp)                     # 4-byte Folded Spill
	sw	s0, 136(sp)                     # 4-byte Folded Spill
	mv	s0, a0
	mv	a1, sp
	call	stat
	bltz	a0, .LBB2_2
# %bb.1:
	lw	a2, 16(sp)
	lw	a0, 40(sp)
	lw	a3, 20(sp)
	slli	a1, a2, 16
	srai	a1, a1, 31
	and	a4, a1, a0
	lui	a0, %hi(.L.str.62)
	addi	a0, a0, %lo(.L.str.62)
	mv	a1, s0
	lw	ra, 140(sp)                     # 4-byte Folded Reload
	lw	s0, 136(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 144
	tail	printf
.LBB2_2:
	mv	a2, a0
	lui	a0, %hi(.L.str.51)
	addi	a0, a0, %lo(.L.str.51)
	mv	a1, s0
	call	printf
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	lui	a1, %hi(.L.str.52)
	addi	a2, a1, %lo(.L.str.52)
	lui	a1, %hi(.L.str.53)
	addi	a1, a1, %lo(.L.str.53)
	mv	a3, a0
	mv	a0, a2
	mv	a2, a3
	lw	ra, 140(sp)                     # 4-byte Folded Reload
	lw	s0, 136(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 144
	tail	printf
.Lfunc_end2:
	.size	show, .Lfunc_end2-show
                                        # -- End function
	.p2align	1                               # -- Begin function plain
	.type	plain,@function
plain:                                  # @plain
# %bb.0:
	lbu	a0, 19(a0)
	addi	a0, a0, -46
	snez	a0, a0
	ret
.Lfunc_end3:
	.size	plain, .Lfunc_end3-plain
                                        # -- End function
	.p2align	1                               # -- Begin function late
	.type	late,@function
late:                                   # @late
# %bb.0:
	lbu	a0, 19(a0)
	sltiu	a0, a0, 98
	xori	a0, a0, 1
	ret
.Lfunc_end4:
	.size	late, .Lfunc_end4-late
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"mkdir"
	.size	.L.str, 6

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"a"
	.size	.L.str.1, 2

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"again"
	.size	.L.str.2, 6

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"no parent"
	.size	.L.str.3, 10

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"x/y"
	.size	.L.str.4, 4

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"inside"
	.size	.L.str.5, 7

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"a/b"
	.size	.L.str.6, 4

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"a/one"
	.size	.L.str.7, 6

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"a/two"
	.size	.L.str.9, 6

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"22"
	.size	.L.str.10, 3

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"in a file"
	.size	.L.str.11, 10

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"a/one/c"
	.size	.L.str.12, 8

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"a/./b/../one"
	.size	.L.str.13, 13

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"a/three"
	.size	.L.str.14, 8

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"a/one/"
	.size	.L.str.15, 7

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"not empty"
	.size	.L.str.16, 10

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"a file"
	.size	.L.str.17, 7

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"a folder"
	.size	.L.str.18, 9

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"dot"
	.size	.L.str.19, 4

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"a/."
	.size	.L.str.20, 4

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"read a folder"
	.size	.L.str.21, 14

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"write to one"
	.size	.L.str.22, 13

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"one"
	.size	.L.str.23, 4

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"openat"
	.size	.L.str.24, 7

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"mkdirat"
	.size	.L.str.25, 8

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	"c"
	.size	.L.str.26, 2

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"unlinkat"
	.size	.L.str.27, 9

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	"at a file"
	.size	.L.str.28, 10

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"no such"
	.size	.L.str.29, 8

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"entries"
	.size	.L.str.30, 8

	.type	.L.str.31,@object               # @.str.31
.L.str.31:
	.asciz	"closedir"
	.size	.L.str.31, 9

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	"opendir"
	.size	.L.str.32, 8

	.type	.L.str.33,@object               # @.str.33
.L.str.33:
	.asciz	"chdir"
	.size	.L.str.33, 6

	.type	.L.str.35,@object               # @.str.35
.L.str.35:
	.asciz	"/a/b"
	.size	.L.str.35, 5

	.type	.L.str.36,@object               # @.str.36
.L.str.36:
	.asciz	"short"
	.size	.L.str.36, 6

	.type	.L.str.37,@object               # @.str.37
.L.str.37:
	.asciz	"three"
	.size	.L.str.37, 6

	.type	.L.str.38,@object               # @.str.38
.L.str.38:
	.asciz	"333"
	.size	.L.str.38, 4

	.type	.L.str.39,@object               # @.str.39
.L.str.39:
	.asciz	"../b/three"
	.size	.L.str.39, 11

	.type	.L.str.40,@object               # @.str.40
.L.str.40:
	.asciz	"up"
	.size	.L.str.40, 3

	.type	.L.str.41,@object               # @.str.41
.L.str.41:
	.asciz	"../.."
	.size	.L.str.41, 6

	.type	.L.str.42,@object               # @.str.42
.L.str.42:
	.asciz	"nowhere"
	.size	.L.str.42, 8

	.type	.L.str.43,@object               # @.str.43
.L.str.43:
	.asciz	"into itself"
	.size	.L.str.43, 12

	.type	.L.str.44,@object               # @.str.44
.L.str.44:
	.asciz	"a/b/a"
	.size	.L.str.44, 6

	.type	.L.str.45,@object               # @.str.45
.L.str.45:
	.asciz	"file to folder"
	.size	.L.str.45, 15

	.type	.L.str.46,@object               # @.str.46
.L.str.46:
	.asciz	"folder to file"
	.size	.L.str.46, 15

	.type	.L.str.47,@object               # @.str.47
.L.str.47:
	.asciz	"move"
	.size	.L.str.47, 5

	.type	.L.str.48,@object               # @.str.48
.L.str.48:
	.asciz	"moved"
	.size	.L.str.48, 6

	.type	.L.str.49,@object               # @.str.49
.L.str.49:
	.asciz	"remove"
	.size	.L.str.49, 7

	.type	.L.str.50,@object               # @.str.50
.L.str.50:
	.asciz	"moved/three"
	.size	.L.str.50, 12

	.type	.L.str.51,@object               # @.str.51
.L.str.51:
	.asciz	"%s %ld"
	.size	.L.str.51, 7

	.type	.L.str.52,@object               # @.str.52
.L.str.52:
	.asciz	"%s%s\n"
	.size	.L.str.52, 6

	.type	.L.str.53,@object               # @.str.53
.L.str.53:
	.asciz	" "
	.size	.L.str.53, 2

	.type	.L.str.54,@object               # @.str.54
.L.str.54:
	.zero	1
	.size	.L.str.54, 1

	.type	.L.str.55,@object               # @.str.55
.L.str.55:
	.asciz	"w"
	.size	.L.str.55, 2

	.type	.L.str.57,@object               # @.str.57
.L.str.57:
	.asciz	"%s has %d:"
	.size	.L.str.57, 11

	.type	.L.str.58,@object               # @.str.58
.L.str.58:
	.asciz	" %s%s"
	.size	.L.str.58, 6

	.type	.L.str.59,@object               # @.str.59
.L.str.59:
	.asciz	"/"
	.size	.L.str.59, 2

	.type	.L.str.61,@object               # @.str.61
.L.str.61:
	.asciz	"%s has %d late:"
	.size	.L.str.61, 16

	.type	.L.str.62,@object               # @.str.62
.L.str.62:
	.asciz	"%s %o %d %ld\n"
	.size	.L.str.62, 14

	.type	.L.str.63,@object               # @.str.63
.L.str.63:
	.asciz	"locked"
	.size	.L.str.63, 7

	.type	.L.str.64,@object               # @.str.64
.L.str.64:
	.asciz	"text"
	.size	.L.str.64, 5

	.type	.L.str.65,@object               # @.str.65
.L.str.65:
	.asciz	"chmod"
	.size	.L.str.65, 6

	.type	.L.str.66,@object               # @.str.66
.L.str.66:
	.asciz	"write"
	.size	.L.str.66, 6

	.type	.L.str.67,@object               # @.str.67
.L.str.67:
	.asciz	"read"
	.size	.L.str.67, 5

	.type	.L.str.68,@object               # @.str.68
.L.str.68:
	.asciz	"access"
	.size	.L.str.68, 7

	.type	.L.str.69,@object               # @.str.69
.L.str.69:
	.asciz	"missing"
	.size	.L.str.69, 8

	.type	.L.str.70,@object               # @.str.70
.L.str.70:
	.asciz	"shut"
	.size	.L.str.70, 5

	.type	.L.str.71,@object               # @.str.71
.L.str.71:
	.asciz	"create"
	.size	.L.str.71, 7

	.type	.L.str.72,@object               # @.str.72
.L.str.72:
	.asciz	"a/new"
	.size	.L.str.72, 6

	.type	.L.str.73,@object               # @.str.73
.L.str.73:
	.asciz	"unlink"
	.size	.L.str.73, 7

	.type	.L.str.74,@object               # @.str.74
.L.str.74:
	.asciz	"%o"
	.size	.L.str.74, 3

	.type	.L.str.75,@object               # @.str.75
.L.str.75:
	.asciz	"mine"
	.size	.L.str.75, 5

	.type	.L.str.76,@object               # @.str.76
.L.str.76:
	.asciz	" %o\n"
	.size	.L.str.76, 5

	.type	.L.str.77,@object               # @.str.77
.L.str.77:
	.asciz	"rmdir"
	.size	.L.str.77, 6

	.type	.L__const.temporary.bad,@object # @__const.temporary.bad
.L__const.temporary.bad:
	.asciz	"tXXXXX"
	.size	.L__const.temporary.bad, 7

	.type	.L.str.78,@object               # @.str.78
.L.str.78:
	.asciz	"scratch"
	.size	.L.str.78, 8

	.type	.L.str.79,@object               # @.str.79
.L.str.79:
	.asciz	"%s %ld\n"
	.size	.L.str.79, 8

	.type	.L.str.81,@object               # @.str.81
.L.str.81:
	.asciz	"%ld"
	.size	.L.str.81, 4

	.type	.L.str.82,@object               # @.str.82
.L.str.82:
	.asciz	" %c"
	.size	.L.str.82, 4

	.type	.L.str.84,@object               # @.str.84
.L.str.84:
	.asciz	" %d\n"
	.size	.L.str.84, 5

	.type	.L.str.85,@object               # @.str.85
.L.str.85:
	.asciz	"tXXXXXX"
	.size	.L.str.85, 8

	.type	.L.str.86,@object               # @.str.86
.L.str.86:
	.asciz	"%o %d\n"
	.size	.L.str.86, 7

	.type	.L.str.87,@object               # @.str.87
.L.str.87:
	.asciz	"0123456789"
	.size	.L.str.87, 11

	.type	.L.str.88,@object               # @.str.88
.L.str.88:
	.asciz	"shorter"
	.size	.L.str.88, 8

	.type	.L.str.89,@object               # @.str.89
.L.str.89:
	.asciz	"longer"
	.size	.L.str.89, 7

	.type	.L.str.90,@object               # @.str.90
.L.str.90:
	.asciz	"z"
	.size	.L.str.90, 2

	.type	.L.str.91,@object               # @.str.91
.L.str.91:
	.asciz	"%d"
	.size	.L.str.91, 3

	.type	.L.str.92,@object               # @.str.92
.L.str.92:
	.asciz	"still open"
	.size	.L.str.92, 11

	.type	.L.str.93,@object               # @.str.93
.L.str.93:
	.asciz	"closed"
	.size	.L.str.93, 7

	.type	.L.str.94,@object               # @.str.94
.L.str.94:
	.asciz	"by name"
	.size	.L.str.94, 8

	.type	.L.str.95,@object               # @.str.95
.L.str.95:
	.asciz	"folder"
	.size	.L.str.95, 7

	.type	.L.str.96,@object               # @.str.96
.L.str.96:
	.asciz	"bad name"
	.size	.L.str.96, 9

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym plain
	.addrsig_sym alphasort64
	.addrsig_sym late
	.addrsig_sym alphasort

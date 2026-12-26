# exit: 0
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"raw_more.cpp"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -368
	.cfi_def_cfa_offset 368
	sw	ra, 364(sp)                     # 4-byte Folded Spill
	sw	s0, 360(sp)                     # 4-byte Folded Spill
	sw	s1, 356(sp)                     # 4-byte Folded Spill
	sw	s2, 352(sp)                     # 4-byte Folded Spill
	sw	s3, 348(sp)                     # 4-byte Folded Spill
	sw	s4, 344(sp)                     # 4-byte Folded Spill
	sw	s5, 340(sp)                     # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	li	a0, 1
	sw	a0, 304(sp)
	li	a0, 2
	sw	a0, 280(sp)
	li	a0, 3
	sw	a0, 256(sp)
	li	a0, 148
	addi	a1, sp, 304
	addi	a2, sp, 280
	addi	a3, sp, 256
	call	syscall
	bltz	a0, .LBB0_2
# %bb.1:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_3
.LBB0_2:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_3:
	lui	a1, %hi(.L.str)
	addi	a1, a1, %lo(.L.str)
	call	printf
	lw	s0, 304(sp)
	call	getuid
	lw	a2, 280(sp)
	lw	a3, 304(sp)
	xor	a0, a0, s0
	lw	a4, 256(sp)
	seqz	a1, a0
	xor	a2, a2, a3
	seqz	a2, a2
	xor	a3, a3, a4
	seqz	a3, a3
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	call	getuid
	mv	a2, a0
	li	a0, 145
	li	a1, -1
	call	syscall
	bltz	a0, .LBB0_5
# %bb.4:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_6
.LBB0_5:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_6:
	lui	a1, %hi(.L.str.2)
	addi	a1, a1, %lo(.L.str.2)
	call	printf
	call	getgid
	mv	a3, a0
	li	a0, 149
	li	a1, -1
	li	a2, -1
	call	syscall
	bltz	a0, .LBB0_8
# %bb.7:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_9
.LBB0_8:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_9:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	call	printf
	li	a0, 147
	li	a1, 0
	li	a2, 0
	li	a3, 0
	call	syscall
	bltz	a0, .LBB0_11
# %bb.10:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_12
.LBB0_11:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_12:
	lui	a1, %hi(.L.str.4)
	addi	a1, a1, %lo(.L.str.4)
	call	printf
	li	a0, 151
	li	a1, -1
	call	syscall
	bltz	a0, .LBB0_14
# %bb.13:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_15
.LBB0_14:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_15:
	lui	a1, %hi(.L.str.5)
	addi	a1, a1, %lo(.L.str.5)
	call	printf
	li	a0, 158
	li	a1, 0
	li	a2, 0
	call	syscall
	bltz	a0, .LBB0_17
# %bb.16:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_18
.LBB0_17:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_18:
	lui	a1, %hi(.L.str.6)
	addi	a1, a1, %lo(.L.str.6)
	call	printf
	li	a0, 159
	li	a1, 0
	li	a2, 0
	call	syscall
	bltz	a0, .LBB0_20
# %bb.19:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_21
.LBB0_20:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_21:
	lui	a1, %hi(.L.str.7)
	addi	a1, a1, %lo(.L.str.7)
	call	printf
	sw	zero, 140(sp)
	lui	a0, 131200
	addi	a0, a0, 1314
	sw	a0, 136(sp)
	li	a0, 9
	sw	a0, 28(sp)
	sw	a0, 24(sp)
	sw	a0, 20(sp)
	sw	a0, 16(sp)
	sw	a0, 12(sp)
	sw	a0, 8(sp)
	li	a0, 90
	addi	a1, sp, 136
	addi	a2, sp, 8
	call	syscall
	bltz	a0, .LBB0_23
# %bb.22:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_24
.LBB0_23:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_24:
	lui	a1, %hi(.L.str.8)
	addi	a1, a1, %lo(.L.str.8)
	call	printf
	lw	a1, 8(sp)
	lw	a2, 12(sp)
	lui	a0, %hi(.L.str.9)
	addi	a0, a0, %lo(.L.str.9)
	call	printf
	li	a0, 5
	sw	a0, 136(sp)
	li	a0, 90
	addi	a1, sp, 136
	addi	a2, sp, 8
	call	syscall
	bltz	a0, .LBB0_26
# %bb.25:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_27
.LBB0_26:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_27:
	lui	a1, %hi(.L.str.8)
	addi	a1, a1, %lo(.L.str.8)
	call	printf
	lw	a1, 136(sp)
	lui	a0, %hi(.L.str.10)
	addi	a0, a0, %lo(.L.str.10)
	call	printf
	li	a0, 141
	li	a1, 0
	li	a2, 0
	call	syscall
	bltz	a0, .LBB0_29
# %bb.28:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_30
.LBB0_29:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_30:
	lui	a1, %hi(.L.str.13)
	addi	a1, a1, %lo(.L.str.13)
	call	printf
	li	a0, 140
	li	a3, 3
	li	a1, 0
	li	a2, 0
	call	syscall
	bltz	a0, .LBB0_32
# %bb.31:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_33
.LBB0_32:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_33:
	lui	a1, %hi(.L.str.14)
	addi	a1, a1, %lo(.L.str.14)
	call	printf
	li	a0, 141
	li	a1, 0
	li	a2, 0
	call	syscall
	bltz	a0, .LBB0_35
# %bb.34:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_36
.LBB0_35:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_36:
	lui	a1, %hi(.L.str.13)
	addi	a1, a1, %lo(.L.str.13)
	call	printf
	li	a0, 140
	li	a3, -5
	li	a1, 0
	li	a2, 0
	call	syscall
	bltz	a0, .LBB0_38
# %bb.37:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_39
.LBB0_38:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_39:
	lui	a1, %hi(.L.str.14)
	addi	a1, a1, %lo(.L.str.14)
	call	printf
	li	a0, 140
	li	a1, 7
	li	a2, 0
	li	a3, 0
	call	syscall
	bltz	a0, .LBB0_41
# %bb.40:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_42
.LBB0_41:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_42:
	lui	a1, %hi(.L.str.14)
	addi	a1, a1, %lo(.L.str.14)
	call	printf
	li	a0, 9
	sw	a0, 136(sp)
	li	a0, 120
	li	a1, 0
	call	syscall
	bltz	a0, .LBB0_44
# %bb.43:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_45
.LBB0_44:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_45:
	lui	a1, %hi(.L.str.15)
	addi	a1, a1, %lo(.L.str.15)
	call	printf
	li	a0, 121
	addi	a2, sp, 136
	li	a1, 0
	call	syscall
	bltz	a0, .LBB0_47
# %bb.46:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_48
.LBB0_47:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_48:
	lui	a1, %hi(.L.str.16)
	addi	a1, a1, %lo(.L.str.16)
	call	printf
	lw	a1, 136(sp)
	lui	a0, %hi(.L.str.17)
	addi	a0, a0, %lo(.L.str.17)
	call	printf
	li	a0, 125
	li	a1, 1
	call	syscall
	bltz	a0, .LBB0_50
# %bb.49:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_51
.LBB0_50:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_51:
	lui	a1, %hi(.L.str.18)
	addi	a1, a1, %lo(.L.str.18)
	call	printf
	li	a0, 126
	li	a1, 2
	call	syscall
	bltz	a0, .LBB0_53
# %bb.52:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_54
.LBB0_53:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_54:
	lui	a1, %hi(.L.str.19)
	addi	a1, a1, %lo(.L.str.19)
	call	printf
	li	a0, 125
	li	a1, 0
	call	syscall
	bltz	a0, .LBB0_56
# %bb.55:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_57
.LBB0_56:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_57:
	lui	a1, %hi(.L.str.18)
	addi	a1, a1, %lo(.L.str.18)
	call	printf
	li	a0, 125
	li	a1, 77
	call	syscall
	bltz	a0, .LBB0_59
# %bb.58:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_60
.LBB0_59:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_60:
	lui	a1, %hi(.L.str.18)
	addi	a1, a1, %lo(.L.str.18)
	call	printf
	li	a0, 5
	sw	a0, 136(sp)
	li	a0, 119
	addi	a3, sp, 136
	li	a1, 0
	li	a2, 0
	call	syscall
	bltz	a0, .LBB0_62
# %bb.61:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_63
.LBB0_62:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_63:
	lui	a1, %hi(.L.str.20)
	addi	a1, a1, %lo(.L.str.20)
	call	printf
	li	a0, 119
	li	a2, 1
	addi	a3, sp, 136
	li	a1, 0
	call	syscall
	bltz	a0, .LBB0_65
# %bb.64:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_66
.LBB0_65:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_66:
	lui	a1, %hi(.L.str.20)
	addi	a1, a1, %lo(.L.str.20)
	call	printf
	sw	zero, 136(sp)
	li	a0, 119
	li	a2, 3
	addi	a3, sp, 136
	li	a1, 0
	call	syscall
	bltz	a0, .LBB0_68
# %bb.67:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_69
.LBB0_68:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_69:
	lui	a1, %hi(.L.str.20)
	addi	a1, a1, %lo(.L.str.20)
	call	printf
	li	a0, 120
	li	a1, 0
	call	syscall
	bltz	a0, .LBB0_71
# %bb.70:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_72
.LBB0_71:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_72:
	lui	a1, %hi(.L.str.15)
	addi	a1, a1, %lo(.L.str.15)
	call	printf
	addi	a0, sp, 8
	li	a2, 64
	li	a1, 0
	call	memset
	li	a0, 123
	li	a2, 64
	addi	a3, sp, 8
	li	a1, 0
	call	syscall
	lw	a2, 8(sp)
	sgtz	a1, a0
	snez	a2, a2
	lui	a0, %hi(.L.str.21)
	addi	a0, a0, %lo(.L.str.21)
	call	printf
	li	a0, 122
	li	a2, 64
	addi	a3, sp, 8
	li	a1, 0
	call	syscall
	bltz	a0, .LBB0_74
# %bb.73:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_75
.LBB0_74:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_75:
	lui	a1, %hi(.L.str.22)
	addi	a1, a1, %lo(.L.str.22)
	call	printf
	addi	a0, sp, 8
	li	a2, 64
	li	a1, 0
	call	memset
	li	a0, 122
	li	a2, 64
	addi	a3, sp, 8
	li	a1, 0
	call	syscall
	bltz	a0, .LBB0_77
# %bb.76:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_78
.LBB0_77:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_78:
	lui	a1, %hi(.L.str.22)
	addi	a1, a1, %lo(.L.str.22)
	call	printf
	li	a0, 123
	li	a2, 3
	addi	a3, sp, 8
	li	a1, 0
	call	syscall
	bltz	a0, .LBB0_80
# %bb.79:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_81
.LBB0_80:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_81:
	lui	a1, %hi(.L.str.23)
	addi	a1, a1, %lo(.L.str.23)
	call	printf
	lui	a0, 16
	addi	a0, a0, -1
	sw	a0, 304(sp)
	li	a0, 168
	addi	a1, sp, 304
	li	a2, 0
	li	a3, 0
	call	syscall
	bltz	a0, .LBB0_83
# %bb.82:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_84
.LBB0_83:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_84:
	lui	a1, %hi(.L.str.24)
	addi	a1, a1, %lo(.L.str.24)
	call	printf
	lw	a0, 304(sp)
	lui	a1, 16
	addi	a1, a1, -1
	sltu	a1, a0, a1
	lui	a0, %hi(.L.str.25)
	addi	a0, a0, %lo(.L.str.25)
	call	printf
	sb	zero, 24(sp)
	sw	zero, 20(sp)
	sw	zero, 16(sp)
	sw	zero, 12(sp)
	sw	zero, 8(sp)
	lui	a0, %hi(.L.str.27)
	addi	a2, a0, %lo(.L.str.27)
	li	a0, 167
	li	a1, 15
	li	a3, 0
	li	a4, 0
	li	a5, 0
	call	syscall
	bltz	a0, .LBB0_86
# %bb.85:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_87
.LBB0_86:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_87:
	lui	a1, %hi(.L.str.26)
	addi	a1, a1, %lo(.L.str.26)
	call	printf
	li	a0, 167
	li	a1, 16
	addi	a2, sp, 8
	li	a3, 0
	li	a4, 0
	li	a5, 0
	call	syscall
	bltz	a0, .LBB0_89
# %bb.88:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_90
.LBB0_89:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_90:
	lui	a1, %hi(.L.str.26)
	addi	a1, a1, %lo(.L.str.26)
	call	printf
	lui	a0, %hi(.L.str.28)
	addi	a0, a0, %lo(.L.str.28)
	addi	a1, sp, 8
	call	printf
	li	a0, 5
	sw	a0, 136(sp)
	li	a0, 167
	li	a1, 1
	li	a2, 10
	li	a3, 0
	li	a4, 0
	li	a5, 0
	call	syscall
	bltz	a0, .LBB0_92
# %bb.91:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_93
.LBB0_92:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_93:
	lui	a1, %hi(.L.str.26)
	addi	a1, a1, %lo(.L.str.26)
	call	printf
	li	a0, 167
	li	a1, 2
	addi	a2, sp, 136
	li	a3, 0
	li	a4, 0
	li	a5, 0
	call	syscall
	bltz	a0, .LBB0_95
# %bb.94:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_96
.LBB0_95:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_96:
	lui	a1, %hi(.L.str.26)
	addi	a1, a1, %lo(.L.str.26)
	call	printf
	lw	a1, 136(sp)
	lui	a0, %hi(.L.str.29)
	addi	a0, a0, %lo(.L.str.29)
	call	printf
	li	a0, 167
	li	a1, 38
	li	a2, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	call	syscall
	bltz	a0, .LBB0_98
# %bb.97:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_99
.LBB0_98:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_99:
	lui	a1, %hi(.L.str.26)
	addi	a1, a1, %lo(.L.str.26)
	call	printf
	li	a0, 167
	li	a1, 39
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	call	syscall
	bltz	a0, .LBB0_101
# %bb.100:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_102
.LBB0_101:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_102:
	lui	a1, %hi(.L.str.26)
	addi	a1, a1, %lo(.L.str.26)
	call	printf
	li	a0, 167
	li	a1, 30
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	call	syscall
	bltz	a0, .LBB0_104
# %bb.103:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_105
.LBB0_104:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_105:
	lui	a1, %hi(.L.str.26)
	addi	a1, a1, %lo(.L.str.26)
	call	printf
	lui	a0, 2
	addi	a1, a0, 1807
	li	a0, 167
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	call	syscall
	bltz	a0, .LBB0_107
# %bb.106:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_108
.LBB0_107:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_108:
	lui	a1, %hi(.L.str.26)
	addi	a1, a1, %lo(.L.str.26)
	call	printf
	li	a0, 92
	li	a1, -1
	call	syscall
	bltz	a0, .LBB0_110
# %bb.109:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_111
.LBB0_110:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_111:
	lui	a1, %hi(.L.str.30)
	addi	a1, a1, %lo(.L.str.30)
	call	printf
	lui	a1, 2
	li	a2, 3
	li	a3, 34
	li	a4, -1
	li	a0, 0
	li	a5, 0
	li	a6, 0
	call	mmap64
	mv	s0, a0
	lui	a0, 1
	add	a0, a0, s0
	li	a1, 1
	sb	a1, 0(a0)
	sb	a1, 0(s0)
	sh	zero, 304(sp)
	li	a0, 232
	lui	a2, 2
	addi	a3, sp, 304
	mv	a1, s0
	call	syscall
	bltz	a0, .LBB0_113
# %bb.112:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_114
.LBB0_113:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_114:
	lui	a1, %hi(.L.str.31)
	addi	a1, a1, %lo(.L.str.31)
	call	printf
	lbu	a1, 304(sp)
	lbu	a2, 305(sp)
	andi	a1, a1, 1
	andi	a2, a2, 1
	lui	a0, %hi(.L.str.32)
	addi	a0, a0, %lo(.L.str.32)
	call	printf
	addi	a1, s0, 1
	li	a0, 232
	lui	a2, 1
	addi	a3, sp, 304
	call	syscall
	bltz	a0, .LBB0_116
# %bb.115:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_117
.LBB0_116:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_117:
	lui	a1, %hi(.L.str.31)
	addi	a1, a1, %lo(.L.str.31)
	call	printf
	li	a0, 284
	lui	a2, 1
	mv	a1, s0
	li	a3, 0
	call	syscall
	bltz	a0, .LBB0_119
# %bb.118:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_120
.LBB0_119:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_120:
	lui	a1, %hi(.L.str.33)
	addi	a1, a1, %lo(.L.str.33)
	call	printf
	li	a0, 231
	call	syscall
	bltz	a0, .LBB0_122
# %bb.121:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_123
.LBB0_122:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_123:
	lui	a1, %hi(.L.str.34)
	addi	a1, a1, %lo(.L.str.34)
	call	printf
	lui	a1, 2
	mv	a0, s0
	call	munmap
	lui	a0, %hi(_ZL4notei)
	addi	a1, a0, %lo(_ZL4notei)
	li	a0, 10
	call	signal
	sw	zero, 260(sp)
	li	a0, 512
	sw	a0, 256(sp)
	sw	zero, 236(sp)
	sw	zero, 232(sp)
	sw	zero, 332(sp)
	li	a0, 9
	sw	a0, 328(sp)
	li	a0, 135
	addi	a2, sp, 256
	li	a4, 8
	li	a1, 0
	li	a3, 0
	call	syscall
	li	a0, 136
	addi	a1, sp, 328
	li	a2, 8
	call	syscall
	bltz	a0, .LBB0_125
# %bb.124:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_126
.LBB0_125:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_126:
	lui	a1, %hi(.L.str.35)
	addi	a1, a1, %lo(.L.str.35)
	call	printf
	lw	a3, 332(sp)
	lw	a2, 328(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	call	printf
	call	getpid
	mv	a1, a0
	li	a0, 129
	li	a2, 10
	call	syscall
	li	a0, 136
	addi	a1, sp, 328
	li	a2, 8
	call	syscall
	lw	a3, 332(sp)
	lw	a2, 328(sp)
	lui	a0, %hi(_ZL4came)
	lw	a4, %lo(_ZL4came)(a0)
	lui	a0, %hi(.L.str.37)
	addi	a0, a0, %lo(.L.str.37)
	call	printf
	li	a0, 133
	addi	a1, sp, 232
	li	a2, 8
	call	syscall
	bltz	a0, .LBB0_128
# %bb.127:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_129
.LBB0_128:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_129:
	lui	a1, %hi(.L.str.38)
	addi	a1, a1, %lo(.L.str.38)
	call	printf
	lui	s0, %hi(_ZL4came)
	lw	a1, %lo(_ZL4came)(s0)
	lui	a0, %hi(.L.str.39)
	addi	a0, a0, %lo(.L.str.39)
	call	printf
	sw	zero, %lo(_ZL4came)(s0)
	call	getpid
	mv	a1, a0
	li	a0, 129
	li	a2, 10
	call	syscall
	addi	a0, sp, 8
	li	a2, 128
	li	a1, 0
	call	memset
	sw	zero, 148(sp)
	sw	zero, 144(sp)
	sw	zero, 140(sp)
	sw	zero, 136(sp)
	li	a0, 421
	addi	a1, sp, 256
	addi	a2, sp, 8
	addi	a3, sp, 136
	li	a4, 8
	call	syscall
	bltz	a0, .LBB0_131
# %bb.130:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_132
.LBB0_131:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_132:
	lui	a1, %hi(.L.str.40)
	addi	a1, a1, %lo(.L.str.40)
	call	printf
	lw	s0, 8(sp)
	lw	s1, 20(sp)
	call	getpid
	lui	a1, %hi(_ZL4came)
	lw	a3, %lo(_ZL4came)(a1)
	xor	a0, a0, s1
	seqz	a2, a0
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	mv	a1, s0
	call	printf
	li	a0, 421
	addi	a1, sp, 256
	addi	a2, sp, 8
	addi	a3, sp, 136
	li	a4, 8
	call	syscall
	bltz	a0, .LBB0_134
# %bb.133:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_135
.LBB0_134:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_135:
	lui	a1, %hi(.L.str.40)
	addi	a1, a1, %lo(.L.str.40)
	call	printf
	sw	zero, 308(sp)
	sw	zero, 288(sp)
	sw	zero, 284(sp)
	sw	zero, 280(sp)
	lui	a0, %hi(_ZZL8arrivalsvE4room)
	addi	a0, a0, %lo(_ZZL8arrivalsvE4room)
	sw	a0, 304(sp)
	lui	a0, 16
	sw	a0, 312(sp)
	li	a0, 132
	addi	a1, sp, 304
	addi	a2, sp, 280
	call	syscall
	bltz	a0, .LBB0_137
# %bb.136:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_138
.LBB0_137:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_138:
	lui	a1, %hi(.L.str.42)
	addi	a1, a1, %lo(.L.str.42)
	call	printf
	lw	a1, 284(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	call	printf
	li	a0, 132
	addi	a2, sp, 280
	li	a1, 0
	call	syscall
	bltz	a0, .LBB0_140
# %bb.139:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_141
.LBB0_140:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_141:
	lui	a1, %hi(.L.str.42)
	addi	a1, a1, %lo(.L.str.42)
	call	printf
	lw	a0, 280(sp)
	lui	a1, %hi(_ZZL8arrivalsvE4room)
	lw	a2, 288(sp)
	addi	a1, a1, %lo(_ZZL8arrivalsvE4room)
	xor	a0, a0, a1
	seqz	a1, a0
	lui	a0, %hi(.L.str.44)
	addi	a0, a0, %lo(.L.str.44)
	call	printf
	call	fork
	beqz	a0, .LBB0_245
# %bb.142:
	mv	s0, a0
	li	a0, 95
	li	a1, 1
	addi	a3, sp, 8
	li	a4, 4
	mv	a2, s0
	li	a5, 0
	call	syscall
	bltz	a0, .LBB0_144
# %bb.143:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_145
.LBB0_144:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_145:
	lui	a1, %hi(.L.str.45)
	addi	a1, a1, %lo(.L.str.45)
	call	printf
	lw	a1, 8(sp)
	lw	a0, 20(sp)
	lw	a2, 16(sp)
	lw	a4, 28(sp)
	xor	a0, a0, s0
	seqz	a3, a0
	lui	a0, %hi(.L.str.46)
	addi	a0, a0, %lo(.L.str.46)
	call	printf
	li	a0, 95
	addi	a3, sp, 8
	li	a4, 4
	li	a1, 0
	li	a2, 0
	li	a5, 0
	call	syscall
	bltz	a0, .LBB0_147
# %bb.146:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_148
.LBB0_147:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_148:
	lui	a1, %hi(.L.str.45)
	addi	a1, a1, %lo(.L.str.45)
	call	printf
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	li	a1, 448
	mv	a0, s0
	call	mkdir
	mv	a0, s0
	call	chdir
	lui	a0, %hi(.L.str.49)
	addi	a2, a0, %lo(.L.str.49)
	lui	a0, 8
	addi	a3, a0, 384
	li	a0, 33
	li	a1, -100
	li	a4, 0
	call	syscall
	bltz	a0, .LBB0_150
# %bb.149:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_151
.LBB0_150:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_151:
	lui	a1, %hi(.L.str.48)
	addi	a1, a1, %lo(.L.str.48)
	call	printf
	lui	a0, %hi(.L.str.49)
	addi	a2, a0, %lo(.L.str.49)
	lui	a0, 8
	addi	a3, a0, 384
	li	a0, 33
	li	a1, -100
	li	a4, 0
	call	syscall
	bltz	a0, .LBB0_153
# %bb.152:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_154
.LBB0_153:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_154:
	lui	a1, %hi(.L.str.48)
	addi	a1, a1, %lo(.L.str.48)
	call	printf
	lui	a0, %hi(.L.str.50)
	addi	a2, a0, %lo(.L.str.50)
	lui	a0, 2
	addi	a3, a0, 384
	li	a0, 33
	li	a1, -100
	li	a4, 259
	call	syscall
	bltz	a0, .LBB0_156
# %bb.155:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_157
.LBB0_156:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_157:
	lui	a1, %hi(.L.str.48)
	addi	a1, a1, %lo(.L.str.48)
	call	printf
	call	getuid
	mv	a3, a0
	lui	a0, %hi(.L.str.49)
	addi	a2, a0, %lo(.L.str.49)
	li	a0, 54
	li	a1, -100
	li	a4, -1
	li	a5, 0
	call	syscall
	bltz	a0, .LBB0_159
# %bb.158:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_160
.LBB0_159:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_160:
	lui	a1, %hi(.L.str.51)
	addi	a1, a1, %lo(.L.str.51)
	call	printf
	lui	a0, %hi(.L.str.49)
	addi	a2, a0, %lo(.L.str.49)
	li	a0, 54
	li	a1, -100
	li	a3, 0
	li	a4, 0
	li	a5, 0
	call	syscall
	bltz	a0, .LBB0_162
# %bb.161:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_163
.LBB0_162:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_163:
	lui	a1, %hi(.L.str.51)
	addi	a1, a1, %lo(.L.str.51)
	call	printf
	lui	a0, %hi(.L.str.52)
	addi	a2, a0, %lo(.L.str.52)
	li	a0, 54
	li	a1, -100
	li	a3, -1
	li	a4, -1
	li	a5, 0
	call	syscall
	bltz	a0, .LBB0_165
# %bb.164:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_166
.LBB0_165:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_166:
	lui	a1, %hi(.L.str.51)
	addi	a1, a1, %lo(.L.str.51)
	call	printf
	lui	a0, %hi(.L.str.49)
	addi	a0, a0, %lo(.L.str.49)
	li	a1, 2
	call	open64
	mv	s0, a0
	lui	a0, %hi(.L.str.53)
	addi	a1, a0, %lo(.L.str.53)
	li	a2, 10
	mv	a0, s0
	call	write
	li	a0, 213
	li	a5, 4
	mv	a1, s0
	li	a2, 0
	li	a3, 0
	li	a4, 0
	call	syscall
	bltz	a0, .LBB0_168
# %bb.167:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_169
.LBB0_168:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_169:
	lui	a1, %hi(.L.str.54)
	addi	a1, a1, %lo(.L.str.54)
	call	printf
	li	a0, 213
	li	a1, 99
	li	a5, 4
	li	a2, 0
	li	a3, 0
	li	a4, 0
	call	syscall
	bltz	a0, .LBB0_171
# %bb.170:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_172
.LBB0_171:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_172:
	lui	a1, %hi(.L.str.54)
	addi	a1, a1, %lo(.L.str.54)
	call	printf
	li	a0, 47
	li	a5, 20
	mv	a1, s0
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a6, 0
	call	syscall
	bltz	a0, .LBB0_174
# %bb.173:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_175
.LBB0_174:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_175:
	lui	a1, %hi(.L.str.55)
	addi	a1, a1, %lo(.L.str.55)
	call	printf
	addi	a1, sp, 8
	mv	a0, s0
	call	fstat64
	lw	a1, 48(sp)
	lui	a0, %hi(.L.str.56)
	addi	a0, a0, %lo(.L.str.56)
	call	printf
	li	a0, 47
	li	a2, 3
	li	a3, 2
	li	a5, 3
	mv	a1, s0
	li	a4, 0
	li	a6, 0
	call	syscall
	bltz	a0, .LBB0_177
# %bb.176:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_178
.LBB0_177:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_178:
	lui	a1, %hi(.L.str.55)
	addi	a1, a1, %lo(.L.str.55)
	call	printf
	li	a0, 47
	li	a2, 1
	li	a5, 50
	mv	a1, s0
	li	a3, 0
	li	a4, 0
	li	a6, 0
	call	syscall
	bltz	a0, .LBB0_180
# %bb.179:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_181
.LBB0_180:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_181:
	lui	a1, %hi(.L.str.55)
	addi	a1, a1, %lo(.L.str.55)
	call	printf
	li	a0, 47
	li	a2, 2
	li	a5, 5
	mv	a1, s0
	li	a3, 0
	li	a4, 0
	li	a6, 0
	call	syscall
	bltz	a0, .LBB0_183
# %bb.182:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_184
.LBB0_183:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_184:
	lui	a1, %hi(.L.str.55)
	addi	a1, a1, %lo(.L.str.55)
	call	printf
	li	a0, 47
	mv	a1, s0
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	li	a6, 0
	call	syscall
	bltz	a0, .LBB0_186
# %bb.185:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_187
.LBB0_186:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_187:
	lui	a1, %hi(.L.str.55)
	addi	a1, a1, %lo(.L.str.55)
	call	printf
	sw	zero, 232(sp)
	sw	zero, 284(sp)
	sw	zero, 280(sp)
	addi	a0, sp, 232
	sw	a0, 304(sp)
	li	a0, 3
	sw	a0, 308(sp)
	addi	a0, sp, 280
	sw	a0, 312(sp)
	li	a0, 5
	sw	a0, 316(sp)
	li	a0, 69
	addi	a2, sp, 304
	li	a3, 2
	li	a4, 1
	mv	a1, s0
	li	a5, 0
	call	syscall
	bltz	a0, .LBB0_189
# %bb.188:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_190
.LBB0_189:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_190:
	lui	a1, %hi(.L.str.57)
	addi	a1, a1, %lo(.L.str.57)
	call	printf
	lbu	a1, 232(sp)
	lbu	a2, 233(sp)
	addi	a3, sp, 234
	addi	a4, sp, 281
	lui	a0, %hi(.L.str.58)
	addi	a0, a0, %lo(.L.str.58)
	call	printf
	li	a0, 69
	addi	a2, sp, 304
	li	a3, 2
	li	a4, -1
	li	a5, -1
	mv	a1, s0
	call	syscall
	bltz	a0, .LBB0_192
# %bb.191:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_193
.LBB0_192:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_193:
	lui	a1, %hi(.L.str.57)
	addi	a1, a1, %lo(.L.str.57)
	call	printf
	li	a1, 6
	mv	a0, s0
	li	a2, 0
	li	a3, 0
	call	lseek64
	li	a0, 286
	addi	a2, sp, 304
	li	a3, 1
	li	a4, -1
	li	a5, -1
	mv	a1, s0
	li	a6, 0
	call	syscall
	bltz	a0, .LBB0_195
# %bb.194:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_196
.LBB0_195:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_196:
	lui	a1, %hi(.L.str.59)
	addi	a1, a1, %lo(.L.str.59)
	call	printf
	li	a3, 1
	mv	a0, s0
	li	a1, 0
	li	a2, 0
	call	lseek64
	mv	a2, a0
	lui	a0, %hi(.L.str.60)
	addi	a0, a0, %lo(.L.str.60)
	addi	a1, sp, 232
	call	printf
	li	a0, 120
	sb	a0, 232(sp)
	li	a0, 287
	addi	a2, sp, 304
	li	a3, 1
	mv	a1, s0
	li	a4, 0
	li	a5, 0
	li	a6, 0
	call	syscall
	bltz	a0, .LBB0_198
# %bb.197:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_199
.LBB0_198:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_199:
	lui	a1, %hi(.L.str.61)
	addi	a1, a1, %lo(.L.str.61)
	call	printf
	li	a3, 1
	mv	a0, s0
	li	a1, 0
	li	a2, 0
	call	lseek64
	mv	a1, a0
	lui	a0, %hi(.L.str.62)
	addi	a0, a0, %lo(.L.str.62)
	call	printf
	lui	a0, %hi(.L.str.52)
	addi	a1, a0, %lo(.L.str.52)
	lui	a0, %hi(.L.str.64)
	addi	a2, a0, %lo(.L.str.64)
	li	a0, 8
	addi	a3, sp, 256
	li	a4, 8
	call	syscall
	bltz	a0, .LBB0_201
# %bb.200:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_202
.LBB0_201:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_202:
	lui	a1, %hi(.L.str.63)
	addi	a1, a1, %lo(.L.str.63)
	call	printf
	li	a0, 13
	addi	a2, sp, 256
	mv	a1, s0
	li	a3, 0
	call	syscall
	bltz	a0, .LBB0_204
# %bb.203:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_205
.LBB0_204:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_205:
	lui	a1, %hi(.L.str.65)
	addi	a1, a1, %lo(.L.str.65)
	call	printf
	sw	zero, 156(sp)
	sw	zero, 152(sp)
	sw	zero, 148(sp)
	sw	zero, 144(sp)
	sw	zero, 140(sp)
	sw	zero, 136(sp)
	lui	a0, %hi(.L.str.49)
	addi	s1, a0, %lo(.L.str.49)
	li	a0, 437
	li	a1, -100
	addi	a3, sp, 136
	li	a4, 24
	mv	a2, s1
	call	syscall
	slt	a1, s0, a0
	lui	a0, %hi(.L.str.66)
	addi	a0, a0, %lo(.L.str.66)
	call	printf
	li	a0, 437
	li	a1, -100
	addi	a3, sp, 136
	li	a4, 8
	mv	a2, s1
	call	syscall
	bltz	a0, .LBB0_207
# %bb.206:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_208
.LBB0_207:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_208:
	lui	a1, %hi(.L.str.67)
	addi	a1, a1, %lo(.L.str.67)
	call	printf
	mv	a0, s0
	call	dup
	mv	s1, a0
	mv	a0, s0
	call	dup
	mv	a2, a0
	li	a0, 436
	mv	a1, s1
	li	a3, 0
	call	syscall
	bltz	a0, .LBB0_210
# %bb.209:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_211
.LBB0_210:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_211:
	lui	a1, %hi(.L.str.68)
	addi	a1, a1, %lo(.L.str.68)
	call	printf
	li	a1, 1
	mv	a0, s1
	call	fcntl
	bltz	a0, .LBB0_213
# %bb.212:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_214
.LBB0_213:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_214:
	lui	a1, %hi(.L.str.69)
	addi	a1, a1, %lo(.L.str.69)
	call	printf
	li	a0, 436
	li	a1, 9
	li	a2, 8
	li	a3, 0
	call	syscall
	bltz	a0, .LBB0_216
# %bb.215:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_217
.LBB0_216:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_217:
	lui	a1, %hi(.L.str.68)
	addi	a1, a1, %lo(.L.str.68)
	call	printf
	lui	a0, %hi(.L.str.49)
	addi	a2, a0, %lo(.L.str.49)
	li	a0, 452
	li	a1, -100
	li	a3, 416
	li	a4, 256
	call	syscall
	bltz	a0, .LBB0_219
# %bb.218:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_220
.LBB0_219:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_220:
	lui	a1, %hi(.L.str.70)
	addi	a1, a1, %lo(.L.str.70)
	call	printf
	lui	a0, %hi(.L.str.49)
	addi	s0, a0, %lo(.L.str.49)
	addi	a1, sp, 8
	mv	a0, s0
	call	stat64
	lw	a1, 24(sp)
	lui	a0, %hi(.L.str.71)
	addi	a0, a0, %lo(.L.str.71)
	call	printf
	mv	a0, s0
	call	unlink
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	call	rmdir
	li	a0, 1
	li	a1, 2
	addi	a3, sp, 328
	li	s1, 1
	li	a2, 0
	call	socketpair
	sw	zero, 324(sp)
	sw	zero, 320(sp)
	li	a0, 101
	sw	a0, 316(sp)
	lui	a0, 415527
	addi	a0, a0, -1932
	sw	a0, 312(sp)
	sw	zero, 308(sp)
	lui	a0, 1623
	addi	a0, a0, -401
	sw	a0, 304(sp)
	addi	s3, sp, 320
	addi	s5, sp, 312
	sw	zero, 300(sp)
	sw	zero, 296(sp)
	sw	zero, 292(sp)
	sw	zero, 288(sp)
	sw	zero, 284(sp)
	sw	zero, 280(sp)
	addi	s4, sp, 296
	addi	s2, sp, 288
	addi	a0, sp, 8
	li	a2, 96
	li	a1, 0
	call	memset
	addi	a0, sp, 136
	li	a2, 96
	li	a1, 0
	call	memset
	addi	a0, sp, 304
	addi	s0, sp, 304
	call	strlen
	sw	s0, 256(sp)
	sw	a0, 260(sp)
	addi	a0, sp, 280
	sw	a0, 232(sp)
	li	s0, 7
	sw	s0, 236(sp)
	addi	a0, sp, 256
	sw	a0, 16(sp)
	addi	a0, sp, 232
	sw	a0, 144(sp)
	sw	s1, 148(sp)
	sw	s1, 20(sp)
	mv	a0, s5
	call	strlen
	addi	a1, sp, 264
	sw	s5, 264(sp)
	sw	a0, 268(sp)
	addi	a0, sp, 240
	sw	s2, 240(sp)
	sw	s0, 244(sp)
	sw	a1, 48(sp)
	sw	a0, 176(sp)
	sw	s1, 180(sp)
	sw	s1, 52(sp)
	mv	a0, s3
	call	strlen
	addi	a1, sp, 272
	sw	s3, 272(sp)
	sw	a0, 276(sp)
	addi	a0, sp, 248
	sw	s4, 248(sp)
	sw	s0, 252(sp)
	sw	a1, 80(sp)
	lw	a1, 328(sp)
	sw	a0, 208(sp)
	sw	s1, 212(sp)
	sw	s1, 84(sp)
	li	a0, 269
	addi	a2, sp, 8
	li	a3, 2
	li	a4, 0
	call	syscall
	bltz	a0, .LBB0_222
# %bb.221:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_223
.LBB0_222:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_223:
	lui	a1, %hi(.L.str.72)
	addi	a1, a1, %lo(.L.str.72)
	call	printf
	lw	a1, 36(sp)
	lw	a2, 68(sp)
	lui	a0, %hi(.L.str.73)
	addi	a0, a0, %lo(.L.str.73)
	call	printf
	lw	a1, 332(sp)
	li	a0, 417
	addi	a2, sp, 136
	li	a3, 3
	lui	a4, 16
	li	a5, 0
	call	syscall
	bltz	a0, .LBB0_225
# %bb.224:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_226
.LBB0_225:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_226:
	lui	a1, %hi(.L.str.74)
	addi	a1, a1, %lo(.L.str.74)
	call	printf
	lw	a1, 164(sp)
	lw	a3, 196(sp)
	lui	a0, %hi(.L.str.75)
	addi	a0, a0, %lo(.L.str.75)
	addi	a2, sp, 280
	mv	a4, s2
	call	printf
	lui	a0, %hi(.L.str.77)
	addi	a1, a0, %lo(.L.str.77)
	li	a0, 161
	li	a2, 1
	call	syscall
	bltz	a0, .LBB0_228
# %bb.227:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_229
.LBB0_228:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_229:
	lui	a1, %hi(.L.str.76)
	addi	a1, a1, %lo(.L.str.76)
	call	printf
	lui	a0, %hi(.L.str.79)
	addi	a1, a0, %lo(.L.str.79)
	li	a0, 51
	call	syscall
	bltz	a0, .LBB0_231
# %bb.230:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_232
.LBB0_231:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_232:
	lui	a1, %hi(.L.str.78)
	addi	a1, a1, %lo(.L.str.78)
	call	printf
	lui	a0, %hi(.L.str.79)
	addi	a2, a0, %lo(.L.str.79)
	li	a0, 40
	li	a1, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	call	syscall
	bltz	a0, .LBB0_234
# %bb.233:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_235
.LBB0_234:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_235:
	lui	a1, %hi(.L.str.80)
	addi	a1, a1, %lo(.L.str.80)
	call	printf
	li	a0, 142
	li	a1, 0
	li	a2, 0
	li	a3, 0
	li	a4, 0
	call	syscall
	bltz	a0, .LBB0_237
# %bb.236:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_238
.LBB0_237:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_238:
	lui	a1, %hi(.L.str.81)
	addi	a1, a1, %lo(.L.str.81)
	call	printf
	li	a0, 89
	li	a1, 0
	call	syscall
	bltz	a0, .LBB0_240
# %bb.239:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_241
.LBB0_240:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_241:
	lui	a1, %hi(.L.str.82)
	addi	a1, a1, %lo(.L.str.82)
	call	printf
	lui	a0, %hi(.L.str.84)
	addi	a1, a0, %lo(.L.str.84)
	li	a0, 225
	call	syscall
	bltz	a0, .LBB0_243
# %bb.242:
	mv	a2, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB0_244
.LBB0_243:
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
.LBB0_244:
	lui	a1, %hi(.L.str.83)
	addi	a1, a1, %lo(.L.str.83)
	call	printf
	li	a0, 0
	lw	ra, 364(sp)                     # 4-byte Folded Reload
	lw	s0, 360(sp)                     # 4-byte Folded Reload
	lw	s1, 356(sp)                     # 4-byte Folded Reload
	lw	s2, 352(sp)                     # 4-byte Folded Reload
	lw	s3, 348(sp)                     # 4-byte Folded Reload
	lw	s4, 344(sp)                     # 4-byte Folded Reload
	lw	s5, 340(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 368
	ret
.LBB0_245:
	li	a0, 7
	call	_exit
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL4notei
	.type	_ZL4notei,@function
_ZL4notei:                              # @_ZL4notei
# %bb.0:
	lui	a1, %hi(_ZL4came)
	sw	a0, %lo(_ZL4came)(a1)
	ret
.Lfunc_end1:
	.size	_ZL4notei, .Lfunc_end1-_ZL4notei
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"getresuid"
	.size	.L.str, 10

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"ids %d %d %d\n"
	.size	.L.str.1, 14

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"setreuid"
	.size	.L.str.2, 9

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"setresgid"
	.size	.L.str.3, 10

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"setresuid"
	.size	.L.str.4, 10

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"setfsuid"
	.size	.L.str.5, 9

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"getgroups"
	.size	.L.str.6, 10

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"setgroups"
	.size	.L.str.7, 10

	.type	.L__const._ZL6peoplev.sets,@object # @__const._ZL6peoplev.sets
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
.L__const._ZL6peoplev.sets:
	.word	9                               # 0x9
	.word	9                               # 0x9
	.word	9                               # 0x9
	.word	9                               # 0x9
	.word	9                               # 0x9
	.word	9                               # 0x9
	.size	.L__const._ZL6peoplev.sets, 24

	.type	.L.str.8,@object                # @.str.8
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.8:
	.asciz	"capget"
	.size	.L.str.8, 7

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"caps %x %x\n"
	.size	.L.str.9, 12

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"version %x\n"
	.size	.L.str.10, 12

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"%s: error %d\n"
	.size	.L.str.11, 14

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"%s: %ld\n"
	.size	.L.str.12, 9

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"getpriority"
	.size	.L.str.13, 12

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"setpriority"
	.size	.L.str.14, 12

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"sched_getscheduler"
	.size	.L.str.15, 19

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"sched_getparam"
	.size	.L.str.16, 15

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"priority %d\n"
	.size	.L.str.17, 13

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"sched_get_priority_max"
	.size	.L.str.18, 23

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"sched_get_priority_min"
	.size	.L.str.19, 23

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"sched_setscheduler"
	.size	.L.str.20, 19

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"affinity %d %d\n"
	.size	.L.str.21, 16

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"sched_setaffinity"
	.size	.L.str.22, 18

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"sched_getaffinity"
	.size	.L.str.23, 18

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"getcpu"
	.size	.L.str.24, 7

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"cpu %d\n"
	.size	.L.str.25, 8

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	"prctl"
	.size	.L.str.26, 6

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"a name that is far too long"
	.size	.L.str.27, 28

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	"name %s\n"
	.size	.L.str.28, 9

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"parent's signal %d\n"
	.size	.L.str.29, 20

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"personality"
	.size	.L.str.30, 12

	.type	.L.str.31,@object               # @.str.31
.L.str.31:
	.asciz	"mincore"
	.size	.L.str.31, 8

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	"pages %d %d\n"
	.size	.L.str.32, 13

	.type	.L.str.33,@object               # @.str.33
.L.str.33:
	.asciz	"mlock2"
	.size	.L.str.33, 7

	.type	.L.str.34,@object               # @.str.34
.L.str.34:
	.asciz	"munlockall"
	.size	.L.str.34, 11

	.type	.L.str.35,@object               # @.str.35
.L.str.35:
	.asciz	"rt_sigpending"
	.size	.L.str.35, 14

	.type	.L.str.36,@object               # @.str.36
.L.str.36:
	.asciz	"waiting %llx\n"
	.size	.L.str.36, 14

	.type	.L.str.37,@object               # @.str.37
.L.str.37:
	.asciz	"waiting %llx, came %d\n"
	.size	.L.str.37, 23

	.type	_ZL4came,@object                # @_ZL4came
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
_ZL4came:
	.word	0                               # 0x0
	.size	_ZL4came, 4

	.type	.L.str.38,@object               # @.str.38
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.38:
	.asciz	"rt_sigsuspend"
	.size	.L.str.38, 14

	.type	.L.str.39,@object               # @.str.39
.L.str.39:
	.asciz	"came %d\n"
	.size	.L.str.39, 9

	.type	.L.str.40,@object               # @.str.40
.L.str.40:
	.asciz	"rt_sigtimedwait"
	.size	.L.str.40, 16

	.type	.L.str.41,@object               # @.str.41
.L.str.41:
	.asciz	"signal %d from us %d, came %d\n"
	.size	.L.str.41, 31

	.type	_ZZL8arrivalsvE4room,@object    # @_ZZL8arrivalsvE4room
	.local	_ZZL8arrivalsvE4room
	.comm	_ZZL8arrivalsvE4room,65536,1
	.type	.L.str.42,@object               # @.str.42
.L.str.42:
	.asciz	"sigaltstack"
	.size	.L.str.42, 12

	.type	.L.str.43,@object               # @.str.43
.L.str.43:
	.asciz	"flags %d\n"
	.size	.L.str.43, 10

	.type	.L.str.44,@object               # @.str.44
.L.str.44:
	.asciz	"same %d %zu\n"
	.size	.L.str.44, 13

	.type	.L.str.45,@object               # @.str.45
.L.str.45:
	.asciz	"waitid"
	.size	.L.str.45, 7

	.type	.L.str.46,@object               # @.str.46
.L.str.46:
	.asciz	"child %d %d %d %d\n"
	.size	.L.str.46, 19

	.type	.L.str.47,@object               # @.str.47
.L.str.47:
	.asciz	"/tmp/lasm_more"
	.size	.L.str.47, 15

	.type	.L.str.48,@object               # @.str.48
.L.str.48:
	.asciz	"mknodat"
	.size	.L.str.48, 8

	.type	.L.str.49,@object               # @.str.49
.L.str.49:
	.asciz	"plain"
	.size	.L.str.49, 6

	.type	.L.str.50,@object               # @.str.50
.L.str.50:
	.asciz	"device"
	.size	.L.str.50, 7

	.type	.L.str.51,@object               # @.str.51
.L.str.51:
	.asciz	"fchownat"
	.size	.L.str.51, 9

	.type	.L.str.52,@object               # @.str.52
.L.str.52:
	.asciz	"gone"
	.size	.L.str.52, 5

	.type	.L.str.53,@object               # @.str.53
.L.str.53:
	.asciz	"0123456789"
	.size	.L.str.53, 11

	.type	.L.str.54,@object               # @.str.54
.L.str.54:
	.asciz	"readahead"
	.size	.L.str.54, 10

	.type	.L.str.55,@object               # @.str.55
.L.str.55:
	.asciz	"fallocate"
	.size	.L.str.55, 10

	.type	.L.str.56,@object               # @.str.56
.L.str.56:
	.asciz	"size %ld\n"
	.size	.L.str.56, 10

	.type	.L.str.57,@object               # @.str.57
.L.str.57:
	.asciz	"preadv"
	.size	.L.str.57, 7

	.type	.L.str.58,@object               # @.str.58
.L.str.58:
	.asciz	"%d %d %.3s %.5s\n"
	.size	.L.str.58, 17

	.type	.L.str.59,@object               # @.str.59
.L.str.59:
	.asciz	"preadv2"
	.size	.L.str.59, 8

	.type	.L.str.60,@object               # @.str.60
.L.str.60:
	.asciz	"%.3s at %ld\n"
	.size	.L.str.60, 13

	.type	.L.str.61,@object               # @.str.61
.L.str.61:
	.asciz	"pwritev2"
	.size	.L.str.61, 9

	.type	.L.str.62,@object               # @.str.62
.L.str.62:
	.asciz	"at %ld\n"
	.size	.L.str.62, 8

	.type	.L.str.63,@object               # @.str.63
.L.str.63:
	.asciz	"getxattr"
	.size	.L.str.63, 9

	.type	.L.str.64,@object               # @.str.64
.L.str.64:
	.asciz	"user.a"
	.size	.L.str.64, 7

	.type	.L.str.65,@object               # @.str.65
.L.str.65:
	.asciz	"flistxattr"
	.size	.L.str.65, 11

	.type	.L.str.66,@object               # @.str.66
.L.str.66:
	.asciz	"openat2 %d\n"
	.size	.L.str.66, 12

	.type	.L.str.67,@object               # @.str.67
.L.str.67:
	.asciz	"openat2"
	.size	.L.str.67, 8

	.type	.L.str.68,@object               # @.str.68
.L.str.68:
	.asciz	"close_range"
	.size	.L.str.68, 12

	.type	.L.str.69,@object               # @.str.69
.L.str.69:
	.asciz	"fcntl"
	.size	.L.str.69, 6

	.type	.L.str.70,@object               # @.str.70
.L.str.70:
	.asciz	"fchmodat2"
	.size	.L.str.70, 10

	.type	.L.str.71,@object               # @.str.71
.L.str.71:
	.asciz	"mode %o\n"
	.size	.L.str.71, 9

	.type	.L__const._ZL7lettersv.texts,@object # @__const._ZL7lettersv.texts
	.section	.rodata,"a",@progbits
.L__const._ZL7lettersv.texts:
	.asciz	"one\000\000\000\000"
	.asciz	"three\000\000"
	.zero	8
	.size	.L__const._ZL7lettersv.texts, 24

	.type	.L.str.72,@object               # @.str.72
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.72:
	.asciz	"sendmmsg"
	.size	.L.str.72, 9

	.type	.L.str.73,@object               # @.str.73
.L.str.73:
	.asciz	"sent %u %u\n"
	.size	.L.str.73, 12

	.type	.L.str.74,@object               # @.str.74
.L.str.74:
	.asciz	"recvmmsg"
	.size	.L.str.74, 9

	.type	.L.str.75,@object               # @.str.75
.L.str.75:
	.asciz	"got %u %s %u %s\n"
	.size	.L.str.75, 17

	.type	.L.str.76,@object               # @.str.76
.L.str.76:
	.asciz	"sethostname"
	.size	.L.str.76, 12

	.type	.L.str.77,@object               # @.str.77
.L.str.77:
	.asciz	"x"
	.size	.L.str.77, 2

	.type	.L.str.78,@object               # @.str.78
.L.str.78:
	.asciz	"chroot"
	.size	.L.str.78, 7

	.type	.L.str.79,@object               # @.str.79
.L.str.79:
	.asciz	"/"
	.size	.L.str.79, 2

	.type	.L.str.80,@object               # @.str.80
.L.str.80:
	.asciz	"mount"
	.size	.L.str.80, 6

	.type	.L.str.81,@object               # @.str.81
.L.str.81:
	.asciz	"reboot"
	.size	.L.str.81, 7

	.type	.L.str.82,@object               # @.str.82
.L.str.82:
	.asciz	"acct"
	.size	.L.str.82, 5

	.type	.L.str.83,@object               # @.str.83
.L.str.83:
	.asciz	"swapoff"
	.size	.L.str.83, 8

	.type	.L.str.84,@object               # @.str.84
.L.str.84:
	.asciz	"/x"
	.size	.L.str.84, 3

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _ZL4notei
	.addrsig_sym _ZL4came
	.addrsig_sym _ZZL8arrivalsvE4room
